---
name: bmw-diagnostic-workflow
description: "Käytä kun vikakoodi lisätään tai muutetaan, diagnosoidaan oire- ja koodiyhteistä diagnostiikkaa tai korjausohjeita ja ositusuuntelua tehdään. Yhdistää vikakoodihaun (bmw-fault-code-research, bmw-ista-guide) ja korjausohjeen (repair-guide-authoring). Älä käytä kun diagnostiikkapolkuja suoritetaan ilman lähdettä."
---

# Skill: bmw-diagnostic-workflow

## Kuvaus

Oire → todennäköiset syyt → tarkistusjärjestys → milloin ei arvata vaan mitataan.

## Vaatimukset

1. Vaihe 1 — Oire: kerro oire ja sen kuvaukset (koodit, mittausarvot).
2. Vaihe 2 — Todennäköiset syyt: seuraa diagnoosipolku (oire → vikakoodi → mahdollinen syy → vaadittava toimenpide).
3. Vaihe 3 — Tarkistusjärjestys: testit ja vertailtavat tiedot (ISTA+ 4.57.30 -mukaan).
4. Milloin ei arvata vaan mitataan: jos tietoa ei ole, merkitse "varmentamaton" eikä arvata.
5. Jokaisella askeleella on lähde tai merkintä "varmentamaton" — ei arvata.

## Menettely

1. Käytä `bmw-fault-code-research` ja `bmw-ista-guide` vikakoodi- ja ohjetutkimuksessa.
2. Käytä `repair-guide-authoring` korjausohjeen rakennetta.
3. Kirjoita diagnoosipolku: oire → koodi → testit → korjaus (tai "ei arvata").

## Tiedostot

- `.claude/rules/technical-safety.md`
- `.claude/rules/json-data-quality.md`
- `.claude/rules/part-number-verification.md`
- `.claude/memory/verified-fault-codes.md`
- `.claude/memory/verified-part-numbers.md`

## Ei keksi diagnostiikkapolkuja ilman lähdettä; jokaisella askeleella on lähde tai "varmentamaton".