# Changelog

Dit project volgt [Semantic Versioning](https://semver.org/lang/nl/).

## [1.0.1] — 2026-12-27

### Fixes
- `roblox/` — de beacon is een ModuleScript: de uitleg zei "Script", maar dan
  deed hij niets. README en commentaar tonen nu hoe je `verifyPlace()` aanroept.
- `server/server.mjs` — bewaart nu ook `runningAppId`, `officialAppId` en `owns`
  uit de Steam- en Godot-beacons; die gingen eerst verloren.

## [1.0.0] — 2026-12-27

Eerste stabiele release van game-protection-kit.

### Features
- `roblox/beacon.lua` — GameId-beacon die kopieën detecteert en meldt; met
  asset-watermerk-uitleg en ToS-grenzen. Fail-safe wanneer niet geconfigureerd
  (harde fout in Studio, uitgeschakeld in een live game).
- `steam/SteamBeacon.cs` + `steam/SteamBeacon.cpp` — Steam build-/eigendomscheck
  (App ID + `BIsSubscribedApp`) voor Unity en Unreal, meldt naar dezelfde server.
- `godot/clone_beacon.gd` — Godot 4-beacon (Steam App ID via GodotSteam).
- `server/server.mjs` — zero-dependency report-collector (`/clone-report`,
  `/clones`) en basis voor autoritatieve game-logica.
- `docs/ANTI_CLONING.md`, `docs/DMCA_TEMPLATE.md`, `docs/STEAM.md` — juridische
  aanpak en Steam-overzicht.

### Opmerkingen
- Detectie + eigendomsbewijs → takedown. Je kunt een kloon niet zelf verbannen;
  het platform doet dat na jouw melding.
- Voor client-side JS/TS-obfuscatie: zie de aparte tool ai-tarpit.
