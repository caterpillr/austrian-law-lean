# Review: Landes-Vergaberechtsschutz, einstweilige Verfügung, Feststellung, Rechtsfolgen, COVID-19

Gegen die RIS-Volltexte (Fassung 23. 12. 2026). Keine Rechtsauskunft. Klasse 1 = falsches Ergebnis, 2 = irreführende Aussage oder still entschiedene Lesart, 3 = fehlender Punkt.

## Befunde

1. **Klasse 1, `LandesVergabe/Rechtsfolgen.lean`, `widerrufUnwirksam`, Kopf „Nicht modelliert“.** „Die Unwirksamerklärung des Widerrufs in Vorarlberg: das Gesetz hat keine solche Bestimmung“ ist falsch. § 18 Vergabenachprüfungsgesetz (`LVB40005097`, dazu § 4 Abs 4 und § 17 Abs 3) regelt sie: Widerruf ohne Mitteilung oder Bekanntmachung und ohne anerkannten Grund, Interesse des *Antragstellers* überwiegt, nicht bei fehlender echter Chance. Der Docstring („In Vorarlberg nicht geregelt“) ist ebenso falsch. Vorschlag: § 18 modellieren (eigene Voraussetzungen, anders als K § 29) oder ehrlich „nicht modelliert“.
2. **Klasse 1, `vertragsfolge`, `vertragsfolgenZeitgerecht`.** K § 28 Abs 8, S § 26 Abs 8, Bgld § 16 Abs 8, Stmk § 22 Abs 7 (Abs 2 ff gelten nicht bei zulässiger freiwilliger Bekanntmachung und Zuschlag nach zehn Tagen, Antrag Z 2) fehlen ganz. Der Kopf behauptet, sie seien „als Eingabe (`bekanntgemachtUndGewartet`)“ vorhanden; diese Eingabe gibt es nicht. So ein Fall ergibt im Oberschwellenbereich `.nichtig`. Vorschlag: Eingabe ergänzen.
3. **Klasse 1, `Feststellung.lean` `antragsfristEnde`, `antragZulaessig`.** Verfahrenshilfe verlegt den Fristbeginn auf die Zustellung des Bestellungsbeschlusses samt Unterlagen (K § 13 Abs 1 Z 4, S § 9 Abs 1 Z 4, Vbg § 4a lit d, Bgld § 18b Abs 2, Stmk § 26 Abs 2). Weder Eingabe noch „Nicht modelliert“. Steiermark, Kenntnis 2. 3., Verfahrenshilfe beantragt, Zustellung 4. 5., Antrag 20. 5. 2026: Modell `.nein`, zulässig wäre er.
4. **Klasse 1, `Feststellung.lean` `fortfuehrungEnde` (COVID).** `covidFrei` prüft nur das Fenster ab `kenntnis`, nicht den Höchstrahmen ab `zuschlag`. Kärnten, Zuschlag 2. 11. 2019, Kenntnis 1. 5. 2020: Ende 4. 5. 2020, ein Antrag am 10. 5. gilt als verspätet. Der Rahmen lief durch die nicht eingerechnete Zeit (ab 22. 3., § 2 Abs 1 Z 1 COVID-19-VwBG, § 3 Begleitgesetz Vergabe) und endet später. Vorschlag: auch das Rahmenfenster prüfen.
5. **Klasse 2 (unbetroffene Fristen unterdrückt), `antragsfristEnde`, `vertragsfolgenZeitgerecht`.** Das Fenster ist pauschal 185 Tage, auch für 42 und 30 Tage. Kenntnis 1. 10. 2019 in der Steiermark oder Vorarlberg: `none`, obwohl die Frist im November 2019 endete. Kärnten, Zuschlag und Mitteilung Oktober 2019, 30 Tage: `none`. Vorschlag: die tatsächliche Fristlänge je Land und Zweig. Ferner: § 3 Begleitgesetz Vergabe beendete die Verlängerung am 5. 4. 2020; Fristen mit Beginn danach bis 30. 4. sind unbetroffen, liefern aber in allen Modulen `none` (vorsichtig, aber im Kopf nicht als Überunterdrückung gesagt).
6. **Klasse 1, `Verfuegung.lean` `verstossFolge` / `covidNotvergabeAusschluss`.** § 5 Begleitgesetz Vergabe nimmt dem *Antrag* (Untersagung von Angebotsöffnung, Rahmenvereinbarung, Zuschlag) die Wirkung; das Modell fragt nach der *Handlung*. Kärnten, begehrt `[.zuschlag]`, Widerruf am 4. 5. 2020, Notvergabe `.ja`: `.offen`, richtig `.nichtErfasst` (keine Sperre). Begehrt `[.widerruf]`, Zuschlag: `.nichtErfasst`, richtig `.offen` (der Widerrufsantrag behält die Wirkung). Vorschlag: aus `begehrt` die Untersagungen streichen, denen § 5 die Wirkung nimmt, dann prüfen.
7. **Klasse 2, `geldbusseBasis` (Bgld, Stmk).** § 22 Abs 8 Stmk und § 16 Abs 10 Bgld 2018: „nach dem Umfang jenes Teiles … zu bemessen, der … nicht aufgehoben wird“. Das Modell entscheidet mit VwGH 2013/04/0046 X04 (Fassung 2012, ohne diesen Satz an dieser Stelle; Bgld doppelte Analogie) fest für die ganze Summe: Burgenland, 1 Mio. Euro, 400 000 aufrecht, Buße 200 000: `some true`. Nach AGENTS.md (Rechtssatz zur früheren Fassung) `offen`, wenn Wortlaut und Rechtssatz-Lesart auseinandergehen.
8. **Klasse 2, `geldbusseZuVerhaengen` Steiermark.** § 22 Abs 8 nennt nur das Absehen; anders als K, S, Bgld Abs 9 fehlt „nur teilweise, mit dem Zeitpunkt … oder später aufgehoben“. Das Modell gibt für `.teilweise` und `.abZeitpunkt` `.ja`, ohne den Unterschied zu nennen. Für `.teilweise` trägt X02 (2012, Analogie, so benennen); für `.abZeitpunkt` trägt nichts Gelesenes: `offen`.
9. **Klasse 2, `vertragsfolge`, Länderunterschied eingeebnet.** Das Absehen erfasst in K § 28 Abs 2 (Oberschwelle) nur Nichtigerklärung und Aufhebung nach Abs 4, in S § 26 Abs 2 und Abs 6 (beide Schwellen) nur Abs 3 bzw. 4; Abs 5 nennen nur Bgld, Stmk und K Abs 6. Salzburg, Absehen und Aufhebung ab Zeitpunkt beantragt, zwingende Gründe `.ja`: `.aufrecht`; ob Abs 5 daneben offensteht, ist offen.
10. **Klasse 3, `antragNochMoeglich`, `entscheidungGewahrt`.** Nach einem Zuschlag bleibt mit `npGestellt = true` `.ja` (Voraussetzung „vor Zuschlag“ weder Eingabe noch Annahme). Für Vorarlberg wendet das Modell die Absendungsregel an, die § 21 Abs 1 nicht enthält; nicht als Lesart genannt.
11. **Klasse 3, Docstring `vergaberecht_feststellung_entscheidungsfrist`.** „zwei Monate (Kärnten) bis 4. Mai offen“ beweist kein Fall (nur 14. 4., Steiermark 2. 5.).

## Geprüft und in Ordnung

Eigene Antworten vor dem Lesen der Rümpfe (beim Auszug der Fragetexte waren einzelne Satzzeilen sichtbar): 12. 3. und 17. 3. 2026 (10 und 15 Tage), 13. 4. (6 Wochen), 1. 4. (30 Tage), 2. 9. (6 Monate), Werktage Vbg 13. bis 16. 3.; alle wie im Modell. Sanktionen der aufschiebenden Wirkung je Land (Salzburg Rahmenvereinbarung, Vorarlberg „nur das Beantragte“), Mutwillensdeckel samt Lücken im Feststellungsverfahren, Höchstrahmen nur K, S, Bgld, Zeitschranke (Stmk Absendung, Spanne 2./3. 9.), Geldbuße bei verspätetem Antrag (Stmk offen), Widerruf K, Bgld, Stmk, Salzburg, §§ 14, 15 Vbg, Höchstsätze. Rechtssätze: Abfrage „LVergRG Stmk 2012 §22“ (VwGH) wiederholt, vier Treffer, X02 und X04 wörtlich; die Zitate zu Ro 2019/04/0017 und Ra 2022/04/0131 stimmen mit dem Abfrageprotokoll. Stmk §§ 13, 15, 20, 21 und K § 30 haben zu Recht keine Entsprechung im Modell; Vbg § 18 und K § 13 gehören hinein (Befunde 1 und 3).

## Nicht geprüft

Kein Gesamtbau, keine Gate-Skripte; Befunde 2 bis 9 an Text und mit `#eval` in einer Testdatei nachvollzogen, soweit ein Aufruf möglich war.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | behoben: `widerrufUnwirksamVorarlberg` (§ 18), Kopf berichtigt |
| 2 | behoben: Feld `freiwilligBekanntgemacht`, Folge `regelnGeltenNicht` |
| 3 | behoben: `antragsfristEndeNachVerfahrenshilfe` |
| 4 | behoben: COVID-19-Fenster auch ab dem Zuschlag |
| 5 | behoben: Fristlänge je Land und Zweig; Überunterdrückung nach dem 5. April 2020 im Kopf genannt |
| 6 | behoben: `folgeBeiNotvergabe` knüpft an den Antrag |
| 7 | behoben: Höchstgrenze in Steiermark und Burgenland zwischen beiden Lesarten `offen` |
| 8 | behoben: `abZeitpunkt` in der Steiermark `offen`, X02 als Analogie genannt |
| 9 | behoben: Absehen neben Abs 5 in Salzburg und Kärnten (Oberschwelle) `offen` |
| 10 | als Annahme und Lesart in Docstring und Kopf genannt |
| 11 | behoben: Fall 4. Mai ergänzt |

Zusätzlich nach dem Review: Funktionen, die mit Tageszahlen rechnen, geben für Tage vor dem Jahr 2000 kein Ergebnis.
