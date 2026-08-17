-- === swgdev custom: sim players ===
-- City data for Narmle (Rori) - MID tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/rori_narmle.lua - flagged as
-- sparse (militia/security-heavy, no Cantina/Hotel/Guild Hall landmark comments;
-- only one existing patrol chain, reused wholesale below).

SimPlayerNarmleScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerNarmleScreenPlay",
	planet = "rori",
	configuredMax = 70, -- MID tier

	wanderHubs = {
		{-5158.3, 80.0, -2260.5, 0, 15, 10},   -- militia checkpoint plaza
		{-5110.0, 80.2, -2452.8, 0, 15, 10},   -- southern guard post plaza
		{-4981.81, 80, -2318.97, 0, 15, 10},   -- junk dealer plaza, eastern edge
	},

	routeHubs = {
		{
			name = "starport_checkpoint_run",
			count = 10,
			points = {
				{-5304.54, 80.1132, -2213.02, 0, true},
				{-5285.3, 80.0, -2260.8, 0, true},
				{-5279.3, 80.0, -2252.8, 0, true},
			},
		},
		{
			name = "droid_loop_run",
			count = 10,
			points = {
				{-5154, 80, -2343, 0, false},
				{-5165, 80, -2348, 0, false},
				{-5166, 80, -2422, 0, false},
				{-5145, 80, -2333, 0, false},
				{-5117, 80, -2331, 0, true},
			},
		},
		{
			name = "guard_line_north_run",
			count = 10,
			points = {
				{-5025.1, 80.0, -2384.2, 0, false},
				{-4997.1, 80.0, -2384.2, 0, false},
				{-4951.6, 79.9, -2345.8, 0, true},
			},
		},
		{
			name = "tavern_approach_run",
			count = 10,
			points = {
				{-5256, 80, -2256, 0, true},
				{-5279.3, 80.0, -2252.8, 0, true},
			},
		},
	},
}

SimPlayerNarmleScreenPlay:registerCity()
