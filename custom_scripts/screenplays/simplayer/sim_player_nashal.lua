-- === swgdev custom: sim players ===
-- City data for Nashal (Talus) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/talus_nashal.lua.

SimPlayerNashalScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerNashalScreenPlay",
	planet = "talus",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{4437.59, 2, 5253.67, 0, 15, 8}, -- plaza near Starport / Guild Hall axis
		{4351.06, 2, 5305.44, 0, 15, 7}, -- street near Hotel/Cantina district
	},

	routeHubs = {
		{
			name = "starport_guildhall_run",
			count = 8,
			points = {
				{4453, 2, 5284, 0, false},
				{4426, 2, 5291, 0, false},
				{4411.4, 2, 5323.7, 0, false},
				{4418, 2, 5271, 0, true},
			},
		},
		{
			name = "hotel_cantina_run",
			count = 7,
			points = {
				{4373, 2, 5165, 0, true},
				{4364, 2, 5156, 0, true},
				{4353, 2, 5125, 0, true},
				{4363, 2, 5115, 0, true},
			},
		},
	},
}

SimPlayerNashalScreenPlay:registerCity()
