-- === swgdev custom: sim players ===
-- City data for Mos Espa (Tatooine) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_mos_espa.lua.

SimPlayerMosEspaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerMosEspaScreenPlay",
	planet = "tatooine",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{-2918, 5, 2170, 0, 15, 8},  -- plaza between Starport and Guild Hall
		{-2909, 5, 2180, 0, 15, 7},  -- near Cantina cluster
	},

	routeHubs = {
		{
			name = "starport_guildhall_run",
			count = 8,
			points = {
				{-2930, 5, 2134, 0, true},
				{-2914, 5, 1984, 0, true},
				{-2878, 5, 1957, 0, true},
			},
		},
		{
			name = "guildhall_cantina_run",
			count = 7,
			points = {
				{-2959, 5, 2110, 0, false},
				{-2994, 5, 2119, 0, true},
				{-2952, 5, 2087, 0, true},
			},
		},
	},
}

SimPlayerMosEspaScreenPlay:registerCity()
