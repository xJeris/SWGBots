-- === swgdev custom: sim players ===
-- City data for Anchorhead (Tatooine) - MAJOR tier (classic starting city despite
-- sparse source data). All behavior lives in SimPlayerCityScreenPlay
-- (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_anchorhead.lua -
-- flagged as sparse during research (no landmark-commented mobiles table, data
-- reconstructed from patrolMobiles/patrolPoints/stationaryMobiles instead).

SimPlayerAnchorheadScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerAnchorheadScreenPlay",
	planet = "tatooine",
	configuredMax = 150, -- MAJOR tier

	wanderHubs = {
		{74.6127, 52, -5382.24, 0, 15, 18},   -- central town
		{150.383, 52, -5327.33, 0, 15, 18},   -- eastern edge
		{114.69, 52, -5404.19, 0, 15, 18},    -- southern area
		{-108.399, 65, -5298.05, 0, 15, 18},  -- western outpost cluster
		{-143.907, 65, -5335.05, 0, 15, 18},  -- western outpost cluster
	},

	routeHubs = {
		{
			name = "center_loop_run",
			count = 15,
			points = {
				{73, 52, -5329, 0, false},
				{65, 52, -5315, 0, false},
				{79, 52, -5327, 0, false},
				{74, 52, -5312, 0, true},
			},
		},
		{
			name = "tavern_approach_run",
			count = 15,
			points = {
				{69.6872, 52, -5349.47, 0, true},
				{55.2, 52.6, -5332.5, 0, false},
				{65.685, 52, -5349.49, 0, true},
			},
		},
		{
			name = "junk_dealer_run",
			count = 15,
			points = {
				{110.87, 52, -5428.19, 0, true},
				{123.6, 52, -5368, 0, false},
				{119, 52, -5395, 0, true},
			},
		},
		{
			name = "western_outpost_run",
			count = 15,
			points = {
				{-144, 65, -5301, 0, false},
				{-136, 65, -5313, 0, false},
				{-113, 65, -5309, 0, false},
				{-124, 65, -5323, 0, true},
			},
		},
	},
}

SimPlayerAnchorheadScreenPlay:registerCity()
