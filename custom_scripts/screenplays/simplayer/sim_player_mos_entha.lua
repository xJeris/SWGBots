-- === swgdev custom: sim players ===
-- City data for Mos Entha (Tatooine) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_mos_entha.lua.

SimPlayerMosEnthaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerMosEnthaScreenPlay",
	planet = "tatooine",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{1326, 7, 3163, 0, 15, 8},  -- plaza outside Guild Hall (1377,3011)
		{1450, 7, 3202, 0, 15, 7},  -- open street near Guild Hall (1560,3046)
	},

	routeHubs = {
		{
			name = "starport_guildhall_run",
			count = 8,
			points = {
				{1304, 7, 3098, 0, true},
				{1326, 7, 3078, 0, false},
				{1340, 7, 3068, 0, true},
				{1326, 7, 3163, 0, true},
			},
		},
		{
			name = "jawa_cantina_run",
			count = 7,
			points = {
				{1583, 7, 3429, 0, true},
				{1569, 7, 3417, 0, true},
				{1556, 7, 3324, 0, true},
			},
		},
	},
}

SimPlayerMosEnthaScreenPlay:registerCity()
