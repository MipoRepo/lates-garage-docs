# Claude Code -toimintaohjeet — Late's Garage

Versio 3.0 · paikallinen ohje · ISTA+ 4.57.30

## 1. Tarkoitus

Tämä tiedosto on Claude Coden rakennusaikainen toimintaohje projektille Late's Garage. Se kokoaa yhteen projektin kansiorakenteen, säännöt, hook-konfiguraation, agentit, skillit ja muistipankin siten kuin ne on määritelty paikallisessa ohjeessa `claude-code.html` (osiot 5.3–5.6).

Ohje koskee vain rakennusaikaa (kehitys ja sisällöntuotanto). Se ei sisällä loppukäyttäjäohjeita julkaistavasta sivustosta.

## 1.1 MVP (Minimal Viable Product) -focus

Ensimmäisessä MVP-vaiheessa keskitytään seuraaviin alueisiin:

- **Täydellinen ISTA+ 4.57.30 -ohje ja täydelliset diagnostiset tiedot** — kaikki diagnostikkaohjeet koskevat yksinomaan tätä versiota, ISTA/P ei kuulu projektiin
- **Varaosahaku** — OEM-numeroiden etsiminen, normalisointi ja vahvistaminen; luonnolliset kuvat korvataan vain laillisesti ladatuilla kuvilla, joilla on vahvistettu käyttöoikeus
- **Korjausohjeet** — loogisesti järjestetyt kiristysmomentit, purku-kasauskuvat ja vaihe-ohjeet
- **BMW F11 535i N55** — muun muassa F11-mallikohtaiset ohjeet, viat ja korjausvideot keskittyvät tähän malliin muissa osioissa

Muissa osioissa keskitytään BMW F11 535i N55 -autoon ja siihen liittyvien järjestelmien, oheislaitteiden ja erikoisuuksien käsittelyyn.

Ohje koskee vain rakennusaikaa (kehitys ja sisällöntuotanto). Se ei sisällä loppukäyttäjäohjeita julkaistavasta sivustosta.

## 2. Projekti ja repositorio

- Nimi: Late's Garage
- Dokumentseloste (Claude Codehallinta): https://github.com/MipoRepo/lates-garage-docs.git (nimi `lates-garage-docs`, ilman heittomerkkiä)
- Implementointirepositorio: git@github.com:MipoRepo/lates-garage.git (nimi `Lates-garage`, isolla alkukirjaimella, ilman heittomerkkiä)
- Paikallinen kansio: F:\github-repositories\Late's-garage-docs
- Paikallinen projekti-kansio: pyproject.toml (TOML-konfiguraatio, PEP 518)
- Päähaara: `main`
- Tyyppi: staattinen tieto- ja ohjaussivusto (HTML + JSON), ei palvelinpuolta ja ei tekoälyominaisuuksia
- Ainoa tuettu diagnostiikkaversioni: BMW ISTA+ 4.57.30

Huomio: Dokumentselosteessa (late's garage -docs) hallitaan Claude Code -toimintaa, kansiorakennetta, agenteja, skilllejä ja muistipankkia. Implementointirepositori on tarkoitettu varsinaiselle projektille ja toteutustiedostoille. Käytä `@agent`-määrityksiä ja -ohjeita dokumentoseselosteessa.

## 3. Kansiorakenne (claude-code.html, osio 5.3)

```
lates-garage-docs/
├── CLAUDE.md              # Tämä tiedosto
├── README.md              # Repositorion kuvaus
├── .gitignore             # Sulkee pois planning/, sources/ ja local-tiedostot
├── .claude/               # Claude Coden projektikohtainen konfiguraatio
│   ├── settings.json      # Jaetut projektiasetukset (hooks määritellään tässä)
│   ├── settings.local.json # [GITIGNORED] Paikalliset asetukset
│   ├── rules/             # Deterministiset säännöt
│   ├── agents/            # Claude Coden agenttimäärittelyt
│   ├── skills/            # Toistettavat työohjeet
│   ├── hooks/             # Tarkistusskriptit
│   └── memory/            # Projektiin kuratoitu muistipankki
├── planning/              # [GITIGNORED] Suunnittelutiedostot
├── sources/               # [GITIGNORED] Ladatut lähdemateriaalit
├── data/                  # Staattisen sivuston julkinen JSON-data
├── src/                   # Staattisen verkkosivun lähdekoodi
├── scripts/               # Rakennusaikaiset skriptit
├── tests/                 # Testit
└── public/                # Sivuston julkiset staattiset tiedostot
```

## 4. Säännöt (.claude/rules/)

Deterministiset säännöt, joita kaikki sisällöntuotanto noudattaa:

- `technical-safety.md` — turvallisuus korjaus- ja diagnostiikkaohjeissa
- `source-validation.md` — lähteiden tarkistus ja tallennus
- `copyright-and-licensing.md` — tekijänoikeus ja kuvien käyttöoikeudet
- `json-data-quality.md` — JSON-tietueiden laatu ja validointi
- `part-number-verification.md` — BMW OEM-osanumeroiden vahvistaminen
- `downloaded-images-only.md` — **AI-kuvagenerointi on kielletty ehdottomasti**
- `finnish-content.md` — suomenkielinen sisältö ja termistö

## 5. Hook-konfiguraatio (.claude/settings.json)

Hookit on määritelty `.claude/settings.json`-tiedoston `hooks`-avaimella, ja ne viittaavat skripteihin `.claude/hooks/`:

- `validate-json.sh` — validoi JSON-tiedostot kirjoituksen/muokkauksen yhteydessä (PreToolUse ja PostToolUse)
- `check-content-links.sh` — tarkistaa sisäiset linkit HTML-dokumenteissa tallennuksen jälkeen (PostToolUse)

Käynnistystapoja: `PreToolUse`, `PostToolUse`. `.claude/settings.local.json` on paikallinen tiedosto ja se on gitignoroitu.

## 6. Agentit (.claude/agents/)

Kahdeksan agenttimäärittelyä (osio 5.4):

| Agentti | Vastuu |
|---|---|
| `bmw-ista-specialist.md` | Vain ISTA+ 4.57.30: käyttö, ajoneuvotuki, testisuunnitelmat, lähdevarmistus |
| `bmw-diagnostics-specialist.md` | Vikakoodit, ohjainlaitteet, diagnostiikkapolut |
| `bmw-mechanic.md` | Korjausvaiheet, työkalut, turvallisuus, lopputarkistukset |
| `parts-researcher.md` | Varaosahaku, OEM-numerot, soveltuvuus, kuvien lataus |
| `technical-researcher.md` | Lähteiden etsintä ja lataus, ristiriitojen selvitys |
| `technical-writer-fi.md` | Suomenkielinen teksti, termistö, käännökset |
| `web-architect.md` | Staattisen sivuston arkkitehtuuri, komponentit, JSON-mallit |
| `quality-assurance.md` | Testit, JSON-validointi, linkit, kuvien tarkistus, ei AI-ominaisuuksia |

Vastuun rajaaminen (KE-04): sama tuotos ei kuulu kahdelle määrittelylle. Esimerkiksi OEM-numeron tutkimus toteutetaan `parts-researcher`-agentilla, kun taas skill `bmw-oem-parts-search` sisältää vain menettelyohjeen.

## 7. Skillit (.claude/skills/)

Yhdeksän toistettavaa työohjetta (osio 5.5):

`bmw-ista-guide`, `bmw-fault-code-research`, `bmw-oem-parts-search`,
`bmw-vehicle-fitment-check`, `bmw-f11-535i`, `repair-guide-authoring`,
`source-verification`, `json-content-maintenance`, `finnish-technical-writing`.

Jokaisella skillillä on oma kansionsa ja tiedosto `SKILL.md`.

## 8. Muistipankki (.claude/memory/)

Projektin oma kuratoitu muistipankki, joka ladataan `CLAUDE.md`:n tai skillien kautta. Se ei ole Claude Coden automaattista agent-muistia (agent-memory sijaitsee käyttäjäkohtaisissa kansioissa, ei projektikansiossa).

Tiedostot: `MEMORY.md` (hakemisto), `project-context.md`, `architecture-decisions.md`, `vehicle-facts.md`, `ista-coverage.md`, `verified-fault-codes.md`, `verified-part-numbers.md`, `source-register.md`, `open-questions.md`.

## 9. Kehitystyön kulku

Seuraa `planning/TODO.md`-tehtävälistaa (LC-001 → LC-024). Tilanmuutokset:
`not_started` → `in_progress` → `review` → completed. `blocked` käytetään esteen aikana. LC-023 on poistettu käytöstä (ks. Korjausraportti MA-02).

## 10. Git ja julkaisu

- Tee työ omalla haarallasi ja avaa pull request päähaaraan `main`.
- GitHub Pages julkaisee julkiset tiedostot `public/`-kansiosta.
- Lopeta commitviesti rivillä:
  `Co-Authored-By: Claude Code <noreply@anthropic.com>`
- Lopeta pull request -kuvaus rivillä:
  `🤖 Generated with [Claude Code](https://claude.com/claude-code)`
- Älä koskaan keksi BMW OEM-osanumeroita äläkä generoi kuvia tekoälyllä (ks. säännöt kohdat 4 ja 6).
