# Review: Entschädigungen des Bundes (KGEG, PolBEG, VOEG)

Geprüft: `AustrianLawLean/KGEG/{Anspruch,Hoehe}.lean`, `AustrianLawLean/PolBEG/{Anspruch,Verfahren}.lean`,
`AustrianLawLean/VOEG/{Anspruch,Sachschaden}.lean`, `AustrianLawLean/Fragen/Entschaedigungen.lean` gegen den Gesetzestext
(RIS, Fassung vom 20. Dezember 2026). Rechtsprechung und Materialien wurden nicht geprüft. Die Gegenbeispiele zu 1, 2, 3, 6 und 10
sind mit `#eval` nachgerechnet.

Ohne Fund: die Stufen des § 4 Abs 1 und der Bezug nach § 5 KGEG; die Zahlenschwellen (2 180 Euro, 220 Euro); die
Drei-Monats-Grenze („nach Ablauf“, ab dem Folgetag); die Zweige `sachschadenAusgeschlossen` vor offenen Voraussetzungen;
§ 4 Abs 4 VOEG; § 7 Abs 2 Z 1 und 2 und Abs 3 Z 1 und 2 VOEG (Verknüpfung und Ausschluss vor offener Kausalität).

## Klasse 1: verdrehte Ungleichung

**1. `ersatz_fallend`: Befund sagt das Gegenteil des Satzes** (`PolBEG/Anspruch.lean`, Z. 51).
Der Befund lautet ‚Ein höherer Anteil des Geschädigten senkt den Ersatz nie‘. Der Satz beweist für `p ≤ q`:
`ersatzAnteil b g q ≤ ersatzAnteil b g p`, also: Ein höherer Anteil **erhöht** den Ersatz nie. Gegenbeispiel:
`ersatzAnteil 100000 0 30 = 7000000`, `ersatzAnteil 100000 0 50 = 5000000`. Auch die Überschrift im Docstring
(‚Anteil des Geschädigten senkt den Ersatz nie‘, Z. 205) ist verkehrt; ihr zweiter Satz stimmt.
Vorschlag: ‚erhöht den Ersatz nie‘ an beiden Stellen.

## Klasse 2: sachlicher Widerspruch

**2. § 4 Abs 3 VOEG ohne Versicherungspflicht** (`VOEG/Anspruch.lean`, `fallNachAbs1W`, Z. 119; `abs3_risiko_inland`).
Abs 3 erweitert nur den Ort des Schadens „im Fall des Abs. 1 Z 1“, und Z 1 verlangt „trotz bestehender Versicherungspflicht“. Der
Auslandszweig liest `pflicht` nicht. Gegenbeispiel: `{ beispielOhneVertrag with imInland := false, risikoImInland := true,
pflicht := .nein }` ergibt `ja`; derselbe Fall im Inland ergibt `nein`. Vorschlag: `u.pflicht == .ja` in den Zweig und in den
Satz als Hypothese, mit Gegenbeispiel.

**3. Mitfahrerausschluss ohne Versicherungspflicht** (`VOEG/Anspruch.lean`, `mitfahrerAusschlussW`, Z. 123).
Z 1 wird allein durch `keinVertrag` geprüft. Gegenbeispiel: `mitfahrerAusschlussW { beispielOhneVertrag with pflicht := .nein }
true ja = ja`, obwohl Z 1 ohne Versicherungspflicht nicht zutrifft. Der Docstring von `keinVertrag` schließt die Pflicht ein,
`fallNachAbs1W` prüft sie daneben eigens: Die beiden Funktionen lesen dasselbe Feld verschieden. Vorschlag: eine gemeinsame
Funktion `z1W` (Pflicht und kein Vertrag) für Abs 1, 3 und 5; dabei entscheiden, was `.unbekannt` dort ergibt.

**4. `Schadensart.sonstig`: zwei Docstrings widersprechen sich** (`PolBEG/Anspruch.lean`, Z. 107 und Z. 160).
An der Schadensart steht ‚kein Anspruch nach § 2 Abs 1‘; die Annahmen (Z. 42), der Ausgang `nichtGeregelt` und dessen Docstring
sagen, dass Abs 1 dazu nichts sagt und das gerade nicht ‚kein Anspruch‘ ist. Vorschlag: Z. 107 angleichen.

## Klasse 3: überzogen oder nicht mitbewiesen

**5. ‚wer offen hat, bekommt offen‘** (`KGEG/Anspruch.lean`, Z. 34 f.).
`ausschluss_offen_offen` setzt `personenkreisW l = ja` voraus; der Befund lässt das weg. Der Befund darüber
(`ausland_feststehend`) zeigt selbst den Gegenfall: ohne Staatsbürgerschaft und Ausschluss `offen` folgt `ausgeschlossen`.
Vorschlag: ‚Ist der Personenkreis erfüllt, …‘.

**6. Körperverletzung, ganzes Eigenverschulden: offen, obwohl nichts zu ersetzen ist** (`PolBEG/Anspruch.lean`, `keinRest` Z. 183,
`ergebnis` Z. 188). `{ beispielSachschaden with schadensart := .koerper, verschulden := .anteil 100, massnahmeWaffGG := offen }`
(Interesse `nein`) ergibt `.offen`. Jede Entscheidung der offenen Wertung führt zu `keinAnspruch` oder `ersatz 0`; die Billigkeit,
mit der der Docstring von `keinRest` die Ausnahme begründet, spielt bei Interesse `nein` keine Rolle. Das widerspricht
‚Feststehend schlägt offen‘. Vorschlag: `keinRest` auch bei Körperverletzung, wenn der Rest null und das Interesse `nein` ist.

**7. ‚Offen bleibt offen‘** (`PolBEG/Anspruch.lean`, Befund Z. 57 f., Docstring Z. 233).
`offen_bleibt` verlangt `anspruchW s = ja`, `schadensart ≠ .sonstig` und `keinRest s = false`. Der Befund nennt nur den
ungedeckten Schaden, der Docstring gar nichts. Gegenbeispiele: Organ fehlt und Interesse offen ergibt `keinAnspruch`; Sache mit
Anteil 100 und Interesse offen ergibt `keinRest`. Vorschlag: Voraussetzungen nennen.

**8. § 7 VOEG: ‚Personenschäden‘ fehlt als Voraussetzung** (`VOEG/Sachschaden.lean`, `Gurt` Z. 131, `gurtAnspruchW` Z. 157).
§ 7 Abs 1 gibt Entschädigung nur für Personenschäden. `Gurt` hat dafür kein Feld, und weder die Annahmen noch der Docstring weisen es
als Annahme aus; ein Sachschaden mit verwendetem Gurt kann `ja` ergeben. Die Stelle unter ‚Nicht modelliert‘ spricht nur von der
Höhe. Vorschlag: Feld `personenschaden : Bool` oder ausdrückliche Annahme.

## Klasse 4: kleinere Unschärfen

9. `PolBEG/Verfahren.lean`, Befund Z. 38: `gutachten_hundertstel_grenze` prüft 2 180,0000 und 2 180,0001 Euro, nicht
   2 180,01 Euro; die Prosa nennt für beide Sätze dieselben Zahlen.
10. `VOEG/Sachschaden.lean`, `sachersatzCent` Z. 90: Z 2 mit offener Verletzung und höchstens 220 Euro ergibt `offen`, obwohl in
    keinem Fall Geld zusteht (nur der Grund ist offen). Eine `…W`-Sicht oder ein Hinweis wäre passend.
11. `KGEG/Anspruch.lean`, `gruende` Z. 68: ein Feld für zwei Festnahmen (Z 2 und Z 3). Sind beide Festnahmen eingegeben und haben
    verschiedene Gründe, lässt sich das nicht ausdrücken.
12. `KGEG/Anspruch.lean`, Befund Z. 36 f.: `ein_grund_genuegt` braucht auch `gruende = ja`; dass alle drei Wege alternativ sind,
    zeigt der Satz nur für Z 2.
13. `VOEG/Sachschaden.lean`, Befund Z. 46: `gurt_ausschluss_offen` setzt verwendeten Gurt und bejahte Kausalität voraus.
14. `PolBEG/Anspruch.lean`, Annahme zur Reihenfolge: Neben den zwei genannten Lesarten ist eine dritte denkbar (Quote als
    Obergrenze, Deckung zuerst auf den selbst zu tragenden Teil: `min (Schaden − Deckung) (Quote · Schaden)`, im Beispiel
    400 Euro). Nicht an Rechtsprechung geprüft; als offene Lesart nennen.
15. `PolBEG/Verfahren.lean`, `dreiMonateAbgelaufen` Z. 90: eigener Vergleich mit `Datum.plusMonate`. Im Ergebnis gleich einer
    Zeitablauf-Frist, die Hausregel verlangt aber die Bausteine aus `Grundlagen/Fristende.lean`.
16. `VOEG`: § 19 Abs 6 Z 1 zweiter Satz nennt § 5 Abs 1 und § 6, Z 2 zweiter Satz § 4 Abs 1 Z 5, § 5 Abs 2 und § 13; die
    Aufzählungen wirken vertauscht oder widersprüchlich zum jeweils ersten Satz. Als möglichen Fehler im Gesetzestext prüfen
    (Fassungsgeschichte), nicht ohne Prüfung melden. Das Modell ist davon nur im Hinweis zu älteren Anträgen berührt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Befund und Docstring: ‚erhöht den Ersatz nie‘. |
| 2 | `VOEG.Anspruch.z1W` verlangt die Versicherungspflicht (unbekannt: offen); der Weg des Abs 3 in `fallNachAbs1W` verwendet ihn; `abs3_risiko_inland` setzt die Pflicht voraus. |
| 3 | `mitfahrerAusschlussW` verwendet `z1W`; Beispiel mit fehlender und unbekannter Pflicht. |
| 4 | Docstring von `Schadensart.sonstig`: § 2 Abs 1 sagt dazu nichts. |
| 5 | Befund KGEG nennt den Personenkreis als Voraussetzung. |
| 6 | `keinRest` erfasst auch die Körperverletzung, wenn der Geschädigte alles trägt und das überwiegende Interesse verneint ist; Beispiel. |
| 7 | Voraussetzungen in Befund und Docstring genannt. |
| 8 | Unter ‚Nicht modelliert‘ als Annahme genannt: dass ein Personenschaden vorliegt, setzt der Aufrufer voraus. |
| 9 | Befund unterscheidet Cent und Hundertstel-Cent. |
| 10 | Z 2 mit offener Verletzung und höchstens 220 Euro ergibt null; `z2_verletzung_offen` setzt mehr als 220 Euro voraus. |
| 11 | Eigenes Feld `gruendeZ3`. |
| 12, 13 | Befunde auf das Bewiesene mit Voraussetzungen eingeschränkt. |
| 14 | Dritte Lesart in den Annahmen genannt, nicht modelliert. |
| 15 | Reiner Zeitablauf: `Fristfunktion.zeitablauf` verschiebt das Ende nicht; der Docstring sagt das und nennt `Datum.plusMonate` als Rechnung. Keine Änderung am Code. |
| 16 | Nicht geprüft (Fassungsgeschichte zu § 19 Abs 6 VOEG nicht gelesen), nicht als Fehler gemeldet; das Modell wendet die Übergangsregel nicht an. |
