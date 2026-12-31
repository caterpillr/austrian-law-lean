# Semantische Prüfung: GBRG-Registrierung und MMHm-Zeugnisverordnung, Stand zum PR (29. 12. 2026)

Gelesen, nicht gebaut, ohne RIS-Abfrage. Zuerst Normtext, Fragen und Signaturen (eigene Grenztage), dann das Modell.
`R` = `AustrianLawLean/GBRG/Registrierung.lean`, `Z` = `AustrianLawLean/MMHmZV/Zeugnis.lean`.

## Klasse 1 (falsches Ergebnis)

1. **R `ruhtW`: ein verspäteter Antrag beendet das Ruhen sofort.** `ruhtW ⟨2020,1,2⟩ (some ⟨2025,6,1⟩) ⟨2025,6,2⟩ = nein`.
   § 18 Abs 2: die Berufsberechtigung „lebt bei Verlängerung zu einem späteren Zeitpunkt wieder auf“; neuer Stichtag ist der Tag des
   Wiederauflebens. Nach Fristablauf genügt der Antrag nicht (der Kopf sagt selbst, das Modell rechne nur die Antragstellung).
   Vorschlag: Antrag nach dem Ende der Toleranzfrist ergibt `offen` (oder Tag der Verlängerung als eigene Eingabe).
2. **R `ruhtW`: nach einer rechtzeitigen Verlängerung `nein` für alle Zeit.** `ruhtW ⟨2020,1,2⟩ (some ⟨2025,3,15⟩) ⟨2040,1,1⟩ = nein`,
   obwohl § 18 Abs 1 „binnen jeweils fünf Jahren“ verlangt und ohne weitere Verlängerung seit Mai 2030 Ruhen eingetreten ist.
   Der Vorbehalt „eine Periode“ im Kopf ändert die Antwort nicht. Vorschlag: `heute` nach Beginn des nächsten Fensters `offen`.
3. **Z `ausstellung`: Pflicht nach der Verordnung vor ihrem Bestehen.** `ausstellung .medMasseur ⟨2005,1,1⟩ true false =
   .bestaetigungUndZeugnis`. Die Verordnung (BGBl. II Nr. 458/2006) gilt laut Kopf in der Fassung vom 1. 12. 2006; geprüft werden nur
   `basis` und `verkuerzt`. Vorschlag: vor dem 1. 12. 2006 für alle `offenVorFassung`, ebenso `ausfolgungW` `offen`.
4. **R `zeitablaufAb`: ein Tag zu früh.** `zeitablaufAb ⟨2020,1,2⟩ = 30. 4. 2028`, laut Docstring der früheste Tag, an dem § 22 Abs 1a
   Z 1 erfüllt ist. „Drei Jahre nach Ablauf der Toleranzfrist nicht verlängert“ steht erst nach Ablauf des 30. 4. 2028 fest
   (frühestens 1. 5. 2028; der 30. 4. ist zudem ein Sonntag). Kein Beispiel prüft die Funktion.

## Klasse 2 (irreführende Aussage)

5. **`site/beitraege/befunde/APneu.md`, Eintrag zum Register:** „Das Modell gibt in der Zwischenzeit `offen` aus, nicht `nein`.“
   Veraltet und falsch: `ruhtW` gibt bis zum Ende der Toleranzfrist `nein`, `offen` nur zwischen rechnerischem und verschobenem Ende.
6. **Z-Kopf „Rechtsprechung: Noch nicht abgefragt … (`RIS-WANT.md`)“:** veraltet. Die Suchen nach der Verordnung (VwGH, LVwG, VfGH) sind
   am 29. 12. 2026 gelaufen und ohne Treffer. `RIS-WANT.md` und in R `RIS-WEB.md` („durch den Leser“) gibt es im Repository nicht.
7. **R-Kopf zu §§ 22 und 24:** verstümmelt („Wortlaut im Zwischenspeicher des Lesers, NOR40186866 ist das für § 24“, „laut Leser,
   Zeile 19“), und „Berufseinstellung kraft Gesetzes“ verschweigt den Bescheid („hat die Registrierungsbehörde … mit Bescheid
   festzustellen“). § 24 Abs 1 lässt sich wörtlich zitieren (im Probelauf besteht `tools/zitate.py --offline`): „Die Berufsberechtigung
   von Berufsangehörigen ruht, solange durch den/die Berufsangehörige keine Verlängerung der Registrierung im Rahmen der Toleranzfrist
   erfolgt.“ Für § 22 Abs 1a fehlt dem Werkzeug das Einzeldokument; dort die Dokumentnummer nachtragen und dann zitieren.
8. **R `@key p15/abs10` und `@key p15/abs3` (offener Punkt der Vorprüfung):** modelliert sind nur Abs 10 Satz 3 und in Abs 3 nur
   das Alter (Satz 2). Abs 10 Sätze 1 und 2 (Eintragung; Arbeiten ab Antrag und vollständigen Unterlagen) und die Sechsmonatsregel
   (welche Staaten) fehlen auch unter „Nicht modelliert“. **Kein falsches Rechenergebnis:** keine Funktion entscheidet über
   Eintragung, Arbeitsbeginn oder Vollständigkeit der Nachweise. Aber die Stellen gelten als abgedeckt: Schlüssel auf `satz3` bzw.
   `satz2` setzen, den Rest als `@nicht-modelliert` führen. Ebenso `p18/abs2`: der neue Stichtag (Satz 3) ist nicht gerechnet.
9. **Z-Kopf:** „Die Bestätigung nach § 2 Abs 5 gilt für alle Ausbildungen gleich“. Der Inhalt ist verschieden: §§ 4 und 5 nur
   theoretische, § 3 Abs 3 nur praktische Ausbildung. Gleich ist nur die Regel „auf Verlangen“.
10. **R-Befund zu `gbrg_ruht_nicht_nach_verlaengerung`:** „Antragstellung im Fenster“; der Satz verlangt nur `verlaengerungAb ≤ v` und
    erfasst auch verspätete Anträge (siehe 1).

## Klasse 3 (klein)

11. R `ruhtW`: ein Antrag vor dem Fenster macht auch Tage während der Gültigkeit `offen` (`some ⟨2021,1,1⟩`, heute 2022), gegen „während
    der Gültigkeit ruht nichts“.
12. R `verlaengerungRechtzeitigW` prüft den Stichtag nicht (nur den Antrag); `covidBeginn` verweist auf „Lesart, siehe Kopf“, dort
    steht nichts zur COVID-19-Hemmung.
13. R `nachreichenRechtzeitigW`: Beginn „Abschluss“ ist eine Lesart (Kopf), ohne Satz, der den Unterschied zu einem späteren Beginn
    zeigt; das `nein` ist insoweit nur unter dieser Lesart sicher.
14. R „Nicht modelliert“ nennt für §§ 4 bis 14 nur Aufbewahrung; § 10 Abs 5 enthält eine Meldefrist von drei Tagen (IMI).
15. R `gbrg_wochenende_offen` prüft nur den allgemeinen Baustein, nicht `entscheidungRechtzeitigW`.
16. Veraltet vorsichtig: § 3 Abs 1 bis 3 in der Fassung 1. 12. 2006 bis 22. 9. 2015 (NOR40085120) stimmen im Text mit der geltenden
    überein; der Z-Kopf nennt sie „nicht verglichen“. „Zu den Paragraphen gibt es keinen Rechtssatz“ (R): ein VwGH-Rechtssatz zu
    Ra 2020/16/0001 nennt § 15 Abs 1a Z 4 (in einer Familienbeihilfensache).
17. Fragen: „Bekomme ich ein Zeugnis? Nein, ohne Verlangen …“ klingt, als gäbe es auf Verlangen ein Zeugnis; es gibt nur die Bestätigung.

## Ohne Befund
Toleranzende 30. 4. 2025 und Fensterbeginn 2. 10. 2024; Entscheidungsfrist 1. 6. 2027; Meldung 14./15./16. 2. 2027; Alter der Nachweise
an Monatsenden; 28 Tage mit Ostermontag 29. 3. 2027. Erneut gelesen und ohne Wirkung: GBRG §§ 16, 23, 25; MMHmZV §§ 8, 9 (keine Frist).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 `ruhtW`, verspäteter Antrag | behoben: nach dem rechnerischen Ende der Toleranzfrist `offen`; Beispiel angepasst |
| 2 `ruhtW`, `nein` ohne Ende | behoben: nach der Toleranzfrist der folgenden Periode `offen`; Grenzbeispiele 30. 4. und 1. 5. 2030 |
| 3 `ausstellung` vor 1. 12. 2006 | behoben: `offenVorFassung`, `ausfolgungW` `offen`; Beispiele |
| 4 `zeitablaufAb` | behoben: der Tag nach dem Ablauf der drei Jahre; Beispiel |
| 5 Befundzeile in `site/beitraege/befunde/APneu.md` | Zeile berichtigt |
| 6 Rechtsprechung in beiden Köpfen | behoben |
| 7 Kopf zu §§ 22 und 24 | behoben: § 24 Abs 1 wörtlich, § 22 Abs 1a als eigene Wiedergabe mit Bescheid |
| 8 Schlüssel zu § 15 Abs 3, 10 und § 18 Abs 2 | behoben: auf die gerechneten Sätze verengt, Rest als nicht modelliert |
| 9 „für alle Ausbildungen gleich“ | behoben |
| 10 Befund zum Antrag im Fenster | behoben: Satz und Befund nennen beide Grenzen |
| 11 Antrag vor dem Fenster | behoben: während der Gültigkeit `nein` |
| 12 Stichtag, COVID-19-Lesart | behoben |
| 13 Beginn der Nachfrist | behoben: mehr als einen Monat nach dem Abschluss ist das Ergebnis `offen`, weil der Text keinen Beginn nennt |
| 14 Meldefrist in § 10 Abs 5 | unter „Nicht modelliert“ genannt |
| 15 `gbrg_wochenende_offen` | behoben: der Satz prüft `entscheidungRechtzeitigW` |
| 16 ältere Fassung des § 3, Rechtssatz des VwGH | Köpfe berichtigt; die verkürzte Ausbildung bleibt davor vorsichtig offen |
| 17 Frage zum Heilmasseur | behoben |
| Satzprüfung: Ausfolgungsfrist am Ostermontag | Frage nennt das `offen` am 30. März und belegt es |
| Satzprüfung: Nachreichen | Antwort beginnt mit „Offen“, beide Fälle belegt |
| Satzprüfung: Strafregisterauszug | als Ja-Nein-Frage gestellt |
| Satzprüfung: `zeitablaufAb` und `@key` | Schlüssel auf Z 1 verengt, Z 2 als nicht modelliert |
