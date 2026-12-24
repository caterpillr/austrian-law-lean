# Review: EuWO, Wahlablauf (24. 12. 2026, zweite Gegenprüfung)

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung`, nur gegen gespeicherte RIS-Seiten; kein Build, keine
Änderung am Code. Keine Rechtsauskunft.

## Antworten aus dem Text (vor dem Vergleich), Wahltag 9. Juni 2024, Stichtag 26. März 2024

Einsicht 16. bis 25. April (verkürzt ab 19. April); Entscheidung § 18 bis 1. Mai; Ausfolgung § 15 Abs 5 vom 18. bis
27. Mai; Wahlkarte schriftlich bis 5. Juni, mündlich bis 7. Juni 12 Uhr; Weiterleitung Pflicht bis 3. Juni, außerhalb
EWR und Schweiz bis 31. Mai (Einheit stets 3. Juni); Briefwahl bis 9. Juni 17 Uhr; Auskunft bis 8. Juli. Kein
Fristende wird verschoben (§ 84 Abs 1). Diese Grenzen stimmen mit dem Modell überein.

## Ergebnis

Klasse 1: keine. Klasse 2: ein Fund. Klasse 3: keine. Klasse 4: vier Punkte.

## Klasse 2

### 1. Wer sein Mandat zurücklegt, wird sofort für dieses Mandat wieder berufen
`EuWO/Nachruecken.lean`: `nachrueckerReihe`, `berufen`, `berufenBei`; `## Lesarten`, zweiter Punkt.

§ 81 Abs 2: „Nicht gewählte Bewerber werden von der Bundeswahlbehörde berufen.“ § 77 Abs 9 spricht ebenso von „Nicht
gewählten Bewerbern“. `nachrueckerReihe` schließt nur die aus, die gerade ein Mandat innehaben oder gestrichen sind.
Wer gewählt war und zurücklegt, steht nicht mehr in `mandat` und ist wieder der Erste.

Gegenbeispiel: Die Partei hat ein Mandat, Listenplatz 3 (Index 2, 60 Vorzugsstimmen) hat es inne und legt es zurück.
`berufen 1000 [10, 0, 60, 20] [] [] [] = some 2`: berufen wird, wer das Mandat eben aufgegeben hat. Der Docstring
nennt das Ergebnis „die nicht gewählten Bewerber“.

§ 81 Abs 1 hält Zurückgetretene auf der Liste; ob sie bei einer späteren Erledigung berufen werden können, ist eine
Lesart. „Der Text schließt das nicht aus“ übergeht „Nicht gewählte“ in Abs 2. Für die eigene, gerade frei gewordene
Stelle trägt die Lesart jedenfalls nicht.

Vorschlag: Eingabe für den, dessen Mandat erledigt ist (nie berufen), dazu die früher Zurückgetretenen als eigene
Eingabe mit offenem Ausgang oder als ausdrücklich benannte Lesart mit Gegenlesart; ein Beispiel dazu.

## Klasse 4

1. `EuWO/Wahlkarte.lean`, `z5` (`.hinterlegtGemeinde`): Ohne Uhrzeit ergibt eine Hinterlegung am zweiten Tag vor dem
   Wahltag immer `.nein`. Die Feststellung nach § 28 Abs 6 läuft an diesem Tag „nach 17.00 Uhr“; eine spätere
   Hinterlegung erfasst sie nicht mehr, was der Docstring sonst als offen führt. Annahme nennen.
2. `EuWO/Wahlkarte.lean`, `weiterleitung`: Der Docstring nennt die Annahme der Vorlage (`BPraesWG.Briefwahl`) nicht,
   dass die Karte vor dem Wahltag bei der Stelle einlangt; mit `.ja` kommt auch danach `zulaessig` heraus.
3. `EuWO/Waehlerverzeichnis.lean`, `## Befunde`, dritter Punkt: Die Aussage zum Anfechtungsverfahren steht bei
   `verzeichnisErfuellt`; sie stammt aus VfGH WI2/2014, nicht aus der Definition. Dort die Entscheidung nennen.
4. `EuWO/Wahlkarte.lean`: § 46 Abs 2 Sätze 1 bis 5 (darunter Abgabe durch Überbringer) und § 27 Abs 1 Sätze 12 und 13
   (Inhalt des Besuchsersuchens, Bestätigung bei Gewahrsam) haben weder `@key` noch Eintrag unter `## Nicht modelliert`
   (`tools/stellen.py` warnt).

## Ohne Befund

§§ 12 bis 18, 20, 21, 23 (Zahlen, Grenzen, Zeiträume); § 26; § 27 Abs 1, Abs 5 Z 2 und 4, Abs 7; § 28 Abs 1; die neun
Gründe des § 46 Abs 3; §§ 62 bis 65 in `pruefe`, `vorzugsstimme`, `kuvert` (mit beschriftetem Kuvert); § 79 Abs 2 bis
4; die acht Fragen. Aus dem Prüfblatt die Zeilen §§ 19, 22 und 25 („no effect“) nachgelesen: halten.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2 | `nachrueckerReihe`, `berufen`, `berufenBei` haben die Eingabe `ausscheidend` (nie berufen); Beispiel `ausscheidender_nicht`; früher Zurückgetretene als Lesart mit Gegenlesart. |
| 4.1 | Annahme zur fehlenden Uhrzeit im Docstring von `z5`. |
| 4.2 | Annahme im Docstring von `weiterleitung`. |
| 4.3 | Befund nennt VfGH WI2/2014. |
| 4.4 | § 46 Abs 2 Sätze 1 bis 5 und § 27 Abs 1 Sätze 12, 13 unter „Nicht modelliert“. |
