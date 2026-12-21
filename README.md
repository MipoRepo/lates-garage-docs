# Late's Garage

Late's Garage on staattinen tieto- ja ohjaussivusto BMW-ajoneuvojen varaosille, vikakooduille ja teknisille ohjeille.

- Repositorio (dokumentaatio ja ohjaus): https://github.com/MipoRepo/lates-garage-docs.git
- Toteutusrepositorio (websivusto): https://github.com/MipoRepo/lates-garage.git
- Brändi: Late's Garage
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
| `pyproject.toml` | TOML-konfiguraatio (PEP 518) |

Kaikki tämän repositorion HTML-dokumentaatio (index.html, claude-code.html ym.), styles.css ja menu.js ovat paikallista projektiohjetta. Ne kuuluvat tämän dokumentaatiorepositorion versionhallintaan, eivätkä ne ole julkaistava websivusto. Varsinainen websivun toteutus tehdään erillisessä lates-garage-repositoriossa.

## Claude Code -ympäristö

Katso `CLAUDE.md` ja `.claude/settings.json`.

## Periaatteet

- Tieto-opas, ei myyntijärjestelmä: ei hintoja, varastotilanteita eikä toimitusaikoja.
- Kuvia ei generoida tekoälyllä; kaikki kuvat ladataan internetistä laillisesti käyttöoikeuksin (sääntö `downloaded-images-only`).
- BMW OEM-osanumeroita ei koskaan arvata.
- Vain ISTA+ 4.57.30:ta koskevat diagnostiikkaohjeet.
