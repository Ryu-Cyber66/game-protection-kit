--!strict
-- Clone-beacon voor Roblox.
--
-- Doel: detecteren wanneer JOUW code in een VREEMDE place draait (een gekloonde
-- of gestolen kopie), dat melden aan je eigen server, en optioneel je eigen
-- functionaliteit daar niet starten.
--
-- Plaats dit als een ModuleScript "CloneBeacon" in ServerScriptService (alleen
-- de server mag HttpService gebruiken) en roep verifyPlace() aan vanuit je eigen
-- server-Script; een ModuleScript doet zelf niets. Zet HttpService > "Allow HTTP
-- Requests" aan in Game Settings. Voorbeeld van dat Script:
--
--   local beacon = require(game.ServerScriptService.CloneBeacon)
--   if beacon.verifyPlace() then
--       -- start hier je game
--   end
--
-- ⚠️ VERPLICHT INVULLEN voor gebruik: officialGameId én reportUrl. Zolang die
-- niet zijn ingevuld, doet de beacon NIETS (fail-safe) behalve een waarschuwing
-- loggen — zo kan een vergeten configuratie nooit je eigen game uitschakelen.
--
-- BINNEN ROBLOX' TOS: dit detecteert, meldt en schakelt je eigen code uit in een
-- vreemde place. Spelers griefen, backdoors of sabotage is NIET toegestaan en
-- keert zich tegen je. De "ban" komt van Roblox na jouw melding.

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local CONFIG = {
	officialGameId = 0,   -- << VERPLICHT: jouw echte game.GameId (0 = niet ingevuld)
	reportUrl = "",       -- << VERPLICHT om te melden: jouw endpoint ("" = niet melden)
	disableInForeignPlace = true, -- je eigen logica niet starten in een kopie
}

local function isConfigured(): boolean
	return CONFIG.officialGameId ~= 0
end

local function isOfficial(): boolean
	return game.GameId == CONFIG.officialGameId
end

local function reportClone()
	if CONFIG.reportUrl == "" then
		return -- geen endpoint ingesteld: niets te melden
	end
	-- pcall: een mislukte melding mag je game nooit laten crashen.
	pcall(function()
		HttpService:PostAsync(
			CONFIG.reportUrl,
			HttpService:JSONEncode({
				placeId = game.PlaceId,
				gameId = game.GameId,
				creatorId = game.CreatorId,
				creatorType = tostring(game.CreatorType),
				placeVersion = game.PlaceVersion,
				source = "roblox",
				at = os.time(),
			}),
			Enum.HttpContentType.ApplicationJson
		)
	end)
end

-- Publieke hook: roep dit aan vanuit je game-bootstrap. Geeft true terug als je
-- game mag starten, false alleen in een bevestigde kopie.
local function verifyPlace(): boolean
	if not isConfigured() then
		local msg = "[clone-beacon] CONFIG.officialGameId is niet ingevuld. Vul je GameId (en reportUrl) in."
		if RunService:IsStudio() then
			-- In Studio: hard stoppen, zodat je dit tijdens het testen NIET mist.
			error(msg, 0)
		end
		-- Live: fail-safe — NOOIT de echte game uitschakelen of een lege URL spammen.
		warn(msg .. " Beacon uitgeschakeld (fail-safe).")
		return true
	end

	if isOfficial() then
		return true
	end

	-- Bevestigde kopie.
	reportClone()
	if CONFIG.disableInForeignPlace then
		warn("[clone-beacon] Niet-officiele place gedetecteerd; eigen logica niet gestart.")
		return false
	end
	return true
end

return {
	verifyPlace = verifyPlace,
	isOfficial = isOfficial,
	isConfigured = isConfigured,
}
