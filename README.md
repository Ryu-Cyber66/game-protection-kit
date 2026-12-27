# game-protection-kit

Een gerichte toolkit om game-cloning te **detecteren, bewijzen en melden** —
cross-platform. Het is bewust lean: geen beloftes van onbreekbare bescherming,
wel de dingen die echt standhouden.

> Voor **client-side obfuscatie** van JS/TS-games, zie de aparte tool
> [ai-tarpit](https://github.com/Ryu-Cyber66/ai-tarpit). Deze kit is de laag
> eromheen: server, detectie en juridisch.

## Wat zit erin

| Map | Wat | Platform |
|---|---|---|
| `roblox/` | Clone-beacon (GameId-check + melding) + asset-watermerk-uitleg | Roblox / Luau |
| `steam/` | App ID + eigendomscheck die naar dezelfde server meldt | Steam (Unity/Unreal) |
| `server/` | Zero-dep report-collector + basis voor autoritatieve logica | engine-agnostisch |
| `docs/` | Anti-cloning playbook, DMCA-sjabloon, Steam-uitleg | alle |

## Wat werkt waartegen (eerlijk)

| Dreiging | Aanpak in deze kit |
|---|---|
| Code lezen / cheaten | autoritatieve server (`server/`) + obfuscatie (ai-tarpit) |
| Gestolen/gekloonde place | detectie-beacon (`roblox/`) → DMCA |
| Geripte assets | asset-ID-watermerk → DMCA |
| Concept-/naam-clone | juridisch: copyright, merk, DMCA (`docs/`) |

De rode draad: **detectie + eigendomsbewijs → snelle, betrouwbare takedown.** Je
kunt een kloon niet zelf "verbannen" — alleen het platform doet dat, na jouw
melding. Deze kit maakt die melding snel en waterdicht.

## Snel starten

```bash
# report-collector draaien
node server/server.mjs

# Roblox: zet roblox/beacon.lua in ServerScriptService, vul GameId + reportUrl in
```

## Grenzen (belangrijk)

Blijf binnen de regels van elk platform. Detecteren, melden en je eigen code
uitschakelen in een kopie mag. Spelers griefen, backdoors of sabotage mag niet —
dat keert zich tegen jou.

Zie `docs/PROTECTION`-achtige uitleg en de per-map README's voor details.
