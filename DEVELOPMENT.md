# Entwicklung: vorläufige Designentscheidungen

Kurze Liste technischer Entscheidungen mit Begründung und Stand. „Vorläufig“ heißt: Sie gelten, bis es einen Grund gibt, sie zu überprüfen (neue Lean-Version, neues Problem). Wer eine ändert, trägt Datum und Grund hier ein.

Die verbindlichen Arbeitsregeln für Agenten stehen in [AGENTS.md](AGENTS.md), der Plan in [PLAN.md](PLAN.md). Diese Datei sammelt die **Gründe** hinter den Grundentscheidungen, damit man sie nicht aus dem Code erraten muss. Nichts davon ist in Stein gemeißelt.

## Grundentscheidungen, denen das Projekt schon folgt

**Reines Lean-4-Core, kein Mathlib.** Wenige Abhängigkeiten, schneller Bau, jeder kann den Code ohne große Bibliothek nachvollziehen. Geld rechnen wir in ganzen Cent (`Int`/`Nat`), Quoten als `Rat` oder durch ganzzahlige Kreuzmultiplikation; für lineare Arithmetik reichen `omega` und `grind`. Fehlt etwas, bauen wir es klein selbst (siehe `AustrianLawLean/Grundlagen/`), statt Mathlib zu holen. Gilt, solange es ohne geht.

**Sprache: Deutsch.** Kommentare, Bezeichner, Commits, Webseite und Dokumentation sind deutsch, weil das Zielpublikum die deutschsprachige Community ist. Dateinamen ohne Umlaute. Österreichische Rechtsbegriffe bleiben deutsch; Englisch steht nur dort, wo ein englischer Text nötig ist (Kurzfassung in der README, technischer Bericht).

**Die Quelle ist das RIS, nie das Gedächtnis.** Jeder Normtext und jede Rechtsprechung wird vor dem Zitieren am RIS (OGD, CC BY 4.0) gelesen; Zitate sind wörtlich, mit Dokumentnummer und Stichtag in `stand.json`. Was nicht gelesen wurde, steht als „nicht abgefragt“ da. `tools/zitate.py` und das Gate prüfen Zitate gegen den Text. Das RIS wird sparsam abgefragt (Pausen, keine Massenabrufe).

**Wertungen sind dreiwertig, nichts wird erfunden.** Unbestimmte Rechtsbegriffe und Ermessen sind Parameter vom Typ `Grundlagen.Wertung` (`ja`, `nein`, `offen`), nie ein stilles `Bool`. Tatsachen sind Pflichtfelder ohne Voreinstellung; als Voreinstellung ist nur `.offen` erlaubt. Steht aus den Tatsachen fest, dass eine Voraussetzung fehlt, ist die Antwort „nein“, nicht „offen“. Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest. Das macht sichtbar, wo das Recht auf menschliche Wertung angewiesen ist. Einzelheiten: AGENTS.md Abschnitt 3, `Grundlagen/Wertung.lean`.

**Ein Beweis gilt im Modell.** Wir behaupten nie, dass das Modell das Gesetz richtig wiedergibt, nur dass eine Eigenschaft im Modell gilt. Deshalb nennt jedes Modul, was es nicht modelliert und welche Annahmen es trifft, und führt Spannungen (Wortlaut gegen Rechtsprechung, Mehrdeutigkeiten) **benennend, nicht entscheidend** auf. Mehrdeutiger Wortlaut wird als Lesart mit Beweis geführt, damit man sieht, wo die Lesarten abweichen. Jede Datei endet mit „Keine Rechtsauskunft. Siehe README.“

**Keine Abkürzungen im Kernel.** Kein `sorry`, kein eigenes `axiom`, kein `native_decide`, kein `#exit`, kein `debug.*`; geprüft werden nur die drei Standardaxiome.

**Sätze müssen etwas sagen.** Ein Satz, der nur eine Entfaltung der Definition ist, schützt nichts. Neue Sätze sollen durch Mutationen (Grenze um eins verschoben, vertauschte Verknüpfung, entfernte Bedingung) gebrochen werden können; Grenzfälle werden beidseitig geprüft. Zahlen und Fristen werden zusätzlich am RIS-Text nachgesehen, Vergleichsrechnungen in Python (`verify/golden/`) sind von Lean unabhängig.

**Datum und Fristen.** Daten und Fristenden rechnen wir mit `Grundlagen.Datum` und `Grundlagen.Fristende` (Fristende am gleichen Kalendertag; Klemmregel am 29. Februar). Die Verschiebung bei Samstag, Sonntag und Feiertag ist nur dort modelliert, wo ein Modul es ausdrücklich sagt.

**Breite vor Tiefe.** Zuerst möglichst viele Gesetze erfassen (Ringe: Alltag natürlicher Personen, Bürger und Verwaltung, Unternehmen), Vertiefung und Reviews danach. „Erfasst“ heißt: Eintrag mit Hash in `stand.json` und von mindestens einem Modul zitiert; reine Definitions-, Organisations- und Verweisvorschriften dürfen nur zitiert werden, mit Begründung unter „Nicht modelliert“.

**Prüfung vor Veröffentlichung (Gate und Ratschen).** Jede Änderung läuft durch dasselbe Gate (Bau, Quellprüfung, Zitate und Hashes, Verweise, Schnappschüsse der Webseite, Größenwächter, Negativkontrollen, Vergleichsrechnungen; AGENTS.md Abschnitt 3). Wo ein Altbestand nicht sofort sauber ist, steht eine **Ratsche**: Die Liste darf nur schrumpfen (Beispiel: `verify/bool_defaults.json`). Neue Module sind von Anfang an sauber. Eine Ratsche ist ein Werkzeug, kein Ziel: Hält sie gewollte Arbeit auf, wird sie zur Entscheidung vorgelegt und nicht durch Weglassen von Inhalt bedient (Beispiel: die Ratsche der Seitengröße führte dazu, dass Befunde und ein Fall aus Beiträgen fielen, und wurde am 15. 12. 2026 abgeschafft).

**Negativkontrollen nur bei Prüfcode (Label `negativkontrollen`).** Die Negativkontrollen (`verify/check_negative.sh`, #915) dauern etwa neun Minuten. Die CI (`lean.yml`) führt sie deshalb nicht bei jedem Lauf aus, sondern nur
- jede Nacht auf `main` (Nachtlauf um 02:17 UTC) und bei manuellem Start,
- in einem PR, der das Label `negativkontrollen` trägt. Setzen des Labels startet den Lauf neu.

Das Label muss gesetzt werden, wenn der PR Prüfcode ändert: `verify/`, `tools/`, `NegativeControls/`, `site/build.py`, `lakefile`, `lake-manifest.json`, `lean-toolchain`, oder ein Modul, das die Negativkontrollen (transitiv) importieren. Bei anderen Änderungen (Formalisierung, Texte, Webseite) wird es nicht gesetzt. Schlägt der Nachtlauf fehl, hat das Vorrang vor neuer Arbeit.

**Beiträge brauchen ein Review.** Jeder Beitrag, auch von einem Agenten, wird vor dem Mergen an den Quellen geprüft (CONTRIBUTING.md). Reviews stehen im Verzeichnis `reviews/`.

**Webseite aus dem Repository.** Die Seite wird aus Markdown und den Lean-Modulen gebaut: `site/build.py` liefert die Daten, Astro (`web/`) baut die Seiten (seit U5; den alten Bau mit HTML aus Python gibt es seit U6 nicht mehr, siehe unten); die API-Dokumentation kommt aus doc-gen4 (`docbuild/`). Richtwert für eine Textseite sind rund 100 KB; der Größenwächter gibt darüber nur einen Hinweis und schlägt erst ab 1 MB an (AGENTS.md 3b). Die frühere Ratsche „große Seiten dürfen nur schrumpfen“ ist seit 15. 12. 2026 abgeschafft (Harald): Sie führte dazu, dass Inhalt weggelassen wurde.

## Lean-Modulsystem (`module`-Header): nicht verwendet

**Entscheidung (15. 12. 2026, Harald):** Alle Dateien bleiben klassische Lean-Dateien ohne `module`-Header. Keine Migration.

**Stand:** Keine der Dateien unter `AustrianLawLean/` hat einen `module`-Header. Toolchain: siehe `lean-toolchain` (Lean 4, kein Mathlib).

**Gründe:**
* Der Gewinn des Modulsystems (Kapselung, Funktionskörper und Beweise für Importeure verborgen, weniger neu zu bauen, `@[no_expose]` gegen Heartbeat-Verbrauch bei Entfaltungen) kommt vor allem großen Bibliotheken wie Mathlib zugute. Wir haben kein Mathlib und keine Heartbeat-Probleme.
* Das Projekt beweist über Definitionen anderer Module (`by decide`, `rfl`, `example` in Fällen, Fragen und Prüfungen). Im Modulsystem sind `def`-Körper für Importeure standardmäßig verborgen; fast alles müsste mit `@[expose]` freigegeben werden. Das hebt den Vorteil auf und wäre ein großer Umbau.
* Die Prüfwerkzeuge (`tools/ris.py`, `tools/zitate.py`, `verify/check_sources.sh`, die Links-Prüfung) und die API-Dokumentation (doc-gen4) lesen die Quelltexte; sie müssten für die neuen Header und Importe angepasst werden.
* Das Projekt geht in die Breite (mehr Gesetze), nicht in die Tiefe (große Beweisbibliothek). Der mögliche Gewinn bei der Bauzeit steht in keinem Verhältnis zum Aufwand.

**Wann überprüfen:** Wenn die Bauzeit der Gates zum Engpass wird, oder wenn doc-gen4 und die Prüfwerkzeuge das Modulsystem ohne Anpassung unterstützen. Ein Versuch mit einem einzelnen Blatt-Modul in einer Wegwerf-Kopie (was geht kaputt, wie ändert sich die Bauzeit) ist vorher die billigste Antwort.

## Lean-Toolchain: fertige Releases, keine Release-Kandidaten

**Entscheidung (15. 12. 2026, Harald):** Wir wechseln nur auf fertige Lean-Releases (zum Beispiel `v4.37.0`), nicht auf `-rc`-Versionen. Aktuell steht `lean-toolchain` noch auf `v4.37.0-rc1`.

**Folgen beim Wechsel:** `docbuild/lean-toolchain` und den doc-gen4-Tag in `docbuild/lakefile.toml` nachziehen und dort `lake update` laufen lassen; das holt auch die neuere `UnicodeBasic` (Abhängigkeit von doc-gen4, enthält die Korrektur zum Archiv der C-Tabellen, `fgdorais/lean4-unicode-basic#234`).

## Webseite: Umstieg auf Astro

**Entscheidung (15. 12. 2026, Harald):** Die Webseite wird auf Astro umgestellt, statisch gebaut, mit einer pnpm-Umgebung für
JavaScript und TypeScript. Python liefert die Daten (JSON mit Schema), Astro baut daraus die Seiten und bündelt Skripte und Daten mit
Lazy Loading. URLs, „nichts von fremden Servern“ und „ohne JavaScript lesbar“ bleiben. Bisher brauchte der Bau der Seite nur
Python; jetzt braucht der Bau der Seite auch Node und pnpm. Die Lean-Prüfungen kommen ohne aus; die Prüfungen der Webseite
(Links, Seitengröße) messen den Bau mit Astro und brauchen Node 24 und pnpm, auch im Gate.

**Stand:** Konzept in [konzepte/astro-umstieg.md](konzepte/astro-umstieg.md) (Architektur, Schritte U0 bis U6, Gate, Entscheidungen).
Seit dem Umschalten (U5) veröffentlicht `docs.yml` den Bau mit Astro (`web/dist`, darin `docs/` und `leanviz/`). Seit U6 schreibt
`site/build.py` kein HTML-Gerüst mehr: Es liefert nur die Daten (`web/.daten`), legt die lokalisierte API-Dokumentation und die
Deklarationskarte nach `web/.daten/statisch` (Astro übernimmt sie nach `web/dist`) und prüft die Namen im Text gegen die API.
Der alte Bau (`seite()`, `site/seite.js`, die Gleichstand-Prüfung) ist entfernt; Fehler der Astro-Seite werden dort behoben.

**Werkzeuge (seit U1):** Node 24 (`web/.nvmrc`), pnpm über Corepack (Version im Feld `packageManager` von `web/package.json`),
Astro 7, TypeScript 6 (TypeScript 7 passt noch nicht zu `@astrojs/check`), keine UI-Bibliothek. Versionen exakt, `web/pnpm-lock.yaml`
eingecheckt, neue Versionen erst nach sieben Tagen (`minimumReleaseAge` in `web/pnpm-workspace.yaml`), `sharp` nicht installiert
(keine Bildbearbeitung). Telemetrie von Astro ist aus (`ASTRO_TELEMETRY_DISABLED=1`). Lokal:

```sh
verify/bau_webseite.sh                  # API-Index, Daten (site/build.py --daten web/.daten) und Bau mit Astro nach web/dist
cd web && pnpm vorschau                 # Vorschau unter http://localhost:4321/austrian-law-lean/
verify/check_astro.sh                   # Bau samt Typprüfung (astro check) und Test der Rechner
verify/check_links.sh web/dist          # jedes Linkziel der gebauten Seite (Seiten, Anker, Ziele in der API)
verify/check_seitengroesse.sh web/dist  # Größe jeder Seite (AGENTS.md 3b)
```

## Seiten: Listen und Tabellen nicht nach Länge zerlegen

**Entscheidung (15. 12. 2026, Harald):** Listen und Tabellen (zum Beispiel die Modultabellen unter `inhalt/`, `gesetze.html`, `spannungen.html`) werden nicht nach Länge in Teile zerlegt. Getrennt wird nur nach einer logischen Einteilung mit Regel (Gesetz, Thema). Der Größenwächter gibt für sie keinen Hinweis (`OHNE_HINWEIS` in `verify/check_seitengroesse.py`, AGENTS.md 3b).

**Gruppen kleiner Gesetze (seit 15. 12. 2026):** Gleichartige kleine Gesetze und Verordnungen (etwa die rund 240 Notarstellen-Verordnungen) stehen je Gruppe auf einer Seite `gesetze/gruppen/<id>.html` mit einer Tabelle aller Einträge, bei räumlichem Bezug mit Österreich-Karte; Übersicht `gesetze/gruppen.html`. Die Gruppen und ihre Regeln (Titelmuster, Typ, Rechtskreis oder Liste) stehen in `site/gesetzesgruppen.json`; `tools/gesetzesgruppen.py` ordnet jeden Eintrag aus `site/umfang.json` höchstens einer Gruppe zu (getestet in `verify/test_gesetzesgruppen.py`). Auf der Übersicht `gesetze/gruppen.html` steht je Gruppe eine Zeile; ein Gesetz mit Lean-Modulen bleibt immer auch einzeln in seinem Sachgebiet (`gesetze/sachgebiet/<id>.html`). Summen in `site/umfang.json` und die Umfangskarte ändern sich nicht. Geodaten der Karten: Statistik Austria (CC BY 4.0), vereinfacht mit `tools/gruppen_geo.py` nach `site/gruppen-geo.json` (zusätzlich Ortschaften und die Gemeinden von 2011 und 2014 für die Namen aus den Titeln, damit Orte, die heute keine eigene Gemeinde sind, auf der Karte stehen; Namen zuerst mit `python3 tools/gesetzesgruppen.py --ortsnamen`, Quellen und Aufruf im Kopf von `tools/gruppen_geo.py`; Schreibfehler in Titeln stehen mit Beleg in `TITEL_ABWEICHUNG` in `tools/gesetzesgruppen.py` und werden auf der Seite sichtbar gemacht, nie still korrigiert). Eine neue Gruppe braucht nur einen Eintrag in `site/gesetzesgruppen.json`; was sich keinem Ort eindeutig zuordnen lässt, steht auf der Seite unter „nicht zugeordnet“.

## Satzabdeckung als Prüfung, Hinweise und gemeinsamer Mutationstest

**Entscheidung (15. 12. 2026, Harald):** Was bisher von Hand geprüft wurde (ist jeder Satz eines Paragraphen modelliert oder bewusst
ausgelassen, stimmen Zitate von Rechtssätzen, gibt es den genannten Modulverweis, töten die Sätze die üblichen Mutanten), prüfen Werkzeuge.
Keine Prüfung fällt weg; gewonnen wird nur Handarbeit. Einzelheiten in AGENTS.md 3d.

* **Schlüssel der Stellen:** übernommen aus dem öffentlich dokumentierten Schema von offenesrecht.at
  (`<Gesetzesnummer>/p<Nr>/abs<N>/z<N>/lit<x>`, `s<N>` Schlussteil, `t1` ungegliederter Text), damit Abdeckung und Verweise mit dortigen
  Schlüsseln vergleichbar sind. Wir übernehmen nur das Format, keinen Code. Unsere Erweiterung ist die Satzebene `/satz<M>`; die Zerlegung
  in Sätze ist eine Heuristik (Abkürzungen, Ordnungszahlen) und daher nur eine Warnung, die Absatzebene ist scharf.
  `tools/saetze.py --offenes-recht` vergleicht auf Wunsch mit der dortigen Zerlegung (zwischengespeichert, nie im Gate, das ohne Netz läuft).
* **Opt-in:** Die Spalte `stellen` gilt nur für Module mit Tags, damit der Bestand nicht auf einmal nachgezogen werden muss. Neue Pakete
  tragen Tags; ältere Module bekommen sie bei der nächsten Vertiefung.
* **Hinweise statt Regeln, wo es Heuristik ist:** `tools/hinweise.py` bricht nur bei eindeutigen Fehlern ab (Verweis ins Leere, Zitat nicht
  im Text, Gerüst-Marke); Umkehrschluss, wirkungslose Parameter und Namen sind Hinweise für Autor und Review.
* **Zitate offline im Gate:** `verify/zitate_gate.py` prüft alle Wortlaut-Zitate gegen den lokalen Zwischenspeicher. Der Bestand älterer
  Abweichungen (meist sinngemäß wiedergegebene Rechtsprechung in „…“) steht in `verify/zitate_bestand.json` und darf nur schrumpfen.
* **Mutationstest:** ein Werkzeug (`tools/mutiere.py`) mit festen Mutationsarten statt eigener Skripte je Review. Kriterium: Ein Mutant,
  der schon eine Definition bricht, zählt nicht als getötet.

## Kataloge und Vordrucke pflegen

`site/katalog.json` ist die einzige Quelle dafür, was nicht zum Regelungsgehalt zählt (Regel: AGENTS.md Abschnitt 1); sie wird von
Hand gepflegt. Eintrag in `eintraege`: `kreis`, `gesetzesnummer`, `titel` (wie in `site/umfang.json`), `art` (`katalog` oder
`vordruck`), `zahl` (Bestimmungen), `bezeichnung`, `begruendung` (ein Satz), `grundlage` (`dokumentliste` oder `schaetzung`),
`status` und `geprueft` (Datum). Je Vorschrift sind mehrere Einträge möglich (z. B. Katalog und Vordruck), aber nicht zweimal
dieselbe `bezeichnung`, und zusammen nicht mehr Bestimmungen als die Vorschrift hat. Sind nur einzelne Anlagen gemeint, nennt
`anlagen` ihre Nummern. Abgezogen wird nur, was `status: "eingestuft"` hat; `"aufteilung offen"` zählt voll zum
Regelungsgehalt, bis je Anlage geprüft ist. `bekannte_luecken` nennt Vorschriften mit Katalogteil, die noch ohne Zahl sind.

**Stundentafeln:** Gezählt wird je Bestimmung im RIS. Eine Anlage mit Stundentafel und Lehrstoff ist eine Bestimmung und bleibt in
der Zählung Katalog, obwohl die Stundentafel Rahmen ist und formalisiert werden soll. Das Feld `rahmen_offen`
(`"Stundentafel"`) hält das je Eintrag fest; die Seite sagt es offen.

**Staatsverträge:** `staatsvertraege_im_ziel` nennt, was trotz RIS-Typ zum Ziel zählt: ganze Verträge (EMRK samt Protokollen)
oder mit `bestimmungen` (Dokumentnummern) und `beleg` (Dateien im Repo) nur die Bestimmungen im Verfassungsrang; Zähler und
Nenner sind dann nur diese.

Geprüft wird mit `python3 tools/katalog.py` und `python3 verify/test_katalog.py` (im Gate). Nach einer neuen Zählung
(`tools/ris_umfang.py`) oder Änderung der Datei auch `python3 tools/umfang_karte.py` ausführen (Bild `site/umfang.svg` für die
README; die Webseite zeichnet es beim Bau selbst).
