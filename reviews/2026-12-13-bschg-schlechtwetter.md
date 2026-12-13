# Semantische Prüfung: Paket Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG)

Geprüfte Dateien:
- `AustrianLawLean/BSchEG/Anspruch.lean`
- `AustrianLawLean/BSchEG/Hoehe.lean`
- `AustrianLawLean/Fragen/Schlechtwetter.lean`
- `AustrianLawLean/Faelle/Schlechtwetter.lean`
- `site/befunde.md`, `site/module.md`, `stand.json`

Normquellen aus `sources/`: `NOR40279684` (§ 1), `NOR40263567` (§ 2), `NOR40185940` (§ 3), `NOR40279685` (§ 4), `NOR40163642` (§ 5), `NOR40163643` (§ 6), `NOR40053760` (§ 8), `NOR40163644` (§ 10), `NOR40279686` (§ 12).

Hinweis zur Rechtsprechung: Die RIS-Volltexte der zitierten Rechtssätze (`RS0058741`, `RS0052182`, `RS0052174`, `RS0052179`) liegen im Verzeichnis `sources/` nicht vor und konnten daher nicht gegen den RIS-Wortlaut gegengeprüft werden; geprüft wurden die innere Stimmigkeit der Zitate, ihre Umsetzung im Lean-Code und das Verhältnis zum geltenden Gesetzestext.

---

## Kurzbefund zu den Prüfschwerpunkten

1. **Gesetzeswortlaut:** § 1 Abs 1 und 5 (Katalog und Überlassung), § 3 Abs 1 (die Lesart, dass „Dies gilt nicht in Bezug auf Hitze“ nur auf lit b bezogen ist, trägt der Wortlaut zwingend, weil lit a „Hitze“ ausdrücklich einschließt), § 4 Abs 3 (640 Halbstunden, 1. November bis 31. Oktober), § 5 Abs 2 und 4, § 6 Abs 1 (60 vH, Lohnbestandteile), § 8 (30 vH Pauschbetrag), § 10 Abs 1 (`Datum.plusMonate 3` als sauber deklarierte Lesart) und § 12 Abs 2 (14 Promille, Deckel an der Höchstbeitragsgrundlage, hälftige Teilung) sind im Kern korrekt formalisiert. Abweichungen bestehen bei § 2 lit d („bisherige Dauer“ statt Höchstdauer der Beschäftigung), bei § 4 Abs 4 (Ausschluss von § 8 und § 10 Abs 1 für Auslandsbaustellen nicht in `Hoehe.lean` abgebildet) sowie bei der Begründung zu § 2 lit h / Lehrlingen.
2. **Ungleichungen, Grenzen, Einheiten, Zahlenbeispiele:** Alle Ungleichungsrichtungen und Monotonieaussagen stimmen; alle Schwellen sind beidseitig abgesichert; alle Berechnungen in Hundertstelcent (`entschaedigung`, `pauschbetrag`, `erstattung`) und Tausendstelcent (`beitrag`) sowie alle Beispiele in `Fragen/Schlechtwetter.lean` und `Faelle/Schlechtwetter.lean` sind rechnerisch richtig — bis auf einen Umrechnungsfehler um den Faktor 10 im Docstring von `beitrag_beispiele` (40 statt 400 Tausendstelcent).
3. **Ehrliche Ergebnistypen:** `Geltung.nichtImKatalog` und `Geltung.metalltechnik` werden nie als „nein“ ausgegeben (`Geltung.alsWertung` liefert `.offen`); Wertungen (`angestelltentaetigkeit`, `ausbildung`, `schlechtwetter`, `andereArbeitZumutbar`) statt `Bool` und „feststehend schlägt offen“ sind im Code sauber umgesetzt (alle `structure`-Felder sind Pflichtfelder ohne versteckte Defaults). Die Prosa zu `anspruchW` und `betrieb_nicht_im_katalog` beschreibt das Zusammenspiel jedoch stellenweise ungenau.
4. **Rechtsprechung:** `verhinderung` und `vorrang_allgemeiner_ausfall` setzen den zitierten Grundsatz aus `RS0058741` / `RS0052182` folgerichtig um (als eigenständiger Baustein ohne Kopplung an `Lage`/`pruefe`). Die Spannung zwischen `RS0052174` (zur Fassung BGBl. Nr. 219/1975) und dem geltenden § 2 lit h ist im Kern richtig erkannt, aber die Behauptung, das geltende Gesetz treffe für sonstige Lehrlinge „keine Aussage“, überzeichnet die Rechtslage.
5. **Prosa gegen Theoreme:** Mehrfach versprechen Docstrings oder `## Befunde` mehrteilige oder allgemeine Aussagen (Allquantoren), während die zugehörigen Sätze nur einen Teil oder konkrete Einzelfälle per `decide` beweisen (`pruefe_anspruch_ja`, `jahr_wechsel`, `anspruchW_feiertag_nein`, `anspruchW_keinLohnausfall_nein`, `betrieb_nicht_im_katalog`).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Umrechnungsfehler im Docstring: 40 statt 400 Tausendstelcent
- **Datei:** `AustrianLawLean/BSchEG/Hoehe.lean`, Z. 269–276
- **Deklaration:** `beitrag_beispiele`
- **Klasse:** 2
- **Behauptung im Docstring:** „bei genau 231,00 Euro 323 400 (3,23 Euro und 40 Tausendstel Cent)“
- **Tatsächlicher Code / Rechnung:** `beitrag satzGesetz 23100 23100 = 14 * 23100 = 323400` Tausendstelcent. Da 1 Cent = 1 000 Tausendstelcent, sind `323 400` Tausendstelcent genau **3,23 Euro und 400 Tausendstelcent** (= 3,234 Euro). 3,23 Euro und 40 Tausendstelcent wären `323 040` Tausendstelcent (= 3,2304 Euro), also um den Faktor 10 daneben.

### 2.2 § 2 lit d BSchEG: „bisherige Dauer“ statt Höchstdauer der Ausbildungsbeschäftigung
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 216–217, 231–234, 521
- **Deklaration:** `Person.ausbildungsbeschaeftigungMonate`, `ausbildungAusgenommen`, `musterPerson`
- **Klasse:** 2
- **Gesetzeswortlaut (§ 2 lit d BSchEG, `NOR40263567`):** „die bis zur Höchstdauer von drei Monaten zu Ausbildungszwecken beschäftigt werden“
- **Behauptung / Code:** Der Docstring zu `Person.ausbildungsbeschaeftigungMonate` (Z. 216) definiert `some n` als „mit der **bisherigen** Dauer `n` in Monaten“, und Z. 521 erläutert „Auszubildende bis drei Monate sind ausgenommen, im vierten Monat nicht mehr“.
- **Warum das widerspricht:** § 2 lit d knüpft an eine Ausbildungsbeschäftigung mit einer (vereinbarten/gesamten) Höchstdauer von höchstens drei Monaten an, nicht an die ersten drei Monate einer längerfristigen Ausbildung. **Gegenbeispiel:** Eine auf sechs Monate angelegte Ausbildungsbeschäftigung hat im 2. Monat die *bisherige* Dauer `some 2`; `ausbildungAusgenommen (some 2)` liefert `true` (ausgenommen), obwohl keine Beschäftigung „bis zur Höchstdauer von drei Monaten“ vorliegt.

### 2.3 Widerspruch zwischen Docstring und Kleene-Verknüpfung bei „nicht erfasster Geltung“
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 345–349
- **Deklaration:** `anspruchW`
- **Klasse:** 2
- **Behauptung im Docstring (Z. 345):** „feststehende Tatsachen **und eine nicht erfasste Geltung gehen vor**, dann verknüpft sie nach Kleene: nicht ausgenommen, Schlechtwetter, kein Verlust wegen verweigerter Arbeit.“
- **Tatsächlicher Code (Z. 347–349):** Nur `feststehenderGrund l ≠ none` geht vor (`if ... then .nein`). `l.geltung.alsWertung` ist regulärer erster Operand von Kleene-`und`.
- **Gegenbeispiel:** Für `l = { musterAnspruch with geltung := .nichtImKatalog, ausnahme := .ja }` gilt `l.geltung.alsWertung = .offen`, aber `anspruchW l = und .offen (und .nein ...) = .nein`. Eine nicht erfasste Geltung geht also gerade *nicht* vor; ein feststehendes `.nein` aus den Wertungen schlägt sie (was juristisch richtig ist, dem Docstring aber widerspricht).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Zwei von drei behaupteten Verträglichkeitsaussagen nicht bewiesen
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 392–416
- **Deklaration:** `pruefe_anspruch_ja`
- **Klasse:** 3
- **Behauptung im Docstring (Z. 392–393):** „`pruefe` und `anspruchW` sagen dasselbe, wenn nichts Tatsächliches entgegensteht: Ein Anspruch bedeutet `ja`, ein feststehender Ausschluss `nein` (soweit die Geltung nicht offen ist), offen bedeutet nicht `ja`.“
- **Tatsächlicher Lean-Satz (Z. 394):** `theorem pruefe_anspruch_ja (l : Lage) (h : pruefe l = .anspruch) : anspruchW l = .ja`.
- **Warum:** Es wird ausschließlich der erste Teil (`pruefe l = .anspruch → anspruchW l = .ja`) bewiesen. Weder `pruefe l = .keinAnspruch g → anspruchW l = .nein` noch `pruefe l = .offen → anspruchW l ≠ .ja` sind hier oder an anderer Stelle im Modul bewiesen.

### 3.2 Zweiter Allsatz im Docstring zu `jahr_wechsel` nicht bewiesen
- **Datei:** `AustrianLawLean/BSchEG/Hoehe.lean`, Z. 142–146
- **Deklaration:** `jahr_wechsel`
- **Klasse:** 3
- **Behauptung im Docstring (Z. 142–143):** „Der Tag nach dem 31. Oktober gehört zum nächsten Schlechtwetterjahr, **jeder Tag davor im selben Kalenderjahr zum selben Schlechtwetterjahr** (für die Kalenderjahre ab 1).“
- **Tatsächlicher Lean-Satz (Z. 144–145):** `theorem jahr_wechsel (j : Nat) (hj : 1 ≤ j) : schlechtwetterjahr ⟨j, 11, 1⟩ = schlechtwetterjahr ⟨j, 10, 31⟩ + 1`.
- **Warum:** Der Satz vergleicht nur den 1. November mit dem 31. Oktober; ein Allquantor über alle früheren Tage (`1 ≤ m ≤ 10`) desselben Kalenderjahres fehlt vollständig.

### 3.3 „Feststehend schlägt offen“ in `## Befunde` allgemein behauptet, aber nur an Einzelbeispielen bewiesen
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 98–100, 491–498
- **Deklaration:** `anspruchW_feiertag_nein`, `anspruchW_keinLohnausfall_nein`
- **Klasse:** 3
- **Behauptung in `## Befunde` (Z. 98–100):** „Steht fest, dass der Tag ein gesetzlicher Feiertag ist oder kein Lohnausfall entsteht, ist die Antwort ‚nein‘, auch wenn die Wertungen (Schlechtwetter, Ausnahme, Zumutbarkeit) offen sind.“ Zudem nennt der Docstring von `anspruchW_feiertag_nein` (Z. 491) „Am Feiertag **und ohne Lohnausfall**“, obwohl der Satz nur den Feiertag (mit `lohnausfall := true`) prüft.
- **Tatsächliche Lean-Sätze:** Beide Sätze sind konkrete Einzelfälle auf Basis von `musterAnspruch` (`by decide`), ohne `∀ l : Lage`, und setzen jeweils nur zwei der drei genannten Wertungen auf `.offen`.

### 3.4 Überzogenes „nie ein ‚nein‘“ und fehlender Allquantor bei `betrieb_nicht_im_katalog`
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 504–507
- **Deklaration:** `betrieb_nicht_im_katalog`
- **Klasse:** 3
- **Behauptung im Docstring (Z. 504):** „Ein Betrieb außerhalb des Katalogs ist nie ein ‚nein‘, sondern offen (Abs 4: Verordnung nicht modelliert).“
- **Tatsächlicher Lean-Satz:** Einzelbeispiel (`musterAnspruch` mit `.sonstige` und `.dachdecker`), kein `∀`.
- **Gegenbeispiel:** Für `pruefe` und `anspruchW` gilt „nie ein ‚nein‘, sondern offen“ ohne Zusatzvoraussetzungen nicht: `{ musterAnspruch with geltung := geltung .sonstige false false, tag := ⟨2025, 12, 8⟩ }` ergibt `pruefe ... = .keinAnspruch .feiertag` und `anspruchW ... = .nein`. (Nur `Geltung.alsWertung` liefert nie `.nein`.)

### 3.5 Auslandsbaustellen (§ 4 Abs 4 BSchEG) bei Rückerstattung (§ 8) und Antragsfrist (§ 10 Abs 1) übersehen
- **Datei:** `AustrianLawLean/BSchEG/Hoehe.lean`, Z. 202–241
- **Deklaration:** `pauschbetrag`, `erstattung`, `erstattung_ge_entschaedigung`, `antragFristEnde`, `antragRechtzeitig`
- **Klasse:** 3
- **Gesetzeswortlaut (§ 4 Abs 4 BSchEG, `NOR40279685`, in Z. 16–17 selbst zitiert):** „Für Arbeiten auf Baustellen im Ausland sind Abs. 3, § 6 Abs. 3, **§ 8** sowie **§ 10 Abs. 1 und 2** nicht anzuwenden.“
- **Warum:** Anders als `kappung` (das `inland : Bool` berücksichtigt) tragen `pauschbetrag`, `erstattung`, `antragFristEnde` und `antragRechtzeitig` keinen Inlandsbezug und nennen die Auslandsausnahme weder in den Docstrings noch in `## Nicht modelliert`. Der Docstring von `erstattung_ge_entschaedigung` (Z. 220: „Die Rückerstattung deckt die ausbezahlte Entschädigung **immer** ab“) übergeht damit, dass bei Auslandsbaustellen nach § 4 Abs 4 überhaupt kein Rückerstattungsanspruch nach § 8 besteht.

### 3.6 Überzogene Darstellung zu § 2 BSchEG bei Lehrlingen („trifft keine Aussage“ / „entscheidet nichts“)
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 89–91, 227–229, 545–547
- **Deklaration:** `Person.ausbildung`, `ausnahme_lehrling_offen`, Abschnitt `## Spannungen`
- **Klasse:** 3
- **Behauptung im Docstring:** „hier trifft das geltende Gesetz keine Aussage“ (Z. 227) und „Das Gesetz entscheidet nichts, die Wertung bleibt offen“ (Z. 545).
- **Warum:** § 2 BSchEG (`NOR40263567`) enthält einen abschließenden Ausnahmenkatalog. Dass die geltende lit h nur noch Personen ausnimmt, die „gleichzeitig in zwei Lehrberufen ausgebildet und nicht nur in einem Betrieb nach § 1 beschäftigt werden“, bedeutet nach dem Wortlaut gerade, dass sonstige Lehrlinge **nicht** nach § 2 ausgenommen sind (die ältere Entscheidung `RS0052174` erging zur früheren Fassung BGBl. Nr. 219/1975 und berührt im geltenden Recht allenfalls die Frage des Lohnausfalls nach § 4 Abs 1). Das Offenhalten über `ausbildung : Wertung` ist als vorsichtige Modellierung vertretbar, die Begründung „das Gesetz entscheidet nichts“ trifft den Wortlaut des § 2 jedoch nicht.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 „am Tag davor“ statt „am Tag danach“ in `feiertag_grenze`
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 464–467
- **Deklaration:** `feiertag_grenze`
- **Klasse:** 4
- **Behauptung im Docstring (Z. 464):** „Am gesetzlichen Feiertag (8. Dezember 2025) besteht kein Anspruch, am Tag **davor** schon.“
- **Tatsächlicher Code (Z. 466–467):** Geprüft werden `⟨2025, 12, 8⟩` und `⟨2025, 12, 9⟩`. Der 9. Dezember 2025 ist der Tag **danach**, nicht davor.

### 4.2 `## Befunde` nennt Regen, Schnee und Frost, `schlechtwetter_regen_lit_b` prüft nur Regen
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 96–97, 518–519
- **Deklaration:** `schlechtwetter_regen_lit_b`
- **Klasse:** 4
- **Behauptung in `## Befunde` (Z. 96–97):** „bei Regen, Schnee und Frost genügt eine der beiden Türen (`schlechtwetter_regen_lit_b`).“
- **Tatsächlicher Code (Z. 519):** Prüft nur `.regen` (und `.hitze`), nicht `.schnee` oder `.frost` (und keinen allgemeinen Satz `∀ art, art ≠ .hitze → ...`).

### 4.3 Fehlender Verweis auf § 1 Abs 6 Satz 3 in `## Nicht modelliert`
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 109
- **Deklaration:** Dateikopf (`## Nicht modelliert`)
- **Klasse:** 4
- **Text:** „und Abs 6 Satz 2 und Abs 7 (Metalltechnik mit Fassaden: …)“
- **Normtext (`NOR40279684`):** Die Ausnahme für auftragsbezogene Ergänzungsarbeiten bei vorgehängten hinterlüfteten Fassaden (auch bei BUAG-Tätigkeiten) steht in § 1 Abs 6 **Satz 3**, während Satz 2 die Abgrenzung des Gewerbeumfangs über die Metalltechnik-Ausbildungs- und Meisterprüfungsordnung regelt.

### 4.4 Ungenauer Docstring zu `Geltung` („ausgenommen“)
- **Datei:** `AustrianLawLean/BSchEG/Anspruch.lean`, Z. 181–203
- **Deklaration:** `Geltung`
- **Klasse:** 4
- **Docstring (Z. 181):** „Der Geltungsbereich für einen Betrieb: erfasst, **ausgenommen** oder (ehrlich) nicht entschieden.“
- **Tatsächlicher Code:** Sowohl `.nichtImKatalog` als auch `.metalltechnik` werden in `Geltung.alsWertung` auf `.offen` abgebildet; ein „ausgenommen“ im Sinne von `.nein` existiert im Modell nicht (wie Z. 199 selbst ausführt).

### 4.5 `stand.json` meldet `"gesichtet": []` trotz gesichteter OGH-Rechtssätze
- **Datei:** `stand.json`, Abschnitt `judikatur` (Eintrag `"norm": "BSchEG §4"`)
- **Deklaration:** `judikatur`-Eintrag zu `AustrianLawLean/BSchEG/Anspruch.lean` und `AustrianLawLean/BSchEG/Hoehe.lean`
- **Klasse:** 4
- **Sachverhalt:** Der Eintrag führt `"gesichtet": []`, obwohl die beiden Module vier OGH-Rechtssätze (`RS0058741`, `RS0052182`, `RS0052174`, `RS0052179`, gefunden unter `BArbSchlwEntschG`) zitieren und teilweise modellieren.

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 6, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Docstring von `beitrag_beispiele` korrigiert: 323 400 Tausendstelcent sind 3,234 Euro. |
| 2.2 | Berechtigt (Lesart): Feld in `ausbildungsbeschaeftigungDauerMonate` umbenannt, es meint die Gesamtdauer der Ausbildungsbeschäftigung; Docstrings von `ausbildungAusgenommen`, `ausbildung_grenze` und `musterPerson` angepasst. |
| 2.3 | Docstring von `anspruchW` berichtigt: nur feststehende Tatsachen gehen vor, die Geltung ist ein Operand; ein feststehendes „nein“ schlägt eine offene Geltung. |
| 3.1 | Teil 2 und 3 bewiesen: `pruefe_kein_anspruch_nein`, `pruefe_offen_nicht_ja`; Docstring von `pruefe_anspruch_ja` auf Teil 1 beschränkt. |
| 3.2 | `jahr_gleich` (alle Tage, ∀ Monat) ergänzt; Docstring von `jahr_wechsel` auf das Bewiesene beschränkt. |
| 3.3 | Allgemeine Sätze `anspruchW_feiertag_nein_allgemein` und `anspruchW_keinLohnausfall_nein_allgemein` (für jede Lage) ergänzt; `## Befunde` verweist darauf; Docstring des Feiertagsbeispiels korrigiert. |
| 3.4 | `geltung_nie_nein` (∀) ergänzt; Docstring von `betrieb_nicht_im_katalog` auf „bei sonst erfüllten Voraussetzungen“ beschränkt. |
| 3.5 | Berechtigt: Auslandsbaustellen bei § 8 und § 10 Abs 1 in `## Nicht modelliert` und im Docstring von `erstattung_ge_entschaedigung` genannt (kein Inlandsparameter im Modell). |
| 3.6 | Formulierung geändert: Der Wortlaut der geltenden lit h spricht gegen eine Ausnahme sonstiger Lehrlinge; RS0052174 (Altfassung) spricht dafür; das Modell lässt es als Wertung offen. Spannung und Feldkommentar entsprechend. |
| 4.1 | „am Tag danach“. |
| 4.2 | `schlechtwetter_nicht_hitze` (∀ Einwirkung außer Hitze) ergänzt, `## Befunde` angepasst. |
| 4.3 | „Abs 6 Satz 2 und 3“. |
| 4.4 | Docstring von `Geltung` berichtigt. |
| 4.5 | Kein Änderungsbedarf: `gesichtet` in `stand.json` führt die vom Stand-Lauf gesichteten Entscheidungs-IDs, nicht zitierte Rechtssätze; die Rechtssätze stehen in `## Rechtsprechung`. |

Hinweis des Prüfers: Die Volltexte der Rechtssätze lagen ihm nicht vor; die Zitate wurden vom Autor gegen die RIS-Ausgabe (`ris.py judikatur "BArbschlwEntschG" --text`) wörtlich verglichen. Die Volltexte der Entscheidungen selbst wurden nicht gelesen (siehe PR-Text).
