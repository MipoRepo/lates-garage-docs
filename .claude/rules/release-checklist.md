# Sääntö: release-checklist

## Soveltamisala

Julkaisua varten. Ei julkaisua ilman hyväksyntää seuraavista agenteista ja läpäisynä JSON-validoinnin.

## Vaatimukset ennen julkaisua

1. JSON-validointi on läpäisty: `.claude/hooks/validate-json.sh`
2. Sisällön korjausohje, osanumero, vikakoodi tai momentti on lisätty tai muutettu
3. **fact-checker** on hyväksynyt (osat, vikakoodit, momentit, nesteet, lähteet ja soveltuvuus)
4. **safety-reviewer** on hyväksynyt (turvallisuusvaroitukset, momentit, korjausohjeet)
5. **finnish-editor** on hyväksynyt (suomenkielinen teksti ja termistö)
6. Kaikki monikielisessä sisällössä (esim. suomi ja englanti) on hyväksytty erikseen

## Checklistin mukaan pääagentti kutsuu nämä agentit eksplisiittisesti nimellä ennen jokaista julkaisua ja kirjata tulokset.

## Täytäntöönpano

`deploy-and-ci`-skill sisältää tämän listan. `qa-accessibility` varmistaa, että checklisti on suoritettu (testit, WCAG, suorituskyky, linkkitarkistus).