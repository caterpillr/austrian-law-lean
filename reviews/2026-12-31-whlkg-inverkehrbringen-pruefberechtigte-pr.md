# Zweites Review WHLKG 2015: Inverkehrbringen und Prüfberechtigte (31. 12. 2026)

Gegenstand: `AustrianLawLean/WHLKG/Inverkehrbringen.lean`, `AustrianLawLean/WHLKG/Pruefberechtigte.lean` und
`AustrianLawLean/Fragen/HeizungPruefungWien.lean`. Maßstab ist die zwischengespeicherte Gesamtfassung des Gesetzes
(Gesetzesnummer 20000505), für §§ 27, 28 und 31 auch die gespeicherten früheren Fassungen. Antworten und Grenzwerte wurden
vor dem Lesen der Modellrümpfe aus dem Gesetzestext bestimmt, das erste Review erst danach gelesen. Keine Abfrage beim RIS.
Die Gegenbeispiele zu Fund 1 bis 4 wurden mit `lean` ausgewertet.

Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Aussage, 3 fehlende Ausnahme, Ungenauigkeit oder Prosa.

## Was übereinstimmt

* **§ 4:** Alle Zellen der vier Tabellen samt Spaltenzuordnung und beide Fußnoten (50 % nur CO der Z 2, 100 % nur NOx der
  atmosphärischen Gasbrenner, jeweils einschließlich).
* **§ 5:** Alle Werte, Formeln und Schwellen (4, 10, 12, 200 kW). Die Umformung in `erfuellt` stimmt, ebenso 89,02 % bei
  200 kW und 93 bzw. 99 % beim Brennwertgerät mit 100 kW.
* **§ 6 Abs 4, § 7, § 11d Abs 4, § 11f Abs 2, § 27, § 28 Abs 4, 5, 7 und 10:** Zahlen, Grenztage und Verknüpfungen stimmen,
  bis auf die Funde unten.
* Die Angaben zu den früheren Fassungen der §§ 27, 28 und 31 decken sich mit den gespeicherten Seiten.

## Klasse 1: falsches Ergebnis

### 1. Spalte „unter/ab 50 kW“ kann der Leistung widersprechen
`Inverkehrbringen.lean`, `Klasse.biogenHand`, `Klasse.fossilHand`, `emission`. Die Funktion bekommt die Leistung `p`, nimmt
die Spalte aber aus dem getrennten Schalter `ab50`. `emission musterTag .nein (.fossilHand false) .co .nenn 600 musterZusatz
11000` gibt `.eingehalten`; bei 60 kW gilt die Grenze 500 mg/MJ. Vorschlag: die Spalte aus `p` ableiten (`500 ≤ p`) oder bei
Widerspruch `.offen`, mit Grenzsatz bei 499 und 500.

### 2. Etikett verdrängt die Pflicht aus § 6 Abs 3 Z 2 lit b
`hinweisPuffer`. Gelingt der Teillastnachweis nicht, ist der Pufferspeicher „sowohl auf dem Typenschild als auch in der
technischen Dokumentation“ vorzuschreiben. Die Etikettausnahme steht nur in § 11 Abs 1, nicht in § 6.
`hinweisPuffer { musterPuffer with teillastGescheitert := true, aufEtikett := true } .typenschild` gibt sicher `.nein`.
Das ist dasselbe Verhältnis der beiden Bestimmungen, das das Modul beim ortsfesten Ofen richtig als `.offen` führt.
Vorschlag: auch hier `.offen`, mit Satz. (Entstanden mit der Erledigung von F12 des ersten Reviews.)

## Klasse 2: falsche oder überzogene Aussage

### 3. Gleichwertiges Zeugnis: sicheres „nein“ zur Inspektion
`Pruefberechtigte.lean`, `inspektion`, Zweig `.gleichwertigesZeugnis`. § 31 Abs 3 Satz 2 stellt Ausbildungsnachweise aus
Mitgliedstaaten unter Voraussetzungen den „in Abs. 1 angeführten Ausbildungsnachweisen“ gleich. Ob eine solche Person als
„fachkundige Person gemäß § 31 Abs. 1 Z 1, Z 2 oder Z 5“ (§ 27 Abs 2a) herangezogen werden darf, lässt der Text offen. Das
Modell gibt `.nein`, und der Satz 2 steht unter „Nicht modelliert“. Vorschlag: `.offen`, oder die Lesart unter „Annahmen und
Lesarten“ nennen und am Beispiel zeigen.

## Klasse 3: fehlende Ausnahme oder Ungenauigkeit

4. **Pufferspeicherausnahme auch für Raumheizgeräte.** `nachzuweisen`, `teillastpunkt`: § 6 Abs 3 Z 3 spricht von
   „Zentralheizgeräten“, die Bedingung prüft nur `k.automatisch`. `emission … (.pellets .raumheizgeraet) .co .teil 90
   ⟨false, 140, true⟩ 99999` gibt `.keinWert`. Bei `.pellets .raumheizgeraet` sollte `zentralMitPuffer` nicht wirken. (F2 des
   ersten Reviews ist damit nur teilweise erledigt.)
5. **Rest des § 6 Abs 3 Z 3.** Die Ausnahme gilt nach dem Text auch für die Wirkungsgrade; `wirkungsgrad … .teil` kennt sie
   nicht. Der letzte Satz („Dies ist auf dem Typenschild und in der technischen Dokumentation durch den Hersteller
   anzugeben“) ist eine eigene Pflicht, die weder modelliert noch als ausgelassen genannt ist; `hinweisPuffer` regelt einen
   anderen Hinweis. Beides unter „Nicht modelliert“ und im Tag zu Z 3 nennen oder modellieren.
6. **Frage Pelletskessel bei Teillast.** `frage_pellets_teillast`: Das „Ja“ steht ohne Bedingung. Unter 8 kW gibt das Modell
   zwischen 250 und 375 mg/MJ `.offen`, unter 10 kW mit Pufferspeicher gibt es keinen Teillastnachweis. „Mit 15 kW“ in die
   Frage aufnehmen.
7. **Aufbewahrung ohne Anwendungsvoraussetzung.** `bereithalten` setzt eine Konformitätsbewertung nach einer
   Durchführungsmaßnahme voraus (§ 11d Abs 1), `bereithaltenEtikett` einen delegierten Rechtsakt (§ 11f Abs 1 und 2). Beide
   haben dafür weder Eingabe noch Annahme und geben für jedes Gerät `.besteht`. Auch `frage_unterlagen` nennt die Bedingung
   nicht.
8. **Entzug auf Zeit nach behobenen Mängeln.** `entzugAufZeitZulaessig`: § 28 Abs 9 erlaubt den Entzug „bis zur Behebung der
   Mängel“. Sind sie in der Frist behoben, gibt es nichts zu entziehen; die Funktion hat dafür keine Eingabe und sagt `.ja`.
9. **Gas bei Teillast.** `nachzuweisen`: § 6 Abs 2 regelt den Nachweis nur für feste und flüssige Brennstoffe, § 4 und § 5
   gelten aber „bei bestimmungsgemäßem Betrieb“. „Bei Teillast nie für Gas“ ist ein Umkehrschluss. Unter „Annahmen und
   Lesarten“ nennen, dass `.keinWert` hier nur heißt, dass § 6 keinen Nachweis beschreibt.
10. **Entfaltungssätze als Schlüsselsätze.** `entzug_pflicht` und `uebergang_ende` werten nur die Definition an Beispielen
    aus, stehen aber in der Modultabelle, `uebergang_ende` auch unter „Befunde“. Als Beispiele ausweisen.
11. **Docstring.** `messgeraetPruefstand` nennt `pruefungen`, der Parameter heißt `letztePruefung`.

## Erstes Review

F1, F3 bis F11 und F13 bis F20 sind wie in der Erledigungstabelle beschrieben umgesetzt. F2 ist teilweise erledigt (Funde 4
und 5), die Erledigung von F12 führt zu Fund 2.

## Prüfblatt

Nachgelesen wurden § 33 (Datenverarbeitung), § 35 (Zuständigkeit) sowie §§ 36 und 37 (Unionsrecht, Notifikation). Keine
dieser Stellen ändert ein modelliertes Ergebnis.

## Nicht geprüft

Keine Abfrage beim RIS: Rechtsprechungssuchen nicht wiederholt; frühere Fassungen der §§ 4 bis 7, 10, 11, 11d und 11f
(darunter `LWI40010908`) liegen nicht vor, ihre Geltungstage sind nicht geprüft. Der Inhalt von Durchführungsmaßnahmen und
delegierten Rechtsakten wurde nicht gelesen. Die Module wurden nicht neu gebaut.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Widerspricht die Spalte der Leistung, antwortet `emission` mit `offen` (`passtZurLeistung`, Satz `spalte_50kw`). |
| 2 | Etikett und gescheiterter Teillastnachweis: Typenschild `offen`, im Satz `puffer_50kw`. |
| 3 | `inspektion` mit gleichwertigem Zeugnis: `offen`. |
| 4 | Pufferspeicherausnahme nur für Zentralheizgeräte (`pufferAusnahmeMoeglich`). |
| 5 | Fehlende Teile von § 6 Abs 3 Z 3 im Vermerk „nicht modelliert“ genannt. |
| 6 | Frage nennt 15 kW und „ohne Pufferspeicher“. |
| 7 | Voraussetzung als Annahme in den Docstrings; Frage nennt die Durchführungsmaßnahme. |
| 8 | Eingabe `maengelBehoben` in `entzugAufZeitZulaessig`. |
| 9 | Lesart im Docstring von `nachzuweisen` genannt. |
| 10 | Als Beispiele ausgewiesen, aus der Modultabelle genommen. |
| 11 | Docstring berichtigt. |
