-- === swgdev custom: sim players ===
-- City data for Doaba Guerfel (Corellia) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_doaba_guerfel.lua.
-- Note: city spans multiple elevation tiers (z~285-324) - routes kept within one
-- tier each.

SimPlayerDoabaGuerfelScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerDoabaGuerfelScreenPlay",
	planet = "corellia",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{3327.89, 308, 5534.89, 0, 15, 8},  -- outside Starport
		{3159.78, 300, 5397.22, 0, 15, 7},  -- central plaza
	},

	routeHubs = {
		{
			name = "starport_row_run",
			count = 8,
			points = {
				{3327.89, 308, 5534.89, 0, true},
				{3300.28, 308, 5495.49, 0, false},
				{3316.17, 308, 5496.71, 0, true},
			},
		},
		{
			name = "guild_hall_row_run",
			count = 7,
			points = {
				{3311, 308, 5530, 0, false},
				{3334, 308, 5517, 0, false},
				{3330.01, 308, 5512.46, 0, true},
			},
		},
	},
}

SimPlayerDoabaGuerfelScreenPlay:registerCity()
