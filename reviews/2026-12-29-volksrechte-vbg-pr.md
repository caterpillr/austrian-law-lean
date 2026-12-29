# Gegenprüfung: Vorarlberger Landes-Volksabstimmungsgesetz (`VbgVolksabstG/Abstimmung.lean`, `Fragen/VolksrechteVbg.lean`)

Stand 29. Dezember 2026. Gegen den gespeicherten Wortlaut der Gesamtfassung und die gespeicherten RIS-Seiten geprüft, ohne neue Abfragen und ohne Build. Keine Rechtsauskunft.

Die nachgerechneten Grenztage (§§ 9, 10, 11, 15, 34 bis 37, 39, 41, 49) und die Schwellen stimmen unter den jeweils gewählten Lesarten. Die Fassungsdaten im Dateikopf passen zu den gespeicherten Seiten.

## Klasse 1: falsches Ergebnis

1. `antragsfristRechtzeitig` (und `antragsfristRechtzeitigAb`) hat keine Untergrenze. § 32 Abs 2 verlangt Unterschriften „binnen acht Wochen **nach** der Beschlussfassung in dritter Lesung“. Beschluss 4. Jänner 2027, Einreichung 1. Dezember 2026: das Modell sagt `.ja`. `abstimmungstagVbg` prüft die Untergrenze, hier fehlt sie, und sie steht auch nicht unter ‚Nicht modelliert‘. Abhilfe: `Datum.le beschluss einreichung` verlangen, mit einem Satz für den Vortag. (Randfall; bei § 49 Abs 3 ist die fehlende Untergrenze ausgewiesen.)

## Klasse 2: irreführende Aussage

2. `frage_vbg_16_wochen`: Die Antwort sagt ‚der Tag selbst zählt mit‘. Die Rechnung (`plusTage kenntnis 112`) zählt den Kenntnistag nicht mit. Zählte er mit, endeten die 16 Wochen am 24. April, und der in derselben Antwort erlaubte 25. April wäre unzulässig. Auch die Lesarten im Dateikopf sagen das Gegenteil (‚Der Tag des Ereignisses … zählt nicht mit‘). Abhilfe: den Klammerzusatz streichen oder durch ‚der Tag selbst zählt nicht mit‘ ersetzen. Im Docstring von `abstimmungstagVbg` heißt ‚einschließlich des Kenntnistages‘ nur, dass dieser Tag im erlaubten Bereich liegt; das sollte so dastehen.

## Klasse 3: kleiner

3. `abstimmungstagVbg`, Kenntnis an einem Samstag: Kenntnis 2. Jänner 2027, Sonntag 25. April ist der 113. Tag, das Modell sagt `.nein`. Nach dem Wortlaut (‚zwischen‘ den beiden Tagen kein längerer Zeitraum als 16 Wochen) liegen dazwischen genau 112 volle Tage, also vertretbar zulässig. Diese Lesart ist nicht genannt; an diesem einen Tag wäre `.offen` richtig.
4. `eintragungsfristZulaessig`: Ende = Beginn + 55. Nach der Zählung, die bei § 32 Abs 2 verwendet wird (Beschluss + 56), endet die Frist einen Tag später. Zustellung 4. Jänner, Beginn 10. März 2027: Modell `.ja`, andere Lesart 5. Mai und damit unzulässig. Die Lesart ist genannt, aber kein Satz zeigt den Unterschied, und sie wird nicht offen geführt.
5. `veroeffentlichungRechtzeitig` (§ 41) ist eine Rückwärtsfrist, die ohne Verschiebung als `Bool` entschieden wird. Bei einem Abstimmungssonntag ist der letzte Tag immer ein Sonntag. Die Lesarten im Dateikopf nennen § 41 nicht. Die Regel des Projekts verlangt bei Rückwärtsfristen `offen` oder wenigstens die genannte Gegenlesart. Ebenso ungeprüft bleibt, dass die Kundmachung bis zum Ende des Abstimmungstages stehen muss (nur ‚rechtzeitig‘ begonnen).
6. `stimmkarteSchriftlich`: Ist der Mittwoch ein Feiertag (Abstimmung 10. Jänner 2027, Mittwoch 6. Jänner), sagt das Modell für den Donnerstag `.nein`. Die Rechnung ohne Verschiebung ist ausgewiesen, ein Beispiel dazu fehlt.
7. § 6 Abs 1 Satz 2 (Postlauf zählt in die Frist): Die Datumsparameter von `antragsfristRechtzeitig` und `stimmkarteSchriftlich` meinen damit den Tag des Einlangens. Das sollte in den Docstrings stehen; der Dateikopf sagt nur ‚nicht gesondert geprüft‘.
8. ‚Nicht modelliert‘ beschreibt ‚§ 19 bis § 31‘ falsch. §§ 19 bis 21 sind das Volksbegehren auf Antrag von Gemeinden nach der Landesverfassung, mit eigener Schwelle in § 21 Abs 1 (zehn Gemeinden in sechs Monaten). §§ 22 und 23 enthalten Fristen der Vorlage, §§ 30 und 31 die Volksabstimmung ohne Antrag. Nur §§ 24 bis 29 sind Gemeindeebene.
9. ‚Rechtsprechung‘: VfGH B1262/01, B1304/98 und B482/09 ‚bestätigen den Wortlaut‘ nicht. B1262/01 und B1304/98 entscheiden nichts zur Kaution, sondern betreffen die Abweisung des Antrags (B1262/01: willkürlich); B482/09 betrifft die Gemeindeebene (§ 59). Von den vier Entscheidungen äußert sich nur WI-11/04 zu § 9 (keine Bedenken gegen Abs 3 in Verbindung mit Abs 2).
10. Befund ‚Verweis ins Leere‘: Die gespeicherten Seiten klären die Frage weitgehend. WI-11/04 zitiert § 18 Abs 1 als damalige Ergebnisbestimmung; spätestens in der Fassung ab 14. Mai 2014 steht sie in § 15. Das spricht für einen stehen gebliebenen Verweis. Nach AGENTS.md 8a gehören Fassungsgeschichte, Issue und Seite unter `site/fehler/` dazu.
11. ‚Geltungsbeginn‘: ‚Die Funktionen ohne Zusatz gelten für jedes Datum‘ und ‚sagt das Modell daher nichts‘ widersprechen einander. Gemeint ist: Sie rechnen für jedes Datum, ihr Ergebnis gilt aber nur ab den Fassungsdaten.
12. `kundmachungVbg`: Die Offenheit beruht darauf, dass Art 35 der Landesverfassung nicht gelesen ist. Das ist ehrlich ausgewiesen, ließe sich aber wohl durch eine Abfrage klären.

## Als wirkungslos eingestufte Bestimmungen, nachgelesen

§ 40 (Zuwarten mit der Anordnung), § 50 und § 53: für die modellierten Funktionen ohne Wirkung. Bei § 53 (Verschiebung auf den nächsten Tag) wäre der ursprüngliche Sonntag, nicht der Montag, als `abstimmung` einzusetzen. Die Einordnung von § 19 bis § 31 als Gemeindeebene ist falsch (Punkt 8).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | `antragsfristRechtzeitig`: Einlangen vor der Beschlussfassung ist `nein`; Satz `vbg_antrag_vor_beschluss`. |
| 2 | Antwort: „der Tag selbst zählt nicht mit“; Docstring klargestellt. |
| 3 | 113. Tag ab Kenntnis ist `offen`, Beispiel ergänzt. |
| 4 | Unverändert: Acht Wochen als Zeitraum von 56 Tagen ab dem ersten Tag; Lesart im Kopf genannt. |
| 5 | `veroeffentlichungRechtzeitig` gibt eine Wertung: 41 bis 43 Tage vorher `offen`; Lesart und Grenzbeispiele ergänzt. |
| 6 | Beispiel mit Feiertag am Mittwoch ergänzt. |
| 7 | Docstrings: Datum ist der Tag des Einlangens. |
| 8 | „Nicht modelliert“ berichtigt. |
| 9 | Rechtsprechung: nur WI-11/04 zu § 9. |
| 10 | Befund ergänzt (WI-11/04 gibt § 18 Abs 1 als damalige Ergebnisbestimmung wieder). Kein Issue und keine Seite unter `site/fehler/` in diesem Beitrag; offene Frage im PR-Text. |
| 11 | „Geltungsbeginn“ widerspruchsfrei gefasst. |
| 12 | Unverändert: Art 35 der Landesverfassung nicht gelesen, als Lesart ausgewiesen. |
