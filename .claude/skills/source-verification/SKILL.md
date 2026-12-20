# Skill: source-verification

## Kuvaus

Lähteen alkuperän, päivämäärän, soveltuvuuden, käyttöehtojen ja ristiriitojen tarkistus sekä lataus `sources/-`kansioon.

## Vaatimukset

1. Tutki lähteen alkuperä: onko se luotettava (BMW:n virallinen tai tunnettu kaupallinen lähde) vai epäluotettava?
2. Vahvista päivämäärä: julkaisupäivä ja tarkistuspäivä on kirjattava.
3. Vahvista soveltuvuus: minkä ajoneuvomallin, moottorin, tuotantoajan ja varustuksen kanssa lähde sopii.
4. Tarkista ristiriidat: jos lähteet ovat ristiriidassa, merkitse `conflicts_detected: true`.
5. Tallenna lähde `sources/-`kansioon ja kirjaa `source-manifest.json`:iin.

## Menettely

1. Selvitä lähteen alkuperä ja luotettavuusaste.
2. Kirjaa lähteen tiedot: nimi, URL, päivämäärä, tarkistuspäivä, soveltuvuus, käyttöehdot.
3. Vahvista, onko lähde ristiriidainen muiden kanssa.
4. Tallenna lähde `sources/-`kansioon ja päivitä `source-manifest.json`.
5. Määritä `source_tier`-arvo (esim. OEM, virallinen jakelija, kolmas osapuoli).
