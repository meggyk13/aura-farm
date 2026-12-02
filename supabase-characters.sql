-- Aura Farm update: store each player's character with their score.
-- Run once, after supabase-setup.sql: SQL Editor > New query > paste > Run.
-- A character ("look") is 4 digits: colour, hat, extra, face.

alter table public.scores
  add column if not exists look text not null default '0000' check (look ~ '^[0-9]{4}$');

-- Post a score with a character: keeps the day's best score, always uses the latest character.
create or replace function public.submit_score(p_crew text, p_name text, p_day text, p_score int, p_look text)
returns void
language plpgsql security definer set search_path = public
as $$
begin
  if to_date(p_day, 'YYYYMMDD') not between current_date - 1 and current_date + 1 then
    raise exception 'day out of range';
  end if;
  insert into public.scores (crew, name, day, score, look)
  values (upper(p_crew), upper(p_name), p_day, p_score, p_look)
  on conflict (crew, day, name)
  do update set score = greatest(public.scores.score, excluded.score),
                look = excluded.look,
                updated_at = now();
end $$;

-- The board now returns each player's character too.
drop function if exists public.get_board(text, text);
create function public.get_board(p_crew text, p_day text)
returns table (name text, score int, look text)
language sql stable security definer set search_path = public
as $$
  select s.name, s.score, s.look from public.scores s
  where s.crew = upper(p_crew) and s.day = p_day
  order by s.score desc
  limit 50;
$$;

revoke all on function public.submit_score(text, text, text, int, text) from public;
revoke all on function public.get_board(text, text) from public;
grant execute on function public.submit_score(text, text, text, int, text) to anon;
grant execute on function public.get_board(text, text) to anon;
