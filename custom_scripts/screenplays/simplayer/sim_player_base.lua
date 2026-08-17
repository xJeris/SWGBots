-- === swgdev custom: sim players ===
-- Shared base for every per-city sim player screenplay. Each city
-- (sim_player_coronet.lua, sim_player_theed.lua, ...) is a small data-only file
-- that does `SimPlayerCityScreenPlay:new{...city-specific fields...}` and
-- `registerScreenPlay(cityScreenplayName, true)` - all behavior (spawning, patrol
-- movement, population lifecycle, rare-species roll) lives here once, inherited via
-- Lua's standard metatable :new() chain (same pattern stock CityScreenPlay uses for
-- corellia_coronet.lua etc - not a novel mechanism).
--
-- Each city screenplay must still be independently registered with its own
-- screenplayName, since Core3's createEvent/createObserver dispatch by string name
-- lookup against the registered screenplay table - inheritance gives every city its
-- own copy of the method behavior, but each needs its own identity for callbacks to
-- resolve to the right city's data (wanderHubs/routeHubs/currentBudget etc, which are
-- per-instance fields, not shared).
--
-- Population budget is NOT simply "spawn configuredMax always" - see
-- sim_player_coordinator.lua for the server-wide proportional cap this cooperates
-- with. A city's actual live count is `currentBudget`, which the coordinator can
-- lower (partial despawn) or raise (top-up spawn) at any time based on how many
-- other cities are simultaneously active.

-- Chance (0-100) that a given spawn slot uses the rare wookiee/ithorian template
-- instead of the normal 8-species pool. Easy to tune - just change this number.
SIMPLAYER_RARE_CHANCE = 5

-- Jitter radius (meters) applied to every route waypoint so NPCs sharing a route
-- fan out instead of walking in a single-file line along identical coordinates, and
-- don't stack shoulder-to-shoulder when converging on a shared loiter point.
SIMPLAYER_ROUTE_JITTER = 8

SimPlayerCityScreenPlay = ScreenPlay:new {
	numberOfActs = 1,
	screenplayName = "SimPlayerCityScreenPlay", -- overridden per city

	planet = "",
	wanderTemplate = "swgdev_simplayer_wander",
	routeTemplate = "swgdev_simplayer_route",
	rareTemplate = "swgdev_simplayer_rare",

	-- configuredMax: this city's own tier cap (150 major / 70 mid / 30 minor),
	-- set per-city. currentBudget: what the coordinator has actually allocated to
	-- this city right now (<= configuredMax, scaled down when multiple cities are
	-- simultaneously active and the server-wide cap would otherwise be exceeded).
	configuredMax = 0,

	wanderHubs = {},
	routeHubs = {},
}

-- === Registration helper =====================================================
-- Called once per city file instead of a bare registerScreenPlay(), so the
-- coordinator (sim_player_coordinator.lua) knows every city that exists without
-- needing a hardcoded list duplicated in two places.
--
-- Defensively idempotent - checks for an existing entry with this exact
-- screenplayName before appending, so even if something ever calls this twice
-- for the same city in one boot (or the coordinator's file-parse-time registry
-- reset, see sim_player_coordinator.lua, somehow doesn't run first) a duplicate
-- registration can't silently accumulate. The registry reset happening at the
-- right time is the primary fix for the 2026-08-17 duplicate-registration bug;
-- this is the second, cheaper layer of protection on top of that.
function SimPlayerCityScreenPlay:registerCity()
	registerScreenPlay(self.screenplayName, true)

	local cityCount = readData("simplayer:cityCount")

	for i = 1, cityCount do
		if (readStringData("simplayer:city:" .. i) == self.screenplayName) then
			return
		end
	end

	cityCount = cityCount + 1

	writeData("simplayer:cityCount", cityCount)
	writeStringData("simplayer:city:" .. cityCount, self.screenplayName)
end

function SimPlayerCityScreenPlay:start()
	if (not isZoneEnabled(self.planet)) then
		return
	end

	-- Despawn anything left tracked from a previous boot BEFORE resetting the
	-- counters below, so a leftover spawned-NPC list (e.g. from a server crash,
	-- or the duplicate-registration bug fixed 2026-08-17) can't leak orphaned
	-- NPCs that nothing tracks afterward. Cheap no-op on a clean boot (count=0).
	self:despawnAll()

	writeData(self.screenplayName .. ":playerCount", 0)
	writeData(self.screenplayName .. ":active", 0)
	writeData(self.screenplayName .. ":currentBudget", 0)
	writeData(self.screenplayName .. ":spawnedCount", 0)
end

-- === Population lifecycle (per-city active/inactive tracking) ===============
--
-- No zone-wide player-count query exists in Core3 (confirmed via research - neither
-- Zone/ZoneServer nor PlayerManager expose one to Lua), and there's no way to attach
-- a LOGGEDIN observer to a player before their first login (chicken-and-egg - the
-- observer needs a player object reference that doesn't exist yet). So this is driven
-- by playerTriggers.lua's global PlayerTriggers:playerLoggedIn/playerLoggedOut hooks
-- (called by C++ directly on every login/logout, before any observer fires) - see the
-- "-- swgdev custom: sim players" lines added to that stock file, which loop over
-- every registered city and call its onGlobalPlayerLogin/onGlobalPlayerLogout. A
-- per-player ZONESWITCHED observer (registered from the same global hook) covers
-- travel between cities/planets after the initial login.

function SimPlayerCityScreenPlay:onGlobalPlayerLogin(pPlayer)
	if (pPlayer == nil) then
		return
	end

	local pOid = SceneObject(pPlayer):getObjectID()
	local observerKey = pOid .. ":simplayerZoneSwitchObserved:" .. self.screenplayName

	if (readData(observerKey) ~= 1) then
		writeData(observerKey, 1)
		createObserver(ZONESWITCHED, self.screenplayName, "onPlayerZoneSwitched", pPlayer)
	end

	if (SceneObject(pPlayer):getZoneName() == self.planet) then
		self:incrementPlayerCount()
	end
end

function SimPlayerCityScreenPlay:onGlobalPlayerLogout(pPlayer)
	if (pPlayer == nil) then
		return
	end

	if (SceneObject(pPlayer):getZoneName() == self.planet) then
		self:decrementPlayerCount()
	end
end

function SimPlayerCityScreenPlay:onPlayerZoneSwitched(pPlayer, nill, zoneNameHash)
	if (pPlayer == nil) then
		return 0
	end

	local wasOnThisPlanet = (SceneObject(pPlayer):getZoneName() == self.planet)
	local goingToThisPlanet = (zoneNameHash == getHashCode(self.planet))

	if (wasOnThisPlanet and not goingToThisPlanet) then
		self:decrementPlayerCount()
	elseif (not wasOnThisPlanet and goingToThisPlanet) then
		self:incrementPlayerCount()
	end

	return 0
end

function SimPlayerCityScreenPlay:incrementPlayerCount()
	local count = readData(self.screenplayName .. ":playerCount") + 1

	writeData(self.screenplayName .. ":playerCount", count)

	if (count == 1) then
		self:setActive(true)
	end
end

function SimPlayerCityScreenPlay:decrementPlayerCount()
	local count = readData(self.screenplayName .. ":playerCount") - 1

	if (count < 0) then
		count = 0
	end

	writeData(self.screenplayName .. ":playerCount", count)

	if (count == 0) then
		self:setActive(false)
	end
end

-- Marks this city active/inactive and asks the coordinator to recompute every
-- active city's budget (this city included) - the coordinator calls back into
-- rebalanceTo() with each city's new allocation once it's done the math.
function SimPlayerCityScreenPlay:setActive(shouldBeActive)
	local isActive = (readData(self.screenplayName .. ":active") == 1)

	if (shouldBeActive == isActive) then
		return
	end

	writeData(self.screenplayName .. ":active", shouldBeActive and 1 or 0)

	SimPlayerCoordinator:rebalanceAll()
end

-- === Rebalancing (called by the coordinator) =================================
--
-- Moves this city's live population toward newBudget - spawns more if under
-- budget, despawns the excess (oldest-tracked-first, arbitrary but simple) if
-- over budget. A city going inactive calls this with newBudget = 0, which is
-- just the despawn-everything case.
function SimPlayerCityScreenPlay:rebalanceTo(newBudget)
	local currentBudget = readData(self.screenplayName .. ":currentBudget")

	writeData(self.screenplayName .. ":currentBudget", newBudget)

	if (newBudget > currentBudget) then
		self:topUpSpawns(newBudget - currentBudget)
	elseif (newBudget < currentBudget) then
		self:trimSpawns(currentBudget - newBudget)
	end
end

-- === Spawning =================================================================

-- Picks the normal 8-species wander/route template, or (SIMPLAYER_RARE_CHANCE%
-- chance) the rare wookiee/ithorian template. Rare spawns always use wander
-- behavior - no retail precedent found for wookiee/ithorian walking a scripted
-- route, so keeping them stationary-ish/idle is the lower-risk choice.
function SimPlayerCityScreenPlay:rollTemplate(normalTemplate)
	if (getRandomNumber(1, 100) <= SIMPLAYER_RARE_CHANCE) then
		return self.rareTemplate, true
	end

	return normalTemplate, false
end

function SimPlayerCityScreenPlay:trackSpawned(pMobile)
	if (pMobile == nil) then
		return
	end

	local count = readData(self.screenplayName .. ":spawnedCount") + 1

	writeData(self.screenplayName .. ":spawnedCount", count)
	writeData(self.screenplayName .. ":spawned:" .. count, SceneObject(pMobile):getObjectID())
end

-- Spawns `amount` new NPCs, split proportionally across this city's configured
-- wander/route hubs the same way a full-budget spawn would, just scaled down.
-- Used both for the initial 0->budget spawn and for topping up an already-active
-- city when the coordinator raises its allocation.
function SimPlayerCityScreenPlay:topUpSpawns(amount)
	if (amount <= 0) then
		return
	end

	local totalConfigured = self:totalConfiguredCount()

	if (totalConfigured <= 0) then
		return
	end

	local remaining = amount

	for i = 1, #self.wanderHubs do
		local hub = self.wanderHubs[i]
		local share = math.floor((hub[6] / totalConfigured) * amount)

		share = math.min(share, remaining)
		self:spawnWanderCount(hub, share)
		remaining = remaining - share
	end

	for i = 1, #self.routeHubs do
		if (remaining <= 0) then
			break
		end

		local route = self.routeHubs[i]
		local share = math.floor((route.count / totalConfigured) * amount)

		share = math.min(share, remaining)

		for n = 1, share do
			self:spawnRouteMobile(route)
		end

		remaining = remaining - share
	end

	-- Any leftover from integer rounding goes to the first wander hub, if any.
	if (remaining > 0 and #self.wanderHubs > 0) then
		self:spawnWanderCount(self.wanderHubs[1], remaining)
	end
end

function SimPlayerCityScreenPlay:totalConfiguredCount()
	local total = 0

	for i = 1, #self.wanderHubs do
		total = total + self.wanderHubs[i][6]
	end

	for i = 1, #self.routeHubs do
		total = total + self.routeHubs[i].count
	end

	return total
end

function SimPlayerCityScreenPlay:spawnWanderCount(hub, count)
	local hx, hz, hy, hcell, hradius = hub[1], hub[2], hub[3], hub[4], hub[5]

	for n = 1, count do
		local offsetX = hx + getRandomNumber(-hradius, hradius)
		local offsetY = hy + getRandomNumber(-hradius, hradius)
		local heading = getRandomNumber(0, 359)
		local template = self:rollTemplate(self.wanderTemplate)

		local pMobile = spawnMobile(self.planet, template, 0, offsetX, hz, offsetY, heading, hcell)

		self:trackSpawned(pMobile)
	end
end

function SimPlayerCityScreenPlay:jitterPoint(point)
	local jitterX = getRandomNumber(-SIMPLAYER_ROUTE_JITTER, SIMPLAYER_ROUTE_JITTER)
	local jitterY = getRandomNumber(-SIMPLAYER_ROUTE_JITTER, SIMPLAYER_ROUTE_JITTER)

	return point[1] + jitterX, point[2], point[3] + jitterY, point[4]
end

function SimPlayerCityScreenPlay:spawnRouteMobile(route)
	local points = route.points
	local startPoint = points[getRandomNumber(1, #points)]
	local heading = getRandomNumber(0, 359)
	local sx, sz, sy, scell = self:jitterPoint(startPoint)
	local template, isRare = self:rollTemplate(self.routeTemplate)

	-- Rare template has no route-walking precedent - spawn it as a stationary
	-- wander-style idle NPC at this point instead of assigning it a route.
	if (isRare) then
		local pMobile = spawnMobile(self.planet, self.rareTemplate, 0, sx, sz, sy, heading, scell)

		self:trackSpawned(pMobile)
		return
	end

	local pMobile = spawnMobile(self.planet, template, 0, sx, sz, sy, heading, scell)

	self:trackSpawned(pMobile)

	if (pMobile == nil) then
		return
	end

	local pOid = SceneObject(pMobile):getObjectID()

	CreatureObject(pMobile):setPvpStatusBitmask(0)
	AiAgent(pMobile):addObjectFlag(AI_STATIONARY)

	writeStringData(pOid .. ":simRoute", route.name)
	writeData(pOid .. ":simRouteLoc", 1)
	writeStringData(pOid .. ":simScreenplay", self.screenplayName)

	-- Wide spread on the first move so many NPCs spawned back-to-back on the same
	-- route don't all set off within seconds of each other and walk as a visible
	-- pack - see routeDestinationReached()'s per-leg jitter for the ongoing fix.
	createEvent(getRandomNumber(5, 120) * 1000, self.screenplayName, "routePatrol", pMobile, "")
	createObserver(DESTINATIONREACHED, self.screenplayName, "routeDestinationReached", pMobile)
end

-- === Despawning / trimming ====================================================

-- Despawns `amount` currently-tracked NPCs (oldest-spawned-first), used when the
-- coordinator lowers this city's budget rather than zeroing it entirely.
function SimPlayerCityScreenPlay:trimSpawns(amount)
	local count = readData(self.screenplayName .. ":spawnedCount")
	local removed = 0
	local i = 1

	while (removed < amount and i <= count) do
		local key = self.screenplayName .. ":spawned:" .. i
		local objectId = readData(key)

		if (objectId ~= nil and objectId ~= 0) then
			local pMobile = getSceneObject(objectId)

			if (pMobile ~= nil) then
				SceneObject(pMobile):destroyObjectFromWorld()
			end

			writeData(key, 0)
			removed = removed + 1
		end

		i = i + 1
	end

	self:compactSpawnList()
end

function SimPlayerCityScreenPlay:despawnAll()
	local count = readData(self.screenplayName .. ":spawnedCount")

	for i = 1, count do
		local key = self.screenplayName .. ":spawned:" .. i
		local objectId = readData(key)

		if (objectId ~= nil and objectId ~= 0) then
			local pMobile = getSceneObject(objectId)

			if (pMobile ~= nil) then
				SceneObject(pMobile):destroyObjectFromWorld()
			end
		end

		writeData(key, 0)
	end

	writeData(self.screenplayName .. ":spawnedCount", 0)
end

-- Rewrites the spawned:N list to close gaps left by trimSpawns() removing
-- entries from the middle/front, so spawnedCount stays an accurate, dense count
-- rather than growing unbounded with dead slots over repeated rebalances.
function SimPlayerCityScreenPlay:compactSpawnList()
	local count = readData(self.screenplayName .. ":spawnedCount")
	local writeIndex = 0

	for i = 1, count do
		local key = self.screenplayName .. ":spawned:" .. i
		local objectId = readData(key)

		if (objectId ~= nil and objectId ~= 0) then
			writeIndex = writeIndex + 1

			if (writeIndex ~= i) then
				writeData(self.screenplayName .. ":spawned:" .. writeIndex, objectId)
				writeData(key, 0)
			end
		end
	end

	writeData(self.screenplayName .. ":spawnedCount", writeIndex)
end

-- === Route patrol logic (mechanics adapted from stock CityScreenPlay) ========

function SimPlayerCityScreenPlay:findRoute(routeName)
	for i = 1, #self.routeHubs do
		if (self.routeHubs[i].name == routeName) then
			return self.routeHubs[i]
		end
	end

	return nil
end

function SimPlayerCityScreenPlay:routePatrol(pMobile)
	if (pMobile == nil or CreatureObject(pMobile):isDead()) then
		return
	end

	local pOid = SceneObject(pMobile):getObjectID()
	local routeName = readStringData(pOid .. ":simRoute")
	local route = self:findRoute(routeName)

	if (route == nil) then
		return
	end

	local points = route.points
	local currentLoc = readData(pOid .. ":simRouteLoc")
	local nextPoint

	if (currentLoc >= #points) then
		nextPoint = points[1]
	else
		nextPoint = points[currentLoc + 1]
	end

	local nx, nz, ny, ncell = self:jitterPoint(nextPoint)

	AiAgent(pMobile):setNextPosition(nx, nz, ny, ncell)
end

function SimPlayerCityScreenPlay:routeDestinationReached(pMobile)
	if (pMobile == nil) then
		return 0
	end

	local pOid = SceneObject(pMobile):getObjectID()
	local routeName = readStringData(pOid .. ":simRoute")
	local route = self:findRoute(routeName)

	if (route == nil) then
		return 0
	end

	local points = route.points
	local currentLoc = readData(pOid .. ":simRouteLoc")

	if (currentLoc >= #points) then
		writeData(pOid .. ":simRouteLoc", 1)
	else
		writeData(pOid .. ":simRouteLoc", currentLoc + 1)
	end

	local currentPoint = points[currentLoc]
	local delay = currentPoint[5]

	if (delay) then
		local delayTime = getRandomNumber(30, 60)

		createEvent(delayTime * 1000, self.screenplayName, "routePatrol", pMobile, "")
		AiAgent(pMobile):setWait(delayTime)
	else
		-- Jittered even on non-loiter legs, otherwise NPCs that desynced at spawn
		-- can drift back into a visible pack over several legs of a short route.
		createEvent(getRandomNumber(3, 12) * 1000, self.screenplayName, "routePatrol", pMobile, "")
	end

	return 0
end
