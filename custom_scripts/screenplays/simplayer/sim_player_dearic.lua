-- === swgdev custom: sim players ===
-- City data for Dearic (Talus) - MID tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/talus_dearic.lua.

SimPlayerDearicScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerDearicScreenPlay",
	planet = "talus",
	configuredMax = 70, -- MID tier

	wanderHubs = {
		{318.301, 6, -2896.49, 0, 15, 10},  -- outside Starport
		{461.645, 6, -3102.23, 0, 15, 10},  -- central plaza
		{591.708, 6, -2922.8, 0, 15, 10},   -- eastern plaza
	},

	routeHubs = {
		{
			name = "starport_row_run",
			count = 10,
			points = {
				{318.301, 6, -2896.49, 0, true},
				{300.998, 6, -2834.76, 0, false},
				{280.418, 6, -2806.91, 0, true},
			},
		},
		{
			name = "capitol_approach_run",
			count = 10,
			points = {
				{331.5, 6, -2914.5, 0, true},
				{367.974, 6, -2892.77, 0, false},
				{353.709, 6, -3051.79, 0, true},
			},
		},
		{
			name = "guild_theater_run",
			count = 10,
			points = {
				{370.2, 6, -2877.2, 0, true},
				{351, 6, -2877, 0, false},
				{331.5, 6, -2914.5, 0, true},
			},
		},
		{
			name = "npc_10_street_run",
			count = 10,
			points = {
				{529, 6, -3025, 0, false},
				{513, 6, -3022, 0, false},
				{566, 6, -3026, 0, false},
				{563, 6, -3021, 0, true},
			},
		},
	},
}

SimPlayerDearicScreenPlay:registerCity()
