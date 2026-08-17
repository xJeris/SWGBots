-- === swgdev custom: sim players ===
-- City data for Bestine (Tatooine) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_bestine.lua - one of
-- the strongest data sets researched (explicit "in front of city hall" and
-- "guildhall exits" comments).

SimPlayerBestineScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerBestineScreenPlay",
	planet = "tatooine",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{-1306.04, 12, -3616.23, 0, 15, 8},  -- outside Starport
		{-1093.52, 12, -3647.32, 0, 15, 7},  -- in front of city hall
	},

	routeHubs = {
		{
			name = "starport_to_city_hall_run",
			count = 8,
			points = {
				{-1306.04, 12, -3616.23, 0, true},
				{-1271.82, 12, -3601.08, 0, false},
				{-1093.52, 12, -3647.32, 0, true},
			},
		},
		{
			name = "named_npc_corner_run",
			count = 7,
			points = {
				{-1287.3, 12, -3587.16, 0, true},
				{-1288.15, 12, -3588.42, 0, false},
				{-1203.12, 12, -3612.74, 0, true},
			},
		},
	},
}

SimPlayerBestineScreenPlay:registerCity()
