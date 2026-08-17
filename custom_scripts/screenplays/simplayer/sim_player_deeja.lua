-- === swgdev custom: sim players ===
-- City data for Deeja Peak (Naboo) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/naboo_deeja_peak.lua - flagged
-- as genuinely sparse during research: no patrolMobiles/patrolPoints table exists,
-- and every named landmark (Capitol, Hotel, Guild Halls) is interior-cell only
-- with no world-space exterior anchor given anywhere in the file. Available
-- outdoor points span 3 different elevation terraces (mountain-terrace city
-- design) and are too disconnected to form a believable route. Wander-only, no
-- landmark routes - deliberately not fabricating a path (2026-08-17), consistent
-- with the same call made for Mos Taike.

SimPlayerDeejaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerDeejaScreenPlay",
	planet = "naboo",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{5135, 346.5, -1515, 0, 15, 15}, -- junk dealer spot, open street
		{4715, 330, -1393, 0, 15, 15},   -- trainer cluster, lower terrace
	},

	routeHubs = {},
}

SimPlayerDeejaScreenPlay:registerCity()
