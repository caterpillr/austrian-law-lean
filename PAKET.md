# Anleitung für ein Arbeitspaket (Subagent)

Du formalisierst **ein** Arbeitspaket aus `PLAN.md` (Abschnitt „Reihenfolge und Langfrist-Plan“) in
Lean 4. Welches Paket, welche Fall- oder Prüfungsnummer und welche Verzeichnisse dir gehören, steht in
deinem Auftrag. Mehrere Agenten arbeiten **gleichzeitig im selben Verzeichnis** an verschiedenen
Paketen. Lies diese Datei ganz, bevor du anfängst.

## Ziel: Breite vor Tiefe

Harald hat am 4. 12. 2026 entschieden: Zuerst in die Breite gehen, dann in die Tiefe. Ein Paket soll
die Kernbestimmungen eines Themas abdecken (typisch 15 bis 40 Bestimmungen), einfach und ehrlich
modelliert. Prüfen im Detail werden später Fachleute und weitere Reviews. Das heißt:

* Lieber jede gelistete Bestimmung schlicht modellieren als eine einzige perfekt.
* Was schwierig ist (Ermessen, unbestimmte Begriffe, Sonderfälle, Übergangsrecht), wird Parameter
  oder steht unter „Nicht modelliert“. Nichts erfinden.
* Ist ein Beweis zu schwer, wähle einen schwächeren, aber wahren Satz. Nie `sorry`.
* Was nicht in den Auftrag passt, kommt als offener Punkt in die Übergabedatei.

Nicht verhandelbar bleiben: wörtliche Zitate aus dem RIS, ehrliche Ergebnistypen, Nicht-Leerheit und
die Fragen.

## Pflichtlektüre (in dieser Reihenfolge)

1. `AGENTS.md`, Abschnitt 3 „Verbindliche Arbeitsweise“ (Modellierungsregeln, Lean-Kniffe).
   Abschnitt 3.3/3.4 (Gate, Commit, Push) gelten für dich **nicht**; dafür gilt diese Datei.
2. `PLAN.md`: „Wann ein Modul fertig ist“, „Grundsätze der Modellierung“ und dein Arbeitspaket.
3. Zwei Vorbilder, ganz: `AustrianLawLean/FSG/Vormerksystem.lean` (Modul) und
   `AustrianLawLean/Faelle/Verkehrskontrolle.lean` (Fall). Für Prüfungen zusätzlich
   `AustrianLawLean/Pruefungen/Arbeitsvertrag.lean`. Für Fragen die Abschnitte „Arbeitsrecht“ und
   „Straßenverkehr“ in `AustrianLawLean/Fragen.lean`.

## Was du lieferst

1. **Module** `AustrianLawLean/<Gesetz>/<Thema>.lean` (ein Verzeichnis pro Gesetzeskürzel, ohne
   Umlaute, etwa `GBG`, `GrEStG`, `SchUG`). Jede Datei beginnt mit einem Kopf `/-! … -/`:
   * `# Titel`, dann die zitierten Bestimmungen **wörtlich** in „…“ mit Quelle: RIS, Fassung vom
     4. Dezember 2026 (oder dem Datum, das du abfragst), CC BY 4.0, und der Dokumentnummer
     (`NOR…`) jeder zitierten Bestimmung. Lange Bestimmungen dürfen mit „[…]“ gekürzt werden.
   * `## Rechtsprechung` (falls vorhanden): RS-Nummer oder ECLI, nur was im Wortlaut steht; alles
     Weitergehende als **Analogie**, **Lehre** oder **Anwendung** kennzeichnen.
     Für die Kernbestimmung jeder Datei (die, an der die Befunde hängen) einmal `ris.py judikatur`
     beim zuständigen Gericht abfragen (Steuer, Sozialversicherung, Verwaltung: `Vwgh`; Zivilrecht:
     `Justiz`). Passt kein Rechtssatz, dasselbe mit `--entscheidungstexte`: Ohne diese Option sucht das RIS bei
     `Justiz`, `Vfgh` und `Vwgh` nur in den Rechtssätzen. „Keine Rechtsprechung“ nur nach beiden Abfragen,
     mit Angabe, was abgefragt und worin gesucht wurde (Rechtssätze, Entscheidungstexte).
     Was nicht abgefragt ist (anderes Gericht, Treffer jenseits der ersten zehn), heißt „nicht abgefragt“, nie „keine“; null
     Treffer heißen nur, dass unter dieser Abfrage nichts verzeichnet ist.
   * `## Befunde`: was die Formalisierung zeigt (mit Satznamen in Backticks).
   * `## Nicht modelliert`: ehrliche Liste.
   * Letzte Zeile des Kopfs: `Keine Rechtsauskunft. Siehe README.`
   * Danach `namespace AustrianLawLean.<Gesetz>.<Thema>` (oder wie in den Vorbildern).
   * Jede Definition nennt im Docstring Paragraph, Absatz, Ziffer, die sie umsetzt.
2. **Mindestens ein nicht-trivialer Satz pro Modul** (Monotonie, Grenzen, Vorrang, „nie beide“,
   Vergleich zweier Fassungen …), nicht bloß ein ausgerechnetes Beispiel.
3. **Nicht-Leerheit (Pflicht):**
   * Zu jedem Hauptsatz mit Annahmen ein konkretes Beispiel, das alle Annahmen erfüllt
     (`example` oder benannter Satz), damit der Satz nicht leer gilt.
   * Jede Entscheidungsfunktion (Bool, Aufzählung, `Option`) erreicht in Beispielen jeden ihrer
     wesentlichen Ausgänge, mindestens `true` und `false` bzw. jeden Konstruktor.
   * **Grenzen beidseitig absichern (seit 9. 12. 2026):** Zu jeder Schwelle, Frist und Altersgrenze im
     Modell gibt es einen Satz für den letzten Wert, der noch passt, und einen für den ersten, der nicht
     mehr passt, beide genau an der Grenze. Dann fällt eine um eins verschobene Grenze und ein falscher
     Vergleich (`<` statt `≤`) beim Bauen auf. Nachbarwert ist die kleinste Einheit des Modells: ein
     Cent, ein Tag, ein Monat, der Tag vor dem Geburtstag.
     ```lean
     /-- § 7 Abs 1: Frist von 14 Tagen, am 14. Tag noch rechtzeitig, am 15. nicht mehr. -/
     theorem frist_grenze : rechtzeitig 14 = true ∧ rechtzeitig 15 = false := by decide
     ```
     Geht ein Betrag oder Satz nicht in eine Schwelle, sondern in eine Formel ein, sichert ihn ein
     Rechenbeispiel mit exaktem Ergebnis ab, bei dem der Wert das Ergebnis tatsächlich bestimmt (nicht
     durch eine Deckelung, ein Minimum oder eine Rundung verdeckt). Beispiele in Fragen und Fällen zählen
     nur, wenn sie genau auf der Grenze liegen. Hintergrund: `site/verwandte.md`, „Was wir übersehen“,
     Punkt 4.
4. **Fragen (Pflicht):** eine Datei `AustrianLawLean/Fragen/<Thema>.lean` mit 3 bis 6
   Alltagsfragen. Aufbau:
   ```lean
   import AustrianLawLean.<Gesetz>.<Thema>

   /-!
   # Fragen: <Thema>

   Beispielfragen an die Module von AP <n>. Die Antworten gelten im Modell (siehe Dateikopf der
   Module). Keine Rechtsauskunft. Siehe README.
   -/

   namespace AustrianLawLean.Fragen.<Thema>

   /-! ## <Thema für die Webseite> -/

   open <Gesetz>.<Thema> in
   /-- **Frage:** <konkret, alltagsnah, mit Zahlen>
       **Antwort:** Ja, … / Nein, … (eine Antwort beginnt mit „Ja“ oder „Nein“, sonst ist sie „offen“) -/
   theorem frage_name : … := by decide

   end AustrianLawLean.Fragen.<Thema>
   ```
   Zwischen zwei Fragen genau eine Leerzeile, innerhalb einer Frage keine Leerzeile. Im Docstring
   nur Fließtext, keine Aufzählungen. `**fett**` und `*kursiv*` gehen.
5. **Fall oder Prüfung**, wenn dein Auftrag einen nennt: `AustrianLawLean/Faelle/<Name>.lean` mit
   `# Fall <Nr>: <Titel>`, `## Sachverhalt`, `## Was der Fall zeigt`, `## Verwendete Normen`,
   `## Nicht modelliert`; bzw. `AustrianLawLean/Pruefungen/<Name>.lean` mit `# Prüfung <Nr>: …`
   (Musterdokument, Vollständigkeit, Rechtskonformität, Gegenbeispiele). Fälle sind nach Themen
   nummeriert: `Fall N.M` mit der Themengruppe `N` aus `FALL_GRUPPEN` in `site/build.py` und der
   nächsten freien Nummer `M` darin; im Text auf andere Fälle ebenso verweisen („siehe Fall 6.3“).
   **Keine Namen echter Privatpersonen** (AGENTS.md 4.12), auch nicht aus Quellen: Rollen (Mieterin,
   Dienstgeber) oder Person A, Person B bzw. Kläger 1, Kläger 2.
6. **Übergabedatei** `paket/AP<nn>.json` (siehe unten). Gemeint ist in dieser Datei immer diese Paketdatei für den
   Hauptagenten; das frühere Verzeichnis `uebergaben/` für Pakete in eigenen Branches gibt es nicht mehr.

## Regeln für paralleles Arbeiten

* Lege nur **neue** Dateien an: deine Module, deine Fragen-Datei, deinen Fall bzw. deine Prüfung,
  deine Übergabedatei. Ändere **keine** bestehende Datei: nicht `AustrianLawLean.lean` und `site/module.md` (beide
  erzeugt), nicht `AustrianLawLean/Fragen.lean`, `stand/`, `README.md`, `PLAN.md`, `AGENTS.md`, `site/`,
  `tools/`, und keine Module anderer Pakete. Brauchst du dort eine Änderung, beschreibe sie in der
  Übergabedatei unter `hinweise`. Bestehende Module importieren darfst du.
* Keine git-Befehle, die etwas verändern (kein `commit`, `add`, `stash`, `checkout`, `reset`).
  Der Hauptagent integriert, prüft und committet.
* Baue nur deine eigenen Module, nie die ganze Bibliothek (andere Agenten haben halbfertige Dateien):
  ```sh
  source ~/scratch/lean/env.sh
  tools/begrenzt.sh lake build AustrianLawLean.GBG.Eintragung AustrianLawLean.Fragen.Grundbuch --wfail
  ```
  Lean nur über `tools/begrenzt.sh` starten (Speichergrenze), Testdateien mit
  `tools/begrenzt.sh lake env lean -M 2048 <Datei>`. Kein `decide` über große Fallzahlen, kein
  `omega` mit vielen Divisionen (siehe AGENTS.md, Abschnitt „Bekannte Lean-4-Kniffe“, Speicher).
* Prüfe deine Zitate: `python3 tools/zitate.py <deine .lean-Dateien>`. Jede Meldung prüfen: Entweder
  das Zitat korrigieren oder (bei Umschreibungen, Urteilszitaten) bewusst belassen.
* Prüfe auf Verbotenes: `grep -nE "sorry|axiom|native_decide|#exit|debug\.|implemented_by" <Dateien>`
  muss leer sein.
* Temporäre Dateien nicht ins Repo, sondern nach `/tmp/claude-1000/…/scratchpad` oder ein
  eigenes Verzeichnis unter `paket/tmp-AP<nn>/` (wird nicht committet).

## RIS

* `python3 tools/ris.py "<Titel>" § <Nr>` liefert Wortlaut und Dokumentnummer (Zeile
  `== Titel § Nr (NOR…)`); `python3 tools/ris.py gesetz "<Titel>"` listet die geltenden
  Bestimmungen eines Gesetzes; `python3 tools/ris.py judikatur "<Kurz> §<Nr>" --gericht Justiz`
  (bzw. `Vwgh`, `Vfgh`) sucht Rechtssätze; `--land Wien` für Landesrecht.
* **Sparsam:** ein Aufruf pro Bestimmung, ein `gesetz`-Aufruf pro Gesetz, wenige Judikatur-Abfragen.
  Kein `ris.py stand` (macht der Hauptagent), keine Schleifen über viele Paragraphen ohne Pause.
* Die Paragraphenliste im PLAN ist eine Kandidatenliste aus dem Gedächtnis. Was im RIS anders
  nummeriert ist, nicht gilt oder eine angekündigte neue Fassung hat, richtest du nach dem RIS und
  meldest es in der Übergabe. Künftige Fassungen: `--datum` mit einem Datum nach dem Inkrafttreten.
* **Richtlinien und Erlässe:** Zitierte Verwaltungsrichtlinien (z. B. `EStR 2000 Rz …`) werden über
  `python3 tools/richtlinien.py rz "<Kürzel>" <Nr>` aus der Quelle abgerufen (nie aus dem Gedächtnis),
  im Dateikopf als Verwaltungspraxis ohne Bindungswirkung für Gerichte gekennzeichnet und mit Fassung
  und Abrufdatum in `hinweise` für das Register (`quellen/richtlinien/<gruppe>.json`) übergeben
  (`verify/check_sources.sh` verlangt den Registereintrag; `tools/zitate.py` prüft Zitate auch gegen
  das Register).

## Übergabedatei `paket/AP<nn>.json` (Paketdatei, nicht `uebergaben/`)

```json
{
  "ap": 7,
  "titel": "Immobilienkauf, Grundbuch & Nebenkosten",
  "normen": [
    {"kurz": "GBG 1955", "gesetzesnummer": "10001941", "art": "§", "nummer": "32",
     "dokumentnummer": "NOR…", "dateien": ["AustrianLawLean/GBG/Eintragung.lean"]}
  ],
  "judikatur": [
    {"norm": "GBG 1955 §32", "gericht": "Justiz", "dateien": ["AustrianLawLean/GBG/Eintragung.lean"]}
  ],
  "befund": "**Kurzer Titel.** Ein bis zwei Sätze für die Startseite: der interessanteste Befund des Pakets, verständlich formuliert.",
  "commit": "Commit-Nachricht auf Deutsch: erste Zeile ≤ 72 Zeichen, Leerzeile, dann was formalisiert ist und welche Befunde.",
  "offen": "Was vom Paket offen bleibt (für PLAN.md).",
  "hinweise": "Nötige Änderungen an fremden Dateien, Zweifel, Auffälligkeiten im RIS."
}
```

* `normen`: **jede** Dokumentnummer, die in deinen Dateien vorkommt, genau ein Eintrag. `kurz` ist
  die Abkürzung aus dem RIS (Feld `Abkuerzung`, z. B. „GBG“; steht schon ein Eintrag desselben
  Gesetzes in `stand/`, nimm dessen `kurz`), `gesetzesnummer` aus dem RIS, für Landesrecht
  zusätzlich `"land": "Wien"`. Optional `"notiz"` (etwa „nur Abs 2 zitiert“), `"bekannt"` (Liste der
  Dokumentnummern schon kundgemachter künftiger Fassungen) und `"historisch"` (Liste der
  Dokumentnummern älterer Fassungen, die du zum Vergleich zitierst). Eine Norm steht nur einmal in
  `normen`, mit der geltenden Fassung als `dokumentnummer`.
* `judikatur`: je Norm, zu der du Rechtsprechung zitierst, ein Eintrag (Gericht `Justiz`, `Vwgh`,
  `Vfgh`).
* Die Zeile für die Tabelle der Module (`site/module.md`) steht nicht in der Übergabedatei, sondern in deinem Modul,
  direkt unter dem Modulkopf: ``-- Modultabelle: §§ 4, 8, 9, 26, 31, 32 GBG, OGH RS… | `satz_a`, `satz_b` `` (Spalte
  „Bestimmungen“, ` | `, Spalte „Beispiele für Sätze“), eine je Modul, Fall oder Prüfung (Fragen-Dateien brauchen
  keine). `AustrianLawLean.lean` und `site/module.md` erzeugt der Hauptagent daraus (`tools/module_erzeugen.py`).
  Ein altes Feld `readme` übernimmt `tools/integrieren.py` noch in die Köpfe.

## Lean-Hinweise

* Lean-4-Core ohne Mathlib. Geld in Cent als `Nat`/`Int`, Promille, Prozente und Brüche ganzzahlig
  (Kreuzmultiplikation), wie in den vorhandenen Modulen.
* `decide` über viele Bool-Variablen braucht oft `set_option synthInstance.maxSize 1024 in` **vor**
  dem Docstring. Wird `decide` zu langsam, Hilfsfunktion über wenige Bools abstrahieren oder `cases`
  + `simp` + `omega`.
* `omega` sieht nicht in `decide (a ≤ b) = true`: vorher `of_decide_eq_true` anwenden oder mit
  `simp` umformen.
* Niemals `-/` in einem Kommentar oder Docstring (etwa „EU-/EWR-“), es beendet den Kommentar.
* Deutsche Bezeichner ohne Umlaute (`ae`, `oe`, `ue`, `ss`).

## Häufige Fehler aus früheren Paketen

* **Satz und Docstring sagen Verschiedenes.** Ein grüner Beweis sichert nur die Lean-Aussage. Lies
  jede Ungleichung in Worten nach („aufgeteilt ≤ ganz“ heißt „Aufteilen ist nie teurer“) und prüfe sie
  mit einem Zahlenbeispiel in beide Richtungen. Rundung (`/`) wirkt oft anders, als man denkt.
* **Alltagswort statt Fachbegriff.** „Schuljahr“ und „Unterrichtsjahr“ liegen zwei Monate auseinander.
  Fragen und Befunde verwenden die Begriffe des Gesetzes.
* **Befund übertreibt.** Der `befund` für die Startseite darf nur sagen, was ein Satz beweist; die
  Bedingungen (etwa „nur mit Dreiviertelmehrheit im Vertrag“) gehören hinein.
* **„Lesart“ ohne Rechtsprechung.** Wer etwas als Lesart markiert, fragt zuerst `ris.py judikatur` ab
  (ohne passenden Rechtssatz auch mit `--entscheidungstexte`) und gibt im Kopf an, worin gesucht wurde;
  oft hat der VwGH oder OGH die Frage schon entschieden.
* **Lesart im Code entschieden.** Wo der Text oder die Rechtsprechung offen ist, gibt das Modell `.offen` oder
  „nicht geregelt“, oder die Lesart wird eine Eingabe (Voreinstellung `.offen`); nie still eine Seite wählen
  (AGENTS.md 3.2, „Offene Lesarten nicht im Code entscheiden“).
* **Frist von Hand gerechnet.** Fristenden nur über `Grundlagen/Fristende.lean` und die vorhandenen Bausteine mit
  Kalender; ein Beispiel mit Fristende auf einem Feiertag (etwa 8. Dezember) gehört dazu.
* **Selbst hochgerechnete Beträge.** Einen valorisierten Betrag (Grenze mal Aufwertungszahl) nicht
  ableiten, sondern in der Kundmachung des Jahres suchen; fehlt er dort, ist die Aufwertung vielleicht
  ausgesetzt (AP 17: Geringfügigkeitsgrenze 2026). Gesetzesnummern nie aus dem Gedächtnis, sondern mit
  `ris.py gesetz` bestätigen (AP 16: VwGVG).

Aus den Reviews der Steuer- und Abgabenmodule (Ring 11) kamen sechs Fehlerklassen, die immer wieder auftraten
(technischer Bericht, Abschnitt „Reviews und Issues“). Sie gelten für alle Pakete:

* **Rundung.** Jeden Betrag für sich runden und dann abziehen ist nicht dasselbe wie die Differenz runden.
  Die Norm, die rundet, steht beim Rundungsschritt; die Richtung eines halben Cents prüfst du an einem Beispiel.
  Sagt das Gesetz nichts zur Richtung, ist die gewählte Richtung eine gekennzeichnete Lesart (NoVA: Abrunden gegen § 204 BAO).
* **Voreinstellung `true`.** Ein Feld mit Voreinstellung darf nie aus „nicht angegeben“ eine Befreiung, Erlaubnis
  oder Zulässigkeit machen. Im Zweifel keine Voreinstellung oder die strengere.
* **„Nicht gefunden“ ist nicht „gibt es nicht“.** Ergibt die Suche im RIS keinen Satz, keine Verordnung oder
  Entscheidung, sagt das Modell „nicht gefunden“ (eigener Konstruktor oder `none`), nie „gibt es nicht“ und nie
  einen hochgerechneten Wert. Umgekehrt: Bevor du „nicht gelesen“ schreibst, suche im Volltext (auch im
  Landesgesetzblatt); null Treffer sind dann ein Befund „nicht gefunden“ mit der Suche als Beleg.
* **Grundbetrag und geltender Wert.** Ein Betrag, den eine Verordnung oder Kundmachung anpasst, steht zweimal im
  Modell: als Grundbetrag des Gesetzes und als geltender Wert mit seiner Fundstelle. Der geltende Wert stammt aus
  der Kundmachung, nie aus einer eigenen Rechnung.
* **Stichtag eines Betrags.** Jeder Betrag gilt ab einem Tag. Prüfe im RIS die Fassungen: Der Betrag von heute
  darf nicht auf frühere Stichtage durchschlagen.
* **Sätze, die nur eine Definition entfalten** (`rfl`, oder sie folgen unmittelbar aus einer `def`), heißen im
  Docstring *ausgewiesen*, damit niemand sie für einen Befund über das Recht hält.
  Sie stehen nicht als Schlüsselsatz in der Modultabelle und nicht im Befund.

Aus den Reviews der Pakete vom 14. bis 16. Dezember 2026 (ABGB, StGB, ZPO, UGB, AVG, B-VG, EStG, AlVG, KBGG, BPGG, MRG,
KSchG) kamen weitere Fehlerklassen, die in vielen Paketen wiederkehrten. Die Regeln dazu stehen in `AGENTS.md`, Abschnitt 3.2;
hier die Liste zum Durchsehen vor dem Abgeben:

* **Umkehrschluss.** Sagt der Text nichts, ist das Ergebnis `none`, `.offen` oder „nicht geregelt“, nie `false` oder `.nein`
  (auch nicht die Ersatzzahl 0 für „nicht angegeben“). Ein Rechtssatz mit hinreichendem Grund ist kein Umkehrschluss.
* **Bedingungswörter falsch gelesen.** „nur … wenn“ ist notwendig (erfüllt heißt noch nicht „ja“), „kann“ und „insbesondere“
  sind keine Pflicht, „höchstens“ ist eine Grenze und keine feste Dauer, ein Verbot erlaubt nicht das Gegenteil.
* **Bezug und Quantor.** Worauf bezieht sich „ein Viertel seiner Mitglieder“, „je Kind“, „wenn und soweit“? Bezugsgrößen
  (Mitgliederzahl, Zahl der Kinder) sind Eingaben, nie feste Zahlen; ist der Bezug unklar, ist es eine offene Lesart.
* **Voraussetzung oder Deckel vergessen.** Jede Voraussetzung der Stelle ist Eingabe oder ausgewiesene Annahme; das Ergebnis trägt
  Deckel, Mindestbetrag und Ausnahme derselben Stelle. Eine Verweisnorm („gilt entsprechend“) übernimmt die Voraussetzungen
  der Zielnorm. Eine Wertung je Merkmal, keine Sammelwertung.
* **Scheinparameter.** Ein Parameter ohne Wirkung (`let _ := p`), eine Konstante oder Identität sind kein Modell; „unerheblich“
  beweist ein Satz `f … true = f … false`. Ein Satz, der nur aus anderen folgt, braucht trotzdem seinen eigenen Beweis.
* **Einheit zu grob.** Alter, Dauer und Abstände in Tagen oder Monaten, nicht in ganzen Jahren; sonst fehlt der Grenzfall
  (16 Jahre 11 Monate).
* **Fristrahmen und Fristbeginn.** Welches Verfahrensrecht verschiebt das Fristende (AVG, ZPO, ASVG, ABGB)? Rückwärts-, Höchst- und
  Verjährungsfristen nicht still verschieben; maßgeblicher Tag nach dem Text (Zahlungstermin, nicht Vertragstag); „verlängert
  sich“ verkürzt nie; die Zählweise (Jahrestag, Monatsende) ist eine Annahme.
* **`@nicht-modelliert` trägt nicht.** Eine Rechenregel mit Zahlen, Frist oder Ausnahme ist modellierbar; `@key` nur an einer Stelle,
  die der Code abbildet, und für jeden Satz der Stelle.
* **Rechtssatz passt nicht auf die Fassung.** Er erging zu einer früheren Gliederung, nennt einen Absatz, den es nicht mehr gibt,
  stammt von einem Gericht zweiter Instanz (`RW…`, `RL…`, `RG…`) oder ist ein Leitsatz; was darüber hinausgeht, ist **Analogie**.
* **Materialien nicht gelesen.** Zitate und Inhaltsangaben aus ErläutRV oder Ausschussbericht nur nach dem Volltext, mit BlgNR,
  Gesetzgebungsperiode und „Zu § …“; sonst „Materialien nicht gelesen“. „Die Materialien sagen nichts“ braucht den Volltext.
* **Zitatform.** „…“ nur für Normwortlaut, »…« für wörtliche Rechtsprechung hinter RS-Nummer oder ECLI, ‚…‘ für alles andere
  (Materialien, Überschriften, eigene Wörter).
* **Name sagt mehr als der Beweis.** `…_gdw` für eine Implikation, „nie“ ohne Allquantor, „zulässig“ bei teilweise geprüften
  Voraussetzungen, `rueckwirkung` für ein `ja`, das „keine Rückwirkung“ heißt. Ebenso Befundtitel und Fragen („immer“, „auch wenn“)
  über einem einzelnen Zahlenbeispiel; dort steht „im Modell“ oder „zum Beispiel“, oder der Allsatz wird bewiesen.
* **Neue Eingabe nicht verbunden.** Eine neue Eingabe oder Ausnahme muss in jede Funktion, jeden Satz und jede Frage ankommen, die davon
  abhängen. Je Ausnahme drei Sätze: sie greift, sie greift nicht außerhalb ihres Gegenstands (Halten, nicht Parken), und
  `offen` bleibt `offen`. Ein Satz, der ohne die Ausnahme „verboten“ behauptet, bekommt die Voraussetzung, das Ergebnis bleibt.
* **Lesart oder Annahme als Gesetz ausgegeben.** Wo das Ergebnis zuerst gelesen wird (Docstring, Befund, Frage), steht die Lesart
  dabei, nicht erst weiter unten, und eine Lesart heißt nicht „Wortlautlesart“, wenn der Text offen ist.
* **Parameter in Code-Schrift in Prosa.** In Spannungs-, Befund- und Rechtsprechungstexten Parameter und Felder als Text schreiben
  oder mit dem vollen Namen der Deklaration; sonst wertet der Links-Check sie als API-Namen.
* **Mutationstest ohne Beleg.** Jeder Überlebende des Mutationstests (`tools/mutiere.py`) ist erklärt (gleichwertig,
  gewollt wirkungslos mit Satz) oder durch einen Satz getötet; das Ergebnis steht im Modul, nicht nur in einer Datei außerhalb des Repos.

## Abschlussbericht an den Hauptagenten

Höchstens 15 Zeilen: angelegte Dateien, Zahl der Bestimmungen, wichtigste Sätze, Befunde, Ergebnis
von Build, Zitatprüfung und Verbots-Grep, offene Punkte und Zweifel. Keine Dateiinhalte zitieren.
