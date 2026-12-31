# Review: Theaterarbeitsgesetz und Gutsangestelltengesetz (29. 12. 2026)
Gesamturteil: Die Schwellenzahlen stimmen überwiegend, aber mehrere Antworten, Beispiele und Zitate sind für Leser falsch oder lassen Voraussetzungen weg; vor dem Merge zu korrigieren.
Pfade relativ zu `AustrianLawLean/`. Klasse 1 = falsches Ergebnis/falsche Aussage, 2 = Wortlaut/Docstring überzogen oder ungenau, 3 = Stil/Kleines.

1. TAG/Ruhezeit.lean:53 · 1 · Beispiel „Montag 18 Uhr bis Mittwoch 6 Uhr reicht nicht“ ist falsch: der ganze Dienstag liegt darin. § 17 Abs 3: „die einen ganzen Wochentag einzuschließen hat“.
2. GutsAG/Kuendigung.lean:16 · 1 · Zitat § 17 Abs 2 streicht ohne „…“ die Stufen 3 und 4 Monate; der Leser meint, ab dem 2. Jahr gelte zwei Monate bis zum 25. „nach dem vollendeten fünften Dienstjahr auf drei, nach dem vollendeten fünfzehnten Dienstjahr auf vier“.
3. GutsAG/Kuendigung.lean:89 · 1 · `dienstnehmerVereinbarungZulaessig 0 = false`, Docstring „kürzer ist nicht günstiger“, Befund „nicht unter einen Monat“: eine kürzere Frist ist für den Dienstnehmer günstiger und zulässig. § 17 Abs 4: „Mangels einer für ihn günstigeren Vereinbarung“; begrenzt ist nur die Ausdehnung.
4. GutsAG/Abfertigung.lean:106 · 1 · Beginn vor 2003 ergibt sicher `.ja`, auch bei `bmvgAbweichung = true` (Parameter wird nicht gelesen). § 41 Abs 2: „Soweit eine Vereinbarung gemäß § 47 Abs. 1 und 3 BMVG erfolgt, sind diese Bestimmungen bis zum In-Kraft-Treten dieser Vereinbarung anzuwenden“.
5. GutsAG/Abfertigung.lean:65 · 1 · Befund (und Fragen:58): nach 2002 gelte altes Recht „durch Verordnung oder Vereinbarung“. § 41 Abs 2 Satz 1 nennt für neue Verträge nur die Verordnung; die Vereinbarung nach § 47 BMVG beendet das alte Recht bei alten Verträgen.
6. GutsAG/Abfertigung.lean:114 · 1 · `pensionsfall` macht auch verschuldete Entlassung und unbegründeten Austritt `offen`; § 22a Abs 1 betrifft nur Ende „durch Kündigung seitens des Dienstnehmers“, also sicher ausgeschlossen. Merkmal zusammengefasst, daher nicht trennbar.
7. GutsAG/Abfertigung.lean:114 · 1 · Umgekehrt `.ja` (ausgeschlossen) für Kündigung in Teilzeit nach Geburt oder Austritt nach Geburt/Karenz, wenn `pensionsfall = false`. § 22a Abs 3, 4, 4a: die (halbe) Abfertigung gebührt trotzdem.
8. TAG/Entgelt.lean:93 · 1 · „Unfall von 20 Tagen, 56./57. Tag“ (auch 3 Tage/45. Tag und Befund Z. 47) ist unmöglich: eine 20 Tage dauernde Verhinderung hat keinen 57. Tag. § 9 Abs 1: „verlängert sich die Frist ... um die Dauer dieser Arbeitsverhinderung“. `tag > unfallDauerTage` wird nicht abgefangen.
9. Fragen/ArbeitBesondereBerufeRest.lean:30 · 1 · Dieselbe unmögliche Annahme in Frage und Antwort; etwa „Unfall, der 70 Tage dauert“.
10. Fragen/ArbeitBesondereBerufeRest.lean:34 · 1 · „Nein“ ist zu hart: in einzelnen Wochen darf die Ruhe „gekürzt werden oder entfallen“, wenn 14 Tage im Schnitt 36 Stunden sichern (§ 17 Abs 3 Satz 2); `wochenruheEingehalten` (Ruhezeit.lean:70) kennt das nicht.
11. TAG/Ruhezeit.lean:75 · 1 · `wochenruheZu` gibt vor 2011 `none`, obwohl § 46 Abs 3 sagt: „gilt auch für ... Arbeitsverhältnisse ... SchauspG ..., deren ... Beginn vor dem 1. Jänner 2011 liegt“. Widerspricht auch Z. 36 („setzen keinen Beginn voraus“).
12. TAG/Entgelt.lean:77 und TAG/Kuendigung.lean:93,104 · 1 · Gäste nirgends genannt: auf Gastverträge finden §§ 9 und 25 bis 27 „keine Anwendung“ (§ 41 Abs 4; Ausnahme § 9 in Abs 5). Modell und Fragen antworten für jedes „Mitglied“ sicher; Annahme ‚kein Gastvertrag‘ fehlt.
13. TAG/Kuendigung.lean:93 · 1 · Ende 2011, Zugang ab 1. 3. 2011 ergibt `some .nein`, obwohl § 27 am 31. 1. 2011 noch nicht galt (§ 46 Abs 2: „§ 27 tritt mit 1. März 2011 in Kraft“).
14. Fragen/ArbeitBesondereBerufeRest.lean:26 · 1 · „Anspruch nach diesem Gesetz?“ Antwort „Offen“: für das am 31. 12. 2010 begonnene Urlaubsjahr gilt § 15 Abs 1 sicher nicht (§ 46 Abs 1, 4: SchauspG), also „Nein“ (nach diesem Gesetz).
15. Fragen/ArbeitBesondereBerufeRest.lean:54 · 1 · „Ja“ ohne Ausschlüsse: bei eigener Kündigung, verschuldeter Entlassung, unbegründetem Austritt nichts (§ 22 Abs 7), bei Tod die Hälfte (Abs 6); auch „ununterbrochen“ fehlt.
16. GutsAG/Entgelt.lean:75 und Fragen:46 · 1 · Keine Eingabe und keine genannte Annahme für Verschulden; „Ja, acht Wochen“ gilt nicht bei Vorsatz/grober Fahrlässigkeit (§ 8 Abs 1: „ohne dass er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt hat“; ebenso Abs 2a).
17. TAG/Kuendigung.lean:104 und Fragen:42 · 2 · `.ja` ohne Kündigung/letzte Spielzeit und ohne Verlangen; Antwort lässt „auf Verlangen“ weg und sagt „volles Entgelt“ statt „feste Bezüge“ (§ 26 Abs 1); Frage nennt „gedauert“, Text auch „für ... geschlossen“.
18. Fragen:38 und TAG/Kuendigung.lean:22 · 2 · Die Frage verschweigt: Spielzeit endet 2026, Kündigung wirksam vereinbart, schriftlich; „wirksam“ wird nicht geprüft. „Das Gesetz sagt nicht“ übergeht den Verweis auf allgemeines Recht (§ 40) und § 903 ABGB (im Repo für Sonntage zitiert); Lesart so benennen.
19. TAG/Kuendigung.lean:5 · 2 · Kopf und Modultabelle nennen § 25 Abs 3 (Schriftform), keine Funktion prüft sie bei Kündigungen; § 25 Abs 1 Satz 2 und 3 (längere Frist, nur Spielzeitende) fehlen in „Nicht modelliert“.
20. TAG/Kuendigung.lean:61 · 2 · „Ein Vertrag über genau zwölf Monate lässt keine Kündigung zu“: nur keine vereinbarte Kündigung (§§ 28, 30 bleiben).
21. TAG/Ruhezeit.lean:91 · 2 · Docstring begründet `offen` mit „unbedingt“, das gilt nicht für das vereinbarte Einspringen (§ 17 Abs 7 Z 1); `offen` höchstens wegen „nur ... wenn“.
22. TAG/Ruhezeit.lean:99 · 2 · Z 2 verkürzt: es fehlen „unverhältnismäßiger wirtschaftlicher Schaden“ und „andere zumutbare Maßnahmen ... nicht möglich“ (§ 44 Abs 4 Z 2).
23. GutsAG/Kuendigung.lean:79 · 2 · Annahme „ohne Zeitbestimmung“ (§ 17 Abs 1) und „keine günstigere Vereinbarung“ (Abs 2) weder Eingabe noch genannt.
24. GutsAG/Entgelt.lean:31 · 2 · § 42 Abs 13 Satz 2 fehlt: für am 1. 7. 2018 laufende Verhinderungen gilt neues Recht „ab Beginn dieses Arbeitsjahres“; `vollWochen` gibt dort `none`.
25. GutsAG/Entgelt.lean:37 · 2 · „Durch je weitere vier Wochen ... halbe Entgelt“ (§ 8 Abs 1) als mehrdeutig (Stufenzahl) ausgegeben; „je“ meint ersichtlich vier Wochen zu jeder Stufe, mindestens ist die Mehrdeutigkeit nicht belegt.
26. GutsAG/Abfertigung.lean:100 · 2 · „der Rest in monatlichen Raten ab dem dritten Monat“ (auch Befund): § 22 Abs 4 sagt „kann ... abgestattet werden“.
27. GutsAG/Abfertigung.lean:33 · 2 · RS0105181 ist ein Urteil des Reichsgerichts (Kennung RG00002), nicht „OGH“; Rechtsprechungszitat steht in „…“ statt »…«.
28. GutsAG/Abfertigung.lean:35 · 2 · RS0123173 datiert laut Rechtssatzliste 7. 2. 2008, nicht 8. 2. 2008.
29. GutsAG/Abfertigung.lean:95 · 2 · `none` heißt sowohl „nicht modelliert“ (vor 1. 7. 2004) als auch „kein Anspruch“ (unter 36 Monaten); Beginn/Ausschluss nicht als Voraussetzung im Docstring.
30. Fragen:38 · 3 · Antwort beginnt „Das ist offen.“ statt „Offen.“; „Frist von 15. Februar“ (vom).
31. TAG/Kuendigung.lean:123 · 3 · Beispiel nimmt 17. 2. 2025 als Frist (keine gesetzliche), Docstring verworren; echter Werktag-Fall wäre Montag 15. 2. 2027.
32. TAG/Kuendigung.lean:32 · 3 · COVID-Abschnitt ohne Beleg und ohne Nutzen.
33. TAG/Entgelt.lean:4,26 · 3 · Titel „§ 9 Abs 1 und 2“, Abs 2 ohne Eingabe/Satz; „die früher stichtag“ verstümmelt.
34. GutsAG/Entgelt.lean:13,107 · 3 · „Satz 1 und 2“ zitiert nur Satz 2; „wächst nicht mit weniger Monaten“ unverständlich (ebenso TAG/Urlaub.lean:103 „wächst nicht ab“).
35. GutsAG/Abfertigung.lean:55 · 3 · „§ 22 Abs 7 Satz 2“ gibt es nicht (ein Satz). GutsAG/Kuendigung.lean:58: ein Fünftel ist „mindestens“, nicht genau.

## Geprüft ohne Fund
- § 15 Abs 1 Staffel 24/26/34/36, Stichtag Urlaubsjahr 31. 12. 2010 / 1. 1. 2011.
- § 9 Abs 1: 42/43, 84/85 Tage, Deckel 14 Tage (abgesehen von Fund 8); Woche = 7 Tage als Lesart gekennzeichnet.
- § 17 Abs 3: 36 h, 24-h-Schwelle (23 zählt nicht), 72 h in 14 Tagen als Lesart; 480 Minuten.
- § 25 Abs 1: mehr als 12 Monate (Lesart), Zugang für „erklärt“ (Lesart), Wochentage 2025/2026; § 27 Abs 1/2 31. 1., Zugang.
- § 8 Abs 1/2a Schwellen 11/12, 179/180, 299/300; Stichtag 30. 6./1. 7. 2018.
- § 17 Abs 2 Fristen 24/60/180/300, Stichtag 31. 12. 2017; § 18 ab 60 Monaten; § 20 Fünftel.
- § 22 Faktoren 36 bis 300, § 22 Abs 4 Zweifaches, 900 000/600 000 Cent; Grenze 31. 12. 2002 / 1. 1. 2003.

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | behoben: Beispiel Montag 4 Uhr bis Dienstag 16 Uhr (36 Stunden ohne ganzen Tag), `TAG/Ruhezeit.lean` |
| 2 | behoben: Zitat § 17 Abs 2 vollständig, `GutsAG/Kuendigung.lean` |
| 3 | behoben: Dienstnehmerfrist nur nach oben begrenzt, kürzere Frist ist günstiger (`dienstnehmerVereinbarungZulaessig`) |
| 4 | behoben: `bmvgAbweichung` zuerst, `offen` vor jedem Beginn (`altesRechtAnwendbar`) |
| 5 | behoben: Verordnung für Neuverträge, Vereinbarung nach § 47 BMVG bei alten Verträgen (Kopf, Befund, Frage) |
| 6, 7 | behoben: § 22a-Vorbehalte getrennt (Pension nur für Kündigung, Geburt für Austritt und Kündigung), `ausgeschlossenNach22Abs7` |
| 8, 9 | behoben: Beispiele mit 60-Tage-Unfall, 3-Tage-Unfall nur für `vollTage`; Frage angepasst |
| 10 | behoben: Frage fragt nach der einzelnen Woche, Ausgleich über 14 Tage im Befund |
| 11 | behoben: `wochenruheZu` nur `none` für Verträge vor 2011 ohne § 46 Abs 3; Satz über „keinen Beginn“ entfernt |
| 12 | behoben: Annahme „Bühnenarbeitsvertrag, kein Gastvertrag“ in Kopf und Frage; § 41 im Nicht-modelliert genannt |
| 13 | behoben: Stichtag für Zugang und Fristtag (`nichtverlaengerungRechtzeitig`), Beispiele 2011 |
| 14 | behoben: Antwort „Nein, nach diesem Gesetz“; Offen nur für § 46 Abs 3 |
| 15 | behoben: Frage ohne Abfertigung bei eigener Kündigung, mit § 22 Abs 7 und Voraussetzungen |
| 16 | behoben: Verschulden als Tatsache im Kopf und in der Frage |
| 17 | behoben: Frage und Antwort mit „auf Verlangen“, „feste Bezüge“, Zeitpunkt nicht geprüft |
| 18 | behoben: Frage nennt Schriftform und Spielzeit; Offen-Lesart benennt § 40 und allgemeines Recht (`kuendigungWirksam` neu) |
| 19 | behoben: `kuendigungWirksam` prüft Schriftform; § 25 Abs 1 Satz 2 und 3 im Nicht-modelliert |
| 20 | behoben: „keine vereinbarte Kündigung“ |
| 21 | behoben: Docstring nennt „unbedingt“ nur für die Programmänderung |
| 22 | behoben: Z 2 vollständig zitiert, Wertungen benannt |
| 23 | behoben: Annahmen „unbefristet“ und „keine günstigere Vereinbarung“ im Kopf |
| 24 | teilweise: Fall laufender Verhinderungen am 1. 7. 2018 als `none` benannt, nicht gerechnet |
| 25 | nicht geändert: „je weitere vier Wochen“ bleibt nicht gerechnet (Lesart offen); Befund entschärft |
| 26 | behoben: „kann … abgestattet werden“ |
| 27 | behoben: RG 17. 6. 1942 (RG00002) statt OGH, Rechtsprechungszitat in »…« |
| 28 | behoben: 7. 2. 2008 |
| 29 | nicht geändert: `none` in `betragCent` nennt beide Gründe im Docstring |
| 30 | behoben: Antwort beginnt mit „Offen.“ |
| 31 | behoben: Werktagsbeispiel 15. 2. 2027 (Montag) |
| 32 | behoben: COVID-Absatz nur noch mit dem Datumsbeleg |
| 33 | behoben: Titel „§ 9 Abs 1“, „früher eintritt“ |
| 34 | behoben: Zitat „Satz 2“; Docstrings verständlich |
| 35 | behoben: „§ 22 Abs 7 (Vorbehalt des § 22a)“; „mindestens“ im Docstring |
