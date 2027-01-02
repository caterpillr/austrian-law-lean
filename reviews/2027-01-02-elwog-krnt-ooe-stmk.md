# Review 2. 1. 2027: Elektrizitätswirtschaftsgesetze Kärnten, Oberösterreich, Steiermark (Erzeugungsanlagen, Erlöschen, Strafen)

Unabhängige Gegenprüfung: erst die Gesetzestexte (Nachtabholung), dann der Code. Nichts gebaut, kein RIS-Abruf. Pfade relativ zu `AustrianLawLean/`.

## Befunde

1. **Klasse 1** · `Fragen/ElWOGLaender.lean:51-56`, `OoeElWOG/Strafen.lean:49-50, 94-99`. § 63 Abs 3 Z 5 Oö: „entgegen § 31 ein Verteilernetz ohne Konzession betreibt“ (bis zu 20.000 Euro, ohne Kundenschwelle). Modell und Frage sagen für 60 000 Kunden `offen` und „Für das kleinere Netz nennt der Text keinen Rahmen“; der Befund dehnt das auf „die meisten Pflichten der Z 4 bis 15“ aus. Das ist falsch: Abs 3 Z 4, 5, 7 bis 9, 12, 13 erfassen §§ 29, 31, 36 Abs 2, 37, 40, 50, 54, 55 ohne Schwelle. Frage, Befund und `verteilerGross` unter 100 000 ändern (je Tatbestand Abs 3; `offen` nur, wo Abs 3/4 wirklich nichts nennen).
2. **Klasse 1** · `OoeElWOG/Strafen.lean:51, 75, 100`. § 63 Abs 3 Z 10: „entgegen § 50a Abs. 2 … nicht nachkommt, wobei die Mindeststrafe 10.000 Euro beträgt“. Der Befund sagt, die Mindeststrafe gelte „nur für diesen Verstoß“ (§ 21 Abs 3); ein Verstoß gegen § 50a Abs 2 bekommt als `abs3` Mindeststrafe 0. `abs3Mindest`, Docstring und Befund um Z 10 ergänzen.
3. **Klasse 1** · `Elektrizitaet/Erloeschen.lean:52-70` (alle Erlöschensfunktionen). `erledigt` heißt „bis zum rechnerischen Fristende erledigt“. Wird am verschobenen Tag gehandelt (Baubeginn Montag 11. 1. 2027), ist `erledigt = nein` richtig, und ab 12. 1. kommt `ja` heraus, obwohl die AVG-Lesart, die das Modell offenhalten will, Rechtzeitigkeit ergibt. Richtig wäre `offen`. Zweite Eingabe (bis zum verschobenen Ende erledigt) oder das Datum der Handlung.
4. **Klasse 1** · `KrntElWOG/Genehmigung.lean:38, 61`; PRUEFBLATT Z. 14. § 6 Abs 2 K-ElWOG hat lit a bis f; lit a hat Z 1 bis 8. „Z 1 bis 4: abfall-, gewerbe-, berg- und ähnliche“ gibt es so nicht. Verschwiegen werden vor allem lit c „für Photovoltaikanlagen auf bestehenden baulichen Anlagen“ (praktisch wichtigste Ausnahme), lit b, d, e, f (Wasserkraft ohne unzumutbare Belästigung). Kopf, „Nicht modelliert“, Prüfblatt berichtigen; PV-Ausnahme am besten modellieren. Auch `Fragen/ElWOGLaender.lean:27` sollte PV/Wasserkraft als Annahme nennen.
5. **Klasse 1** · `Elektrizitaet/Erloeschen.lean:23-24`. „in den drei Gesetzen eine Ermessensnorm, ein vor Fristablauf gestellter Antrag verlängert die Frist“: Oö § 16 Abs 2 und Stmk § 17 Abs 2 sagen „hat … zu verlängern“ (gebunden), der Antrag hemmt nur; nur Kärnten § 15 Abs 2 sagt „darf … erstrecken“ und kennt keinen Antrag vor Fristablauf.
6. **Klasse 1** · `KrntElWOG/Genehmigung.lean:39`. „Ein Ausschluss nach einem anderen Gesetz (Abs 1 ‚unbeschadet …‘) ist ebenfalls Eingabe.“ „unbeschadet der nach anderen Rechtsvorschriften erforderlichen Bewilligungen“ heißt, dass andere Bewilligungen daneben nötig bleiben; es ist kein Ausschluss. Satz streichen.
7. **Klasse 2** · `OoeElWOG/Bewilligung.lean:46, 120-130`; `StmkElWOG/Genehmigung.lean:37-38, 88-95`. Oö § 16 Abs 2 und Stmk § 17 Abs 2: „Durch den Antrag wird der Ablauf der Frist bis zur Entscheidung gehemmt.“ Bei anhängigem, rechtzeitig gestelltem Antrag steht fest, dass noch nicht erloschen ist (`nein`), nicht `offen`. `verlaengert` trennen (anhängig / bewilligt) und „vor Ablauf gestellt“ als Voraussetzung führen. „das Modell nimmt die Hemmung als offen an“ widerspricht dem Wortlaut.
8. **Klasse 2** · `KrntElWOG/Strafen.lean:36-37, 49-51, 106-109`. § 71 Abs 3 lit d: „als Netzbetreiber … entgegen § 27 Abs. 1 den Netzzugang verweigert“ (bis 20.000 Euro, jede Größe). Das Modell gibt für kleine Netze `offen` und behauptet, der Verstoß sei „ohne die Kundenzahl nicht zu bewerten“. Die Abs-2-Tatbestände stehen in Abs 3 lit d bis s, §§ 47 Abs 4 und 48 in lit n, o, sonst greift Abs 4. Zuordnen oder im Befund sagen, dass Abs 3 bzw. 4 greift.
9. **Klasse 2** · `KrntElWOG/Strafen.lean:75-76, 110`. § 71 Abs 3: „Sofern die Tat nicht nach Abs. 1 oder 2 … bedroht ist“. `strafe … 250000 .abs3` liefert bis 20.000 Euro auch für eine Tat, die beim Großnetz unter Abs 2 fällt (§ 27 Abs 1). Subsidiarität im Docstring als Bedingung an den Aufrufer nennen oder modellieren.
10. **Klasse 2** · `KrntElWOG/Genehmigung.lean:128-136`. § 15 Abs 2: Erstreckung je Frist. `erloschen` hat ein einziges `verlaengert` für lit a, b, c und e; eine Erstreckung nur für den Baubeginn macht auch lit b `offen`. Je Frist ein Feld.
11. **Klasse 3** · `Fragen/ElWOGLaender.lean:31-33`. Die Antwort sagt erst, das Ende „wird nach § 33 Abs 2 AVG auf Montag … verschoben“, dann, die Geltung sei offen. Als Annahme formulieren („wenn § 33 Abs 2 AVG gilt“); der Gesetzestext enthält keine solche Regel.
12. **Klasse 3** · `Fragen/ElWOGLaender.lean:25-27`. Die Antwort nennt das vereinfachte Verfahren (§ 9 Abs 1 lit b), der Satz beweist nur `genehmigungspflicht`. `vereinfachtesVerfahren … 800 = ja` mitbeweisen.
13. **Klasse 3** · `KrntElWOG/Genehmigung.lean:54-55, 92-97`. `vereinfacht` gibt für 400 kW oder ausgenommene Anlagen `ja`; § 9 Abs 1 erfasst nur nicht ausgenommene, genehmigungspflichtige Anlagen. Docstring/Befund: nur Teilmerkmal, Antwort gibt `vereinfachtesVerfahren`.
14. **Klasse 3** · `OoeElWOG/Strafen.lean:58-59`, PRUEFBLATT Z. 45. Verhältnis zum ElWG 2025: „der Befund ist `offen`“; `strafe` liefert aber immer einen Rahmen, ohne Eingabe dafür. Formulierung anpassen.
15. **Klasse 3** · `OoeElWOG/Strafen.lean:47-48`. „Ein kleiner Netzbetreiber kommt hier nicht mit einer kleineren Strafe davon“: § 29 steht ohne Schwelle in Abs 1 Z 2 (50.000 bis 100.000) und in Abs 3 Z 4 (bis 20.000). Die Doppelung im Text nennen.
16. **Klasse 3** · `StmkElWOG/Strafen.lean:44-45`. „kostet dort mindestens diesen Betrag“: gezeigt ist nur der Rahmen des Landesgesetzes; VStG-Milderung und Absehen sind laut Prüfblatt nicht geprüft. „Der Rahmen beginnt bei …“.
17. **Klasse 3** · `OoeElWOG/Bewilligung.lean:39`. „Die Größengrenzen sind Engpassleistungen“: Z 1b misst die „netzwirksame Leistung am Netzanschlusspunkt“. Für `speicher` richtig benennen.
18. **Klasse 4** · `KrntElWOG/Genehmigung.lean:171`: „lit e offen“, gemeint ist `nein` (nicht erledigt). `KrntElWOG/Strafen.lean:52`: „hängt nur vom Verstoß ab, nicht von der Tat“ ist unverständlich (er hängt von Tatgruppe und Kundenzahl ab). `StmkElWOG/Strafen.lean:71-72`: „§§ 22 Abs 3 bis 44 Abs 18“ liest sich als Bereich; es ist eine Liste.

## Geprüft, ohne Befund

- Kärnten § 6 Abs 1: 500 kW nein, 501 kW ja (ohne Ausnahme). § 9 Abs 1: 1000 kW ja, 1001 kW nur Notstrom; `und` mit § 6 richtig. § 15 Abs 1 lit a bis e: Fristen 3, 5, 1, Anzeige, mehr als 5 Jahre.
- Oö § 6 Abs 2 Z 1 bis 2a: 400/1000/1000/5/400, jeweils einschließlich; 400 frei, 401 pflichtig; PV auf künstlichen Strukturen. § 16 Abs 1 Z 1 bis 5: 5 Jahre, 1 Jahr, mehr als 5 Jahre, Z 4 und 5.
- Stmk § 5 Abs 1 („mehr als 500“) und Abs 2 Z 5 („weniger als 1 000“): 999 kWp frei, 1000 pflichtig; § 17 Abs 1 Z 1 bis 3.
- Strafbeträge: Kärnten § 71 Abs 1 bis 4 (10–50, 50–75, bis 20, bis 10 Tsd.), Subsidiarität zu anderen Normen als `andereNorm`; Oö § 63 Abs 1 bis 4 (Z 1 bis 3 ohne, Z 4 bis 15 mit Schwelle; 50, 20, 2 Tsd.); Stmk § 64 Abs 2 (beide Listen, Beträge, sonst bis 20.000). Oö und Stmk: keine Klausel „strengere Strafe“ im Text, richtig. 99 999/100 000 richtig.
- Fragen Oö Wasserkraft 350 kW, PV-Parkdeck, Stmk PV 800 kWp, Stmk Stillstand: richtig für die genannten Tatsachen und Annahmen. Zum Sonntagsfall: keiner der drei Texte enthält eine Werktagsregel.
- Nicht geprüft: Rechtsprechungstreffer, Vorfassungen und Dokumentnummern, Zitatwortlaut Zeichen für Zeichen.

## Erledigung

| Nr | Befund | Was geschah |
| --- | --- | --- |
| 1 | Oö § 63 Abs 3 Z 5 ohne Schwelle | Erledigt: `Oö Strafen` neu gegliedert (`verteilerGrossUeberlappung`: 60 000 Kunden bis 20 000 Euro); Frage und Befund geändert |
| 2 | Oö § 63 Abs 3 Z 10 Mindeststrafe | Erledigt: `abs3Mindest` nennt Z 2 und Z 10; Kopf und Befund geändert |
| 3 | verschobener Werktag | Erledigt in der Definition: `erledigt` heißt bis zum verschobenen Ende; Beispiel „Beginn am 11. Jänner, Stichtag 12. Jänner: nein“ ergänzt |
| 4 | Krnt § 6 Abs 2 lit a bis f | Erledigt im Kopf, bei „Nicht modelliert“ und in den Fragen; lit c (PV auf baulichen Anlagen) bleibt Eingabe, nicht modelliert (offen, PR) |
| 5 | Ermessen oder Gebundenheit der Verlängerung | Erledigt: Kärnten „darf“, Oö und Stmk „hat … zu verlängern“ bei Antrag vor Fristablauf |
| 6 | „unbeschadet“ als Ausschluss | Erledigt: Satz ersetzt; andere Bewilligungen bleiben daneben erforderlich |
| 7 | anhängiger Antrag hemmt | Erledigt: `anhaengig` wirkt wie erledigt (`nein`); bewilligt bleibt `offen` |
| 8 | Krnt § 71 Abs 3 lit d bei kleinen Netzen | Erledigt im Befund: Abs 3 greift ohne Schwelle für die genannten Pflichten; Zuordnung durch den Aufrufer, sonst `offen` |
| 9 | Subsidiarität Abs 1/2 gegen Abs 3 | Erledigt: Doc der Funktion nennt die Zuordnung des Aufrufers |
| 10 | Erstreckung je Frist | Erledigt: `verlaengertA` bis `verlaengertE` |
| 11 | Antwort zu § 33 AVG als Annahme | Erledigt: Frage formuliert beide Lesarten |
| 12 | vereinfachtes Verfahren nicht bewiesen | Erledigt: Satz `vereinfachtesVerfahren … 800 = ja` ergänzt |
| 13 | `vereinfacht` für Ausnahmen | Nicht geändert im Docstring; die Antwort nutzt `vereinfachtesVerfahren` (mit § 6), das Teilmerkmal ist im Namen benannt (offen) |
| 14 | ElWG 2025 „offen“ | Erledigt im Kopf: das Modell gibt den Landesrahmen aus und prüft das Bundesrecht nicht |
| 15 | Oö „kleinere Strafe“ | Erledigt: Kopf neu gefasst (Doppelung von § 29 in Abs 1 und Abs 3 genannt) |
| 16 | Stmk „kostet dort mindestens“ | Erledigt: „beginnt bei“; Milderungen nach dem VStG nicht geprüft |
| 17 | Oö Speicher Z 1b | Erledigt: netzwirksame Leistung am Netzanschlusspunkt benannt |
| 18 | Klasse 4 | Erledigt: „hängt nur vom Verstoß ab“ und die Tatbestandsliste; „lit e offen“ in der Fundstelle nicht gefunden, keine Änderung |

Nach der Erledigung gilt: Das Modell prüft Zitate (`ris_gate.py tools/zitate.py`: OK) und baut (`lake build --wfail`: OK).
