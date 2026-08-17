-- === swgdev custom: sim players ===
-- Landmark-route NPC. No customAiMap - movement is driven entirely by our own
-- screenplay (custom_scripts/screenplays/simplayer/sim_player_coronet.lua) via
-- AiAgent:setNextPosition(), walking fixed routes between named city landmarks.
-- Not a stock file - safe to delete this whole custom_scripts/mobile/simplayer/ folder
-- to fully remove the sim player feature.

swgdev_simplayer_route = Creature:new {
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

	templates = {"swgdev_simplayer_appearance"},
	lootGroups = {},

	primaryWeapon = "unarmed",
	secondaryWeapon = "none",
	conversationTemplate = "",

	primaryAttacks = brawlernovice,
	secondaryAttacks = {}
}

CreatureTemplates:addCreatureTemplate(swgdev_simplayer_route, "swgdev_simplayer_route")
