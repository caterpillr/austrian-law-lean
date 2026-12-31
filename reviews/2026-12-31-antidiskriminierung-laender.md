# Review 31. 12. 2026: Gleichbehandlung im Landesdienst OÖ, Salzburg, Steiermark (`antidiskriminierung-laender`)

Geprüft gegen die gespeicherten RIS-Texte und `RIS-WEB.md`, ohne Build und ohne RIS-Abfrage. Pfade unter `AustrianLawLean/`.

## Funde

1. **Klasse 1.** `OoeGlBG/Entschaedigung.lean:10-11, 22, 27, 53` (`mindestEntschaedigungAb`). § 18 Abs 3 in LOO40022782 und LOO40027068 (bis 18. 6. 2026): „durch eine sexuelle oder sonstige Belästigung beträgt mindestens 1.000 Euro“; erst die geltende Fassung ergänzt „oder Diskriminierung wegen einem der Gründe des § 3 Abs. 1“ (LGBl. 57/2026). Eine Diskriminierung (keine Belästigung) aus 2022 ergibt 1 000 Euro Mindestbetrag, nach dem damaligen Gesetz gab es dafür keinen. Auch „Abs 3 unverändert“ und „in allen drei Fassungen gleich“ sind falsch.
2. **Klasse 1.** `Fragen/AntidiskriminierungOeSbgStmk.lean:76-80` (`frage_stmk_hemmung_ende`). § 27 Abs 9 StLGBG: „Die Hemmung der Fristen endet mit der Mitteilung nach § 40 Abs. 10“; § 40 Abs 10 ist die Mitteilung der Dienstgeberin, ob die Vorschläge des Gutachtens „verwirklicht wurden“ (acht Wochen). Die Mitteilung der Kommission, kein Gutachten zu erstellen, ist § 40 Abs 7. Die Antwort „bis 15. Oktober 2027“ beendet die Hemmung mit einem Ereignis, das das Gesetz dafür nicht nennt (für die Ablehnung ist das Ende offen).
3. **Klasse 1.** `StmkLGlBG/Fristen.lean:83` (`endeNachHemmung`). § 27 Abs 9 hemmt die laufende Frist; bei Belästigung beginnt sie erst „mit dem Zeitpunkt der Beendigung der Belästigung“ (Abs 6). Die Funktion kennt keinen Fristbeginn: Antrag 1. 1. 2027 (Belästigung dauert an), Ende der Belästigung 1. 1. 2028, rechnerisches Ende 1. 1. 2031, Mitteilung 1. 6. 2027 ergibt ein Ende um den 1. 6. 2031, obwohl die Hemmung vor Fristbeginn endete und die Frist am 1. 1. 2031 abläuft.
4. **Klasse 1.** `OoeGlBG/Fristen.lean:107` (`rechtzeitigMitHemmung`). § 19 Abs 7: Hemmung nur „der Fristen nach Abs. 1 bis 5“. `.kommissionDreiMonate` (§ 24 Abs 4) mit `hemmung = .ja` ergibt nach Fristablauf `offen`, nach Gesetz `nein`.
5. **Klasse 1 (Grenztag).** `StmkLGlBG/Fristen.lean:83` (`endeNachHemmung`, `Datum.lt antrag rechnerisch`). Antrag am letzten Tag der Frist: sie ist noch nicht abgelaufen und daher gehemmt; die Funktion gibt das alte Ende zurück (nach der Mitteilung also „abgelaufen“), beim Antrag einen Tag früher dagegen Mitteilung plus einen Tag.
6. **Klasse 2.** `OoeGlBG/Fristen.lean` (`Frist`, Nicht modelliert). § 19 Abs 1 Satz 3: ohne Äußerung binnen drei Monaten oder bei Ablehnung „kann der Anspruch binnen weiterer drei Monate gerichtlich geltend gemacht werden“. Diese Klagefrist fehlt und steht nicht unter „Nicht modelliert“; wer nur `dienstgeberDreiMonate` liest, kann sie versäumen.
7. **Klasse 2.** `StmkLGlBG/Fristen.lean:54` (Modultabelle „§ 27 Abs 1 bis 9“). § 27 Abs 3 („binnen sechs Monaten“ für §§ 19, 20, 22 und Beamte nach § 21) und Abs 5 Satz 2 (sechs Monate, provisorische Beamte) haben keine Funktion; § 45 Abs 4 („Die Einbringung eines Antrages auf ein Schlichtungsgespräch bewirkt eine Hemmung der Fristen nach § 27 Abs. 3“) fehlt. Nichts davon steht unter „Nicht modelliert“.
8. **Klasse 2.** `SbgGlBG/Fristen.lean` (Kopf, „Geltungsbeginn“). § 55 Abs 1 gilt für „§ 20 Abs 1, 2 und 3 und § 36 Abs 4, 7 und 8“; der Kopf nennt nur § 20, und die Lücke zu § 36 ist nicht ausgewiesen.
9. **Klasse 3.** `SbgGlBG/Entschaedigung.lean:15`. „Ein Vorgang vor dem Beginn der jeweils geprüften Fassung ergibt `none`“: `bewerbungsersatz` und `aufstiegErsatz` haben kein Datum und geben immer einen Betrag (nur `belaestigungMindestAb` prüft).
10. **Klasse 3.** `StmkLGlBG/Entschaedigung.lean:15`. „Für einen Vorgang davor gibt keine Funktion einen Betrag zurück“: `ersatzHaetteStelle`, `ersatzBessereEignung`, `aufstiegErsatz`, `belaestigungMindestCent` haben kein Datum.
11. **Klasse 3.** `StmkLGlBG/Entschaedigung.lean:84` (Docstring `belaestigungMindestCent`). § 25 Abs 3: „Soweit der Nachteil nicht in einer Vermögenseinbuße besteht“. Der Docstring sagt „soweit kein Vermögensschaden vorliegt“; wer auch einen Vermögensschaden hat, liest daraus, der Mindestbetrag für die persönliche Beeinträchtigung entfalle.
12. **Klasse 3.** `SbgGlBG/Fristen.lean:73` (Docstring `vierzehnTage`). § 20 Abs 1 Z 3: Feststellungsklage „binnen 14 Tagen ab dem Ende des Dienstverhältnisses“, nicht „ab Zugang“; § 20 Abs 3 Satz 3: beim provisorischen Beamten ab Ablauf des Tages der Kenntnis. Eingabe des Zugangstags statt des Endes ergibt ein falsches Fristende.
13. **Klasse 3.** `OoeGlBG/Entgelttransparenz.lean:20-22`. „Die Funktionen nehmen die Zahl als Eingabe“ auch für § 8c Abs 1 (unter 50 Bedienstete): keine Funktion dafür.

Klasse 4 (falsches Beispiel): keine.

## Geprüft ohne Befund

`berichtFuer`, `korrekturPflicht`, `korrekturFrist`, `auskunftFrist`; OÖ `endeVon` (alle Dauern) und `hemmungUrlaubEnde`, `gutachtenFrist`, `nachkommenFrist`; Verordnung `ausschreibungEnde`, `bewerbungsfristWertung`, `stellungnahmeRechtzeitig`; Salzburg `bewerbungsersatz`, `entgeltEntschaedigung`, `aufstiegErsatz`, `belaestigungMindestAb`, `neunMonate`, `neunMonateNachUnterlassen`, `fristEndeCovid` samt Grenzbeispielen (15./16. 3., 30. 4., 1. 5. 2020), `gutachtenAntragFrist`, `ersteinschaetzungAntragFrist`; Steiermark `ersatzHaetteStelle`, `ersatzBessereEignung`, `aufstiegErsatz`, Betrag 1 500 Euro, `bewerberFrist`, `gutachtenAntragFrist`, `umsetzungFrist`, `schlichtungFrist`, `ausschreibungVerlangen`; die übrigen Fragen samt Rechnung.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Oö. Mindestbetrag Diskriminierung | Gefixt: `OoeGlBG/Entschaedigung.lean` trennt `mindestBelaestigungAb` (ab 1. 8. 2021) und `mindestDiskriminierungAb` (ab 19. 6. 2026, LOO40027080); Kopf und Beispiele angepasst. |
| 2 Stmk-Frage zur Hemmung | Gefixt: Frage und Satz nehmen jetzt die Mitteilung der Dienstgeberin nach § 40 Abs 10 nach einem Gutachten (14. 11. 2027). |
| 3 Stmk Belästigung, Antrag vor Fristbeginn | Gefixt: `endeNachHemmung` hat den Beginn als Parameter; Antrag vor dem Beginn ergibt `none`. |
| 4 Oö. Kommissionsfrist und Hemmung | Gefixt: `rechtzeitigMitHemmung` ignoriert die Hemmung für `kommissionDreiMonate`; Beispiel angefügt. |
| 5 Stmk Grenztag | Gefixt: Antrag am letzten Tag hemmt mit Restfrist 0 (`le` statt `lt`); Beispiel angefügt. |
| 6 Oö. weitere Klagefrist | Im Kopf unter „Nicht modelliert“ genannt. |
| 7 Stmk § 27 Abs 3, Abs 5 Satz 2 und § 45 Abs 4 | Im Kopf unter „Nicht modelliert“ genannt; § 45 Abs 1 gerechnet. |
| 8 Sbg. § 36 unter § 55 | Im Kopf genannt; nicht gerechnet. |
| 9, 10 „Vorgang davor ergibt none“ | Gefixt: Wortlaut in beiden Kopfzeilen korrigiert; nur die Funktionen mit Datum prüfen es. |
| 11 Stmk „Vermögensschaden“ | Gefixt: Docstring und Befund nennen „Vermögenseinbuße“ wie im Gesetz. |
| 12 Sbg. vierzehnTage | Gefixt: Docstring trennt Anfechtung (ab Zugang) und Feststellungsklage (ab Ende). |
| 13 § 8c Abs 1 (50 Bedienstete) | Gefixt: als nicht gerechnet benannt. |
