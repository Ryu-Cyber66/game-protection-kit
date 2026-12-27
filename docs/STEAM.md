# Steam-release: wat is van toepassing?

**Steam is een winkel, geen engine.** Wat werkt hangt af van waarin je game
gemaakt is, niet van Steam zelf.

| Onderdeel van deze kit | Werkt voor Steam? |
|---|---|
| `steam/SteamBeacon.cs` — App ID + eigendomscheck | ✅ (Unity/Steamworks; Unreal via dezelfde SDK-calls) |
| `server/` — report-collector + authority | ✅ engine-agnostisch |
| `docs/` — anti-cloning + DMCA (Valve heeft een DMCA-proces) | ✅ |
| `roblox/beacon.lua` | ❌ alleen Roblox |

## Client-obfuscatie op Steam

- **JS/TS-games** (Electron, HTML5): gebruik **ai-tarpit**
  (https://github.com/Ryu-Cyber66/ai-tarpit).
- **Native engines** (Unity/Unreal/Godot): ai-tarpit raakt die niet; gebruik
  engine-eigen tooling (IL2CPP + .NET-obfuscator, native packing). Zie de
  `NATIVE_ENGINES.md` in de ai-tarpit-repo.

## De rode draad

Client-checks en Steam-DRM zijn een drempel, geen slot — ze zijn te patchen. De
bescherming die standhoudt:
1. **Serverside-logica** (`server/`) voor alles wat waarde/uitkomst bepaalt.
2. **Detectie + bewijs → DMCA** via Valve bij een echte kopie.
