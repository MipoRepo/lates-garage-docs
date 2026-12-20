# Sääntö: json-data-quality

## Soveltamisala

Kaikki JSON-tietueet `data/-`kansion alla (vehicles/, ista/, fault-codes/, parts/, f11-535i/, content-index/).

## Säännöt

1. Jokainen JSON-tiedosto on oltava well-formed JSON ja noudatettava kyseisen osion skeemaa (ks. `planning/DATA_SCHEMA.md`).
2. Pakolliset metatiedot: `verification_status`, `source_tier`, `checked_at`. Sallitut `verification_status`-arvot: `verified` ja `unverified`.
3. Tietueilla on oltava yksilöivät ID:t, ja viittaukset muihin tietueisiin on tarkistettava (kohde-ID:n tulee olla olemassa).
4. Kuvapolkujen on osoitettava olemassa oleviin tiedostoihin `public/-`kansion alla, tai kuvatila on merkittävä arvolla `image_status: missing`.
5. `verified`-tilassa oleva OEM-numero vaatii lähdeviitteen (ks. `part-number-verification`).
6. Tietuekohtainen muutoshistoria pidetään yllä: milloin OEM-numero, korvaava numero tai kuva on päivittynyt.
7. Virheellinen JSON estää julkaisun. Validointi suoritetaan rakennusaikaisella hookilla (`.claude/hooks/validate-json.sh`).

## Täytäntöönpano

`json-content-maintenance`-skill vastaa tietueiden luonnista, ID:istä, viittauksista, kuvapolkujen tarkistuksesta, validoinnista ja changelogista.
