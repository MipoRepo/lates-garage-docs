# Muisti: architecture-decisions.md

## Tekniset päätökset

| Päätös | Perustelut | Päivämäärä | Vaihtoehdot |
|---|---|---|---|
| Staattinen sivusto (HTML + JSON) | Ei palvelinkustannuksia, helppo GitHub Pages -julkaisu | 2026-12-20 | Firebase-pohjainen dynaaminen sivusto |
| ISTA+ 4.57.30 ainoana versiona | Määritelty ohjelmistorajaus (tavoite.html 1.1) | 2026-12-20 | Muut ISTA-versiot, ISTA/P |
| AI-kuvakielto | Tekijänoikeus ja luotettavuus (sääntö `downloaded-images-only`) | 2026-12-20 | AI-kuvagenerointi |
| localStorage-pohjaista "oma auto" -profiilia | Ilman palvelinriippuvuuksia | 2026-12-20 | Palvelinpaikka (Firebase Auth/Firestore) |
| Projektikohtainen muistipankki (`.claude/memory/`) | Projektin tietopankki erotettu Claude Coden automaattisesta agent-memory:stä | 2026-12-20 | Automaattinen muisti |
| Teknologiastack: staattinen sivusto, esim. Astro (lukee JSON-datan build-vaiheessa), haku esim. Pagefind, i18n Astron reitityksellä | Yhtenäinen staattinen julkaisu, GitHub Pages -yhteensopiva | 2026-12-20 (ehdotus, odottaa vahvistusta) | Muut SSG-kehykset, palvelinpohjaiset ratkaisut |
| OEM-only: vain OEM-osat ja OEM-osanumerot, ei jälkimarkkinaosia, hintoja, myyjälinkkejä eikä merkkisuosituksia | Projektin lähtökohta, juridinen turva | 2026-12-20 | Jälkimarkkinaosat, hinnat, myyjälinkit |
| Monikielisyysmalli: kielikentät objektissa (esim. `title: { fi: "…", en: "…" }`) | Yksi tietue per kieli, helppo ylläpitää JSON-datassa | 2026-12-20 (ehdotus, odottaa vahvistusta) | Kielikohtaiset tiedostot (esim. `content/fi/`, `content/en/`) |

## Historia

Alkuperäinen suunnitelmaversio 3.0, kansiorakenne claude-code.html (versio 3.0) mukaan.
