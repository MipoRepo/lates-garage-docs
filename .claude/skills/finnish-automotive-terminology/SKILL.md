---
name: finnish-automotive-terminology
description: "Käytä kun uusia teknisiä termejä, synonyymejä tai korjaamo- menoja lisätään suomenkieliseen sisältöön tai suomenkielinen termistö tarkistetaan. Suomi on lähdekieli. Älä käytä kun terministö on jo määritelty eikä uusia sanoja lisätä."
---

# Skill: finnish-automotive-terminology

## Kuvaus

Monikielinen sanasto (suomi, englanti, muut kielet, huomio). Tukee sääntöä finnish-content.

## Rakenne

Sanasto tallennetaan JSON-muodossa (esim. `src/locales/terminology.json` tai vastaava) rakenteessa:

```json
{
  "key": {
    "fi": "...",
    "en": "...",
    "other": ["..."],
    "note": "huomio"
  }
}
```

## Vaatimukset

1. Kirjoita suomenkieliset sanat (vesipumppu, hihnakiristin, DISA, VANOS, valvetronic, CCV jne.).
2. Englanninkieliset vertaukset ja muut kielet.
3. Huomioita, milloin termi on mallin tai lähteen mukaan.
4. Uusien kielten lisääminen ei saa vaatia rakenteen muutosta.

## Menettely

1. Käytä finnish-editor-agenttia ja finnish-technical-writing-skillia tarkistukseen.
2. Tallenna sanasto tiedostoon.
3. Tarkista, ettei termistö riko olemassa olevia sääntöjä.

## Tiedostot

- `.claude/rules/finnish-content.md`
- `.claude/memory/architecture-decisions.md`

## Suomi on lähdekieli, muut kielet käännetään siitä.