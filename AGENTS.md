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
* **Keine Rechtsauskunft:** Jede Datei weist ausdrücklich darauf hin („Keine Rechtsauskunft. Siehe
  README.“).

## 2. Wie neue Arbeitspakete (Milestones) definiert werden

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
   * RIS-Text der neuen Fassung abrufen, Änderungen in das Lean-Modell einpflegen, `stand.json`
     aktualisieren (`dokumentnummer` / `bekannt` / `notiz`).
   * **Änderungstest** in `AustrianLawLean/Aenderungen.lean` (Vorher/Nachher- oder Grenzfall-Satz),
     damit die Gesetzesänderung dauerhaft von CI und Lean-Kernel abgesichert ist.

### Quelle B: Roadmap-Arbeitspakete (in `PLAN.md`)

Ein fachliches Arbeitspaket (Milestone) wird so geschnitten, dass es **in sich abgeschlossen,
prüfbar und aussagekräftig** ist:

1. **Abgrenzung:** Ein Gesetz oder ein eng zusammengehöriges Themenpaket (z. B. „StGB: Notwehr,
   Versuch, Verjährung & Eigentums-/Körperverletzungsdelikte“ oder „FAGG & Gewährleistung +
   Dokumentenprüfung Online-AGB“).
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
   * Aktualisierung von `stand.json` (`normen`, `judikatur`, ggf. `abdeckung`), `AustrianLawLean.lean`,
     `site/module.md` (Tabelle der Module, Quelle der Seite „Inhalt“), `PLAN.md` und `site/befunde.md`.
3. **Archivierung erledigter Ringe in `plan-archiv/` (seit 11. 12. 2026):**
   * Sobald ein ganzer Ring oder ein abgeschlossener Themenblock vollständig erledigt ist (keine offenen
     `AP nn` mehr darin), wird er aus `PLAN.md` in eine eigene, überschaubare Datei unter `plan-archiv/`
     ausgelagert (z. B. `plan-archiv/ringe-16-20.md` oder `plan-archiv/ring-16.md`, ca. 200–400 Zeilen je
     Datei — keine einzelne endlos wachsende Archivdatei).
   * In `PLAN.md` bleibt unter „Erledigte Ringe (Archiv)“ ein einzeiliger Link auf die neue Archivdatei,
     damit `PLAN.md` und `plan.html` kurz und auf offene Arbeiten fokussiert bleiben.
   * Die historische Änderungsgeschichte bleibt zusätzlich über `git log` nachvollziehbar; die Auslagerung
     bewahrt insbesondere die „Offen:“-Notizen der erledigten Arbeitspakete.

## 3. Verbindliche Arbeitsweise pro Arbeitspaket

1. **Erst im RIS prüfen, nie aus dem Gedächtnis:**
   * Bundesrecht: `python3 tools/ris.py "<Gesetzestitel>" § <Nr>` (ggf. `--datum YYYY-MM-DD`).
   * Landesrecht: `python3 tools/ris.py "<Titel>" § <Nr> --land <Bundesland>`.
   * Ganzes Gesetz: `python3 tools/ris.py gesetz "<Titel>" [--land <Land>]`.
   * Rechtsprechung: `python3 tools/ris.py judikatur "<Norm>" [--gericht Justiz|Vwgh|Vfgh|Lvwg] --text`.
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
       ist das Ergebnis „nein“ bzw. der Mangel, nie „offen“ (#780, #601, #777). Eine Tatfrage (aus den Eingaben berechenbar) und
       eine Rechtsfrage (Wertung) werden nicht in einer einzigen `Wertung` vermischt, sondern in getrennten Feldern oder Schritten geführt.
     * **Keine stille Projektion einer Wertung auf `Bool`.** Eine `Wertung` wird nie über `== .ja`, `= .nein`, `| .ja => true` o. ä.
       in ein `Bool` gepresst, wenn `.offen` ein anderes Ergebnis verlangt als `.nein` (#752, #629); dort bleibt der dreiwertige
       Ergebnistyp. Ausgenommen sind Funktionen, die ausdrücklich `…Festgestellt`, `…Feststehend` oder `…Entschieden` heißen.
     * **Das Gate prüft das (Ratchet).** `verify/check_sources.sh` ruft `verify/kernlogik.py` auf: `: Wertung := .ja/.nein` und
       `: Wertung := true/false` in `structure`-Feldern und Funktionsparametern sind ein harter Fehler; `Bool := true/false` in
       `structure`-Feldern darf je Datei nicht über den Bestand in `verify/bool_defaults.json` steigen (eine neue Datei darf keinen
       Treffer haben). Sinkt ein Zähler, meldet das Gate „Bestand kann gesenkt werden“, und `python3 verify/kernlogik.py --aktualisieren`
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
   * **Befunde klar abgrenzen:** Ein Befund, der nur für die modellierten Grundregeln oder unter
     zusätzlichen Annahmen gilt (und nicht unbeschränkt für das gesamte Gesetz), muss diese Annahme
     ausdrücklich nennen.
   * **Bekannte Lean-4-Kniffe in diesem Repo:**
     * Vor jedem `lake`-Aufruf `source ~/scratch/lean/env.sh` (falls `lake` nicht im `PATH`).
     * **Speicher (seit 5. 12. 2026):** Die VM hat 18 GB, ein entgleister Beweis hat zweimal die ganze
       Sitzung abgeschossen. `lakefile.toml` setzt für jede Datei `-M 3072` (Lean bricht mit
       „excessive memory consumption“ ab). Lean und lake immer über `tools/begrenzt.sh` starten
       (Speichergrenze für den ganzen Befehl, Standard 8G), Testdateien mit eigener Grenze:
       `tools/begrenzt.sh lake env lean -M 2048 paket/tmp-…/Test.lean`. Kein `decide`/`decide +kernel`
       über große Fallzahlen (z. B. alle Tage von 400 Jahren) und kein `omega` mit vielen Divisionen;
       solche Aussagen mit kleinen Fällen, `#eval` in einer Testdatei oder einem echten Beweis zeigen.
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
   Vor jedem Commit lokal (ohne RIS-Last):
   ```sh
   source ~/scratch/lean/env.sh
   tools/begrenzt.sh lake build AustrianLawLean --wfail
   verify/check_sources.sh   # auch das Kernlogik-Gate (3.2); nach einem Abbau: python3 verify/kernlogik.py --aktualisieren
   tools/begrenzt.sh lake env lean verify/Axioms.lean
   python3 verify/test_ris.py
   verify/check_snapshots.sh   # Ausgaben der Prüfungsseiten (3a) gegen verify/snapshots/pruefungen/; nach gewollter Änderung: --aktualisieren
   verify/check_links.sh   # baut die Webseite und löst jeden Namen im Text gegen die API auf
   ```
   **3a. Prüfungsseiten mit echter Ausgabe (seit 12. 12. 2026):** Jede Seite unter „Ausprobieren“ (`ausprobieren/<name>.html`) steht
   in `site/pruefungen.json` (Name, Prüfungsnummer, Lean-Datei, Definitionen, Überschriften der Berichte); Gerüst
   `site/pruefungen/_vorlage.md`, Text `site/pruefungen/<name>.md`. Die Eingabe liest `site/build.py` aus der Lean-Datei, die Ausgabe
   erzeugt `tools/pruefungen_ausgaben.sh VERZEICHNIS` (`lake env lean <Datei>`, über `tools/begrenzt.sh`) bei jedem Bau neu
   (`build.py --ausprobieren VERZEICHNIS`; lokal und in `docs.yml` derselbe Aufruf). `verify/check_snapshots.sh` vergleicht die
   Ausgabe mit dem eingecheckten Schnappschuss `verify/snapshots/pruefungen/<name>.txt` und bricht mit einem Unterschied ab. Ändert
   sich ein Bericht gewollt (neue Fassung, anderer Text, geänderte Beispiele), `verify/check_snapshots.sh --aktualisieren` aufrufen,
   den Unterschied ansehen und den Schnappschuss mitcommitten. Die Ausgabe muss deterministisch sein (keine Zeiten, keine absoluten
   Pfade). Eine neue Prüfung mit Bericht: Eintrag in `site/pruefungen.json`, Textdatei, `--aktualisieren`. Der Text des Dokuments
   (`formularText`) und der Lean-Wert sind von Hand abgeglichen; kein Satz hält fest, dass beide dasselbe sagen. Wer einen ändert, liest den
   anderen nach (Tatsachen wie „nicht nachträglich genehmigt“ gehören in den Text, wenn der Wert sie setzt). In den Textdateien der Seiten
   stehen Zahlen und Daten nur, wo ein Satz sie beweist (etwa `beispiel_entwurf_maengel`); was nur die Ausgabe zeigt, wird in der Prosa
   nicht wiederholt, damit sie nach einem `--aktualisieren` nicht veraltet.
   Jede Art von Mangel soll in mindestens einem Bericht der Seite vorkommen (sonst fängt der Schnappschuss ihren Text nicht).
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
   Gemeinsame übergeben sie in `paket/APnn.json`. Sie bauen nur ihre eigenen Module, prüfen Zitate
   mit `tools/zitate.py` und committen nicht.
3. **Hauptagent integriert** jedes fertige Paket: `python3 tools/integrieren.py paket/APnn.json`
   (stand.json, Importe, Tabelle der Module in `site/module.md`), PLAN abhaken, Befund auf die Startseite, ganzer Gate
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
   gekennzeichnet. In der Suchanfrage keine privaten Daten.
8. **Spannungen festhalten** (seit 5. 12. 2026). Fällt bei Paket, Review oder Issue auf, dass der
   Wortlaut allein anders ausgeht als die Rechtsprechung (oder Materialien und Rechtsprechung
   auseinandergehen, Gerichte verschieden entscheiden, Unionsrecht verdrängt), kommt ein Eintrag in den
   Kopf des Moduls, Abschnitt `## Spannungen`. `site/build.py` sammelt sie auf die Seite „Spannungen“
   (je Spannung eine Unterseite, nach Hauptthema geordnet; ein neues Gesetzesverzeichnis braucht einen Eintrag in
   `THEMA_GESETZ` in `site/build.py`, sonst steht es auf allen Seiten unter „Weitere“).
   Nur Belegtes: Wortlaut und Entscheidung (bzw. Materialien) im Original zitiert. Der Eintrag stellt
   fest und urteilt nicht. Format:

   ```
   ## Spannungen

   ### <Titel als Aussage, z. B. „Kein Kündigungszwang bei Kenntnis erst nach dem Versicherungsfall“>
   **Art:** Ergänzung | Einschränkung | Analogie | Unionsrecht | Höchstgericht | Materialien | Gerichte | Novelle

   **Wortlaut:** § … „…“ (RIS-Nummer)

   **Rechtsprechung:** OGH/VwGH/VfGH/EuGH Geschäftszahl, Datum: „…“ (oder **Materialien:** …)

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
   `site/karte.md`) nimmt die Zahl der Dokumente im Modell aus `stand.json`; nach größeren Ergänzungen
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
   Gesetzgeber und Autoren zitierter Literatur.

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
  aus dem String eine Liste; `PAKET.md` beschreibt beide Felder.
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
* 2026-12-04: `tools/zitate.py` prüft bisher nur Normtexte (NOR…, L??…). Zitate aus Urteilen und
  Rechtssätzen (RS…, ECLI) ergeben Fehlalarme. Diese Dokumente sollten ebenfalls geholt und
  zwischengespeichert werden.
* 2026-12-04: Beim ersten Lauf über die vorhandenen Dateien wurde ein Zitat in
  `FSG/Mindestalter.lean` (§ 19 Abs 1 FSG) nicht im RIS-Text gefunden. Wahrscheinlich ist es eine
  ältere Fassung; das ist zu prüfen.
* 2026-12-04: Der Absatz über die Fälle auf der Startseite (`site/start.md`) wächst mit jedem Fall.
  Bei vielen Paketen sollten dort nur noch Karten stehen, die aus `Faelle/` erzeugt werden.
* 2026-12-04: Mehrere `lake build` laufen gleichzeitig im selben Verzeichnis. Das geht, solange jeder
  nur eigene Module baut und die gemeinsamen Abhängigkeiten schon gebaut sind. Bei seltsamen
  Build-Fehlern zuerst daran denken.
