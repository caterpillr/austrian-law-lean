# AGENTS.md — Arbeitsweise und Regeln für Agenten in `austrian-law-lean`

Dieses Dokument legt verbindlich fest, wie autonome Agenten dieses Repository weiterentwickeln,
neue Arbeitspakete (Milestones) definieren, Gesetzesänderungen erkennen und jede Änderung prüfen.

## 1. Vision und Priorisierung

* **Leuchtturm-Ziel (Stretch Goal):** Langfristig 100 % der österreichischen Gesetze (Bundes- und
  Landesrecht) in Lean 4 formalisieren — nicht als reine Abschrift, sondern samt bewiesener
  Eigenschaften, Beispielfragen (`Fragen.lean`), Prüfungsfällen über mehrere Gesetze (`Faelle/`),
  Dokumenten- und Vertragsprüfungen (`Pruefungen/`) sowie laufender Aktualisierung gegen das RIS.
* **Priorisierung von innen nach außen (Ringe):**
  1. **Ring 1 — Alltag natürlicher Personen (höchste Priorität):** Gesetze, mit denen Menschen im
     Alltag unmittelbar zu tun haben — Eigentum, Geschäftsfähigkeit, Altersgrenzen, Jugendschutz,
     Vereinsrecht, Wohnen/Miete, Einkommensteuer, Wahlrecht, **Strafrecht (allgemeine Lehren &
     Alltagsdelikte)**, **Verbraucherrecht/Kauf/Gewährleistung/Fernabsatz**, **Erbrecht & Familie**,
     **Arbeitsrecht (Arbeitnehmer)**, **Straßenverkehr & Kfz (StVO, FSG, KFG, KHVG)**, Nachbar- und
     Miteigentumsrecht, **Immobilienkauf & Grundbuch**, **Schule**, **Universität & Studienförderung**,
     **Familienleistungen** sowie Schulden und Privatkonkurs.
  2. **Ring 2 — Bürger gegenüber Verwaltung, Staat und Sozialsystem:** Verwaltungsverfahren (AVG,
     VStG), Grundrechte (StGG, EMRK), Sozial- und Arbeitslosenversicherung (ASVG, AlVG),
     Datenschutz (DSG/DSGVO), Melde- und Staatsbürgerschaftsrecht.
  3. **Ring 3 — Juristische Personen, Unternehmen und Wirtschaftsrecht:** UGB, GmbHG, FlexKapGG,
     AktG, KStG, UStG, Gewerbeordnung, Immobilien in Gesellschaften und Privatstiftungen,
     Insolvenzordnung (Unternehmensinsolvenz), Wettbewerbs- und Immaterialgüterrecht.
  Die konkreten Arbeitspakete samt Kandidaten-Paragraphen und empfohlener Reihenfolge stehen in
  `PLAN.md` („Reihenfolge und Langfrist-Plan“).
* **Regelungsgehalt und Kataloge (Harald, 21. 12. 2026):** Das Ziel „100 %“ gilt für den Regelungsgehalt:
  Voraussetzungen und Rechtsfolgen, Fristen, Beträge, Zuständigkeiten, Verfahren. Normen oder Anlagen, die nur
  aufzählen oder Inhalte beschreiben (Lehrstoff je Fach in Lehrplänen, Ausbildungs- und Prüfungsstoff,
  Stoff-, Berufs- oder Ortslisten ohne eigene Rechtsfolge), heißen **Katalog**: Formalisiert wird ihr Rahmen
  (wer erfasst ist, Geltung, Übergang, Stundenausmaß, Verweise); der Katalog selbst höchstens als Daten nach einem
  Schema (wie die Gruppen kleiner Vorschriften, Abschnitt 3), nie Wort für Wort als Lean-Logik. Tarife, Gebühren
  und Tabellen, mit denen gerechnet wird, sind kein Katalog. Staatsverträge und Kundmachungen über ihren
  Geltungsbereich zählen vorerst nicht zum Ziel (eigenes späteres Vorhaben), außer das innerstaatliche Recht
  verweist unmittelbar auf sie (z. B. EMRK). Die Einstufung als Katalog steht je Gesetz bzw. Anlage mit Begründung
  im Stand und ist prüfbar. Was nicht nachgebaut wird (Staatsverträge, Kataloge, Vordrucke), zählt nicht zur Gesamtmenge;
  Webseite und Karte nennen nur den Anteil am Regelungsgehalt und zeigen den Rest in eigener Farbe (Harald, 28. 12. 2026).
  Im Zweifel gilt Regelungsgehalt.
  **Trennlinie (Harald, 22. 12. 2026):** Was beschreibt, was jemand lernen oder können soll, ist Katalog; was über
  Zulassung, Bestehen oder nötige Stunden entscheidet, wird formalisiert; Anlagen mit beidem werden aufgeteilt. So bei
  den Ausbildungen der Gesundheitsberufe, der Grundausbildung im Bundesdienst, den FH-Ausbildungen der
  medizinisch-technischen Dienste (Mindestanforderungen an die praktische Ausbildung: formalisieren) und den
  Ausbildungsordnungen der Lehrberufe (Prüfungsaufgaben: Katalog; Dauer, Bewertung, Bestehen: formalisieren).
  Prüfungsordnungen sind kein Katalog (Prüfungsgebiete als Tabelle), bei Curricula und Bildungsstandards nur die
  Kompetenzanlagen. **Vordrucke und Muster** (Zeugnisse, Formulare) zählen wie Kataloge, mit eigener Kennzeichnung
  „Vordruck“: Formalisiert wird, wann sie zu verwenden sind und welche Angaben Pflicht sind. Listen, an denen eine
  Rechtsfolge hängt (Suchtgifte, Abfallarten, Bundesstraßen), sind Regelungsgehalt. Für Landesrecht gilt dasselbe.
* **Keine Rechtsauskunft:** Jede Datei weist ausdrücklich darauf hin („Keine Rechtsauskunft. Siehe
  README.“).

## 2. Wie neue Arbeitspakete (Milestones) definiert werden

Für freiwillige Beiträge zu freigegebenen Issues beschreibt [protocol.txt](protocol.txt) die Auswahl
und Reservierung im vereinbarten Aufgabenbudget. Vor der internen Vergabe eines solchen Issues
mit `python3 tools/aufgaben.py --issue NUMMER` prüfen, ob schon jemand daran arbeitet oder ein
Ergebnis eingereicht hat. Freigabe und Abnahme stehen in [CONTRIBUTING.md](CONTRIBUTING.md#freiwillige-aufgaben).

**Was steht als Nächstes an? Nachsehen, in dieser Reihenfolge:**

1. **Offene PRs:** `gh pr list --state open`. Beiträge von außen haben Vorrang, damit sie nicht veralten
   oder sich überlappen; jedes PR wird reviewt, bevor es gepusht wird (Ablauf und Wünsche an Beitragende in
   `CONTRIBUTING.md`).
   **Neue Committer:** Wer noch keinen gemergten PR hat, bekommt vor dem Merge eine
   genaue Durchsicht des Diffs (Änderungen an `.github/`, `tools/`, `verify/`, Skripten, Abhängigkeiten, Netzzugriffen) und wird
   nur nach Rückfrage beim Maintainer gemergt. Der stündliche Check (CronCreate, nur in der laufenden Sitzung) folgt dieser Regel.
2. **Issues und Kommentare von anderen:** `gh issue list --state open` (Autor nicht der Maintainer) und neue
   Kommentare fremder Konten
   (`gh api --paginate "repos/haraldschilly/austrian-law-lean/issues/comments?since=<Datum>&per_page=100"`, ohne `--paginate` fehlen Kommentare).
   Ansagen („ich arbeite daran“) gelten nur befristet (`CONTRIBUTING.md`, „Wer arbeitet woran?“); eine verfallene
   blockiert nichts, und kein Agent wartet auf eine fremde Ansage.
   **Gemini-Kommentare des Maintainers:** Kommentare von `haraldschilly`, die mit „Gemini-Recherche“ beginnen, sind Vorrecherchen
   des Maintainers zu offenen Issues. Sie sind meist nützlich, aber nie ungeprüft zu übernehmen (Codezahlen können veraltet sein,
   Beispiele ohne Fundstelle zählen nicht). Der stündliche Check meldet nur ihre Zahl. Gelesen werden sie gestaffelt nach einer
   Rangliste in `PLAN.md` („Gemini-Triage“): zuerst vermutete Fehler im Modell, die sich gegen Code und RIS bestätigen, dann kleine
   sichere Verbesserungen, dann größere Umbauten (eigene Pakete), zuletzt Anregungen ohne Beleg; höchstens ein bis zwei Einträge
   zwischen zwei Paketen, nie hundert auf einmal. Ein Eintrag ist erledigt, wenn er gegen Code und RIS geprüft ist und im Issue ein
   Kommentar mit der Fundstelle steht.
3. **Neue Gesetze und Änderungen:** Quelle A unten (`tools/ris.py stand`, `tools/ris.py aenderungen`);
   Aktualisierungen gehen neuen Modulen vor.
4. **Plan:** `PLAN.md`, Abschnitt „Nächste Sitzung“ und die offenen Arbeitspakete (nicht durchgestrichen),
   dann Quelle B.
5. **Offene Issues aus Reviews:** die eigenen Issues, gesammelt abarbeiten, wenn 1 bis 4 nichts ergeben.

Arbeitspakete entstehen aus **zwei Quellen**, die vor jedem neuen Zyklus geprüft werden:

### Quelle A: Aktualisierungs- und Änderungs-Check (immer zuerst!)

1. `python3 tools/ris.py stand` ausführen (der volle Lauf dauert über zehn Minuten; gezielt mit `--norm "ABGB §6"` und/oder
   `--gericht Vwgh`, beide wiederholbar, ohne `abdeckung` und ohne `--speichern`; die Meldungen nennen Auslöser-Geschäftszahl, Datum und ECLI) → meldet neue geltende Fassungen, angekündigte künftige
   Fassungen, geänderte Paragraphen in `abdeckung`-Gesetzen und neue/geänderte Höchstgerichts-
   Rechtsprechung.
2. `python3 tools/ris.py aenderungen --tage 30 --pakete` (bzw. `--seit <stand>` und ggf. `--teil alle`
   für Verordnungen wie Inflationsanpassung) ausführen → meldet neue BGBl.-Kundmachungen und
   ordnet sie automatisch in:
   * **`[AKTUALISIERUNG]`** (betrifft bereits modellierte Gesetze) → hat Vorrang vor neuen Modulen!
   * **`[NEU]` / `[NOVELLE]`** (neue Gesetze oder Novellen unmodellierter Materien) → wird nach
     Ring-Priorität bewertet und bei hoher Alltagsrelevanz in `PLAN.md` eingereiht.
3. Jedes **Aktualisierungs-Arbeitspaket** umfasst zwingend:
   * RIS-Text der neuen Fassung abrufen, Änderungen in das Lean-Modell einpflegen, den Stand in `stand/`
     aktualisieren (`dokumentnummer` / `bekannt` / `notiz`).
   * **Änderungstest** in `AustrianLawLean/Aenderungen.lean` (Vorher/Nachher- oder Grenzfall-Satz),
     damit die Gesetzesänderung dauerhaft von CI und Lean-Kernel abgesichert ist.

### Quelle B: Roadmap-Arbeitspakete (in `PLAN.md`)

Ein fachliches Arbeitspaket (Milestone) wird so geschnitten, dass es **in sich abgeschlossen,
prüfbar und aussagekräftig** ist:

1. **Abgrenzung:** Ein Gesetz oder ein eng zusammengehöriges Themenpaket (z. B. „StGB: Notwehr,
   Versuch, Verjährung & Eigentums-/Körperverletzungsdelikte“ oder „FAGG & Gewährleistung +
   Dokumentenprüfung Online-AGB“). Seit 29. 12. 2026 gilt: ein ganzes kleineres Gesetz oder ein zusammenhängender Teil
   eines großen (Abschnitt, Hauptstück; Richtwert 20 bis 40 Bestimmungen ohne Lücken), keine einzelnen Paragraphen aus
   vielen Gesetzen. Bei großen Gesetzen steht zuerst die Aufteilung fest. Vorrang haben Kerngesetze und angefangene
   Gesetze. Klein bleiben dürfen Korrekturen, neue Fassungen, Rechtsprechung zu erfassten Stellen und einzelne Issues.
2. **Mindestumfang eines fertigen Pakets:**
   * Mindestens ein neues oder substanziell ausgebautes Modul mit wortgetreu aus dem RIS
     verifizierten Zitaten, Fassungsdatum, Dokumentnummern (`NOR…`/`L??…`), `## Rechtsprechung`
     (mit RS-Nummer / ECLI), `## Befunde` und `## Nicht modelliert`.
   * Mindestens ein **nicht-trivialer Satz** (kein reines Ausrollen einer Definition) + mindestens
     ein **Nicht-Leerheits-Beispiel** + mindestens ein **Rechtsprechungssatz** (mit ECLI).
   * Passende Fragen in `AustrianLawLean/Fragen.lean` (2–4 prägnante Alltagsfragen).
   * Wo sinnvoll: ein mehrgesetzlicher Prüfungsfall in `AustrianLawLean/Faelle/` oder eine
     zweistufige Dokumentenprüfung (Vollständigkeit + Rechtskonformität + Gegenbeispiele) in
     `AustrianLawLean/Pruefungen/`. Gibt ein Modul einen Prüfbericht als Text aus (`#eval IO.println (bericht …)`), bekommt es
     eine Seite „Ausprobieren“ (Abschnitt 3a unten).
   * Aktualisierung des Stands in `stand/` (`normen`, `judikatur`, ggf. `abdeckung`), die Zeile `-- Modultabelle:` im
     Modul (3d), danach `python3 tools/module_erzeugen.py` (erzeugt `AustrianLawLean.lean` und `site/module.md`, Quelle
     der Seite „Inhalt“), `PLAN.md` und `site/befunde.md`.
3. **Archivierung erledigter Ringe in `plan-archiv/` (seit 11. 12. 2026):**
   * Sobald ein ganzer Ring oder ein abgeschlossener Themenblock vollständig erledigt ist (keine offenen
     `AP nn` mehr darin), wird er aus `PLAN.md` in eine eigene, überschaubare Datei unter `plan-archiv/`
     ausgelagert (z. B. `plan-archiv/ringe-16-20.md` oder `plan-archiv/ring-16.md`, ca. 200–400 Zeilen je
     Datei — keine einzelne endlos wachsende Archivdatei).
   * In `PLAN.md` bleibt unter „Erledigte Ringe (Archiv)“ ein einzeiliger Link auf die neue Archivdatei,
     damit `PLAN.md` kurz und auf offene Arbeiten fokussiert bleiben.
   * Die historische Änderungsgeschichte bleibt zusätzlich über `git log` nachvollziehbar; die Auslagerung
     bewahrt insbesondere die „Offen:“-Notizen der erledigten Arbeitspakete.

## 3. Verbindliche Arbeitsweise pro Arbeitspaket

1. **Erst im RIS prüfen, nie aus dem Gedächtnis:**
   * Bundesrecht: `python3 tools/ris.py "<Gesetzestitel>" § <Nr>` (ggf. `--datum YYYY-MM-DD`).
   * Landesrecht: `python3 tools/ris.py "<Titel>" § <Nr> --land <Bundesland>`.
   * Ganzes Gesetz: `python3 tools/ris.py gesetz "<Titel>" [--land <Land>]`.
   * Rechtsprechung: `python3 tools/ris.py judikatur "<Norm>" [--gericht Justiz|Vwgh|Vfgh|Lvwg] --text`.
   * EU-Recht (Verordnungen, Richtlinien): `python3 tools/cellar.py <CELEX> --art <Nr>` (z. B. `32021R0782 --art 19`; `--volltext`, `--json`, `--sprache`). Ruft CELLAR höflich ab (1 s Pause), legt das Roh-HTML in `.ris-cache/cellar/` ab und gibt SHA-256 (`eu-text-v1`) von Gesamttext und Artikel aus; Zitate aus EU-Recht werden so geprüft.
   * **Sparsam abfragen** (1–2 Aufrufe pro Norm, keine Massenabrufe; OGD-FAQ des RIS beachten).
2. **Modellierungsregeln in Lean 4:**
   * Reiner **Lean-4-Core ohne Mathlib** (`lean-toolchain` beachten; `autoImplicit = false`,
     `relaxedAutoImplicit = false`).
   * **Kein `sorry`, kein `axiom`, kein `native_decide`, kein `#exit`, kein `debug.*`.**
   * Deutsche Bezeichner und Kommentare, keine Umlaute in Dateinamen.
   * Geld in ganzen Cent (`Int`/`Nat`), Quoten als `Rat` oder ganzzahlige Kreuzmultiplikation.
   * Unbestimmte Rechtsbegriffe und Ermessen werden als Parameter modelliert, nicht erfunden. Eine Wertung hat den Typ
     `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), nie `Bool := true` oder `:= false`; als Voreinstellung ist nur `.offen`
     erlaubt (sichtbar im Feld), nie `.ja` oder `.nein`. Der Ergebnistyp hat dafür einen eigenen Offen-Ausgang, und eine Bool-Funktion
     „steht fest“ heißt `…Festgestellt` oder `…Feststehend` (ihr `false` darf nicht wie „nein“ wirken). Wer eine Wertung entscheidet,
     nennt die Annahme dort, wo der Leser das Ergebnis liest (Näheres im Kopf von `Grundlagen/Wertung.lean`).
   * **Kernlogik-Regeln (seit 11. 12. 2026, Audit `reviews/2026-12-11-kernlogik-audit.md`, AP 209):**
     * **Keine stillen Tatsachen-Defaults.** Eingabe-Strukturen für Rechtsprüfungen tragen in **neuen** Modulen keine stillen
       `Bool := true`- oder `Bool := false`-Voreinstellungen (#618, #605, #637). Tatsachen sind Pflichtfelder, Wertungen haben die
       Voreinstellung `.offen`; Voreinstellungen für Beispiele und Tests stehen in ausdrücklichen `muster`-/`beispiel`-Definitionen.
       Für bestehende Module gilt der Ratchet unten: kein Anstieg, bei jeder Berührung abbauen.
     * **Feststehend schlägt offen; Tat- und Rechtsfrage getrennt.** Feststehende Tatbestandsausschlüsse und Mängel werden **vor**
       offenen Wertungen ausgewertet: Steht aus den Tatsachen fest, dass ein Tatbestand ausscheidet oder eine Voraussetzung fehlt,
       ist das Ergebnis „nein“ bzw. der Mangel, nie „offen“ (#780, #601, #777; #601 und #777 betreffen die Antwort, nicht den
       Grund). **Feststehend schlägt offen gilt für die praktische Antwort (die `…W`-Sicht); ein Ergebnistyp, der den Grund trägt,
       darf offen sein, solange der Grund offen ist, und muss dann eine `…W`-Sicht haben** (Paket F, Bericht A1; Vorbilder:
       `MarkSchG.hatVerbotsrecht`, `NAeG.Namensaenderung.bewilligtW`, `VbVG.Verantwortlichkeit.verantwortlichW`). Eine Tatfrage (aus
       den Eingaben berechenbar) und eine Rechtsfrage (Wertung) werden nicht in einer einzigen `Wertung` vermischt, sondern in
       getrennten Feldern oder Schritten geführt.
     * **Offene Lesarten nicht im Code entscheiden** (Review von ZPO Paket 7, 16. 12. 2026). Lässt der Wortlaut oder die
       Rechtsprechung eine Frage offen (zwei Lesarten, Spannung zwischen Rechtssätzen, Rechtssatz ohne Fall im Text), dann gibt das
       Modell dort `.offen` bzw. „nicht geregelt“, oder es führt die Lesart als Eingabe mit der Voreinstellung `.offen`. Eine fest
       verdrahtete Lesart ist nur zulässig, wenn der Doc-Kommentar sie als Lesart nennt und ein Satz den Unterschied an einem Beispiel
       zeigt. Ein Rechtssatz, der nur sagt, was etwas *nicht* ist, macht daraus kein „ausgeschlossen“.
     * **Fristen nie von Hand rechnen.** Ein Fristende entsteht immer über die Bausteine mit Kalender
       (`Grundlagen/Fristende.lean`: Feiertage, Karfreitag, 24. Dezember, Regel des Verfahrens; Tagesfristen der ZPO:
       `ZPO.Bevollmaechtigte34.tagesfristEnde`/`tagesfristEndeOffen`), nie als `Tag + n` mit eigenem Vergleich. Ein Grenzfall mit
       Fristende auf einem Feiertag gehört zu den Beispielen. Hängt das Ende an einer offenen Frage (etwa Karfreitag), ist es ein
       `Ende` zwischen zwei Tagen, kein einzelner Tag.
     * **Fristen: Rahmen, Beginn, Richtung** (Reviews `reviews/2026-12-15-alvg-paket-01.md`, `…-bpgg-paket-01.md`, `…-kschg-paket-01.md`).
       Der Rahmen der Verschiebung (§ 33 Abs 2 AVG, § 126 Abs 2 ZPO, § 903 ABGB, Art 5 EuFrÜb) ist ein Parameter, nie fest verdrahtet: Entscheidet
       ein Sozialversicherungsträger, gilt nicht das AVG. Rückwärts-, Höchst- und Verjährungsfristen werden nicht still verschoben und nicht still
       unverschoben gelassen; wo weder Text noch Rechtssatz es anordnen, ist die Verschiebung eine offene Lesart (beide Enden rechnen, dazwischen
       `offen`). Ausnahme: Ein bloßer Zeitablauf, an dem keine Handlung hängt (Sperre, Wartezeit, Mindestabstand), darf am rechnerischen Tag stehen
       bleiben, wenn das Modul das als Lesart mit Gegenlesart nennt (Muster `EO/Fristart78.lean`, `Art78.zeitablauf`); hängt am Ende eine
       Handlung, bleibt es `offen`. Maßgeblich ist der Tag, an den der Text die Frist knüpft (KSchG § 30a Abs 4: der Zahlungstermin, nicht der Tag der
       Vereinbarung). Sagt der Text „verlängert sich“, darf keine Lesart die Frist verkürzen. Die Zählweise (vollendete Monate, Jahrestag,
       Monatsende) steht als Annahme im Kopf, und kein Beispiel legt ein Ergebnis fest, das der Text offen lässt.
     * **Schweigen des Textes ist nicht „nein“ (Umkehrschluss).** Sagt der Text zu einem Fall nichts, ist das Ergebnis `none`, `.offen` oder ein
       eigener Ausgang „nicht geregelt“, nie `false`, `some false` oder `.nein` (z. B. B-VG Art 127a: unter 10 000 Einwohnern „nein“, wo der Text
       schweigt; `reviews/2026-12-15-bvg-paket-05.md`). Dasselbe gilt für Zahlen: „nicht angegeben“ ist `none`, nie die Ersatzzahl 0 (#940).
       Nennt ein Rechtssatz einen hinreichenden Grund, folgt aus dessen Fehlen nicht das Gegenteil (`reviews/2026-12-15-bvg-paket-04.md`).
       `tools/hinweise.py` meldet Umkehrschlüsse nur als Hinweis; die Regel gilt trotzdem.
     * **Bedingungswörter und Bezug genau lesen** (UGB Paket 8, B-VG Art 138b: `reviews/2026-12-16-ugb-paket-08.md`, `…-bvg-paket-06.md`).
       „nur … wenn“ und „nur dann, wenn“ nennen eine notwendige Bedingung: Fehlt sie, ist das Ergebnis „nein“; ist sie erfüllt, ist es nicht
       schon „ja“ (offen, soweit der Text nicht mehr sagt). „kann“, „darf“, „insbesondere“ und „schließt nicht aus“ geben eine Befugnis oder ein
       Beispiel neben der Grundregel, keine Pflicht und kein Verbot. „höchstens“, „mindestens“ und „bis zu“ sind Grenzen, nie feste Werte. Ein
       Verbot (keine höhere Fracht) erlaubt nicht schon das Gegenteil. Bezugsgrößen („ein Viertel seiner Mitglieder“, „je Anspruchsberechtigtem und
       Kind“, „wenn und soweit“ bei teilweiser Deckung) werden am Satzbau geprüft und sind Eingaben, nie feste Zahlen (Mitgliederzahl,
       Zahl der Kinder). Ist der Bezug nicht eindeutig, gilt die Regel zu offenen Lesarten.
       Eine Ordnungsvorschrift ohne genannte Rechtsfolge („ist anzuschließen“, „soll“) ist kein Ausschlussgrund (ZPO § 549:
       `reviews/2026-12-19-zpo-15-review.md`). Unmögliche Eingaben (mehr Unterschriften als Schiedsrichter, ZPO § 606:
       `reviews/2026-12-19-zpo-16-review.md`) fängt das Modell ab, statt still ein Ergebnis zu liefern.
     * **Voraussetzungen und Rechtsfolge vollständig, keine Scheinparameter.** Jede Voraussetzung, die der Text an der Stelle nennt, ist eine
       Eingabe oder eine ausgewiesene Annahme, nie stillschweigend erfüllt (AVG § 4 Abs 1: „für diesen Fall nicht anderes bestimmt“). Das Ergebnis trägt,
       was der Text an derselben Stelle als Deckel, Mindestbetrag oder Ausnahme dazusetzt (StGB §§ 286 und 287: nicht strenger als für die Tat; BPGG § 44
       Abs 2 Satz 3: Mindestbetrag). Eine Verweisnorm („gilt entsprechend“, „sinngemäß“) übernimmt die Voraussetzungen der Zielnorm und wird modelliert, nicht
       nur zitiert (StGB § 41a: die Prognose fiel still weg). Eine Wertung steht je Merkmal des Gesetzes, nicht als Sammelwertung für mehrere Begriffe.
       Ein Parameter, den die Funktion nicht liest (`let _ := p`), eine Konstante und eine Identität sind kein Modell; sagt der Text, ein Umstand sei
       unerheblich, beweist ein Satz `f … true = f … false`. Ein Satz, der nur aus anderen Sätzen folgt, wird trotzdem eigens bewiesen, sonst bricht ihn
       keine Mutation.
     * **Eingaben in der kleinsten Einheit, die der Text unterscheidet.** Alter, Dauer und Abstände in Tagen oder Monaten, nicht in ganzen Jahren
       (StGB § 208 Abs 4: der Altersabstand in ganzen Jahren beurteilte einen Täter mit 16 Jahren und 11 Monaten falsch; `reviews/2026-12-15-stgb-paket-06.md`),
       Geld in Cent, Flächenpreise mit ihrer Einheit.
     * **Keine stille Projektion einer Wertung auf `Bool`.** Eine `Wertung` wird nie über `== .ja`, `= .nein`, `| .ja => true` o. ä.
       in ein `Bool` gepresst, wenn `.offen` ein anderes Ergebnis verlangt als `.nein` (#752, #629); dort bleibt der dreiwertige
       Ergebnistyp. Ausgenommen sind Funktionen, die ausdrücklich `…Festgestellt`, `…Feststehend` oder `…Entschieden` heißen.
     * **Das Gate prüft das (Ratchet).** `verify/check_sources.sh` ruft `verify/kernlogik.py` auf: `: Wertung := .ja/.nein` und
       `: Wertung := true/false` in `structure`-Feldern und Funktionsparametern sind ein harter Fehler; `Bool := true/false` in
       `structure`-Feldern darf je Datei nicht über den Bestand in `verify/bool_defaults.json` steigen (eine neue Datei darf keinen
       Treffer haben). Ebenso `verify/option_defaults.json`: `Option Bool := none` und die Felder `ziel`, `geburt`, `begehrt`, `beginnGegen…` (je `: Option … := none` in `structure`, als ganze Wörter des Feldnamens). Alle übrigen `Option … := none` sind gesichtet (`reviews/2026-12-16-option-none-sichtung.md`) und je Datei in `verify/option_alle.json` gedeckelt; ein neues Feld trägt man bewusst von Hand ein. #951 bleibt offen bis zu den Entscheidungen zu den unklaren Feldern. `verify/test_kernlogik.py` testet das. Sinkt ein Zähler, meldet das Gate „Bestand kann gesenkt werden“, und `python3 verify/kernlogik.py --aktualisieren`
       schreibt die Liste neu (nur Senken, die Datei gehört in denselben Commit). Eine Warnung (kein Fehler) nennt `def … : Bool`, die eine
       Wertung mit `.ja`/`.nein` vergleichen, ohne `…Festgestellt`/`…Feststehend`/`…Entschieden` im Namen.
     * **Schnittstelle für Offen-Ausgänge (seit 11. 12. 2026, AP 209b und AP 203).** Neue Fach-Ergebnistypen mit offenem Ausgang
       bekommen eine Instanz `Verfeinerbar` und einen Satz `… : Monoton …` aus `Grundlagen.WertungSchnittstelle` (ein Typ mit genau
       einem Konstruktor `offen` über `Verfeinerbar.flach`); wo der Offen-Ausgang exakt ist, dazu `… : Exakt …`, und
       `WertungSchnittstelle.offen_gdw` liefert „offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen“ (Vorbild:
       `IFG.Geheimhaltung.geheim_monoton_exakt`). Exaktheit ist für read-once-Ausdrücke bewiesen (jede Wertung höchstens einmal,
       keine Konstante `offen`: `einmalig_exakt`); sonst kann sie fehlen, denn Kleene ist nicht Supervaluation (`x ∨ ¬x` ist bei
       offenem `x` offen: `tertium_nicht_exakt`). Offene Wertungen entscheidet ein Beweis mit `entscheideWertung` aus diesem
       Modul, nicht mit einer eigenen Kopie. Bestehende Module ziehen bei Berührung nach; rückwirkender Zwang ist das nicht.
   * Gesetzesverweise sind Lean-Imports.
   * **Äquivalenz zum Gesetzestext:** Jede Definition nennt im Docstring den konkreten Satz, Absatz
     oder die Ziffer, die sie umsetzt. Rechnet das Modell anders als der Gesetzestext (z. B.
     schrittweises D'Hondt statt Wahlzahl-Division, Einschleifen, vereinfachte Fristen), braucht es
     einen Äquivalenzsatz oder `decide`-Beispiele, die beide Formulierungen vergleichen.
   * **Ehrliche Ergebnistypen:** „nicht geregelt“, „nicht modelliert“ oder „Tatbestand nicht erfüllt“
     darf **niemals** als „erlaubt“ (`true`) oder „straflos“ ausgegeben werden. Stattdessen eigene
     Konstruktoren (z. B. `.notwehrGreiftNicht`, `.keinDiebstahl`) oder `Option` (`none` = „weiß das
     Modell nicht“) verwenden.
   * **Rechtsprechung vs. Gesetzessatz:** Ein Satz heißt nur dann **Rechtsprechungssatz**, wenn er
     über den bloßen Gesetzestext hinausgeht (Auslegung, Schranke, Verknüpfung). Urteile, die den
     Gesetzeswortlaut bloß bestätigen, gehören als Quelle in den Dateikopf, nicht als
     „Rechtsprechungssatz“.
   * **Wortlauttreue bei Rechtssätzen:** Jede Aussage, die einem Rechtssatz (RS-Nummer) zugeschrieben
     wird, muss tatsächlich in dessen Wortlaut stehen. Weitergehende Schlüsse (etwa Übertragung auf
     ähnliche Gegenstände oder Umkehrschlüsse) sind ausdrücklich als **Analogie** oder **Lehrmeinung**
     zu kennzeichnen.
   * **Rechtssätze auf Fassung, Instanz und Reichweite prüfen** (Reviews `reviews/2026-12-15-stgb-paket-06.md`, `…-bvg-paket-02.md`,
     `reviews/2026-12-16-zpo-paket-07.md`, `…-stvo-halten-parken.md`). Ein Rechtssatz, der zu einer früheren Fassung oder Gliederung erging (er nennt einen Absatz, den es nicht
     mehr gibt), ist keine harte Bedingung des geltenden Textes: Das Modell führt den Wortlaut als Hauptantwort und die Rechtssatz-Lesart getrennt, bei
     Abweichung `offen`. Der Rechtssatz steht mit seinem Gericht und seiner Instanz da (Kennungen wie `RW…`, `RL…`, `RG…` bezeichnen Gerichte zweiter
     Instanz). Ein Leitsatz ist kein Rechtssatz, und ein Rechtssatz, der eine frühere Entscheidung korrigiert, wird nicht als „ebenso“ angeführt.
     Er wird nicht weiter angewandt, als sein Wortlaut reicht (andere Verfahrensart, anderer Gegenstand: **Analogie**).
   * **Materialien nur gelesen und mit Fundstelle.** Erläuterungen und Ausschussberichte (ErläutRV, AB; mit BlgNR, Gesetzgebungsperiode und „Zu § …“)
     werden nur zitiert oder inhaltlich wiedergegeben, wenn der Volltext gelesen ist; was nicht gelesen ist, wird nicht aus dem Gedächtnis ergänzt
     (`reviews/2026-12-15-brpg-verweisfehler-1052.md`: wörtliche Zitate aus einem Ausschussbericht ohne gespeicherte Quelle). „Die Materialien sagen dazu
     nichts“ gilt nur nach dem Volltext, sonst steht dort „Materialien nicht gelesen“. Materialien sind Auslegungsbehelf, keine Rechtsprechung, und
     Materialien zu einer älteren Fassung werden als solche gekennzeichnet.
   * **Zitatformen (Hausstil):** „…“ steht nur für den Wortlaut einer Norm (Gesetz, Verordnung, Richtlinie); das Gate vergleicht ihn mit dem
     Normtext. Wörtliche Rechtsprechung steht in »…« hinter RS-Nummer oder ECLI auf derselben Zeile (`tools/hinweise.py` vergleicht sie mit dem
     Rechtssatz). Alles andere steht in ‚…‘: Materialien, Überschriften und Gliederung eines Gesetzes, Begriffe, eigene Wörter, Literatur. Eigene
     Wörter oder Umschreibungen stehen nie in „…“, denn das sähe wie ein Gesetzeszitat aus (`reviews/2026-12-13-pr925-allaussagen.md`, 4.3;
     `reviews/2026-12-15-ugb-paket-07.md`).
   * **Befunde klar abgrenzen:** Ein Befund, der nur für die modellierten Grundregeln oder unter
     zusätzlichen Annahmen gilt (und nicht unbeschränkt für das gesamte Gesetz), muss diese Annahme
     ausdrücklich nennen.
   * **Namen, Überschriften und Befunde halten, was bewiesen ist** (Reviews `reviews/2026-12-16-steuern-abgaben-allaussagen-pr.md`,
     `…-verbrauchsteuern-allaussagen-pr.md`). Ein Satzname, Modulname oder Befundtitel sagt nicht mehr als der Beweis: `…_gdw` nur bei einer
     Äquivalenz (nicht bei einer Implikation), „nie“, „immer“ und „keine Lücke“ nur mit Allquantor und ohne versteckte Hypothese, „zulässig“ nur,
     wenn alle Voraussetzungen geprüft sind (sonst „berechtigt zur …“ oder eine `Wertung`). Der Name eines `Bool` oder einer `Wertung` sagt, was `ja`
     bedeutet (`ohneRueckwirkung`, wenn `ja` „keine Rückwirkung“ heißt). Ein Zahlenbeispiel beweist keinen Allsatz: Eine Frage mit „immer“ oder „auch
     wenn“ braucht den Satz, sonst steht „im Modell“ oder „zum Beispiel“. Sätze, die nur eine Definition entfalten (`rfl`), sind im Docstring als
     ausgewiesen gekennzeichnet und stehen nicht als Schlüsselsatz in der Modultabelle oder im Befund. Satznamen sind im ganzen Projekt eindeutig;
     ein Satz, der nur Einträge zählt, ist kein Rechtssatz.
   * **Gruppen kleiner Vorschriften als Schema und Instanzen** (`reviews/2026-12-16-gruppen-pilot.md`, `…-gruppe-kaufkraft.md`). Jede Instanz trägt
     ihre Fundstelle (BGBl, `NOR…`). Was ein Erzeuger (`tools/gruppen_formal.py`) aus dem RIS-Text zieht, steht in einer als „erzeugt“ gekennzeichneten
     Datei; was ein Muster nicht sicher trifft, ist `none` und steht als Liste im Bericht, nie geraten. Der Wert der Sätze liegt in der Konsistenz
     (Lücken, Doppel, Reihenfolge) und in der Prüfung gegen höherrangiges Recht; „die Liste hat n Einträge“ zählt nicht. Eine echte Lücke ist ein
     Befund und wird nicht wegdefiniert. Jeder Satz über die Daten muss an zwei bis drei Mutanten der Daten scheitern, und die Titelregel der Gruppe
     hat einen Test, der ohne sie bricht. **Zählung (Haralds Entscheidung 17. 12. 2026, `reviews/2026-12-17-karte-gruppen.md`):** Die Dokumente der
     Instanzen einer formal erfassten Gruppe zählen als „im Modell“, auf der Umfangskarte (gestrichelter Rand) und in allen Zahlen (`gesetze.html`,
     Gruppenseiten, `karte_daten`). Quelle der Wahrheit ist `tools/gruppen_erfasst.py`: Es liest je Gruppe in `GRUPPEN` (`tools/gruppen_formal.py`)
     die erzeugte `…Daten.lean` (jede Zeichenkette `"NOR…"` im Block einer Instanz, außer `Beleg.fassung "NOR…"` und `abbildung`), ohne RIS; eine
     neue Gruppe kommt mit ihrem Eintrag in `GRUPPEN` dazu. **Gezählt werden die Dokumente, die die Instanzen nennen, nicht jedes Dokument der
     Verordnung** (bei den Scheidemünzen nur der Kopf, nicht Anlagen und Abbildungen); die Zahl hängt also daran, welche Nummern der Erzeuger in die
     Instanz schreibt. Ein Dokument zählt höchstens einmal (nicht doppelt zu `stand/`); eine Gruppe, die nur Navigation ist (keine Daten-Datei), zählt nichts.
   * **Richtlinien und Erlässe (Abrufdatum und Register):** Verwaltungsrichtlinien (etwa aus der
     BMF-Findok) sind Auslegungsbehelfe ohne Bindungswirkung für Gerichte und werden nie als Gesetz
     dargestellt. Jede zitierte Richtlinienstelle (`<Kürzel> Rz <Nr>`) wird mit Fassung, **Abrufdatum**
     und Hash über `python3 tools/richtlinien.py rz "<Kürzel>" <Nr> --speichern --datei <Datei>` im
     Register (`quellen/richtlinien/<gruppe>.json`) eingetragen; `verify/check_sources.sh` prüft
     Register, Pflichtfelder, Zukunftsdaten, Alter (Warnung ab 180 Tagen) und den Ratchet
     `verify/richtlinien_bestand.json` offline, und `tools/zitate.py` gleicht Zitate auch gegen das
     Register ab. Wörtliche Zitate in „…“ hinter einer Fundstelle prüft `verify/richtlinien_gate.py` gegen
     den Registerwortlaut; übersprungene Zitate (Klammern, Normverweis im Text, zu kurz, ohne Wortlaut)
     zählt die Schlusszeile je Grund. Änderungen prüft `python3 tools/richtlinien.py pruefen` sparsam (höchstens einmal pro
     Sitzung, nie im Gate oder CI; Hash und Wortlaut werden nur nach bewusster Prüfung mit
     `--uebernehmen <id>` überschrieben).
   * **Bekannte Lean-4-Kniffe in diesem Repo:**
     * Vor jedem `lake`-Aufruf `source ~/scratch/lean/env.sh` (falls `lake` nicht im `PATH`).
     * **Speicher (seit 5. 12. 2026):** Die VM hat 18 GB, ein entgleister Beweis hat zweimal die ganze
       Sitzung abgeschossen. `lakefile.toml` setzt für jede Datei `-M 3072` (Lean bricht mit
       „excessive memory consumption“ ab). Lean und lake immer über `tools/begrenzt.sh` starten
       (Speichergrenze für den ganzen Befehl, Standard 8G), Testdateien mit eigener Grenze:
       `tools/begrenzt.sh lake env lean -M 2048 paket/tmp-…/Test.lean`. Kein `decide`/`decide +kernel`
       über große Fallzahlen (z. B. alle Tage von 400 Jahren) und kein `omega` mit vielen Divisionen;
       solche Aussagen mit kleinen Fällen, `#eval` in einer Testdatei oder einem echten Beweis zeigen.
       **Fallback ohne `systemd-run --user`** (GitHub-Runner, `CI=true` gilt genauso): `begrenzt.sh` setzt
       `ulimit -v` auf `max(4 · BEGRENZT_MAX, 32G)`. Das ist virtueller Speicher, kein echter Verbrauch; Lean
       reserviert viel Adressraum, eine engere Grenze verhindert das Anlegen von Threads (Issue #902). Die
       Untergrenze 32G bleibt bewusst auch bei `BEGRENZT_MAX=5G` (Entscheidung Harald, 16. 12. 2026); der
       eigentliche Schutz ist dort `-M 3072` aus `lakefile.toml`. Schlägt `ulimit -v` fehl (Exit 3) oder ist
       `BEGRENZT_MAX` ungültig (Exit 2), läuft der Befehl nicht. Die Workflows setzen `BEGRENZT_MAX: 64G`
       (256G virtuell), weil 32G auf dem Runner ungetestet sind.
     * Kein `set`-Tactic im Lean-Core (`let` verwenden; bei `omega` ggf. `dsimp only` oder
       `generalize` nutzen, da `omega` `let`-Variablen sonst als opake Atome behandelt).
     * **Niemals** deutsches `-/` (Bindestrich direkt vor Schrägstrich, z. B. `EU-/EWR-`) innerhalb
       von Lean-Kommentaren `/-! … -/` oder `/-- … -/` schreiben — `-/` schließt den Kommentar!
     * **Namen in Code-Schrift** (`name`) in Dateiköpfen, Docstrings, `site/*.md` und `site/steuern.json`
       werden beim Bau der Webseite gegen die API aufgelöst und verlinkt (`verify/check_links.sh`). Ein
       Name, der keine Deklaration oder kein Modul ist (Schlüsselwort, Feld, Beispiel), steht in
       `site/code-ohne-api.txt`; ein mehrdeutiger Name wird mit dem Modul davor geschrieben
       (`Wochengeld.neutraleTage`). Wer eine Deklaration umbenennt, muss die Texte nachziehen, der Bau meldet sie.
       In den Codeblöcken verlinkt der Bau eindeutig auflösbare Namen der Bibliothek ohne Fehlermeldung.
3. **Qualitätsprüfung (Pre-Commit-Gate):**
   **Blockiert eine Regel des Gates (Ratsche, Grenze, Ausnahmeliste) eine gewollte Verbesserung, wird die Arbeit nicht still
   zurückgebaut oder gekürzt.** Den Konflikt benennen (was die Regel verhindert, was sie kostet) und Harald entscheiden lassen,
   ob die Regel bleibt, aufgeweicht oder gestrichen wird (im PR oder Issue; Anlass: Ratsche der Seitengröße, abgeschafft am
   15. 12. 2026). Eine Grenze still anzuheben ist genauso wenig erlaubt wie Inhalt still wegzulassen.
   Vor jedem Commit lokal (ohne RIS-Last):
   ```sh
   source ~/scratch/lean/env.sh
   tools/begrenzt.sh lake build AustrianLawLean --wfail
   verify/check_sources.sh   # auch das Kernlogik-Gate (3.2); nach einem Abbau: python3 verify/kernlogik.py --aktualisieren
   tools/begrenzt.sh lake env lean verify/Axioms.lean
   python3 verify/test_ris.py
   python3 verify/test_richtlinien.py
   python3 verify/test_kernlogik.py   # Ratchets Bool-/Option-Voreinstellungen (läuft auch in verify/check_sources.sh)
   python3 verify/test_hoeflich.py
   python3 verify/test_cellar.py   # tools/cellar.py offline (Normalisierung, Artikelschnitt, 406-Fallback, Cache, Sprach- und CELEX-Prüfung); läuft auch in verify/check_sources.sh
   python3 verify/test_koerperschaften.py   # Seite „Körperschaften und Gesellschaften“: verify/koerperschaften_gate.py (Felder, Dokumentnummern, https) und Summen; läuft auch in verify/check_sources.sh
   python3 tools/laendervertraege.py --pruefen   # Seiten „Verträge mit anderen Ländern“ und „Rechtshilfe und Auslieferung“: Daten `site/laendervertraege.json` gegen `site/umfang.json`, Lean-Daten aktuell (sonst `--lean`); Test `verify/test_laendervertraege.py`; weitere Themenseiten nur über Daten (Kopf des Werkzeugs); beides läuft in verify/check_sources.sh
  python3 verify/test_gesetze.py   # Seiten „Gesetze“ (Gliederung aus site/gesetze/*.json, Zahlen gegen stand/, Punkte der Spalte „Status“ gegen die Tags `@key`/`@nicht-modelliert`, Links der Zelle „Lean-Module“, Zahlen der Gliederung = Gesamtzahl, Seitengröße; Fälle wie ABGB § 184 vor dem Eintrag mit Hash werden in einer Arbeitskopie nachgestellt); läuft auch in verify/check_sources.sh. `python3 tools/gesetze_gliederung.py pruefen` warnt bei Überschriften ohne Gliederungswort, die mitten in einer Einheit auf der obersten Ebene landen (Typ `g1min` von Hand setzen, wenn es ein Zwischentitel ist). Ein weiteres Gesetz: Eintrag in site/gesetze/liste.json, dann einmal `python3 tools/gesetze_gliederung.py abholen --gesetz <Kürzel>` (rund 1 Abfrage je Paragraph, nie im Gate). **Regel für jede Gesetzestabelle der Webseite (17. 12. 2026):** Die erste Spalte (Kürzel) führt auf die eigene Seite `gesetze/<kürzel>.html`, wo es eine gibt (sonst steht das Kürzel ohne Link, nie ein Link ins RIS); das RIS-Gesetz steht als Link am Titel (zweite Spalte). `gesetze.html` beginnt mit der Tabelle der Sachgebiete (Zahlen und schmaler Fortschrittsbalken), von dort geht es auf `gesetze/sachgebiet/<id>.html`; die frühere Seite `gesetze/alle.html` gibt es nicht mehr (keine Weiterleitung: die Webseite ist noch in Entwicklung, alte Adressen brauchen keine). Eine Seite haben die Gesetze der Tabellen, Bund und Länder; ein neues Landesgesetz steht bis zum Nachholen ohne Link da, `pruefen` und der Test geben dazu einen Hinweis (Regeln im Unterpunkt „Gesetzesseiten“ unter dem Codeblock)
   verify/check_snapshots.sh   # Ausgaben der Prüfungsseiten (3a) gegen verify/snapshots/pruefungen/; nach gewollter Änderung: --aktualisieren
   python3 verify/pruefungen_formular_gate.py   # `formularText` jeder Prüfungsseite (3a, #903) wird aus dem Lean-Wert erzeugt, `ALT_BESTAND` (Altfälle) ist leer und darf nicht wachsen; `… WURZEL` prüft einen anderen Baum nur lesend; läuft auch in verify/check_sources.sh
   python3 verify/test_pruefungen_formular.py   # Tests des Gates (Umgehungen, Altbestand, Datei fehlt); läuft auch in verify/check_sources.sh
   verify/check_links.sh   # baut die Webseite (verify/bau_webseite.sh: Daten aus site/build.py, Bau mit Astro nach web/dist; braucht Node 24 und pnpm), löst dabei jeden Namen im Text gegen die API auf und prüft jedes Linkziel der gebauten Seiten (Seiten, Anker, Ziele in der API); `verify/check_links.sh web/dist` prüft einen fertigen Bau
   verify/check_seitengroesse.sh   # baut die Webseite ebenso und misst jede Seite in web/dist (3b): Hinweis ab 100 KB, Fehler ab 1 MB; `verify/check_seitengroesse.sh web/dist` misst einen fertigen Bau
   verify/check_astro.sh   # bei Änderungen an der Webseite (braucht Node 24 und pnpm, läuft in lean.yml): Daten aus site/build.py, Bau mit Astro (web/dist, das wird veröffentlicht), Typprüfung und Schema der Daten (astro check), Test der Rechner gegen Lean (konzepte/astro-umstieg.md)
   tools/dot_export.sh --pruefen   # site/dot/*.dot gegen die Ausgabe von Lean; nach gewollter Änderung: tools/dot_export.sh (SVG braucht Graphviz); die Diagramme der Seite `diagramme/zpo.html` (Knoten als Links, SVG eingebettet über `<!-- SVG:name|Beschreibung -->` in `site/build.py`) kommen aus `ZPO/Diagramm*.lean`, die Daten des Verweisbilds aus `tools/zpo_verweise.py` (`--pruefen` in `verify/check_sources.sh`); die der Seite `diagramme/stpo.html` aus `StPO/Diagramm*.lean` und `tools/stpo_verweise.py` (ebenso geprüft); die der Seite `diagramme/kurzzeitvermietung.html` aus `WrBO/DiagrammKurzzeitvermietung.lean`
   verify/check_negative.sh   # Negativkontrollen (#915): absichtlich falsche Aussagen unter NegativeControls/ und gefälschte Eingaben für die Prüfungen müssen scheitern; neue überlebende Mutanten aus Reviews als `NegativeControls/NCnn_….lean` mit `-- ERWARTET:`-Zeile ergänzen; etwa neun Minuten, ändert keine Projektdatei. Lokal nur nötig, wenn ein PR Prüfcode ändert (`verify/`, `tools/`, `NegativeControls/`, `site/build.py`, Lake-Dateien, `lean-toolchain`) oder ein Modul, das die Kontrollen (transitiv) importieren; dann im PR das Label `negativkontrollen` setzen, sonst laufen sie in der CI (`lean.yml`) nicht; auf `main` laufen sie jede Nacht (DEVELOPMENT.md)
   verify/check_golden.sh   # Vergleichsrechnungen (#914): Lean-Tabellen (`verify/golden/*.lean`, per `lake env lean --run`) gegen UNABHÄNGIGE Python-Rechnungen (`verify/golden/*_ref.py`, aus dem Gesetzestext, nie aus dem Lean-Code übersetzt): Datum/Fristen/Fristende (`DatumJahre`), Valorisierung PartG (`GeldPartG`), AMPFG-Beiträge (`GeldAMPFG`); exakt gleich, sonst Ausgang 1 (erst die Norm im RIS lesen, dann entscheiden); belegte Lesarten nur in `verify/golden/ausnahmen.tsv` (Schlüssel mit Modulkürzel); etwa 15 Sekunden, ändert keine Projektdatei
   python3 tools/grundrechte_karte.py --pruefen   # Karte „Grundrechte“ (`site/grundrechte.json`) gegen die Dateien: Module, Schablonen, Zitate, Zuordnung jeder Schablone zu ihrem Artikel (#729); Ausgang 1 bei Fehlern
   python3 tools/stellen.py   # Satzabdeckung (3d): jede Stelle der beanspruchten Paragraphen zugeordnet; nur Module mit Stellen-Tags
   python3 tools/hinweise.py --nur-fehler   # Modulverweise ins Leere, Rechtssatz-Zitate gegen den Zwischenspeicher, offene Gerüst-Marken (3d)
   python3 verify/zitate_gate.py   # Wortlaut-Zitate aller Module offline gegen den Zwischenspeicher; neue Dateien ohne Fehlzitat, Bestand darf nur schrumpfen
   python3 verify/test_parallel.py   # tools/parallel.py: Schleifen über viele Dateien (heute `verify/zitate_gate.py`) auf höchstens 4 Prozesse verteilen, Ergebnis nach Name sortiert; `PRUEFUNG_PROZESSE=1` schaltet ab. Zwischenspeicher in Prüfwerkzeugen (`functools.cache`) nur für Daten, die der Lauf nicht schreibt, Fehlschläge nie merken (Beispiel `_gf` in `tools/saetze.py`; Messung: `reviews/2026-12-21-pruefungen-schneller.md`)
   python3 verify/test_rechtsprechung.py   # Rechtsprechung der Modulköpfe als Tabelle in der API-Dokumentation und Detailseiten `rechtsprechung/<kürzel>.html` (`tools/rechtsprechung_seite.py`, Nachbearbeitung in `site/build.py`): Parser an den Formaten der Listenpunkte (Unklares bleibt Liste; VwGH/VfGH ohne Rechtssatznummer mit Kennung aus der ECLI; keine Nummer geht verloren; Kurz-Einordnung ohne Anführungen und Abschrift des Wortlauts), Ersetzung am Ausschnitt aus doc-gen4 (`verify/fixtures/rechtsprechung/`), Querverweise Modul ↔ Detailseite; läuft auch in verify/check_sources.sh. Ein neues Format der Listenpunkte im Abschnitt `## Rechtsprechung`: Parser und Test ergänzen (der Bau meldet die Zählung)
   python3 verify/test_stellen.py; python3 verify/test_hinweise.py; python3 verify/test_integrieren.py; python3 verify/test_mutiere.py; python3 verify/test_verweisgraph.py
   python3 verify/test_merge_stand.py   # Merge-Treiber für stand/*.json (3d); läuft auch in verify/check_sources.sh
   python3 verify/test_stand_daten.py   # Laden/Speichern des Rechtsstands je Gesetz (tools/stand_daten.py, 3d); läuft auch in verify/check_sources.sh
   python3 verify/test_module_erzeugen.py   # erzeugte AustrianLawLean.lean und site/module.md, Merge-Treiber, alte Branches (3d); läuft auch in verify/check_sources.sh
   ```
   **Gesetzesseiten (seit 21. 12. 2026, Haralds Wunsch):** Die Gesetze der Tabellen haben eine Seite `gesetze/<name>.html` (Landesgesetze: `<land>-<kürzel>`, Titel mit Bundesland).
   * **Neues Gesetz:** Eintrag in `site/gesetze/liste.json` (Kürzel eindeutig: bei gleichem Kürzel im Stand ein Jahr oder Zusatz, etwa `MSchG 1970`/`MSchG 1979`), dann `python3 tools/gesetze_gliederung.py abholen --gesetz <Kürzel>`. `abholen --fehlende` holt alle noch fehlenden, die kleinsten zuerst, und setzt einen abgebrochenen Lauf fort (eine RIS-Abfrage je Bestimmung, 1 s Pause, nie parallel).
   * **Namen:** Seitenname = Kürzel in ASCII mit Bindestrichen (`gesetze_gliederung.seitenname`, höchstens 80 Zeichen); die Datei in `site/gesetze/` heißt wie das Kürzel, wenn es nur Buchstaben ohne Umlaut, Ziffern, Leerzeichen, Punkt und Bindestrich enthält, sonst wie der Seitenname (`dateiname`).
   * **Landesgesetze:** Schlüssel ist (Land, Gesetzesnummer), denn die Nummern sind je Land nicht eindeutig. Liste `site/gesetze/land/liste.json` (`gesetze_gliederung.py liste-land`), Dateien `site/gesetze/land/<land>/<kürzel>.json`; doppelte Namen oder Schlüssel sind ein Fehler. Abholen: `abholen --land <Bundesland|alle> [--fehlende]` (LrKons). Kommt mit `stand/` ein Landesgesetz dazu, steht es ohne Link in der Tabelle; `pruefen` und `verify/test_gesetze.py` nennen den Befehl (kein Fehler). Ein Gesetz aus `land/liste.json` ohne Datei bleibt ein Fehler. Nach einer Änderung an `land_zeile` schreibt `neu-schreiben --land alle` die Dateien ohne Abruf aus dem Zwischenspeicher neu; im Landesrecht stehen Gliederung und Überschrift oft als `typ="art"`. Ob eine Stelle formalisiert ist, zählt nur aus Modulen, die die Norm zitieren (`dateien`).
   * **Kleine Gesetze:** Höchstens 60 Bestimmungen (`GANZ_MAX`) und Tabellenzeilen unter `SEITEN_GRENZE`: keine Gliederung, keine Unterseiten, die Tabelle steht auf der Seite des Gesetzes (Feld `tabelle` der Daten für Astro). Größere Gesetze haben Gliederung und Unterseiten.
   * **Zwischentitel:** Warnungen von `pruefen` löst `g1min` nur in `site/gesetze/<datei>.json` bzw. `land/<land>/<datei>.json` (nicht im Zwischenspeicher; ein neues `abholen` übernimmt die Marke, solange Dokumentnummer und Text gleich bleiben).
   * **Lean-Ordner → Gesetz** (Rechtsprechungsseiten): `rechtsprechung_seite.gesetze_kennen` löst mehrdeutige Kürzel über die Gesetzesnummer der Normen in `stand/` auf, sonst Fehler.
   **3d. Werkzeuge für Gesetzespakete (seit 15. 12. 2026):**
   * **Stellen-Schlüssel.** Jede Stelle eines Gesetzes hat einen Schlüssel im Schema von offenesrecht.at:
     `<Gesetzesnummer>/p<Nr>` (Paragraph, z. B. `10001622/p466b`), `art<N>` (Artikel), `anl<N>` (Anlage), darunter `abs<N>`, `z<N>`,
     `lit<x>`, `s<N>` (Schlussteil nach einer Aufzählung) und `t1` (ungegliederter Text). Feiner als dort zählen wir Sätze mit
     `/satz<M>` (nie `s`, das ist der Schlussteil): `10001622/p466b/abs1/satz2`. `python3 tools/saetze.py ABGB 466b` zeigt alle Stellen eines
     Paragraphen mit Schlüssel und Text (offline aus `.ris-cache/`, sonst `--holen`).
   * **Artikel und gleich bezeichnete Bestimmungen** (seit Paket 28): „Art. 10“ ist `art10`, „Art. 10 § 1“ ist `art10p1` (offenesrecht.at:
     `art101`). Gibt es eine Bezeichnung im Gesetz mehrmals (Übergangsbestimmungen verschiedener Änderungsgesetze, etwa ABGB „Art. 10“ aus
     BGBl. Nr. 566/1983 und Nr. 136/1983), trägt der Schlüssel die Dokumentnummer: `10001622/art10@NOR12160107/z3/abs1` (offenesrecht.at
     hängt beim zweiten die letzten vier Ziffern an: `art10_0107`). Kanonisch ist `@NOR…` genau dann, wenn die Bezeichnung mehrdeutig ist
     (die Gesamtfassung hat sie mehrmals oder stand/ kennt mehrere Dokumentnummern); ein mehrdeutiger Schlüssel ohne `@NOR…` ist ein
     Fehler. Der Text kommt immer aus dem Dokument dieser Dokumentnummer, nie aus einem anderen Artikel gleicher Nummer
     (`python3 tools/saetze.py ABGB art10@NOR12160107`). Alte Änderungsgesetze zählen in solchen Artikeln Ziffern: `z3/abs1/satz2`.
     Bei Landesnormen steht dort die Landes-Dokumentnummer, z. B. `@LVB…`.
     In stand/ sind sie eigene Einträge (kein `historisch`); `ris.py stand --hash-nachtragen` hasht sie über das Dokument ihrer
     Dokumentnummer, wenn dessen Text einer der gleich bezeichneten Bestimmungen der Gesamtfassung gleicht. Früher fälschlich als ältere
     Fassung gefaltete Einträge trennt `python3 tools/integrieren.py [--trocken] --entfalten`.
     Zitiert ein Modul dieselbe Bestimmung eines außer Kraft getretenen Gesetzes in mehreren historischen Fassungen (etwa § 26 UniStG
     bis 31. 8. 2001 und bis 31. 12. 2003 in den Gruppen), steht jede Fassung als eigener Eintrag mit ihrer Dokumentnummer und ihrem
     eigenen `ausser_kraft`-Datum in stand/; nur dann ist dieselbe Bezeichnung ohne Artikel mehrmals erlaubt.
   * **Tags im Doc-Kommentar** einer Definition oder eines Satzes: `@key 10001622/p466b/abs1/satz2` (die Stelle ist hier modelliert) oder
     `@nicht-modelliert 10001622/p466b/abs4: Begründung` (bewusst nicht, mit Grund). Steht im Modulkopf genau eine Gesetzesnummer, genügt die
     Kurzform `@key p466b/abs1/satz2`; Bereiche `satz1-3` sind erlaubt. Ein Schlüssel auf einer höheren Ebene deckt alle Stellen darunter.
     **Der Grund muss tragen** (Reviews `reviews/2026-12-15-mrg-paket-01.md`, `…-alvg-paket-01.md`, `…-stgb-paket-09.md`): Eine Rechenregel mit Zahlen, Fristen
     oder Ausnahmen ist mit Eingaben modellierbar, ein Verweis mit eigener Rechtsfolge ebenso; „Organisationsnorm“ gilt nur, wo Zahl, Frist und Ausnahme
     wirklich fehlen. `@key` steht nur an einer Definition oder einem Satz, die die Stelle tatsächlich abbilden: jeder Satz einer Stelle, nicht nur die erste
     Hälfte, und nicht schon, weil eine Sammelwertung sie irgendwie berührt.
   * **`tools/stellen.py`** (Gate-Spalte `stellen`, Opt-in): Sobald ein Modul einen Tag trägt, gelten alle Paragraphen, die seine Tags oder
     die NOR-Nummern seiner „Fassung“-Zeile nennen, als beansprucht. Ein Absatz ohne Zuordnung ist ein Fehler, ein Satz ohne Zuordnung eine
     Warnung (`--streng`: Fehler), ein unbekannter Schlüssel ein Fehler. `--bericht --paragraphen ABGB 421-466c` schätzt für Module ohne Tags,
     welche Stellen nirgends erwähnt sind.
   * **`tools/hinweise.py`** (Gate-Spalte `hinweise`, Ausgang ≠ 0 nur bei Fehlern): Fehler sind Modulverweise in Kommentaren, die es nicht gibt,
     Zitate in »…« nach einer Rechtssatz- oder ECLI-Nummer, die nicht im zwischengespeicherten Text stehen (`tools/rechtsprechung.py`), und
     stehen gebliebene Gerüst-Marken `UNGELESEN`/`ZUORDNEN`, ECLI und Geschäftszahlen hinter einer RS-Nummer, die nicht zum gespeicherten
     Rechtssatz gehören (ein Datum, das zu keiner Geschäftszahl der Kette passt, ist nur ein Hinweis). Nur Hinweise (zum Lesen, nicht zum Abarbeiten): Umkehrschluss mit `false` statt
     `none`/`.offen`, wirkungslose Parameter (`let _ := …`), Namen, die nicht zum Ergebnis passen.
   * **`tools/paket_vorbereiten.py <Nr> --pakete <Liste> --aus <Verzeichnis>`** schreibt (direkt in `<Verzeichnis>`) vor der Arbeit an
     einem Paket die Liste der Stellen, die Rechtsprechung je Paragraph (`rechtsprechung.md`, Wortlaut der Rechtssätze), Modulköpfe mit
     wörtlichen Zitaten und je Stelle einem `@nicht-modelliert …: ZUORDNEN` sowie eine Prüfung der Namen gegen alle Zweige. Die Marken müssen
     vor dem Commit ersetzt sein. Fehlt ein Text (auch nach dem Holen vom RIS; `--offline`: nicht holen), steht `TEXT FEHLT` und der Lauf
     endet mit Exit 1. Übergangsbestimmungen aus Änderungsgesetzen werden je Gesetz zu `Uebergang<Jahr>` gruppiert; ihre Rechtsprechung
     steht als „nicht abgefragt“ mit Grund (das RIS führt sie nicht unter „ABGB Art. 10“; 0 Treffer hieße dort nichts). „§ 0“ (Titel mit
     Novellenliste, nicht hashbar) wird nicht angeboten. Kopf-Zitate stehen je Stelle (ohne „(Anm.: …)“), so dass `tools/zitate.py` sie findet.
   * **Stand-Einträge eines Pakets:** `python3 tools/integrieren.py --eintraege AustrianLawLean/<Gesetz>/<Modul>.lean …` legt
     für jede Bestimmung der „Fassung:“-Zeile (`§ 51 (`NOR…`)`, Gesetzesnummer im selben Absatz) den Eintrag an oder ergänzt `dateien`;
     `ris.py stand --hash-nachtragen` trägt danach nur Hashes nach, Einträge legt es nicht an.
     Führt die Gesamtfassung die Bestimmung ohne Normtext (Gesetzeskopf „§ 0“, „Aufgehoben“), setzt es stattdessen
     `ohne_normtext` (Datum der Feststellung). Das Feld setzt nur das Werkzeug, nie die Hand; außerhalb von „§ 0“ braucht der
     Eintrag eine `notiz` mit dem Grund (etwa dem Aufhebungsvermerk). Meldet `--hash-pruefen` für so einen Eintrag GEÄNDERT
     (jetzt Text oder nicht mehr da): Feld entfernen, `--hash-nachtragen` laufen lassen, dann `python3 verify/hash_gate.py
     --aktualisieren`. `verify/hash_gate.py` zählt Normen ohne Hash getrennt (Regeln im Docstring dort): Anlagen, künftige
     (`gilt_ab`, dazu 30 Tage Nachfrist ab Inkrafttreten), außer Kraft getretene und solche mit `ohne_normtext` gar nicht,
     `bekannt` (neuere Fassung bekannt; geht `ohne_normtext` vor) und alle übrigen (`ohne_grund`, echte Lücken) je gegen einen
     Bestand in `verify/hash_bestand.json`, der nur sinken darf.
   * **Importe und Modultabelle werden erzeugt (seit 16. 12. 2026):** `AustrianLawLean.lean` (alle Module, alphabetisch)
     und `site/module.md` (Tabelle der Module, alphabetisch, Quelle der Seiten „Inhalt“) schreibt nur
     `python3 tools/module_erzeugen.py`; beide sind eingecheckt, aber nie von Hand zu ändern. Die Zeile eines Moduls steht
     im Modul, direkt unter dem Modulkopf: `-- Modultabelle: <Bestimmungen> | <Beispiele für Sätze>` (etwa
     ``-- Modultabelle: §§ 366, 367, 380, 442 ABGB, vier Rechtssätze des OGH | `nemo_plus`, `vom_dieb` ``; den Link auf
     die Datei setzt der Erzeuger). Eine Zeile anderer Form (mehrere Dateien, ein Verzeichnis, „(Fall 1.5)“) steht ganz als
     `-- Modultabelle-Zeile: | [`…`](…) | … | … |`. Module ohne Zeile (Fragen, die meisten Fälle) stehen nicht in der
     Tabelle. Der Fließtext unter der Tabelle steht in `site/module-text.md`. Das Gate prüft mit
     `python3 tools/module_erzeugen.py --pruefen`, dass beide Dateien der erzeugten Fassung entsprechen; ein neues Modul ohne
     erneutes Erzeugen ist also ein Fehler, wie früher ein fehlender Import. **Neues ZPO-Modul mit Modultabelle:** Zusätzlich
     `python3 tools/zpo_verweise.py` (schreibt `AustrianLawLean/ZPO/DiagrammVerweiseDaten.lean`, das Verweisbild der Seite
     `diagramme/zpo.html`); es braucht die RIS-Gesamtfassung der ZPO im Zwischenspeicher (`python3 tools/verweise.py ZPO` holt sie), sonst
     scheitert `verify/test_zpo_verweise.py` in `check_sources.sh`. `--pruefen` vergleicht mit dem lokalen Zwischenspeicher: Meldet es
     VERALTET, weil dort eine neuere Gesamtfassung der ZPO liegt, neu erzeugen; ohne Zwischenspeicher (CI) wird der Vergleich übersprungen. Übergabedateien (`uebergaben/`,
     `--uebergabe-schreiben`) gibt es nicht mehr: Der Stand mergt je Eintrag, die erzeugten Dateien mergt der Treiber
     `merge=erzeugt` (Importe als Menge, Tabellenzeilen je Modul); danach `python3 tools/module_erzeugen.py`.
     **Branches von vor der Umstellung** (Tabelle von Hand, Import von Hand, Übergabedatei): nach `git merge`
     `python3 tools/integrieren.py --nach-merge`, in beiden Richtungen (alter Branch in main oder, wie im PR-Verfahren,
     `git merge origin/main` im alten Branch), auch wenn der Merge ohne Konflikt durchging: Sonst gehen Zeilen von Modulen
     ohne `-- Modultabelle` beim Erzeugen still verloren. Der Treiber `merge=erzeugt` endet deshalb mit Konflikt, wenn eine
     Seite die Tabelle noch von Hand pflegt. `--nach-merge` wendet die Änderungen des Branches an `site/module.md` (neue und
     geänderte Zeilen, gegen die Merge-Basis) auf die Köpfe seiner Module an, seine Änderungen am Fließtext auf
     `site/module-text.md`, nimmt Zeilen aus seinen Übergabedateien für Module ohne Zeile, entfernt `uebergaben/` und
     erzeugt beide Dateien. Eine Zeile, die beide Seiten verschieden geändert haben, meldet es als Konflikt (im Kopf bleibt
     die der neuen Seite). Ohne Merge (etwa ein alter Stand in einer Kopie): `python3 tools/module_erzeugen.py --uebernehmen <alte site/module.md>`
     schreibt fehlende Zeilen in die Köpfe.
   * **Rechtsstand je Gesetz (`stand/`, seit 16. 12. 2026):** Statt eines `stand.json` liegt der Stand in `stand/`:
     `kopf.json` (Stichtag `stand`, `geprueft`, `offen`, …), je Gesetz `<Kurz>-<Gesetzesnummer>.json` mit `land` (bei
     Landesrecht; Gesetzesnummern der Länder sind nicht eindeutig), `gesetzesnummer` und den Listen `normen`, `judikatur`,
     `abdeckung` dieses Gesetzes; Rechtsprechung ohne eindeutiges Gesetz steht in `judikatur-allgemein.json`. Die Einträge
     haben dieselbe Form wie früher. Werkzeuge lesen und schreiben nur über `tools/stand_daten.py` (`laden`, `speichern`,
     `text`, `laden_rev`); `speichern` legt jeden Eintrag in die Datei seines Gesetzes und schreibt nur geänderte Dateien.
     `python3 tools/stand_daten.py pruefen` (auch in `verify/check_sources.sh`) prüft Format und Zuordnung, `ordnen`
     verschiebt falsch abgelegte Einträge, `zusammen` gibt den ganzen Stand als ein JSON aus.
     **Kopffeld `indizes` (seit 16. 12. 2026, Issue #1122):** Der Kopf jeder Gesetzesdatei steht immer in der Reihenfolge `land`
     (nur Landesrecht), `gesetzesnummer`, `indizes`, danach `normen`, `judikatur`, `abdeckung` (`stand_daten.formatieren` und der
     Merge-Treiber setzen das, auch wenn ein Merge es verschoben hat; `pruefen` meldet eine andere Reihenfolge als „nicht im
     Format“, `ordnen` und `integrieren.py --nach-merge` richten sie, etwa nach einem Merge mit dem älteren Treiber eines Branches). `indizes` ist die Liste der RIS-Indizes des Gesetzes, wörtlich aus dem RIS
     (`"20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"`, bei Bundesrecht `1x`–`9x`, bei Landesrecht die eigene Systematik
     des Landes); `[]` heißt „im RIS ohne Index“. Die Webseite (`gesetze.html`, `gesetze/sachgebiet/<id>.html`) ordnet
     Bundesgesetze danach in die neun Sachgebiete des Bundesrechts-Index ein; Namen von Sachgebieten und Gruppen stehen in
     `tools/ris_systematik.json` (aus dem „Index des Bundesrechts“ des RIS, mit URL und Abrufdatum; nie von Hand geraten,
     unbekannte Gruppen heißen „Gruppe XX“), Landesrecht und Bundesnormen ohne Index stehen je Bundesland bzw. unter „Ohne
     Zuordnung“. **Ablauf:** Neue Gesetze legen `tools/integrieren.py` (Paket, `--eintraege`) und `tools/ris.py stand
     --hash-nachtragen` an; beide holen die Indizes aller Gesetze ohne das Feld gleich mit (eine RIS-Abfrage je Gesetz, höflich
     mit 1 s Pause). Ohne Netz bleibt es bei einem Hinweis, und `stand_daten.py pruefen` ist trotzdem grün: Ein fehlendes Feld ist
     nur ein Hinweis („N Gesetz(e) ohne `indizes`“), ein ungültiger Wert (keine Liste nicht-leerer Zeichenketten) ein Fehler. Nachholen:
     `python3 tools/ris.py indizes [--speichern] [--alle] [--pause S]` (fragt je Gesetz ohne Feld einmal ab, ohne `--speichern`
     nur Anzeige; Pause mindestens 1 s; Zwischenstände werden auch bei Abbruch gespeichert).
     **Angekündigte Fassungen nachziehen (seit 17. 12. 2026, Issue #1160):** Eine Norm mit `bekannt` hat die heute geltende Fassung
     unter `dokumentnummer`, die angekündigte unter `bekannt`; ab deren Inkrafttreten gilt sie, der Eintrag bliebe aber still bei der alten
     Nummer. `ris.py stand` meldet das als OFFEN („angekündigte Fassung … gilt seit …“; nicht, wenn die `dokumentnummer` bewusst die
     jüngere Fassung ist). Nachgezogen wird mit `python3 tools/ris.py stand --nachziehen [--gesetz KURZ] [--datum JJJJ-MM-TT]`: ohne
     `--speichern` nur ein Probelauf (Liste Gesetz, §, alt → neu, Datum; je Gesetz gezählt; zeigt den Hash-Bestand davor und danach).
     **`--speichern` gilt nur für den Stichtag heute** (ohne `--datum`; `--hash-nachtragen` hasht den Text von heute, der zu einem
     früheren Stichtag nicht passt); jedes andere `--datum` (streng JJJJ-MM-TT) ist nur Probelauf. Die am Stichtag geltende Fassung kommt wie bei
     `ris.py stand` aus dem RIS (etwa 150 Abfragen, 1 s Pause, bei 3 Ausfällen in Folge Abbruch ohne Änderung); die Antworten eines Tages
     liegen in `.ris-cache/nachziehen/<Stichtag>.json` (gilt nur am Tag des Abrufs, wird nach jeder Antwort geschrieben, nach 14 Tagen weggeräumt).
     Gilt die angekündigte Fassung, wird sie zur `dokumentnummer`, die alte kommt unter `historisch`, ebenso vor dem Stichtag
     ausgelaufene `bekannt`-Nummern (auch wenn die `dokumentnummer` schon gilt, etwa ASGG § 7 und BAO § 86; künftige oder undatierte bleiben
     mit Hinweis unter `bekannt`); `hash`, `hash_art`, `hash_stand` und ein früheres `befristet` entfallen (ein Hash mit `hash_stand` am oder
     nach dem Inkrafttreten bleibt). Ohne RIS-Antwort ändert es nichts und meldet UNENTSCHIEDEN; nur mit ausdrücklichem `--offline` entscheidet
     es nach dem Zwischenspeicher, und die Liste kennzeichnet das („ohne RIS-Antwort“). **Reihenfolge am oder nach dem Inkrafttreten (hier am
     1. 1. 2027), im selben Arbeitsgang ohne Commit dazwischen (das Gate ist nach dem Nachziehen rot: `ohne_grund` steigt, bis die Hashes da sind):**
     `python3 tools/ris.py stand --nachziehen` (Probelauf prüfen), `… --nachziehen --speichern`, `python3 tools/ris.py stand --hash-nachtragen`
     (je Gesetz mit `--gesetz KURZ`; holt die Gesamtfassung), `python3 verify/hash_gate.py` (grün), `python3 verify/hash_gate.py --aktualisieren`
     (senkt `bekannt`), dann `notiz` der betroffenen Einträge lesen und anpassen (sie nennt oft die alten Nummern), `ris.py stand --speichern`,
     `python3 tools/stand_daten.py pruefen`. Nach jedem weiteren Stichtag (`befristet`, Ablauf einer Fassung) wiederholen; `ris.py stand`
     zeigt, wann es so weit ist. Gründe, Beispiele und die Zahlen für den 1. 1. 2027: `reviews/2026-12-17-ris-nachziehen.md`.
     **Zweige von vor der Umstellung** (noch mit `stand.json`): Der Merge endet mit einem Konflikt auf `stand.json`
     (bei uns gelöscht, im Zweig geändert; mergt man main in den alten Zweig, umgekehrt). `python3 tools/integrieren.py --nach-merge` (oder, nur für den alten
     Zweig in main, `python3 tools/stand_daten.py nachmergen`) wendet dann nur die Änderungen des Zweigs (Merge-Basis → Zweig) je Eintrag mit der Logik des
     Merge-Treibers auf `stand/` an und entfernt `stand.json`; was main seither geändert hat, bleibt. Bei einem echten
     Konflikt stehen Marker in der Datei: von Hand lösen, `python3 tools/stand_daten.py ordnen`, `git rm stand.json`,
     `git add stand`. **Nicht** `teilen`: Das schreibt `stand/` ganz aus dem `stand.json` des Zweigs neu und verliert
     alle Änderungen von main seit dem Abzweigen (nur für die einmalige Umstellung gedacht).
   * **Merge-Treiber für `stand/*.json` und die erzeugten Dateien (seit 16. 12. 2026):** Vor dem ersten Merge in einem Klon
     `tools/git_einrichten.sh` aufrufen. Das gilt einmal für alle Worktrees. `--pruefen` zeigt, ob es eingerichtet ist; nach
     einer Änderung an `tools/merge_stand.py` oder `tools/module_erzeugen.py` erneut aufrufen; fremde
     `merge.stand.driver`/`merge.erzeugt.driver`-Einstellungen ersetzt es nur mit `--erzwingen`.
     Danach mergt git jede Datei in `stand/` je Eintrag (`.gitattributes`: `stand/*.json merge=stand`). Schlüssel wie in `verify/test_ris.py`:
     (land, gesetzesnummer, art, nummer), bei mehrfach bezeichneten Artikeln mit Dokumentnummer; `judikatur` (norm,
     gericht), `abdeckung` (land, gesetzesnummer). Übernommen werden Änderungen nur einer Seite, neue Einträge beider Seiten
     und Löschungen; eine geänderte `art`/`nummer` bei gleicher Dokumentnummer gilt als derselbe Eintrag. Ändern beide Seiten
     denselben Eintrag, führt der Treiber **nur diese Felder** ohne Rückfrage zusammen:
     - Listen (`dateien`, `historisch`, `bekannt`, `gesichtet`, `offen`) als Mengen;
     - `bestimmungen` (in `abdeckung`) je Schlüssel;
     - `stand` und `geprueft` im Kopf mit dem späteren Datum;
     - `hash`, `hash_art` und `hash_stand` nur gemeinsam von einer Seite (bei gleichem `hash` der spätere `hash_stand`).
     Alles andere, was beide Seiten verschieden ändern, ist ein **echter Konflikt**, ebenso gelöscht gegen geändert. Dann
     gibt es eine Meldung mit Eintrag und allen drei Werten, Marker in der Datei, und git zeigt die Datei in `stand/` als Konflikt:
     beide Werte gegen das RIS prüfen, von Hand lösen, `git add stand/<Datei>`. Kann der Treiber nicht je Eintrag mergen (kein
     gültiges JSON, doppelter Schlüssel), fällt er auf den Textmerge zurück, endet aber immer mit Konflikt: Ergebnis prüfen
     (`python3 verify/test_ris.py`), dann `git add`.
     Ohne Einrichtung nimmt git den Textmerge: Konflikte, im schlimmsten Fall still vertauschte Felder.
     `--nach-merge` behält `stand/` aus dem Merge, wenn der Treiber nachweislich jede von beiden Seiten geänderte Datei gemergt hat (Spur
     `merge_stand.json` im git-Verzeichnis) oder nur eine Seite sie geändert hat; neu erzeugt werden dann nur
     `AustrianLawLean.lean` und `site/module.md`. Bei einem Konflikt des Treibers bricht `--nach-merge` ohne Änderung ab.
     Nach einem Textmerge warnt es und wendet die Änderungen der anderen Seite je Eintrag auf die eigene Fassung an
     (`tools/stand_daten.py nachmergen`).
     Der Treiber greift auch in Branches von vor seiner Einführung (`info/attributes` und eine Kopie im gemeinsamen
     git-Verzeichnis), nicht aber beim Merge-Knopf auf GitHub. **Merge-Knopf auf GitHub:** Er kennt keinen der Treiber.
     Textkonflikte in `AustrianLawLean.lean` und `site/module.md` löst man lokal: eine Seite nehmen
     (`git checkout --theirs -- AustrianLawLean.lean site/module.md`), dann `python3 tools/module_erzeugen.py`, `git add`,
     committen. **Rebase und Cherry-pick:** Dort ist „eigen“ in Markern und
     Meldungen der Zielzweig (beim Rebase eines Paket-Branches also main) und „andere“ der übertragene Commit.
   * **`tools/mutiere.py <Modul.lean> …`** ist der gemeinsame Mutationstest für Pakete und Reviews: feste Mutationsarten (Zahl ±1, Vergleich,
     Verknüpfung, Negation, Wertung, Konstruktor, Option, Zweige, Datum ±1 Tag/Jahr, Argumente tauschen, Funktion gleicher Signatur bzw.
     `Datum.lt`/`le` tauschen, Listenelement weglassen) in Definitionen. Musterfälle und Beispieldaten (`muster*`, `beispiel*`) werden
     nicht mutiert (`--ohne GLOB` für weitere, `--alle` für alle). Sätze über Datumsrechnung (`Datum.plusTage` u. Ä.) mit
     `decide +kernel` statt `decide` (sonst Rekursionsgrenze des Elaborators). Ein Mutant mit Fehler in einer Definition ist ungültig,
     einer mit Fehler nur in Sätzen getötet. Bericht: Sätze ohne brechenden Mutanten, Definitionen ohne Killer, Überlebende mit Zeile
     (Ausgang 1, wenn etwas davon nicht leer ist). Jeder Überlebende wird erklärt (gleichwertige Mutation, wirkungsloser Parameter) oder
     durch einen Satz getötet. **Gruppen (Schema, Daten und Sätze in getrennten Modulen):**
     `python3 tools/mutiere.py AustrianLawLean/Gruppen/X.lean --saetze-in AustrianLawLean/Gruppen/XPruefung.lean --mut ~/scratch/mut/x -j 2`
     mutiert das Schema und prüft die Sätze im anderen Modul (je Mutant nur das Schema als `.olean` neu, dann die Satzdatei; keine
     zusammengefügten Kopien). **Vorher `lake build <Satzmodul>`** (Satzmodul = die `…Pruefung`-Datei): Importe und Zwischenmodule
     kommen als `.olean` aus dem Build, bei veraltetem Build gelten die Ergebnisse für alte Daten; das Werkzeug prüft das mit
     `lake build --no-build` und warnt. Jede Satzdatei muss das mutierte Modul (mittelbar) importieren, sonst Abbruch mit Ausgang 2.
     Datenmodule (`…Daten.lean`) werden nur mit `--daten-stichprobe N` mutiert. **Zwischenmodule** (z. B. das Datenmodul beim Schema)
     bleiben ohne `--zwischen-neu` unverändert: ihre Sätze zählen nicht, und was dort schon ausgewertet steht (`decide`, `simp`-Lemmata,
     Makros) merkt den Mutanten nicht; das Werkzeug nennt sie in einer Warnung. **Ein Überlebender kann daran liegen: vor dem Erklären
     einmal mit `--zwischen-neu` prüfen** (etwa 25 % mehr Zeit). Bericht und Ausgang wie sonst; „Sätze ohne brechenden Mutanten“ gilt
     für alle Sätze der mutierten Datei und der Satzdateien (mit `--zwischen-neu` auch der Zwischenmodule). Ein Lean-Aufruf ist auf
     `--zeit` Sekunden begrenzt (Vorgabe 1200; Überschreitung = ungültig, eigene Zählung), Ctrl-C beendet alles sauber, die
     Arbeitsverzeichnisse (`--mut/<Modul>/lauf-…`) sind je Lauf eindeutig und werden am Ende entfernt. Warnung, wenn mehr Mutanten
     ungültig als gültig sind (meist Aufbaufehler, nicht die Sätze). Ein Lauf kostet je Mutant eine Übersetzung der Satzdatei, bei
     großen Gruppen also Stunden: `--def`, `--nur-zaehlen` und **höchstens `-j 2`** (CPU-Last) nutzen. Mit `--def` stehen
     „Definitionen ohne Killer/ohne Mutanten“ nur für die genannten Definitionen (auch im Modus ohne `--saetze-in`; früher alle der Datei).
   **3a. Prüfungsseiten mit echter Ausgabe (seit 12. 12. 2026):** Jede Seite unter „Ausprobieren“ (`ausprobieren/<name>.html`) steht
   in `site/pruefungen.json` (Name, Prüfungsnummer, Lean-Datei, Definitionen, Überschriften der Berichte); Gerüst
   `site/pruefungen/_vorlage.md`, Text `site/pruefungen/<name>.md`. Die Eingabe liest `site/build.py` aus der Lean-Datei, die Ausgabe
   erzeugt `tools/pruefungen_ausgaben.sh VERZEICHNIS` (`lake env lean <Datei>`, über `tools/begrenzt.sh`) bei jedem Bau neu
   (`build.py --ausprobieren VERZEICHNIS`; lokal und in `docs.yml` derselbe Aufruf). `verify/check_snapshots.sh` vergleicht die
   Ausgabe mit dem eingecheckten Schnappschuss `verify/snapshots/pruefungen/<name>.txt` und bricht mit einem Unterschied ab. Ändert
   sich ein Bericht gewollt (neue Fassung, anderer Text, geänderte Beispiele), `verify/check_snapshots.sh --aktualisieren` aufrufen,
   den Unterschied ansehen und den Schnappschuss mitcommitten. Die Ausgabe muss deterministisch sein (keine Zeiten, keine absoluten
   Pfade). Eine neue Prüfung mit Bericht: Eintrag in `site/pruefungen.json`, Textdatei, `--aktualisieren`. **Der Text des Dokuments wird aus dem Lean-Wert erzeugt (Issue #903, seit 16. 12. 2026):**
   Neue Prüfungsseiten definieren `def formularText (titel : String) (e : Entwurf) : String` (oder mit nur dem Wert), das den Text
   aus den Feldern des geprüften Werts baut, und rufen es in einer `#eval`-Zeile mit dem Wert auf (`#eval IO.println (formularText "…" beispielEntwurf)`).
   Jedes Feld, das die Prüfung liest, kommt im Text als Satz vor (auch das Gegenteil, etwa „enthält keinen Hinweis …“), Fälle mit
   mehreren Elementen nennen die Anzahl, und Unterscheidungen, die der Wert trifft, trifft der Text mit derselben Funktion (Beispiel:
   `Vertretung.art` in `Pruefungen/Umlaufbeschluss.lean`, mit Satz `Vertretung.art_wirksam`). Parameterlose handgeschriebene
   Strings (`def formularText : String := …`) sind nicht mehr zulässig: `ALT_BESTAND` in `verify/pruefungen_formular_gate.py` ist seit
   16. 12. 2026 leer (alle Altfälle sind umgestellt, #903) und darf nicht wachsen. `python3 verify/pruefungen_formular_gate.py` prüft Form (Parameter, Ergebnistyp `String`, Parameter im Rumpf
   verwendet, `#eval` mit Wert; Kommentare und Strings zählen nicht), nicht den Inhalt der Sätze; das tun Gegenbeispiele und Schnappschuss.
   Blockiert das Gate gewollte Arbeit (etwa eine Seite, deren Text sich nicht aus einem Wert ableiten lässt), wird es **nicht** umgangen und
   `ALT_BESTAND` nicht erweitert, sondern Harald vorgelegt. Zweige, die kein Bericht der Webseite braucht (Randfälle von `formularText`),
   stehen als `#eval` hinter einer Zeile `-- NUR SCHNAPPSCHUSS` und beginnen ihre Ausgabe mit `ZUSATZ-SCHNAPPSCHUSS`: Der Schnappschuss
   hält sie fest, die Webseite zeigt sie nicht (`site/build.py`). Wer den Text oder den Wert ändert, ändert beides zusammen und
   erneuert den Schnappschuss mit Begründung. In den Textdateien der Seiten
   stehen Zahlen und Daten nur, wo ein Satz sie beweist (etwa `beispiel_entwurf_maengel`); was nur die Ausgabe zeigt, wird in der Prosa
   nicht wiederholt, damit sie nach einem `--aktualisieren` nicht veraltet.
   Jede Art von Mangel soll in mindestens einem Bericht der Seite vorkommen (sonst fängt der Schnappschuss ihren Text nicht).
   **3b. Seitengröße (seit 15. 12. 2026 weich, Haralds Entscheidung):** Richtwert für eine Seite sind rund 100 KB HTML (etwa 650 Zeilen
   Markdown ohne erzeugte Tabellen). Wird eine Textseite deutlich größer, wird sie besser eine Übersicht mit Unterseiten (Muster: Seite
   „Fehler“ mit `site/fehler/*.md`, Prüfungsseiten unter „Ausprobieren“, Grundrechte je Katalog). **Listen und Tabellen** werden nicht nach
   Länge zerlegt (eine lange Liste ist besser zu finden als Teile); getrennt wird nur nach einer logischen Einteilung mit Regel (Gesetz,
   Thema), z. B. `gesetze/sachgebiet/<id>.html`, `spannungen/<thema>.html` (große Gesetze je Teil, `SPANNUNG_TEILE` in `site/build.py`), `befunde/thema-<thema>.html` (neue Befunde ordnet `befund_ort` nach ihren Modulen ein), die Modultabellen unter `inhalt/`. Inhalt wird **nie** weggelassen, nur damit eine
   Seite klein bleibt. `verify/check_seitengroesse.sh` baut die Webseite mit Astro (wie `verify/check_links.sh`) und misst jede HTML-Datei
   in `web/dist` (ohne `docs/` und `leanviz/`; so auch in `lean.yml` und `docs.yml`): ab 100 KB ein **Hinweis**, ein **Fehler** erst ab 1 MB
   (Sicherheitsnetz gegen Ausreißer wie versehentlich eingebettete Daten; eigene Grenzen nur mit Grund in `EIGENE_GRENZE` von
   `verify/check_seitengroesse.py`, derzeit keine: `karte.html` lädt ihre Daten nach). Die frühere Ratsche (Ausnahmeliste `verify/seitengroesse.json`, große Seiten durften nur schrumpfen)
   ist abgeschafft. **Gewollt groß:** `pruefungen/mietvertragscheck.html` und `pruefungen/arbeitsvertragscheck.html` (volle Beispiele, #922).
   **Plan-Seite:** `plan.html` ist seit 14. 12. 2026 eine kurze Übersicht aus `site/plan.md` (Ziel, Stand, Schwerpunkte, Verweis auf den
   Issue-Tracker), ohne Namen und ohne Sitzungsprotokoll; die ausführliche Arbeitsdatei `PLAN.md` bleibt im Repository, steht aber nicht auf
   der Webseite. Beim Zerlegen darf nichts verloren gehen (Zählungen, Querverweise, Inhaltsverzeichnis, Navigation, jeder Name in
   Code-Schrift weiter gegen die API aufgelöst).
   **3c. Aufbau und Gestaltung der Webseite (seit 14. 12. 2026, Haralds Vorgaben):**
   * **Menü (Umbau 26. 12. 2026):** `MENUE` in `site/build.py` ist die einzige Quelle für das Menü im Kopf und die Übersicht der Startseite. Jede
     Hauptseite steht dort genau einmal (der Bau prüft es); neue Seiten kommen in eine der fünf Gruppen, nicht als eigener Punkt in den Kopf:
     **Alltag** (kurz nachsehen, was gilt), **Fragen und Fälle**, **Gesetze**, **Was auffällt**, **Projekt**. Vorne steht, was vermutlich zuerst
     gebraucht wird. Namen sagen ohne Vorwissen, worum es geht („Echte Entscheidungen“ statt „Praxisfälle“). Lange Gruppen haben Zwischentitel.
     Ein Eintrag kann als vierten Teil ein Untermenü (dritte Ebene) tragen, nur für Nebensachen: dort findet kaum jemand etwas.
     „Gleichartige Verordnungen“ bezieht seines aus `site/gesetzesgruppen.json` (Feld `menuename`, sonst `name`), nicht von Hand.
     Übersichtsseiten (eine Frage quer über Gesetze oder Länder) stehen nur in `UEBERSICHT_GRUPPEN` in `site/build.py` (Zwischentitel mit
     Quelle, Ausgabe, Menüname, Satz); daraus kommen Bau, Menü „Alltag“ und die Tabellen auf `uebersichten.html`. Die vier Lebensbereiche
     (Wohnen, Arbeit, Verkehr, Erben) sind eigene Einstiegsseiten von Hand (`site/wohnen-und-miete.md`, `arbeit.md`, `auto-und-verkehr.md`,
     `erben-und-testament.md`): neue wichtige Fragenseiten dort verlinken.
     Die Themenseiten der Verträge mit anderen Ländern (`VERTRAG_SEITEN`) stehen nicht im Menü: Dort steht nur die Dachseite
     `vertraege.html`, die nach Thema und Land zu ihnen führt (Haralds Entscheidung 28. 12. 2026).
   * **Eigene Seiten statt Sprungmarken (Haralds Entscheidung 28. 12. 2026):** Unterkategorien und Themen bekommen je eine eigene Seite, die
     Übersicht darüber verlinkt sie nur. Ein Menüpunkt oder ein Eintrag einer Übersicht führt nicht auf eine Sprungmarke mitten in einer
     anderen Seite: Das verwirrt, und eigene Seiten sind aufgeräumter. Für das Menü prüft es der Bau. Sprungmarken bleiben für das
     Inhaltsverzeichnis innerhalb einer Seite und für Verweise auf eine bestimmte Stelle (eine Frage, einen Paragraphen, eine Fundstelle).
   * **Suche:** Seiten (Titel, Name im Menü, Stichwörter), einzelne Fragen und Paragraphen („§ 1319a ABGB“); Regeln in `web/src/lib/suchkern.ts`,
     Test `web/test/suche.test.ts`. Jede neue Hauptseite bekommt in `site/suche.json` die Wörter, die Leute tippen, die aber nicht im Titel
     stehen („Angeln“ für „Fischen“).
   * **Wort „Bestimmung“ (Haralds Entscheidung 17. 12. 2026):** Auf der Webseite heißen die gezählten Einheiten des RIS (Paragraph, Artikel,
     Anlage, Kopf „§ 0“) **Bestimmungen**, nicht „Dokumente“ (z. B. „9 528 von 269 513 Bestimmungen“); auf `gesetze.html` und `karte.html` steht einmal, was das heißt.
     Andere Bedeutungen von „Dokument“ (Vertrag, PDF, API-Dokumentation) und der Fachbegriff „Dokumentnummer“ bleiben; Code-Bezeichner (`dokumente`) auch.
   * **Übersichtsseiten mitziehen:** Enthält ein neues Paket eine Frist, Altersgrenze, Meldepflicht oder einen Betrag, den Menschen im Alltag
     brauchen, kommt im selben Paket die Zeile auf `site/fristen.md`, `site/altersgrenzen.md`, `site/meldepflichten.md` oder `site/betraege.md`
     (samt Satz und Test). Der Paketbericht sagt, was ergänzt wurde oder warum nichts.
     **Neue Einträge kommen in eigene Dateien je Gesetz**, nicht in die Seite, ihr Übersichtsmodul oder ihren Test; so ändern zwei
     Beiträge zu verschiedenen Gesetzen nie dieselben Zeilen (`<seite>` ist `fristen`, `meldepflichten`, `altersgrenzen`,
     `aufbewahrung`, `betraege` oder `befunde`; `<Ordner>` das Modulverzeichnis, für Fristen `Alltagsfristen`):
     * `site/beitraege/<seite>/<Gesetz>.md`: eine Zeile mit der Überschrift der Seite (`### Steuer`), darunter die Tabellenzeilen
       oder Listenpunkte. Der Seitenbau hängt sie an die erste Tabelle bzw. letzte Liste des Abschnitts an (Altersgrenzen: nach dem Alter eingereiht) und zählt die
       Sprungleiste hoch (`tools/uebersicht_beitraege.py`); eingecheckt wird nichts Erzeugtes. Eine neue Überschrift, ein neuer
       Abschnitt oder der Fließtext am Seitenanfang gehören weiter in `site/<seite>.md`.
     * `AustrianLawLean/<Ordner>/<Gesetz>.lean` (außer bei `befunde`): eigener Namensraum mit `inductive Zeile` und den
       Funktionen wie im Übersichtsmodul (Fristen: `dauer`, `beginn`, `frei`, bei Bedarf `zusatz`; Altersgrenzen: `alter`,
       `beginn`, `thema`; Aufbewahrung: `jahre`, `monateDazu`, `art`; Meldepflichten: die Sätze; Beträge: `theorem zeile…`),
       mit den Typen des Übersichtsmoduls und Sätzen, die an die Fachfunktionen binden.
     * `verify/beitraege/<seite>/<Gesetz>.json` (außer bei `befunde`): Modul und je Zeile Kennung und Prüfsumme; Aufbau und
       Zusätze im Kopf von `verify/test_uebersicht_beitraege.py`, Prüfsummen mit `--summen` (erst nach Prüfung gegen die Quelle).
     Bestehende Einträge werden dort geändert, wo sie stehen. **Branches in alter Form** (neue Zeilen direkt in Seite, Modul und
     Test) mergen wie bisher; stoßen zwei aufeinander, löst im angehaltenen Merge `python3 tools/uebersicht_nachziehen.py` die
     Anfügungen und Zähler, bildet Nummern und Prüfsummen neu und lässt die Tests laufen. Was es offen lässt oder was rot
     bleibt (etwa die Reihenfolge von Modul und Seite), ist von Hand zu richten.
   * **Liste vor Text:** Eine Übersichtsseite beginnt mit höchstens zwei kurzen Absätzen, dann kommt die Liste oder Tabelle der Unterseiten.
     Erklärungen (Zählweise, Quellen, Aufbau) stehen darunter, mit einem Link dorthin in der Einleitung.
   * **Aufbau einer Seite (28. 12. 2026):** Rückweg über der Überschrift (`rueckweg` in `site/build.py`; Alltagsseiten zu `uebersichten.html`), Titel wie im
     Menü, ein Satz zur Sache, Hinweis und Stand als leise Zeile `<p class="hinweiszeile">`, dann Tabelle oder Bild. Der Kasten
     `<div class="warnung">` bleibt für Hinweise, ohne die jemand einen Fehler macht. Begriffe und Annahmen stehen bei der Tabelle, die sie braucht,
     nicht im Vorspann. Seiten mit mehreren Abschnitten kommen in `MIT_INHALTSVERZEICHNIS`, statt eine Sprungleiste von Hand zu führen.
   * **Texte für interessierte Menschen (Haralds Vorgabe 23. 12. 2026):** Kurz und in Alltagssprache. Keine Werkzeuge, Dateinamen (`stand.json`),
     Tags oder Hashes in den Texten der Seiten, keine Erklärung, wie man Links oder Tabellen bedient, nichts Selbstverständliches (etwa dass die
     Gliederung aus dem Gesetz stammt). Technisches gehört in AGENTS.md, CONTRIBUTING.md oder Code-Kommentare. Auf eine Übersicht verlinken, statt sie zu wiederholen.
   * **Links ins RIS** sehen anders aus als interne: grau, gepunktet unterstrichen, mit Tooltip. Das machen `site/style.css` und
     `web/src/scripts/grund.ts` für jede Adresse mit `ris.bka.gv.at`; Texte müssen es nicht erklären.
   * **Sortierbare Tabellen:** Eine Tabelle mit Klasse `sortierbar` bekommt in `web/src/scripts/tabelle.ts` (als Komponente
     `web/src/components/Tabelle.astro`) klickbare Spaltenköpfe und je Kopf
     mit `data-filter` (`text`, `wahl`, `zahl`) einen Trichter zum Filtern; Zahlenspalten tragen `data-art="zahl"` und je Zelle
     `data-wert`. Muster: `tabelle_rahmen` in `tools/gesetze_seite.py` (`gesetze/sachgebiet/<id>.html`). Ohne JavaScript bleibt die Reihenfolge aus dem Bau. Ein langer Text je Zeile steht in einer Zusatzzeile `tr.zusatz` (eine Zelle mit `colspan`) unter ihrer Zeile; sie wandert beim Ordnen und Filtern mit.
   * **Suche über alle Tabellen einer Seite:** Eine Übersichtsseite mit vielen Tabellen setzt vor die erste
     `<div class="tabellensuche" data-ohne="Spalte|Spalte" data-dauer="Spalte"></div>` (Muster: `site/fristen.md`). `data-ohne` nennt
     Spalten, die nicht durchsucht werden; `data-dauer` (wahlweise) eine Spalte mit „2 Wochen“, „1 Jahr, höchstens 3 Jahre“ und
     ähnlich für die Auswahl nach Dauer. `web/src/scripts/tabellensuche.ts` zeigt die Trefferzahl und blendet Abschnitte ohne Treffer
     aus; ohne JavaScript bleibt das Element leer.
   * **Startseite kurz:** Beispiel, Übersicht, Haftungsausschluss, Umfang. Längere Texte über das Projekt gehören nach `site/ueber.md`.
   * **Kein Springen beim Laden (Haralds Vorgabe 1. 1. 2027):** Der Aufbau einer Seite steht beim ersten Zeichnen fest. Was ein Skript
     bedient, steht schon im HTML (Kopfleiste in `Seite.astro`, Reiter in `site/abstimmung.html`); was es erst einsetzt, hat in
     `site/style.css` einen Platz in derselben Größe (`:empty`, `html.js`). Ohne JavaScript Nutzloses blendet `html:not(.js)` aus. Neue Schriften
     mit `font-display: optional`; die zwei Textschriften bettet `schriften_einbetten` in `site/build.py` in die Stildatei ein.
   * **Farben:** nur über die Variablen in `site/style.css`, jede mit hellem und dunklem Wert (`light-dark()`). Grün, Rot und Ocker bedeuten
     ja, nein und offen und sind sonst tabu; der Akzent ist Tintenblau.
   * **Nichts von fremden Servern:** keine CDNs, Schriften, Bilder oder Skripte von außen, keine Cookies, keine Analyse. Das Impressum
     (`site/impressum.md`, Abschnitt „Datenschutz“) sagt das zu; `docs_lokal` in `site/build.py` setzt es für die API-Dokumentation durch.
     Pakete von npm (`web/`) kommen nur beim Bau dazu; im Browser lädt die Seite nur Dateien von sich selbst (Vite bündelt sie nach `_astro/`).
     Wer daran etwas ändert, ändert im selben Commit auch den Datenschutzabschnitt. Als Wohnort steht dort nur „Wien“, nie eine Adresse.
   **RIS-Abgleich (`python3 tools/ris.py stand`):** Sparsam, **höchstens einmal pro Sitzung** (nicht
   vor jedem Commit); `stand` gruppiert Normen pro Gesetz, um die Abfragen an das RIS gering zu halten,
   und muss am Ende der Sitzung `0 offen.` melden.
   **Semantische Prüfung (Rechtstext ↔ Logik ↔ Lean):** Die obigen Skripte prüfen nur Wortlaut-Zitate
   und den Lean-Kernel, nicht aber, ob ein Modell das Gesetz richtig übersetzt oder ein Satz wirklich
   das beweist, was Docstring und `## Befunde` behaupten (z. B. Ungleichungsrichtungen, Rundung,
   versteckte Defaults, fehlende Judikatur). Für Reviews neuer Pakete, „Lesarten“ oder Gesamtaudits
   den Skill `.agents/skills/semantische-pruefung/SKILL.md` verwenden (ideal als Gegenprüfung durch
   ein zweites Modell).
4. **Arbeitsrhythmus, Commit & Push:**
   * **Ein Paket pro Sitzung**, sorgfältig gegen den RIS-Text geprüft (Äquivalenzprüfung pro
     Definition), statt vieler Pakete in Eile.
   * Aussagekräftige deutsche Commit-Nachricht (was formalisiert, welche Befunde, welche Prüfungen)
     mit `Co-Authored-By`-Zeile.
   * **Push-Regel:** Gepusht wird nur, was ein Review hatte (zweiter Agent oder Harald); Commits mit
     Review sofort pushen. Liegen unreviewte Commits zwischen reviewten, vor dem Push lokal umordnen
     (cherry-pick in einem eigenen Worktree, Baum mit `main` vergleichen) und nur bis zum letzten
     reviewten Commit pushen. Offene Reviews stehen in `PLAN.md` unter „Review-Stand“.
   * Keine Systempakete oder Dotfiles auf dem Rechner ändern; für Python-Abhängigkeiten wie
     `markdown` ausschließlich `uv run --no-project --with …` verwenden.
   * **Korrekturenliste (seit 11. 12. 2026):** Bei inhaltlichen Korrekturen an bereits veröffentlichten Modellen oder
     Befunden (Klasse 1 und 2 aus Reviews, externe PRs, geschärfte Lesarten) und bei bewusst dokumentierten
     Abgrenzungen gegen vermeintliche Modellfehler kommt eine kurze Zeile in `CORRECTIONS.md` (alt gegen neu,
     Commit, Issue oder Review, keine Parteinamen). Reine Prosa-Korrekturen (Klasse 4) gehören nicht hinein. Bei
     künftigen Verweisprüfungen gegen das RIS wird auf `Grundlagen.Verweispruefung` aufgesetzt, und jeder Treffer
     wird als Kandidat zuerst gegen das Übergangsrecht geprüft, bevor ein Befund gemeldet wird.

## 4. Breite vor Tiefe: Arbeitspakete mit Subagenten (seit 4. 12. 2026)

Harald hat entschieden, zuerst alle Arbeitspakete aus `PLAN.md` in die Breite zu formalisieren und
Reviews und Vertiefung später zu machen. Die Arbeit läuft so:

1. **Hauptagent (Opus)** plant die Welle: zwei bis drei Pakete gleichzeitig, mit getrennten
   Verzeichnissen. Er vergibt im Auftrag die Nummern für Fälle und Prüfungen und nennt jedem
   Subagenten die Dateien, die ihm gehören, und die Dateien der anderen Agenten.
2. **Subagenten (Sonnet)**, einer pro Paket, lesen zuerst `PAKET.md` und arbeiten danach. Sie legen
   nur eigene neue Dateien an (Module, `AustrianLawLean/Fragen/<Thema>.lean`, Fall, Prüfung). Alles
   Gemeinsame übergeben sie in `paket/APnn.json` (Format: Kopf von `tools/integrieren.py`). Sie bauen nur ihre eigenen Module, prüfen Zitate
   mit `tools/zitate.py` und committen nicht.
3. **Hauptagent integriert** jedes fertige Paket: `python3 tools/integrieren.py paket/APnn.json`
   (Stand in `stand/`, Tabellenzeilen in die Modulköpfe, dann `AustrianLawLean.lean` und `site/module.md` erzeugt; 3d), PLAN abhaken, Befund in `site/befunde.md`, ganzer Gate
   (Abschnitt 3.3), ein Commit pro Paket. Stichproben: einen Kopf, einen Satz und die Fragen lesen.
4. Pflicht bleiben: wörtliche RIS-Zitate, ehrliche Ergebnistypen, Nicht-Leerheit (Beispiele, die die
   Annahmen jedes Hauptsatzes erfüllen und jeden Ausgang jeder Entscheidungsfunktion erreichen) und
   Fragen. Gepusht wird nur mit Haralds Freigabe.
5. **Reviews** (seit 4. 12. 2026): Ein Reviewer prüft die Pakete nach
   `.agents/skills/semantische-pruefung/SKILL.md` und legt jedes Review als
   `reviews/<YYYY-MM-DD>-<thema>.md` ab. Der Hauptagent gibt jedes neue Review an einen Subagenten
   (Sonnet). Der prüft jeden Fund zuerst gegen Code und RIS, denn auch Reviews irren (etwa falsch
   zugeschriebene Rechtssätze). Erst dann behebt er den Fund an der Wurzel oder begründet, warum er
   nichts ändert. Der Hauptagent sieht die Änderungen durch, lässt das ganze Gate laufen und
   committet die Review-Datei zusammen mit den Korrekturen („Review: …“, Pfad im Commit).
6. **Offene Fragen werden öffentliche GitHub-Issues** (seit 4. 12. 2026). Kann ein Fund nicht
   entschieden werden (Auslegungsfrage, fehlender Rechtsprechungsbeleg, Wert nur aus Sekundärquelle,
   bewusst nicht Modelliertes), bleibt er im Code als Parameter oder „offen“ markiert und bekommt ein
   eigenes Issue in `haraldschilly/austrian-law-lean`. Eine Frage pro Issue, auf Deutsch, mit Label
   `question` oder `enhancement` und `help wanted`. Das Issue enthält:
   * die Frage und ein Beispiel,
   * was das Modell annimmt,
   * Datei und Deklaration,
   * was im RIS schon gesucht wurde,
   * welche Fundstelle helfen würde.
   Den Hinweis, dass das Projekt inoffiziell und keine Rechtsauskunft ist, bekommt ein Issue oder
   Kommentar nur, wenn er eine rechtliche Antwort gibt, die jemand als Auskunft lesen könnte (etwa eine
   Rechtsfolge an einem Beispiel); eine bloße Frage oder ein Hinweis auf Code braucht ihn nicht. So ist
   sichtbar, was unklar ist, und andere können mithelfen. Ist eine Frage beantwortet, kommt die
   Fundstelle in den Code, und der Commit schließt das Issue („Fixes #N“). Keine privaten Daten in
   Issues. **Neue Informationen kommen als Kommentar ins Issue** (seit 6. 12. 2026), auch Teilfunde, die
   die Frage nicht entscheiden: Quelle mit Fundstelle und kurzem wörtlichem Zitat, was im Code geändert
   ist (Datei, Deklaration, Commit), was offen bleibt, Schlusshinweis „inoffiziell, keine
   Rechtsauskunft“. Ein Bericht unter `reviews/` ersetzt den Kommentar nicht. Gelöste Issues werden mit
   Kommentar und Commit geschlossen; der Kommentar wird erst nach dem Review und dem Push geschrieben,
   damit der Commit öffentlich ist.
7. **Vor dem Issue: Websuche** (seit 5. 12. 2026). Bevor eine Frage ein Issue wird, und für offene
   Issues, zuerst mit einer Websuche nach der Fundstelle suchen: Bundesgesetzblatt-PDFs im RIS
   (nicht mehr konsolidierte Gesetze wie das Vermögensteuergesetz 1954), Erlässe und Richtlinien im
   RIS (BMF-Findok, BMJ-Richtlinien), Entscheidungstexte (nicht nur Rechtssätze: diese nennen den
   Sachverhalt oft nicht), Materialien (ErläutRV auf parlament.gv.at). Was die Suche findet, wird an der
   Quelle selbst nachgelesen (RIS, `ris.py`, PDF) und erst dann zitiert; Sekundärquellen (Kanzleien,
   Kammern, Zeitungen) sind nur Wegweiser. Erlässe binden Gerichte nicht und werden als Erlass
   gekennzeichnet. Zitierte Richtlinienstellen werden mit Fassung, Abrufdatum und Hash im Register
   (`quellen/richtlinien/<gruppe>.json`) geführt und sparsam über `python3 tools/richtlinien.py pruefen`
   geprüft (Abschnitt 3.2). In der Suchanfrage keine privaten Daten.
8. **Spannungen festhalten** (seit 5. 12. 2026). Fällt bei Paket, Review oder Issue auf, dass der
   Wortlaut allein anders ausgeht als die Rechtsprechung (oder Materialien und Rechtsprechung
   auseinandergehen, Gerichte verschieden entscheiden, Unionsrecht verdrängt), kommt ein Eintrag in den
   Kopf des Moduls, Abschnitt `## Spannungen`. `site/build.py` sammelt sie auf die Seite „Spannungen“
   (je Spannung eine Unterseite, nach Hauptthema geordnet; ein neues Gesetzesverzeichnis braucht einen Eintrag in
   `THEMA_GESETZ` in `site/build.py`, sonst steht es auf allen Seiten unter „Weitere“).
   Nur Belegtes: Wortlaut und Entscheidung (bzw. Materialien) im Original zitiert. Der Eintrag stellt
   fest und urteilt nicht; „widersprechen sich“ steht nur, wo Wortlaut und Rechtssatz Gegenteiliges sagen, sonst „stehen in Spannung“.
   Eine Frage des Wortlauts ohne eigenen Rechtssatz (zwei Lesarten, Lücke) ist keine Spannung: Sie steht im selben Abschnitt als Aufzählung unter einem
   fetten Einleitungssatz („**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):“); ein `###`-Eintrag mit Art setzt ein belegtes
   Auseinandergehen voraus. Gibt es dagegen Rechtssätze, die zum Text in Spannung stehen, ist es eine Spannung (`reviews/2026-12-15-kschg-paket-01.md`,
   `reviews/2026-12-16-ugb-paket-08.md`). Format:

   ```
   ## Spannungen

   ### <Titel als Aussage, z. B. „Kein Kündigungszwang bei Kenntnis erst nach dem Versicherungsfall“>
   **Art:** Ergänzung | Einschränkung | Analogie | Unionsrecht | Höchstgericht | Materialien | Gerichte | Novelle | Verwaltungspraxis

   **Wortlaut:** § … „…“ (RIS-Nummer)

   **Rechtsprechung:** OGH/VwGH/VfGH/EuGH Geschäftszahl oder RS-Nummer, Datum: »…« (oder **Materialien:** ErläutRV … BlgNR … GP, Fundstelle: ‚…‘ oder **Richtlinie:** EStR 2000 Rz … (Findok, Fassung ab …, abgerufen am …): „…“)

   **Modell:** welcher Lesart das Modell folgt; Satz in Lean, der den Unterschied an einem Beispiel zeigt
   (etwa `wortlaut x ≠ rechtsprechung x`), wo möglich.
   ```

   Die Felder durch Leerzeilen trennen, damit Markdown sie nicht zu einem Absatz zusammenzieht.

8a. **Mutmaßliche Fehler im geltenden Text festhalten** (seit 12. 12. 2026). Fällt bei Paket, Review oder Issue ein
   Fehler im Text des geltenden Gesetzes selbst auf (Verweis ins Leere oder auf das falsche Ziel, Einheitenfehler,
   Zahlen, die sich widersprechen, Lücke zwischen zwei Zahlenbereichen; keine Auslegungsfrage, die gehört zu
   den Spannungen), kommt ein Issue und eine Datei `site/fehler/<name>.md` mit Kopf (`titel`, `bestimmung`, `art`,
   `issue`, `modul`, `kurz`), Muster: `site/fehler/wtbg-127-abs-3-unselbstaendig.md`. `site/build.py` baut daraus die
   Seite „Fehler“. Nur Belegtes (RIS-Dokumentnummern für Wortlaut vorher und nachher), nie die Aussage, wie ein
   Gericht entscheiden muss.
   Vor der Seite die Fassungsgeschichte und die Übergangsbestimmungen prüfen: Gilt eine ältere Fassung des Verweisziels weiter (KBGG § 49 Abs 23 für
   die Verweise der §§ 16 und 17 auf § 18), ist es kein Fehler, und es entsteht keine Seite. Eine Einordnung wie „eine Frage des Verweises, nicht der
   Auslegung“ braucht einen Beleg, und „keine Rechtsprechung gefunden“ nennt die Suche (`reviews/2026-12-15-brpg-verweisfehler-1052.md`,
   `reviews/2026-12-15-kbgg-paket-01.md`).

9. **Literatur als Untersuchungsgegenstand** (seit 6. 12. 2026). Unter `AustrianLawLean/Literatur/<Kurzname>/`
   wird die Argumentation eines juristischen Aufsatzes formalisiert: seine Prämissen als Annahmen, seine
   Folgerungen als Sätze, sein Abgleich mit Modell und Rechtsprechung. Das darüber geschriebene Paper liegt
   in `Literatur/<kurzname>/` (LaTeX). Der Aufsatz ist **Gegenstand der Untersuchung, nie Beleg**: Kein
   Modul außerhalb von `AustrianLawLean/Literatur/` importiert ein Literatur-Modul (`verify/check_sources.sh`
   prüft das), und keine Aussage im übrigen Modell stützt sich auf ihn. Was der Aufsatz über Gesetz und
   Rechtsprechung sagt, wird im RIS selbst nachgelesen, bevor es ins Modell kommt. Zitate aus dem Aufsatz
   bleiben kurz, wörtlich und mit Seitenangabe; nur frei lizenzierte Aufsätze (etwa CC BY) werden verwendet.

10. **Zusammenarbeit mit Harald.** Harald gibt die Richtung vor und entscheidet, was
   veröffentlicht wird. Subagenten (Sonnet) laufen in der Regel nacheinander; parallel nur, wenn Harald es
   will und die Dateien getrennt sind (dann jeder mit `BEGRENZT_MAX=5G` und nur eigene Module bauen).
   Reviews kommen gesammelt, wenn die Breite steht (Abschnitt 4 oben), neue Pakete gelten bis dahin als
   ungeprüft.
11a. **Karte „Wie weit ist das Projekt?“** (seit 9. 12. 2026): `site/umfang.json` ist die Zählung der geltenden RIS-Dokumente je
   Gesetz (`python3 tools/ris_umfang.py zaehlen`, rund 2700 Abfragen, 15 bis 30 Minuten, dann `aggregieren`; nur gelegentlich
   erneuern, etwa zu jedem Release). Die Zeichnung (`site/umfang.svg` für das README, die interaktive Seite
   `site/karte.md`) nimmt die Zahl der Dokumente im Modell aus `stand/` und aus den Dokumenten, die die Instanzen der formal
   erfassten Gruppen nennen (`tools/gruppen_erfasst.py`, siehe 3.2); nach größeren Ergänzungen
   `python3 tools/umfang_karte.py` laufen lassen und `site/umfang.svg` mitcommitten.
11. **Papers** (seit 6. 12. 2026). Zwei Arten, LaTeX (KOMA `scrartcl`, Libertinus); der technische Bericht erscheint seit
   11. 12. 2026 **nur auf Englisch** (Haralds Vorgabe: internationales Publikum, die deutsche Fassung ist entfallen;
   `paper/austrian-law-in-lean4.tex`; österreichische Begriffe bleiben deutsch mit englischer Erklärung, zitierte Normtexte
   deutsch mit „unofficial translation“; Zahlen aus `tools/paper_zahlen.py` nach `paper/zahlen-en.tex`), Literatur-Papers
   und Vignette nach Haralds Wunsch deutsch; Webseite, README und alles Übrige bleiben deutsch,
   Fußnotenzitate; Autoren Harald Schilly und Claude (Opus), Claude schreibt, Harald gibt die Richtung:
   * der technische Bericht über die Bibliothek in `paper/` (Anwendung: Mietvertrags-Check). Alle Zahlen
     kommen aus `tools/paper_zahlen.py` (`--axiome --issues` vor einem Release, `--pruefen` prüft); keine
     Zahl von Hand.
   * Formalisierungen von Aufsätzen in `Literatur/<kurzname>/` (Punkt 9). Den Aufsatz wählt Harald aus
     drei bis fünf Kandidaten, die ein Agent vorschlägt; ein neues Literatur-Paper nur auf seinen Wunsch.
   Jedes Paper endet mit dem Abschnitt „Haftungsausschluss“ (Hobbyprojekt, keine Rechtsauskunft, Modelle können falsch
   sein, nicht für die juristische Praxis; als `\input` des Bausteins `paper/haftungsausschluss.tex`, nur dort ändern), damit aus einem einzelnen Paper
   nie der falsche Eindruck entsteht (Haralds Vorgabe 8. 12. 2026).
   Jedes Paper und jede neue Fassung bekommt vor dem Tag ein Review (`reviews/<datum>-paper-<thema>.md`).
   Ein Tag `bericht-vN.M` bzw. `<kurzname>-vN.M` baut das PDF und veröffentlicht es als Release
   (`.github/workflows/paper.yml`, dazu `<name>-neueste`). **Auf aiXiv wird erst nach Haralds
   ausdrücklicher Freigabe hochgeladen** (`paper/aixiv-publish.sh`), nie mit Agentensitzungen: `--no-sessions`; Kategorie math.LO, da aiXiv keine Rechtskategorie hat, Sprache der hochgeladenen Fassung (für den Bericht: englisch), `ai-authored`).

12. **Praxisfälle und Privatpersonen** (seit 7. 12. 2026). Neben den Beweisen gibt es Tests aus der echten
   Welt: entschiedene Fälle mit bekanntem Ergebnis, im Modell nachgerechnet (`AustrianLawLean/Praxisfaelle/`,
   PLAN AP 111). Ein Praxisfall nimmt den Sachverhalt, wie ihn das Gericht festgestellt hat, und die
   Wertungen, wie das Gericht sie getroffen hat; er stützt sich nur auf bindende Quellen (Höchstgerichte,
   Kundmachungen) und gefestigte Rechtsprechung. Widersprechen sich Entscheidungen, wird daraus kein Test,
   sondern eine Spannung (Punkt 8). Geht ein Praxisfall nicht auf, wird das Modell korrigiert oder die
   Spannung festgehalten; der Fall selbst wird nie passend gemacht.
   **Keine Namen von Privatpersonen**, nirgends im Repo, in Issues und auf der Webseite: Beteiligte eines
   echten Falls heißen nach ihrer Rolle (Mieterin, Vermieter, Dienstgeber) oder werden durchnummeriert bzw.
   buchstabiert (Person A, Person B; Kläger 1, Kläger 2), auch wenn ein Name in einer Quelle steht. In
   Praxisfällen auch keine erfundenen Namen, damit niemand sie für die echten Parteien hält. Erfundene
   Namen in den ausgedachten Fällen (`Faelle/`) sind keine Privatpersonen. Ebenso wenig Behörden, Gerichte,
   Gesetzgeber und Autoren zitierter Literatur. Auch öffentliche GitHub-Konten von Beitragenden (Hall of Fame,
   Aufgabenliste, Berichte, Korrekturen) fallen nicht unter diese Regel; sie betrifft Beteiligte von Gerichts- und
   Verwaltungsverfahren.

### Notizen zur Verbesserung der Arbeitsweise

Hier notiert jeder Agent, was ihm an diesem Ablauf auffällt (neueste oben, mit Datum).

* 2026-12-04 (Unterbrechung): Endet die Sitzung des Hauptagenten, stoppen auch die Subagenten im
  Hintergrund. Nach dem Neustart sofort prüfen, welche Pakete offen sind (`paket/tmp-AP*`, ungetrackte
  Dateien), und die Agenten per Nachricht fortsetzen, nicht neu starten; ihr Verlauf bleibt erhalten.
  Dasselbe gilt, wenn das Nutzungslimit Agenten abbricht (Welle 6): nach dem Zurücksetzen per
  Nachricht fortsetzen.
* 2026-12-04 (Welle 6): Zwei Fehler hätte nur ein Blick ins RIS gefunden: eine aus dem Gedächtnis
  angegebene Gesetzesnummer (VwGVG) und eine selbst hochgerechnete Geringfügigkeitsgrenze 2026, die
  in der Kundmachung fehlt. Beim Einpflegen Gesetzesnummern mit `ris.py gesetz` und Jahresbeträge
  gegen die Kundmachung prüfen; steht jetzt auch in PAKET.md.
* 2026-12-04 (Review, erledigt): `BgldJSchG/Querschnitt.lean` und `NOeJG/Querschnitt.lean` gaben für den
  Erwerb sonstiger Rauschmittel `false` („nicht verboten“) zurück, obwohl § 11 Abs 2 Bgld. JSchG und
  § 18 Abs 4 NÖ JG nur Besitz und Konsum nennen; `Jugendschutz.darf` machte daraus `some true`. Jetzt
  liefert `darf` dort `none` (`erwerbRauschmittelUngeregelt`, `rauschmittel_erwerb_ungeregelt`).
  Ebenso lieferte `abgabeModelliert` für Tirol/Rauschmittel `true`, obwohl der Docstring das Gegenteil
  sagte. Lehre: Ein Platzhalter `false` in einer Bool-Funktion muss an der Stelle, die `some` daraus
  macht, durch `none` abgefangen werden.
* 2026-12-04 (AP 10): Eine Frage sprach vom „Ende des Schuljahres“, das Gesetz (§ 11 Abs 3 SchPflG)
  vom „Ende des Unterrichtsjahres“, zwei Monate früher. Die Antwort „Ja“ stimmte nur für das
  Unterrichtsjahr. Fragen müssen die Fachbegriffe des Gesetzes verwenden, auch wenn der Alltag sie
  vermischt. Außerdem: Ein Agent nannte eine Altfassung als zweiten `normen`-Eintrag derselben Norm und
  gab `bekannt` als String an. `integrieren.py` trägt so etwas jetzt als `historisch` ein und macht
  aus dem String eine Liste; der Kopf von `tools/integrieren.py` beschreibt beide Felder.
* 2026-12-04 (GrEStG, wieder aus der Gegenprüfung): `aufteilen_lohnt_nicht` bewies zuerst die
  falsche Richtung. Der Beweis ging durch, nur sagte der Docstring „nie niedriger“, während die
  Ungleichung „nie höher“ hieß; auch die Rundung wirkte anders als behauptet. Ein grüner Beweis
  sichert nur die Aussage im Lean-Code. Bei jedem Befund-Satz die Aussage in Worten nachlesen und mit
  einem Zahlenbeispiel in beide Richtungen gegenprüfen.
* 2026-12-04 (AP 7, Hinweis aus einer Gegenprüfung mit Gemini): `GrEStG/Steuer.lean` hatte
  „Rechtsprechung: keine eigene“ und nannte den Stufenverbrauch bei Vorerwerben eine „Lesart“. Dabei
  steht VwGH 21. 4. 2026, Ro 2023/16/0008 im RIS: Er trägt die Rechnung und zeigt zugleich, wo das
  Modell zu grob ist (Zusammentreffen beider Formen der Zusammenrechnung). Seither verlangt
  `PAKET.md` für die Kernbestimmung jeder Datei eine Judikatur-Abfrage. Gegenprüfungen durch ein
  anderes Modell lohnen sich gerade bei Stellen, die ein Agent selbst als „Lesart“ markiert.
* 2026-12-04 (AP 20): Der `befund` aus der Übergabe muss beim Einpflegen gegen die Sätze geprüft
  werden. In AP 20 hätte eine verkürzte Fassung behauptet, „25,01 % kippt das“. Nach dem Modell gilt
  das steuerlich immer, sozialversicherungsrechtlich aber nur mit Dreiviertelmehrheit im Vertrag.
  Kurze Befunde neigen zur Übertreibung.
* 2026-12-04 (AP 20): RIS-HTML (von `tools/zitate.py` gelesen) und API-Text (`tools/ris.py`) weichen
  manchmal ab, etwa in WiEReG § 2 „natürliche“ gegenüber „natürlichen Personen“. `zitate.py` sollte
  beide Fassungen versuchen oder den API-Text verwenden.
* 2026-12-04 (Stand 16. 12. 2026): `tools/zitate.py` prüft „…“ gegen Normtexte (NOR…, L??…), Richtlinienregister
  und im Zwischenspeicher gespeicherte Rechtssatz-/Entscheidungstexte (RS…, ECLI, JJx_…); die Rechtsprechungstexte
  zählen nur zusätzlich zu einem Normtext in derselben Datei. Fehlt ein genannter Text im Zwischenspeicher, ist die
  Datei nicht prüfbar (übersprungen und gezählt). Die Form »…« (Rechtsprechung) prüft weiter `tools/hinweise.py`.
* 2026-12-04: Beim ersten Lauf über die vorhandenen Dateien wurde ein Zitat in
  `FSG/Mindestalter.lean` (§ 19 Abs 1 FSG) nicht im RIS-Text gefunden. Wahrscheinlich ist es eine
  ältere Fassung; das ist zu prüfen.
* 2026-12-04: Der Absatz über die Fälle auf der Startseite (`site/start.md`) wächst mit jedem Fall.
  Bei vielen Paketen sollten dort nur noch Karten stehen, die aus `Faelle/` erzeugt werden.
* 2026-12-04: Mehrere `lake build` laufen gleichzeitig im selben Verzeichnis. Das geht, solange jeder
  nur eigene Module baut und die gemeinsamen Abhängigkeiten schon gebaut sind. Bei seltsamen
  Build-Fehlern zuerst daran denken.
