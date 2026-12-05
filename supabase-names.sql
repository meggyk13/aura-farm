-- Aura Farm update: protect names, cap scores, let Meg block a name, allow more character options.
-- Run once, after the earlier scripts: SQL Editor > New query > paste > Run.
--
-- Each device makes a secret key and sends it with every score. The first
-- device to post a name owns it; other devices get "name taken". Only a
-- fingerprint (hash) of the key is stored.
--
-- To free a name (a kid got a new tablet): Table Editor > players > delete that row.
-- To block a name: Table Editor > players > set "blocked" to true on that row.
--   Blocked names can't post, and are hidden from the board.
-- To remove a bad score: Table Editor > scores (and runs) > delete the row.

create table if not exists public.players (
  name       text primary key check (name ~ '^[A-Z0-9]{1,10}$'),
  key_hash   text not null,
  blocked    boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.players enable row level security;
revoke all on public.players from anon, authenticated;

-- Highest score the board accepts (was 500,000).
alter table public.scores drop constraint if exists scores_score_check;
alter table public.scores add constraint scores_score_check check (score between 0 and 300000);
alter table public.runs drop constraint if exists runs_score_check;
alter table public.runs add constraint runs_score_check check (score between 0 and 300000);

-- Characters now have more options: one letter or digit per part, 4 to 8 parts (old 4-digit looks still fit).
alter table public.scores drop constraint if exists scores_look_check;
alter table public.scores add constraint scores_look_check check (look ~ '^[0-9A-Z]{4,8}$');
alter table public.runs drop constraint if exists runs_look_check;
alter table public.runs add constraint runs_look_check check (look ~ '^[0-9A-Z]{4,8}$');

-- Internal: claim the name for this key, or refuse. Not callable by the game directly.
create or replace function public.own_name(p_name text, p_key text)
returns void
language plpgsql security definer set search_path = public
as $$
declare h text; pl public.players;
begin
  if p_key is null or length(p_key) < 16 then raise exception 'missing key'; end if;
  h := encode(sha256(convert_to(p_key, 'UTF8')), 'hex');
  insert into public.players (name, key_hash) values (upper(p_name), h)
  on conflict (name) do nothing;
  select * into pl from public.players where name = upper(p_name);
  if pl.blocked then raise exception 'name blocked'; end if;
  if pl.key_hash <> h then raise exception 'name taken'; end if;
end $$;
revoke all on function public.own_name(text, text) from public, anon, authenticated;

-- Can this device use this name? true = free or already yours.
create or replace function public.name_ok(p_name text, p_key text)
returns boolean
language sql stable security definer set search_path = public
as $$
  select not exists (
    select 1 from public.players p
    where p.name = upper(p_name)
      and (p.blocked or p.key_hash <> encode(sha256(convert_to(coalesce(p_key, ''), 'UTF8')), 'hex'))
  );
$$;

-- Post a score (now needs the device key).
create or replace function public.submit_score(p_crew text, p_name text, p_day text, p_score int, p_look text, p_key text)
returns void
language plpgsql security definer set search_path = public
as $$
begin
  if to_date(p_day, 'YYYYMMDD') not between current_date - 1 and current_date + 1 then
    raise exception 'day out of range';
  end if;
  perform public.own_name(p_name, p_key);
  insert into public.scores (crew, name, day, score, look)
  values (upper(p_crew), upper(p_name), p_day, p_score, p_look)
  on conflict (crew, day, name)
  do update set score = greatest(public.scores.score, excluded.score),
                look = excluded.look,
                updated_at = now();
end $$;

-- Log one finished run (now needs the device key).
create or replace function public.log_run(p_crew text, p_name text, p_day text, p_score int, p_look text, p_key text)
returns void
language plpgsql security definer set search_path = public
as $$
begin
  if to_date(p_day, 'YYYYMMDD') not between current_date - 1 and current_date + 1 then
    raise exception 'day out of range';
  end if;
  perform public.own_name(p_name, p_key);
  insert into public.runs (crew, name, day, score, look)
  values (upper(p_crew), upper(p_name), p_day, p_score, p_look);
end $$;

-- Boards hide blocked names.
create or replace function public.get_board(p_crew text, p_day text)
returns table (name text, score int, look text)
language sql stable security definer set search_path = public
as $$
  select s.name, s.score, s.look from public.scores s
  where s.crew = upper(p_crew) and s.day = p_day
    and not exists (select 1 from public.players p where p.name = s.name and p.blocked)
  order by s.score desc
  limit 50;
$$;

create or replace function public.get_runs(p_crew text, p_day text)
returns table (name text, score int, look text, at timestamptz)
language sql stable security definer set search_path = public
as $$
  select r.name, r.score, r.look, r.created_at from public.runs r
  where r.crew = upper(p_crew) and r.day = p_day
    and not exists (select 1 from public.players p where p.name = r.name and p.blocked)
  order by r.score desc
  limit 200;
$$;

-- The old keyless versions go away, so nobody can post without a key.
drop function if exists public.submit_score(text, text, text, int);
drop function if exists public.submit_score(text, text, text, int, text);
drop function if exists public.log_run(text, text, text, int, text);

revoke all on function public.name_ok(text, text) from public;
revoke all on function public.submit_score(text, text, text, int, text, text) from public;
revoke all on function public.log_run(text, text, text, int, text, text) from public;
revoke all on function public.get_board(text, text) from public;
revoke all on function public.get_runs(text, text) from public;
grant execute on function public.name_ok(text, text) to anon;
grant execute on function public.submit_score(text, text, text, int, text, text) to anon;
grant execute on function public.log_run(text, text, text, int, text, text) to anon;
grant execute on function public.get_board(text, text) to anon;
grant execute on function public.get_runs(text, text) to anon;
