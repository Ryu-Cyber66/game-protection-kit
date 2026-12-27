# Godot: clone-beacon

`clone_beacon.gd` is de Godot 4-variant van het beacon-patroon. Hij is het meest
zinvol wanneer je game op **Steam** draait via de **GodotSteam**-addon: dan kan
hij de Steam App ID en het eigendom controleren, net als de Unity/Unreal-versies.

## Gebruik

1. (Steam) Installeer **GodotSteam** (https://godotsteam.com/).
2. Hang `clone_beacon.gd` aan een autoload/Node in je eerste scene.
3. **Verplicht invullen:** `official_app_id` (jouw Steam App ID) en `report_url`.
4. Verbind met het signal `foreign_build_detected` en stop daar je eigen
   game-bootstrap. De beacon stopt de game bewust niet automatisch.

> **Fail-safe:** niet ingevuld = in een **debug-build** een foutmelding
> (`push_error`), in een **release** uitgeschakeld. Zo blokkeert vergeten config
> nooit je echte game.

## Beperking (eerlijk)

- **Zonder Steam** (bv. een web- of losse desktop-build) heeft een puur
  client-side check weinig waarde: wie de build kopieert, kopieert de check mee.
  Leun daar op **serverside-logica** (`../server/`).
- Steam-DRM en client-checks zijn te patchen — drempel, geen slot.
- Voor JS/TS-gebaseerde Godot-export (web) kun je aanvullend
  [ai-tarpit](https://github.com/Ryu-Cyber66/ai-tarpit) gebruiken op de
  JS-output.
