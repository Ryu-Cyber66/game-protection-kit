# Roblox: clone-detectie

Op Roblox kun je een kloon niet zelf "verbannen" — alleen Roblox doet takedowns.
Wat je wél kunt: **automatisch detecteren + waterdicht bewijs → snelle DMCA.**

## 1. De GameId-beacon (`beacon.lua`)

Elke Roblox-game heeft een vast `game.GameId`. De beacon controleert of je code
in jouw officiële game draait; zo niet, dan is het een kopie en meldt hij de
`PlaceId` aan jouw server.

Gebruik:
1. Zet `beacon.lua` als een **ModuleScript met de naam `CloneBeacon` in
   `ServerScriptService`** (alleen de server mag `HttpService` gebruiken). Een
   ModuleScript doet zelf niets: stap 4 roept hem aan.
2. Game Settings → Security → **Allow HTTP Requests** aan.
3. **Verplicht invullen in `CONFIG`:** `officialGameId` (jouw echte
   `game.GameId`) en `reportUrl` (jouw endpoint).
4. Roep in je eigen server-`Script` `verifyPlace()` aan en start je game alleen
   bij `true`:

   ```lua
   local beacon = require(game.ServerScriptService.CloneBeacon)
   if beacon.verifyPlace() then
       -- start hier je game
   end
   ```

> **Je moet dit zelf invullen.** In **Studio** stopt de beacon hard met een
> foutmelding als `officialGameId` leeg is — zo mis je het niet tijdens het
> testen. In een **live game** is hij fail-safe: niet ingevuld = uitgeschakeld
> (alleen een waarschuwing, game draait gewoon door), zodat een vergeten
> configuratie nooit je eigen game als kloon aanziet of een lege URL spamt.
> Staat alleen `reportUrl` leeg, dan detecteert hij nog wel maar meldt hij niet.

Je eigen `game.GameId` vind je in Studio (View → Properties op de game) of in de
URL van je game-pagina.

Kopieert iemand je hele place (place-theft), dan reist de beacon mee en krijg jij
automatisch de PlaceId van de kloon binnen (zie `../server/`).

## 2. Asset-ID's als watermerk (het bewijs)

Je geüploade assets (meshes, images, audio) hebben Roblox-asset-ID's die **op
jouw account staan**. Gebruikt een kloon jouw exacte asset-ID's, dan is dat
directe, door Roblox verifieerbare inbreuk → sterke DMCA (zie
`../docs/DMCA_TEMPLATE.md`).

Tip: houd een lijst van je eigen asset-ID's bij, zodat je snel kunt aantonen wat
van jou is.

## 3. Wat Roblox al voor je doet

- Server-`Script`s zijn **niet** te downloaden door spelers; alleen
  `LocalScript`s bereiken de client. Houd beslissende logica in
  `ServerScriptService` — dan valt er weinig te klonen.
- Een "kloon" is meestal geript art (zie punt 2) of een gelekt place-bestand
  (zie punt 1). Beperk team-create-toegang.

## Grenzen (Roblox ToS)

Detecteren, melden en je eigen code uitschakelen in een vreemde place mag.
Spelers griefen, backdoors of sabotage mag **niet** — dat keert zich tegen jou.
De beacon doet daarom niets anders dan detecteren, rapporteren en zichzelf
uitschakelen.
