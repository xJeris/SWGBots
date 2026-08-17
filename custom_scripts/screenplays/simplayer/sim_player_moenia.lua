-- === swgdev custom: sim players ===
-- City data for Moenia (Naboo) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/naboo_moenia.lua.

SimPlayerMoeniaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerMoeniaScreenPlay",
	planet = "naboo",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{4805, 4, -4680, 0, 15, 8},  -- plaza between Starport doors
		{4764, 6.1, -4795, 0, 15, 7}, -- the Gazebo landmark
	},

	routeHubs = {
		{
			name = "starport_gazebo_run",
			count = 8,
			points = {
				{4795, 4, -4722, 0, true},
				{4770, 4, -4731, 0, true},
				{4759, 4, -4750, 0, true},
				{4764, 6.1, -4795, 0, true},
			},
		},
		{
			name = "guild_hall_loop_run",
			count = 7,
			points = {
				{4825, 4, -4679, 0, true},
				{4831, 4, -4669, 0, true},
				{4852, 4, -4677, 0, true},
			},
		},
	},
}

SimPlayerMoeniaScreenPlay:registerCity()
