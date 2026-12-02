-- Aura Farm crew leaderboard.
-- Paste this whole file into Supabase: SQL Editor > New query > Run.
-- The scores table is locked away; the game can only reach it through the
-- two functions below, and reading a board needs the crew code.

create table if not exists public.scores (
  crew       text not null check (crew ~ '^[A-Z0-9]{4,20}$'),
  name       text not null check (name ~ '^[A-Z0-9]{1,10}$'),
  day        text not null check (day ~ '^[0-9]{8}$'),
  score      int  not null check (score between 0 and 500000),
  updated_at timestamptz not null default now(),
  primary key (crew, day, name)
);

alter table public.scores enable row level security;
revoke all on public.scores from anon, authenticated;

-- Post a score: keeps each player's best for the day.
create or replace function public.submit_score(p_crew text, p_name text, p_day text, p_score int)
returns void
language plpgsql security definer set search_path = public
as $$
begin
  if to_date(p_day, 'YYYYMMDD') not between current_date - 1 and current_date + 1 then
    raise exception 'day out of range';
  end if;
  insert into public.scores (crew, name, day, score)
  values (upper(p_crew), upper(p_name), p_day, p_score)
  on conflict (crew, day, name)
  do update set score = greatest(public.scores.score, excluded.score), updated_at = now();
end $$;

-- Read one crew's board for one day.
create or replace function public.get_board(p_crew text, p_day text)
returns table (name text, score int)
language sql stable security definer set search_path = public
as $$
  select s.name, s.score from public.scores s
  where s.crew = upper(p_crew) and s.day = p_day
  order by s.score desc
  limit 50;
$$;

revoke all on function public.submit_score(text, text, text, int) from public;
revoke all on function public.get_board(text, text) from public;
grant execute on function public.submit_score(text, text, text, int) to anon;
grant execute on function public.get_board(text, text) to anon;
