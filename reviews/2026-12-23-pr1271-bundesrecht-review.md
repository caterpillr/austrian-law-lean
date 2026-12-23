# Review PR #1271, Teil B: GebAG, K-SVFG, Volksanwaltschaftsgesetz, Nachtschwerarbeitsgesetz

Zweiter Leser. RIS-Abfragen am 23. 12. 2026. Nichts geändert, nichts gebaut.

**Zahl je Klasse:** K1: 1, K2: 7, K3: 4, K4: 5.

## Befunde

### K1: falsches Rechtsergebnis

**K1-1. GebAG: § 67 (Postlauf) fehlt, rechtzeitige Anträge gelten als verspätet.**
Fundstellen: `GebAG/Frist.lean:60-61` (Annahme 3), `:112` (`rechtzeitig`) samt `rechtzeitigNach` und den Sätzen dazu; `Fragen/Zeugengebuehr.lean:55-56` (»am 22. Dezember ist es zu spät«); `Faelle/Zeugenladung.lean:30, 94` (`variante_zu_spaet`); `site/befunde.md:591` (»scharfe Frist«).

§ 67 GebAG (NOR12030153): „Fristen § 67. In die in diesem Bundesgesetz genannten Fristen sind die Tage des Postlaufs nicht einzurechnen, soweit sich dies nicht schon aus anderen Vorschriften ergibt.“

Das Modul sagt, der Postlauf sei nicht modelliert, weil die Frist materiell-rechtlich sei, und lässt nur das Einlangen zählen. Das GebAG ordnet für seine Fristen ausdrücklich das Gegenteil an. Beispiel: Vernehmung 7. 12. 2026, Antrag am 21. 12. zur Post, Einlangen 23. 12.: richtig rechtzeitig, das Modell sagt `nein`.

Vorschlag: Eingabe `aufgegeben` wie bei `empfehlungRechtzeitig`; rechtzeitig, wenn Aufgabe oder Einlangen innerhalb der Frist liegt; § 67 im Kopf zitieren; Antwort, Fall und Befund anpassen (»Antrag, der erst am 22. 12. aufgegeben oder überreicht wird«).

### K2: unehrlicher Typ, falsche Aussage, Widerspruch

**K2-1. VolksAG: falsche Aussage zur früheren Fassung.** `VolksAG/Kommissionen.lean:58, 62-63`: »§ 12 Abs 1 Satz 4 und § 1 Abs 2 Z 6 gab es noch nicht in der heutigen Form« und »der Kollegialbeschluss steht seit der Novelle ausdrücklich im Gesetz (§ 1 Abs 2 Z 6)«. § 1 Abs 2 Z 6 stand in der Fassung zum 26. 6. 2019 (NOR40135045, seit 2012) wortgleich. Neu 2021 ist nur § 12 Abs 1 Satz 4. Vorschlag: § 1 Abs 2 Z 6 aus beiden Sätzen streichen.

**K2-2. VolksAG: kein Geltungsbeginn der Einstimmigkeit.** `VolksAG/Kollegium.lean:105-107` (`beschluss … einstimmig`). Die Möglichkeit, Einstimmigkeit vorzusehen, steht erst seit 12. 6. 2026 im Gesetz (BGBl. I Nr. 41/2026, § 23 Abs 8). Heute: „In der Geschäftsordnung oder in der Geschäftsverteilung kann vorgesehen werden, dass die Beschlüsse in bestimmten der kollegialen Beschlussfassung unterliegenden Angelegenheiten der Einstimmigkeit bedürfen oder dass bestimmte Angelegenheiten der kollegialen Beschlussfassung vorbehalten werden.“ Fassung 2019: „Durch die Geschäftsordnung oder die Geschäftsverteilung können weitere Angelegenheiten der kollegialen Beschlussfassung vorbehalten werden.“ Die Funktion antwortet ohne Datum für jeden Tag. Ebenso bestehen Kommissionen und Menschenrechtsbeirat (§§ 12 bis 16) erst seit 1. 7. 2012. Vorschlag: Stichtag als Eingabe (davor `einstimmig` unbeachtet oder offen) und in beiden Köpfen den Geltungsbeginn nennen.

**K2-3. K-SVFG: kein Geltungsbeginn.** `KSVFG/Anspruch.lean:199, 235, 245` (`entfaelltAbs8`, `maengel`, `anspruch`), `:110` (»die Aussagen gelten für Kalenderjahre ab 2014 (Annahme)«); `KSVFG/Zuschuss.lean:89, 99`. § 30 Abs 8: „§ 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 15/2015 tritt mit 1. Jänner 2014 in Kraft und gilt für die Kalenderjahre ab 2014.“ Die Funktionen nehmen jedes Kalenderjahr und können für 2010 `true` liefern. `betrag` hat keinen Jahresparameter, 1 896 Euro gelten erst ab 2018 (steht nur im Text). Vorschlag: `none` bzw. offen vor 2014; Zuschuss vor 2018 `none`.

**K2-4. K-SVFG: festes `nein` auf unbelegter Annahme.** `KSVFG/Anspruch.lean:104, 447-452` (`antragFristgerecht`, mit ihm `rueckwirkungAbs2`). § 19 Abs 2 Satz 2 verlangt den Antrag »innerhalb von sechs Monaten nach rechtskräftiger Feststellung der Pflichtversicherung«. Dass die Frist materiell-rechtlich ist, sagt der Text nicht, und das Modul nennt keine Entscheidung. Nach § 20 Abs 1 ist auf das Verfahren das AVG anzuwenden; ist die Frist verfahrensrechtlich, zählt der Postlauf nicht (§ 33 Abs 3 AVG), der nirgends vorkommt. Vorschlag: Eingabe `aufgegeben`; rechtzeitig aufgegeben, spät eingelangt → `offen` (so wie im VolksAG-Modul).

**K2-5. NSchG: Befundseite behauptet zu viel.** `site/befunde.md:594`: »der Anspruch auf Sonderruhegeld wird mit höherem Alter und mehr Beitragsmonaten nie schlechter«. Das gilt nur für Art. X Abs. 1. Nach Abs 4 Z 2 und Z 4 gebührt ab 60 (55) bzw. 65 (60) unter den dortigen Voraussetzungen „anstelle des Sonderruhegeldes“ die (vorzeitige) Alterspension. Der Satz im Modul sagt »ohne Abs 4«, die Seite nicht. Vorschlag: »nach Art. X Abs. 1 (ohne den Wechsel in die Alterspension nach Abs 4)«.

**K2-6. NSchG: Lesart zu Art. XIII Abs 12 widerspricht der Verordnung.** `NSchG/Monat.lean:297-313` (`abs5Gesperrt`). Das Modul liest die gesperrten Kalenderjahre als »das Jahr, für das der Satz geändert würde«. Gesperrt sind 2020 bis 2025; BGBl. II Nr. 373/2019 (Dezember 2019) setzt den Satz aber gerade ab Jänner 2020 fest. Nach der Lesart des Modells wäre die Verordnung, deren Satz das Modul als geltend führt, unzulässig. Zum Jahr der Erlassung passt sie (ebenso BGBl. II Nr. 348/2012 für 2013 und Nr. 444/2015 für 2016). Vorschlag: auf das Jahr der Erlassung lesen oder beide Lesarten offen führen.

**K2-7. NSchG: falsche Ausgangslage bei Art. XI Abs 5 Satz 2.** `NSchG/Monat.lean:86-90` (auch im PR-Text): es wird nach der Änderung »von 2 vH auf 3,8 vH« gefragt und gesagt, frühere Sätze seien nicht gelesen. Vor 2020 galten 3,7 vH (BGBl. II Nr. 348/2012, ab Jänner 2013) und 3,4 vH (BGBl. II Nr. 444/2015, ab Jänner 2016); die Änderung 2019 ging also von 3,4 auf 3,8. Art. XI Abs 5 Satz 2: „Änderungen dieses Hundertsatzes um weniger als fünf Prozentpunkte bleiben hiebei außer Betracht.“ (wortgleich in der Fassung zum 1. 1. 2000). Die Schritte dazwischen (3,7 auf 3,4 auf 3,8) liegen weit unter fünf Punkten: Die wörtliche Lesart passt nicht zur Praxis. `aenderungBeachtlich` (`:318`) nimmt nur ganze Punkte und kann die tatsächlichen Sätze nicht ausdrücken. Vorschlag: die drei Sätze mit Fundstelle führen, den Widerspruch als Spannung ausweisen, `aenderungBeachtlich` in Zehntelpunkten oder streichen.

### K3: fehlende Prüfung

**K3-1. K-SVFG § 23 Abs 7 (Verjährung) fehlt**, auch unter »Nicht modelliert« (`KSVFG/Zuschuss.lean:67 ff.`): „Der Rückforderungsanspruch verjährt innerhalb von fünf Jahren ab dessen Feststellung durch den Fonds. Die Verjährung ist gehemmt, solange ein Verfahren vor dem Bundesverwaltungsgericht oder den Gerichtshöfen des öffentlichen Rechtes über das Bestehen der Rückzahlungsverpflichtung anhängig ist.“ Vorschlag: modellieren (mit Hemmung) oder als fehlend nennen.

**K3-2. NSchG: Altersgrenze der Frau ohne Datum.** `NSchG/Sonderruhegeld.lean:75, 120-126, 143`. Ob die Anhebung nach dem BVG über unterschiedliche Altersgrenzen (BGBl. Nr. 832/1992) das Sonderruhegeld erfasst, ist als nicht geprüft ausgewiesen; `anspruch` sagt trotzdem für jeden Zeitpunkt, auch nach dem Außerkrafttreten der §§ 1 und 3 mit Ende 2033, fest 52. Das BVG hebt in § 2 (2019 bis 2028) die Grenze der vorzeitigen Alterspension an. Vorschlag: prüfen und begründen, sonst für die Frau ab 2019 offen.

**K3-3. NSchG: Frage zum Beitrag ohne Beitragsmonat.** `Fragen/Nachtschwerarbeit.lean:58-68`: die Antwort »Nein, 152 Euro« gilt erst für Beitragszeiträume ab Jänner 2020; die Frage nennt keinen. Vorschlag: »für Juni 2026« in die Frage.

**K3-4. VolksAG: Stichentscheid der Stellvertretung als feste Antwort.** `VolksAG/Kommissionen.lean` (Kopf, »Nicht modelliert«, letzter Punkt). § 16 Abs 1 Satz 2: „Bei Stimmengleichheit entscheidet die oder der Vorsitzende.“ Das Modell lässt bei dessen Abwesenheit die Stellvertretung entscheiden, ohne offenes Ergebnis. Vorschlag: bei Gleichstand ohne Vorsitz `offen`.

### K4: Text

1. `GebAG/Zeuge.lean:197-201` (`stufeAm`): Für die Euro-Beträge 2002 stellt Art 96 Z 19 BGBl. I Nr. 98/2001 auf Tätigkeiten ab, die nach dem 31. Dezember 2001 beendet werden; die Funktion nimmt auch hier den Beginn (2001 begonnen, 2002 beendet: `none`). Für 2007 und 2024 ist der Beginn richtig. Im Docstring nennen.
2. `GebAG/Zeuge.lean:79`: »beim OGH: ein Rechtssatz des LG St. Pölten«. Das ist ein Landesgericht; »in der Justiz-Datenbank«.
3. `GebAG/Zeuge.lean:122-130`: »Nicht modelliert« nennt weder § 20 Abs 1 bis 2 noch §§ 21, 22 (Beschwerde an das Bundesverwaltungsgericht) und 23a (Ermittlungsverfahren der Staatsanwaltschaft).
4. `VolksAG/Kommissionen.lean:159`: »Die vier Gründe des § 12 Abs 4«; das Gesetz hat drei Ziffern (die vier sind Z 2 und die drei Fälle der Z 3; dazu der Wunsch nach Z 1).
5. `VolksAG/Kommissionen.lean:58-72`: VwGH Ro 2018/03/0009 hat einen Beschluss des Bundesverwaltungsgerichts zum Rechtsschutz aufgehoben. Die Sätze zur Bindung an die Gründe sind tragende Begründung, keine Entscheidung über die Rechtmäßigkeit einer Abberufung; so bezeichnen.

## Frage 1: Tabellen je Gesetz

### GebAG

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 2 bis 4 | `anspruch`, `ausschlussFeststehend`, `fallDesAbs4` | Zeuge: vernommen oder ohne Verschulden nicht vernommen; Ausschlüsse | passt, Schweigen offen |
| § 9, § 12 | `fahrtkosten`, `andereMittelErlaubt`, `kilometergeldBeiVoraussetzungen`, `fahrpreis` | Massenbeförderungsmittel, sonst Kilometergeld | passt, Spanne bei offener Z 1 |
| §§ 13, 14 | `verpflegung`, `…Gebuehrt` | Antritt vor 7 bzw. 11, Ende nach 14 bzw. 19 Uhr | passt; Zwang zum auswärtigen Essen ist ausgewiesene Annahme |
| § 15 | `nachtzeit`, `unvermeidlich`, `nachtBetrag`, `nachtigung` | bis zum Dreifachen bei Bescheinigung | passt |
| § 16 | `auslandGrenze`, `auslandBetrag` | höhere Beträge bei Beweis und Bescheinigung | passt |
| §§ 17, 18 | `begonneneStunden`, `zeit` | begonnene Stunde; Höchstzahl; selbständig/unselbständig | passt |
| Zuschlags-VO, § 20 Abs 3, § 64 | `grundbetrag`, `betrag`, `stufeAm`, `aufgewertet`, `runde10` | 17 vH (BGBl. II Nr. 134/2007), 45 vH (Nr. 430/2023) | passt; K4-1 |
| § 19 Abs 1 | `fristTage`, `ende`, `rechtzeitig`, `rechtzeitigNach` | 14 Tage, § 16 vier Wochen, bei sonstigem Verlust | Fristlänge und Enden richtig; **K1-1** |

### K-SVFG

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 17 Abs 1 bis 6, 9 | `untergrenze…`, `obergrenze`, `anrechenbar`, `maengel`, `anspruch` | 12-faches bzw. 65-faches der Geringfügigkeit, je Kind das 6-fache | passt; K2-3 |
| § 17 Abs 7, 8 | `durchschnittErreicht`, `durchrechnungErfuellt`, `entfaelltAbs8` | Durchrechnung, Entfall | passt als Lesart; K2-3 |
| § 19 Abs 1, 2 | `rueckwirkungNachAbs1`, `antragFristgerecht`, `rueckwirkungAbs2` | vier Jahre; sechs Monate | **K2-4** |
| § 18, VO 372/2017 | `jahresbetrag`, `aliquot`, `betrag`, `verteile` | 1 896 Euro, höchstens die Beiträge | passt; K2-3 |
| § 22a Abs 6 | `zuschussMonate` | kein Anspruch für volle Ruhensmonate | passt |
| § 23 Abs 1 | `rueckzahlung…` | nur im Ausmaß der Über- bzw. Unterschreitung | passt; **K3-1** |

### VolksAG

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 1 Abs 1, 2 | `mitgliederzahl`, `beschluss` | Anwesenheit aller, Mehrheit, keine Enthaltung | passt; K2-2 |
| § 6 | `empfehlungsfristEnde`, `empfehlungRechtzeitig` | acht Wochen | passt |
| § 12 Abs 1, 4 | `mindestzahlErfuellt`, `abberufung`, `abberufungNurWortlaut` | »kann« abberufen; Formalia | vertretbar, beide Lesarten; K2-1, K4-4, K4-5 |
| § 15 Abs 3, 4 | `gebundeneVorschlaege`, `weitereMitglieder`, `ersatzmitglieder`, `personen` | 30 bzw. 34 Personen, 14 Vorschläge | passt |
| § 16 Abs 1 | `beirat_beschlussfaehig`, `angenommen`, `mehrheit` | Vorsitz und sieben weitere | passt; K3-4 |

### NSchG

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| Art. VII | `nachtarbeit`, `kuehlraum…`, `laerm…`, `atemschutzZ6`, `schwereArbeitZ10`, `nachtschwerarbeit`, `feuerwehrNachtschwerarbeit` | sechs Stunden zwischen 22 und 6 Uhr und Belastung | passt, Minutengrenzen richtig |
| Art. XI Abs 6 | `nachtschwerarbeitsmonat…` | sechs Arbeitstage; 12/18/36 | passt, Lesarten offen; ab 1. 1. 2013 nur im Kopf |
| Art. XI Abs 3, VO 373/2019 | `satzGesetz`, `satzVerordnung2020`, `beitrag…` | 2 vH; 3,8 vH ab Jänner 2020 | passt |
| Art. XI Abs 5, XIII Abs 12 | `abs5Gesperrt`, `aenderungBeachtlich` | fünf Prozentpunkte; Sperrjahre | **K2-6, K2-7** |
| Art. XI (Ersatz) | `ersatzHundertstelCent` | höchstens 110 vH | passt |
| Art. X Abs 1 | `mindestalter` … `anspruch` | 57/52; 180 von 360 oder 240; keine Erwerbstätigkeit | passt; K3-2 |
| Art. XII Abs 3 | `leistungssache` | keine Vorfrageentscheidung | passt |

## Antworten zu den Fragen 2 bis 6

**2. GebAG.** Zuschläge gelten auf alle hier verwendeten Zeugenbeträge (die Ausnahme von 2007 betrifft nur § 51, die von 2023 keine Zeugen), ab Tätigkeiten, die ab 1. 7. 2007 bzw. 1. 1. 2024 begonnen wurden; Rundung auf volle 10 Cent stimmt. Reise, Nächtigung, Zeitversäumnis stimmen. Frist: Beginn und freie Tage richtig, Wahrung falsch (K1-1). Zum Verwaltungsverfahren nur der Verweis auf § 26 VwGVG. Rechtsprechung: in Justiz zu § 19 nichts, zu § 22 nur ein für Zeugen unerheblicher Disziplinar-Rechtssatz; BVwG und VwGH unter »Postlauf« nichts. Ein Rechtsmittelausschluss trifft Zeugen nicht (§ 22: Beschwerde an das BVwG); die Judikatur von OLG und OGH dazu betrifft Sachverständige.

**3. K-SVFG.** Grenzbeträge 2026 richtig (6 613,20; 35 821,50; 3 306,60; 39 128,10; Geringfügigkeit 551,10 wie 2025). Nach BGBl. II Nr. 372/2017 keine neuere Verordnung gefunden (BGBl-Suche: 484/2004, 488/2008, 473/2009, 448/2011, 446/2012, 372/2017). Ruhen und Rückzahlung passen, Verjährung fehlt (K3-1).

**4. VolksAG.** §§ 1, 6, 12, 15, 16 und Art 148a, 148c, 148h B-VG richtig zitiert. Ro 2018/03/0009: zur Fassung vor BGBl. I Nr. 56/2021; die Bindung an die Gründe ruht auf dem unveränderten § 12 Abs 4 und OPCAT und trägt inhaltlich weiter, der Teil zum Rechtsschutz ist durch § 12 Abs 1 Satz 4 überholt. Die Behandlung mit zwei Funktionen ist vertretbar.

**5. NSchG.** Art. VII, Monat und Sonderruhegeld nach Abs 1 passen; Beitrag: K2-6, K2-7. Übergangsmonate nach Art. XIII sind als Eingabe ausgewiesen. Andere Module (AlVG, BUAG, ASchG) verwenden das Sonderruhegeld bzw. Art. VII nur als Eingabe oder Verweis; die Schwerarbeitspension im APG ist ein anderer Tatbestand. Keine widersprüchliche Doppelbeantwortung gefunden. Art. VIII Abs 2 lit. b: Der Hinweis, § 33 Abs 1 ASVG kenne keine Frist von drei Tagen, trifft auf die geltende Fassung zu.

**6. Grenzen von Hand.** GebAG: 7. 12. → 21. 12.; 11. 12. → 28. 12.; 20. 3. 2026 → offen 3. bis 7. 4.; 10. 12. → offen 24. bis 28. 12.; mit § 16 7. 12. → 4. 1. 2027. K-SVFG: 15. 3. 2027 → 15. 9. VolksAG: 13. 10. → 8. 12. Beträge: 82,40; 30,40; 1 422; 500; 152 und 121,60 Euro. Alle richtig.

## A bis E

- **A. Übergangsrecht:** Lücken in K2-2, K2-3, K3-2; GebAG liefert vor 2002 `none`.
- **B.** Die Befunde des Nacharbeits-Reviews vom 22. 12. sind, soweit stichprobenweise geprüft (§ 16 Nächtigung, Frist bei § 16, Postlauf § 6 VAG, Arbeitsunterbrechung, Vorfrage), im Code behoben. Keine störenden gleichnamigen Sätze.
- **C.** VwGH Ro 2024/16/0023 (Beteiligtengebühr nach § 26 VwGVG), Ra 2019/16/0081, 2007/17/0124, 2010/17/0097: Zitate stimmen; § 67 wurde dabei nicht bedacht. Ro 2018/03/0009: siehe K4-5.
- **D.** Alle vier Gesetze haben eine Gesetzesseite und sind in der Liste eingetragen. Keine lokalen Pfade, keine Namen von Privatpersonen gesehen. CORRECTIONS.md: nichts zu erfassen (alles neu). Antworten und Befundtexte: K1-1, K2-5, K3-3.
- **E.** `stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0 Fehler. `zitate.py --offline` (geänderte Dateien): OK, Dateien ohne zwischengespeicherten Text aber nicht geprüft. `zitate_gate.py`: unter Bestand. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße, 2 allgemeine Warnungen (EO, KMG, nicht aus diesem Teil).

## Nicht geprüft

- Kein Build, keine Beweise nachgerechnet, keine Mutation, kein Gate.
- Vom VwGH-Bestand zu § 19 GebAG nur die genannten Entscheidungen; die Suche ist eine Stichprobe.
- Fassungen des GebAG vor 2002 und die Zuschlagsverordnungen vor 2007 nicht im Einzelnen.
- Art. VII NSchG in Fassungen vor 2013; Übergangsbestimmungen des Art. XIII nicht Satz für Satz.
- Graphen, Karte und der andere Teil des PRs.
