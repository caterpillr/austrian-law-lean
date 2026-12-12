# Semantisches Review vom 12. Dezember 2026: NEHG 2022, Preisstabilitätsmechanismus (§ 10 Abs 2 und 3, § 19) und aliquote Kürzung (§ 24 Abs 2)

Unabhängige Prüfung nach `AGENTS.md` (Abschnitt 3) und `.agents/skills/semantische-pruefung/SKILL.md`, mit `PAKET.md` („Häufige Fehler“).
Gegenstand: die Änderungen in `AustrianLawLean/NEHG/Preis.lean` (neu: `tabelle`, `erhoehungsbetrag`, `Ausgang`, `ausgang`, `angepasst`,
`Lesart19`, `jahreswert`, `bekannt`, die Sätze ab `ausgabewert_some`, Dateikopf), `AustrianLawLean/NEHG/Entlastung.lean` (neu: `kuerzeAlle`, die
Sätze ab `anteile_unten`, `mehrbelastung_2023_angepasst`, Dateikopf) und `AustrianLawLean/Fragen/Kraftstoff.lean` (drei neue Fragen).
Keine Datei außer diesem Bericht geändert.

## Gesamturteil

**Rechtstext, Grenzwerte und Rechnung stimmen.** Die Übersetzung von „überschreitet … 12,5 Prozent“ und „unterschreitet … -12,5 Prozent“
in `9 · vorjahr < 8 · laufend` und `8 · laufend < 7 · vorjahr` ist richtig und beidseitig abgesichert; der Erhöhungsbetrag folgt Satz 4
(Differenz nach Abs 1), Halbierung und Anhebung um die Hälfte des ursprünglichen Werts stimmen, und es wird nicht gerundet, weil alle
Erhöhungsbeträge gerade sind (`erhoehungsbetraege`). Die Kürzung nach § 24 Abs 2 letzter Satz („Übersteigen“, also strikt) und beide Schranken
der Summe sind allgemein bewiesen. Keine Funde der Klassen 1 und 2. Die Funde: **drei überzogene Aussagen** (Klasse 3: eine Verallgemeinerung,
die nach der eigenen Lesart `angepasst` nicht gilt, eine Frage, deren Satz das gefragte Szenario nicht enthält, und „nicht gefunden“ als
Tatsache) und **fünf kleinere Unschärfen** (Klasse 4).

| Klasse | Zahl |
|---|---|
| 1 (verdrehte Ungleichung, Rundungsrichtung) | 0 |
| 2 (sachlicher Widerspruch Recht/Prosa/Code) | 0 |
| 3 (überzogen, nicht mitbewiesen) | 3 |
| 4 (kleinere Unschärfen) | 5 |

## Werkzeuge und Quellen

* **RIS, Gesetz** (über das Gate): § 10 NEHG 2022 (`NOR40262181`, Fassung vom 12. 12. 2026), § 19 (`NOR40262210`), § 24 (`NOR40279929`). Die
  Zitate von § 10 Abs 2 (alle fünf Sätze) und Abs 3 Satz 3 im Kopf von `NEHG/Preis.lean` stimmen wörtlich mit dem API-Text überein, ebenso
  § 24 Abs 2 im Kopf von `NEHG/Entlastung.lean`.
* **RIS, Judikatur:** `judikatur "NEHG 2022 §10" --gericht Vfgh` und `judikatur "NEHG 2022 §19" --gericht Vwgh`: je 0 Treffer. Die Angaben im
  Abschnitt `## Rechtsprechung` beider Köpfe sind damit bestätigt; für § 19 Satz 2 gibt es keine Entscheidung, die eine der beiden Lesarten trägt.
* **Lean:** `lake build AustrianLawLean.NEHG.Preis AustrianLawLean.NEHG.Entlastung AustrianLawLean.Fragen.Kraftstoff --wfail` grün. Die
  Gegenbeispiele und Vorschläge unten habe ich mit `lake env lean --stdin` (ohne Datei) geprüft; sie gehen alle durch.
* **Kopfrechnung:** alle Zahlen in Docstrings und Befunden nachgerechnet (3 000 + 250 = 3 250; 3 500 + 1 000 + 500 = 5 000; 4 500 + 1 000 +
  500 = 6 000; 4 500 + 500 = 5 000; Kürzungsbeispiel 2 500 000 000 + 1 666 666 666 + 833 333 333 = 4 999 999 999; 600 · 50/60 = 500 Euro,
  600 · 50/100 = 300 Euro; 975 · 10 = 3 250 · 3, 3 500 · 3 = 10 500 ≠ 9 750, 1 350 · 10 = 4 500 · 3, 1 650 · 10 = 5 500 · 3). Alle stimmen.
* **Bezeichner:** jeder Name in Backticks in den neuen Befunden und Docstrings existiert. `ausgang`, `tabelle` und `angepasst` sind in der
  Bibliothek mehrdeutig (andere Module bzw. die Konstruktoren `Lesart19.tabelle`, `Lesart19.angepasst`), haben aber keine Namensform im Sinn von
  `site/build.py` (`NAMENSFORM`) und lösen daher keinen Fehler im Link-Check aus; sie bleiben nur ohne Link.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Geprüft: `ausgang_gdw` (900 bei Vorjahr 800 ist genau 12,5 Prozent und löst nichts aus, 901 halbiert; 700 nichts, 699 hebt an),
`ausgabewert_monoton` (früher ≤ später), `jahreswert_nie_sinkt` (Wert im Jahr ≤ Wert im Folgejahr; im ungünstigsten Fall Anhebung, dann
Halbierung, braucht es genau `e(j-1) ≤ e(j)`, was die Erhöhungsbeträge 500, 1 000, 1 000 Cent erfüllen, wie der Docstring sagt),
`summe_gekuerzt_hoechstens_grenze` (Summe ≤ Obergrenze; das Abrunden wirkt zugunsten der Obergrenze, wie behauptet),
`rundungsrest_unter_einem_cent_je_antrag` (Obergrenze < Summe + Zahl der Anträge, also Rest < ein Cent je Antrag), `mehr_beantragt_weniger`
(größere Gesamtsumme, nie mehr), `gekuerzt_monoton`.

## Klasse 2: Direkte sachliche Widersprüche

Keine.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

### 3a. „Eine Halbierung wird im nächsten Jahr nachgeholt“ gilt nach der eigenen Lesart `angepasst` nicht allgemein

* **Datei:** `AustrianLawLean/NEHG/Preis.lean`, Kopf `## Befunde` (Zeilen 96 bis 97) und Docstring von `halbierung_wird_nachgeholt` (Zeilen 596 bis 600).
* **Behauptung:** Überschrift des Befunds „Eine Halbierung wird im nächsten Jahr nachgeholt“; im Docstring „Die Halbierung verschiebt die
  Erhöhung nur, sie hebt sie nicht auf“.
* **Tatsächliche Aussage:** Der Satz zeigt das nur für die Halbierung 2022 (Wert 2024 = 45 Euro für jeden Ausgang 2022, wenn 2023 nichts
  ausgelöst wurde). Für eine Halbierung im Jahr 2024 gilt es nach der Lesart `Lesart19.angepasst` des § 19 Satz 2 nicht: Der Wert 2025 ist
  50 Euro, und 2026 und 2027 übernehmen nach dieser Lesart genau diesen Wert; die Halbierung wird nie nachgeholt. Die Datei beweist das
  selbst (`lesart_tabelle_kann_sinken`, letzter Teil: `jahreswert .angepasst (fun _ => .halbiert) 2026 = some 5000`).
* **Gegenbeispiel** (geprüft):
  `jahreswert .angepasst (fun j => if j = 2024 then .halbiert else .unveraendert) 2025 = some 5000`, ebenso für 2026 und 2027 (`some 5000`).
  Nach der Lesart `tabelle` wird diese Halbierung erst 2026 nachgeholt (55 Euro), über § 19, nicht über Satz 5.
* **Vorschlag:** Überschrift und Docstring auf „Die Halbierung 2022 wurde 2024 nachgeholt (Satz 5)“ einschränken und den Fall 2024 je
  Lesart nennen (nach `angepasst` nie, nach `tabelle` über § 19 im Jahr 2026), gern mit dem Gegenbeispiel als Satz.

### 3b. `frage_preisstabilitaet_2026` beweist das gefragte Szenario nicht

* **Datei:** `AustrianLawLean/Fragen/Kraftstoff.lean`, `frage_preisstabilitaet_2026` (Zeilen 86 bis 95).
* **Behauptung:** Frage „Wenn die Energiepreise 2025 stark steigen, kann der Preisstabilitätsmechanismus den CO2-Preis für 2026 senken?“,
  Antwort „Nein, im Modell nicht“.
* **Tatsächliche Aussage:** Der Satz rechnet mit `bekannt`, und `bekannt 2025 = .unveraendert`. Ein starker Anstieg 2025 (Ausgang
  `.halbiert` im Jahr 2025) kommt im Satz gar nicht vor; `erhoehungsbetrag 2025 = none` ist nur ein Hinweis, kein Beweis, dass `jahreswert`
  für 2026 dann gleich bleibt. Der allgemeine Satz dafür (`ab_2025_ohne_wirkung`) existiert, wird aber nicht verwendet.
* **Vorschlag** (geprüft, geht mit `decide` durch):
  `∀ l, jahreswert l (fun j => if j = 2025 then .halbiert else bekannt j) 2026 = some 5500`, oder `ab_2025_ohne_wirkung` mit `f :=` diese
  Folge und `g := bekannt` in die Frage aufnehmen.

### 3c. „Nicht gefunden“ als Tatsache: „Tatsächlich ist für 2025 keine Anpassung kundgemacht“, „wie die konsolidierte Fassung zeigt“

* **Dateien:** `AustrianLawLean/NEHG/Preis.lean`, Kopf `## Befunde` (Zeile 102); `AustrianLawLean/Fragen/Kraftstoff.lean`,
  `frage_preisstabilitaet_2026` (Zeile 91).
* **Behauptung:** „Tatsächlich ist für 2025 keine Anpassung kundgemacht (Anmerkung fehlt), beide Lesarten ergeben 55 Euro.“ und „Für 2025
  hat der Mechanismus nichts angepasst, wie die konsolidierte Fassung zeigt (Anmerkung nur für 2023).“
* **Tatsächliche Lage:** Die eigene Annahme 4 (Zeilen 118 bis 124) und der Docstring von `bekannt` sagen richtig, dass eine Kundmachung für
  2023 bis 2025 im RIS **nicht gefunden** ist und `bekannt` dort `unveraendert` **annimmt**; eine Websuche führte zu einer nicht mehr
  abrufbaren Seite des BMF über 2024. Die fehlende Anmerkung in der konsolidierten Fassung ist ein Indiz, kein Beleg. Nach `PAKET.md`
  („Nicht gefunden ist nicht gibt es nicht“) darf das nicht als Tatsache stehen. Nach § 10 Abs 3 Satz 3 hat der Bundesminister für Finanzen
  „die Anwendbarkeit des Preisstabilitätsmechanismus festzustellen und dies … im Bundesgesetzblatt kundzumachen“; eine Suche im
  Bundesgesetzblatt Teil II um den 15. Dezember 2023 und 2024 (`tools/ris.py aenderungen --seit … --teil 2`) würde die Annahme entscheiden.
* **Vorschlag:** an beiden Stellen „im RIS nicht gefunden (Annahme 4)“ statt „tatsächlich“ bzw. „wie die konsolidierte Fassung zeigt“.
  Bleibt die Suche erfolglos, ist die Frage nach den Kundmachungen 2023 und 2024 ein Kandidat für ein Issue (AGENTS.md 4.6).

## Klasse 4: Kleinere Unschärfen

### 4a. `ab_2025_ohne_wirkung` folgt aus der Definition von `jahreswert` und ist nicht ausgewiesen

* **Datei:** `AustrianLawLean/NEHG/Preis.lean`, `ab_2025_ohne_wirkung` (Zeilen 609 bis 622).
* **Behauptung:** Befund: Feststellungen ab 2025 ändern keinen Ausgabewert, weil „Abs 1 … keinen Wert für 2026“ nennt und es daher keinen
  Erhöhungsbetrag gibt.
* **Tatsächliche Aussage:** Der erste Teil gilt, weil `jahreswert` `f j` nur für `j ≤ 2024` liest (2023 bis 2025 über `f (jahr - 1)`, 2026
  und 2027 nur über `f 2024`); der Beweis ist Ausfalten und `simp`, `erhoehungsbetrag 2025 = none` wird dafür nicht gebraucht. Die
  rechtliche Aussage steckt in der Definition (zusammen mit § 19 Satz 2), nicht im Satz. Nach `PAKET.md` gehört „ausgewiesen: folgt aus der
  Definition von `jahreswert`“ in den Docstring, mit dem Grund aus § 19 Satz 2.

### 4b. Grenze der Kürzung („Übersteigen“) ohne konkretes Beispiel auf beiden Seiten

* **Datei:** `AustrianLawLean/NEHG/Entlastung.lean`, `kuerzung_scharf` (Zeile 318) und die Beispiele danach.
* **Befund:** Die Grenze ist allgemein richtig (`ohne_ueberschreitung_ungekuerzt`, `kuerzung_nie_mehr`: Summe gleich Obergrenze kürzt
  nicht), aber kein Beispiel liegt genau am Übergang; die Beispiele haben Summe 6 bei Obergrenze 10 und 4, Summe 3 bei 2.
* **Vorschlag** (geprüft): `kuerzeAlle 6 [3, 3] = [3, 3] ∧ kuerzeAlle 5 [3, 3] = [2, 2]` (Summe gleich Obergrenze: ungekürzt; ein Cent
  darüber: gekürzt).

### 4c. Überschrift „Mehr Anträge, weniger für jeden“ übertreibt

* **Datei:** `AustrianLawLean/NEHG/Entlastung.lean`, Kopf `## Befunde` (Zeile 86).
* **Behauptung:** „Mehr Anträge, weniger für jeden“.
* **Tatsächliche Aussage:** `mehr_beantragt_weniger` vergleicht Gesamtsummen (nicht die Zahl der Anträge) und zeigt „nie mehr“ (schwach):
  `gekuerzt 6 5 3 = 2 = gekuerzt 7 5 3`, der Betrag bleibt also bei größerer Summe gleich. Der Text darunter sagt es richtig („nie mehr“);
  nur die Überschrift: etwa „Größere Gesamtsumme, nie mehr für den Einzelnen“.

### 4d. `mehrbelastung_2023_angepasst`: „für die anderen Jahre“ und „Nicht modelliert“

* **Datei:** `AustrianLawLean/NEHG/Entlastung.lean`, Docstring von `mehrbelastung_2023_angepasst` (Zeilen 361 bis 365) und `## Nicht modelliert`
  (Zeile 97).
* **Behauptung:** „für die anderen Jahre stimmt sie mit der Tabelle des § 10 Abs 1 überein“.
* **Tatsächliche Aussage:** Der Satz zeigt das für 2024 und 2025; 2022 stimmt nur mit dem Viertel des Jahresbetrags (`mehrbelastung_rechnung`).
  Besser „für 2024 und 2025“. Außerdem steht unter `## Nicht modelliert` weiter ohne Einschränkung „Der Preisstabilitätsmechanismus (§ 25
  Abs 3 letzter Satz)“, obwohl der neue Befund zeigt, dass der Betrag für 2023 die Anpassung schon enthält. Genauer wäre: nicht modelliert
  ist die Anpassung der Beträge für 2026 und 2027.

### 4e. „auf zwei Tage“ im Beispiel zu `ausgabewert_monoton`

* **Datei:** `AustrianLawLean/NEHG/Preis.lean`, Docstring des Beispiels nach `ausgabewert_monoton` (Zeile 357).
* **Behauptung:** „Anwendung von `ausgabewert_monoton` auf zwei Tage“; das Modell rechnet aber mit Jahr und Monat (Oktober 2022, Juli 2027).
  Besser „zwei Zeitpunkte (Monate)“.

## Ohne Fund geprüft

* **§ 10 Abs 2 Satz 4 „gemäß Abs. 1“ (`angepasst`):** Das Modell nimmt als Basis den Wert des laufenden Jahres nach der Tabelle, nicht einen
  schon angepassten Wert, und kennzeichnet das als **Lesart** (Docstring, Annahme 4), gestützt auf Satz 4 und Satz 5. Die Lesart stimmt mit
  dem tatsächlichen Ausgabewert 2024 (45 Euro nach der Halbierung 2022) überein. Keine Judikatur (0 Treffer). Die Gegenlesart (Basis 32,50
  Euro) ist nicht modelliert; das ist offen gesagt, aber wie § 19 Satz 2 ein Kandidat für ein Issue, falls der Hauptagent es offen
  halten will.
* **§ 19 Satz 2 (`Lesart19`):** beide Lesarten geführt, der Unterschied an `lesart_tabelle_kann_sinken` gezeigt (60 gegen 55 Euro nach
  Anhebung, 50 gegen 55 Euro nach Halbierung), Hypothese `hl` in `jahreswert_nie_sinkt` im Docstring genannt.
* **`ausgang`:** „`vorjahr` positiv“ steht im Docstring als Voraussetzung, wird nicht erzwungen (`ausgang 0 1 = .halbiert`,
  `ausgang 0 0 = .unveraendert`); da der Index nach § 10 Abs 3 von der AEA kommt und der Docstring die Voraussetzung nennt, kein Fund.
* **Ehrliche Ergebnistypen:** `tabelle`, `erhoehungsbetrag`, `angepasst` und `jahreswert` geben außerhalb der Jahre des Gesetzes `none`;
  `Ausgang` hat drei Ausgänge ohne stillen Vorrang (die beiden Bedingungen schließen sich arithmetisch aus). Keine neuen `Bool`-Voreinstellungen,
  keine Wertungen.
* **Fragen:** `frage_preisstabilitaet_genau_12_5` (beide Seiten der Grenze, Wert 2023) und `frage_entlastung_obergrenze` (für jede Liste von
  Anträgen, plus das Zahlenbeispiel 600 auf 500 Euro) beweisen, was die Antwort sagt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3a | Befund im Kopf von `NEHG/Preis.lean` auf „Die Halbierung 2022 wurde 2024 nachgeholt“ eingeschränkt, Docstring von `halbierung_wird_nachgeholt` ebenso; neuer Satz `halbierung_2024_je_lesart` mit dem Gegenbeispiel (Halbierung 2024: nach `tabelle` 2026 über § 19 nachgeholt, nach `angepasst` nie). |
| 3b | `frage_preisstabilitaet_2026` beweist jetzt das gefragte Szenario: Ausgang `.halbiert` im Jahr 2025, sonst `bekannt`, für beide Lesarten 55 Euro im Jahr 2026. |
| 3c | „Tatsächlich … kundgemacht“ und „wie die konsolidierte Fassung zeigt“ durch „im RIS nicht gefunden (Annahme 4)“ ersetzt. Die vorgeschlagene Suche im BGBl. II ist gemacht: Titel aller 1 225 Kundmachungen und Verordnungen ab 1. Dezember 2023 nach „Preisstabilit“, „Emissionszertifikat“ und „NEHG“, keine Kundmachung nach § 10 Abs 3; in Annahme 4 vermerkt, mit dem Satz „Nicht gefunden heißt nicht, dass es keine gibt“. Die offene Frage steht im PR-Text als Kandidat für ein Issue. |
| 4a | `ab_2025_ohne_wirkung` im Docstring und im Befund als *ausgewiesen* gekennzeichnet, mit dem Grund (Definition `jahreswert`, Abs 1 ohne Wert für 2026, § 19 Satz 2). |
| 4b | `kuerzung_scharf` um `kuerzeAlle 6 [3, 3] = [3, 3]` und `kuerzeAlle 5 [3, 3] = [2, 2]` ergänzt (Grenze „Übersteigen“ beidseitig). |
| 4c | Überschrift im Kopf von `NEHG/Entlastung.lean` auf „Größere Gesamtsumme, nie mehr für den Einzelnen“ geändert. |
| 4d | Docstring von `mehrbelastung_2023_angepasst`: „für 2024 und 2025“; `## Nicht modelliert`: nur noch die Anpassung für 2026 und 2027, mit Verweis auf den Satz für 2023. |
| 4e | Beispiel nach `ausgabewert_monoton`: „zwei Zeitpunkte (Monate)“. |
| Ohne Fund, Gegenlesart zu § 10 Abs 2 Satz 4 | Nicht modelliert, im PR-Text unter offenen Punkten als Kandidat für ein Issue genannt. |

Keine Rechtsauskunft. Siehe README.
