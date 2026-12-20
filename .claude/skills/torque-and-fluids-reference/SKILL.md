---
name: torque-and-fluids-reference
description: "Käytä kun kiristysmomentteja tai nesteitä lisätään tai muutetaan. Vain lähteistä varmennettuna (rules/source-validation.md, rules/technical-safety.md). Jokaisella arvolla: arvo, yksikkö, lähde, soveltuvuus (malli/moottori), varmennustila. Jos arvoa ei voi varmentaa, kirjoitetaan \"ei varmennettu, tarkista valmistajan ohjeesta\", ei arvausta. Älä käytä kun arvoja etsitään ilman lähdettä."
---

# Skill: torque-and-fluids-reference

## Kuvaus

Kiristysmomentit ja nesteet.

## Vaatimukset

1. Jokaisella arvolla on oltava: arvo, yksikkö, lähde, soveltuvuus (malli/moottori), varmennustila (verified/unverified).
2. Vain lähteistä varmennettuna (source-validation, technical-safety).
3. Jos arvoa ei voi varmentaa: kirjoitetaan "ei varmennettu, tarkista valmistajan ohjeesta" — ei arvausta.
4. Arvot ja yksiköt tallennetaan kielestä riippumattomiin kenttiin.
5. Supersession-ketju (korvausketju) dokumentoidaan tarvittaessa (suunta, voimaantulopäivä, syy, tila: active/superseded/discontinued/NLA).

## Menettely

1. Etsi arvo lähteestä (ISTA+ 4.57.30 tai muu vahvistettu lähde).
2. Kirjaa arvo, yksikkö, lähde, soveltuvuus, varmennustila.
3. Jos arvoa ei löydy, merkitse "ei varmennettu, tarkista valmistajan ohjeesta".

## Tiedostot

- `.claude/rules/source-validation.md`
- `.claude/rules/technical-safety.md`
- `.claude/rules/json-data-quality.md`

## Ei arvausta arvoille tai yksiköille.