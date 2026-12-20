---
name: json-schema-design
description: "Käytä kun schema tarkoitetaan vikakoodeille, osille, korjausohjeille tai lähteille sekä validointiin. Kirjoita tekninen data kielestä riippumattoma, mutta käännettävä teksti erillään kentistä. Älä käytä kun tietueita lopuksi luodaan (json-content-maintenance) tai validointia suoritetaan."
---

# Skill: json-schema-design

## Kuvaus

JSON-tietomallien skeema ja validointi.

## Vaatimukset

1. Määrittele skeemat (JSON Schema) jokaiselle tietueosasta:
   - vikakoodit: koodi, tyyppi, ohjainlaite, selitys, diagnoosi
   - osat: oem_number, varmennustila, lähde, soveltuvuus, korvaa / korvattu_numerolla
   - korjausohjeet: vaiheet, työkalut, momenttilähteet, turvallisuusvaraukset
   - lähteet: nimi, URL, päivämäärä, tarkistuspäivä, soveltuvuus, käyttöehdot
2. Tekninen data (osanumerot, vikakoodit, momentit, yksiköt) tallennetaan kielestä riippumattomiin kenttiin.
3. Käännettävä teksti (otsikot, selitykset, vaiheet) erotetaan datasta kentissä.
4. Validointi: `.claude/hooks/validate-json.sh` ennen julkaisua.

## Menettely

1. Luo skeemat tiedostoon (esim. `planning/SCHEMAS/`).
2. Käytä skeemaan liittyvät tietueet.
3. Suorita validointi hookilla ennen julkaisua.
4. Tarkista kuvapolkut (osoittavat olemassa oleviin `public/-`-tiedostoihin tai `image_status: missing`).

## Tiedostot

- `.claude/rules/json-data-quality.md`
- `.claude/rules/part-number-verification.md`
- `.claude/hooks/validate-json.sh`
- `planning/DATA_SCHEMA.md`

## Avoimeksia kysymyksiä

- Monikielisyysmalli: kielikentät objektissa vai kielikohtaiset tiedostot — odottaa vahvistusta (`architecture-decisions.md`).
