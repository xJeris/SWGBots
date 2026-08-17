-- === swgdev custom: sim players ===
-- City data for Mos Taike (Tatooine) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_mos_taike.lua -
-- flagged as genuinely sparse during research: no patrolMobiles/patrolPoints table
-- exists in the stock file at all, and only 4 total outdoor (cell=0) points exist
-- in the whole city, spanning ~25 units of elevation change (consistent with a
-- small canyon/terrace town). Wander-only, no landmark routes - the 4 available
-- points don't form a real walkable street per the stock data, and fabricating a
-- route between them was deliberately rejected (2026-08-17) rather than inventing
-- a path that doesn't exist in the source.

SimPlayerMosTaikeScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerMosTaikeScreenPlay",
	planet = "tatooine",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{3775, 8.7, 2371, 0, 15, 15},   -- informant NPC location, near Tavern cluster
		{3860.7, 28.0, 2361.1, 0, 15, 15}, -- elevated area near junk dealer cluster
	},

	routeHubs = {},
}

SimPlayerMosTaikeScreenPlay:registerCity()
