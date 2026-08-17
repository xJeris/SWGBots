-- === swgdev custom: sim players ===
-- City data for Theed (Naboo) - MAJOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/naboo_theed.lua.

SimPlayerTheedScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerTheedScreenPlay",
	planet = "naboo",
	configuredMax = 150, -- MAJOR tier

	wanderHubs = {
		{-4830.96, 6, 4141.53, 0, 15, 15},  -- outside Starport door #1
		{-4886.07, 6, 4188.23, 0, 15, 15},  -- outside Starport door #2 / north plaza
		{-5138.49, 6, 4229.36, 0, 15, 15},  -- central plaza
		{-5827.81, 6, 4173.98, 0, 15, 15},  -- western plaza
		{-5394.06, 6, 4519.32, 0, 15, 15},  -- Theed Palace approach
	},

	routeHubs = {
		{
			name = "starport_run",
			count = 15,
			points = {
				{-4830.96, 6, 4141.53, 0, true},
				{-4877, 6, 4154, 0, true},
				{-4924, 6, 4034, 0, true},
			},
		},
		{
			name = "cantina_district_run",
			count = 15,
			points = {
				{-4936, 6, 4231, 0, true},
				{-5.8, -0.9, -20.9, 96},
			},
		},
		{
			name = "imperial_post_run",
			count = 15,
			points = {
				{-5518.5, 6.0, 4406.1, 0, true},
				{-5515.0, 6.0, 4406.6, 0, true},
				{-5516.19, 6, 4404.77, 0, true},
			},
		},
		{
			name = "junk_dealer_run",
			count = 15,
			points = {
				{-5762.59, 6.6, 4234.66, 0, true},
				{-5803.39, 6, 4101.34, 0, false},
				{-5858.79, 6, 4147.3, 0, true},
			},
		},
		{
			name = "palace_run",
			count = 15,
			points = {
				{-5394.06, 6, 4519.32, 0, true},
				{-5138.49, 6, 4229.36, 0, true},
			},
		},
	},
}

SimPlayerTheedScreenPlay:registerCity()
