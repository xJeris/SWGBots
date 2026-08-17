-- === swgdev custom: sim players ===
-- City data for Vreni Island (Corellia) - MINOR tier. All behavior lives in
-- SimPlayerCityScreenPlay (sim_player_base.lua) - this file is just coordinates.
-- Coordinates sourced from stock screenplays/cities/corellia_vreni_island.lua -
-- flagged as the sparsest of all 13 cities researched (smallest mobiles table,
-- almost all named/social NPCs are interior-cell only, thin outdoor presence by
-- design - GCW-outpost feel). Deliberately low-density even for MINOR tier.

SimPlayerVreniIslandScreenPlay = SimPlayerCityScreenPlay:new {
	screenplayName = "SimPlayerVreniIslandScreenPlay",
	planet = "corellia",
	configuredMax = 30, -- MINOR tier

	wanderHubs = {
		{-5428.59, 24.1, -6228.31, 0, 15, 8}, -- central plaza
		{-5551.88, 23.4, -6221.48, 0, 15, 7}, -- southeastern plaza
	},

	routeHubs = {
		{
			name = "npc_patrol_run",
			count = 8,
			points = {
				{-5519, 23, -6224, 0, false},
				{-5503, 23, -6224, 0, false},
				{-5490, 23, -6241, 0, true},
			},
		},
		{
			name = "droid_district_run",
			count = 7,
			points = {
				{-5696, 14.6, -6154.2, 0, false},
				{-5693, 14.6, -6163, 0, false},
				{-5688, 14.6, -6180, 0, false},
				{-5673, 14.6, -6180, 0, true},
			},
		},
	},
}

SimPlayerVreniIslandScreenPlay:registerCity()
