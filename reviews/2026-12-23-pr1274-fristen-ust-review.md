# Review PR #1274, Teil A (UStG, PartG, ElAbgG, ErdgasAbgG, Energieabgaben/Gemeinsam, WKlG)

Stand 23. 12. 2026. Nur gelesen; nichts geändert, nichts gebaut.

Ergebnis: **K1: 1, K2: 4, K3: 2, K4: 4.**

## 1. Normen

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 11 Abs 6 UStG | `kleinbetrag`, `Sonderfall.schliesstAus` | „Besteht nach Abs. 1 eine Verpflichtung … für im übrigen Gemeinschaftsgebiet ausgeführte Lieferungen und sonstige Leistungen, ist eine vereinfachte Rechnungsausstellung ausgeschlossen. Das gilt auch in den Fällen des § 19 Abs. 1 zweiter Satz und des § 19 Abs. 1c, wenn …“ | richtig; K2-4, K3-1, K3-2 |
| § 11 Abs 1 Z 2a, Art 11 Abs 5, Art 25 Abs 4 | `sonderfall` | „In diesen Fällen kommt Abs. 6 nicht zur Anwendung.“; „§ 11 Abs. 6 gilt nicht für Rechnungen über innergemeinschaftliche Lieferungen, Rechnungen gemäß Abs. 1 Z 4 und für Rechnungen gemäß Art. 25 Abs. 4.“ | richtig |
| § 11 Abs 1a UStG, Art 11 Abs 2 | `mangelVoll`, `schuldetEmpfaenger` | kein gesonderter Steuerausweis bei Schuld des Empfängers; UID beider Unternehmer | richtig; Texte K4-1 |
| § 12 Abs 1 UStG | `Vorsteuer.abzug`, `nichtModelliert` | Z 1: „gesondert ausgewiesene Steuer“; Z 3: Beträge nach § 19 | richtig |
| § 6 Abs 7 PartG | `rueckerstattungEnde`, `spendenRueckgabeRechtzeitig` | „spätestens vier Monate nach Erhalt dem Spender rückzuerstatten“ | K1-1, K2-1 |
| § 5 Abs 8 ElAbgG, § 6 Abs 6 ErdgasAbgG | `antragEnde`, `antragRechtzeitigLesarten` | „bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs“ | K2-2 |
| § 8 Abs 6, 8, 13 WKlG | `untersagungRechtzeitigW`, `einwendungRechtzeitigW`, `ausgangNachLesarten` | „binnen drei Monaten“, „bis längstens drei Monate nach dem Baubeginn“, „binnen zwei Jahren“ | K2-3 |

## Zu den Fragen

**2. § 11 Abs 6.** Die Ausschlüsse sind am Text vollständig (§ 11 Abs 1 Z 2a, Abs 6 letzte zwei Sätze, Art 11 Abs 5, Art 25 Abs 4; § 27 Abs 4 enthält keinen; § 19 Abs 1a, 1b, 1d, 1e sind zu Recht nicht ausgeschlossen). Die neuen Fälle von `Sonderfall` passen zu diesen Normen. Die Voreinstellung `.keiner` ist eine stille Annahme (K2-4).

**3. Übriges Gemeinschaftsgebiet, `nichtModelliert`.** Beides passt zu § 11 Abs 1a Satz 3 und § 12 Abs 1. Die Aufrufer (`RechnungUndTarif`, `Belegformen`, `Pruefungen/Rechnung`) behandeln das neue Ergebnis bzw. die neuen Fälle. `RechnungUndTarif` bildet die Fälle weiter über `reverseCharge` statt über `sonderfall` ab; ein falsches Ergebnis habe ich dabei nicht gefunden.

**4. Fristen auf freien Tagen.** PartG: Das Verfahren ist keines nach AVG oder BAO, die Partei hat eine gesetzliche Handlungsfrist; Art 5 EuFrÜb (K2-1). Elektrizitäts- und Erdgasabgabe: Abgabenverfahren, § 108 Abs 3 BAO (K2-2). WKlG: AVG-Verfahren (K2-3). Zum Vergleich: `EStG/BetrieblicheMeldung` und `BAO/Beschwerde` wenden § 108 Abs 3 BAO direkt an; `UStG/Meldepflicht` führt den Verschiebungsrahmen als Parameter. Die Issues: #1158 und #1167 sind so umgesetzt, wie die Issue-Texte es verlangen (`offen`, solange keine Entscheidung belegt ist); die Einwände K2-1 und K2-2 richten sich auch gegen diese Vorgabe. #1173: Lesarten und Wochenendbeispiel sind da, `ausgang` selbst verschiebt weiterhin nicht. #1045: erledigt, mit K2-4 und K3-1.

**5. Umbau.** `ausgang` = `ausgangMit id id id`, `einreichungWirksam` = `einreichungWirksamMit id`: am Diff unverändertes Verhalten. `antragEnde` ist nur verschoben, die Verweise sind nachgezogen. Tote Annahmen habe ich nicht gefunden.

## K1

### K1-1 PartG: Antwort zur Rückerstattung für Spenden vor 2023
`AustrianLawLean/PartG/Spenden.lean:177` (Kopf Zeile 7)

§ 16 Abs 11 PartG (`NOR40279745`): „§ 6 Abs. 1; § 6 Abs. 1a; § 6 Abs. 2, 3, 5, 6, 7, 8 und 9 … in der Fassung des Bundesgesetzes BGBl. I Nr. 125/2022 treten mit 1. Jänner 2023 in Kraft.“
Fassung davor (`NOR40215553`), § 6 Abs 7: „Nach Abs. 1a, 5 und 6 unzulässige Spenden sind von der Partei unverzüglich, spätestens mit Einreichung des Rechenschaftsberichts für das betreffende Jahr, an den Rechnungshof weiterzuleiten.“

`spendenRueckgabeRechtzeitig` antwortet für jeden Tag des Erhalts mit `ja`/`offen`/`nein`, etwa für eine Spende von 2021, obwohl es damals weder eine Rückerstattung noch eine Viermonatsfrist gab. Der Kopf nennt keinen Geltungsbeginn.
**Vorschlag:** Geltungsbeginn im Kopf nennen und für Erhalt vor dem 1. 1. 2023 „nicht modelliert“ liefern, mit Grenztest 31. 12. 2022 / 1. 1. 2023. Die Behandlung von Spenden kurz vor dem Stichtag am Text prüfen (auch § 15a Abs 3).

## K2

### K2-1 PartG: `offen`, obwohl der Text von Art 5 EuFrÜb entscheidet
`AustrianLawLean/PartG/Spenden.lean:174-178`

Art 5 EuFrÜb verlängert eine Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“, wenn sie an einem Samstag, Sonntag oder Feiertag endet; Art 1 Abs 1 erfasst gesetzliche Fristen des Verwaltungsrechts. `Grundlagen/Fristende` hält selbst fest: „Ein Fristende auf einem Sonntag oder Feiertag ist bei Verjährungs-, Erklärungs- und Zahlungsfristen nicht mehr als Lesart zu führen“. Die Rückerstattung ist eine Zahlung oder Leistung bis zu einem Termin.
**Vorschlag:** Ende nach `Regel.art5` rechnen; `offen` nur, wo Art 5 selbst offen ist (Karfreitag). Wird an #1158 festgehalten, begründen, was am Wortlaut zweifelhaft ist.

### K2-2 Energieabgaben: zwei Antworten für dieselbe Frist
`AustrianLawLean/Energieabgaben/Gemeinsam.lean:114-120`, `AustrianLawLean/ElAbgG/Jahresabrechnung.lean:283`, außerdem `Gemeinsam.lean:101`

§ 108 Abs 3 BAO: „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Für einen Antrag am 2. 1. 2029 (Verwendung 2027) sagt `antragRechtzeitigLesarten` `offen`, `bahnAntragsendeEffektiv` nimmt die Verschiebung an (rechtzeitig), das alte `antragRechtzeitig` 2027 2029 sagt `false`. Der Wortlaut erfasst „eine Frist“; auch Art 5 EuFrÜb würde den Sonntag verschieben.
**Vorschlag:** `ja` bis zum verschobenen Ende, beide Module gleich; `antragRechtzeitig` entfernen oder für freie 31. Dezember nicht mit `nein` antworten lassen.

### K2-3 WKlG: `offen`, obwohl beide Einordnungen den Samstag verschieben
`AustrianLawLean/WKlG/Verfahren.lean:97-102`, `:357`, `:361`

§ 33 Abs 2 AVG verschiebt ein Fristende an Samstag, Sonntag, Feiertag auf den nächsten Werktag. Ist die Frist materiellrechtlich, gilt nach VwGH 95/18/0786 (im Projekt zitiert) „nicht … § 33 Abs. 2 AVG, wohl aber Art. 5“ EuFrÜb, der ebenfalls verschiebt. Außerdem VwGH 28. 3. 2019, Ra 2018/14/0286, Rechtssatz L03: „§ 33 Abs. 2 AVG sieht vor, dass sich der Ablauf einer Frist, die an einem Samstag, Sonntag oder Feiertag endet, bis zum Ende des nächsten Werktages verlängert. Mangels gegenteiliger gesetzlicher Anordnung, gilt diese Bestimmung auch für von der Behörde einzuhaltende Fristen“. Die Entscheidung fehlt; die Suche, unter deren Treffer sie fallen kann, ist als „nicht ausgewertet“ (158 Treffer) vermerkt.

Folge: Für die Untersagungsfrist (Abs 6) und die Einwendungsfrist (Abs 8) ist am Samstag/Sonntag-Ende kein Weg ersichtlich, auf dem das Ende nicht rückt. `ausgang` (und damit `Fragen/Kleingarten`) rechnet trotzdem unverschoben und kann am freien Tag nach dem rechnerischen Ende `giltAlsBewilligt` liefern.
**Vorschlag:** Die Verschiebung für Abs 6 und 8 anwenden, Ra 2018/14/0286 nennen; `offen` nur für 24. Dezember/Karfreitag und, falls begründet, für Abs 13.

### K2-4 Stille Voreinstellung `sonderfall := .keiner`
`AustrianLawLean/UStG/Rechnung.lean:242`

Wer den Sachverhalt nicht angibt, erhält die günstige Antwort: Die Kleinbetragsrechnung über eine innergemeinschaftliche Lieferung gilt als ordnungsgemäß. Die Ratsche erfasst nur `Bool`- und `Option`-Voreinstellungen. **Vorschlag:** Feld ohne Voreinstellung.

## K3

### K3-1 Widersprüchliche Eingabe wird nicht abgefangen
`AustrianLawLean/UStG/Vorsteuer.lean:243-250`

`reverseCharge := true` zusammen mit `sonderfall := .innergemeinschaftlicheLieferung` ergibt über `schuldetInland` „abziehbar“ ohne Rechnung; beides zugleich gibt es nicht. **Vorschlag:** die Fälle in einem Typ zusammenführen oder ein eigenes Ergebnis für widersprüchliche Eingaben, mit Test.

### K3-2 Kein Geltungsbeginn je Modul
`AustrianLawLean/UStG/Rechnung.lean:4`, `AustrianLawLean/Energieabgaben/Gemeinsam.lean`, `AustrianLawLean/WKlG/Verfahren.lean:8`

Die Ausschlusssätze des § 11 Abs 6 („Besteht nach Abs. 1 …“) fehlen in der Fassung zum 31. 12. 2012 und stehen ab 1. 1. 2013 im Text; die Köpfe sagen nicht, ab wann die Antworten gelten. Bei WKlG § 8 Abs 6, 8, 13 habe ich gegenüber der Fassung vom 1. 6. 2022 keine Änderung gesehen (geändert: Abs 2 und 3). Zu PartG siehe K1-1. **Vorschlag:** je Kopf „gilt für Sachverhalte ab …; davor nicht modelliert“.

## K4

- **K4-1** `AustrianLawLean/Pruefungen/Rechnung.lean:44` und `:429`: „nicht bei Steuerschuld des Empfängers“ für den Steuerbetrag; er entfällt im Modell auch bei innergemeinschaftlicher Lieferung, neuem Fahrzeug und Dreiecksgeschäft. Ebenso UID und Hinweis. Bedingungstexte ergänzen.
- **K4-2** `AustrianLawLean/Pruefungen/Rechnung.lean:286`: „nur nicht bei Leistungen im übrigen Gemeinschaftsgebiet“ nennt die Sonderfälle nicht.
- **K4-3** `CORRECTIONS.md:54`: Die Zeile nennt weder das neue `Vorsteuer.Ergebnis.nichtModelliert` noch die verlangte UID in den EU-Fällen. Ergänzen.
- **K4-4** `AustrianLawLean/ElAbgG/Jahresabrechnung.lean:40`: „eine Entscheidung zu dieser Frist gibt es nicht“; belegt ist nur „nicht gefunden“, mit Angabe der Suche.

## A bis E

- **A:** K1-1, K3-2. Art 11 Abs 5 und § 11 Abs 1 Z 2a habe ich nur in der geltenden Fassung gelesen.
- **B:** K2-4, K3-1. Grenztests zu den Wochenendfällen sind vorhanden. Die neuen Satznamen, die ich geprüft habe, sind eindeutig.
- **C:** Die Aussage, zu § 6 Abs 7 PartG sei nichts gefunden, hält der Stichprobe stand (Volltextsuche „§ 6 Abs 7 PartG“: 2 Treffer, beide zur Weiterleitung, keine zur Fristberechnung). WKlG: siehe K2-3.
- **D:** Gesetzesseiten für UStG, ElAbgG, ErdgasAbgG, PartG, BAO und WKlG sind vorhanden. In den geänderten Zeilen keine lokalen Pfade gefunden. `frage_untersagung_samstag` hängt an K2-3.
- **E:** `stellen.py --streng` 0 Fehler; `hinweise.py` 0 Fehler (203 Hinweise); `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` grün. `zitate.py --offline` über die geänderten Dateien meldet 3 nicht gefundene Zitate (`Pruefungen/Rechnung.lean:18`, zweimal `UStG/Vorsteuer.lean:74`), alle in Zeilen, die der PR nicht ändert; 11 Dokumente fehlen im Zwischenspeicher.

## Nicht geprüft

- Lean-Übersetzung, Beweise, Mutation, Gate (Auftrag).
- VwGH Ra 2022/04/0026 (in #1059 genannt); ob § 108 Abs 3 BAO in Entscheidungen zu Fallfristen anders behandelt wird (nur eine Rechtssatzsuche, 0 Treffer, und wenige Trefferlisten, Volltexte nicht gelesen).
- BFG und BVwG; die Aussagen zu Rechtssätzen im UStG-Kopf.
- Art 5 EuFrÜb für § 8 Abs 13 WKlG.
- `stand/`-Einträge nur auf Vorhandensein, nicht Paragraph für Paragraph.
- WrTHG, Hundehaltung, WrGarG (anderer Agent).
