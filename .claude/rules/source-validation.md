# Sääntö: source-validation

## Soveltamisala

Kaikki lähdemateriaalit, jotka ladataan `sources/-`kansioon ja joihin sivuston sisältö viittaa.

## Säännöt

1. Tallenna alkuperäinen lähdemateriaali aina `sources/-`kansioon (gitignoroitu, paikallinen) ja julkaise sivustolla vain käyttöehtojen sallimat tiedot ja kuvat.
2. Jokaiselle lähteelle on kirjattava: lähteen nimi, URL-osoite, pääsy- tai julkaisupäivä, tarkistuspäivä, soveltuvuus (ajoneuvomalli, moottori, ISTA+ -versio) ja käyttöehdot.
3. Suosi BMW:n virallisia lähteitä (varaosaluettelot, ISTA+ -dokumentaatio). Kolmannen osapuolen varaosakaupan numero on ristiviite, ei automaattisesti alkuperäinen BMW-numero.
4. Älä kierrä kirjautumista, maksumuureja, käyttörajoituksia tai automaattisen haun estoja.
5. Kun lähteet ovat ristiriidassa, merkitse ristiriita (`conflicts_detected: true`) ja selvitä se ennen julkaisua. Jos selvitys ei onnistu, merkitse tiedon tilaan `unverified`.
6. Lähderekisteri (`.claude/memory/source-register.md`) pidetään ajan tasalla: jokaisella lähteellä on oltava luotettavuusarvio ja tila.

## Täytäntöönpano

Lähde tallennetaan `source-verification`-skillin ja `technical-researcher`-agentin toimesta. `sources/source-manifest.json` päivitetään aina kun uusi lähde lisätään.
