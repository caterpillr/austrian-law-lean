# Review: Strafrahmen Elektrizität Salzburg (§ 73) und Vorarlberg (§ 62)

## Prüfumfang
Vier neue Dateien gegen `LSB40025590`, `LVB40043884`, §§ 30 und 77c (Salzburg) und § 64e (Vorarlberg); eigene Einstufung vor dem Lesen des Modells; kein Lean-Build.
Nicht geprüft: die Vergleiche mit den Altfassungen `LSB40021049` und `LVB40037741` und die Angaben zur Judikatursuche.

## Befunde

1. **Klasse 1.** `SbgLEG/Strafen.lean`: `rahmen .z6a30`, `sbg_klein_mindest_nur_z6a30`, Befund 2, `example : rahmen .z6a30 0`; `Fragen/ElektrizitaetLaender.lean`: `frage_sbg_erzeuger_mindest`.
   Das Modell gibt für § 30 Abs 3 die Mindeststrafe von 10 000 € unabhängig von der Kundenzahl.
   § 73 Abs 3 Satz 2: „gemäß Abs 1 Z 6a betreffend § 30 Abs 3 oder gemäß Abs 1 Z 6b durch Unternehmen, an deren Netz mindestens 100.000 Kunden angeschlossen sind, sind mit einer Mindeststrafe von 10.000 € zu ahnden“.
   Der Zusatz „durch Unternehmen …“ bezieht sich nach dem Satzbau auf beide Glieder (wie in Satz 3). „betreffend § 30 Abs 3“ schränkt nur die Z 6a ein.
   Unter 100 000 Kunden gilt daher 0 bis 30 000 €. Die Antwort „Ja … unabhängig von der Kundenzahl“ ist dann falsch.
   Auch der Befund „nur § 30 Abs 3 hat ohne Großnetz eine Mindeststrafe“ ist falsch: Ohne Großnetz hat keine Tat eine Mindeststrafe.
   Die abweichende Lesart ist nirgends als Lesart ausgewiesen; der Kopfsatz unter „Lesart“ lässt sich sogar im richtigen Sinn lesen.
   Gegenargument: § 30 Abs 3 trifft Erzeuger, nicht Netzbetreiber. Wer die Lesart des Modells halten will, muss sie benennen und die Gegenlesart zeigen (oder `.offen`).
   Die Frage nennt zudem die Voraussetzung des § 30 Abs 3 nicht (Erzeugungsanlage mit Engpassleistung von mehr als 5 MW).

2. **Klasse 2.** `frage_sbg_netzzugang_klein`: Die Fundstelle „§ 73 Abs 2 und Abs 3 Z 6“ gibt es so nicht (Abs 3 hat keine Z 6); richtig ist § 73 Abs 1 Z 6 und Abs 2.

3. **Klasse 2.** `frage_sbg_netzzugang_gross`: Die Frage sagt „mehr als 100 000 Kunden“, der Satz rechnet genau 100 000; der Text sagt „mindestens 100.000“.

4. **Klasse 2.** Beide Module, „Nicht modelliert“, und `frage_sbg_netzzugang_gross` („muss … mindestens 50 000 Euro zahlen“): Die außerordentliche Milderung nach § 20 VStG (Unterschreiten der Mindeststrafe) ist nirgends genannt.
   § 20 VStG wurde für dieses Review nicht nachgelesen.

5. **Klasse 2.** `VbgEWG/Strafen.lean`: Der Kopf sagt „Das Modul gilt für Taten ab 1. März 2024“ (ebenso der Kopf der Fragen), `rahmenAm` liefert aber Werte ab 3. April 2019 (§ 64e: Inkrafttreten der Novelle 1. März 2024).

6. **Klasse 2.** `VbgEWG/Strafen.lean`, „Geltungsbeginn“: „§ 45 Abs. 11“ steht in „…“, ist aber kein Wortlaut; § 62 Abs 1 lit p lautet „§ 45 Abs. 3 bis 6, 8, 10 oder 11“.

7. **Klasse 2.** `VbgEWG/Strafen.lean`, „Nicht modelliert“: „lit j und r gegen Abs 3: … gerechnet“ gehört nicht in diese Liste.

8. **Klasse 2.** `VbgEWG/Strafen.lean`, „Rechtsprechung“: „zwei Treffer“, genannt ist nur eine Entscheidung.

9. **Klasse 2.** `SbgLEG/Strafen.lean`, „Nicht modelliert“: Die Aufzählung „Z 1 bis 1c, 2 bis 2d, 4 bis 9“ und „Z 7 bis 19“ lässt Z 3 aus und führt Z 7 bis 9 doppelt.

## Ohne Befund
- Vorarlberg: alle Buchstaben a bis x sind richtig zugeordnet (Abs 2, 3, 4), Beträge und Schwelle stimmen; die Lesart zu Abs 4 ist ausgewiesen und richtig angewandt.
- Salzburg: alle Ziffern sind vorhanden; abgesehen von Befund 1 stimmen die Rahmen.
- Ungleichungsrichtungen der Sätze („nie milder“, „keine Höchststrafe über …“) passen zu den Docstrings.
- Geltungsbeginn § 77c Abs 1 und § 64e entspricht dem Text; alle Fragen beginnen mit Ja/Nein und nennen das Land.

## Ergebnis
Klasse 1: 1. Klasse 2: 8.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1) | Lesart geändert: der Zusatz „durch Unternehmen … 100.000 Kunden“ gilt für Z 6a betreffend § 30 Abs 3 und für Z 6b; `rahmen .z6a30` nur bei Großnetz mit Mindeststrafe. Gegenlesart im Kopf benannt, nicht gerechnet. `sbg_klein_mindest_null` (vorher `…_nur_z6a30`), Beispiele und Frage angepasst. |
| 2 | Fundstelle in der Frage auf § 73 Abs 1 Z 6 und Abs 2 korrigiert. |
| 3 | Frage auf „mindestens 100 000 Kunden“ umgestellt. |
| 4 | Außerordentliche Milderung (VStG § 20) und Unterschreiten der Mindeststrafe in beiden „Nicht modelliert“ und in den Fragen genannt. |
| 5 | Kopf von `VbgEWG/Strafen.lean` nennt jetzt den Rechnungsbeginn 3. April 2019 (`rahmenAm`) und die geltende Fassung ab 1. März 2024. |
| 6 | „§ 45 Abs. 11“ nicht mehr in Anführungszeichen; Umschreibung ohne Wortlaut. |
| 7 | Zeile „lit j und r gegen Abs 3“ aus „Nicht modelliert“ gestrichen. |
| 8 | „zwei Treffer“ durch „eine Entscheidung (in zwei Zeilen der Liste)“ ersetzt. |
| 9 | Aufzählung „Nicht modelliert“ neu gefasst (Z 1 bis 1c, 2 bis 2d, 4 bis 9, 10 bis 19); Z 3 und 6 sind gerechnet. |
