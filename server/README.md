# Server: clone-report collector (+ authority-basis)

Zero-dependency Node-server (18+) die meldingen van de clone-beacon opvangt. Hij
is engine-agnostisch: Roblox (via de beacon), web en native kunnen allemaal naar
`/clone-report` posten.

## Draaien

```bash
node server/server.mjs
# melding simuleren:
curl -s -XPOST localhost:8788/clone-report -d '{"placeId":123,"gameId":456,"source":"roblox"}'
# overzicht:
curl -s localhost:8788/clones
```

## Endpoints

- `POST /clone-report` — ontvangt `{ placeId, gameId, creatorId, source }` (Roblox) of `{ runningAppId, officialAppId, owns, source }` (Steam en Godot) en logt
  de melding (met tijd + IP).
- `GET /clones` — lijst van gedetecteerde klonen.

## Uitbreiden naar autoritatieve logica

Dit is bewust minimaal. Dezelfde server is de plek om je **echte game-logica**
te draaien (score, economie, anti-cheat), zodat het klonen van je client niets
oplevert. Zie het web-voorbeeld in de ai-tarpit-repo
(`examples/server-authority/`) voor dat patroon.

## Productie-checklist

- Zet meldingen in een database (niet in-memory).
- Beveilig `/clones` achter authenticatie.
- HTTPS en rate-limiting.
- Valideer álle client-acties serverside.
