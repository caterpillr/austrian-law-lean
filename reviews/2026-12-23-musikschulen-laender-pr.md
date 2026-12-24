# Zweite Prüfung: Musikschulen (4), Öffnungszeiten (4), Oö. SDLG (23. Dezember 2026)

Geprüft: Gesetz gegen Modell, an den lokalen RIS-Texten (dazu ÖZG §§ 3 bis 7). Die Antworten zu Grenztagen wurden vor dem Lesen des
Modells gebildet. Kein RIS-Abruf, kein Lake-Build; Eingaben und Ergebnisse sind am Code nachgerechnet, nicht ausgeführt.
Klassen: 1 falsches Ergebnis, 2 fehlende Prüfung oder Eingabe, 3 Name oder Behauptung weiter als der Satz, 4 Text.

## Klasse 1

1. `StmkOeffnV/Offenhaltezeiten.lean`, `samstagErlaubt`, `offenhalten`: Der 24. und 31. Dezember sind nicht ausgenommen.
   § 6 Abs 1 ÖZG: „Am 24. Dezember, sofern dieser auf einen Werktag fällt, dürfen die Verkaufsstellen von 6 Uhr bis 14 Uhr offen
   gehalten werden. Die Verkaufsstellen für Süßwaren und für Naturblumen dürfen bis 18 Uhr offen gehalten werden“. Sa 24. 12. 2022,
   19.00, `.naturblumenKrankenhaus` ergibt `ja` (§ 1 Abs 3 Stmk), erlaubt ist höchstens 18 Uhr (Obst 14 Uhr). Am Sa 31. 12. 2022,
   19.00, ebenso für Obst. `.baeckerei` gibt am 24. 12. um 5.30 `ja`, Sbg, Vbg und NÖ geben dort `offen`. Die anderen drei Module
   behandeln die beiden Tage, Stmk als einziges nicht.
   Vorschlag: für Werktage am 24. und 31. 12. `offen` (oder § 6 ÖZG rechnen), mit Beispiel.
2. `Fragen/ProstitutionLaender.lean`, `frage_bordell_mauer`: Die Antwort „Nein“ (nicht ausgeschlossen) folgt aus der Sichtsperre
   allein. § 6 Abs 1 Z 1 Oö. SDLG verlangt eine Abgrenzung, die „innerhalb des Schutzbereichs keine direkten Verbindungswege und
   keine Sichtverbindung zum Schutzobjekt ermöglicht“. Eine blickdichte Mauer mit Tor und direktem Weg erfüllt die Frage und nimmt
   den Standort nicht aus. Dieselbe Verkürzung steht im Docstring von `abstandOoe` (Parameter `abgegrenzt`: „ohne
   Sichtverbindung“) und von `oo_abgrenzung_hebt_schutz` (jede „Mauer zwischen Schutzobjekt und Standort“).
   Vorschlag: überall beide Bedingungen nennen.
3. `StmkOeffnV`, `kerzenTag`: Der 30. Oktober gilt an jedem Wochentag. § 1 Abs 4: „am 30. Oktober, 23. und 24. Dezember, sofern
   diese Tage auf einen Sonntag fallen, und am 1. November eines jeden Jahres“. Die drei Daten teilen sich ein „am“, „diese Tage“
   erfasst also auch den 30. Oktober; nur der 1. November steht für sich („eines jeden Jahres“). Fr 30. 10. 2026, `.kerzen`, 17.30
   ergibt `ja`. Die erste Prüfung hatte das als Klasse 1; geändert wurden nur Frage und Lesart, Code und Beispiel nicht. Die Lesart
   ist fest verdrahtet, ohne Gegenlesart. Vorschlag: Sonntagsbedingung auch für den 30. 10. (mindestens `offen` an Werktagen).

## Klasse 2

4. `VbgOeffnV`, `moFr` und `samstag`, `.campingBadeplatz`: § 4 Abs 2 gilt nur „auf den in Betrieb befindlichen Camping- und
   Badeplätzen“. Die Eingabe fehlt. Mo 21. 12. 2026, 19.45, und Sa 19. 12. 2026, 19.00, geben `ja`, auch wenn der Platz geschlossen
   ist. Vorschlag: Pflichtfeld `inBetrieb`.
5. `NOeOeffnV`, `gilt`: Die Sperre vor dem 27. 11. 2026 trifft alle Paragraphen, obwohl LGBl 56/2026 laut Dokumentkopf nur die
   Anlage 1 betrifft (§ 3 zuletzt LGBl 79/2023 ab 30. 12. 2023, § 7 LGBl 100/2020). Badeplatz Mi 1. 7. 2026, 21.30, ist `offen`,
   obwohl § 2 Abs 2 galt. Zudem nennt der Kopf von Anlage 1 den 26. 11. 2026, der Dateikopf sagt, das Inkrafttreten stehe nicht im
   RIS-Text. Vorschlag: je Paragraph datieren, die Sperre 2026 nur für die Anlage 1, Kopf berichtigen.
6. `NOeOeffnV.offenhalten` und `VbgOeffnV`, 24. und 31. Dezember: immer `offen`. § 5 Vbg („gilt § 6 des Öffnungszeitengesetzes“)
   und § 1 Abs 2 NÖ sind Verweise; § 6 ÖZG erlaubt am Werktag 24. 12. um 10 Uhr das Offenhalten. NÖ sperrt außerdem den Sonntag
   24. oder 31. 12. (etwa 31. 12. 2028, Naturblumen 10 Uhr, § 3 Abs 3 Z 1), obwohl § 6 ÖZG nur den Werktag erfasst.
   Vorschlag: NÖ-Sperre nur für Werktage; § 6 ÖZG rechnen oder als nicht gerechneten Verweis nennen.
7. `SbgOeffnV`, `allgemeinErlaubt` (Feste): Die 23-Uhr-Regel des § 3 Abs 1 ist ab 22. 2. 2014 gesperrt. Dieser Tag ist nach § 14
   Abs 6 der für §§ 7 Abs 1, 8 Abs 1 und 9; § 3 steht in der Fassung LGBl 77/2010 (4. 11. 2010). Fest am Mo 3. 6. 2013, 22.00:
   `offen`. Vorschlag: Stichtag des § 3 verwenden.
8. `SbgOeffnV`, `Ort`, `sonderZeit`: § 5 Abs 2 Z 3 erlaubt auch Silvesterartikel bis 20 Uhr. Es gibt keinen Konstruktor dafür, und
   der Docstring von `suessNaturFeiertag` nennt sie nicht; ein solcher Laden fällt auf 17 Uhr. In der ersten Prüfung genannt
   (Fund 10), nicht behoben.
9. `NOeOeffnV.samstagErlaubt`: Ein Feiertag am Samstag läuft in den Sonntagszweig, die Samstagsregeln entfallen. Sa 15. 8. 2037,
   Badeplatz in Betrieb, 19.00: `offen`, obwohl § 3 Abs 1 NÖ „An Samstagen nach 18.00 Uhr“ erlaubt.
   Vorschlag: Samstagsregeln auch am Samstagfeiertag prüfen oder als Lesart nennen.
10. `NOeOeffnV`, `.naturblumenKrankenhaus` am Sonntag: § 3 Abs 3 Z 1 erlaubt Naturblumen in allen Gemeinden 8 bis 12 Uhr, auch am
    Krankenhaus. Der Konstruktor (Blumen oder Obst) bekommt `offen`. Vorschlag: Blumen und Obst trennen oder im Docstring sagen,
    dass für Blumen `.naturblumen` einzugeben ist.
11. `NOeMSchG.ermaessigungZulaessig`: Mit `sozial = .nein`, `foerderungswuerdig = .nein` ergibt ein Abzug von 500 bei 1 000 Cent
    `nein`, ein voller Erlass (1 000) `offen`. Fehlt jeder Grund, deckt § 6 Abs 4 den größeren Nachlass erst recht nicht.
    Vorschlag: beim vollen Erlass `offen` nur, wenn das Oder der Gründe nicht `nein` ist.
12. `TirMSchG.anteilCent`: `leistung > gesamt` wird nicht abgefangen; `anteilCent 5 1 1000 = some 5000`, mehr als die Einnahme.
    Vorschlag: `none`.

## Klasse 3

13. `Fragen/Musikschulen.lean`, `noeUeberHaelfteFrage`: „Ist eine Ermäßigung von mehr als der Hälfte des Schulgeldes möglich?
    Antwort: Nein“. Die Funktion gibt für den vollen Erlass `offen`. Vorschlag: „Nein, unter dem vollen Erlass; der Erlass ist offen“.
14. `TirMSchG`, Befund zu `anteil_le_einnahme`: „ein Anteil überschreitet nie die Einnahme“. Der Satz setzt `leistung ≤ gesamt`
    voraus (siehe Fund 12). Vorschlag: Voraussetzung nennen.

## Klasse 4

15. `StmkOeffnV`, Dateikopf, „Begrenzt mit acht Stunden“: Es steht noch „die acht Stunden sind dann erfüllt. Eine kürzere Dauer …
    ist nicht geprüft“, direkt vor dem neuen, gegenteiligen Punkt. Ersten Punkt streichen.
16. `StmkOeffnV.sonnFeiertagErlaubt`, Docstring: Winter „endet am Ostermontag“. § 4 Z 2: „bis einschließlich dem ersten Sonntag nach
    Ostern“. Als behoben geführt (Fund 15), der Satz steht noch da.
17. `StmkOeffnV.offenhalten`, Docstring: „Kerzen und Grablichter gelten an den genannten Tagen auch an Werktagen“; 23. und
    24. Dezember gelten im Code nur sonntags.
18. `VbgOeffnV`, „Nicht modelliert“, Ostern: „Dort gibt das Modell für Samstage über 17.00 Uhr `offen` aus.“ Vom 1. 1. bis 27. 3.
    gibt es für Listengemeinden `ja` bis 18 Uhr. Nur der Teil ab 28. 3. ist offen.
19. `VbgOeffnV`, Beispiel „Bäckerei … nicht um 5.29 Uhr“: getestet wird `.allgemein` um 5.59. Die erste Prüfung führt „Vbg 5.29
    offen“ als ergänzt (Fund 16); den Test gibt es nicht.
20. `NOeOeffnV`, Lesarten: „Ein `nein` gibt die Verordnung nicht aus“; `flaeche` gibt `nein` (§ 5). Auf das Offenhalten beschränken.
21. `OoeProstG.abstandOoe`, Docstring: „der Abstand zur nächsten Einrichtung“, daneben „je Schutzobjekt“. Mit der nächsten
    Einrichtung (hinter einer Mauer) bliebe eine zweite in 100 m unbeachtet. „zum betrachteten Schutzobjekt“ schreiben.
22. `OoeProstG.verlaesslichkeitOoe`: Die Eingaben nennen die Einschränkungen nicht („noch nicht … getilgt“, „schwerwiegend“, Frist
    der Insolvenzdatei). Im Docstring ergänzen.
23. `KtnMSchG`, Dateikopf: „keine Beitragspflicht der Gemeinden für Schüler mit …“. § 9 Abs 6 nimmt nur die Beitragspflicht „nach
    Abs. 3 letzter Satz“ aus (nicht beigetretene Gemeinden).
24. `TirMSchG`, „Geltungsbeginn“: „ein Vorgängergesetz ist nicht geprüft“, § 22 „nur dem Namen nach“. § 22 Abs 1 nennt das
    Inkrafttreten am 1. April 2024 und das außer Kraft getretene Gesetz LGBl Nr 44/1992. Ebenso `NOeMSchG`: § 16 Abs 1 nennt für
    die Abschnitte I und II den 1. September 1999.

## Ohne Fund und Stand der ersten Prüfung

Schulgeld: Ktn § 12 Abs 3, OÖ § 2 Abs 5 und die Beträge zu NÖ und Tirol stimmen (Grenze 500/501, 333 Cent). Oö. SDLG: 149/150/151 m,
Alter am Tag vor und am 18. Geburtstag, Geldstrafen und Übergang für neue Bordelle stimmen. Öffnungszeiten: die übrigen Uhrzeiten,
Zeiträume und Gebietsbedingungen stimmen mit den Verordnungen.

Behoben wie angegeben: Musikschulen Funde 1, 3, 7, 8, 12, 13 und 14 (am Code und Kopf gesehen; Prüfblätter nicht geprüft);
Öffnungszeiten 2, 3 (Code), 4 bis 7, 8 (Code), 9, 10 (ohne Silvesterartikel), 12, 13; SDLG Abgrenzung je Schutzobjekt (Rest siehe 2
und 21), Geldstrafe, Geltungsbeginn, Modelliert-Liste. Nicht oder nur teilweise: Öffnungszeiten 1, 3 (Kopf), 10, 15, 16. Die Prüfung
zum SDLG hat keine Tabelle „Erledigung“.

## Erledigung

Nach der zweiten Prüfung, im selben Beitrag:

| Fund | Erledigung |
| --- | --- |
| 1 | behoben: Stmk gibt am 24. und 31. Dezember an Werktagen `offen` (§ 6 ÖZG wird nicht gerechnet), mit Beispiel |
| 2 | behoben: Frage, Docstrings und Befundzeile nennen Verbindungswege und Sichtverbindung |
| 3 | behoben: 30. Oktober nur am Sonntag, Beispiele für Freitag 2026 und Sonntag 2022 |
| 4 | behoben: Pflichtfeld `inBetrieb`; außer Betrieb gelten die allgemeinen Zeiten |
| 5 | behoben: Stichtag je Paragraph (§§ 2 und 5: 1. 1. 2015; § 3: 30. 12. 2023; Anlage 1: 26. 11. 2026), Kopf berichtigt |
| 6 | NÖ: `offen` nur noch an Werktagen. § 6 ÖZG (Verweis in Vbg § 5 und NÖ § 1 Abs 2) bleibt nicht gerechnet: Bundesrecht, nicht Teil dieser Module, `offen` |
| 7 | behoben: Veranstaltungsregel ab 4. November 2010 (RIS-Fassung des § 3); Messen ab 1. Juni 2012 (§ 14 Abs 5) |
| 8 | behoben: `silvesterartikel` mit Beispiel |
| 9 | behoben: am Samstagfeiertag gelten auch die Samstagsregeln, mit Beispiel |
| 10 | Docstring: für Naturblumen ist `naturblumen` einzugeben |
| 11 | behoben: ohne jeden Grund ist auch der volle Erlass `nein` |
| 12 | behoben: `leistung > gesamt` ergibt `none` |
| 13 | behoben: Antwort nennt den vollen Erlass als offen |
| 14 | behoben: durch Fund 12 gilt der Satz ohne Voraussetzung |
| 15 bis 18 | Texte berichtigt |
| 19 | behoben: Beispiel 5.29 Uhr ergänzt |
| 20 bis 24 | Texte berichtigt |

## Schlussprüfung

Danach wurden alle geänderten Definitionen noch einmal neben den Wortlaut gelegt. Funde, alle behoben:

| Fund | Erledigung |
| --- | --- |
| `NOeOeffnV`: Die Behebung von Fund 9 ging zu weit: Am Samstagfeiertag galt auch § 2 Abs 4, der nach der Überschrift des § 2 nur Werktage regelt | dort `offen`, nur § 3 Abs 1 gilt weiter; Beispiel 15. August 2037 |
| `SbgOeffnV`: Der bis 30. April 2021 geltende § 7 Abs 4 ist nicht gelesen, das Modell gab in dieser Zeit trotzdem `ja`; der Kopf nannte einen Beginn, der in § 14 Abs 10 nicht steht | 1. Jänner bis 30. April 2021 `offen`, Kopf berichtigt |
| `frage_sbg_heiligabend_1600`: „Offen“, obwohl § 6 Abs 1 ÖZG (im Modul `OeZG.Offenhaltezeiten`) die Frage entscheidet | „Nein“, mit dem Bundesmodul bewiesen |
| `OoeProstG`: Abstand, Geldstrafe und Verlässlichkeit ohne Stichtag | `abstandAb`, `geldstrafeAb`, `verlaesslichkeitAb`: vor dem 30. März 2018 `none`; Fragen mit Datum |
| Köpfe: Fassungsbeginn der Oö. Paragraphen, § 12 Stmk als „Strafe“, fehlender Verweis auf das Bundesmodul | berichtigt |
