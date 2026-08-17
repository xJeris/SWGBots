-- === swgdev custom: sim players ===
-- City data for Bela Vistal (Corellia) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_bela_vistal.lua -
-- flagged as moderately sparse (no explicit Starport landmark comment found;
-- outdoor data comes from gcwMobs/patrolMobiles/stationaryMobiles instead).

SimPlayerBelaVistalScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerBelaVistalScreenPlay",
	planet = "corellia",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{6823.1, 315, -5610.5, 0, 15, 8},   -- plaza near guild hall district
		{6867.23, 315, -5758.29, 0, 15, 7}, -- central plaza
	},

	routeHubs = {
		{
			name = "guild_hall_approach_run",
			count = 8,
			points = {
				{6867.23, 315, -5758.29, 0, true},
				{6829, 315, -5745, 0, false},
				{6828, 315, -5799, 0, true},
			},
		},
		{
			name = "recruiter_corner_run",
			count = 7,
			points = {
				{6718.8, 315.0, -5804.6, 0, true},
				{6712.78, 315, -5810.38, 0, false},
				{6707.89, 315, -5814.25, 0, true},
			},
		},
	},
}

SimPlayerBelaVistalScreenPlay:registerCity()
