# Sääntö: part-number-verification

## Soveltamisala

BMW OEM-osanumeroiden etsiminen, normalisointi ja vahvistaminen.

## Säännöt

1. OEM-numero on 11-numeroinen BMW-osanumero. Normalisoi se poistamalla välilyönnit, viivat ja pisteet (esim. `11517632426` = `11 51 7 632 426`).
2. Älä koskaan arvaa tai keksi osanumeroa. Jos luotettavaa vahvistusta ei löydy, merkitse: "osanumeroa ei voitu vahvistaa" ja kerro, mitä lisätietoa tarvitaan.
3. Numero on tarkistettava siihen osaan, jota se koskee. Lähde on osoitettava numeroon ja osaan samanaikaisesti.
4. Dokumentoi korvaavuudet (supersession-ketju): suunta, voimaantulopäivä, syy (päivitys, pakkausmuutos, korvaus toisella numerolla) ja tila: `active`, `superseded` tai `discontinued / NLA` (No Longer Available).
5. Ristiinhakunumerot (aftermarket/OE) pidetään erillään alkuperäisestä BMW-numerosta; ne eivät saa sekoittua OEM-numeroon.
6. Soveltuvuus tarkistetaan aina mallin, moottorin, tuotantoajankohdan ja varustelun (SA-koodit) perusteella ennen tallennusta.
7. Jokaisella osanumerolla on oltava varmennustila (`verified` tai `unverified`) ja korvautuneet numerot (supersession) kirjataan suunta, voimaantulopäivä, syy ja tila (`active`, `superseded` tai `discontinued / NLA`).
8. Päätös: sivustolla luetellaan vain OEM-osat ja OEM-osanumerot (ks. `architecture-decisions.md`, OEM-only). Tarvikeosat haetaan manuaalisesti verkosta OEM-numerolla.

## Täytäntöönpano

`parts-researcher`-agentti ja `bmw-oem-parts-search`-skill toteuttavat numeron tutkimuksen; `bmw-vehicle-fitment-check` vastaa soveltuvuuden tarkistuksesta.
