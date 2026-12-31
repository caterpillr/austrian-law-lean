# Review: Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung, §§ 9, 12 bis 34 (mit §§ 33, 48, 52 TSBBG), 31. 12. 2026

Frische Gegenprüfung: zuerst Normtext und Signaturen, dann Modell. Kein Fund der Klasse 1. `tools/zitate.py` meldet für die vier Module
und die Fragen OK; kein eigener Build. Geprüft und zutreffend: Zahlen, „und/oder“, Ein-Drittel- und 20-v.-H.-Grenze, lit a gegen lit b
in § 21, 27. 7. 2026 als Ende der acht Wochen, die Vorfassungen von §§ 9, 22, 23, 31, 32 in den gerechneten Zahlen, Art II Abs 2
(Basisversorgung 100/40 statt 118/48). Die Lücke zwischen § 24 und § 21 (2 + 2) stimmt; sie besteht ebenso bei 1 + 3 und 2 + 3.

## Klasse 2 (irreführend)

1. `AustrianLawLean/Fragen/SozialbetreuungsberufeTirol.lean`, Modulkopf: „Die Fragen zu Prüfungen und Aufschulung beziehen sich auf die
   Verordnung in der Fassung seit 23. Juli 2010.“ Falsch für die Aufschulung: §§ 32 bis 34 regelten 2010 den Anpassungslehrgang
   (§ 33: „Wiederholen des Anpassungslehrganges“). § 32 Abs 1 und 2 sowie §§ 33, 34 gelten in dieser Gestalt seit 20. 8. 2016, § 32 Abs 3
   seit 23. 8. 2019, §§ 22, 23 und 32 in der Fassung seit 31. 5. 2025; die Anrechnungsfrage stützt sich auf § 52 TSBBG, nicht auf die
   Verordnung. Vorschlag: den Satz je Gruppe so fassen.
2. `TirSBBAV/Aufschulung.lean`, `praxisNachAnrechnung`, `anrechnungBeiLehrgang`: Die ganze Berufstätigkeit (bis 200) wird ohne
   Bedingung abgezogen. § 52 und § 48 Abs 3 ordnen die Anrechnung „in sinngemäßer Anwendung des § 41“ an; § 41 Abs 1 verlangt einen
   Antrag, Gewähr für das Ausbildungsziel und Gleichwertigkeit („insoweit“). Vorschlag: im Docstring und in der Frage als Annahme nennen
   (die Zahl ist die anrechenbare, nach § 41 geprüfte Zeit), `berufstaetigkeit` entsprechend benennen.

## Klasse 3 (fehlt)

3. `TirSBBAV/Pruefungen.lean`, `ausbildungWiederholen` / Kopf: § 33 Abs 3 Satz 2 TSBBG (Leiter „kann“ erfolgreich absolvierte Teile
   anrechnen) fehlt, obwohl `@key … p33/abs3` gesetzt ist, und steht in Spannung zu § 21 Abs 1 VO („einschließlich der Einzelprüfungen
   und Praktika zu wiederholen“). Vorschlag: nennen (Spannungen oder Befund) oder als nicht modelliert führen.
4. `TirSBBAV/Aufschulung.lean`: § 33 Abs 1 (je zur Hälfte ambulant und stationär) ist eine Rechenregel und steht nur als
   `@nicht-modelliert`. Zudem verlangt er „Behinderteneinrichtungen“, während § 32 Abs 3 lit b die Praxis auch „im Bereich der
   Altenarbeit“ zulässt. Vorschlag: kleine Funktion (ambulant = stationär) und die Spannung zum Fach-Sozialbetreuer A benennen.
   Ebenso ist § 34 Abs 3 (Wiederholung und Noten wie bei der Fachprüfung) nur als Verweis geführt.
5. `ersteWiederholungRechtzeitig`, `zweiteWiederholungRechtzeitig`, `zeugnisRechtzeitig`, `einzelpruefungZeitnah`: Ein Tag vor dem
   Ausgangstag ergibt `ja` (etwa mündliche Prüfung 1. 6., „Wiederholung“ 1. 5.; Einzelprüfung vor Abschluss des Gegenstandes,
   obwohl § 13 Abs 1 „nach Abschluss“ sagt). Vorschlag: unmögliche Reihenfolge als `offen` abfangen, je ein Beispiel.
6. Fragen: `frage_tir_auszeichnung_nach_wiederholung` antwortet „Höchstens ‚mit Erfolg bestanden‘“, der Satz beweist nur
   `.ausgezeichnet = false`. Ergänzen: `.gut` falsch, `.erfolg` wahr. `frage_tir_einzelpruefung_wiederholen` nennt „frühestens nach zwei
   Wochen“, ohne dass der Satz `wiederholungNachZweiWochen` enthält.

## Klasse 4 (Kleinigkeiten)

7. `anrechnungBeiLehrgang`: `@key … p48/abs3` deckt den ganzen Absatz, modelliert ist nur lit b; lit a (Anrechnung der Ausbildung) nennen.
8. `unterbrechungDauerZulaessig`: Bei erstem und letztem Tag inklusive ist 1. 3. 2026 bis 1. 3. 2027 ein Jahr und ein Tag; `offen` ist
   vorsichtig und offengelegt, `nein` läge näher.
9. `luecke_vier_teilpruefungen` / Befund: ergänzen, dass auch 1 + 3 Gegenstände in die Lücke fallen.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Kopf der Fragen je Gruppe gefasst. |
| 2 | Annahme zu § 41 in Docstrings und Frage. |
| 3 | § 33 Abs 3 Satz 2 des Gesetzes: offen, nicht gerechnet (Kann-Anrechnung der Lehrgangsleitung). |
| 4 | Spannung im Kopf von `Aufschulung` genannt; § 33 Abs 1 bleibt nicht modelliert. |
| 5 | Umgekehrte Reihenfolge ist `offen`. |
| 6 | Sätze beider Fragen ergänzt. |
| 7 bis 9 | lit a genannt; sonst nicht geändert (vorsichtiges `offen`). |
