# Aura Farm: status

**Live:** https://meggyk13.github.io/aura-farm/ (served from `main`)

## Where it stands
Playable daily game with twists, two bosses, character creator and one shared daily leaderboard (Supabase).

## In progress
- Nothing.

## Next up
- See how the kids find the gentler difficulty and shared board; tweak numbers if needed.
- Ideas from the 5 Dec review, not started: protect names on the shared board (a secret per device, needs a Supabase SQL update), lower the 500,000 score cap and add an easy way to delete a bad entry, tidy the name filter (it misses number swaps and blocks "GAY"), limit or show replays of Today's run, a rare falling heart.

## Waiting on Meg
- Feedback after the kids play.

## Recently done
- 5 Dec 2026: review fixes. Pause button on screen (for tablets and phones), getting hit says "-1 HEART" (no aura was ever taken), Rizz says Ls "turned into orbs", catching a random object can trigger the streak shout, removed the old paste-codes box and brag codes.
- 5 Dec 2026: random oddities (rubber duck, toaster, sock, pizza, banana, fish, toilet, traffic cone) fall about every 20–30 s, each tilted at a random angle. Catching one is worth double an orb and counts toward the streak; missing one doesn't break it. In Today's run they start 6 Dec, so today's pattern stays fair.
- 5 Dec 2026: gentler difficulty and fewer twist days.
  - Twist days: two a week (Mon–Sun) from 6 Dec 2026, regular days otherwise. Earlier days unchanged.
  - Fall speed climbs half as fast (190 → 480 over ~72 s, was 190 → 560 over ~46 s).
  - Drops speed up half as fast (0.7 s → 0.3 s gap over ~67 s, was → 0.24 s over ~38 s).
  - Share of Ls climbs more slowly and tops out at 55% (was 58%).
  - L walls: start after 45 s (was 30 s), at most one every 20 s, fall slower.
- 5 Dec 2026: crew codes and paste codes removed. Everyone who plays Today's run with a name is on one shared board (crew `EVERYONE`). Old invite links still open the game; old crew scores don't show.
- Earlier: daily twists, bosses, crew boards, Reigning Sigma, All runs view.

_Last updated: 5 Dec 2026_
