# Skill: bmw-fault-code-research

## Kuvaus

Vikakoodien tyypin tunnistus, ohjainlaite, mallikohtaisuus, kuvauksien vertailu ja diagnoosipolku.

## Vaatimukset

1. Tunnista vikakoodin tyyppi (soft/hard, current/stored, pending/frozen).
2. Määritä ohjainlaite ja järjestelmä, johon koodi viittaa.
3. Vahvista mallikohtaisuus (BMW F11 535i, N55-moottori jne.).
4. Vertaa kuvauksia ISTA+ 4.57.30:n virallisiin kuvauksiin.
5. Seuraa diagnoosipolkua: oire → vikakoodi → mahdollinen syy → vaadittava toimenpide.

## Menettely

1. Tutki vikakoodi kontekstissa (ajoneuvo, moottori, varustus).
2. Vahvista ohjainlaite ja määrittele vika-alue.
3. Verrokuvausten avulla tarkista, vastaako kuvaus ISTA+ 4.57.30:n viralliseen kuvaukseen.
4. Kirjoitä diagnoosipolku: oire → koodi → testit → korjaus.
5. Tallenna lähde `sources/-`kansioon ja viittaa siihen.
