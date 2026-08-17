-- === swgdev custom: sim players ===
-- City data for Wayfar (Tatooine) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_wayfar.lua.

SimPlayerWayfarScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerWayfarScreenPlay",
	planet = "tatooine",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{-5128, 75, -6542, 0, 15, 8},  -- street junction near Tavern/Guild Hall cluster
		{-5219, 75, -6548, 0, 15, 7},  -- open ground near Cantina cluster
	},

	routeHubs = {
		{
			name = "tavern_cantina_run",
			count = 8,
			points = {
				{-5128, 75, -6542, 0, true},
				{-5140, 75, -6548, 0, true},
				{-5115, 75, -6537, 0, true},
			},
		},
		{
			name = "starport_approach_run",
			count = 7,
			points = {
				{-5050, 75, -6570, 0, false},
				{-5074, 75, -6545, 0, false},
				{-5085, 75, -6535, 0, false},
				{-5088, 75, -6509, 0, true},
			},
		},
	},
}

SimPlayerWayfarScreenPlay:registerCity()
