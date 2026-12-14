# Semantische Gegenprüfung: Tiroler Rettungsdienstgesetz 2009 (TRDG)

Geprüfte Dateien:
- `AustrianLawLean/TRDG/Einsatz.lean`
- `AustrianLawLean/TRDG/Kosten.lean`
- `AustrianLawLean/TRDG/Strafen.lean`
- `AustrianLawLean/Fragen/Rettungsdienst.lean`

Maßstab: Wortlaut des Tiroler Rettungsdienstgesetzes 2009 (LGBl. Nr. 69/2009, Fassung vom 14. Dezember 2026, wie in den Dateiköpfen zitiert) sowie die Prüfkriterien aus `SKILL.md` (Achse 1: Rechtstext ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

### 1. `AustrianLawLean/TRDG/Kosten.lean` — `beitrag_monoton_hauptwohnsitze` (Zeilen 94–98)
- **Klasse:** 1
- **Fundstelle im Gesetzestext:** § 11 Abs 1 TRDG
- **Behauptung im Docstring (Z. 94–95):** „Bei gleicher Tageszahl **steigt der Beitrag nie**, wenn Hauptwohnsitze hinzukommen.“
- **Tatsächliche Aussage im Lean-Code (Z. 96–98):** Aus `a.hauptwohnsitze ≤ b.hauptwohnsitze` (bei gleicher Tageszahl und gleichen Nächtigungen) folgt `a.beitragGanzCent ≤ b.beitragGanzCent`. Der Satz beweist also die exakte Gegenrichtung: Der Beitrag **fällt nie** (wächst schwach monoton), wenn Hauptwohnsitze hinzukommen.
- **Gegenbeispiel gegen den Docstring:** `a = ⟨0, 0, 365⟩` (`beitragGanzCent = 0`) und `b = ⟨2000, 0, 365⟩` (`beitragGanzCent = 2191`). Es kommen 2 000 Hauptwohnsitze hinzu (`0 ≤ 2000`), und der Beitrag steigt von `0` auf `2191` Cent.

### 2. `AustrianLawLean/TRDG/Kosten.lean` — `beitrag_tage_fallend` (Zeilen 115–118)
- **Klasse:** 1
- **Fundstelle im Gesetzestext:** § 11 Abs 1 TRDG
- **Behauptung im Docstring (Z. 115):** „Bei gleichen Zahlen **fällt der Beitrag nicht**, wenn das Jahr mehr Tage hat (der Nenner wächst).“
- **Tatsächliche Aussage im Lean-Code (Z. 116–118):** Aus `0 < a.tage` und `a.tage ≤ b.tage` (bei gleichen Hauptwohnsitzen und Nächtigungen) folgt `b.beitragGanzCent ≤ a.beitragGanzCent`. Der Satz beweist also die exakte Gegenrichtung: Der Beitrag **steigt nicht** (fällt schwach monoton), wenn das Jahr mehr Tage hat.
- **Gegenbeispiel gegen den Docstring:** `a = ⟨2000, 0, 365⟩` (`beitragGanzCent = 2191`) und `b = ⟨2000, 0, 366⟩` (`beitragGanzCent = 2185`). Das Jahr `b` hat mehr Tage (`365 ≤ 366`), und der Beitrag fällt von `2191` auf `2185` Cent.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 3. `AustrianLawLean/TRDG/Kosten.lean` — `Gemeinde.beitragGanzCent` und `Gemeinde.beitragAufnahmeTag` (Zeilen 34–35, 80–81, 91–92, 151–157)
- **Klasse:** 2
- **Fundstelle im Gesetzestext:** § 11 Abs 1 TRDG („Der jährliche Einwohnergleichwert errechnet sich aus der Summe der Anzahl jener Personen, die […] ihren Hauptwohnsitz hatten, und der Anzahl von Nächtigungen […], dividiert durch die Anzahl der Tage des zu berechnenden Jahres.“)
- **Widerspruch zum Gesetzestext:** Die Formel `400 * (g.hauptwohnsitze + g.naechtigungen) / g.tage` dividiert die *gesamte Summe* einschließlich der Hauptwohnsitze durch die Anzahl der Tage des Jahres. Nach dem Begriff des „Einwohnergleichwerts“ (EWG) und § 11 Abs 1 TRDG wird jedoch nur die Anzahl der Nächtigungen durch die Tageszahl des Jahres dividiert (`hauptwohnsitze + naechtigungen / tage`), um Nächtigungen in Jahres-Einwohneräquivalente umzurechnen; ein Hauptwohnsitz zählt als 1 EWG (4,– Euro/Jahr), nicht als `1 / 365` EWG (~1,1 Cent/Jahr). Die abweichende Klammerung ist zudem nicht unter `## Lesarten und Anwendungen` (Z. 41–50) ausgewiesen, sondern nur beiläufig in `## Befunde` (Z. 34–35) als „Lesart“ erwähnt.
- **Gegenbeispiel:** Für `⟨2000, 0, 365⟩` (Z. 151–153) liefert das Modell `2 191 Cent` (21,91 Euro) statt `800 000 Cent` (8 000,00 Euro) — eine Abweichung um den Faktor 365. Außerdem hängt der Beitrag einer Gemeinde mit 0 Nächtigungen im Modell fälschlich von der Tageszahl (365 vs. 366 im Schaltjahr) ab.

### 4. `AustrianLawLean/Fragen/Rettungsdienst.lean` — `gemeinde_start_juli` (Zeilen 36–43)
- **Klasse:** 2
- **Fundstelle im Gesetzestext:** § 11 Abs 1 und § 18 Abs 2 TRDG
- **Sachlicher Widerspruch (Folgefehler aus `Kosten.lean`):** Die Antwort berechnet für eine Gemeinde mit 2 000 Hauptwohnsitzen und 0 Nächtigungen einen Vollbetrag von „2 191 Cent“ (21,91 Euro) und einen aliquoten Beitrag ab 1. Juli (184 Tage) von „1 104 Cent“ (11,04 Euro). Nach § 11 Abs 1 TRDG (`2 000 EWG × 4,– Euro`) beträgt der Vollbetrag 8 000,00 Euro (800 000 Cent) und der aliquote Anteil für 184 von 365 Tagen 4 032,87 Euro (403 287 Cent abgeschnitten).

### 5. `AustrianLawLean/TRDG/Einsatz.lean` — `leistung` (Zeilen 83–88)
- **Klasse:** 2
- **Fundstelle im Gesetzestext:** § 2 Abs 2 TRDG („davon ausgenommen ist der Transport von fachärztlich begleiteten Intensivpatienten“)
- **Widerspruch zwischen Docstring und Code/Gesetz:** Der Docstring (Z. 83–84) formuliert: „der qualifizierte Krankentransport setzt ‚keine Notfallpatienten‘, eine ärztliche Beurteilung und **die Ausnahme für Intensivpatienten** voraus.“ Sowohl der Lean-Code (Z. 87: `p.aerztlichNotwendig && !p.intensivFachaerztlichBegleitet`) als auch § 2 Abs 2 TRDG verlangen genau das Gegenteil: dass die Intensiv-Ausnahme **nicht** vorliegt.
- **Gegenbeispiel:** `⟨false, true, true⟩` erfüllt die Ausnahme (`intensivFachaerztlichBegleitet = true`), ergibt aber `leistung ⟨false, true, true⟩ = .keinLeistungsbegriff` und nicht `.qualifizierterKrankentransport`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 6. `AustrianLawLean/TRDG/Kosten.lean` — `## Befunde` zu `beitrag_monoton_hauptwohnsitze`, `beitrag_monoton_naechtigungen`, `beitrag_tage_fallend` (Zeilen 32–35, 96–121)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 11 Abs 1 TRDG
- **Überzogene Behauptung:** `## Befunde` (Z. 32–34) behauptet strenges Steigen und Fallen: „Bei gleicher Tageszahl **steigt er mit jedem zusätzlichen Hauptwohnsitz oder jeder zusätzlichen Nächtigung**; bei gleichen Zahlen **fällt er, wenn das Jahr mehr Tage hat**.“ Die drei Theoreme beweisen aber nur **schwache** Monotonie (`≤`, Treppenfunktion infolge Ganzzahldivision).
- **Gegenbeispiel:** Für `a = ⟨1, 0, 365⟩` und `b = ⟨1, 0, 366⟩` gilt jeweils `beitragGanzCent = 1` (`400 / 365 = 400 / 366 = 1`), der Beitrag fällt bei mehr Tagen also nicht. Für `tage = 0` (in `beitrag_monoton_hauptwohnsitze` und `beitrag_monoton_naechtigungen` nicht ausgeschlossen) oder `tage = 500` (`⟨0, 0, 500⟩` vs. `⟨1, 0, 500⟩`: jeweils `0` Cent) steigt der Beitrag bei einem zusätzlichen Hauptwohnsitz nicht.

### 7. `AustrianLawLean/TRDG/Kosten.lean` — Modulkopf und `## Nicht modelliert` zu § 10 TRDG (Zeilen 2, 8–12, 60–62)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 10 Abs 1 und 2 TRDG
- **Fehlende Modellierung trotz Nennung:** Der Dateititel verspricht „Kostentragung […] (§§ 10, 11, 18 Abs 2 TRDG)“ und zitiert § 10 Abs 1 und 2; `## Nicht modelliert` (Z. 60–62) schließt nur die Ausnahmen des § 10 Abs 1 („bei besonderen gesetzlichen Bestimmungen oder Vereinbarungen“) sowie das Ersatzverfahren und die Wertung „mutwillig“ in § 10 Abs 2 aus. Tatsächlich enthält der gesamte Lean-Code (Z. 67–163) **keine einzige** Deklaration und keinen Satz zu § 10 TRDG.

### 8. `AustrianLawLean/TRDG/Einsatz.lean` — `intensiv_ausnahme` (Zeilen 33–35, 103–108)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 2 Abs 1 und 2 TRDG
- **Nicht mitbewiesener Teil:** `## Befunde` (Z. 33–34) und der Docstring von `intensiv_ausnahme` (Z. 103–104) behaupten für dieses Theorem: „Die Intensiv-Ausnahme nimmt einen Transport aus dem Krankentransport heraus, **nicht aus der Notfallrettung**“. Das Theorem `intensiv_ausnahme` (Z. 105–106) trägt jedoch die Voraussetzung `hn : p.notfallpatient = false` und beweist daher nur den Ausschluss aus dem Krankentransport (`.keinLeistungsbegriff`), nicht aber den Verbleib von Notfallpatienten in der Notfallrettung (dies folgt erst aus `notfall_vorrang`).

### 9. `AustrianLawLean/TRDG/Einsatz.lean` — `Person`, `leistung` und `## Nicht modelliert` (Zeilen 14–17, 48–55, 63–88)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 2 Abs 2 TRDG („unter Begleitung von Ärzten und/oder Sanitätern im Sinn des Sanitätergesetzes […] mit Rettungsfahrzeugen oder Hubschraubern“)
- **Übersehene gesetzliche Tatbestandsmerkmale:** `Person` und `leistung` ordnen jeden Nicht-Notfall mit `aerztlichNotwendig = true` und `intensivFachaerztlichBegleitet = false` als `.qualifizierterKrankentransport` ein, obwohl § 2 Abs 2 TRDG zusätzlich die Begleitung durch Ärzte und/oder Sanitäter sowie den Transport mit Rettungsfahrzeugen oder Hubschraubern voraussetzt. Diese Weglassung ist unter `## Nicht modelliert` (Z. 48–55) nicht ausgewiesen.

### 10. `AustrianLawLean/Fragen/Rettungsdienst.lean` — `mutter_dialyse` (Zeilen 26–31)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 2 Abs 2 TRDG
- **Antwort „Ja“ ohne erforderliche Annahme:** Die Frage schildert einen ärztlich verordneten Dialysetransport ohne Notfall und ohne Intensivbetreuung, nennt aber weder Begleitung durch Ärzte/Sanitäter noch ein Rettungsfahrzeug oder einen Hubschrauber. Die Antwort lautet dennoch „**Ja, nach § 2 Abs 2 TRDG**“ und führt als einzige Annahme „Die ärztliche Beurteilung liegt vor“ an. Ein ärztlich verordneter Dialysetransport etwa per Taxi oder unbegleitetem Fahrtendienst ist aber kein qualifizierter Krankentransport nach § 2 Abs 2 TRDG.

### 11. `AustrianLawLean/Fragen/Rettungsdienst.lean` — `gemeinde_start_juli` (Zeilen 36–43)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 18 Abs 2 und § 11 Abs 1 TRDG
- **Nicht mitbewiesene Zahlenwerte:** Die Antwort nennt konkrete Zahlen („184 Tage, also 1 104 Cent statt des Vollbetrags von 2 191 Cent“), das Theorem `gemeinde_start_juli` (Z. 41–43) beweist jedoch nur die strenge Ungleichung `(⟨2000, 0, 365⟩ : Gemeinde).beitragAufnahmeTag 182 < (⟨2000, 0, 365⟩ : Gemeinde).beitragGanzCent`, nicht die genannten Beträge oder die Tageszahl `184`.

### 12. `AustrianLawLean/Fragen/Rettungsdienst.lean` — `mutwilliger_notruf` (Zeilen 48–53)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 17 Abs 1 lit a TRDG
- **Nicht mitbewiesener Teil und fehlende Annahme:** Die Antwort behauptet eine Doppelaussage: „Ja, eine Verwaltungsübertretung nach § 17 Abs 1 lit a TRDG **mit einer Geldstrafe bis 5 000 Euro**.“ Das Theorem `mutwilliger_notruf` (Z. 51–52) beweist jedoch nur `(⟨.alarmierung, .ja, false⟩ : Tat).ergebnis = .verwaltungsuebertretung` und schließt `hoechststrafeCent` bzw. `strafeZulaessig` nicht mit ein. Zudem erwähnt die Frage nur „einen Rettungswagen gerufen“, ohne als Annahme festzuhalten, dass der *öffentliche* Rettungsdienst (§ 17 Abs 1 lit a TRDG) alarmiert wurde.

### 13. `AustrianLawLean/TRDG/Strafen.lean` — `## Nicht modelliert` zu § 17 Abs 4 TRDG (Zeilen 15, 51)
- **Klasse:** 3
- **Fundstelle im Gesetzestext:** § 17 Abs 4 TRDG („Die Geldstrafen fließen dem Land Tirol für Zwecke des Rettungswesens zu.“)
- **Irreführende Angabe:** `## Nicht modelliert` (Z. 51) nennt „Die Verwendung der Geldstrafe (§ 17 Abs 4) **außer der Feststellung, dass sie dem Land zufließt**.“ Im Lean-Code (Z. 58–136) ist § 17 Abs 4 jedoch überhaupt nicht modelliert — auch nicht der Empfänger Land Tirol.

---

## Klasse 4 — Kleinere Unschärfen

### 14. `AustrianLawLean/TRDG/Strafen.lean` — `## Befunde`, `strafbar_nur_bei_ja` und `offen_bleibt_offen` (Zeilen 32–34, 100–111)
- **Klasse:** 4
- **Fundstelle im Gesetzestext:** § 17 Abs 1 TRDG
- **Unvollständiger Bezeichnerverweis / fehlendes allgemeines Theorem:** Der erste Befund (Z. 32–34) verweist nur auf `strafbar_nur_bei_ja`, behauptet aber zusätzlich: „Bei ‚nein‘ liegt keine Übertretung vor; bei ‚offen‘ bleibt das Ergebnis offen und wird nicht als straflos ausgegeben.“ Der Fall `offen` wird durch `offen_bleibt_offen` (Z. 108–111) bewiesen, das in `## Befunde` nicht genannt ist; für `t.wertung = .nein → t.ergebnis = .keinTatbestand` fehlt ein allgemeines Theorem (es gibt nur ein einzelnes `example` für `.bezeichnung` in Z. 131).

### 15. `AustrianLawLean/TRDG/Kosten.lean` — `aliquot_unter_voll` und `aliquotTage` (Zeilen 36–37, 85–88, 123–125, 159–161)
- **Klasse:** 4
- **Fundstelle im Gesetzestext:** § 18 Abs 2 TRDG
- **Überschrift und unvollständige Randabsicherung:**
  - In `## Befunde` (Z. 36) spricht die fettgedruckte Überschrift von „bleibt **unter** dem Vollbetrag“ (suggeriert `<`), während `aliquot_unter_voll` (Z. 124–125) `≤` beweist (für Tag 1 gilt Gleichheit; der Folgesatz formuliert korrekt „nie mehr als den Vollbetrag“).
  - Bei `aliquotTage` (Z. 85–88) ist nur die obere Grenze (`365` vs. `366`, Z. 161) beidseitig als Beispiel abgesichert, nicht die untere Grenze (`0` vs. `1`). Zudem liefert `aliquotTage` bei ungültigen Eingaben (`aufnahmeTag = 0` oder `aufnahmeTag > tage`) stillschweigend `0`.
  - Vorschlag für die fehlende Randabsicherung: `example : aliquotTage 365 0 = 0 ∧ aliquotTage 365 1 = 365 := by decide`.

### 16. `AustrianLawLean/TRDG/Einsatz.lean` (Zeilen 90–108) und `AustrianLawLean/TRDG/Strafen.lean` (Zeilen 98–111) — Definitionsentfaltungen
- **Klasse:** 4
- **Fundstelle im Gesetzestext:** § 2 Abs 1–2 TRDG; § 17 Abs 1 und 3 TRDG
- **Fehlende Ausweisung im Docstring:** Die Sätze `notfall_vorrang`, `krankentransport_nie_notfall`, `intensiv_ausnahme` (`Einsatz.lean`) sowie `strafbar_nur_bei_ja`, `versuch_wie_vollendung`, `offen_bleibt_offen` (`Strafen.lean`) entfalten lediglich die zugrundeliegende Definition (`leistung` bzw. `Tat.ergebnis`, teils per `rfl`), ohne dass dies gemäß Prüfstandard im jeweiligen Docstring ausgewiesen ist.

---

Funde: Klasse 1: 2, Klasse 2: 3, Klasse 3: 8, Klasse 4: 3

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 1) `beitrag_monoton_hauptwohnsitze`, Docstring | Richtig erkannt: Der Docstring war falsch. Jetzt „sinkt nie, wenn Hauptwohnsitze hinzukommen“; Befund umformuliert (`AustrianLawLean/TRDG/Kosten.lean`). |
| 2 (Klasse 1) `beitrag_tage_fallend` | Richtig erkannt: falsche Richtung. Satz entfernt, weil der Befund mit der Tageszahl bei Nächtigungen nicht ohne Beweis zu halten war; stattdessen `beitrag_ohne_naechtigung` (Beitrag unabhängig von der Tageszahl, wenn keine Nächtigungen). |
| 3 (Klasse 2) Zähler der EWG | Teilweise übernommen: Das Modell rechnet jetzt `Hauptwohnsitze + Nächtigungen / Tage`, also die Lesart des Reviewers (Nächtigungen durch Tage). Der Wortlaut lässt auch die ganze Summe durch die Tage zu; diese Lesart und ihre Folgen (rund 22 Euro statt 8 000 Euro für 2 000 Hauptwohnsitze) stehen in `Lesarten und Anwendungen` und in der Übergabe als offen. Materialien nicht geprüft. |
| 4 (Klasse 2) `gemeinde_start_juli` Zahlen | Behoben: Vollbetrag 800 000 Cent, aliquot 403 287 Cent; der Satz beweist beide Zahlen und die Ungleichung (`AustrianLawLean/Fragen/Rettungsdienst.lean`). |
| 5 (Klasse 2) Docstring `leistung` | Behoben: Docstring sagt jetzt, dass die Intensiv-Ausnahme nicht greifen darf (`AustrianLawLean/TRDG/Einsatz.lean`). |
| 6 (Klasse 3) Befunde „steigt“ | Behoben: „sinkt nie“ / „wächst“ mit schwacher Monotonie; Tageszahl-Satz entfernt (Fund 2). |
| 7 (Klasse 3) § 10 nicht modelliert | Behoben: § 10 aus Titel, Befunden und Normenliste genommen; im Dateikopf unter Nicht modelliert genannt. |
| 8 (Klasse 3) `intensiv_ausnahme` Befund | Behoben: Befund nennt nur den Krankentransport; Notfallpatienten bleiben über `notfall_vorrang`. |
| 9 (Klasse 3) Begleitung und Rettungsmittel fehlen | Behoben: Feld `begleitetMitRettungsmittel` und Satz `krankentransport_braucht_begleitung`; Beispiel Taxi. |
| 10 (Klasse 3) Dialyse-Antwort ohne Annahme | Behoben: Annahme (Rettungsfahrzeug, Sanitäter) genannt, Taxi-Frage ergänzt. |
| 11 (Klasse 3) Zahlen in der Gemeinde-Frage | Behoben (Fund 4). |
| 12 (Klasse 3) `mutwilliger_notruf` | Behoben: Satz beweist auch `strafeZulaessig 500000`; Annahme öffentlicher Rettungsdienst. |
| 13 (Klasse 3) § 17 Abs 4 | Behoben: Befund korrigiert, nicht modelliert. |
| 14 (Klasse 4) Strafen Befund | Behoben: `nein_kein_tatbestand` ergänzt, Befund nennt beide Sätze. |
| 15 (Klasse 4) aliquot Randabsicherung | Behoben: Beispiel mit Grenzen 0, 1, 365, 366; Befund-Wortlaut „höchstens“. |
| 16 (Klasse 4) Ausweisung der Entfaltungen | Teilweise: die reinen Entfaltungen (`nein_kein_tatbestand`, `versuch_wie_vollendung`, `offen_bleibt_offen`) sind als „ausgewiesen“ gekennzeichnet. |

Nach der Überarbeitung: `lake build` der vier Module grün; `tools/zitate.py` OK; keine Gegenprobe mit einem zweiten Review-Lauf.
