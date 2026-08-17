-- === swgdev custom: sim players ===
-- City data for Kor Vella (Corellia) - MID tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_kor_vella.lua. Note:
-- city spans two elevation tiers (z~31 south/starport, z~86 north core) - routes
-- kept within one tier each to avoid a route trying to walk through a ramp/wall.

SimPlayerKorVellaScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerKorVellaScreenPlay",
	planet = "corellia",
	configuredMax = 70, -- MID tier

	wanderHubs = {
		{-3118.55, 31, 2783.4, 0, 15, 10},   -- outside Starport
		{-3100.88, 31, 2890.25, 0, 15, 10},  -- CorSec plaza cluster
		{-3591.74, 86, 3179.01, 0, 15, 10},  -- northern district plaza (upper tier)
	},

	routeHubs = {
		{
			name = "starport_corsec_run",
			count = 10,
			points = {
				{-3118.55, 31, 2783.4, 0, true},
				{-3130.41, 31, 2973.96, 0, true},
				{-3100.88, 31, 2889.15, 0, true},
			},
		},
		{
			name = "trainer_row_run",
			count = 10,
			points = {
				{-3164, 31, 2791, 0, false},
				{-3124, 31, 2791, 0, false},
				{-3147, 31, 2792, 0, false},
				{-3130, 31, 2791, 0, true},
			},
		},
		{
			name = "named_npc_corner_run",
			count = 10,
			points = {
				{-3143.7, 31, 2803.73, 0, true},
				{-3145.32, 31, 2803.95, 0, false},
				{-3144.67, 31, 2806.06, 0, true},
			},
		},
		{
			name = "north_core_run",
			count = 10,
			points = {
				{-3378, 86, 3173, 0, false},
				{-3388, 86, 3163, 0, false},
				{-3279, 86, 3114, 0, false},
				{-3364, 86, 3151, 0, true},
			},
		},
	},
}

SimPlayerKorVellaScreenPlay:registerCity()
