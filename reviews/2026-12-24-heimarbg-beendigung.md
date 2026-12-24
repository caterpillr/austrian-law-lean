# Review: HeimarbG, Urlaubsende, Auflösung und Abfertigung

Geprüft gegen HeimarbG §§ 18, 20a bis 23, 27a, 27b, 75 und AngG §§ 23, 23a (geltende Fassung). Gegenstand: `HeimarbG/UrlaubEnde.lean` (U),
`HeimarbG/Aufloesung.lean` (A), die neuen Fragen in `Fragen/Heimarbeit.lean` (F). Die Wortlaut-Zitate beider Dateiköpfe stimmen; der Text von
RS0115628 stimmt. Klassen: 1 falsches Ergebnis, 2 irreführend, 3 Kleinigkeit, 4 Prosa.

## Klasse 1

1. **A `angBeendigung` (Z. 246), `abfertigung`, F `frage_abfertigung` (Z. 81): Verschulden und wichtiger Grund fehlen.** Jede Erklärung des
   Auftraggebers gilt als Kündigung, jede des Heimarbeiters als Selbstkündigung. Nach § 23 Abs 7 AngG (über § 27b Abs 1) entfällt die Abfertigung bei
   verschuldeter Entlassung, und bei Austritt mit wichtigem Grund bleibt sie. Das Modell gibt dem wegen Diebstahls Entlassenen 4 560 € und
   dem berechtigt Austretenden nur `vorbehalt23a`. Weder Lesart 2 noch „Nicht modelliert“ sagt das. Vorschlag: Ursache als Eingabe
   (Verschulden, wichtiger Grund als `Wertung`) oder die vorhandenen Beendigungsarten des AngG durchreichen; Annahme in der Frage nennen.
2. **U `nachweisGenuegt` (Z. 217): Anstaltsbestätigung ersetzt das Zeugnis.** § 21a Abs 3 Satz 5 erlässt nur die *behördliche Bestätigung* zum
   ärztlichen Zeugnis, wenn eine Bestätigung der Anstalt über die Behandlung vorliegt. `.anstalt` im Ausland gibt `some true` auch ohne Zeugnis,
   und „Zeugnis samt Anstaltsbestätigung“ lässt sich nicht eingeben (`.zeugnis` im Ausland: `false`). Vorschlag: Konstruktor
   `zeugnisMitAnstalt` statt `anstalt`. Der zweite „Lesart“-Satz im Docstring ist zudem in sich unverständlich.

## Klasse 2

3. **U `klageImFenster` (Z. 163), `klagefenster`: offene Frage fest entschieden.** Der 20. 6. 2027 ist ein Sonntag (der 6. 6. auch). Ob eine Klage
   am 21. 6. noch rechtzeitig ist (§ 903 ABGB), entscheidet das Modell mit „nein“ und lässt den Antritt zu. Eine Handlung hängt am Ende; nach den
   Fristenregeln des Projekts ist das `offen`. Vorschlag: `Wertung`, beide Enden rechnen.
4. **U `beiLoesung`, F `frage_urlaub_bei_ende` (Z. 74): § 27a Abs 8 fehlt.** Die Entschädigung enthält immer die aliquoten Sonderzahlungen. Bei
   Ende nach § 27a Abs 1 Z 3 oder grundlos verletzter Wochenfrist gehen „die aliquoten Teile“ verloren; ob das die Teile nach § 23 Abs 2 trifft
   (die Klammer nennt nur § 27 Abs 2), ist offen und nirgends genannt. Die Frage sagt ohne Annahme „Ja, samt aliquoten Teilen“; auch die
   Abfindung neben der Entschädigung ist dort eine nicht genannte Lesart. Vorschlag: Art des Endes als Eingabe, sonst Annahme und Lesart.
5. **A `abfertigung`: Feststehend schlägt offen.** Unter 36 Monaten gibt `.grundloseWeigerung` trotzdem `nichtGeregelt` und
   `.erklaerungHeimarbeiter` `vorbehalt23a`. § 23 Abs 1 verlangt drei Jahre, § 23a mindestens fünf: Die Antwort ist sicher 0 (bei eigener
   Erklärung schon unter 60 Monaten).
6. **A Lesart 4 (Z. 60), `anwartschaftsMonate`: Prosa und Code widersprechen sich.** Die Lesart sagt, unterbrochene Zeiten vor 1993 seien „gar
   nicht berücksichtigt“; der Code gibt dann `none`, auch wenn die Zeit ab 1993 allein reicht. § 75 Abs 2 spricht außerdem nur von der
   *Entstehung* des Anspruchs; dass die Zeiten auch für die Höhe wegfallen, ist eine nicht genannte Lesart.
7. **F `frage_krank_im_urlaub` (Z. 65): „Ohne Zeugnis zählen die Tage als Urlaub“ ist falsch.** § 21a Abs 3 Satz 3 lässt auch die Bestätigung
   des Krankenversicherungsträgers genügen (so auch `nachweisGenuegt`).

## Klasse 3

8. **U `abfindungCent` (Z. 332):** Offen und nicht genannt ist, ob `gesamtMonate` die nach § 20a angerechneten Zeiten enthält. Beim Ausmaß zählt
   das Modell sie mit, hier heißt es „Gesamtdauer des Beschäftigungsverhältnisses“; der Unterschied ist 10 oder 12 vH.
9. **A `umwandlung_beendet` (Z. 193):** Docstring „Es gibt die Abfertigung“, der Satz zeigt nur `endeDurchUmwandlung`.
10. **U Befunde:** „Mitteilung oder Nachweis fehlt“ beruft sich auf `pflichtverletzung_schlaegt_offen`; der Satz deckt nur den fehlenden
    Nachweis. Bei fehlender Mitteilung muss zudem die Entschuldigung feststehend fehlen (sonst `offen`).
11. **A `feiertagsentgeltAuszuzahlen` (Z. 106):** `true` („ist auszuzahlen“) zum Juni-/Dezembertermin, obwohl § 18 Abs 4 Satz 2 die gemeinsame
    Abrechnung mit den Sonderzahlungen erlaubt. „Nicht modelliert“ nennt das, der Docstring nicht.
12. **A `zusammenNachAbs4`:** 31 Tage geben `some false`; Abs 4 nennt nur den hinreichenden Fall. Als Lesart ausweisen oder `none`.
13. **U `Loesung`:** Offenes Urlaubsentgelt bei unter sechs Monaten (kein Anspruch erworben) wird nicht abgefangen.

## Klasse 4

14. **U `Wunsch.einigung`:** „Eine Einigung ist zustande gekommen, auch unter Beiziehung des Betriebsrats nicht“ widerspricht sich.
15. **U Befunde:** Die Erkrankung „verlängert den Urlaub“ nicht; die Tage werden auf das Ausmaß nicht angerechnet.
16. **F Dateikopf:** Komma zwischen `HeimarbG/Urlaub.lean` und `HeimarbG/Pflichten.lean` fehlt.

## Gegenprobe „keine Wirkung“

Nachgelesen: §§ 5 bis 17, 25 bis 27 und 28 bis 58. § 14 Abs 2 Satz 2 (Fertigstellen bei Lösung) und § 25 Abs 13 (Entgeltfortzahlung über das Ende
hinaus) betreffen das Ende, ändern aber kein Ergebnis der neuen Funktionen; § 27 Abs 2 letzter Satz wirkt über § 27a Abs 8 (Fund 4).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben: `Ende` trägt Verschulden bzw. wichtigen Grund als Wertung (`angBeendigung`, `abfertigung`); Frage mit Annahme |
| 2 | behoben: `Nachweis.zeugnisAnstalt` (Zeugnis mit Anstaltsbestätigung); die bloße Bestätigung gibt es nicht mehr |
| 3 | behoben: `klageImFenster` ist eine Wertung; fällt der letzte Tag auf einen freien Tag, ist es zwischen vorangehendem und nächstem Werktag `offen` |
| 4 | behoben: `Loesung.verlustNachAbs8`, Entschädigung offen (`none`), Lesart zum Zusammentreffen in der Frage |
| 5 | behoben: unter 36 Monaten Betrag 0 bei jeder Art des Endes |
| 6 | Lesart 4 an den Code angeglichen |
| 7 | Frage berichtigt (Bestätigung des Krankenversicherungsträgers genügt) |
| 8 | im Docstring von `abfindungCent` offengelassen |
| 9, 10, 11, 14, 15, 16 | Texte berichtigt |
| 12 | `zusammenNachAbs4`: nach 30 Tagen `none` |
| 13 | `beiLoesung`: erworbener Urlaub unter sechs Monaten gibt `none` |
