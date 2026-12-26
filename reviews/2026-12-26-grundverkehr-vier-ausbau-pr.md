# Semantisches Review vom 26. Dezember 2026: Grundverkehr-Ausbau in vier Ländern, Durchsicht vor dem Pull Request

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine
Rechtsauskunft.

## Gegenstand und Prüfumfang

Die Module `Erwerber` und `Zwangsversteigerung` zu den Grundverkehrsgesetzen von Oberösterreich, Burgenland,
Niederösterreich und Kärnten, `Grundlagen/GrundverkehrNeutermin.lean`, `Fragen/GrundverkehrAusbau.lean` und die Nachträge
in den früheren Modulen. Zuerst Gesetzestext, Fragen und Signaturen gelesen, dann die Modelle, zuletzt die zwei früheren
Reviews samt ‚Erledigung‘. Der Bau wurde nicht durchgeführt; Gegenbeispiele sind aus den Definitionen abgelesen.

Rechtsprechung wiederholt: ‚NÖ GVG 2007 §3‘ (VwGH, 99 Rechtssätze wie angegeben), ‚GVG Krnt 2002 §10‘ (VwGH, 9 wie
angegeben), ‚Bgld GVG 2007 §4‘ (VwGH, 0). Zusätzlich LVwG Niederösterreich zu § 3: LVwG-AV-1093/001-2021 vom
13. 6. 2022 sagt, die Fähigkeiten seien durch fachliche Ausbildung und durch praktische Tätigkeit zu belegen. Das stützt
`noe_verlangt_ausbildung` und `noe_verlangt_taetigkeit` und könnte im Kopf stehen.

## Erledigung der früheren Funde

Nachgeprüft, ohne Beanstandung: `landForstGrundstueck` und `bebaut_nie_ja` (Widmungen, lit b, lit c, Eisenbahnbuch),
`anteilsgenehmigung` (Rechtsform, Mehrheit, Schwellen der Z 2, Ausnahme als `Wertung`), `untersagenAbs3` (Absehen nach
Abs 2, Anbot der Person nach Z 1, Bindung und Aufgabenerfüllung, Frist), `juristische_person_kein_landwirt`,
`zulassung_ohne_z1`, `scheidungsfrist` vor der Rechtskraft, `interessent` mit Anmeldung, `terminAbzuberaumen`,
`agrarstrukturGrund`. Offen geblieben ist ein Rest aus Teil 2, Fund 2.3 (unten 4.1).

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 6.** Kein Ergebnis ist in der Richtung verdreht. Vor dem Pull
Request sollten 2.1 und die Klasse 3 erledigt werden; die meisten Punkte sind Docstrings.

## Klasse 2: Widerspruch

**2.1 Satzname sagt das Gegenteil des Satzes.** `NoeGVG/Erwerber.lean`, `noe_kaution_hoechstens_bgld`.
Bewiesen ist `BglGVG.Verfahren.kautionHoechstCent e ≤ k`: Die Höchstgrenze in Niederösterreich ist mindestens so hoch wie
im Burgenland. Der Name liest sich als ‚Niederösterreich höchstens Burgenland‘.
Vorschlag: in `noe_kaution_mindestens_bgld` umbenennen, auch in der Zeile `-- Modultabelle:`, im Befund und in
`site/module.md` (neu erzeugen).

## Klasse 3: Voraussetzung oder Ausnahme fehlt

**3.1 K-GVG: Ausnahme für Bergbau, Sand und Schotter.** `KGVG/Erwerber.lean`, `versagungLitB`.
§ 10 Abs 1 Satz 2: „Ein Widerspruch liegt jedenfalls nicht vor, wenn das Grundstück […] nur vorübergehend bergbaulichen
Zwecken oder dem Abbau von Sand oder Schotter dienen soll oder für diese Zwecke erforderlich ist.“ Ein Nichtlandwirt, der
die Fläche vorübergehend für den Schotterabbau erwirbt, bekommt bei bereitem Nachbarbetrieb `some .ja`. Ob Satz 2 auch
die Fälle des Abs 2 verdrängt, ist eine Auslegungsfrage; das Ergebnis ist also nicht fest. `KGVG/Genehmigung.lean` nennt
Satz 2 als nicht modelliert, das neue Modul nicht.
Vorschlag: Eingabe `abbauZweck : Bool` mit Ergebnis `.offen`, oder mindestens Docstring und ‚Nicht modelliert‘ ergänzen.

**3.2 Oö.: `untersagenAbs3` setzt Abs 1 und Abs 5 stillschweigend voraus.** `OoeGVG/Erwerber.lean`.
Abs 3 gilt nur für Erwerbe nach Abs 1 (mehr als 5.000 m², Selbstbewirtschaftung nicht glaubhaft) und nach Abs 5 nicht für
nahe Angehörige, die Zehnjahresfälle und die Zwangsversteigerung. Die Funktion nimmt nichts davon entgegen und sagt etwa
beim Kauf durch ein Kind des Verkäufers mit Aufstockungsinteressent `some .ja`. Der Docstring sagt nur ‚(nach Abs 1)‘.
Vorschlag: `Erwerb5` und `selbst` als Eingaben wie in `bekanntmachungNoetig`, oder die Voraussetzung samt Abs 5 im
Docstring ausdrücklich nennen.

**3.3 Bgld.: `untersagungZ3` ohne die Ausnahmen des § 5.** `BglGVG/Erwerber.lean`.
§ 4 Abs 3 gilt nur für Erwerbe nach Abs 1, der Genehmigung verlangt, „soweit nicht die Voraussetzungen des § 5
vorliegen“. Beim Erwerb durch einen Miteigentümer (§ 5 Abs 1 Z 8) eines Großbetriebs sagt die Funktion `some .ja`.
Anteil und Pfandrecht haben die Eingabe `ausnahme`, diese Funktion nicht und nennt es auch nicht.
Vorschlag: Eingabe `ausnahme : Bool` wie bei den beiden anderen.

**3.4 Oö.: Postlauf beim Kaufanbot.** `OoeGVG/Erwerber.lean`, `Anbot.eingang`, `anbotTaugt`, Lesart (2).
Das Modul wendet über § 31 Abs 1 Oö. GVG § 32 Abs 2 AVG an. Dann liegt § 33 Abs 3 AVG (Tage des Postlaufs werden nicht
eingerechnet) ebenso nahe. Ein am letzten Tag zur Post gegebenes, später eingelangtes Anbot ergibt fest `.nein`.
Vorschlag: `eingang` als Tag der Aufgabe bzw. Einbringung beschreiben, oder den Postlauf als nicht entschieden unter
Lesart (2) nennen und dafür `.offen` vorsehen.

## Klasse 4: Unschärfen

**4.1 Rechtzeitiger Antrag fehlt.** `BglGVG/Zwangsversteigerung.lean` (Befund und Docstring zu
`ohne_bieter_nur_auf_antrag`), `OoeGVG/Zwangsversteigerung.lean` (Docstring zu `ohne_bieter_erster_zuschlag`), Frage
`bgld_zweiter_termin`. Die Sätze gelten nur mit `ersterVersaeumt = false`. Vorschlag: wie bei der Kärntner Frage ergänzen
(‚Sie haben Ihren Antrag rechtzeitig gestellt‘).

**4.2 Oö. § 5 Abs 5 Z 2.** `Erwerb5.zehnJahreRechteDritter`: Die Ausnahme gilt nur „an landwirtschaftlichen Grundstücken“;
das Wort fehlt im Docstring, bei Wald gäbe die Eingabe sonst zu Unrecht `some .nein`.

**4.3 Fähigkeiten.** `KGVG/Erwerber.lean` und `NoeGVG/Erwerber.lean`, `landwirt`: Beide Gesetze verlangen die Fähigkeiten
‚auf Grund‘ der Tätigkeit bzw. Ausbildung. Docstring der Parameter `taetigkeit` und `ausbildung` um ‚die die nötigen
Fähigkeiten vermittelt‘ ergänzen; ebenso den Kärntner Befund ‚Praktische Tätigkeit oder fachliche Ausbildung reicht‘.

**4.4 NÖ: Verhältnis zu § 6 Abs 1.** Docstring von `versagungZ1`: Nach der Lesart in `NoeGVG/Genehmigung.lean`
(`abs1_traegt`) trägt der Wohnbau- oder Gewerbezweck die Genehmigung trotz Z 1. Darauf verweisen, sonst liest man das
`.ja` als Versagung.

**4.5 NÖ: Frist der Auflage.** `kautionVerfaellt` mit `erfuellt = false` setzt voraus, dass die Frist der Auflage
abgelaufen ist (§ 36 Abs 1 und 2). Im Docstring nennen.

**4.6 NÖ: Kopf.** `NoeGVG/Erwerber.lean`: § 6 Abs 2 Z 1 wird modelliert, fehlt aber in Titel, Dokumentnummern (dort nur § 33
und der Docstring), Zitaten und der Zeile `-- Modultabelle:`.

## Ohne Befund

Schwellen und Grenztage (5.000 m², 2 ha, 15 %, 150 000 Euro, acht Monate, drei Jahre, zwei Jahre samt 29. Februar, Grade
der Verwandtschaft), Geltungstage (vor der Fassung überall `none`), Übergang nach § 39 Abs 3 NÖ GVG, die Ausgänge der
erneuten Versteigerung, die Antworten der Fragen (bis auf 4.1) und die Eindeutigkeit der stichprobenweise geprüften
Satznamen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Satz heißt `noe_kaution_mindestens_bgld`. |
| 3.1 | `versagungLitB` hat die Eingabe `abbauZweck` (§ 10 Abs 1 Satz 2); Beispiel. |
| 3.2 | `untersagenAbs3` hat die Eingabe `abs1Fall`; Beispiel. |
| 3.3 | `untersagungZ3` hat die Eingabe `ausnahme` (§ 5); Beispiel. |
| 3.4 | `Anbot.eingang` und Lesart (2) nennen den Postlauf. |
| 4.1 bis 4.6 | Docstrings, Kopf und Frage ergänzt; § 6 NÖ GVG in Dokumentnummern, Zitaten und Modultabelle-Zeile. |
