# Steam: build-/eigendomscheck (beacon-equivalent)

De Roblox-beacon werkt niet op Steam (andere engine, geen `game.GameId`). Dit is
het Steam-equivalent van hetzelfde idee: controleer dat je game onder de
**officiële Steam App ID** draait en dat de speler hem **bezit**, en meld
afwijkingen aan dezelfde report-server (`../server/`).

Twee voorbeelden, zelfde patroon en zelfde report-formaat:
- `SteamBeacon.cs` — **Unity + Steamworks.NET**
- `SteamBeacon.cpp` — **Unreal/C++ + Steamworks SDK** (Unreal HTTP-module)

De Steamworks SDK is taalonafhankelijk; voor een eigen engine gebruik je
dezelfde calls (`GetAppID`, `BIsSubscribedApp`).

## Gebruik (Unity + Steamworks.NET)

1. Installeer de **Steamworks SDK** en **Steamworks.NET** (met de standaard
   `SteamManager`).
2. Hang `SteamBeacon.cs` aan een GameObject in je eerste scene.
3. **Verplicht invullen:** `officialAppId` (jouw Steam App ID) en `reportUrl`
   (jouw endpoint).
4. Start je game-logica pas als de beacon niets afwijkends meldt.

> **Je moet dit zelf invullen.** In de **Unity Editor** geeft de beacon een harde
> foutmelding als `officialAppId` leeg is; in een **live build** is hij
> fail-safe (uitgeschakeld tot ingevuld), zodat vergeten config nooit je echte
> game blokkeert.

## Wat Steamworks je geeft

- `SteamUtils.GetAppID()` — onder welke App ID draait dit proces.
- `SteamApps.BIsSubscribedApp(appId)` — bezit de speler deze app.
- Daarnaast: Steam's DRM-wrapper en `SteamAPI_RestartAppIfNecessary`.

## Eerlijke grenzen

- Steam's DRM en client-side eigendoms-/build-checks zijn **te patchen**. Dit is
  een drempel, geen slot.
- De echte bescherming is **serverside-logica**: laat de server beslissende
  uitkomsten bepalen, dan levert een gekraakte client niets op.
- "Cloning" op Steam is vaak een reskin/namaak — daar helpt dit niet tegen; zie
  `../docs/ANTI_CLONING.md` en `../docs/DMCA_TEMPLATE.md`.
