# Aura Farm: status

**Live:** https://meggyk13.github.io/aura-farm/ (served from `main`)

## Where it stands
Playable daily game with twists, two bosses, character creator and crew leaderboards (Supabase).

## In progress
- Branch `tune/difficulty-and-twists`: gentler difficulty and fewer twist days. Not merged yet.
  - Twist days: two a week (Mon–Sun) from 6 Dec 2026, regular days otherwise. Earlier days unchanged.
  - Fall speed climbs half as fast (190 → 480 over ~72 s, was 190 → 560 over ~46 s).
  - Drops speed up half as fast (0.7 s → 0.3 s gap over ~67 s, was → 0.24 s over ~38 s).
  - Share of Ls climbs more slowly and tops out a little lower (55%, was 58%).
  - L walls: start after 45 s (was 30 s), at most one every 20 s, fall slower. Roughly every 25 s instead of every few seconds.

## Next up
- Meg to play the branch and say if it feels right, then merge to `main`.

## Waiting on Meg
- Playtest and OK to merge.

## Recently done
- Daily twists, bosses, crew boards, Reigning Sigma, All runs view.

_Last updated: 5 Dec 2026_
