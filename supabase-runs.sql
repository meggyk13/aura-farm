-- Aura Farm update: keep every run, not just each player's best, for the "All runs" view.
-- Run once, after the earlier scripts: SQL Editor > New query > paste > Run.

create table if not exists public.runs (
  id         bigint generated always as identity primary key,
  crew       text not null check (crew ~ '^[A-Z0-9]{4,20}$'),
  name       text not null check (name ~ '^[A-Z0-9]{1,10}$'),
  day        text not null check (day ~ '^[0-9]{8}$'),
  score      int  not null check (score between 0 and 500000),
  look       text not null default '0000' check (look ~ '^[0-9]{4}$'),
  created_at timestamptz not null default now()
);
create index if not exists runs_crew_day on public.runs (crew, day);

alter table public.runs enable row level security;
revoke all on public.runs from anon, authenticated;

-- Log one finished run.
create or replace function public.log_run(p_crew text, p_name text, p_day text, p_score int, p_look text)
returns void
language plpgsql security definer set search_path = public
as $$
begin
  if to_date(p_day, 'YYYYMMDD') not between current_date - 1 and current_date + 1 then
    raise exception 'day out of range';
  end if;
  insert into public.runs (crew, name, day, score, look)
  values (upper(p_crew), upper(p_name), p_day, p_score, p_look);
end $$;

-- Every run for one crew on one day, best first.
create or replace function public.get_runs(p_crew text, p_day text)
returns table (name text, score int, look text, at timestamptz)
language sql stable security definer set search_path = public
as $$
  select r.name, r.score, r.look, r.created_at from public.runs r
  where r.crew = upper(p_crew) and r.day = p_day
  order by r.score desc
  limit 200;
$$;

revoke all on function public.log_run(text, text, text, int, text) from public;
revoke all on function public.get_runs(text, text) from public;
grant execute on function public.log_run(text, text, text, int, text) to anon;
grant execute on function public.get_runs(text, text) to anon;
