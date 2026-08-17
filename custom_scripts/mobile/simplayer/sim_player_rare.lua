-- === swgdev custom: sim players ===
-- Rare-species sim player (wookiee / ithorian). No civilian dressgroup exists for
-- either species anywhere in stock content - only their bare, unclothed base species
-- mobile is used in retail (confirmed via ithorian_male.lua, patron_ithorian.lua,
-- wookiee_brawler.lua, etc, all of which do exactly this - no dressgroup, no wearable
-- outfit-piece equip). Selected at a low probability so seeing one is an event, not
-- commonplace - see SIMPLAYER_RARE_CHANCE in sim_player_coronet.lua.
-- Not a stock file - safe to delete this whole custom_scripts/mobile/simplayer/ folder
-- to fully remove the sim player feature.

swgdev_simplayer_rare = Creature:new {
	objectName = "@mob/creature_names:commoner",
	randomNameType = NAME_GENERIC,
	randomNameTag = true,
	mobType = MOB_NPC,
	socialGroup = "",
	faction = "",
	level = 4,
	chanceHit = 0.24,
	damageMin = 40,
	damageMax = 45,
	baseXp = 62,
	baseHAM = 113,
	baseHAMmax = 138,
	armor = 0,
	resists = {15,15,15,15,15,15,15,-1,-1},
	meatType = "",
	meatAmount = 0,
	hideType = "",
	hideAmount = 0,
	boneType = "",
	boneAmount = 0,
	milk = 0,
	tamingChance = 0,
	ferocity = 0,
	-- Targetable (so future dialogue/interaction hooks can work) but never
	-- damageable - see sim_player_wander.lua for the full rationale/precedent.
	pvpBitmask = NONE,
	creatureBitmask = HERD,
	optionsBitmask = AIENABLED + INVULNERABLE,
	diet = HERBIVORE,

	-- No dressgroup - bare species template, same pattern as retail's own
	-- ithorian_male.lua / wookiee_brawler.lua.
	templates = {"object/mobile/wookiee_male.iff", "object/mobile/wookiee_female.iff", "object/mobile/ithorian_male.iff"},
	lootGroups = {},

	primaryWeapon = "unarmed",
	secondaryWeapon = "none",
	conversationTemplate = "",

	primaryAttacks = brawlernovice,
	secondaryAttacks = {}
}

CreatureTemplates:addCreatureTemplate(swgdev_simplayer_rare, "swgdev_simplayer_rare")
