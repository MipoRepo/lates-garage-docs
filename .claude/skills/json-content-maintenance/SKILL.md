# Skill: json-content-maintenance

## Kuvaus

Tietueiden luonti, ID:t, viittaukset, kuvapolkujen tarkistus, validointi ja changelog.

## Vaatimukset

1. Jokainen JSON-tietue on oltava well-formed JSON ja noudatettava kyseisen osion skeemaa.
2. Pakolliset metatiedot: verification_status, source_tier, checked_at. Sallutut verification_status-arvot: verified ja unverified.
3. Tietueilla on oltava yksilöivät ID:t, ja viittaukset muihin tietueisiin on tarkistettava (kohde-ID:n tulee olla olemassa).
4. Kuvapolkujen on osoitettava olemassa oleviin tiedostoihin `public/-`kansion alla, tai kuvatila on merkittävä arvolla `image_status: missing`.
5. verified-tilassa oleva OEM-numero vaatii lähdeviitteen.
6. Tietuekohtainen muutoshistoria pidetään yllä: milloin OEM-numero, korvaava numero tai kuva on päivittynyt.

## Menettely

1. Luo tietueenrakenne määritellyn skeeman mukaan.
2. Anna tietueelle yksilöivä ID.
3. Vahvista kaikki viittaukset muihin tietueisiin.
4. Tarkista kuvapolut ja merkitse image_status tarvittaessa.
5. Vahvista OEM-numeroa koskevat tiedot (part-number-verification).
6. Päivitä changelog-kenttä, kun tietue on päivitetty.
7. Tallenna tietue `data/-`kansion alaiseen oikeaan alikansioon.
