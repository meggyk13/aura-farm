# Aura Farm: status

**Live:** https://meggyk13.github.io/aura-farm/ (served from `main`)

## Where it stands
Playable daily game with twists, two bosses, character creator and one shared daily leaderboard (Supabase).

## In progress
- Nothing.

## Next up
- See how the kids find the gentler difficulty and shared board; tweak numbers if needed.
- Idea from the 5 Dec review, not started: limit or show replays of Today's run.

## Waiting on Meg
- Feedback after the kids play.

## Recently done
- 5 Dec 2026: Meg ran `supabase-names.sql`. Names are protected, scores capped at 300,000, the board takes the new character format, and keyless posting is closed.
- 5 Dec 2026: character creator redone with tabs and a grid of previews. New: 7 colours (incl. Rainbow, Galaxy), 8 hats, 5 extras, 5 faces, and a new Hold part (ice cream, controller, balloon, phone, trophy, rubber duck). Looks are now one letter or digit per part; `supabase-names.sql` widens the board to accept them. Until it's run, the board gets the nearest old-style look.
- 5 Dec 2026: name protection (device key; first device to post a name owns it; `players` table to free or block names), score cap 300,000, name filter catches number swaps and no longer blocks "GAY". Rare falling hearts (only while missing one, about every 40–60 s) give a heart back; from 6 Dec in Today's run.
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
