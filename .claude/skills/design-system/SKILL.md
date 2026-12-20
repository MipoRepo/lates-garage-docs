---
name: design-system
description: "Käytä kun suunnitellaan tai tarkistetaan värit, typografia, välistys, tumma/vaalea teema tai tekstin pituuden vaihtelu eri kielillä. Älä käytä kun käytöliittymän toteutus on tehty (frontend-developer)."
---

# Skill: design-system

## Kuvaus

Sivuston design-järjestelmä: värit, typografia, välistys, tumma/vaalea teema.

## Vaatimukset

1. Määritä värit ja ne tunnetaan (CSS-käyttöliittymä, esim. CSS custom properties).
2. Määritä typografia (fontit, koot, leikkaus, rivivirtaus).
3. Määritä välistys (konsontti, rytmi, korkeus) ja tumma/vaalea teema.
4. Textin pituuden vaihtelu eri kielillä: suomenkielinen ja englanninkielinen teksti saavat vastaavat kokoa, erityisesti pituus- ja välimaksuvarat.
5. Kielenvalinta: kielikohtaiset polut (esim. `/fi/`, `/en/`).

## Menettely

1. Kirjoita design-tiedot yhtenä (esim. `src/styles/design-tokens.css` tai vastaava).
2. Varmista, että sivut noudattavat design-tokenejen.

## Tiedostot

- `.claude/rules/finnish-content.md`
- `.claude/memory/architecture-decisions.md`

## Huomio

Monikielisyys: suomi on lähdekieli, muut kielet kääntetään.