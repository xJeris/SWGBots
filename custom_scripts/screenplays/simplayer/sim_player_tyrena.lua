-- === swgdev custom: sim players ===
-- City data for Tyrena (Corellia) - MID tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_tyrena.lua.

SimPlayerTyrenaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerTyrenaScreenPlay",
	planet = "corellia",
	configuredMax = 70, -- MID tier

	wanderHubs = {
		{-5032.14, 21, -2317.33, 0, 15, 10},  -- outside Starport
		{-5308.12, 21, -2493.27, 0, 15, 10},  -- central plaza
		{-5596.05, 21, -2761.83, 0, 15, 10},  -- western plaza near guild halls
	},

	routeHubs = {
		{
			name = "starport_greeters_run",
			count = 10,
			points = {
				{-5032.14, 21, -2317.33, 0, true},
				{-5050.23, 21, -2291.69, 0, true},
				{-5048.68, 21, -2291.24, 0, true},
			},
		},
		{
			name = "capitol_run",
			count = 10,
			points = {
				{-5000.34, 28.1, -2521.71, 0, true},
				{-5009.39, 28.1, -2497.19, 0, true},
				{-5061.36, 21, -2532.53, 0, true},
			},
		},
		{
			name = "guild_hall_row_run",
			count = 10,
			points = {
				{-5568.35, 21, -2664.99, 0, true},
				{-5539.77, 21, -2683.65, 0, false},
				{-5491.88, 30.0036, -2809.63, 0, true},
			},
		},
		{
			name = "rebel_trainer_run",
			count = 10,
			points = {
				{-5203.6, 21, -2285.9, 0, true},
				{-5003, 21, -2342, 0, false},
				{-5002, 21, -2349, 0, false},
				{-4991, 21, -2346, 0, true},
			},
		},
	},
}

SimPlayerTyrenaScreenPlay:registerCity()
