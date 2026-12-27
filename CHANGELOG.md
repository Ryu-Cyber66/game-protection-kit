# Changelog

Dit project volgt [Semantic Versioning](https://semver.org/lang/nl/).

## [0.1.0] — 2026-12-27

Eerste release van game-protection-kit.

### Features
- `roblox/beacon.lua` — GameId-beacon die kopieën detecteert en meldt; met
  asset-watermerk-uitleg en ToS-grenzen.
- `server/server.mjs` — zero-dependency report-collector (`/clone-report`,
  `/clones`) en basis voor autoritatieve game-logica.
- `docs/ANTI_CLONING.md` + `docs/DMCA_TEMPLATE.md` — juridische aanpak.

### Opmerkingen
- Detectie + eigendomsbewijs → takedown. Je kunt een kloon niet zelf verbannen;
  het platform doet dat na jouw melding.
- Voor client-side JS/TS-obfuscatie: zie de aparte tool ai-tarpit.
