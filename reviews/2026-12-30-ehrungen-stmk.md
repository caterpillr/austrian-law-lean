# Review: Sportehrenzeichen-VO und Ehrenzeichengesetz Steiermark

Keine Rechtsauskunft. VO = `AustrianLawLean/StmkSportEhrenzV/Auszeichnungen.lean`, EG = `AustrianLawLean/StmkEhrenzG/Ehrenzeichen.lean`, F = `AustrianLawLean/Fragen/EhrungenStmk.lean`.

## Prüfung in zwei Schritten

Zuerst eigene Antworten aus Normtext und öffentlicher Oberfläche, dann Vergleich mit Rümpfen, Lesarten und Befunden. Grenzfälle: (a) Gold mit nur einer Periode und ohne anderen Grund: nein; (b) Einladung genau 56 Tage vorher: rechtzeitig; (c) 13 Monate bedingt: Widerruf; (d) Rechtskraft 28. 3. 2024: offen, 29. 3. 2024: beurteilbar; (e) 22 000 Cent im Rahmen, 22 001 nicht. Alle fünf stimmen mit dem Modell überein. Die Angabe „keine Rechtsprechung gefunden“ ist plausibel, wurde aber nicht nachgeprüft. Nicht gebaut, kein RIS-Abruf.

## Befunde

### Klasse 1 (falsches Ergebnis oder fehlende Voraussetzung)

1. VO:179–180. `verdienstBronze` zählt nur `verein`; `⟨0,0,120⟩` ergibt Silber ja, Bronze nein. § 4 Abs 1: „in einem Sportverein oder in einer Sportorganisation“; Verbands- und Bundestätigkeit ist nicht ausgeschlossen.
2. VO:28–29, 184–185. Ob Zeiten verschiedener Felder zusammenzählen, lässt das Modul offen, liefert aber fest `false` (etwa 100 Monate Verein und 20 Monate Verband bei Bronze). § 4 Abs 1: „mindestens 10 Jahre als Funktionärin/Funktionär“. Dort `.offen`.
3. VO:194–197. Beim Landessportehrenring fehlt ein Merkmal; `ringVoraussetzung true 2 .ja = .ja` prüft nur das Wirken. § 4 Abs 5: „für besonders herausragende Verdienste um den Sport in der Steiermark“. Eigene Wertung nötig.
4. VO:58–61, 206–207; F:36–43. Die Verschiebung der rückwärts gezählten Frist nennt der Befund offen, die Funktion entscheidet sie (unverschoben), die Antwort sagt „2. Jänner wäre zu spät“. Der Grenztag 1. Jänner 2026 ist ein Feiertag. § 7 Abs 2: „mindestens acht Wochen vor dem in Aussicht genommenen Ehrungstermin“. An der Frist hängt eine Handlung: nach den Projektregeln zwischen beiden Enden `offen`, oder ein Beispiel ohne Feiertag und die Lesart im Kopf.
5. F:20–23. „Bekommen Sie …? Ja, in Bronze“ widerspricht der eigenen Annahme VO:39–40. § 4 Abs 1: „kann an Personen verliehen werden“; dazu § 7 Abs 1: Vorschlag des Landessportrates. Richtig: Offen (Voraussetzung erfüllt, kein Anspruch belegt).
6. F:27–30. „Ja, in Gold“ ohne die Voraussetzung des Personenkreises. § 5 Abs 2: „Sportleistungsmedaillen können nur an Personen verliehen werden, die Mitglieder eines steirischen Fachverbandes oder …“. Auch der Vorschlag nach § 7 Abs 1 fehlt.
7. EG:95, 149–150. Eine teilbedingte Strafe ist nicht darstellbar: Bei 12 Monaten, davon 7 unbedingt, ergibt `bedingtNachgesehen := true` „nein“. § 4a Abs 1 Z 1: „zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe“. Unbedingten Teil als eigene Dauer führen oder `offen`.
8. EG:33–34, 149. `any` genügt: 7 Monate vor allem für ein Fahrlässigkeitsdelikt plus ein geringes Vorsatzdelikt ergeben `.ja`. § 4a Abs 1 Z 1: „wegen einer oder mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender … Handlungen zu einer …“. Die Lesart nennt selbst einen Zusammenhang, den die Eingabe nicht prüft; bei gemischten Delikten `offen`.
9. EG:35–36, 175–178. Die Strafbarkeit in Österreich ist keine Eingabe und wird für jedes Delikt `.andere` still unterstellt. § 4b Abs 1 Z 1: „wegen strafbarer Handlungen, die auch in Österreich gerichtlich strafbar wären“.
10. EG:185–189. `geldstrafeZulaessigAm` sagt `some true` ohne die Subsidiarität (und ohne Tathandlung). § 4d: „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“. Zumindest Eingabe oder ausgewiesene Annahme; `@key p4d/t1/satz1` beansprucht den ganzen Satz.

### Klasse 2 (falsche oder zu weite Formulierung)

11. VO:187–189. „Die vier Gründe stehen durch „oder“ nebeneinander“: „oder“ steht nur zwischen Z 3 und 4; die Alternativität aller vier ist eine Lesart und fehlt im Kopf. Auch fehlt der zweite Rat, § 4 Abs 3 Z 1: „dem Landessportrat oder dem Landessportfachrat“.
12. VO:239–240. „Gold ohne Periode …: nein“, das Beispiel nimmt eine Periode und sein erster Fall ergibt `.offen`.
13. VO:19–20; F:29–30. Der angekündigte „Hinweis unten“ zu § 5 Abs 1 fehlt. Die Ausnahme erlaubt Bronze „auch ohne Vorliegen der Voraussetzungen nach § 3 und § 4“; „Ein siebter Platz reicht nicht“ gilt so nur für Gold, und `false` bei Bronze heißt nicht „nicht möglich“.
14. VO:15. „Ehrengabe-Stufe Landessportehrenring“: Der Ring ist nach § 4 Abs 5 die „höchste Auszeichnung“, die Ehrengabe steht in Abs 4.
15. VO:82–83. § 7 Abs 1 ist nicht bloß ein Verfahrensschritt: „bedarf es eines – beim Landessportehrenring einstimmigen – Vorschlags“ ist eine Voraussetzung. Begründung des Nichtmodellierens trägt nicht.
16. VO:55 und EG:57. Die genannten Sätze `leistung_platz_null_reicht_nicht` (heißt `stmkSportVO_…`) und `widerruf_ja_bei_ausloeser` (gemeint wohl `stmkEhrenzG_einzelner_ausloeser_reicht`) gibt es unter diesem Namen nicht. EG:56–57 lässt zudem „rechtskräftig“ und den Zeitpunkt weg.
17. VO:251. „Eine Medaille bekommt, wer im Fachverband ist“: § 5 Abs 2 sagt „nur an“, das ist notwendig, nicht hinreichend.
18. F:36–39. Vereine erstatten keine Vorschläge (§ 7 Abs 2: „von den steirischen Dach- und Fachverbänden sowie vom Landessportbüro“); „bei der Stelle sein“ verlangt Zugang, der Text sagt „einzuladen“. Die Antwort beginnt nicht mit Ja, Nein oder Offen.
19. EG:172–173. Die Wertung nennt nur die EMRK; § 4b Abs 1 Z 1: „die Grundsätze der Europäischen Menschenrechtskonvention oder vergleichbare Grundsätze“.

### Klasse 3 (Kleinigkeiten)

20. VO:41. „lückenlos“ verlangt § 4 nirgends.
21. VO:103–110. Dass die Gold-Bewerbe nur die der allgemeinen Klasse sind (§ 3 Abs 3), steht an den Konstruktoren nicht.
22. VO:199–200. § 10 (frühere gleichrangige Auszeichnungen zählen mit) ist bei `bisher` und `silberErhalten` nicht erwähnt.
23. VO:60–61. Der Satz zur COVID-Hemmung von 2020 trägt nichts bei.

## Ergebnis

10 Befunde der Klasse 1, 9 der Klasse 2, 4 der Klasse 3. Die Bewerbs- und Platzliste, die Sechs- und Zwölfmonatsgrenze, Z 2 bis 4 des § 4a, das „und“ in § 4b Abs 1 Z 2 und der Höchstbetrag sind richtig. Vor der Übernahme sind die Befunde der Klasse 1 zu beheben oder mit `offen` zu führen.

## Erledigung

| Befund | Was geschehen ist |
| --- | --- |
| 1 | `verdienstBronze` gibt `.offen`, wenn nur die Summe der Zeiten reicht (VO, Kopf und Beispiele) |
| 2 | `verdienstSilber` und `verdienstBronze` geben `.offen` bei Summe; Summierung ist Lesart im Kopf |
| 3 | Docstring von `ringVoraussetzung`: die Eingabe `wirkung` trägt die Wertung der herausragenden Verdienste |
| 4 | Befund und Frage sagen „offen“ (Feiertag am Grenztag, keine Verschiebungsregel); Funktion zählt Kalendertage |
| 5 | Frage zu Bronze antwortet „In Bronze ja … Voraussetzung … verliehen wird nur auf Vorschlag“ |
| 6 | Frage zu Gold nennt Platzvorgabe und den noch zu prüfenden Kreis des § 5 Abs 2 |
| 7 | `Vollzug` (unbedingt, bedingt, teilbedingt); teilbedingt zwischen 6 und 12 Monaten gibt `offen` |
| 8 | Gemischte Delikte geben `offen` (`widerrufAusFreiheit`) |
| 9 | `aberkennungAuslaendisch` verknüpft die EMRK-Wertung mit `inOesterreichStrafbar` durch „und“ |
| 10 | `geldstrafeZulaessigAm` rechnet nur die Obergrenze; Subsidiaritätsklausel offen |
| 11 | Docstring Gold: Alternativen, nur „oder“ zwischen Z 3 und 4 als Lesart |
| 12 | Beispiel Gold: Docstring korrigiert (eine Periode) |
| 13 | „Hinweis unten“ entfernt; § 5 Abs 1 als nicht gerechnet genannt |
| 14 | Ring als „höchste Auszeichnung“ benannt |
| 15 | Offen: § 7 Abs 1 (Vorschlag des Landessportrates) ist als nicht modelliert markiert; Begründung ist schwach, siehe PR.md |
| 16 | Befunde nennen die tatsächlichen Namen `stmkSportVO_leistung_platz_null_reicht_nicht` und `stmkEhrenzG_einzelner_ausloeser_reicht` |
| 17 | Medaillen-Kreis als notwendige Bedingung formuliert |
| 18 | Frage zur Einladung beginnt mit „Das ist offen“; Stelle sind Dach- und Fachverbände bzw. Landessportbüro |
| 19 | EMRK-Wertung mit „oder vergleichbare Grundsätze“ im Docstring |
| 20–23 | Nicht geändert: Kleinigkeiten (lückenlos, Konstruktor-Namen, § 10 Übergang, COVID-Satz); § 10 als Eingabe `bisher` erwähnt |
