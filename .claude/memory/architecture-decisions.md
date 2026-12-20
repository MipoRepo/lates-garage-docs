# Muisti: architecture-decisions.md

## Tekniset päätökset

| Päätös | Perustelut | Päivämäärä | Vaihtoehdot |
|---|---|---|---|
| Staattinen sivusto (HTML + JSON) | Ei palvelinkustannuksia, helppo GitHub Pages -julkaisu | 2026-12-20 | Firebase-pohjainen dynaaminen sivusto |
| ISTA+ 4.57.30 ainoana versiona | Määritelty ohjelmistorajaus (tavoite.html 1.1) | 2026-12-20 | Muut ISTA-versiot, ISTA/P |
| AI-kuvakielto | Tekijänoikeus ja luotettavuus (sääntö `downloaded-images-only`) | 2026-12-20 | AI-kuvagenerointi |
| localStorage-pohjaista "oma auto" -profiilia | Ilman palvelinriippuvuuksia | 2026-12-20 | Palvelinpaikka (Firebase Auth/Firestore) |
| Projektikohtainen muistipankki (`.claude/memory/`) | Projektin tietopankki erotettu Claude Coden automaattisesta agent-memory:stä | 2026-12-20 | Automaattinen muisti |

## Historia

Alkuperäinen suunnitelmaversio 3.0, kansiorakenne claude-code.html (versio 3.0) mukaan.
