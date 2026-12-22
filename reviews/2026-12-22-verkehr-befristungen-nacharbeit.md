# Review: Befristungen im Verkehrsrecht (SeilbG, GütbefG, SchFG), Nacharbeit

Pfade relativ zu `AustrianLawLean/`. Geprüft gegen die gespeicherten RIS-Texte (SeilbG-Gesamtfassung, SeilGV, GütbefG-Gesamtfassung, SchFG §§ 10 und 125). Nicht geprüft: Rechtsprechung, die Lean-Übersetzung (kein Build).

Klasse 1 und 2: keine Befunde. Die Grenzen (36 und 12 Monate, sechs Monate, drei Monate, 40 und 30 Jahre, 120 und 60 Monate, 60 Monate Beobachtungszeitraum) stimmen im Rahmen der ausgewiesenen Monatslesart mit dem Wortlaut überein; die Zahlenbeispiele rechnen richtig.

## Befunde

1. **Klasse 3. SeilbG § 49a Abs 1 und 2**, `SeilbG/Konzession.lean:223` (`generalrevisionGrundfrist`), `Fragen/Verkehrsrecht.lean:40` (`frage_seilbahn_generalrevision`).
   Falsch: § 49a Abs 1 nimmt Schlepplifte von der Generalrevision aus („mit Ausnahme von Schleppliften“). Die Funktion hat dafür keine Eingabe und gibt für jede Seilbahn eine Grundfrist `some …` aus. Die Frage antwortet „Ja, 480 Monate, wenn die Verordnung … in Kraft ist“ und verweist nur auf § 4 SeilGV. Die Ausnahme steht nur unter „Nicht modelliert“.
   Richtig: Eingabe „Schlepplift“ mit eigenem Ausgang, oder die Annahme „kein Schlepplift“ im Docstring und in der Antwort der Frage nennen.

2. **Klasse 3. GütbefG § 5 Abs 1 und 1a**, `GuetbefG/Gueltigkeitsdauer.lean:146` (`nachweisNoetig`), Befund Zeile 37, `Fragen/Verkehrsrecht.lean:62` (`frage_konzession_nachweis`).
   Falsch: Satz 2 erfasst nur „Abs. 1 Z 1 bis 4“. Für Bewerber nach § 1 Abs 1 Z 1 verlangt Abs 1 im Text nach der Aufzählung „überdies“ Abstellplätze, und Abs 1a Satz 1 spricht von den „in Abs. 1 genannten Voraussetzungen“. Dafür gilt die Überprüfung im Lizenzverfahren nach dem Wortlaut nicht als Überprüfung. `nachweisNoetig true = .offen` und die Antwort „ob sie den Nachweis ersetzt, sagt der Text nicht“ übergehen diesen Rest.
   Richtig: Funktion und Frage ausdrücklich auf die Voraussetzungen der Z 1 bis 4 beschränken und die Abstellplätze nennen (nach Satz 1 nachzuweisen, falls man sie zu den Voraussetzungen des Abs 1 zählt; als Lesart kennzeichnen).

3. **Klasse 4. GütbefG § 26 Abs 12**, `Fragen/Verkehrsrecht.lean:50` (`frage_altlizenz`).
   Die Frage sagt „läuft laut Urkunde bis Monat 60“ und setzt `some 60`. Das Feld `gueltigBis` ist aber der erste Monat danach; „bis Monat 60“ liest man gewöhnlich einschließlich. Besser: „ist ab Monat 60 nicht mehr gültig“. Auch „Gilt sie jetzt, im Monat 70, zehn Jahre?“ ist schief formuliert.

4. **Klasse 4. SchFG § 125 Abs 2, Annahme (2)**, `SchFG/Befaehigung.lean:32`.
   „Die früheren Anlässe sind vollständig und zeitlich geordnet; sonst `ungueltig`“: `ungueltig` entsteht nur bei falscher Reihenfolge. Eine unvollständige Liste kann die Funktion nicht erkennen.

5. **Klasse 4. SeilGV § 4 Abs 2**, `SeilbG/Konzession.lean:60`.
   „§ 4 Abs 2 (Verlängerung der Konzession um mehr als 30 Jahre, …)“: Z 1 lit a regelt auch die Verlängerung um höchstens 30 Jahre (binnen Ablauf der Konzessionsfrist). Richtig: „Verlängerung der Konzession, um höchstens oder mehr als 30 Jahre“.

6. **Klasse 4. SchFG § 10 Abs 3**, `SchFG/Befaehigung.lean:21` und `:66`.
   Der Befund sagt „höchstens auf die Dauer der Aufenthaltsberechtigung“, ein Allsatz dazu fehlt (bewiesen ist nur `≤ 60`, der Rest durch Beispiele). Vorschlag: `schifferausweisFremde (.befristet m) ≤ m` beweisen, dazu `= m` für `m ≤ 60`.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1 (Schlepplifte) | `generalrevisionGrundfrist` nimmt `schlepplift` als Eingabe und gibt dann `none`; Frage ergänzt. |
| 2 (Abstellplätze) | `nachweisNoetig` hat die Eingabe `abstellplaetzeErforderlich`; dann steht `ja` fest. Befund und Frage ergänzt. |
| 3 (`frage_altlizenz`) | Frage neu formuliert: die Lizenz endet mit Beginn des Monats 60. |
| 4 (Annahme 2 SchFG) | Vollständigkeit als nicht geprüft ausgewiesen; `ungueltig` nur bei falscher Reihenfolge. |
| 5 (SeilGV § 4 Abs 2) | „Nicht modelliert“ nennt Verlängerungen um höchstens und um mehr als 30 Jahre. |
| 6 (Aufenthaltsdauer) | Satz `schifferausweis_hoechstens_aufenthalt` mit Beispiel ergänzt. |
