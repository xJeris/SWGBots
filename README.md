# Core3 Sim Players

Ambient "sim player" NPCs for [SWGEmu Core3](https://github.com/swgemu/Core3) —
non-hostile, unkillable, randomly-appearing/named humanoid NPCs that wander and patrol
every real pre-CU starting city, so a low-population server still feels like a lived-in
world instead of an empty one.

Not bots in the sense of fake game clients — these are ordinary NPC objects using
Core3's own existing spawn/AI/appearance systems, repurposed rather than replaced. No
engine changes, no C++ changes, no client changes. Everything here is Lua content plus a
two-line patch to one stock file.

## What this actually does

- Spawns humanoid NPCs with randomized appearance (species, gender, clothing) and
  randomized names, drawn from the same asset pools the game already uses for its own
  background townspeople.
- Two behaviors per city, split roughly 50/50:
  - **Wander**: idle loitering NPCs, patrolling a small radius around a spawn point
    (plazas, street corners).
  - **Route**: NPCs that walk a fixed loop between real landmarks (starport, cantina,
    bank/hotel, guild hall, city gate) with occasional pauses, so they look like they're
    going somewhere on purpose rather than idling.
- A small chance (default 5%) of spawning as a wookiee or ithorian instead of the normal
  species pool, since those two are deliberately rarer sightings.
- **Zone-population-gated**: a city's whole population despawns when no players are on
  that planet, and respawns when a player logs in or travels there. Nothing sits loaded
  wasting resources for an empty city.
- **Server-wide proportional cap**: each city has its own population tier
  (major/mid/minor), but a global cap keeps the total sane if many cities are active
  simultaneously — every active city gets scaled down evenly rather than whichever city
  got there first hogging the whole budget.
- **Targetable but invulnerable**: these NPCs can be clicked/inspected (useful if you
  later want to add conversation/interaction hooks) but can never take damage or die,
  even by accident.
- Covers all 22 real starting cities across all 5 pre-CU starting planets (Corellia,
  Naboo, Tatooine, Rori, Talus), at three population tiers so minor outposts don't feel
  as busy as the classic major cities.

## Requirements

- A working Core3 server you can already build and run (see
  [swgemu/Core3](https://github.com/swgemu/Core3) for that — this package assumes you
  already have a running server, it doesn't help you set one up).
- No additional dependencies. Pure Lua, using only stock Core3 APIs.

## Installation

1. **Copy `custom_scripts/` into your server's scripts folder**, merging with what's
   there:
   ```
   custom_scripts/mobile/simplayer/           -> MMOCoreORB/bin/scripts/custom_scripts/mobile/simplayer/
   custom_scripts/mobile/serverobjects.lua    -> MMOCoreORB/bin/scripts/custom_scripts/mobile/serverobjects.lua
   custom_scripts/screenplays/simplayer/      -> MMOCoreORB/bin/scripts/custom_scripts/screenplays/simplayer/
   custom_scripts/screenplays/screenplays.lua -> MMOCoreORB/bin/scripts/custom_scripts/screenplays/screenplays.lua
   ```

   **If your server's `custom_scripts/mobile/serverobjects.lua` or
   `custom_scripts/screenplays/screenplays.lua` already has other content** (from a
   different mod, or your own edits), don't overwrite them — instead, open the versions
   in this package and merge their `includeFile(...)` lines into your existing files
   instead of replacing them outright. On a fresh/stock Core3 checkout these two files
   are empty stubs, so a straight copy is safe there.

2. **Apply the one stock-file patch**, `patches/playerTriggers.lua.patch.txt`. This
   is the only file outside `custom_scripts/` this feature touches, and it's a real
   patch (two lines added to two functions), not a droppable file — apply it by hand
   to your server's own `MMOCoreORB/bin/scripts/screenplays/playerTriggers.lua`, since
   your copy may differ from a stock one (other mods, different SWGEmu revision, etc).
   The patch file has full before/after content and an explanation of why this file
   specifically needs touching (short version: there's no way to hook "a player just
   logged in, globally" from purely custom content — this is Core3's own sanctioned
   extension point for that, already used the same way by stock systems like
   `ServerEventAutomation`).

3. **Restart your server.** Lua content loads at boot, not live — there's no hot-reload
   path for this.

4. **Verify the clean load.** Check your server's startup log (`screenlog.0` if you're
   using the standard `screen`-based launch, or wherever your setup logs stdout) for any
   `[Lua] ERROR` or `[DirectorManager] ERROR` lines mentioning `simplayer`. A clean load
   should show no such errors, and your total registered screenplay count should go up
   by exactly 24 (1 base class + 1 coordinator + 22 cities).

5. **Log in and check.** The population for a given city spawns when the first player
   logs into or travels onto that city's planet — it won't be there at server boot with
   nobody connected. Give it a few seconds after logging in for the full population to
   spawn (large cities spawn ~150 NPCs, which takes a moment).

## Configuration

All the knobs live in two files:

- **`custom_scripts/screenplays/simplayer/sim_player_base.lua`** — top of file:
  - `SIMPLAYER_RARE_CHANCE` — percent chance (0-100) a spawn is a rare wookiee/ithorian
    instead of the normal species pool. Default `5`.
  - `SIMPLAYER_ROUTE_JITTER` — meters of random scatter applied to route waypoints, so
    NPCs walking the same route don't visually stack on top of each other or walk in a
    single-file line. Default `8` — lower looks tighter/more like a formation, higher
    looks more spread out. Don't go too low; see the "Gotchas" section below for why this
    matters more than it sounds like it should.
- **`custom_scripts/screenplays/simplayer/sim_player_coordinator.lua`** — top of file:
  - `SIMPLAYER_SERVER_CAP` — total sim players allowed live across the whole server at
    once, summed across every currently-active city. Default `1200`. If every city were
    active simultaneously, the built-in tiers would want up to `1340` total, so the cap
    does occasionally engage — raise it if your hardware can take more, lower it if you
    want tighter resource use.

**Per-city population**: each `sim_player_<city>.lua` file has a `configuredMax` field
(150 for major cities, 70 for mid-tier, 30 for minor) and its own `wanderHubs`/
`routeHubs` tables with real in-game coordinates. Edit a city's file directly to change
its population or hub locations — each file is self-contained and doesn't affect any
other city.

## Adding a new city

Every city file follows the same shape — copy an existing one (e.g.
`sim_player_bestine.lua`, a small minor-tier example) as a starting template:

```lua
SimPlayerYourCityScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerYourCityScreenPlay",  -- must be globally unique
	planet = "yourplanet",                            -- Core3 zone/terrain name
	configuredMax = 30,                                -- this city's population budget

	wanderHubs = {
		{x, z, y, cell, radius, count},  -- z = height; cell = 0 for outdoor
		...
	},

	routeHubs = {
		{
			name = "some_route_name",
			count = 15,
			points = {
				{x, z, y, cell, pauseHere},  -- pauseHere: true = loiter 30-60s here
				...
			},
		},
		...
	},
}

SimPlayerYourCityScreenPlay:registerCity()
```

Then add one `includeFile(...)` line for your new file to
`custom_scripts/screenplays/screenplays.lua`, **after** the `sim_player_base.lua` and
`sim_player_coordinator.lua` lines (load order matters — see the comment at the top of
that file). No other file needs to change.

Real landmark coordinates for a city can usually be pulled straight from Core3's own
stock per-city screenplay at `MMOCoreORB/bin/scripts/screenplays/cities/<planet>_
<cityname>.lua` — look for its `mobiles` table (landmark-commented sections like
`-- Starport`, `-- Cantina`) and `patrolPoints`/`patrolMobiles` tables (existing
street-level coordinate chains, reusable directly as routes). Not every city has rich
data — two of the included minor cities (Mos Taike, Deeja Peak) turned out to have no
usable patrol/route data in the stock game at all, and are wander-only as a result
(empty `routeHubs = {}`) rather than having a fabricated route. That's a legitimate,
supported configuration, not a bug.

## Uninstalling

1. Delete `custom_scripts/mobile/simplayer/` and `custom_scripts/screenplays/simplayer/`
   from your server.
2. Remove the `includeFile(...)` lines referencing those folders from
   `custom_scripts/mobile/serverobjects.lua` and `custom_scripts/screenplays/
   screenplays.lua` (or delete those two files entirely if you have no other custom
   content in them).
3. Revert the two-line patch in `screenplays/playerTriggers.lua` (see
   `patches/playerTriggers.lua.patch.txt` for the exact before/after).
4. Restart.

No other stock file is touched, and no database schema is used — this feature has zero
footprint outside the files listed above.

## Known gotchas (read before debugging something that looks broken)

- **`includeFile(...)` paths are NOT relative to the calling file.** Core3's loader
  hardcodes a fixed root per subsystem (`scripts/mobile/` for creature templates,
  `scripts/screenplays/` for screenplays) — since `custom_scripts/` is a sibling of
  `mobile/`/`screenplays/`, not nested inside either, includes from within
  `custom_scripts/` need an explicit `../custom_scripts/...` path back down. Already
  handled correctly in the shipped files — only relevant if you add new files and get a
  silent `cannot open ... No such file or directory` in your startup log.
- **Bad Lua content fails silently, not fatally.** A broken `includeFile` path or a
  runtime Lua error in one of these files will NOT crash your server or block startup —
  it just skips that content and logs a `[Lua] ERROR`/`[DirectorManager] ERROR` line.
  Always check your startup log after any change, don't assume "server started fine"
  means "my content loaded fine."
- **Shared-memory state persists across restarts, but registration logic runs at
  file-parse time, not at `:start()` time** — and Core3's `:start()` call order across
  its ~500+ registered screenplays is NOT guaranteed to match your `includeFile` load
  order. If you're extending this architecture (e.g. adding a second coordinator-style
  system), any "reset to a clean state on boot" logic needs to run as top-level file
  code, not inside `:start()` — otherwise you can end up with state that silently
  accumulates across restarts instead of resetting. This bit the original development of
  this feature for real (a city registry that duplicated on every restart) — the fix is
  already applied here, but it's a general trap worth knowing about if you build on this.
- **Route NPCs sharing identical waypoints will visibly walk in formation or stack on
  top of each other at shared stops** unless jittered — and a *small* jitter radius only
  fixes the walking-in-formation look, not the stacking-at-the-destination look (25 NPCs
  converging on the same loiter point still look like a tight clump even with a few
  meters of scatter). `SIMPLAYER_ROUTE_JITTER = 8` was tuned by actually watching it in
  a live client, not calculated — if you see clumping, try raising it further before
  assuming something's broken.
- **A full server restart is required for any change to take effect** — there is no
  live-reload for `custom_scripts` content in this setup. This also means every restart
  fully despawns and respawns whichever cities are active.

## Credit / license

Built as custom content for a personal Core3 server, using only Core3's own existing
stock systems (spawn API, dressgroup appearance pools, patrol AI, name generation) —
no original game assets are included in this repository, only new Lua logic and
references to asset paths that already exist in a stock Core3 install.

Licensed under the [MIT License](LICENSE) — use, modify, and redistribute freely,
including in your own Core3-based projects.
