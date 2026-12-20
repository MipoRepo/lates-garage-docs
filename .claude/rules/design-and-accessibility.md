# Sääntö: design-and-accessibility

## Soveltamisala

Kaikki web-sivujen suunnittelu, komponenttien toteutus ja sisältö. Sääntö koskee kaikkia käytettäviä tasoja (etusivu, haku, osat, korjausohjeet, faksaattisuus) ja kaikkia kieliä.

## Säännöt

1. Sivut noudattavat WCAG-saavutettavuusvaatimukset (konsistentti kontrastti, selkeät otsikot, vaikeittainen siirtymä, näppäimistönavigointi, tilapäivitysten tukeva).
2. Kortteliruudut ja tekstin pituus on kokeiltu eri kielillä (suomi ja englanti).
3. Varoitukslaatikot ja selkeytys on sallittu vain, jos ne on osallisesti saavutettava.
4. Käännösten puuttuva tilanteessa fallback näytetään vain merkintän kautta eikä ilman merkintää (ks. `architecture-decisions.md`).
5. Monikielisessä sisällössä kaikki tekstit (suomi ja englanti) hyväksytään erikseen.

## Täytäntöönpano

`qa-accessibility`-agentti tarkistaa saavutettavuuden ennen julkaisua. `accessibility-performance`-skill vastaa suunnittelusta ja suorituskyvystä.