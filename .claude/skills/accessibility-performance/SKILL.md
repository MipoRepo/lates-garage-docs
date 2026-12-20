---
name: accessibility-performance
description: "Käytä kun suunnitellaan tai tarkistetaan WCAG-saavutettavuutta, kontrastteja, typografiaä, suorituskykyä ja näppäimistönavigointia. Varmistetaan, ettei puuttuva käännös tai fallback ilmoiteta ilman merkintää. Älä käytä kun testejä suoritetaan (qa-accessibility)."
---

# Skill: accessibility-performance

## Kuvaus

Saavutettavuus ja suorituskyky.

## Vaatimukset

1. WCAG-päärajoitteet: otsikot, kontrastit, näppäimistönavigointi, kielit (fi/en).
2. Suomenkielinen tekstin pituuden vaihtelu eri kielillä.
3. Turvallisuustekstit ja varoitukset (technical-safety) kielen kohtaisesti (fi/en).
4. Puuttuva käännös: sivun fallback (esim. suomenkielinen placeholder) näytetään vain merkintän kautta, ei ilman merkintää.

## Menettely

1. Tarkista saavutettavuus ja suorituskyky tiedostoittain.
2. Korjaa puuttuvat käännökset ja fallbackit kielikohtaisesti.

## Tiedostot

- `.claude/rules/finnish-content.md`
- `.claude/rules/technical-safety.md`
- `.claude/memory/open-questions.md`

## Huomio

Open-kysymykset: kielet ja niiden järjestys, käännöstapa — odottaa vahvistusta (`architecture-decisions.md`, `open-questions.md`).