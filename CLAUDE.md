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

## Web-sivuston suunnittelun ja toteutuksen lähtökohdat

- Sivusto on staattinen: HTML + JSON, ei palvelinpuolta, ei tekoälyominaisuuksia
- Ainoa tuettu osien tyyppi: BMW OEM-osanumerot (ks. `part-number-verification.md`, architecture-decisions.md OEM-only -päätös)
- Lähdekieli: suomi, muut kielet käännetään myöhemmin (kielikentät objektissa tai kielikohtaiset tiedostot, architecture-decisions.md:ssä "ehdotus, odottaa vahvistusta")
- Monikielisyys huomioidaan rakenteessa jo nyt, mutta vahvistettava (architecture-decisions.md)
- Sisältöä (korjausohje, osanumero, vikakoodi, momentti) lisättäessä tai muutettaessa aja fact-checker ja safety-reviewer; suomenkielinen teksti finnish-editorilla; ennen julkaisua release-checklist.md:n mukaiset agentit eksplisiittisesti nimellä
- JSON-datan laatu noudatettava `json-data-quality.md`-sääntöä ja validointi hookilla

Huomio: Vahvistetut OEM-numerot vaativat lähdeviitteen (part-number-verification).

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

Deterministiset säännöt, joita kaikki sisällöntuotanto noudattaa: @rules/technical-safety.md, @rules/copyright-and-licensing.md, @rules/downloaded-images-only.md, @rules/finnish-content.md, @rules/json-data-quality.md, @rules/part-number-verification.md ja @rules/release-checklist.md.

- `technical-safety.md` — turvallisuus korjaus- ja diagnostiikkaohjeissa
- `source-validation.md` — lähteiden tarkistus ja tallennus
- `copyright-and-licensing.md` — tekijänoikeus ja kuvien käyttöoikeudet
- `json-data-quality.md` — JSON-tietueiden laatu ja validointi
- `part-number-verification.md` — BMW OEM-osanumeroiden vahvistaminen
- `downloaded-images-only.md` — **AI-kuvagenerointi on kielletty ehdottomasti**
- `finnish-content.md` — suomenkielinen sisältö ja termistö
- `design-and-accessibility.md` — saavutettavuus ja suunnittelu (suunnittelutaso, kontrastit, näppäimistönavigointi)
- `no-hotlinking-and-attribution.md` — kuvien ja linkkien käyttöoikeus (täydentää `copyright-and-licensing.md`)
- `release-checklist.md` — julkaisun hyväksyntävaatimukset (fact-checker, safety-reviewer, finnish-editor, JSON-validointi)

## 5. Hook-konfiguraatio (.claude/settings.json)

Hookit on määritelty `.claude/settings.json`-tiedoston `hooks`-avaimella, ja ne viittaavat skripteihin `.claude/hooks/`:

- `validate-json.sh` — validoi JSON-tiedostot kirjoituksen/muokkauksen yhteydessä (PreToolUse ja PostToolUse)
- `check-content-links.sh` — tarkistaa sisäiset linkit HTML-dokumenteissa tallennuksen jälkeen (PostToolUse)

Käynnistystapoja: `PreToolUse`, `PostToolUse`. `.claude/settings.local.json` on paikallinen tiedosto ja se on gitignoroitu.

## 6. Agentit (.claude/agents/)

Seitsemäntoista agenttimäärittelyä:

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
| `site-architect.md` | Sivuston rakenne, tietomalli, teknologiavalinta, reititys, haku, i18n |
| `ux-designer.md` | Käyttäjäpolut (vikakoodi → korjausohje → osat), sivupohjat, mobiili ensin |
| `frontend-developer.md` | Komponentit ja sivut, JSON-datan renderöinti, kielivalinta ja i18n-reititys |
| `content-data-agent.md` | JSON-sisällön ylläpito (ID:t, viittaukset, kuvapolkut, changelog) |
| `fact-checker.md` | Osanumerot, vikakoodit, momentit, nesteet, lähteet ja soveltuvuus (vain lukuoikeus) |
| `safety-reviewer.md` | Turvallisuusvaroitukset, momentit ja korjausohjeet (vain lukuoikeus, kielikohtaisesti jokaisella kielellä erikseen) |
| `finnish-editor.md` | Kieli ja tekninen termistö (käännöstarkistus kohdekielelle) |
| `qa-accessibility.md` | Testit, WCAG, suorituskyky, JSON-validointi, linkkitarkistus, puuttuvien käännösten ja fallbackien tarkistus |
| `seo-agent.md` | Metatiedot, schema.org, sitemap, hreflang, kielikohtaiset metatiedot ja polut |

Vastuun rajaaminen (KE-04): sama tuotos ei kuulu kahdelle määrittelylle. Esimerkiksi OEM-numeron tutkimus toteutetaan `parts-researcher`-agentilla, kun taas skill `bmw-oem-parts-search` sisältää vain menettelyohjeen.

## 7. Skillit (.claude/skills/)

Kahdeksantoista toistettavaa työohjetta:

`bmw-ista-guide`, `bmw-fault-code-research`, `bmw-oem-parts-search`,
`bmw-vehicle-fitment-check`, `bmw-f11-535i`, `repair-guide-authoring`,
`source-verification`, `json-content-maintenance`, `finnish-technical-writing`,
`website-architecture`, `json-schema-design`, `ui-components`,
`design-system`, `search-and-filtering`, `image-handling`, `seo`,
`accessibility-performance`, `deploy-and-ci`, `bmw-diagnostic-workflow`,
`torque-and-fluids-reference`, `finnish-automotive-terminology`, `repair-difficulty-and-tools`.

Jokaisella skillillä on oma kansionsa ja tiedosto `SKILL.md`.

## 8. Työnkulku web-työlle

### Sisällön lisääminen tai muuttaminen

Kun korjausohje, osanumero, vikakoodi tai momentti lisätään tai muutetaan:

1. Aja **fact-checker**-agentti (osat, vikakoodit, momentit, Nesteet, lähteet ja soveltuvuus).
2. Aja **safety-reviewer**-agentti (turvallisuusvaroitukset, momentit, korjausohjeet, kielikohtaisesti jokaisella kielellä erikseen).
3. Aja **finnish-editor**-agentti (suomenkielinen teksti ja termistö).
4. Vahvista, että JSON-tietue on läpäissyt `.claude/hooks/validate-json.sh`.

Ennen julkaisua suoritettava **release-checklist.md** -checklist:
- fact-checker-hyväksyntä
- safety-reviewer-hyväksyntä
- finnish-editor-hyväksyntä
- läpäisty JSON-validointi
- monikielisessä sisällössä hyväksyttävä erikseen jokaiselle julkaistavalle kielelle

### Tehtävätyyppi → käytettävä agentti ja skill

| Tehtävätyyppi | Käytettävä agentti | Käytettävä skill |
|---|---|---|
| Uusi OEM-osa | `parts-researcher` | `bmw-oem-parts-search` |
| Vikanumero | `fact-checker` | `bmw-fault-code-research` |
| Korjausohje | `safety-reviewer` | `repair-guide-authoring` |
| Finnish kieli | `finnish-editor` | `finnish-technical-writing` |
| Monikielisyys | `site-architect` | `website-architecture`, `seo` |
| Saavutettavuus | `qa-accessibility` | `accessibility-performance` |

### Julkaisu

Jokainen julkaisu edellyttää release-checklistin suorittamista ja kaikkien agenttien (fact-checker, safety-reviewer, finnish-editor) ekspliittistä nimellä kutsumista ja tulosten kirjaamista.

## 9. Muistipankki (.claude/memory/)

Projektin oma kuratoitu muistipankki, joka ladataan `CLAUDE.md`:n tai skillien kautta. Se ei ole Claude Coden automaattista agent-muistia (agent-memory sijaitsee käyttäjäkohtaisissa kansioissa, ei projektikansiossa).

Tiedostot: `MEMORY.md` (hakemisto), `project-context.md`, `architecture-decisions.md`, `vehicle-facts.md`, `ista-coverage.md`, `verified-fault-codes.md`, `verified-part-numbers.md`, `source-register.md`, `open-questions.md`.

## 10. Kehitystyön kulku

Seuraa `planning/TODO.md`-tehtävälistaa (LC-001 → LC-024). Tilanmuutokset:
`not_started` → `in_progress` → `review` → completed. `blocked` käytetään esteen aikana. LC-023 on poistettu käytöstä (ks. Korjausraportti MA-02).

## 11. Git ja julkaisu

- Tee työ omalla haarallasi ja avaa pull request päähaaraan `main`.
- GitHub Pages julkaisee julkiset tiedostot `public/`-kansiosta.
- Lopeta commitviesti rivillä:
  `Co-Authored-By: Claude Code <noreply@anthropic.com>`
- Lopeta pull request -kuvaus rivillä:
  `🤖 Generated with [Claude Code](https://claude.com/claude-code)`
- Älä koskaan keksi BMW OEM-osanumeroita äläkä generoi kuvia tekoälyllä (ks. säännöt kohdat 4 ja 6).
