-- === swgdev custom: sim players ===
-- City data for Kaadara (Naboo) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/naboo_kaadara.lua.

SimPlayerKaadaraScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerKaadaraScreenPlay",
	planet = "naboo",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{5208.8, -192, 6645, 0, 15, 8}, -- plaza between Starport doors and Hotel
		{5299, -191.4, 6757, 0, 15, 7}, -- street near trainer/informant cluster
	},

	routeHubs = {
		{
			name = "starport_hotel_run",
			count = 8,
			points = {
				{5189, -192, 6691, 0, false},
				{5200, -192, 6655, 0, false},
				{5205, -192, 6693, 0, false},
				{5236, -192, 6759, 0, true},
			},
		},
		{
			name = "informant_strip_run",
			count = 7,
			points = {
				{5180.9, -192, 6782.7, 0, true},
				{5163, -192, 6769, 0, true},
				{5182, -192, 6789, 0, true},
			},
		},
	},
}

SimPlayerKaadaraScreenPlay:registerCity()
