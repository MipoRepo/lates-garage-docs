---
name: website-architecture
description: "Käytä kun suunnitellaan tai tarkistetaan sivuston rakenne, tietomalli, teknologiavalinta, reititys, haku tai i18n-pohja. Tuottaa arkkitehtuuriehdotuksen. Älä käytä kun toteutuksen tehtävät (frontend-developer) ei suunnitella rakennetta, i18n-reititys eikä sivupohjat."
---

# Skill: website-architecture

## Kuvaus

Staattisen verkkosivuston rakenne, teknologiavalinta, reititys, haku ja i18n-pohja.

## Vaatimukset

1. Suunnittele sivuston taso: etusivu, vikakoodihaku, osahaku, korjausohje, ajoneuvosivu.
2. Valitse teknologiastack (oletus: staattinen sivusto, esim. Astro, joka lukee JSON-datan build-vaiheessa; haku esim. Pagefind; Astron i18n-reititys) — merkintä "ehdotus, odottaa vahvistusta".
3. Suunnittele i18n-reititys: kielikohtaiset polut (esim. `/fi/`, `/en/`).
4. Suunnittele haku: vikakoodi- ja osanumerohaku, kielikohtainen haku.
5. Kirjoita arkkitehtuuriehdotukset `planning/ARCHITECTURE.md` tai päivitä olemassa olevaa.

## Menettely

1. Käytä `website-architecture`-skillin rakennemausta ja i18n-pohjaa.
2. Kirjoita tehtäväkuvauksen sivun ja sijainnin mukaan.
3. Päivitä `architecture-decisions.md`: "ehdotus, odottaa vahvistusta".

## Tiedostot

- `.claude/rules/technical-safety.md`, `.claude/rules/downloaded-images-only.md`, `.claude/rules/json-data-quality.md`, `.claude/rules/part-number-verification.md`, `.claude/rules/finnish-content.md`
- `.claude/memory/architecture-decisions.md`, `.claude/memory/open-questions.md`
- `planning/DATA_SCHEMA.md`, `planning/TODO.md`
