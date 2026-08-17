-- === swgdev custom: sim players ===
-- Ambient wander-hub NPC. Uses stock "cityPatrol" AI (random patrol points within a
-- radius of its spawn/home location) - no scripted route, just background loitering.
-- Not a stock file - safe to delete this whole custom_scripts/mobile/simplayer/ folder
-- to fully remove the sim player feature.

swgdev_simplayer_wander = Creature:new {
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
	-- damageable - INVULNERABLE is checked independently of pvpBitmask/ATTACKABLE
	-- (with OR logic, so it wins as a safety net too), same pattern retail uses on
	-- e.g. luke_skywalker_city_control.lua. No ATTACKABLE at all, so there's no
	-- combat-legality path to begin with.
	pvpBitmask = NONE,
	creatureBitmask = HERD,
	optionsBitmask = AIENABLED + INVULNERABLE,
	diet = HERBIVORE,
	customAiMap = "cityPatrol",

	templates = {"swgdev_simplayer_appearance"},
	lootGroups = {},

	primaryWeapon = "unarmed",
	secondaryWeapon = "none",
	conversationTemplate = "",

	primaryAttacks = brawlernovice,
	secondaryAttacks = {}
}

CreatureTemplates:addCreatureTemplate(swgdev_simplayer_wander, "swgdev_simplayer_wander")
