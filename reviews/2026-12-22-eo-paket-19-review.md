# Review EO Paket 19 (§§ 346–369), Branch pr-1233

Stand: Worktree `austrian-law-lean-p1233` (651f89c9), Umfang `git diff origin/main...HEAD`. Keine RIS-Abrufe, kein Gate, kein Vollbau. Der Build der neun neuen Module mit `--wfail` war erfolgreich (396 Jobs).

## Befunde

1. **Klasse 1, § 367 / § 350 Abs 1 EO** (`p367/abs1`), `EO/Willenserklaerung367.lean:233`.
   `weg367 .rechtsprechung … false .exekution350` gibt für alles außer Liegenschaftseigentum `ausgeschlossen`. § 350 Abs 1 erfasst Einräumung, Übertragung, Beschränkung und Aufhebung jedes bücherlichen Rechtes, also auch Pfandrecht, Dienstbarkeit oder Löschung. RS0004526 verneint die Exekution nur bei der bloßen Willenserklärung.
   Richtig wäre: Die Eingabe unterscheidet bloße Willenserklärung, Liegenschaftseigentum und anderes bücherliches Recht; beim dritten Fall ist § 350 nicht ausgeschlossen. Dasselbe gilt für den Zweig `.grundbuchsgesuch`, den Kopf (Z. 83) und `weg367_beispiele` (Z. 379).

2. **Klasse 2, § 361 Satz 2 EO** (`p361/t1/satz2`), `EO/Haft360.lean:241`.
   Das Haftende wird bis zu einem nach § 126 Abs 2 ZPO verschobenen Tag als `offen` geführt, ohne Textstelle für eine Verschiebung einer Haftzeit (Antwort 2). Dasselbe steht in `Vermoegensverzeichnis47.haftAmNach48` (Z. 451, schon auf main).
   Richtig wäre: `offen` nur am Tag der gleichen Zahl (Zählweise), ab dem folgenden Tag `besteht` beziehungsweise `ausgeschlossen`.

3. **Klasse 2, § 355 Abs 1 Satz 1 und 2 EO** (`p355/abs1/satz1`), `EO/Unterlassung355.lean:265–285`.
   `strafe355 .bewilligung … (.haft d)` gibt `nichtGeregelt`, obwohl Satz 1 die Exekution anlässlich der Bewilligung durch eine Geldstrafe beschreibt und Haft erst Satz 2 beim weiteren Zuwiderhandeln nennt (Antwort 1).
   Richtig wäre: `ausgeschlossen`, mit Kopf (Z. 164), Docstring (Z. 587) und `strafe355_grenzen`.

4. **Klasse 2, § 367 Abs 1 EO** (`p367/abs1`), `EO/Willenserklaerung367.lean:170, 207`.
   Die Sicht `.rechtsprechung` rechnet nur RS0004552 (Vollstreckbarkeit) und gibt zwischen Vollstreckbarkeit und Rechtskraft `besteht`, obwohl RS0012239 und RS0011645 auf die Rechtskraft abstellen. Nur `abgegeben367` gibt dort richtig `offen`.
   Richtig wäre: die Rechtsprechungssicht zwischen beiden Tagen `offen`, oder die Funktionen nennen die gerechnete Linie (RS0004552) als Eingabe.

5. **Klasse 3, § 361 Satz 1 EO**, `EO/Haft360.lean:77`.
   Der Befund sagt „eine Haft von zwei Monaten [ist] nie zu lang“. `hoechstTage361_grenzen` zeigt nur Beispiele, darunter `some 3` bei 180 früheren Tagen; mit früherer Haft sind zwei Monate also sehr wohl zu lang.
   Richtig wäre: „ohne frühere Haft“, und entweder nur das Beispiel behaupten oder den allgemeinen Satz beweisen.

6. **Klasse 3, § 354 Abs 2 Satz 2 EO**, `EO/Handlung353.lean:576`.
   Der Docstring sagt „Eine Folge von Androhungen kann also nie im Kreis laufen“. `schaerfer354_asymmetrisch` schließt nur Kreise der Länge zwei aus; der Befundtext in Z. 131 ist richtig.
   Richtig wäre: den Satz streichen oder Transitivität beweisen.

7. **Klasse 3, § 358 Abs 2 Satz 3 mit § 397 Abs 3 EO**, `EO/Unterlassung355.lean:176`.
   Der Befund „Der Widerspruch hemmt die Vollziehung nie, auch wenn er zusteht und rechtzeitig ist“ verweist auf `erhoben358_feiertag`, das nur den einen Fall `folge358 .hemmung .besteht .ja` zeigt. Die Aussage folgt aus der Definition (`folge358`, Z. 506), ist aber nicht als allgemeiner Satz bewiesen.
   Richtig wäre: `∀ w e, folge358 .hemmung w e = .ausgeschlossen` beweisen und zitieren.

8. **Klasse 3, Mutationstest**, Abschnitte „Mutationstest“ in `Buechereintragung350`, `Gemeinschaft351`, `Herausgabe346`, `Raeumung349`.
   Die Zeilen „Sätze ohne brechenden Mutanten“ sind dort nicht behandelt (Liste unter Werkzeuge).
   Richtig wäre: je Satz ein Handmutant oder eine Begründung, wie in den anderen fünf Modulen.

9. **Klasse 4, § 357 EO**, `EO/Unterlassung355.lean:151` gegen `:424`.
   Der Kopf sagt, RS0004509 und RS0004518 würden „nicht gerechnet“. `beigabeNach357 .rechtsprechung .keine` gibt aber gerade nach RS0004509 `ausgeschlossen`.
   Richtig wäre: „gerechnet ist aus RS0004509 nur, dass es ohne Ermächtigung nicht geht; die Beschränkung auf § 356 wird nicht gerechnet“.

Anzahl: Klasse 1: 1; Klasse 2: 3; Klasse 3: 4; Klasse 4: 1.

## Werkzeuge

* `stellen.py <9 Module> --streng`: 65/65 Absätze, 116/116 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* `@nicht-modelliert`: § 350 Abs 6 Satz 2, § 354 Abs 2 Satz 4, § 355 Abs 2 Satz 4, § 359 Abs 2 Satz 3 (Aufhebungsvermerke des RIS) und der Einleitungssatz des § 352b; alle begründet.
* `hinweise.py <9 Module>`: 0 Fehler, 0 Hinweise; 216 Rechtssatz-Zitate geprüft, 0 nicht prüfbar.
* Ältere Module (acht EO, `KSchG/Strafbestimmungen`): im Diff nur Verweis- und Prosatexte, kein Code. Bestätigt.
* Schlusssatz „Keine Rechtsauskunft. Siehe README.“: in allen neun Modulen. Keine gleichnamigen Module auf main oder in den anderen Worktrees gefunden.
* `mutiere.py -j 2`, eigener voller Lauf; die Zahlen stimmen bei allen neun Modulen mit dem Bericht des Autors überein (Mutanten/gültig/getötet/überlebt/ungültig):

| Modul | Zahlen | Sätze ohne brechenden Mutanten | Definitionen ohne Killer |
|---|---|---|---|
| Buechereintragung350 | 32/26/24/2/6 | rechtsgrund350_wie_433, gegenleistung350_nachweis, konformat350_beispiele (**nicht behandelt**) | erforderlich350 (behandelt) |
| Gemeinschaft351 | 73/61/56/5/12 | unanfechtbar351_eingeschraenkt, kosten351_nie_74, rolle352_gleich (**nicht behandelt**) | rekurs351, rekursBeide351 (behandelt) |
| Gemeinschaftsversteigerung352a | 117/90/88/2/27 | keine | keine |
| Haft360 | 48/36/33/3/12 | verhaftung360_gefahr, person360_sichten (behandelt) | keine |
| Handlung353 | 124/101/95/6/23 | weg353_nie_beide, weg353_beispiele, gericht353_wie5c (behandelt) | weg353, ermaechtigung353 (behandelt) |
| Herausgabe346 | 81/67/56/11/14 | weg346_genau_einer, wegnahme347_wie_verpflichteter, vermerk348_nur_bei_wegnahme (**nicht behandelt**) | weg346, vermerk348 (behandelt) |
| Raeumung349 | 96/84/75/9/12 | titel349_beispiele, vollzug349_ohne_mittel (**nicht behandelt**) | weg349 (behandelt) |
| Unterlassung355 | 108/85/75/10/23 | widerspruch358_beispiele (behandelt) | keine |
| Willenserklaerung367 | 34/26/21/5/8 | wirkung368_sichten, klage368_beispiele (behandelt) | abgegeben367, einschlussBeide369 (behandelt) |

* Alle „überlebt“-Zeilen sind in den Modulköpfen als gleichwertig erklärt. Stichprobe `Raeumung349` Z. 255 (`ueberVerweis346` vertauscht): gleichwertig, weil weder `weg349` noch `pflicht` je `ausgeschlossen` ist.

## Satz für Satz

Wortlaut der §§ 346–369 gelesen und mit den Definitionen verglichen.

| Bestimmung | Ergebnis |
|---|---|
| §§ 346–348 | keine Befunde |
| § 349 | keine Befunde |
| § 350 | keine Befunde im Modul; Schnittstelle zu § 367 siehe Befund 1 |
| §§ 351, 352, 352c | keine Befunde |
| §§ 352a, 352b | keine Befunde. Das `offen` bei Fristenden an freien Tagen folgt dem Muster von § 54c und § 56 auf main, siehe Antwort 2 |
| §§ 353, 354 | Befund 6 |
| §§ 355–359, 363 | Befunde 3, 7, 9. Höchstbetrag 100 000 Euro je Antrag und Gesamtdauer: an der Grenze richtig |
| §§ 360–362, 365, 366 | Befunde 2, 5. Zwei Monate je Verfügung: an der Grenze richtig |
| §§ 367–369 | Befunde 1, 4 |

## Antworten auf die Zusatzfragen

**1. § 355 Abs 1 Satz 1, Haft anlässlich der Bewilligung.** Der Text legt das Ergebnis fest; ich empfehle `ausgeschlossen`. Die Exekution „geschieht dadurch, dass“ anlässlich der Bewilligung „eine Geldstrafe verhängt wird“ (Satz 1); erst „wegen eines jeden weiteren Zuwiderhandelns“ kommt „eine weitere Geldstrafe oder eine Haft“ in Betracht (Satz 2). Das Gegenargument: § 354 Abs 2 Satz 1 schreibt für die Androhung ausdrücklich „nur“, § 355 nicht. Es trägt wenig, weil § 355 Satz 1 das Mittel selbst beschreibt. Rechtssatz: Im Zwischenspeicher habe ich dazu keinen gefunden. RS0013533 (für jeden berechtigten Strafantrag eine Geldstrafe) entscheidet die Frage nicht.

**2. § 361 Satz 2, Verschiebung des Haftendes.** Ich empfehle, die Lesart in beiden Modulen zu streichen. §§ 125, 126 ZPO (über § 78 EO) regeln Fristen: Berechnung, Lauf und das Fristende an einem freien Tag („Fällt das Ende einer Frist auf …“, § 126 Abs 2). § 361 spricht von der „Haftzeit“, also der Dauer des Freiheitsentzugs, und ordnet nach deren Ablauf die Entlassung von Amts wegen an. Eine Textstelle, die die Haftzeit einer Frist gleichstellt, habe ich weder in der EO noch in den ZPO-Stellen gefunden, und keinen Rechtssatz im Zwischenspeicher (RS0133700 zu § 361 betrifft den Beweis des Sachverhalts). Die Lesart ließe eine Haft über die angegebene Zeit hinaus als möglich erscheinen. `offen` bleibt nur die Zählweise am Tag der gleichen Zahl.
Hinweis außerhalb des Pakets: Bei echten Fristen (§ 352a Abs 1, § 54c Abs 2, § 56 Abs 3) führt der Bestand umgekehrt „keine Verschiebung“ als zweite Lesart, obwohl § 126 Abs 2 ZPO dort über § 78 EO greift. Das wäre eine eigene Prüfung wert.

**3. § 367 Abs 1.** Die Rechtssätze sagen das. RS0004552: „mit Eintritt der Vollstreckbarkeit als abgegeben“. RS0012239: „gemäß § 367 Abs 1 EO mit der Rechtskraft“ (Rückziehung eines Rechtsmittels). RS0011645: „Die Rechtskraft des Urteiles ersetzt daher auch die beglaubigte Unterschrift“; dort geht es um die Urkunde für das Grundbuch, der Zeitpunkt wird also nur mittelbar gesagt. „Dazwischen offen“ ist im Gesamtergebnis (`abgegeben367`) ehrlich, in der Einzelsicht `.rechtsprechung` nicht (Befund 4).

**4. § 353 mit § 357.** RS0004628 ist richtig wiedergegeben (Widerstand „entsprechend der Bestimmung des § 357 EO durch Beigabe eines Vollstreckers“), ebenso stützen RS0000994, RS0004734 und RS0004781 die Anwendung. RS0004509 verlangt als „wesentliche Voraussetzung“ eine Ermächtigung nach § 356 Abs 1, RS0004518 eine nach „§ 356 Abs 2“ (im Modul vermerkt); beide sind richtig wiedergegeben. Falsch ist nur „die nicht gerechnet werden“ (Befund 9). Der Wortlaut des § 357 nennt § 356 Abs 1; die Wortlautsicht `nichtGeregelt` passt.

**5. § 350, Revisionsrekurs.** Ein echter Widerspruch, nicht verschiedene Fälle. Beide betreffen die Anwendung des § 528 Abs 2 Z 2 ZPO (über § 78 EO) auf Exekutionen nach § 350: RS0022851 sagt, er sei seit der WGN 1989 nicht mehr anzuwenden (zuletzt 23. 10. 2019), RS0132161 sagt, er gelte (2018, zuletzt 3. 7. 2024 mit 3Ob71/24y). 3Ob43/18x und 3Ob174/19p stehen in beiden Ketten; die Entscheidungstexte habe ich nicht gelesen. Beide Linien als Eingabe zu führen ist vertretbar.

## Eigene Mutanten

* `Gemeinschaft351.kosten351` ohne `nichtAnzuwenden74`: getötet (`kosten351_nie_74`, `kosten351_beispiele`).
* `Herausgabe346.vermerk348` mit `.werkzeug => .besteht`: getötet (`vermerk348_nur_bei_wegnahme` und ein Beispielsatz).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Volltexte der Entscheidungen; Rechtssätze nur, soweit sie in den Modulen oder im Zwischenspeicher zu den fünf Fragen standen.
* Die Einordnungen aller 216 Rechtssatz-Zitate im Einzelnen (nur maschinell die Wörtlichkeit, inhaltlich die oben genannten).
* Doppelte Eingaben zur selben Tatsache nicht systematisch über alle Definitionen.
* Die Hashes und Einträge in `stand/*.json` und `site/module.md`.
* Vollbau und Gate.
