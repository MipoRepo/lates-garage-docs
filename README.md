# Late's Carage

Late's Carage on staattinen tieto- ja ohjaussivusto BMW-ajoneuvojen varaosille, vikakooduille ja teknisille ohjeille.

- Repositorio: https://github.com/MipoRepo/Late-s-carage.git (repositorion nimi `lates-carage`, ilman heittomerkkiä)
- Brändi: Late's Carage
- Ainoa tuettu diagnostiikkaversioni: BMW ISTA+ 4.57.30
- Kieli: suomi

## Kansiorakenne

| Kansio | Sisältö |
|---|---|
| `CLAUDE.md` | Claude Coden rakennusaikaiset toimintaohjeet |
| `.claude/` | Projektikohtainen Claude Code -konfiguraatio (säännöt, agentit, skillit, muistipankki, hookit) |
| `planning/` | Suunnittelutiedostot (gitignoroitu, paikallinen) |
| `data/` | Julkinen staattinen JSON-data |
| `src/` | Staattisen verkkosivun lähdekoodi |
| `scripts/` | Rakennusaikaiset skriptit |
| `tests/` | Testit |
| `public/` | Julkiset staattiset tiedostot (kuvat, kaaviot, materiaalit) |
| `sources/` | Ladatut lähdemateriaalit (gitignoroitu, paikallinen) |

Kaikki HTML-dokumentaatio (index.html, claude-code.html ym.) ja styles.css on paikallista projektiohjetta. Ne on suljettu pois versionhallinnasta `.gitignore`-tiedostossa, eivätkä ne kuulu julkaistavaan sivustoon.

## Claude Code -ympäristö

Katso `CLAUDE.md` ja `.claude/settings.json`.

## Periaatteet

- Tieto-opas, ei myyntijärjestelmä: ei hintoja, varastotilanteita eikä toimitusaikoja.
- Kuvia ei generoida tekoälyllä; kaikki kuvat ladataan internetistä laillisesti käyttöoikeuksin (sääntö `downloaded-images-only`).
- BMW OEM-osanumeroita ei koskaan arvata.
- Vain ISTA+ 4.57.30:ta koskevat diagnostiikkaohjeet.
