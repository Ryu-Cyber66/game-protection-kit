# game-protection-kit

**[English](README.md)** · Nederlands

> ### ▶ Iemand heeft je game gekopieerd. En nu?
> Zie hoe je een kopie herkent, bewijs verzamelt en meldt.
> **[Bekijk in het Nederlands](https://youtu.be/6UO7DuzEyyI)** · **[Watch in English](https://youtu.be/cQQKZUsSt3w)**

> Detecteer, bewijs en meld game-cloning — cross-platform, eerlijk over wat wel
> en niet kan.

Een praktische toolkit voor indie-ontwikkelaars die hun game willen beschermen
tegen klonen en diefstal. De kit belooft geen onbreekbare beveiliging; hij
levert de onderdelen die in de praktijk standhouden: **client-side detectie**,
een **engine-agnostische server** en een **juridisch draaiboek** (DMCA).

Companion van **[ai-tarpit](https://github.com/Ryu-Cyber66/ai-tarpit)** — die
tool verzorgt de client-side obfuscatie van JS/TS-games; deze kit is de laag
eromheen.

## Inhoud

| Map | Beschrijving | Platform |
|---|---|---|
| `roblox/` | Clone-beacon (GameId-check + melding) en asset-watermerk-gids | Roblox / Luau |
| `steam/` | Build-/eigendomscheck (Steam App ID) die naar de server meldt | Steam — Unity (`.cs`) en Unreal (`.cpp`) |
| `godot/` | Clone-beacon (Steam App ID via GodotSteam) | Godot 4 / GDScript |
| `server/` | Zero-dependency report-collector + basis voor autoritatieve logica | engine-agnostisch |
| `docs/` | Anti-cloning-draaiboek, DMCA-sjabloon, Steam-overzicht | alle |

## Wat werkt waartegen

| Dreiging | Aanpak in deze kit |
|---|---|
| Code lezen / cheaten | autoritatieve server (`server/`) + obfuscatie (ai-tarpit) |
| Gestolen/gekloonde build of place | detectie-beacon (`roblox/`, `steam/`) → DMCA |
| Geripte assets | asset-ID-watermerk → DMCA |
| Concept-/naam-clone | juridisch: copyright, merk, DMCA (`docs/`) |

**Kernprincipe:** je kunt een kloon niet zelf verbannen — alleen het platform
doet dat, na jouw melding. Deze kit maakt die melding **snel en waterdicht**
(automatische detectie + eigendomsbewijs). Client-side checks en platform-DRM
zijn een drempel, geen slot; de bescherming die standhoudt is serverside-logica.

## Snel starten

```bash
# 1. Report-collector draaien (Node 18+, geen dependencies)
node server/server.mjs

# 2a. Roblox: zet roblox/beacon.lua als ModuleScript in ServerScriptService, vul GameId + reportUrl in,
#     en roep verifyPlace() aan vanuit je eigen server-Script (zie roblox/README.md)
# 2b. Steam:  gebruik steam/SteamBeacon.cs (Unity) of steam/SteamBeacon.cpp (Unreal)
```

Elke beacon vereist dat je je eigen id (GameId / Steam App ID) en report-URL
invult. Niet ingevuld = fail-safe: in de editor een duidelijke fout, in een live
build uitgeschakeld (je echte game wordt nooit geblokkeerd).

## Grenzen (belangrijk)

Blijf binnen de regels van elk platform. Detecteren, melden en je eigen code
uitschakelen in een kopie mag. Spelers hinderen, backdoors of sabotage mag niet —
dat keert zich tegen je.

## Licentie

MIT — zie [LICENSE](LICENSE). Zie ook [SECURITY.md](SECURITY.md) en
[CHANGELOG.md](CHANGELOG.md).
