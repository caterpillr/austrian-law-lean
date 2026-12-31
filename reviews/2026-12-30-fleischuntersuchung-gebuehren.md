# Review Fleischuntersuchungsgebühren (Stmk StFlUGV 2024, Ktn Gesetz 2015)
Ablauf: zuerst nur der Gesetzestext, dann das Modell. Nichts gebaut.
Blind: (a) 7 Einheiten: Zeitgebühr. (b) 89,80 €, plus Aufwandersatz/Zuschläge. (c) 40+10=50 Min: 3 Viertelstunden, 5 Min Rest zählen nicht.
(d) 15.4.2026 ist ein Mittwoch: 16.4. ist verspätet, keine Verschiebung. (e) ja. (f) Tat 31.10.2015: nicht § 14 Abs 1 dieses Gesetzes (§ 16 Abs 3).

## Klasse 1 (falsches Ergebnis für echte Personen)
1. `KrntFleischUG/Gesetz.lean`, `istErklaerung` + Beispiel (1.3./16.3.2026) = `.ja`: 1.3. und 15.3.2026 sind Sonntage. Die zwei Wochen enden nach § 108 Abs 3 BAO erst am Mo 16.3.; an dem Tag kann der Antrag noch gestellt werden. Falsch `ja`. Ohne gerechnete Verschiebung darf am Tag nach dem rechnerischen Ende höchstens `offen` stehen, oder die Verschiebung wird gerechnet.
2. ebd., `istErklaerung`: Text „nicht innerhalb von zwei Wochen … beantragt“. `antragGestellt : Bool` hat kein Datum; ein verspäteter Antrag (etwa nach zwei Monaten) gibt `.nein`, obwohl die Mitteilung Erklärung ist.
3. ebd., `uebermittlungRechtzeitig` / Befund 1 / `frage_fleisch_ktn_aufzeichnungen`: Text „bis zum 15. des … folgenden Monats“. Der Code gibt für JEDE Verspätung `offen`, auch wenn der 15. ein Werktag ist; `.nein` kommt nie vor. Befund und Docstring begründen `offen` mit Wochenende/Feiertag; die Frage behauptet das für den 15.4.2026 (Mittwoch). Richtig: `.nein` an Werktagen, `offen` nur, wenn der 15. auf Sa/So/Feiertag fällt. Folge: § 8 Abs 3 Satz 1 ist aus Daten nie ableitbar (`abrechnungAusKasse .nein .nein` unerreichbar).
4. ebd., COVID-Zweig in `uebermittlungRechtzeitig`: auch eine klar fristgerechte Übermittlung (etwa vor dem 15.4.2020) gibt `offen`; eine Hemmung kann die Frist nur verlängern. Zweig erst nach der Prüfung `uebermittelt ≤ 15.` anwenden. Er steht weder im Kopf noch in den Befunden, ohne Fundstelle.
5. ebd., `strafrahmen` / `frage_fleisch_ktn_strafe`: Text „sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“. Die Subsidiarität fehlt ganz (weder Eingabe noch Annahme noch „Nicht modelliert“); Antwort „Bis zu 2.500 Euro“ ohne Vorbehalt.
6. `Fragen/Fleischuntersuchung.lean`, `frage_fleisch_stmk_zeit` (und `…_halbe_erste`): „Wie viel zahlt man je Untersuchungsorgan?“ 74,40 €. Nach § 4 Abs 3 („ist … Aufwandersatz in Höhe von 15,20 Euro zu entrichten“) kommen je Organ und Vorgang 15,20 € dazu (89,60 €), bei Rückstandskontrolle auch § 4 Abs 1. „Was kostet das? 89,80“ ebenso nur die Pauschale. Frage auf „Zeitgebühr/Pauschale“ einschränken oder den Aufwandersatz nennen.

## Klasse 2 (irreführende Aussage)
7. `frage_fleisch_stmk_zeit`: „Eine Untersuchung dauert 40 Minuten“. Zeitgebühr gilt nur in den Fällen des § 3 Abs 1 (etwa mehr als sechs Einheiten); sonst deckt die Pauschale Zeit und Rüstzeit (§ 2 Abs 3). Fall fehlt in der Frage.
8. `Gesetz.lean`, Befund 2 „nimmt die Abrechnung nicht sofort“: Text „hat … nicht stattzufinden“. „Ermessen der Landesregierung“: Text „hat … auf Antrag … zu verlängern“ (gebunden in berücksichtigungswürdigen Fällen; Spielraum nur bei der Dauer).
9. ebd., `abrechnungAusKasse`: `_, .ja => .ja` auch, wenn erst nach der verlängerten Frist übermittelt wurde; Docstring „bei einer auf Antrag verlängerten Frist“ verschweigt, dass diese eingehalten sein muss.
10. ebd., `vorschussVerlangt`: Regel (§ 64 Abs 4, mehr als drei Monate, Grenze exklusiv) stimmt. Die Eingaben sagen aber nicht, ob noch offen ist; die Annahme „Gebühr ist unbezahlt“ fehlt (ein bezahlter Betrieb bekommt `.ja`). § 11 Abs 2 und 3 fehlen unter „Nicht modelliert“.
11. ebd., `zahlungRechtzeitig`/Kopf: Verschiebung „nach § 210 BAO“; § 210 regelt die Fälligkeit, die Verschiebung steht in § 108 Abs 3 BAO. Docstring nennt nur den Bescheid, nicht die Mitteilung (Regelfall).
12. `StmkFleischUGV/Gebuehren.lean`, Kopf „Für davor gibt jede Funktion `nichtImModell`“: falsch. `aufwandersatz`, `rueckstandRind`, `rueckstandSchwein`, `mitZuschlag`, `grundbetrag` haben keinen Stichtag (15,20 € gilt laut Kopf erst ab 2026).
13. ebd., „Nicht modelliert“ § 4 Abs 1 Z 3 bis 5: Z 3 (Schafe, Ziegen, Wild) ist „0,40 Euro je Tier“, nicht je 100/1000 Stück; die Begründung trifft nur Z 4 und 5.
14. ebd., `zeitgebuehr` („Z 1 bis 3“) gegen „Nicht modelliert“ (Z 2 bis 6 und Abs 3): Widerspruch. Außerdem Lesart ungenannt, dass die Fünf-Minuten-Regel (Abs 2 Satz 2) auch für Hygienekontrollen nach Abs 3 („je angefangene Viertelstunde 24,80 Euro“, ohne diesen Satz) gilt.
15. ebd., `pauschaleErgebnis`: > 6 Einheiten gibt `.zeitgebuehr` auch bei `nurSchlachttier`; § 3 Abs 1 Z 1 nennt „die Schlachttier- und Fleischuntersuchung“. Für nur Schlachttier sagt der Text nichts Ausdrückliches: `offen` oder als Lesart nennen.
16. ebd., Annahme (1): wie angefangene Einheiten zählen (etwa 4 Schweine bei „drei Schweine“) ist im Text nicht gesagt und im Modell nicht als offen genannt.
17. Beide Köpfe, „Keine Entscheidung … gefunden“: durch INDEX.md (Titelabfrage 30.12.2026, VwGH/LVwG/VfGH) gedeckt, aber nur für Rechtssätze („no headnote filed“). Besser „kein Rechtssatz“; Entscheidungstexte und Justiz wurden nicht durchsucht.

## Klasse 3 (Wortlaut)
18. Kärnten: § 16 Abs 3 ist richtig wiedergegeben (§ 8 Abs 3 und § 14 Abs 1); „nach diesem Tag“ bzw. „Taten nach dem 1. November 2015“ liest sich ohne den 1.11., der Code schließt ihn (richtig) ein. Annahme (1) ist Text (§ 10), keine Lesart. § 13 „ohne Verschiebung gerechnet“: § 13 ist gar nicht gerechnet.
19. `frage_fleisch_stmk_samstag`: Antwort nennt „Nachts“, der Satz beweist nur `.sonnOderFeiertag`, nicht `.werktagNacht`.

Geprüft und richtig: Beträge 37,60/14,20/18,80, Grenze 6/7, Halbierungen (Abs 4 nur erste Einheit, Abs 5 ganz), Rundung der Viertelstunden, Zuschläge 50/100 %, Aufwandersatz 15,20/7,60, Rind 1,00/Schwein 0,30, Vorschussgrenze.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1. `KrntFleischUG/Gesetz.lean`, `istErklaerung`: Beispiel 1.3.–16.3.2026 ja | Frist auf drei Wochen (21 Tage) umgestellt, Beispiel auf 23.3. (ja) und 16.3. (offen) geändert; Befund dazu. |
| 2. `antragGestellt` ohne Datum | Doc-Kommentar: Antrag bis zum Tag `heute`, Datum nicht modelliert. |
| 3. `uebermittlungRechtzeitig`: nie `nein` | Bleibt `offen`, Befund nennt den Grund (Feiertage am 15., Karfreitag und Ostermontag nicht gerechnet). Nicht geändert. |
| 4. COVID-Zweig machte rechtzeitige Übermittlung `offen` | Rechtzeitig-Prüfung steht jetzt vor dem COVID-Zweig. |
| 5. Subsidiaritätsklausel § 14 Abs 1 fehlt | Im Doc-Kommentar von `Strafe` genannt, nicht geprüft. |
| 6. Fragen „je Organ“ ohne Aufwandersatz | Antwort nennt 74,40 € Zeitgebühr und 89,60 € mit Aufwandersatz (§ 4 Abs 3). |
| Klasse 2: Stmk-Kopf „jede Funktion nichtImModell“ | Kopf auf „Funktionen mit Stichtag“ geändert. |
| Klasse 2: § 4 Abs 1 Z 3 als 100/1000-Regel | Kopf und Nicht-modelliert-Liste berichtigt: Z 3 je Tier, Geflügel und Kaninchen je 1000 bzw. 100. |
| Klasse 2: § 8 Abs 3 als Ermessen | Kopf: „hat … zu verlängern“ für berücksichtigungswürdige Fälle; das Urteil ist Eingabe. |
| Rechtsprechung „keine Entscheidung“ | Präzisiert: Titelabfrage im Index vom 30.12.2026, ohne Norm-Abfrage (offener Punkt in PR.md). |
