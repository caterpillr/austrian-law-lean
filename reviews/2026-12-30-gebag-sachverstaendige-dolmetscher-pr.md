# Semantisches Review GebAG (§§ 25, 31, 32, 34–42, 52–58), Zweitprüfung p1230-1

Ohne Kenntnis anderer Reviews und von PR.md. Kein Build gelaufen; die Funde sind am Quelltext abgeleitet.

## Klasse 1 (falsches Rechtsergebnis)

1. `GebAG/Sachverstaendige.lean`, `satzZulaessig`, Zweig `abschlag`: `satzCent < 2900 → offen` kommt vor Rahmen und Nachweis.
   Universität, Abschlag, **ohne** Nachweis: 25 Euro = `offen`, 50 Euro und 92,79 Euro = `nein` (nicht monoton).
   Ohne Nachweis gilt der Rahmen (§ 34 Abs 3, VwGH 2012/03/0061 X03), mit Abschlag also mindestens 92,80 Euro; 25 Euro ist `nein`.
   Ebenso `hoeherSchule` (58 Euro). Vorschlag: `offen` unter 29 Euro nur, wenn sonst `ja`/`offen` herauskäme
   (Stufe Z 1 im Rahmen zu 80 vH, oder `nachweisAnderes`).
2. `Fragen/SachverstaendigenGebuehr.lean`, `frage_mindestsatz`: gefragt ist „mit Universitätsstudium“, die Antwort „offen“ übergeht den
   Rahmen (116–217,50, mit Abschlag 92,80). Ohne Nachweis eines geringeren Einkommens: Nein. Der zweite Teil des Satzes beweist mit
   `.keineQualifizierte` statt `.universitaet`. Frage auf die Stufe Z 1 oder auf den Fall „geringeres Einkommen nachgewiesen“ umstellen.
3. `GebAG/Laienrichter.lean`, `zeitentschaedigung`: die Voraussetzung **Vermögensnachteil** fehlt (§ 3 Abs 1 Z 2, § 18 Abs 2, über § 55
   Abs 1 „entsprechend den für Zeugen geltenden Bestimmungen“). `GebAG.Zeuge.zeit` verlangt `nachteilBescheinigt`. Beispiel: Schöffin ohne
   jeden Nachteil bekommt laut Modell 61,80 Euro für 90 Minuten. Eingabe ergänzen (oder als Lesart mit `offen`); Befund und
   `frage_schoeffen` um die Bedingung ergänzen. Sie fehlt auch unter „Nicht modelliert“.

## Klasse 2 (irreführend)

4. `GebAG/Dolmetscher.lean`, `stundensatzImRahmen`: mit `nachweisAnderes` ist jeder Satz `offen`, auch 10 Euro je Stunde. § 34 Abs 1
   („mindestens aber mit 20 Euro“, seit 2024: 29) gilt über § 53 Abs 1 sinngemäß; `satzZulaessig` sagt dort `nein`. Untergrenze ergänzen.

## Klasse 3 (klein)

5. `zeilensatzImRahmen`, `stundensatzImRahmen`: die Bedingung „nicht nach Tarif“ steht nur im Docstring, keine Eingabe `nachTarif`.
   In einer Strafsache ergibt 2,00 Euro je Zeile `ja`, obwohl § 54 fest 1,50 vorsieht.
6. `mitAbschlag`: ob die Leistung tarifiert ist, ist keine Eingabe (nur Docstring und Parametername „NachAbs1“).
7. `SachverstaendigeAntrag.rechtzeitig` (und `gebuehrenRundung`-Befund): § 69a Abs 4 stellt auf die Vornahme der Tätigkeit ab, das Modell
   auf den Abschlusstag. Tätigkeit teils vor, Abschluss nach dem 1. 7. 2022: sicher „vier Wochen“. Als Annahme nennen.
8. `Alltagsfristen/GebAG.lean`, `gebag_antragsfrist`: der erste verspätete Tag (1. 8. 2022, auch 30. 7.) ist nicht geprüft, nur der 2. 8.
9. `Fragen`, `frage_dolmetsch_sonntag`: „Wie viel …?“, die Antwort beginnt nicht mit Ja/Nein/Offen (falls das Gate das verlangt).
10. `Dolmetscher`, `ohne_dolmetschen_nichts`: die Rechtssätze ergingen zum früheren § 54 (Ra 2021/16/0084 ausdrücklich Z 3 a. F.; als
    Analogie im Kopf genannt). Der Befund „Warten ist keine Mühewaltung“ sollte das auch sagen, der Text sagt heute „Zuziehung“.
11. `SachverstaendigeAntrag`, „Nicht modelliert“: § 52 Abs 3 und 4 fehlen in der Liste. `Laienrichter`: Beschwerdefrist nach § 58 ebenso.

## Geprüft und in Ordnung

- Beträge ab 2024 (§§ 31, 32, 34–36, 53) stimmen mit den Anmerkungen; § 54 nicht erhöht; in der Gesamtfassung vom 30. 12. 2026 keine
  Änderung durch BGBl 2024–2026 gefunden.
- § 25 Abs 1a Reihenfolge Vorschuss, Streitwert, 2 000/4 000 (VwGH Ra 2021/16/0075 L01), Befreiung bis 2014; § 25 Abs 3.
- § 34 Abs 2 Merkmale; §§ 35–37; §§ 39–42 Schwellen und Stichtage; § 54 Zuschläge (101 Euro nachgerechnet), Mindestgebühr 20 Euro.
- Fristenzeilen §§ 38, 41 passen zum Wortlaut und zu den Sätzen; 11. 1. 2027 nachgerechnet (Hemmung als Lesart im Modul).
- Rechtssätze stichprobenweise wörtlich bestätigt: Ra 2021/16/0075 L01, 2012/03/0061 X04, RG0000084, Ra 2022/16/0084 L01, Ra 2021/16/0084 L01.
- Frühjahr 2020 `offen`; Rundung alt/neu nach § 39 Abs 2.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1, 2 | behoben: mit Abschlag zuerst der Rahmen, dann die 29-Euro-Frage; Frage und Antwort neu |
| 3 | behoben: Eingabe `nachteilBescheinigt` bei den Laienrichtern |
| 4 | behoben: unter 23,20 Euro hilft auch ein Nachweis nicht |
| Klasse 3 | Frage zum Sonntag und „Nicht modelliert“ ergänzt; die Eingaben zum Tarif, der Abschlusstag in `rechtzeitig` und die Rechtssätze zur früheren Fassung bleiben offen und stehen in den Dateiköpfen bzw. hier |
