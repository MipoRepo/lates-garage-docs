---
name: search-and-filtering
description: "Käytä kun suunnitellaan tai tarkistetaan vikakoodi- ja osanumerohaku sekä suodatus. Haku toimii kielikohtaisesti (fi/en). Älä käytä kun haku on toteutettu (frontend-developer)."
---

# Skill: search-and-filtering

## Kuvaus

Haku ja suodatus (vikakoodi- ja osanumerohaku).

## Vaatimukset

1. Haku hakee vikakodoita ja osanumeroiden (OEM-numero) suodatusfunktioilla.
2. Haku toimii kielikohtaisesti: samat hakuaukot toimivat jokaisella kielillä (fi/en).
3. Suodattimet: aktiivisuus (active/superseded/discontinued), soveltuvuus, korvaavat numerot.
4. Ei jälkimarkkinaosia, hintoja, myyjälinkkejä eikä merkkisuosituksia.

## Menettely

1. Määritä haku- ja suodatuskriteerit.
2. Toteuta haku ja suodattimet frontend-developerin työpöydällä.
3. Tarkista kielit erikseen (fi ja en).

## Tiedostot

- `.claude/rules/json-data-quality.md`
- `.claude/rules/part-number-verification.md`
- `.claude/memory/open-questions.md`

## Huomio

Päätös: sivustolla luetellaan vain OEM-osat ja OEM-osanumerot. Tarvikeosat haetaan manuaalisesti verkosta OEM-numerolla.