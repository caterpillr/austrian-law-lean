# Review: Voraussetzungen der Berufsanerkennung in Kärnten und Oberösterreich (31. 12. 2026)

Gegenstand: `AustrianLawLean/Berufsanerkennung/Anerkennung.lean`, `KBQAG/{Anerkennung,Dienstleistung}.lean`,
`OoeBQAG/{Anerkennung,Dienstleistung}.lean`, `Fragen/BerufsanerkennungVoraussetzungenKrntOoe.lean`.
Vorgehen: Zuerst die Paragraphen der beiden Gesamtfassungen gelesen und die Fragen und Grenzfälle selbst beantwortet, dann der
Vergleich mit dem Diff. Nicht geprüft: Build und Gate (nicht ausgeführt), RIS-Judikatur (kein Abruf).

Übereinstimmung: Bescheinigung 15. 1. 2026 (15. 4. ja, 16. 4. nein), zehn Jahre (Antrag 1. 3. 2026 ja, 2. 3. nein),
Prüfungstermin (15. 7. 2026 ja, 16. 7. nein), Schweigen (1. 4. nein, 2. 4. ja), Vorwarnung (bis Donnerstag, 5. 3. 2026), die vier Wege
der Berufserfahrung samt den Gruppen mit Zehn-Jahre-Grenze, § 7 Oö. Abs 4 und 5, die Fragen 1 bis 6.

## Klasse 1: falsches Ergebnis

1. **Oö. Berufsbezeichnung bei Teilzugang** (`OoeBQAG.berufsbezeichnung`). § 22 Abs 5 Satz 1: „Im Fall eines partiellen
   Berufszugangs hat die Berufsausübung unter der im Herkunftsmitgliedstaat vorgesehenen Berufsbezeichnung zu erfolgen.“ Die
   Funktion hat keine Eingabe dafür und gibt bei `true`, `.ohneEignungspruefung` bzw. `.eignungspruefung .ja` die
   `landesbezeichnung` als Pflicht aus. Kärnten hat die Eingabe. Abhilfe: `teilqualifikation : Bool`, dann `.herkunft`; Beispiel
   und `@key` für § 22 Abs 5.
2. **Verspätete Entscheidung nimmt die Erlaubnis** (`KBQAG.dienstleistungNachAnzeige`, `OoeBQAG.dienstleistungNachAnzeige`).
   `Stand` hat kein Datum. Beispiel: Unterlagen am 1. 3. 2026, Eignungsprüfung erst am 1. 6. 2026 aufgetragen, Tag 1. 7. 2026:
   Modell `nein`. Nach Oö. § 15 Abs 5 und K § 17 Abs 1 lit a ist die Tätigkeit nach Fristablauf ohne Entscheidung zulässig.
   `OoeBQAG.zulaessigNachFristablauf` kennt den Tag des Bescheids, hier wird aber `none` bzw. nur der Stand übergeben. Abhilfe:
   Tag der Zustellung in `Stand` aufnehmen; bei verspäteter Entscheidung `ja` oder, wenn ihre Wirkung offen bleiben soll,
   `.offen`, nie `nein`. Gilt ebenso für `.eignungspruefung .offen`.

## Klasse 2: fehlende Voraussetzung oder zu weit gehende Aussage

3. **Ohne Anzeige „nie“** (`KBQAG.ohne_anzeige_nie`, beide `dienstleistungNachAnzeige`). Bei einer Meldung in einem anderen
   Bundesland verlangt § 15 Abs 3 K nur die Information spätestens mit Beginn, § 14 Abs 3 Oö. die Information vor der Ausübung;
   der Berufsausweis gilt als Anzeige (§ 15 Abs 4 K, § 14 Abs 4 Oö.). Docstring: „die schriftliche Anzeige ist erfolgt“. Abhilfe:
   Eingabe als „Anzeige oder ein Ersatz nach Abs 3 oder 4 liegt vor“ beschreiben (oder eigene Eingaben) und den Satz und seinen
   Docstring entsprechend einschränken.
4. **Berufe ohne Gesundheitsbezug sofort** (`.nein => some .ja`). Die Entscheidungspflicht in § 16 Abs 3 K und § 15 Abs 2 Oö. nennt
   jede erstmalige Anzeige, auch „ohne Überprüfung zulässig“; § 17 Abs 1 K zählt auf, wann erbracht werden darf, § 15 Abs 5 Oö.
   knüpft an den Fristablauf. Die Lesart „sofort“ ist vertretbar (Überprüfung nur nach Abs 1), aber fest verdrahtet, ohne
   Gegenlesart und ohne Satz, der den Unterschied zeigt; die Oö.-Begründung erwähnt § 15 Abs 2 und 5 nicht. Abhilfe: `.offen`
   bis zum Fristablauf, oder die Gegenlesart im Kopf nennen und an einem Beispiel zeigen.
5. **Frage 7 (Oö. Bescheinigung)**. „Eine Bescheinigung aus meinem Herkunftsstaat“: Die drei Monate des § 10 Abs 6 gelten nur
   für Abs 3 bis 5. Für die Bescheinigung der Berufserfahrung oder über Vorstrafen (Abs 1) ist „Nein“ falsch. Abhilfe: in der
   Frage „eine Bescheinigung über meine Zuverlässigkeit“.
6. **Oö. Jahr Praxis: der Ort fehlt** (`OoeBQAG.dienstleistungsberechtigt`). § 13 Abs 2 Z 2 verlangt die Ausübung „im
   Niederlassungsmitgliedstaat“; Kärnten lässt „einem oder mehreren Mitgliedstaaten“ genügen. Docstring und Eingabe
   `monateInZehnJahren` sagen das nicht; der Vergleich mit Kärnten nennt den Unterschied nicht.
7. **Vorwarnung** (`KBQAG.vorwarnpflichtig`). `true` allein wegen der Berufsgruppe, ohne Untersagung oder Beschränkung (§ 19b Abs 1:
   notwendig, nicht hinreichend). Die Warnung wegen gefälschter Nachweise (Abs 2 Schlussteil, jeder Beruf) fehlt, so dass `false`
   dort falsch wäre, und steht nicht in „Nicht modelliert“. Abhilfe: Eingaben `untersagtOderBeschraenkt` und
   `faelschungGerichtlichFestgestellt`.

## Klasse 3: kleiner

8. `KBQAG.dienstleistungsberechtigt .ja .nein .ja 0 = ja`: Bei nicht geregelter Tätigkeit trägt `dortBerechtigt` allein, lit b
   läuft leer. Lit a nur bei geregelter Tätigkeit rechnen oder die Lesart nennen.
9. `ausuebungInnerhalb` ist `offen` für eine seit 2010 andauernde Tätigkeit (`ende = none`), obwohl die letzten drei Jahre ganz in
   den zehn Jahren liegen; keine Lesart schließt das aus. Außerdem ist die Funktion nicht mit `erfahrungAnerkannt` verbunden.
10. `dienstleistungNachAnzeige` ignoriert den Tag der Anzeige: ein `tag` vor der Anzeige gibt bei `.nein` (Gesundheit) `ja`.
11. `berufsbezeichnung`: `.eignungspruefung .offen` wird still `.herkunft` (beide Länder).
12. `KBQAG.ausgleich` bei lit a gegen lit c mit `gemeinsameGrundsaetze = .ja`: `offen`, obwohl nach § 8 keine Anerkennung nötig ist.
    Der Kopf erörtert auch „Unbeschadet des § 6“ (§ 7 Abs 1) nicht, das für den Vorrang der Verweigerung spricht.
13. `KBQAG.Anerkennung`: § 5 (die §§ 6 und 7 gelten nicht für Fälle der §§ 8 und 9) ist weder Eingabe noch ausgewiesene Annahme.
14. Namen sagen mehr als geprüft: `lehrgangZulaessig`, `schweizerArbeitstageZulaessig` (der vorübergehende Charakter bleibt
    Einzelfall), `bescheinigungGueltig` (nur das Alter). Etwa `…DauerGewahrt`, `…NichtZuAlt`.
15. Praktika (§ 4e K, § 23 Oö.) sind eine Anerkennungsregel für den Einzelfall, nicht „wirkt nicht“; sie fehlen in „Nicht
    modelliert“, ebenso Oö. § 12 (Recht zur Berufsbezeichnung) und § 22.

## Klasse 4: Prosa

16. Alle vier Module: „Siehe die Abfrage im Prüfbericht“ verweist ins Leere; im Arbeitsordner gibt es nur `RIS-WANT.md`, Abschnitt 3
    des Prüfblatts ist leer. Abfrage nachholen oder „nicht abgefragt“ schreiben.
17. `OoeBQAG.Anerkennung`, Befund „sonst wählt die antragstellende Person“: lit a gegen lit d (Abs 5) fehlt. Frage 6 nennt Abs 4
    und 5 gemeinsam „bestimmt stattdessen die Behörde“; Abs 5 erlaubt beides.
18. Frage 4: „Vorausgesetzt … berechtigt“ lässt § 14 Abs 1 lit b (ein Jahr) weg.
19. `ausweisAlsAnzeige`: 15. 7. 2027 ist `offen`, während beim Prüfungstermin der Tag mit derselben Zahl noch zählt; selbst
    gerechnet `ja`. Vertretbar, aber im Kopf unter „Lesarten“ nennen.
20. Kopf `KBQAG.Dienstleistung`: Stand des § 2 (LKT40015065, seit 29. 10. 2020) fehlt unter „Geltungsbeginn“.
21. Im Kärntner Text: § 20 lit e nennt „§ 13 Abs. 3“, § 13 hat nur zwei Absätze; § 16 Abs 5 nennt „§ 3 Abs. 1 Z 2 lit. a“,
    gemeint ist offenbar § 16 Abs 3. Als mutmaßliche Fehler prüfen (AGENTS.md, 8a).
22. Kopf `KBQAG.Anerkennung`: Die Aussage zu Art. 13 der Richtlinie ist aus den gelesenen Quellen nicht belegt.

## Stichproben aus dem Prüfblatt („wirkt nicht“)

* K § 4e: nicht zutreffend (Fund 15).
* K § 4 (Sprache): zutreffend für die gerechneten Ergebnisse.
* K §§ 23 bis 26 (Verhältnismäßigkeit): zutreffend, betrifft nur die Rechtsetzung.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung | Was |
|---|---|---|
| 1 | behoben | Eingabe `teilqualifikation` in `OoeBQAG.berufsbezeichnung`, dann Bezeichnung des Herkunftsstaats. |
| 2 | behoben | `Stand.eignungspruefung` trägt den Tag der Zustellung; eine verspätet aufgetragene Prüfung nimmt die Erlaubnis nicht. |
| 3 | behoben | Eingabe als Anzeige oder ihr Ersatz beschrieben, Satz und Docstring eingeschränkt. |
| 4 | behoben | Vor Entscheidung oder Fristablauf `offen` für Berufe ohne Gesundheits- oder Sicherheitsbezug; Lesart im Kopf. |
| 5 | behoben | Die Frage nennt die Bescheinigung über die Zuverlässigkeit. |
| 6 | behoben | Docstring nennt den Niederlassungsmitgliedstaat und den Unterschied zu Kärnten. |
| 7 | behoben | Untersagung oder Beschränkung und die Fälschungswarnung sind Eingaben von `KBQAG.vorwarnpflichtig`. |
| 8 | behoben | Berechtigung bei nicht geregelter Tätigkeit ohne das Jahr ist `offen`. |
| 9 | behoben | Eine andauernde Tätigkeit zählt. |
| 10 | behoben | Ein Tag vor der Anzeige gibt `nein`. |
| 11 | behoben | Eigener Ausgang `offen`. |
| 12 | behoben | Gemeinsame Ausbildungsgrundsätze stehen vorne; "Unbeschadet des § 6" im Kopf erörtert. |
| 13 | behoben | Anwendungsbereich (§ 5) als Annahme ausgewiesen. |
| 14 | behoben | Funktionen umbenannt. |
| 15 | behoben | Berufspraktika, § 12 und § 22 Oö. unter "Nicht modelliert". |
| 16 | behoben | Abschnitt Rechtsprechung neu geschrieben. |
| 17 | behoben | Befund und Frage nennen § 7 Abs 5. |
| 18 | behoben | Die Frage nennt das Jahr Berufsausübung. |
| 19 | behoben | Lesart zum Berufsausweis im Kopf. |
| 20 | behoben | Stand des § 2 unter Geltungsbeginn. |
| 21 | im Modul genannt | Als Wortlautfragen unter Spannungen; keine eigene Fehlerseite in diesem Beitrag. |
| 22 | behoben | Aussage gestrichen. |
