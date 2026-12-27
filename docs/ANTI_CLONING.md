# Anti-cloning playbook (niet-technisch)

Obfuscatie en serverside-logica beschermen je *code*. Dit document gaat over wat
obfuscatie **niet** dekt: iemand die je idee, art, naam of hele game namaakt.
Dat los je juridisch en operationeel op.

> **Geen juridisch advies.** Regels verschillen per land. Bij een serieuze zaak:
> raadpleeg een IE-jurist.

## 1. Zorg vooraf dat je sterk staat

- **Copyright ontstaat automatisch** op je code en art, maar **registratie**
  (waar dat kan, bv. US Copyright Office) maakt handhaven veel sterker.
- **Houd bewijs van auteurschap:** git-history met datums, originele
  art-bestanden met metadata, ontwerpdocumenten, eerste release-datum.
- **Merk (trademark)** op je gamenaam en logo — dit is vaak je sterkste wapen
  tegen naamsverwarring door klonen.
- **Licentie** expliciet in de repo (hier: MIT voor de tool; je *game* zelf
  houd je all-rights-reserved tenzij je anders kiest).

## 2. Bij een kloon: stappen

1. **Documenteer** de inbreuk: screenshots, URL's, datum, en een zij-aan-zij
   vergelijking met jouw origineel.
2. **Bepaal wat inbreuk is.** Letterlijk gekopieerde code/art/teksten = sterk.
   Alleen een gelijkend *idee* of genre = meestal geen copyright-inbreuk
   (ideeën zijn niet beschermd, uitvoering wel).
3. **Dien een DMCA-notice in** bij het platform — zie `DMCA_TEMPLATE.md`.
4. **Escaleer** bij merkinbreuk of hardnekkigheid: brief van een jurist,
   of een platform-specifieke IP-klacht.

## 3. Per platform

- **Steam:** DMCA via Valve; bij namaak die jouw merk gebruikt ook een
  trademark-klacht.
- **itch.io / Game Jams:** DMCA naar support; itch reageert meestal snel.
- **Roblox:** DMCA-webformulier; Roblox verwijdert aantoonbare kopieën.
- **App stores (Google Play / App Store):** eigen IP-klachtformulieren.
- **Web/host:** DMCA naar de host of diens upstream; als dat faalt, naar de
  CDN (bv. Cloudflare) en de zoekmachine.

## 4. Operationeel (vaak effectiever dan juridisch)

- **Snelheid en updates:** een actief onderhouden game verslaat een statische
  kloon.
- **Community en merk:** spelers blijven bij het origineel als ze weten wie je
  bent.
- **Serverside content:** levels, economie en nieuwe content serverside maken
  een kloon "leeg".

## Zie ook
- `DMCA_TEMPLATE.md` — kant-en-klare takedown-notice.
- `../server/` — report-collector en authority-basis.
- `../roblox/` — clone-beacon voor Roblox.
