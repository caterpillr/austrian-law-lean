# Review: Umgebungslärm und Maut im Vorarlberger und Kärntner Straßengesetz, 29. 12. 2026

Geprüft: `VbgStrG/Umgebungslaerm.lean`, `VbgStrG/Maut.lean`, `KtnStrG/Umgebungslaerm.lean`, `Fragen/StrassenLaermMaut.lean`, Prüfblatt.
Zuerst Gesetzestexte, Fragen und Grenztage für sich, dann die Modelle. Alle acht Antworten der Fragen und alle Grenztage (30. 6./1./2. 7. 2013;
2./3. 6. 2008; 30. 9./1./2. 10. 2023; 17./18. 2. bis 17. 3. 2021; 28. 2./1./2. 3. 2021; 9. 8. 2024) stimmen mit der blinden Lösung überein.
`tools/zitate.py`: drei Module OK. Nicht mit Lean nachgerechnet. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Maut.einhebbar`, `genehmigungNoetig`, `hoechststrafeCent`: § 30 Abs 2 Satz 2 fehlt.** „Auf die im Abs. 1 genannten Straßen, die nicht
   dem Gemeingebrauch durch Kraftfahrzeuge gewidmet sind, finden die Bestimmungen des 12. Abschnittes keine Anwendung.“ Der 12. Abschnitt
   sind die §§ 58a bis 58g. Beispiel: öffentliche Privatstraße, nur Radverkehr gewidmet, `privateRechte := .nein`: `einhebbar` gibt
   `some .ja`, `genehmigungNoetig` `true`, `hoechststrafeCent` bei lit o ohne Genehmigung `some (some 200000)`. Richtig: § 58b Abs 2 und
   § 58e gelten dort nicht. Vorschlag: Eingabe „dem Gemeingebrauch durch Kraftfahrzeuge gewidmet“ in `Einhebung`, `Genehmigung`-Pflicht und
   `Tat`; Ergebnis außerhalb des Abschnitts als eigener Ausgang; Satz zitieren, `LVB` des § 30 nennen, Beispiel ergänzen.

## Klasse 2: irreführende Angabe

2. **Kopf `Maut`, „Nicht modelliert“:** Anhang II sei „Eingabe `anhang2Eingehalten`“. Diese Eingabe gibt es nicht; höchstens steckt er in
   `Genehmigung.hoeheEntspricht`, und `maengel` prüft ihn nicht. Vorschlag: so schreiben.
3. **Leichte Fahrzeuge ohne Höchstsatz.** `maengel tag false`, `zuTeuer false` und `elf_tage_nicht_teurer` („leichte Klassen“) wenden die
   Sätze des § 58c Abs 3 auf alles bis 3,5 t an, auch auf `Klasse.leichtSonstiges`, obwohl der Kopf sagt, für Motorräder gebe es keine. Ein
   Motorrad-Tagestarif von 10 % des Jahres gilt als `.zuHoch .tag`, ein fehlender Wochentarif als Mangel. Vorschlag: `Klasse` statt
   `schwer : Bool` übergeben (`leichtSonstiges` → nicht geregelt) oder Docstrings auf Pkw, Kleinbus, leichte gewerbliche einschränken.
4. **Kopf `KtnStrG`, „Geltungsbeginn“:** „Termine aus der Zeit vor 2017 standen schon im Vorgängergesetz“ ist im Modul durch keine Fundstelle
   belegt (eine Abfrage zum Gesetz von 1991 unter diesem Titel fand nichts). Vorschlag: Fundstelle nennen oder ‚Vorgängergesetz nicht gelesen‘.

## Klasse 3: unvollständig

5. **`ueberpruefungRechtzeitig` (beide Länder) rechnet nur den ersten Fünfjahresschritt.** „mindestens alle fünf Jahre nach dem Zeitpunkt
   seiner Ausarbeitung“ wiederholt sich. Vorarlberg: Aktionsplan von 1. 6. 2013, 2018 überprüft und nicht überarbeitet; die 2023 gebotene
   zweite Überprüfung ist nach § 55 Abs 6 Satz 2 im Jahr 2024 fällig, `… .aktionsplan ⟨2013,6,1⟩ ⟨2024,3,1⟩` gibt `some .nein`. Karten und
   Pläne aus 2007/2008 bekommen `none`, obwohl 2013, 2018, 2023 Überprüfungen anfielen. Kärnten: Plan von 2013 gibt `none`. Vorschlag:
   Eingabe „letzte Ausarbeitung oder Überprüfung“ bzw. Zyklusnummer, oder die Beschränkung auf den ersten Schritt im Docstring und Kopf nennen.
6. **`widerrufGeboten`:** § 58e Abs 3 verlangt, dass die Überschreitung der Behörde „nach Erteilung der Genehmigung bekannt“ wird. Das ist
   weder Eingabe noch Annahme: tatsächlich überschritten, der Behörde unbekannt → `.ja`. Vorschlag: Parameter ausdrücklich als „der Behörde
   nach Erteilung bekannt geworden“ beschreiben (auch für § 68 Satz 2).
7. **`Ktn.ballungsraum`:** Die Ausweisung und Abgrenzung durch Verordnung (§ 66 lit f Satz 2, § 71 Abs 1 lit e) fehlt in Eingaben und
   ‚Nicht modelliert‘; „zusammenhängend“ und „städtisch“ stecken in einer Sammelwertung `staedtisch`. Vorschlag: trennen bzw. nennen.
8. **`Vbg.stellungnahme`** hat keinen Stichtag: für 2010 `some true`, obwohl der Kopf frühere Fassungen ausschließt. Vorschlag: wie
   `anhoerung` vor 2013 `none` (eigener Ausgang).
9. **Prüfblatt:** Die Zeile §§ 23, 25–31 „no effect, liefern nur die Straßenart“ ist falsch (Befund 1). Nachgelesen wurden außerdem § 59 und
   §§ 63–65 (Vbg): „no effect“ trifft zu. Die Zeile § 67 „changes a result“ überzeugt nicht: § 67 Abs 2 betrifft den Wechsel von 2022
   (Homepage zu Portal, beide vier Wochen), `anhoerung` unterscheidet dort nichts. Wiederholte Abfrage `Vlbg StraßenG` (VfGH): 10 Treffer,
   keiner zu §§ 53 bis 58g oder § 62, wie angegeben.

## Klasse 4: Formulierung

10. Befund in `Maut`: „bis zur Zahl der Höchstsätze“ ist unverständlich; etwa ‚Bis zu 11 (schwer: 50) Tagestickets …‘.
11. `kaernten_frueher` und Befund: bewiesen ist der frühere Endtermin, nicht „weniger Zeit“ oder „kürzere Fristen“ (Beginn nicht verglichen);
    „jeden ersten Plan“ ohne den Ballungsraum.
12. `bisSpaetestens` verdrahtet `Regel.zivilrecht`; der Rahmen wäre nach AGENTS ein Parameter oder als Annahme zu nennen. Die Wahl der
    Anhörungsfassung nach dem Beginn (Wechsel am 18. 2. 2021, keine Übergangsregel im Modell zitiert) ist als **Lesart** zu kennzeichnen.

## Erledigung

| Fund | Ergebnis |
|---|---|
| 1 § 30 Abs 2 | behoben: Eingabe an `Strasse.oeffentlichePrivat`, neuer Satz `abschnittAnwendbar`; eigener Ausgang in `einhebbar` und `hoechststrafeCent`, `genehmigungNoetig` nein; Zitat, Beispiele, Frage |
| 2 Anhang II | behoben: Kopf nennt keine Eingabe mehr, die es nicht gibt |
| 3 andere leichte Fahrzeuge | behoben: `Klasse` statt `schwer`, für sonstige leichte Fahrzeuge nicht geregelt |
| 4 Vorgängergesetz | behoben: ‚nicht gelesen‘ |
| 5 weitere Fünfjahresschritte | behoben: Eingabe Nummer der Überprüfung; Zählweise ab der Ausarbeitung als Lesart genannt |
| 6 Bekanntwerden | behoben: Parameter und Docstring |
| 7 Ballungsraum | behoben: zwei Wertungen, Verordnung unter ‚Nicht modelliert‘ |
| 8 Stellungnahme ohne Stichtag | behoben: vor 2013 eigener Ausgang |
| 9 Prüfblatt | berichtigt |
| 10 bis 12 Formulierung | behoben; Rahmen der Verschiebung und Wahl der Anhörungsfassung als Annahme bzw. Lesart genannt |
