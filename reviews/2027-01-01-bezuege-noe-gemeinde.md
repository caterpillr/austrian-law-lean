# Review: NÖ Gemeinde-Bezügegesetz (20000131), Amtsbezug und Pension

## Geprüft
`AustrianLawLean/NOeGBezG/Amtsbezug.lean`, `AustrianLawLean/NOeGBezG/Pension.lean`, `AustrianLawLean/Fragen/NOeGBezG.lean`. Normtext: lokale Gesamtfassung zum 1. 1. 2027 (`NÖ-20000131.txt`); zur Gegenkontrolle von Befund 1 auch `NÖ-20000052.txt` (§§ 15, 19).

## Schritt 1: eigene Antworten (nur aus dem Text, vor Lektüre des Modells)
- 1.000 Ew.: 35 v.H. zulässig, 36 nicht; 2.501 Ew.: 50 zulässig, 49 nicht.
- 113 Monate = 9 Jahre (keine Pension); 114 und 119 = 10 Jahre; 738 Lebensmonate bei Ausscheiden: § 12 Abs 1 Z 1.
- Sonderzahlung auf 3.000,01 Euro: 1.500,005 Euro, keine Rundungsregel. Verkürzung „länger als ein Monat“: Zählweise und betroffene Tage nicht geregelt.
- Pension nach 20 Jahren 80 v.H., nach 25 Jahren gedeckelt 80 v.H.
- Abfindung: 4 Jahre keine (Rückerstattung), 5 Jahre 4fach, 9 Jahre 8fach, 10 Jahre keine (Pensionsanspruch). Beitrag auf 10.000,01 Euro: 1.175,001175 Euro, nicht gerundet.
- Wegen §§ 22 bis 25 gilt das alles nur für Altfälle; wer nach dem 30. 6. 1998 erstmals Bürgermeister wurde, fällt unter das LGBG 1997.

## Befunde

1. **Klasse 1.** Alle drei Dateien (`beginn`, `pensionsProzent`, `abfindungsFaktor`, `beitrag`, `festsetzbar`, `nachVerhinderung`, alle `frage_noe_gbezg_*`): Der Geltungsbereich nach §§ 22 bis 25 fehlt in den Antworten. § 25 Abs 1 Z 2: Für Personen, „die erst nach dem 30. Juni 1998 erstmals mit dem Amt des Bürgermeisters betraut werden, ist anstelle dieses Gesetzes das NÖ Landes- und Gemeindebezügegesetz 1997 anzuwenden“. § 22 Abs 1: Pension nur bei zehn Amtsjahren mit Ablauf des 30. 6. 1998; § 22 Abs 3 Z 2 lit a nimmt für die Altfälle § 11 (Abfindung) ausdrücklich aus. Szenario: „Sie haben neun Jahre und sechs Monate gedient und scheiden mit 62 aus“ (heute also Amtsbeginn um 2017): Modell und Frage sagen Ja, Pension; richtig ist kein Anspruch nach diesem Gesetz. Ebenso: Abfindung „das Sechsfache“ nach sieben Jahren, und Verkürzung nach einem Monat (LGBG § 19 Abs 4: länger als zwei Monate).
2. **Klasse 1.** Kopf `Pension`: „für Bürgermeister nach § 23 oder vor 2007 ist das Ergebnis `offen`, es wird nicht gerechnet“. Keine Funktion hat einen solchen Ausgang oder eine solche Eingabe. `beginn 120 738` und `pensionsProzent 120` rechnen immer; `beginnStichtag` prüft nur das Jahr 2015.
3. **Klasse 1.** Kopf `Pension` („Nicht modelliert“, § 12 Abs 1 Z 2) und Doc von `Beginn.mitVollendung738`: „der Monatserste ist im Wortlaut nicht genannt“, der Text „bricht dort ab“. Falsch. Z 2 und Z 3 bilden einen Satz: „mit dem auf die Vollendung des 738. Lebensmonats (61 Jahre und 6 Monate) oder … mit dem auf den Eintritt der Unfähigkeit … folgenden Monatsersten“. Die Pension beginnt also mit dem auf die Vollendung folgenden Monatsersten; die angebliche offene Lesart besteht nicht.
4. **Klasse 1.** Kopf `Pension`: „Lebensmonat 720 bis 736 für Amtsbeginne bis 2007“. § 27 Abs 1 knüpft an den „Anfall der Bürgermeisterpension“ (bis Juni 2007), nicht an den Amtsbeginn. Wer 1990 begann und 2010 die Pension erhält, hat 738, nicht 720 bis 736.
5. **Klasse 2.** `pensionsProzent` (Doc: „`none`, wenn es keinen Anspruch gibt“) und `frage_noe_gbezg_pension` („gibt es keinen Anspruch“): § 12 Abs 2 wendet § 65 Abs 1 GBDO (alte Fassung) sinngemäß auf die Unfähigkeit zur Funktionsausübung an. Ob daraus ein Anspruch unter zehn Jahren folgt, ist ohne GBDO **unsicher**; „kein Anspruch“ ohne Einschränkung ist weiter als das Modell.
6. **Klasse 2.** `pensionsProzent`: Die Lesart der Halbjahresrundung für § 13 Abs 3 ist im Kopf genannt, aber fest verdrahtet; kein Satz zeigt den Unterschied (126 Monate: 53 v.H. nach der Lesart, 50 v.H. bei vollen Jahren). AGENTS.md verlangt beides oder einen offenen Ausgang.
7. **Klasse 2.** `## Befunde` in `Pension`: „Die Abfindung gibt es nur für 5 bis 9 Amtsjahre“, „steigt um 3 v.H. je weiterem Jahr“ und „Beitrag … nur bei ganzzahligem Cent-Ergebnis bestimmt“ sind Allaussagen; für die ersten beiden gibt es nur Beispiele, für die dritte nur ein Beispielpaar, keinen Satz mit ∀.
8. **Klasse 2.** `beitrag`: § 17 Abs 1 Satz 2 fehlt in Doc und „Nicht modelliert“: Im Fall des § 10 Abs 3 ist der Beitrag von der Entschädigung der Vertretungsperson zu leisten, nicht von Amtsbezug und Sonderzahlungen des Bürgermeisters.
9. **Klasse 3.** Kopf `Pension`, „Geltungsbeginn“: nennt `festsetzbarStichtag` (gehört zu `Amtsbezug`); gemeint ist `beginnStichtag`, und es geht um Ausscheiden, nicht um Festsetzungen.
10. **Klasse 3.** Kopf `Amtsbezug`, „Einheiten“: ‚[Schlussteil zu allen Punkten davor]‘ wird wie ein Wort des Gesetzes angeführt; es ist eine Markierung des Textabzugs.
11. **Klasse 3.** `frage_noe_gbezg_abfindung`: Antwort beginnt mit „Ja“ auf „Wie hoch“. Sie stellt den Sonderzahlungsanteil als bloßen Zuschlag neben das Sechsfache; ob der Faktor auch diesen Anteil vervielfacht, lässt § 11 Abs 1 sprachlich offen (**unsicher**).
12. **Klasse 3, unsicher.** Kopf `Pension`, „Rechtsprechung“: Die Treffer gingen zur „Vorgängerfassung … nicht zu diesem Gesetz“. Die genannten §§ 23, 24 (Option, zehn Jahre, Zeiten vor dem 1. 7. 1998) stehen aber wortgleich in der Sache im vorliegenden Text. Die Entscheidungen 2010/12/0176 und 94/12/0077 liegen nicht im lokalen Zwischenspeicher; ihr Inhalt ist nicht geprüft.
13. **Klasse 4.** Kopf `Pension`, „Fassung“: „beide seit 1. Jänner 2015“ bei vier Paragraphen.

## Ohne Befund
Stufen und Grenzen in `spanne`, die Rundungs-Ausgänge, `amtsjahre`, die Faktoren der Abfindung und der Deckel von 80 v.H. stimmen mit dem Text überein. Die geprüften „…“-Zitate aus §§ 4, 10 und 12 stehen im Normtext.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Kl. 1, Geltungsbereich §§ 22 bis 25) | angenommen: Kopf „Geltungsbereich“ in `Amtsbezug` und `Pension`; Pensionsanspruch verlangt `monateBis1998` (zehn Jahre bis 30. Juni 1998); Fragen auf Altfälle umgestellt; Frage zur Pension ohne Gültigkeit für später Betraute |
| 2 (Kl. 1, „offen“ bei Stichtag) | angenommen: Kopf korrigiert; `beginnStichtag` gibt vor 2015 `none`, sonst unverändert |
| 3 (Kl. 1, Z 2 „abgebrochen“) | angenommen: Z 2 und Z 3 als ein Satz beschrieben, Beginn mit dem Monatsersten nach der Vollendung; Lesart im Kopf benannt |
| 4 (Kl. 1, § 27 Lebensmonate) | angenommen: Kopf nennt den Anfall bis Juni 2007, nicht den Amtsbeginn |
| 5 (Kl. 2, GBDO-Unfähigkeit) | angenommen: „kein Anspruch“ als „nach Z 1 und 2“ beschrieben, Z 3 ausdrücklich nicht geprüft |
| 6 (Kl. 2, Halbjahresrundung) | angenommen: `pensionsProzentVolleJahre` als Gegenstück, Beispiel 126 Monate (53 gegen 50) |
| 7 (Kl. 2, Allaussagen in Befunden) | angenommen: Befunde als Beispiele oder mit Satz (`pension_hoechstens_80`, `abfindung_nur_5_bis_9`) belegt |
| 8 (Kl. 2, § 17 Abs 1 Satz 2) | angenommen: in `beitrag` und „Nicht modelliert“ genannt |
| 9 (Kl. 3, falsche Funktion im Geltungsbeginn) | angenommen: `beginnStichtag` |
| 10 (Kl. 3, Schlussteil als Zitat) | angenommen: Markierung als Wort ohne Zitatzeichen |
| 11 (Kl. 3, Abfindung „Ja“ ohne Sonderzahlungsanteil) | Frage bleibt, mit Hinweis, dass der Anteil offen ist; die Frage ist auf Ausscheiden vor 1998 beschränkt |
| 12 (Kl. 3, unsicher, Vorgängerrechtssätze) | teilweise: Kopf sagt nun, dass der Rechtssatzwortlaut über die Suche gelesen, der Entscheidungstext nicht gelesen wurde; Übertragung bleibt ausgeschlossen |
| 13 (Kl. 4, Fassungsdatum) | angenommen: nach dem RIS-Index seit 1. Jänner 2015 |
