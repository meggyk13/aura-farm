# Aura Farm

Farm aura. Dodge the Ls. Beat your friends' scores.

**Play:** https://meggyk13.github.io/aura-farm/

A single-page browser game: catch gold aura orbs, dodge falling Ls, survive Ohio Mode and beat two bosses (BIG L and MEGA CHONK) with a bow and arrow. Today's run drops the same pattern for everyone, so friends can compare scores on one shared daily leaderboard.

## Features

- **Daily run** with two twist days each week (Big L Day, Chicken Day, Zoomies Day, Rizz Day, Ohio Day, Tiny Day), Monday to Sunday; regular days the rest of the time.
- **Practice mode** with a random pattern.
- **Character creator** with tabs (Colour, Face, Hat, Extra, Hold) and a grid of previews: 15 colours (including Rainbow and Galaxy), 18 hats, 13 extras, 10 faces and 7 things to hold, plus three unlockables (Boss crown, Chonk horns, Aura glow).
- **Bosses:** BIG L (eye lasers, thrown Ls) and MEGA CHONK (TNT, body slam shockwave). They take turns, getting tougher each time.
- **Shared daily leaderboard:** everyone who types a name and plays Today's run goes on the same board automatically (no codes or invite links), with each player's character, an All runs view, and a Reigning Sigma crown for yesterday's #1. Until Dec 2026 there were private crew boards; the game now always uses the crew `EVERYONE`.
- **Tutorial** on first visit; chiptune music and sound effects made in the browser (no audio files).

## Controls

- **Keyboard:** arrow keys or A / D to move; hold Space, W or up arrow to shoot in boss fights; P or Escape to pause.
- **Touch:** drag to move; keep a finger on the screen to shoot in boss fights.

## How it's built

Everything is in `index.html`: plain HTML, CSS and JavaScript drawing on a canvas, with no build step and no libraries. Fonts come from Google Fonts. GitHub Pages serves the file straight from `main`.

Settings, characters, personal bests and unlocks are saved in the browser's local storage on each device.

## Leaderboard backend (Supabase)

The leaderboard uses a free [Supabase](https://supabase.com) project. The game only uses the project's **publishable** key, which is safe to put in a web page: the tables are locked, and the game can only call the functions below.

To set up a new project, run these scripts in order in Supabase's **SQL Editor**:

1. `supabase-setup.sql`: scores table, `submit_score` and `get_board`.
2. `supabase-characters.sql`: stores each player's character with their score.
3. `supabase-runs.sql`: keeps every run for the All runs view (`log_run`, `get_runs`).
4. `supabase-names.sql`: protects names. Each device keeps a secret key, and the first device to post a name owns it. Also caps scores at 300,000 and lets you block a name. Until it's run, the game falls back to the older functions, so it works either way.

Then put the project URL and publishable key in `SB_URL` and `SB_KEY` near the top of the script in `index.html`.

**Looking after the board** (Supabase dashboard, **Table Editor**):

- **Free a name** (a kid got a new tablet): in `players`, delete that name's row.
- **Block a name:** in `players`, tick `blocked` on that row. It disappears from the board and can't post.
- **Remove a bad score:** delete the row from `scores` (and from `runs` for the All runs view).

Free Supabase projects pause after about a week with no visits; restore the project from the Supabase dashboard if the board stops loading.

## Making changes

- **New hats, extras, faces, colours or held items:** add them to the end of `HATS`, `EXTRAS`, `FACES`, `COLORS` or `HOLDS` and draw them in `drawChar`. Never reorder or remove existing ones, because characters are saved by position (one character per part, 0-9 then A-Z, so each list can hold up to 36 items).
- **Difficulty:** fall speed and spawn rate are set in `step` (`sp` and `g.spawn`); boss health is in `startBoss`.
- **Daily twists:** edit `MODS`; which days get a twist is set in `twistDays` and `modFor` (two a week since 6 Dec 2026; earlier days keep their old rules so past boards still match). L walls are in `spawnOne`.
