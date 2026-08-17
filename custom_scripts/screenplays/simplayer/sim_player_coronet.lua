-- === swgdev custom: sim players ===
-- City data for Coronet (Corellia) - MAJOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_coronet.lua's own
-- npc_*/mobiles landmark clusters (starport, cantina, hotel/bank, med center, gate).

SimPlayerCoronetScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerCoronetScreenPlay",
	planet = "corellia",
	configuredMax = 150, -- MAJOR tier

	-- Wander hubs: {x, z, y, cell, radius, count}
	wanderHubs = {
		{-40, 28, -4521, 0, 15, 15},   -- near npc_1 route (city street)
		{-195, 28, -4451, 0, 15, 15},  -- near npc_4 route (city street)
		{-306, 28, -4600, 0, 15, 15},  -- near npc_7 route (city street)
		{-350, 28, -4287, 0, 15, 15},  -- near npc_8 route (city street)
		{69, 28, -4568, 0, 15, 15},    -- near npc_10 route / starport approach
	},

	-- Landmark routes: named list of {x, z, y, cell, delayAtNextPoint} waypoints
	routeHubs = {
		{
			name = "starport_run",
			count = 15,
			points = {
				{-105, 28, -4665, 0, true},
				{-77, 28, -4637, 0, true},
				{-178.575, 28, -4689.35, 0, true},
			},
		},
		{
			name = "cantina_run",
			count = 15,
			points = {
				{-26, 28, -4558, 0, false},
				{20, 28, -4599, 0, true},
				{-8, 28, -4614, 0, true},
			},
		},
		{
			name = "hotel_bank_run",
			count = 15,
			points = {
				{-92, 28, -4471, 0, false},
				{-36, 28, -4476, 0, true},
				{-69, 28, -4548, 0, true},
			},
		},
		{
			name = "med_center_run",
			count = 15,
			points = {
				{-258, 28, -4620, 0, true},
				{-258, 28, -4533, 0, true},
			},
		},
		{
			name = "gate_run",
			count = 15,
			points = {
				{-357, 28, -4267, 0, true},
				{-410, 28, -4238, 0, true},
				{-396, 28, -4209, 0, true},
			},
		},
	},
}

SimPlayerCoronetScreenPlay:registerCity()
