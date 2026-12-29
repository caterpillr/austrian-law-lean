# Semantische Prüfung: AtomHG und HEG (29. 12. 2026)

Geprüft: `AustrianLawLean/AtomHG/Haftung.lean` (A), `AustrianLawLean/HEG/Entschaedigung.lean` (H),
`AustrianLawLean/Fragen/HaftungBesondereGesetzeRest.lean` (F). Ohne RIS-Abruf und ohne Build. Klassen: 1 falsches Ergebnis,
2 irreführende Behauptung, 3 kleiner.

## Klasse 1
1. **H `rentenbeginnMonat`, Satz `rentenbeginn_monat`: Zweijahresfrist endet am Sonntag.** Schädigung 10. 3. 2017, das Ende
   10. 3. 2019 ist ein Sonntag. Bei Antrag am Montag, 11. 3. 2019, gibt das Modell April 2019 und der Satz schreibt das fest.
   Wird die Antragsfrist verschoben (§ 903 ABGB, § 33 AVG oder ASVG), ist es April 2017: zwei Jahre Rente Unterschied. Die
   Lesart „ohne Verschiebung“ wird nicht gegen die andere gezeigt. AGENTS verlangt hier beide Enden und dazwischen `offen`
   sowie Fristen über den Kalender statt `plusJahre` mit eigenem Vergleich.
2. **H `rentenbeginnMonat`: kein Stichtag, Altfälle nach § 13.** Schädigung 1. 5. 2016, Antrag 1. 8. 2016 ergibt
   September 2016. Nach § 13 Abs 2 ist die Leistung rückwirkend ab dem HVG-Anfall zuzuerkennen, wenn die Frist des § 55 HVG
   noch offen ist. Der Kopf behauptet, Rentenbeginne vor dem 1. 7. 2016 lieferten `none`, `nichtGeregelt` oder `offen`.
3. **F `frage_anzeige_heg` und H Kopf: Ende der Anzeigepflicht.** „Die Anzeigepflicht endet mit der ersten Altersrente“ bzw.
   „nach der ersten Altersrente“. § 37 Satz 2: Sie entfällt „nach der ersten **Meldung** einer aus Altersgründen gewährten
   Pension“. Wer die Pension bezieht, aber nicht gemeldet hat, muss weiter anzeigen.
4. **A `verjaehrungsEnde30`: Vorbeugekosten.** § 20 Satz 2 verschiebt „diese Fristen“, also auch die 30 Jahre, frühestens auf
   die Zahlung. Das Modell rechnet die 30 Jahre immer ab Schaden. Schaden 1. 6. 2000, Kenntnis 1. 1. 2028, Zahlung 1. 6. 2029,
   Stichtag 1. 12. 2030: Modell `offen`, nach dem Gesetz nicht verjährt (`nein`).
5. **A `verjaehrungsWertung`: „verursacht“ ist nicht „eingetreten“.** § 29 Abs 1 und § 31 stellen auf die Verursachung ab. Das
   Modell kennt nur den Schadenstag. Verursacht 1998, eingetreten 2001, Kenntnis 2001: `nein` nach § 20 AtomHG, obwohl das
   Atomhaftpflichtgesetz weiter gilt. Es fehlt eine Eingabe zur Verursachung oder eine ausgewiesene Annahme.
6. **F `frage_hoechstbetrag_atomhg`: Deckel zu weit.** Die Frage („durch eine Strahlenbelastung an meiner Arbeit gehindert“)
   passt auch auf den Verletzten. Dessen Verdienstentgang läuft über § 11 Abs 1 mit § 1325 ABGB ohne Deckel. § 11 Abs 4 trifft
   nur, wer durch vorbeugende Maßnahmen oder „wegen der Gefahren“ der Strahlung gehindert ist. „Nein, höchstens 40 600 Euro“
   braucht diese Voraussetzung in der Frage und den Hinweis auf § 16 Abs 1. Der Kopf von A nennt die Deckelung zudem „offen“.

## Klasse 2
7. **A Rechtsprechung: „Vwgh, Lvwg, Vfgh ohne Treffer“.** Die gespeicherten Listen haben 3 VwGH-Treffer und VfGH-Treffer
   (1 zum Kürzel, 2 zum Titel). Die gelesenen Texte nennen das AtomHG nur am Rand. Die Aussage ist trotzdem falsch.
8. **H Rechtsprechung: „Justiz, Vfgh, BVwG ohne Treffer zum Titel“.** Mit dem vollen Titel: Justiz 4, VfGH 3, BVwG 87
   Treffer. OGH 1 Ob 25/22s behandelt § 1 Abs 7 Satz 1 HEG (weitergehende Ansprüche, Amtshaftung). § 1 fehlt in der
   Aufzählung der Paragraphen dieses Moduls und Satz 1 unter „Nicht modelliert“.
9. **A § 20, Straftaten.** Die 30 Jahre bei qualifizierter Vorsatztat sind eine Voraussetzung ohne Eingabe: Nach drei Jahren
   sagt das Modell auch dann `offen`. 6 Ob 239/20w nennt § 20 Satz 1 die dem § 1489 Satz 2 Fall 2 ABGB entsprechende Regel
   (lange Frist bei Straftat). „Entscheidet die Lesart nicht“ ist dafür zu stark.
10. **A `nachhaftungEnde`, Sätze `nachhaftung_ende`, `nachhaftung_ende_montag`.** „Zumindest bis zum Ablauf von zehn Jahren“
    ist eine Mindestdauer ohne Handlung am Ende. Die Sätze verlängern sie still auf Montag (§ 903 ABGB/EuFrÜb). Die
    Gegenlesart (15. bzw. 16. 3. 2025) wird nicht gezeigt.
11. **A „Nicht modelliert“: § 8 habe „keine Rechtsfolge für Betroffene“.** § 8 Abs 1 verlangt einen in Österreich berechtigten
    Versicherer und österreichisches Recht. Sonst ist die Sicherstellung nicht erbracht (§§ 6, 7, 25). `frage_deckung_betrieb`
    („Ja, genau dieser Betrag reicht“) braucht diesen Vorbehalt.
12. **H `anzeigeRechtzeitig`, Frühjahr 2020.** Eine Hemmung kann nur verlängern. Kenntnis 1. 4. 2020, Anzeige 2. 4. 2020 ist
    in jeder Lesart rechtzeitig, das Modell sagt `offen` (feststehend schlägt offen).

## Klasse 3
13. **Ohne-Wirkung-Einstufungen nachgelesen.** HEG § 12 Abs 1 (nicht nur Zuständigkeit: zwei Sonderzahlungen zu
    Dauerleistungen, ändert die Jahressumme), AtomHG § 17 (Gehilfenhaftung über § 1315 ABGB hinaus, ändert das Ergebnis),
    AtomHG § 8 (siehe 11). H „Nicht modelliert“ sollte die Sonderzahlungen nennen.
14. **A `betrieb_deckung_grenze`.** Der Docstring behauptet auch die Grenze des Versuchsreaktors; bewiesen ist nur, dass dessen
    Beträge für eine Kernanlage nicht reichen. Die Grenze bei Zinsen und Kosten und alle Beträge des § 7 Abs 2 haben keinen Satz.
15. **A `radionuklidDeckung`.** Name und Docstring sagen „Deckungspflicht“. Diese besteht nach § 10 Abs 1 für jeden nicht
    befreiten Halter; `offen` betrifft nur die Haftpflichtversicherung.
16. **H `neufeststellungRente`.** Bei Besserung ist nach § 18 Abs 2 nur der Besitzschutz weg; es gilt die neue Rente (§ 17).
    `nichtGeregelt` ist vorsichtiger als der Text.

Ohne Befund: Beträge der §§ 6, 7, 10, 11, 25; Schwellen 370 GBq, 50 000 Einwohner, 50 vH; Ende 3. 6. 2024; Anzeigeende
17. 3. 2017; Vergleich „geringer“ bzw. „höher oder gleich“ in § 18 Abs 1.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Rentenbeginn, Sonntag | `rentenbeginnMonat` rechnet das Fristende mit Regel und Kalender; dazwischen `none`. |
| 2 Rentenbeginn, Schädigung vor 1. 7. 2016 (auch Aussagenprüfung Nr. 1) | `none` (§ 13, HVG), mit Beispiel. |
| 3 Ende der Anzeigepflicht | Frage und Kopf: erste Meldung einer aus Altersgründen gewährten Pension. |
| 4 30-Jahres-Frist bei Vorbeugekosten | beginnt frühestens mit der Zahlung; Beispiel. |
| 5 Verursachung vor 1999 | eigene Eingabe `verursachung`, dann `offen`; Satz `verjaehrung_verursacht_vor_1999`. |
| 6 Frage Höchstbetrag | auf den Fall des § 11 Abs 4 umgestellt; Verletzte ausdrücklich ausgenommen. |
| 7, 8 Trefferzahlen der Suche, 1 Ob 25/22s | berichtigt, Entscheidung und § 1 Abs 7 Satz 1 genannt. |
| 9 Lesart der 30 Jahre | Aussage zu 6 Ob 239/20w abgeschwächt, vorsichtiger Weg benannt. |
| 10 Nachhaftung am Wochenende | offenes Ende (rechnerischer und verschobener Tag), Sätze angepasst. |
| 11 § 8 | als Anforderung genannt, Frage ergänzt. |
| 12 Anzeige im Frühjahr 2020 | rechtzeitig am rechnerisch letzten Tag ergibt `ja`. |
| 13 Prüfblatt | HEG § 12 und AtomHG § 17 bleiben nicht gerechnet; keine Modellaussage hängt daran. |
| 14 Deckungssatz (auch Aussagenprüfung Nr. 17) | Zinsteil, Forschungsreaktor und Beträge des § 7 als Konjunkte. |
| 15 Radionuklid unter der Schwelle | unverändert: `offen` betrifft das Mittel der Vorsorge, so im Docstring. |
| 16 Besserung | unverändert `nichtGeregelt`: es gelten die ASVG-Vorschriften, die nicht modelliert sind. |
| Aussagenprüfung 12 Vorbeugekosten | Beispiel zeigt jetzt den Unterschied durch die Zahlung. |
| Aussagenprüfung 13 Lesart Höchstbetrag | Rechtsprechungsabschnitt nennt die Frage nicht mehr als offen; die Lesart folgt dem Wortlaut. |
| Aussagenprüfung 18 Docstring Verjährung | „Beginn vor dem Schaden“. |
| Aussagenprüfung 19 Frage Anzeige | Satz zur Pension nach § 37 Satz 2 berichtigt. |
