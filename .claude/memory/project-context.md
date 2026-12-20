# Muisti: project-context.md

## Projektin tarkoitus

Late's Garage on staattinen tieto- ja ohjaussivusto BMW-ajoneuvojen varaosille, vikakooduille ja teknisille ohjeille. Ainoa tuettu diagnostiikkaversioni on ISTA+ 4.57.30.

## Staattisuuden rajaus

Ei palvelinpuolta, ei tekoälyominaisuuksia, ei hintoja, varastotilanteita eikä toimitusaikoja. localStorage-pohjainen "oma auto" -profiili ja haku historia ovat sallittua ilman palvelin- tai AI-riippuvuuksia.

## Nykyinen vaihe

Toteutusvaihe: Claude Coden rakennusympäristö luotu (CLAUDE.md, .claude/, planning/). Seuraava vaihe: JSON-skeemat ja data-toteutus (LC-007 eteenpäin).

## Päätökset

- Repositorio: lates-garage-docs (ilman heittomerkkiä), päähaara main
- GitHub Pages -julkaisun base path: repositorion nimen mukainen
- HTML-dokumentaatio (index.html, claude-code.html ym.) on paikallista, gitignoroitu ja ei julkaista
- AI-kuvagenerointi kielletty (sääntö `downloaded-images-only`)
- ISTA+ -versio rajoitus: yksinomaan 4.57.30 (tavoite.html 1.1)
