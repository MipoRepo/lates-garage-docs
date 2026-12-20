# Skill: bmw-oem-parts-search

## Kuvaus

Osanimen normalisointi, aihealueen valinta, lähteiden haku, OEM-numeron erottaminen ristiviitteestä, osan valokuvan/luonnoksen lataus internetistä ja tuloksen tallennus.

## Vaatimukset

1. Normalisoi 11-numeroinen OEM-numero poistamalla välilyönnit, viivat ja pisteet.
2. Etsi OEM-numero luotettavalta lähteeltä (BMW:n viralliset luettelot, OEM-verkkohaku).
3. Vahvista OEM-numero liitettävälle osalle (malli, moottori, tuotantoajankohta, varustus).
4. Erota korvaavuudet (supersession): suunta, voimaantulopäivä, syy ja tila (active / superseded / discontinued / NLA).
5. Älä keksi osanumeroa äläkä generoi kuvia tekoälyllä (sääntö `downloaded-images-only`).
6. Tallenna alkuperäinen lähdemateriaali `sources/-`kansioon ja julkaise sivustolla vain käyttöehtojen sallimat tiedot ja kuvat.

## Menettely

1. Syötä hakuun OEM-numero normaalitilassa ja numeroidun muodon ilman merkkejä.
2. Tarkista tulos: onko numero aktiivinen, korvattu vai poistunut (NLA).
3. Määritä soveltuvuus mallin, moottorin ja tuotantoajan perusteella.
4. Etsi ja lataa kuva internetistä (ei tekoälyllä).
5. Kirjoita tulos JSON-tietueeseen: OEM-numero, kuvatila, soveltuvuus, lähde, päivämäärä.
