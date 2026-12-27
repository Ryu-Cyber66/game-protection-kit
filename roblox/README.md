# Roblox: clone-detectie

Op Roblox kun je een kloon niet zelf "verbannen" — alleen Roblox doet takedowns.
Wat je wél kunt: **automatisch detecteren + waterdicht bewijs → snelle DMCA.**

## 1. De GameId-beacon (`beacon.lua`)

Elke Roblox-game heeft een vast `game.GameId`. De beacon controleert of je code
in jouw officiële game draait; zo niet, dan is het een kopie en meldt hij de
`PlaceId` aan jouw server.

Gebruik:
1. Zet `beacon.lua` als een **Script in `ServerScriptService`** (alleen
   server-scripts mogen `HttpService` gebruiken).
2. Game Settings → Security → **Allow HTTP Requests** aan.
3. **Verplicht invullen in `CONFIG`:** `officialGameId` (jouw echte
   `game.GameId`) en `reportUrl` (jouw endpoint).
4. Roep in je bootstrap `verifyPlace()` aan en start je game alleen bij `true`.

> **Fail-safe:** zolang `officialGameId` op `0` staat (niet ingevuld), is de
> beacon **uitgeschakeld** — hij logt alleen een waarschuwing en geeft `true`
> terug. Zo kan een vergeten configuratie nooit je eigen game uitschakelen of
> een lege URL spammen. Staat `reportUrl` leeg, dan detecteert hij nog wel maar
> meldt hij niet.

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
