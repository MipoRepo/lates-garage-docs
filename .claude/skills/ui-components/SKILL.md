---
name: ui-components
description: "Käytä kun suunnitellaan varoituslaatikko, osanumerotaulukko, vaiheittainen ohje, soveltuvuusmerkki tai lähdeviite. Tarkistetaan kielivalinta ja kielikohtaiset käyttöliittymät. Älä käytä kun komponenttien toteutus on tehty (frontend-developer) eikä tarvita suunnitusta."
---

# Skill: ui-components

## Kuvaus

Sivuston käyttöliittymän komponentit.

## Vaatimukset

1. Varoituslaatka: varoitus (esim. ei tarvikeosia, vaadittava varustus).
2. Osanumerotaulukko: yksilöiset OEM-numerot, aktiivisuus (active/superseded/discontinued), soveltuvuusmerkki.
3. Vaiheittainen ohje: looginen järjestys (käytä `repair-guide-authoring`-sääntö).
4. Soveltuvuusmerkki: malli, moottori, tuotantoajankohta, varustelu, SA-koodit.
5. Lähdeviite: jokaiselle tietueelle kohde (lähde, päivämäärä).
6. Kielenvalinta: kielikohtaiset polut (esim. `/fi/`, `/en/`).

## Menettely

1. Määritä komponentin tila ja parametrit.
2. Kirjoita koodi ja vertaa design-system-sääntöihin.
3. Tarkista kielit erikseen (fi ja en).

## Tiedostot

- `.claude/rules/design-and-accessibility.md` (jos olemassa)
- `.claude/rules/finnish-content.md`
- `.claude/rules/downloaded-images-only.md`
- `.claude/rules/json-data-quality.md`
- `.claude/rules/part-number-verification.md`

## Tärkeä huomio

Sivusto ei takaa tarvikeosien soveltuvuutta; tarvikeosat haetaan manuaalisesti verkosta OEM-numerolla.