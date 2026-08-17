-- === swgdev custom: sim players ===
-- City data for Mos Eisley (Tatooine) - MAJOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/tatooine_mos_eisley.lua.

SimPlayerMosEisleyScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerMosEisleyScreenPlay",
	planet = "tatooine",
	configuredMax = 150, -- MAJOR tier

	wanderHubs = {
		{3520.67, 5, -4822.73, 0, 15, 15},   -- outside Starport
		{3525.6, 5.0, -4799.7, 0, 15, 15},   -- front plaza cluster
		{3385.18, 4.68287, -4792.87, 0, 15, 15}, -- central city plaza
		{3421, 5, -4954.63, 0, 15, 15},      -- southern plaza
		{3247.46, 4.9251, -4842.99, 0, 15, 15}, -- western district plaza
	},

	routeHubs = {
		{
			name = "starport_run",
			count = 15,
			points = {
				{3520.67, 5, -4822.73, 0, true},
				{3525.6, 5.0, -4799.7, 0, true},
				{3532.96, 5, -4788.08, 0, true},
			},
		},
		{
			name = "cantina_row_run",
			count = 15,
			points = {
				{3247.46, 5, -4841.69, 0, true},
				{3211.43, 5, -4751.8, 0, true},
			},
		},
		{
			name = "despot_guildhall_run",
			count = 15,
			points = {
				{3358.7, 5, -4779.7, 0, true},
				{3356.9, 5, -4780, 0, false},
				{3357.1, 5, -4839.6, 0, true},
			},
		},
		{
			name = "jawa_trade_run",
			count = 15,
			points = {
				{3472.22, 5, -4918.59, 0, false},
				{3470.22, 5, -4918.59, 0, false},
				{3488.01, 5, -4884.73, 0, true},
			},
		},
		{
			name = "npc_1_street_run",
			count = 15,
			points = {
				{3377, 4, -4753, 0, false},
				{3353, 5, -4747, 0, false},
				{3299, 5, -4710, 0, false},
				{3297, 5, -4699, 0, true},
			},
		},
	},
}

SimPlayerMosEisleyScreenPlay:registerCity()
