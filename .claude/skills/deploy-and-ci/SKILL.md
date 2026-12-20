---
name: deploy-and-ci
description: "Käytä kun suunnitellaan build-prosessia, validointia ennen julkaisua, GitHub Pages -julkaisua tai CI-sykliä. Jokainen julkaisu suoritetaan fact-checker-, safety-reviewer- ja finnish-editor-hyväksynnän sekä läpäisyn JSON-validoinnin. Älä käytä kun julkaisu on jo valmista."
---

# Skill: deploy-and-ci

## Kuvaus

Build, validointi ennen julkaisua.

## Vaatimukset

1. Jokainen julkaisu edellyttää:
   - fact-checker-hyväksyntä (osat, vikakoodit, momentit, nesteet, lähteet)
   - safety-reviewer-hyväksyntä (turvallisuusvaroitukset, momentit, korjausohjeet kielikohtaisesti jokaisella kielellä erikseen)
   - finnish-editor-hyväksyntä (suomenkielinen teksti ja termistö)
   - läpäisty JSON-validointi (`.claude/hooks/validate-json.sh`)
2. JSON-tietueet validoidaan hookilla ennen tallennusta.
3. Kuivat käsitteet tarkistetaan.
4. Julkaisu suoritetaan `public/-`kansioon (GitHub Pages).

## Menettely

1. Build (esim. Astro, joka lukee JSON-datan build-vaiheessa).
2. Aja validointi hookit.
3. Kutsu agentit eksplisiittisesti nimellä (fact-checker, safety-reviewer, finnish-editor).
4. Hyväksy tai korjaa, kunnes kaikki ovat HYVÄKSYTTY.
5. Julkaise public/-kansioon.

## Tiedostot

- `.claude/rules/json-data-quality.md`
- `.claude/hooks/validate-json.sh`
- `.claude/hooks/check-content-links.sh`
- `.claude/memory/architecture-decisions.md`

## Päivitetty

- `release-checklist.md` on virkevä sääntö.