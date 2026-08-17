-- === swgdev custom: sim players ===
-- City data for Restuss (Rori) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/rori_restuss.lua.

SimPlayerRestussScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerRestussScreenPlay",
	planet = "rori",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{5162, 80, 5688, 0, 15, 8},    -- plaza outside Starport
		{5389.9, 80, 5674.2, 0, 15, 7}, -- street near First Brigade camp
	},

	routeHubs = {
		{
			name = "starport_approach_run",
			count = 8,
			points = {
				{5117, 80, 5696, 0, false},
				{5135.6, 80, 5688.2, 0, false},
				{5162.2, 80, 5688.4, 0, true},
				{5183.2, 80, 5697.6, 0, false},
			},
		},
		{
			name = "market_street_run",
			count = 7,
			points = {
				{5239, 80, 5616, 0, false},
				{5172, 80, 5624, 0, false},
				{5164, 80, 5621, 0, false},
				{5139, 80, 5627, 0, true},
			},
		},
	},
}

SimPlayerRestussScreenPlay:registerCity()
