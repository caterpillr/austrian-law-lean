# Review: Strafrahmen Salzburg (§ 73 LEG) und Vorarlberg (§ 62 EWG), 31. 12. 2026

Geprüft: `Elektrizitaet/Strafrahmen`, `SbgLEG/Strafen`, `VbgEWG/Strafen`, `Fragen/ElektrizitaetLaender` gegen die
gespeicherten RIS-Texte (`LSB40025590`, `LVB40043884`, ältere Fassungen `LSB40021049`, `LVB40037741`). `tools/zitate.py`: OK.
Nicht gebaut; die RIS-Suche zur Salzburger Rechtsprechung wurde nicht wiederholt.

**Klasse 1 (falsches Ergebnis): keine.** Alle Ziffern (Salzburg) und Buchstaben a bis x (Vorarlberg) haben den Rahmen des
Textes; Beträge, Schwelle (ab 100 000 einschließlich), Geltungsbeginn und der Fassungsvergleich stimmen.

## Klasse 2 (irreführend, überzogen)

1. `SbgLEG.rahmen`, `VbgEWG.rahmen` (Docstrings): `kunden` ist als Kundenzahl des Netzes beschrieben, „das die Tat
   betrifft“ (Salzburg). Der Text fragt nach dem Täter: „durch Unternehmen, an deren Netz mindestens 100.000 Kunden
   angeschlossen sind“. Beispiel: Ein Stromhändler ohne eigenes Netz (Z 6c) liefert in ein Netz mit 200 000 Kunden; nach
   dem Docstring 50 000 bis 100 000 €, nach dem Text bis 30 000 €. Vorschlag: „am Netz des Unternehmens, das die Übertretung
   begeht“ (auch bei `istGrossNetz`).
2. `frage_sbg_netzzugang_gross`: „Muss … mindestens 50 000 Euro zahlen? Ja.“ Der Satz zeigt nur den Rahmen; § 73 Abs 1
   ist subsidiär, und VStG § 20 ist nicht gerechnet. Vorschlag: „Liegt die Mindeststrafe nach dem Rahmen bei 50 000 Euro?“
3. `frage_sbg_netzzugang_klein`: „Kann … über 30 000 Euro drohen? Nein.“ Der Eingang des Abs 1 lässt gerade eine strengere
   Strafe nach anderen Verwaltungsvorschriften vorgehen. Vorschlag: „Nach § 73 nicht; eine strengere andere Vorschrift
   geht vor (nicht geprüft).“

## Klasse 3 (fehlt)

4. `SbgLEG.rahmen`, § 73 Abs 2: Die Ersatzfreiheitsstrafe „bis sechs Wochen“ ist nicht gerechnet, `@key …/p73/abs2`
   beansprucht aber den ganzen Absatz. „Strafart nur als Hinweis“ trifft nicht zu: Kein Ergebnis weist darauf hin.
   Vorschlag: Funktion mit Höchstdauer (42 Tage; für die Fälle des Abs 3 die Reichweite benennen) oder die Stelle
   satzweise als nicht modelliert mit Grund führen.
5. `VbgEWG`, § 62 Abs 5: Begründung „kein Strafrahmen für den Versuch; Eingabe fehlt“ trägt nicht. Der Versuch ist mit
   einer Eingabe (vollendet/versucht) modellierbar, und der Rahmen ist derselbe (VStG § 8). Vorschlag: kleine Funktion
   `strafbar` oder den Grund so formulieren.
6. `SbgLEG/Strafen`, `VbgEWG/Strafen`: Die Zuordnung der Ziffern und Buchstaben ist kaum durch Sätze gesichert. In Salzburg
   bräche nichts, wenn etwa Z 1a, 2a, 8 oder 9 auf bis 30 000 € oder Z 17 auf bis 30 000 € rutschte (`z1a` bei kleinem und
   großem Netz gleich: beide Allsätze gelten weiter). Vorschlag: je Rahmen ein Satz über die ganze Liste, wie
   `vbg_grossNetz_mindest_50000`, auch für die Listen zu 10 000 € und 30 000 €.
7. `SbgLEG/Strafen`, Lesart zu Abs 3 Satz 2 (§ 30 Abs 3 nur bei Großnetz): Die Gegenlesart ist genannt, aber kein Satz
   zeigt den Unterschied an einem Beispiel (AGENTS.md, offene Lesarten). Vorschlag: Beispiel `rahmen .z6a30 99999`
   mit Mindestbetrag 0 gegenüber 10 000 € der Gegenlesart.
8. Beide Ländermodule haben keine Zeile `-- Modultabelle:` und fehlen damit in der Modultabelle. Vorschlag: Zeile ergänzen,
   `tools/module_erzeugen.py` laufen lassen.

## Klasse 4 (Kosmetik)

- `SbgLEG/Strafen`, „Nicht modelliert“: Die Aufzählung der Ziffern lässt Z 3 aus.
- `VbgEWG.rahmenAm`: „die Fassung Fassung 2019“; doppelte Leerzeichen („3. April 2019  sind gleich“).
- `frage_sbg_netzzugang_klein` und `frage_sbg_netzzugang_mindest` haben denselben Satz.
- `VbgEWG.rahmenAm`: Für Taten vor dem 1. 3. 2024 gehört ein Verstoß gegen § 45 Abs 11 nicht zu lit p; das im Docstring nennen.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Docstrings: Kundenzahl am Netz des Unternehmens, das die Übertretung begeht. |
| 2, 3 | Fragen umformuliert: nur der Rahmen dieses Gesetzes, strengere Vorschrift und Milderung genannt. |
| 4 | `ersatzHoechstTage` (42 Tage, nur in den Fällen des Abs 2, sonst `none`). |
| 5 | Grund berichtigt: Abgrenzung des Versuchs ist Tatfrage. |
| 6 | `sbg_liste_grossNetz`, `sbg_liste_10000`, `vbg_liste_abs2`, `vbg_liste_abs3`. |
| 7 | Beispiel zur Gegenlesart ergänzt. |
| 8 | Zeilen der Modultabelle ergänzt. |
| Klasse 4 | Z 3 ergänzt, Tippfehler und lit p berichtigt. |
