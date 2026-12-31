# Review: VermG (Fristen), BiDokG 2020 (Löschfristen), Fragen (31. 12. 2026)

## Befunde

**Klasse 1 (falsches Ergebnis für eine Person)**

1. `VermG/Fristen.verfolgungRechtzeitig`, `frage_verjaehrung_drei_jahre`. § 51 Abs 3: „Die Verjährungsfrist beträgt drei Jahre, die Frist, nach deren Ablauf … ein Straferkenntnis nicht mehr gefällt und eine Strafe nicht mehr vollstreckt werden darf, fünf Jahre.“ Das Modell wendet die drei Jahre auf die Fällung des Erkenntnisses an. Fall: Beginn 1. 7. 2024, Erkenntnis 2. 7. 2027 gibt `nein`, auch die Frage antwortet „Nein“. Nach dem Text gilt für das Erkenntnis die Fünfjahresfrist (bis 1. 7. 2029). Die drei Jahre sind die Verjährungsfrist (Verfolgung; ob rechtzeitig verfolgt wurde, braucht eine eigene Eingabe). Zu ändern sind auch Docstring, Kopf-Lesart, Beispiele und Modultabelle. `vollstreckungsEnde` widerspricht der Funktion schon jetzt.
2. `Fragen.frage_schadloshaltung_ein_jahr` (und `…_zu_spaet`, Kommentar in `Fristen`): „ein Vermessungszeichen entfernt“. § 5 Abs 1 gibt den Anspruch nur, wenn Vermessungszeichen auf Dauer **errichtet** oder Pflanzen beseitigt oder gestutzt werden. Die Entfernung eines Zeichens gibt keinen Anspruch, die Antwort „Ja“ ist falsch. Die Funktion hat den Tatbestand nicht als Eingabe.
3. `Fragen.frage_schadloshaltung_zu_spaet`: 16. 3. 2026 gibt „Nein, die Frist ist abgelaufen“. Der 15. 3. 2026 ist ein Sonntag. Mit `Regel.zivilrecht` (§ 903 ABGB; vom Modul selbst als Voreinstellung genannt) endet die Frist am 16. 3., Ergebnis `ja`. Die Verschiebung ist laut Kopf offen, die Frage setzt still `Regel.keine`.
4. `Fragen.frage_sv_nummer_loeschung`: „im Juni 2026 verlassen“ wird mit „spätestens am 30. Juni 2028“ beantwortet. § 4 Abs 7: zwei Jahre „nach dem Abgang“. Bei Abgang am 5. 6. 2026 ist der 5. 6. 2028 der letzte Tag. Die Frage muss den Tag nennen.

**Klasse 2 (falsche oder überzogene Behauptung)**

5. `VermG/Fristen.erklaerungAktuell`: „nicht älter als drei Monate“ ist ein Alter, das Modell rechnet rückwärts vom Einlangen. Fall: Erklärung 28. 2. 2027, Einlangen 31. 5. 2027 gibt `ja`, vorwärts gerechnet sind drei Monate am 28. 5. um. Diese Gegenlesart fehlt (dort `offen` oder ausweisen).
6. Ebenda: Die Wochenendverschiebung nach vorn (`rueckwaertsRechtzeitig`) wird auf ein bloßes Alter angewandt, an dem keine Handlung am Grenztag hängt. Fall: Einlangen 27. 9. 2027, Grenze Sonntag 27. 6., Erklärung 26. 6. gibt `offen`, obwohl sie älter als drei Monate ist. Die Kopf-Lesarten nennen die Verschiebung für § 39 gar nicht (nur ein Beispielkommentar).
7. `VermG/Fristen`, Kopf „Geltungsbeginn“: „Vor dem Jahr 2000 gibt jede Funktion dieses Moduls `offen`“ und Fassungen davor ebenso. `richtigstellungDauerOk`, `fallfristRechnerisch`, `verjaehrungsEnde`, `vollstreckungsEnde` haben keinen Wächter.
8. `naturstandErklaerungNoetig`: § 37 Abs 1 Z 2 sagt nur „länger als zwei Jahre zurückliegt“, ohne Bezugstag. Das Modell nimmt die Planausfertigung, das steht nicht unter „Lesarten“ (andere Lesart: Einlangen bzw. Einbringung).
9. `BiDokG/Loeschfristen.loeschungUeberfaellig` und Kopf „Spätestens“: „Vor dem Fristtag ist keine Löschung verlangt, aber auch nicht verboten.“ Für § 10 Abs 11 falsch: Anschrift und Merkmale „sind … zu speichern“ (10 bzw. 99 Jahre). Frühere Löschung verletzt die Speicherpflicht.
10. Ebenda, Lesart „Anschrift“: „Der Wortlaut sagt nicht, ab wann die zehn Jahre laufen.“ Der Einschub „– gerechnet ab dem Zeitpunkt der Beendigung des Studiums –“ steht vor dem gemeinsamen „zu speichern“ und lässt sich auf beide Fristen beziehen. Die Behauptung ist überzogen, „oder des Datensatzes“ hat keine Stütze im Text.

**Klasse 3 (Wortlaut, Prosa)**

11. `beruehrtFruehjahr2020` verweist auf „siehe Kopf“, der Kopf erwähnt COVID-19 nirgends.
12. Kopf „Nicht modelliert“: „§ 51 Abs 3 Satz 2“; Abs 3 hat nur einen Satz.
13. Kopf-Zitate § 39 Abs 3 Z 2 (und Docstrings): „§ 37 Abs 1 Z 2“ in „…“, der Text hat „§ 37 Abs. 1 Z 2“.
14. `festsetzungsantragRechtzeitig` steht in der Modultabelle, hat aber kein Beispiel (Nicht-Leerheit).
15. `@key …/p10/abs11` deckt den ganzen Absatz, die acht Semester sind laut Kopf nicht gerechnet.

## Gegenprobe Fristen (vor dem Lesen des Modells)

- § 5 Abs 1: ein Jahr, gleicher Kalendertag; Beginn nicht genannt; 15. 3. 2026 ist Sonntag, Ende 16. 3. möglich.
- § 5 Abs 3: drei Monate ab Zustellung, Verschiebung nach Verfahrensrecht.
- § 29: mindestens 42 Tage.
- § 37: genau zwei Jahre keine Erklärung, ein Tag mehr ja; Bezugstag offen.
- § 39 Abs 1: rückwärts 18 Monate ab Einlangen; Einlangen 31. 8. 2028 → 28. 2. 2027.
- § 39 Abs 3: Alter höchstens drei Monate; Monatsende zweideutig.
- § 51 Abs 3: drei Jahre Verjährung (Verfolgung), fünf Jahre Erkenntnis und Vollstreckung.
- BiDokG § 4 Abs 7: Abgang + 2 bzw. + 60 Jahre (Schlussteil für Z 1 und 2). Abs 8: letzte Meldung + 60, lit o + 20.
- BiDokG § 10 Abs 11: 10 und 99 Jahre ab Studienende, Speicherpflicht.

## Nicht geprüft

Kein Build, keine Beweise ausgeführt. Kein RIS, keine Rechtsprechung, keine Materialien. `Grundlagen/Fristende.lean` und `Datum.lean` nur in Ausschnitten bzw. nicht gelesen. Dokumentnummern und ältere Fassungen nicht verglichen (nur Fundstellen in § 22 und § 57 überflogen). VStG und ABGB nicht im Wortlaut gelesen (Befunde 1 und 3 stützen sich für diese auf allgemeines Wissen).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Behoben: `VermG/Fristen.erkenntnisRechtzeitig` rechnet fünf Jahre (zweiter Teil des Satzes); die drei Jahre der Verfolgungsverjährung sind nicht gerechnet (Kopf, „Nicht modelliert“). `vollstreckungsEnde` entfällt. Frage `frage_straferkenntnis_fuenf_jahre` umgestellt. |
| 2 | Behoben: Fragen beschreiben die Errichtung auf Dauer als Tatbestand; die Funktion prüft ihn nicht (Kopf, Lesart). |
| 3 | Behoben: die Frage nennt 17. März 2026 und die Regel des Zivilrechts (Verschiebung auf 16. März). |
| 4 | Behoben: die Frage nennt den Abgang am 5. Juni 2026, die Antwort den 5. Juni 2028. |
| 5 | Behoben: Alter wird auf zwei Wegen gerechnet (zurück und vorwärts); bei Abweichung `offen`; Beispiel 28. 2. 2027 / 31. 5. 2027 `offen`. |
| 6 | Behoben: keine Wochenendverschiebung mehr bei den Altersfristen des § 39 (keine Handlung hängt am Grenztag). |
| 7 | Teilweise: Geltungsbeginn-Kopf präzisiert; `richtigstellungDauerOk` hat kein Datum (im Kopf begründet). `fallfristRechnerisch` ist nur über `fallfristRechtzeitig` zu verwenden (Doc). |
| 8 | Behoben: Bezugstag der Ausfertigung als Lesart im Kopf und in `naturstandErklaerungNoetig`. |
| 9 | Behoben: § 10 Abs 11 ist Speicherpflicht; `zustelladresseSpeicherende` und `studiumMerkmaleSpeicherende` statt „Löschung“; `loeschungUeberfaellig` nur für § 4. |
| 10 | Behoben: Einschub „ab der Beendigung des Studiums“ als offene Lesart; „oder des Datensatzes“ gestrichen. |
| 11 | Behoben: COVID-Hemmung im Kopf erwähnt. |
| 12 | Behoben: „§ 51 Abs 3 Satz 2“ durch Bezug auf den zweiten Teil ersetzt. |
| 13 | Behoben: Zitate mit „Abs. 1“ wie im Wortlaut; Zitatprüfung grün. |
| 14 | Behoben: Beispiele für `festsetzungsantragRechtzeitig` ergänzt. |
| 15 | Nicht geändert: `@key` auf dem ganzen Absatz 3 bleibt; die Sätze 1 und 2 sind im Kopf getrennt behandelt. |
