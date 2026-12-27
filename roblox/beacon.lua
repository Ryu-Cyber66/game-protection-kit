--!strict
-- Clone-beacon voor Roblox.
--
-- Doel: detecteren wanneer JOUW code in een VREEMDE place draait (een gekloonde
-- of gestolen kopie), dat melden aan je eigen server, en optioneel je eigen
-- functionaliteit daar niet starten.
--
-- Plaats dit als een Script in ServerScriptService (alleen server-scripts mogen
-- HttpService gebruiken). Zet HttpService > "Allow HTTP Requests" aan in Game
-- Settings.
--
-- BINNEN ROBLOX' TOS: dit detecteert, meldt en schakelt je eigen code uit in een
-- vreemde place. Het griefen van spelers, backdoors of sabotage is NIET
-- toegestaan en keert zich tegen je. De "ban" komt van Roblox na jouw melding.

local HttpService = game:GetService("HttpService")

local CONFIG = {
	officialGameId = 0,                       -- << vul je echte game.GameId in
	reportUrl = "https://JOUWSERVER.dev/clone-report", -- << jouw endpoint
	disableInForeignPlace = true,             -- je eigen logica niet starten in een kopie
}

local function isOfficial(): boolean
	return game.GameId == CONFIG.officialGameId
end

local function reportClone()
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
				at = os.time(),
			}),
			Enum.HttpContentType.ApplicationJson
		)
	end)
end

-- Publieke hook: roep dit aan vanuit je game-bootstrap. Geeft true terug als de
-- place officieel is (start je game), false als het een kopie is.
local function verifyPlace(): boolean
	if isOfficial() then
		return true
	end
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
}
