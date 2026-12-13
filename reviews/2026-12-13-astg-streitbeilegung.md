# Semantische Prüfung: Alternative-Streitbeilegung-Gesetz (AStG)

Geprüfte Dateien:
- `AustrianLawLean/AStG/Anwendungsbereich.lean` (§§ 1, 4 AStG)
- `AustrianLawLean/AStG/Verfahren.lean` (§§ 6, 8, 12, 14, 18 AStG; § 902 ABGB)
- `AustrianLawLean/AStG/Informationspflicht.lean` (§§ 19, 29 AStG)
- `AustrianLawLean/Fragen/Streitbeilegung.lean`
- `AustrianLawLean/Faelle/Verbraucherschlichtung.lean`

Quellenabgleich gegen `sources/NOR12018626.txt`, `NOR40173782.txt`, `NOR40173785.txt`, `NOR40173787.txt`, `NOR40173793.txt`, `NOR40173795.txt`, `NOR40173799.txt`, `NOR40173800.txt`, `NOR40173810.txt`, `NOR40202322.txt`, `NOR40202323.txt`.

## Kurzbefund zu den Prüfschwerpunkten

- **Zitate und Gesetzesstände:** Alle wörtlichen Zitate (§§ 1, 4, 6, 8 Abs 2, 12 Abs 2 und 7, 14, 18, 19, 29 AStG sowie § 902 Abs 1 ABGB), NOR-Nummern und Inkrafttretensdaten (einschließlich § 31 Abs 1 und 2 AStG) stimmen wortgleich mit den Quellen überein.
- **Zahlen, Grenzen und Kalenderrechnung:** 90 Tage (§ 14 Abs 1, inkl. 90. Tag: `≤`), 21 Tage (§ 6 Abs 7), mindestens zwölf Monate (§ 6 Abs 6 Z 4: `12 ≤ monate`, Einreichung bis einschließlich Endtag nicht ablehnbar: `<`), Löschzeitraum drei Monate nach Ablauf von drei Jahren (§ 8 Abs 2, Beginn am Folgetag, Ende inkl.) und 750 Euro (§ 29: `≤ 75000` Cent) sind korrekt modelliert. Die Kalender- und Wochentagsrechnungen (4. Jänner 2027 + 90 Tage = Sonntag, 4. April 2027; 1. Februar 2027 + 90 Tage = Sonntag, 2. Mai 2027; 4. Jänner 2027 + 21 Tage = Montag, 25. Jänner 2027; Klemmregel am 29. Februar 2028) stimmen. Bei der Dreiwochenfrist (§ 6 Abs 7) fehlt jedoch die beidseitige Randfallabsicherung (siehe Klasse 4).
- **Markierte Lesarten:** Die als Lesarten ausgewiesenen Festlegungen — Fristrechnung nach § 902 ABGB ohne Feiertagsverschiebung, alle Merkmale des § 1 Abs 1 als Voraussetzungen, § 19 Abs 3 unabhängig von Abs 1, Auffangstelle (§ 4 Abs 2) exklusiv — sind juristisch vertretbar und transparent gekennzeichnet. Bei § 19 Abs 2 weicht der Code jedoch von Gesetzestext und eigener Lesart ab (siehe Klasse 2).
- **Ergebnistypen:** Durchgehend ehrlich modelliert (`Ergebnis.voraussetzungFehlt`/`ausgenommen` heißt nicht „erlaubt“, `Ergebnislage.verlaengerungOhneGrenze` fingiert keine Rechtzeitigkeit bei unbegrenzter Verlängerung, `Loeschlage.nochNichtFaellig` lässt vorzeitige Löschung offen, `verstossW = .nein` klammert Verschulden und Verfolgung aus).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `verstossW` prüft `darstellungKlar` (§ 19 Abs 2) auch ohne Website und ohne AGB

- **Datei / Ort:** `AustrianLawLean/AStG/Informationspflicht.lean`, Zeilen 111–117 (`verstossW`), Zeilen 148–151 (`verstoss_offen_gdw`), Zeilen 47–50 (`## Befunde`).
- **Behauptung im Gesetzestext und in der eigenen Lesart:** § 19 Abs 2 AStG (`NOR40173800`) lautet: „Die in Abs. 1 genannten Informationen hat der Unternehmer, **sofern vorhanden**, auf seiner Website und **gegebenenfalls** in den allgemeinen Geschäftsbedingungen in klarer, verständlicher und leicht zugänglicher Weise anzuführen.“ Entsprechend beziehen die Lesart (Zeilen 29–31) und `festerVerstoss` (Zeile 104: `(l.hatWebsite && !l.aufWebsite) || (l.hatAgb && !l.inAgb)`) Abs 2 ausdrücklich auf das Vorhandensein einer Website oder allgemeiner Geschäftsbedingungen.
- **Tatsächliche Aussage im Lean-Code:** In `verstossW` (Zeile 117) wird der Darstellungs-Zweig allein an `l.eingebunden` geknüpft:
  ```lean
  (if l.eingebunden then nicht l.darstellungKlar else .nein)
  ```
  Die Bedingung `l.hatWebsite || l.hatAgb` fehlt. Dasselbe setzt sich in `verstoss_offen_gdw` (Zeilen 150–151) und im Befund (Zeilen 47–50) fort.
- **Konkretes Gegenbeispiel:** Ein nach § 19 Abs 1 eingebundener Unternehmer **ohne** Website und **ohne** AGB, der Abs 1 erfüllt hat und keinen ungelösten Streitfall hat:
  ```lean
  { anwendung := .anwendbar, eingebunden := true, stelleMitWebsiteAngegeben := true,
    hatWebsite := false, aufWebsite := false, hatAgb := false, inAgb := false,
    darstellungKlar := .nein, keineEinigung := false, hinweisInForm := false,
    teilnahmeAngegeben := false, falscheAngaben := false }
  ```
  Hier gilt `festerVerstoss l = false`, dennoch liefert `verstossW l = .ja` (Tatbestand der Verwaltungsübertretung nach § 29 AStG erfüllt), obwohl § 19 Abs 2 mangels Website und AGB gar nicht greift. Mit der Voreinstellung `darstellungKlar := .offen` liefert `verstossW l = .offen` statt `.nein`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `zustaendige_genau_eine` beweist nicht „genau eine zuständige Stelle“

- **Datei / Ort:** `AustrianLawLean/AStG/Anwendungsbereich.lean`, Zeilen 62–63 (`## Befunde`), Zeilen 286–293 (`zustaendige_genau_eine`).
- **Behauptung in Docstring und Befund:** „Zu jeder Beschwerde gibt es genau eine zuständige Stelle; fällt sie in die Zuständigkeit einer Fachstelle, ist es diese“ bzw. „jede Beschwerde hat genau eine zuständige Stelle (`zustaendige_genau_eine`)“.
- **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem zustaendige_genau_eine (f : Option Stelle) :
      (∀ s, f = some s → s ≠ .verbrauchergeschaefte → zustaendige f = s) ∧
        (f = none → zustaendige f = .verbrauchergeschaefte)
  ```
  Der Satz beweist keine Existenz und Eindeutigkeit (`∃!`) über Zuständigkeiten. Dass genau eine Stelle herauskommt, ist schlicht eine nicht bewiesene Modellannahme des Typs `zustaendige : Option Stelle → Stelle` (die bereits voraussetzt, dass höchstens eine Fachstelle der Z 1 bis 7 zuständig ist). Der Satz entfaltet lediglich zwei Zweige der Definition `zustaendige` (und lässt `f = some .verbrauchergeschaefte` aus), ohne diese reine Definitionsentfaltung im Docstring auszuweisen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Fehlende beidseitige Randfallabsicherung der Dreiwochenfrist (§ 6 Abs 7 AStG)

- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Zeilen 238–249 (`verstaendigungsfristEnde`), Zeilen 348–350 (`verstaendigung_beispiel`).
- **Befund:** Für die Frist von drei Wochen (21 Tagen) nach § 6 Abs 7 AStG prüft `verstaendigung_beispiel` nur das Enddatum (`verstaendigungsfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 25⟩`). Eine beidseitige Absicherung der Fristgrenze (letzter noch rechtzeitiger Tag und erster nicht mehr rechtzeitiger Tag) fehlt — anders als bei § 14 Abs 1 (90 Tage), § 6 Abs 6 Z 4 (12 Monate), § 8 Abs 2 (Löschzeitraum) und § 29 (750 Euro).
- **Vorschlag:** Ergänzung um ein Rechtzeitigkeits-Prädikat und einen beidseitigen Grenzsatz:
  ```lean
  def verstaendigungRechtzeitig (vollstaendig verstaendigt : Datum) : Bool :=
    Datum.toTag verstaendigt ≤ Datum.toTag (verstaendigungsfristEnde vollstaendig)

  theorem verstaendigung_grenze :
      verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = true ∧
      verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = false := by decide +kernel
  ```

### 4.2 `verbraucher_stets_frei` entfaltet nur die Definition, ohne dies im Docstring auszuweisen

- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Zeilen 292–293 (`verbraucher_stets_frei`).
- **Behauptung im Docstring:** `**Satz (der Verbraucher ist nie verpflichtet):** Für den Verbraucher ist die Teilnahme in jedem Fall frei.`
- **Tatsächliche Aussage im Lean-Code:** `theorem verbraucher_stets_frei (a : Bool) : teilnahmeFrei .verbraucher a = true := rfl`. Der Satz ist eine bloße Definitionsentfaltung per `rfl` und müsste im Docstring ausdrücklich als solche ausgewiesen sein.

### 4.3 `feststehend_schlaegt_offen` schließt `.anwendbar` im Satztyp nicht explizit aus

- **Datei / Ort:** `AustrianLawLean/AStG/Anwendungsbereich.lean`, Zeilen 56–58 (`## Befunde`), Zeilen 172–176 (`feststehend_schlaegt_offen`).
- **Behauptung im Befund:** „Fehlt eine Voraussetzung des Abs 1 oder steht eine Ausnahme der Z 1, 2 oder 4 fest, ist das Ergebnis unabhängig von der Wertung zu Z 3 (`Ergebnis.voraussetzungFehlt` bzw. `Ergebnis.ausgenommen`), nie `Ergebnis.offen`.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz beweist `pruefen { s with … := w } = pruefen { s with … := .nein } ∧ pruefen { s with … := w } ≠ .offen`. Dass das Ergebnis tatsächlich `.voraussetzungFehlt` oder `.ausgenommen _` (und nicht `.anwendbar`) ist, wird im Satztyp nicht mitausgesprochen, sondern nur im Befund in Klammern genannt.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 3

## Erledigung

Prüfer: Gemini 4 Neon (medium); die Funde wurden gegen Code und Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| 2.1 Darstellung ohne Website und AGB | Berechtigt. Neues `Informationspflicht.darstellungGefragt` (eingebunden, mit Website oder allgemeinen Geschäftsbedingungen); `verstossW`, `verstoss_offen_gdw`, `verstoss_monoton`, Befund und Docstrings angepasst; neuer Satz `darstellung_nur_mit_website_oder_agb` mit dem Gegenbeispiel des Prüfers. |
| 3.1 `zustaendige_genau_eine` | Berechtigt. Umbenannt in `Anwendungsbereich.zustaendige_faelle`, als Entfaltung der Definition ausgewiesen; die Annahme „höchstens eine Fachstelle“ im Docstring und im Befund genannt. |
| 4.1 Dreiwochenfrist ohne Grenzsatz | Berechtigt. `Verfahren.verstaendigungRechtzeitig` und `verstaendigung_grenze` (25. und 26. Jänner 2027). |
| 4.2 `verbraucher_stets_frei` | Berechtigt. Im Docstring als Entfaltung der Definition ausgewiesen. |
| 4.3 `feststehend_schlaegt_offen` | Berechtigt. Der Satz sagt jetzt auch, dass das Ergebnis `voraussetzungFehlt` oder `ausgenommen` ist. |
