# Semantische Prüfung vor dem PR: Contergan, Tuberkulose, AIDS, Geschlechtskrankheiten

Prüfer: ein weiterer KI-Agent (Claude), unabhängig vom ersten Review (`reviews/2026-12-28-seuchen-impfung-1.md`).
Gegenstand: `ConHG/Hilfeleistungen.lean`, `TBG/Tuberkulose.lean`, `TBG/Meldeverordnung.lean`, `AIDSG/AIDS.lean`,
`GeschlKG/Geschlechtskrankheiten.lean`, `Fragen/Seuchen.lean`. Grundlage: RIS-Gesamtfassungen vom 28. 12. 2026,
gespeicherte Entscheidungen, § 12 VStG (`NOR40024043`, für diese Prüfung abgerufen). Kein Build.

Ergebnis: **vor dem PR beheben: Funde 1 und 2 (Klasse 1) sowie Fund 3.**

## Funde

### Klasse 1 (falsches Ergebnis)

1. **CHlG: 80 vH ist keine Anspruchsvoraussetzung.** § 2 bestimmt nur die Höhe: Die Berechtigten erhalten eine Rente
   „in Höhe der Grundrente bei einer Minderung der Erwerbsfähigkeit von 80 vH“. § 1 verlangt nur die Zuwendung und das
   Fehlen eines deutschen Anspruchs. `Fragen/Seuchen.lean` Z. 21 („Ob die Schädigung vorliegt und die Minderung 80 vH
   beträgt (§ 2)“) und `ConHG/Hilfeleistungen.lean` Z. 52 und Z. 93 stellen die Minderung als ungeprüfte Voraussetzung dar;
   Z. 65 f. nennt eine „Höhe bei geringerer Minderung“, die das Gesetz nicht kennt. Wer eine geringere Minderung hat,
   liest daraus, er bekomme nichts. Kleinste Reparatur: diese Halbsätze streichen; in Z. 21 etwa „Die Höhe entspricht der
   Grundrente bei 80 vH (§ 2), unabhängig von der eigenen Minderung; zu beantragen ist die Rente nach § 3.“ Auch die
   „Schädigung“ prüft § 1 nicht gesondert, sie steckt in der Zuwendung („aufgrund einer Contergan–Schädigung“).

2. **GeschlKG: Arrest bis sechs Monate gibt es nicht.** § 12 VStG: „Eine längere als eine sechswöchige Freiheitsstrafe darf
   nicht verhängt werden.“ `strafrahmenVerbot` (6 Monate), `strafrahmenSonst` (2 Monate), Befund Z. 59 f. und
   `strafrahmen_verbot_hoeher` geben die alten Sätze des Wortlauts als geltenden Höchstrahmen aus; Z. 77 nennt vom VStG nur
   §§ 19 und 31. Kleinste Reparatur: das Feld in Wochen führen und für beide Rahmen 6 setzen (den zweiten Teil des Satzes
   `strafrahmen_verbot_hoeher` dann streichen), Wortlaut und Deckel im Kopf nennen. Ebenso möglich: Feld als „Arrest laut
   Wortlaut“ benennen und eine Funktion mit dem Deckel danebenstellen.

### Klasse 2 (irreführend oder unbelegt)

3. **AIDS: die behauptete Gegenansicht des OGH gibt es so nicht.** `AIDSG/AIDS.lean` Z. 36 f. und Z. 60 („der OGH
   14 Os 19/16z sieht es anders“). Die zitierte Stelle steht in 14 Os 19/16z in der Wiedergabe des angefochtenen Urteils
   des Landesgerichts Innsbruck; der OGH weist die nicht ausgeführte Nichtigkeitsbeschwerde zurück und sagt dazu nichts.
   Außerdem ist „beschränkt anzeige- oder meldepflichtige Krankheit“ die Tatbestandsformel des § 178 StGB, keine Aussage,
   dass die HIV-Infektion zu melden ist. 14 Os 106/23d (Rz 5) sagt selbst, eine Meldepflicht in Bezug auf den Täter sei
   nach herrschender Meinung nicht Voraussetzung der Strafbarkeit, und spricht in Rz 7 von der „(meldepflichtigen)
   AIDS-Erkrankung“; LG Feldkirch 2 R 382/01v verbindet beides ausdrücklich. Ebenso falsch Z. 35 f.: Die Rechtsrüge in
   14 Os 106/23d ist die des Angeklagten, nicht des OGH. Kleinste Reparatur: den Satz zur „offenen Spannung“ und den
   Klammerzusatz in Z. 60 streichen; 14 Os 106/23d als „der OGH verwirft eine Rechtsrüge, die eine AIDS-Erkrankung
   verlangte; § 178 StGB setzt keine voraus“ wiedergeben. Auch die PR-Beschreibung darf den Widerspruch nicht nennen.

4. **Fristende am Wochenende: Art 5 EuFrÜb steht nicht einfach offen.** `TBG/Meldeverordnung.lean` Z. 23 begründet `offen`
   damit, dass die Meldung keine Verfahrenshandlung ist. Gerade für materiellrechtliche Fristen des Verwaltungsrechts
   wendet VwGH 95/18/0786 Art 5 an, und `Grundlagen/Fristende.lean` führt das so (Art 1 Abs 1 EuFrÜb). Danach wäre die
   Meldung am Montag, 15. 6. 2026, rechtzeitig. Dasselbe betrifft `meldungRechtzeitig`, `untersuchungRechtzeitig` und
   `militaerNachweisRechtzeitig` (eigene Lesart „kein Art 5“ nicht begründet). Kleinste Reparatur: `Regel.art5` wie in den
   Fachmodulen üblich verwenden und Sätze sowie die Frage nachziehen; oder `offen` behalten und Art 5 samt VwGH als
   naheliegende Lesart nennen (dann Z. 23 neu fassen und in der Antwort nicht nur auf den Text der Verordnung verweisen).

5. **TBG: 31. 7. 2016 bis 30. 4. 2017 ist nicht offen.** § 5 Abs 1 TBG ordnet für „die Meldung“ drei Tage an und steht
   unmittelbar hinter §§ 3 und 4, die diese Meldung regeln; § 1 Abs 1 der Verordnung wiederholt den Satz für die Meldung
   nach § 3. `meldung` gibt für diese Diagnosen trotzdem `offen`. Kleinste Reparatur: Grenze in `meldung` auf den
   31. 7. 2016 (§ 5 Abs 1) setzen, `vor_inkraft_offen` auf 30./31. 7. 2016 umstellen.

6. **AIDS-Frage zum dritten Verstoß** (`Fragen/Seuchen.lean` Z. 103): „Ja“ gilt nur, wenn beim dritten Verstoß beide
   früheren Bestrafungen innerhalb der letzten drei Jahre liegen; die Frage sagt nur, dass sie zueinander innerhalb von
   drei Jahren liegen. Reparatur: diese Bedingung in die Antwort schreiben.

### Klasse 3 (kleinere Punkte)

7. **Jahresfrist CHlG:** 1. 7. 2016 ist nach § 32 Abs 2 AVG, § 902 Abs 2 ABGB und Art 4 Abs 2 EuFrÜb gleichermaßen der
   letzte Tag; die Gegenlesart, die zu `offen` führt, nennt der Kopf nicht. Reparatur: `ja` bis 1. 7. 2016 oder die
   Gegenlesart ausschreiben.
8. **Verzeichnisname:** Das RIS kürzt das Gesetz „CHlG“ (Langtitel, Stand-Datei); das Verzeichnis und der Namensraum
   heißen `ConHG`. Reparatur: in `CHlG` umbenennen und die erzeugten Dateien neu bauen. `AIDSG`, `TBG`, `GeschlKG` passen.
9. **Webseite:** `site/build.py` hat keinen Eintrag `Seuchen` in `FRAGEN_GRUPPE` und keine der neuen Verzeichnisse in
   `THEMA_GESETZ`.
10. **Militärfrage:** § 7 GeschlKG gilt nur für Geschlechtskranke und ansteckungsverdächtige Personen; die Frage sollte
    das voraussetzen („Ich bin mit einer Geschlechtskrankheit entlassen worden“).

## Eigene Antworten vor dem Vergleich

Aus Gesetzestext, Fragen und Signaturen. Die Antworten stehen im selben Kommentar wie die Fragen, sie waren also nicht
ganz verdeckt.

| Fall | eigene Antwort | Modell |
|---|---|---|
| Contergan: Zuwendung, kein deutscher Anspruch | Anspruch nach § 1, keine Mindest-Minderung | Fund 1 |
| Antrag 30. 6. / 1. 7. / 2. 7. 2016 | ab 1. 7. 2015 / ab 1. 7. 2015 / ab 1. 8. 2016 | ja / offen (Fund 7) / ja |
| Tod 14. 2. 2030; 29. 2. 2028 | 28. 2. 2030; 29. 2. 2028 | gleich |
| TBG: Verdacht in Behandlung; Erregernachweis | Meldung nach § 11 Abs 1, nicht § 3; meldepflichtig | gleich |
| MeldeV: Diagnose 10. 6. 2026, Meldung 13. / 15. / 16. 6. | ja / ja nach Art 5 / nein | ja / offen (Fund 4) / nein |
| HIV ohne AIDS; angestellter Spitalsarzt | keine Meldung; der ärztliche Leiter | gleich |
| AIDS-Untersuchung 1. 3. 2027, am 1. / 2. 6. | ja / nein | gleich |
| § 4 GeschlKG: Entziehen; nur Befürchtung offen | Pflicht; offen | gleich |
| § 7: Entlassung 1. 10. 2026, Nachweis 15. / 16. 10. | ja / nein | gleich |
| § 10: unversichert mittellos; mitversichert | Fürsorgeverband; Versicherung (anzeigepflichtige Krankheit) | gleich |
| § 12: höchster Arrest | sechs Wochen | Fund 2 |

## Prüfblatt und Rechtsprechung

Drei als „ohne Wirkung“ geführte Abschnitte nachgelesen:

* AIDSG §§ 5 bis 8: für die modellierten Ergebnisse ohne Wirkung, richtig.
* CHlG §§ 4, 6, 7: richtig; die Beschwerdefrist von sechs Wochen (§ 4) ist eine eigene, im Kopf genannte Regel.
* TBG §§ 22 bis 28: ohne Wirkung auf die modellierten Ergebnisse. §§ 25 und 28 Abs 3 enthalten aber rechenbare Regeln
  (Röntgenbefund nicht älter als zwei Monate, Impfzeugnis fünf Jahre, Besuchsverbot bei Ansteckungsgefahr).

Wiederholte Abfragen: „CHlG §1“ beim BVwG in den Entscheidungstexten ergibt denselben einen Treffer (W132 2113086-1);
„AIDS-G §2“ in den Rechtssätzen der Justiz ergibt keinen Treffer.

## In Ordnung

`meldepflichtig` (§ 3 TBG), `behandlerMeldet`, die Wiedergabe von VfGH G 380/2020 über den OGH, `meldepflichtig`,
`meldeberechtigtePflicht` und `gewerblichVerboten` (AIDS-G), die Beträge und Schwellen des § 9 AIDS-G, `meldepflicht`
(§ 4 GeschlKG), `kostentraeger`, `letzterLeistungstag`, der Beginn bei späterem Antrag.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Die Minderung steht nicht mehr als Voraussetzung da; die Antwort nennt sie nur als Maß der Höhe (§ 2). |
| 2 | `Strafrahmen.arrestWochen` = 6 in beiden Fällen (§ 12 Abs 1 VStG, `NOR40024043`, nachgelesen); Kopf und Satz angepasst. |
| 3 | Behauptete Spannung gestrichen, 14 Os 106/23d neu wiedergegeben, PR-Text angepasst. |
| 4 | Die vier Fristen rechnen mit `Regel.art5` (Lesart, VwGH 95/18/0786 im Kopf genannt); Sätze und Frage nachgezogen. |
| 5 | `meldung` rechnet ab Diagnosen vom 31. Juli 2016 (§ 5 Abs 1 TBG); Grenze 30./31. Juli als Satz. |
| 6 | Bedingung in der Antwort ergänzt. |
| 7 | Antrag bis 1. Juli 2016 ist rechtzeitig; der offene Ausgang ist entfallen. |
| 8 | Verzeichnis und Namensraum heißen `CHlG`. |
| 9 | `FRAGEN_GRUPPE` und `THEMA_GESETZ` in `site/build.py` ergänzt. |
| 10 | Frage setzt die Geschlechtskrankheit voraus. |
