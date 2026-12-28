# game-protection-kit

**English** · [Nederlands](README.nl.md)

> ### ▶ Someone copied your game. Now what?
> See how to spot a copy, collect proof and report it.
> **[Watch in English](https://youtu.be/cQQKZUsSt3w)** · **[Bekijk in het Nederlands](https://youtu.be/6UO7DuzEyyI)**

> Detect, prove and report game cloning. Cross-platform, honest about what is
> and isn't possible.

A practical toolkit for indie developers who want to protect their game against
cloning and theft. The kit doesn't promise unbreakable security. It gives you
the parts that hold up in practice: **client-side detection**, an
**engine-agnostic server** and a **legal playbook** (DMCA).

Companion to **[ai-tarpit](https://github.com/Ryu-Cyber66/ai-tarpit)**, which
handles client-side obfuscation for JS/TS games. This kit is the layer around it.

## Contents

| Folder | Description | Platform |
|---|---|---|
| `roblox/` | Clone beacon (GameId check + report) and an asset watermark guide | Roblox / Luau |
| `steam/` | Build/ownership check (Steam App ID) that reports to the server | Steam: Unity (`.cs`) and Unreal (`.cpp`) |
| `godot/` | Clone beacon (Steam App ID via GodotSteam) | Godot 4 / GDScript |
| `server/` | Zero-dependency report collector, and a base for authoritative logic | engine-agnostic |
| `docs/` | Anti-cloning playbook, DMCA template, Steam overview | all |

(The docs in `docs/` are still in Dutch.)

## What works against what

| Threat | Approach in this kit |
|---|---|
| Reading code / cheating | authoritative server (`server/`) + obfuscation (ai-tarpit) |
| Stolen or cloned build or place | detection beacon (`roblox/`, `steam/`) → DMCA |
| Ripped assets | asset-ID watermark → DMCA |
| Concept or name clone | legal route: copyright, trademark, DMCA (`docs/`) |

**Core principle:** you can't ban a clone yourself. Only the platform can, after
your report. This kit makes that report **fast and solid** (automatic detection
plus proof of ownership). Client-side checks and platform DRM are a hurdle, not
a lock. What holds up is server-side logic.

## Quick start

```bash
# 1. Run the report collector (Node 18+, no dependencies)
node server/server.mjs

# 2a. Roblox: put roblox/beacon.lua in ServerScriptService as a ModuleScript, fill in GameId + reportUrl,
#     and call verifyPlace() from your own server Script (see roblox/README.md)
# 2b. Steam:  use steam/SteamBeacon.cs (Unity) or steam/SteamBeacon.cpp (Unreal)
```

Every beacon needs your own ID (GameId / Steam App ID) and report URL. If they
aren't filled in, it fails safe: a clear error in the editor, and disabled in a
live build (your real game is never blocked).

## Limits (important)

Stay within each platform's rules. Detecting, reporting and disabling your own
code in a copy is fine. Hindering players, adding backdoors or sabotage is not,
and it will backfire.

## License

MIT, see [LICENSE](LICENSE). See also [SECURITY.md](SECURITY.md) and
[CHANGELOG.md](CHANGELOG.md).
