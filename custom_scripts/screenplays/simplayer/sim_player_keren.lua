-- === swgdev custom: sim players ===
-- City data for Keren (Naboo) - MID tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/naboo_keren.lua - no
-- patrolMobiles/patrolPoints/stationaryMobiles tables exist there, so routes below
-- are reconstructed from scattered outdoor mobiles/gcwMobs entries rather than a
-- ready-made patrol chain.

SimPlayerKerenScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerKerenScreenPlay",
	planet = "naboo",
	configuredMax = 70, -- MID tier

	wanderHubs = {
		{1437.02, 13, 2763.06, 0, 15, 10},  -- outside Starport
		{1890, 12, 2527, 0, 15, 10},         -- central plaza
		{1835, 12, 2633, 0, 15, 10},         -- northern plaza
	},

	routeHubs = {
		{
			name = "starport_walk_run",
			count = 10,
			points = {
				{1437.02, 13, 2763.06, 0, true},
				{1372.26, 13, 2705.58, 0, true},
				{1274.18, 13, 2787.07, 0, true},
			},
		},
		{
			name = "informant_circuit_run",
			count = 10,
			points = {
				{1959, 12, 2577, 0, false},
				{1926, 12, 2527, 0, false},
				{1890, 12, 2527, 0, true},
			},
		},
		{
			name = "guild_district_run",
			count = 10,
			points = {
				{1890, 12, 2767, 0, true},
				{1905, 12, 2767, 0, false},
				{1890, 12, 2725, 0, true},
			},
		},
		{
			name = "police_patrol_run",
			count = 10,
			points = {
				{1961.5, 12.0, 2454.2, 0, false},
				{1968.4, 12.0, 2448.3, 0, false},
				{1862.4, 12.0, 2543.0, 0, true},
			},
		},
	},
}

SimPlayerKerenScreenPlay:registerCity()
