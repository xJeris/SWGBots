-- === swgdev custom: sim players ===
-- Server-wide budget coordinator for sim players across every starting city.
-- Each city (SimPlayerCityScreenPlay subclass, see sim_player_base.lua) reports
-- active/inactive to itself independently (player logged in/out or traveled), then
-- calls SimPlayerCoordinator:rebalanceAll() on any transition. This recomputes every
-- currently-active city's proportional share of SIMPLAYER_SERVER_CAP and calls each
-- one's rebalanceTo(newBudget), which tops up or trims that city's live population
-- to match.
--
-- Proportional, not first-come: if two cities are active and would together want
-- more than the server cap, EVERY active city gets scaled down evenly relative to
-- its own configuredMax, rather than whichever city activated first getting its full
-- allocation and the second getting whatever's left over. Chosen 2026-08-17 per user
-- preference ("proportional split").

-- Total sim players allowed live across the whole server at once, summed across all
-- active cities. Individual city tier caps (configuredMax, set per-city - see
-- sim_player_coronet.lua etc for the major/mid/minor values) can add up to more than
-- this if every city were active simultaneously - that's expected, the proportional
-- scaling below is exactly what handles that case rather than it being an error.
SIMPLAYER_SERVER_CAP = 1200

SimPlayerCoordinator = ScreenPlay:new {
	numberOfActs = 1,
	screenplayName = "SimPlayerCoordinator",
}

registerScreenPlay("SimPlayerCoordinator", true)

-- Reset the city registry at FILE-PARSE time (not :start() time) - :start() call
-- order across all of Core3's ~540 registered screenplays is not guaranteed to
-- match includeFile() load order, so resetting here instead guarantees every
-- city's registerCity() (called from its own file, immediately after this file
-- has already parsed - see screenplays.lua's load order: base, coordinator, then
-- every city) appends to a genuinely-empty list exactly once per boot. Doing this
-- reset in :start() instead was the actual root cause of a real bug (2026-08-17):
-- simplayer:cityCount grew across every restart (126 after ~10 boots, should have
-- been 13), because city :start() calls could run before the coordinator's :start()
-- had reset the counter, so registerCity()'s appends from previous boots survived.
writeData("simplayer:cityCount", 0)

function SimPlayerCoordinator:start()
end

-- Looks up every registered city (written by SimPlayerCityScreenPlay:registerCity())
-- and returns the list of screenplay name strings.
function SimPlayerCoordinator:getAllCities()
	local count = readData("simplayer:cityCount")
	local cities = {}

	for i = 1, count do
		cities[i] = readStringData("simplayer:city:" .. i)
	end

	return cities
end

-- Dispatches a global login/logout to every registered city, so playerTriggers.lua
-- only needs one line each rather than one per city (cities get added/removed here
-- without ever touching that stock file again).
function SimPlayerCoordinator:dispatchGlobalLogin(pPlayer)
	local cities = self:getAllCities()

	for i = 1, #cities do
		local pCity = _G[cities[i]]

		if (pCity ~= nil) then
			pCity:onGlobalPlayerLogin(pPlayer)
		end
	end
end

function SimPlayerCoordinator:dispatchGlobalLogout(pPlayer)
	local cities = self:getAllCities()

	for i = 1, #cities do
		local pCity = _G[cities[i]]

		if (pCity ~= nil) then
			pCity:onGlobalPlayerLogout(pPlayer)
		end
	end
end

-- Recomputes and applies budget for every active city. Called whenever any city's
-- active/inactive state changes (see SimPlayerCityScreenPlay:setActive()).
--
-- No getScreenPlay()/lookup-by-name function exists in Core3 (confirmed via
-- research - DirectorManager.cpp registers no such function). Every per-city
-- screenplay is a plain Lua global variable (e.g. SimPlayerCoronetScreenPlay),
-- and since every custom_scripts screenplay file loads into the same shared Lua
-- interpreter before this coordinator ever runs (same load-order guarantee stock
-- SpaceHelpers relies on for its own cross-file calls), _G[cityName] is the
-- correct and only way to resolve a city's screenplay object from its name
-- string - not a workaround, this is how createEvent/createObserver's own
-- string-based dispatch resolves targets internally too (LuaFunction just does
-- _G[play][key] under the hood).
function SimPlayerCoordinator:rebalanceAll()
	local cities = self:getAllCities()
	local activeCities = {}
	local totalConfiguredActive = 0

	for i = 1, #cities do
		local cityName = cities[i]

		if (readData(cityName .. ":active") == 1) then
			local pCity = _G[cityName]

			if (pCity ~= nil) then
				table.insert(activeCities, pCity)
				totalConfiguredActive = totalConfiguredActive + pCity.configuredMax
			end
		end
	end

	if (#activeCities == 0) then
		return
	end

	-- Only scale down if active cities would collectively exceed the server cap -
	-- otherwise every active city just gets its own full configuredMax, no scaling
	-- needed (the common case: 1-3 cities active at once, well under 1200 total).
	local scale = 1

	if (totalConfiguredActive > SIMPLAYER_SERVER_CAP) then
		scale = SIMPLAYER_SERVER_CAP / totalConfiguredActive
	end

	for i = 1, #activeCities do
		local pCity = activeCities[i]
		local newBudget = math.floor(pCity.configuredMax * scale)

		pCity:rebalanceTo(newBudget)
	end
end

-- Diagnostic only - call via console: runLuaFunction SimPlayerCoordinator:debugDump
function SimPlayerCoordinator:debugDump()
	local cities = self:getAllCities()
	local out = "cityCount=" .. #cities

	for i = 1, #cities do
		local name = cities[i]
		local active = readData(name .. ":active")
		local budget = readData(name .. ":currentBudget")
		local spawned = readData(name .. ":spawnedCount")
		local players = readData(name .. ":playerCount")

		out = out .. " | " .. name .. ":active=" .. tostring(active) ..
			",budget=" .. tostring(budget) ..
			",spawned=" .. tostring(spawned) ..
			",players=" .. tostring(players)
	end

	return out
end
