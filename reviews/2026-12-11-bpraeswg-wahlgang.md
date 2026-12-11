# Semantisches Review vom 11. Dezember 2026: Bundespräsidentenwahlgesetz 1971 (Wahlvorschlag, Mehrheit, engere Wahl, Anfechtung)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitte 3 und 4) und `PAKET.md`. Gegenstand ist der erste Stand des Beitrags: die Module `BPraesWG/Wahlvorschlag.lean` und `BPraesWG/Ergebnis.lean`, `Fragen/Bundespraesidentenwahl.lean`, `Faelle/Bundespraesidentenwahl.lean` (damals Fall 7.15) und die Integration (`stand.json`, `AustrianLawLean.lean`, `site/befunde.md`, `site/module.md`, `site/build.py`). Der Reviewer hat keine Datei außer diesem Bericht verändert.

## Gesamturteil: übernehmen mit Korrekturen

Der **Rechenkern ist richtig.** Jede Schwelle des Gesetzes ist richtig übersetzt und fast überall beidseitig abgesichert: 35. Lebensjahr am Wahltag (`altersgrenze_35`, 14. 5. 1993 ja, 15. 5. 1993 nein), Wiederwahl (`wiederwahl_grenze`), 37. Tag bis 17 Uhr (`rechtzeitig_grenze`, 17:00 ja, 17:01 nein, 36. Tag nein; die Einbeziehung von 17:00 ist als Lesart gekennzeichnet), 6 000 Unterstützungserklärungen (`unterstuetzungen_grenze`), 3 600 Euro (`rueckerstattung_faelle`), 42 bis 70 Tage (`verschiebung_grenzen`, für jeden alten Termin), „mehr als die Hälfte“ als `gueltige < 2 * stimmen` (`mehrheit_grenze`, gerade und ungerade Gesamtzahl), „übersteigt“ als `nein < ja` (`abstimmung_grenze`), vierter und fünfter Sonntag (`zweiter_wahlgang_sonntag` allgemein, Beispiele Sonntag/Montag), eine Woche (`vfgh_wi12_2016`, 8. 6. ja, 9. 6. nein). `hoechstens_einer_gewaehlt` ist ein echter, allgemeiner Satz über Listen; `wiederholen_genau_bei_gleichstand` und `abstimmung_wie_mehrheit` sind echte Äquivalenzsätze zwischen § 17 Satz 1, Satz 2 und § 20 Abs 3. Die Zählregel `platz` für § 18 (mehr/gleich viele) stimmt für alle Konstellationen, die ich durchgerechnet habe (drei Gleiche an der Spitze, einer vorne und zwei Gleiche dahinter, zwei Kandidaten). Alle Wochentage stimmen. Alle wörtlichen Zitate aus Gesetzen und Rechtssätzen stimmen mit den RIS-Texten überein. Keine Namen von Privatpersonen. Alle Antworten der Fragen beginnen mit „Nein“ und verwenden die Fachbegriffe des Gesetzes.

Die Mängel liegen bei der **Anfechtungsfrist und der Rechtsprechung dazu**:

1. **Klasse 2:** Ob für die Rechtzeitigkeit der Anfechtung die Postaufgabe oder das Einlangen zählt, behandelt das Modell als offen und bietet die Postaufgabe als mögliche Lesart an. Das Gesetz entscheidet die Frage aber (§ 24 Abs 1 BPräsWG mit § 123 Abs 2 NRWO: „Die Tage des Postlaufes werden in die Frist eingerechnet“), und der VfGH hat sie 2022 ausdrücklich so entschieden (WI11/2022). Fall 7.15 lässt offen, was „ficht am 31. Mai an“ heißt.
2. **Klasse 3:** Der „Rechtsprechungssatz“ zu WI12/2016 behauptet, erst die Entscheidung lege fest, dass die Woche am gleichen Wochentag endet. Nach VfGH WI6/2016 (Rz 128) ist das „ausdrücklich geregelt“ (§ 125 Abs 2 ZPO über § 35 Abs 1 VfGG). Was WI12/2016 tatsächlich über das Gesetz hinaus sagt, steht in den beiden ausgelassenen Stellen des Zitats.
3. **Klasse 3:** Die Judikatur-Abfragen verwendeten die Normbezeichnung `BPräsWG 1971 §N`. Das RIS führt die Entscheidungen unter `BundespräsidentenwahlG 1971 §N`. Für § 21 gibt es 21 Treffer statt 0, darunter drei Entscheidungen aus 2022, die das Paket nicht kennt. Die beiden neuen `judikatur`-Einträge in `stand.json` überwachen deshalb nichts.
4. **Klasse 3:** `legitimiert` gibt dem Vertreter eines zu Unrecht nicht veröffentlichten Wahlvorschlags die volle Anfechtungsbefugnis. VfGH WI9/2022 schränkt sie auf die Überprüfung der Nichtzulassung ein.

Funde: Klasse 1: 0. Klasse 2: 1 (Fund 1). Klasse 3: 3 (Funde 2 bis 4). Klasse 4: 7 (Funde 5 bis 11).

## Werkzeuge und Quellen

* **Gespeicherte RIS-Texte** in `/root/leanmaxxing/fleet/state/work/bpraeswg-wahlgang/`: §§ 1, 4, 6 bis 11, 14, 17 bis 22, 24 BPräsWG (`p*.txt`), Art 60 B-VG (`bvg60.txt`), §§ 41, 42, 123 NRWO, die 16 Rechtssätze der Volltextsuche „Bundespräsidentenwahl“ (`jst.txt`) und die Norm-Abfragen `j*.txt`/`jj*.txt`. Ich habe jedes „…“-Zitat beider Module von Hand mit diesen Texten verglichen.
* **Zusätzliche RIS-Abfragen über `fleet/bin/ris_gate.py` (fünf Abfragen):** `"Zivilprozessordnung" § 126` (NOR40138482), `"Verfassungsgerichtshofgesetz 1953" § 35` (NOR40166292), `"Nationalrats-Wahlordnung 1992" § 122` (NOR40152586), `judikatur --suchworte "einwöchige Anfechtungsfrist Bundespräsidentenwahl" --gericht Vfgh` (2 Treffer), `judikatur "BundespräsidentenwahlG 1971 §21" --gericht Vfgh` (21 Treffer, die ersten 10 mit `--text`).
* **Volltext VfGH WI 6/2016** (Erkenntnis vom 1. 7. 2016, PDF von vfgh.gv.at, `VfGH_W_I_6-2016_Bundespraesidentenwahl.pdf`), Rz 4, 96 bis 98 und 123 bis 128 gelesen.
* **Wochentage** mit `date`: 14. 5. 2028 So; 25. 4. 2027 So; 23. 5. 2027 So; 26. 10. 2026 Mo; 29. 11. 2026 So; 3. 12. 2026 Do; 6. 12. 2026 So; 7. 12. 2026 Mo; 15. 3. 2034 Mi; 16. 3. 2034 Do; 19. 3. 2034 So; 20. 3. 2034 Mo; 23. 4. 2034 So; 2. 5. 2034 Di; 21. 5. 2034 So; 24. 5. 2034 Mi; 31. 5. 2034 Mi; 1. 6. 2016 Mi; 8. 6. 2016 Mi; 17. 10. 2022 Mo; 24. 10. 2022 Mo. 15. 3. bis 23. 4. 2034 sind 39 Tage (stimmt mit `vorschlagC`).
* **Lean:** nicht neu gebaut. Das Gate-Protokoll des Pakets (`gate1.log`) meldet den Bau aller vier Module, `check_sources`, `Axioms`, `test_ris` und `check_links` grün. Die Aussagen habe ich durch Lesen und Nachrechnen geprüft.

## Die Prüfaufträge im Einzelnen

### Wortlaut und Grenzen (Achse 1)

* **Art 60 Abs 2, 3, 5 B-VG, §§ 4, 6 BPräsWG, § 41 Abs 1 NRWO:** `waehlbar` verlangt die Staatsbürgerschaft am Stichtag, das 35. Lebensjahr am Wahltag (`vollendetAmAnfang`), keinen Ausschluss und die zulässige Wiederwahl. Die Grenze von 18 Jahren folgt allgemein aus der von 35 (`waehlbar_dann_achtzehn`). Richtig. Die Lesart zur Wiederwahl („nach einer Unterbrechung zählt neu“) ist gekennzeichnet.
* **§ 7 Abs 1 und 9, § 8 Abs 3:** Die Reihenfolge in `pruefen` (zuerst die absoluten Mängel Kostenbeitrag, Verspätung und fehlende Wählbarkeit, dann die verbesserungsfähigen Mängel Unterstützungserklärungen und Zustimmung) bildet § 8 Abs 3 Satz 1 und 3 und § 7 Abs 9 letzter Satz richtig ab. Jeder Ausgang kommt vor (`pruefung_ausgaenge`, `unterstuetzungen_grenze`). Treffen mehrere absolute Mängel zusammen, ist die Rechtsfolge dieselbe; das ist so ausgewiesen.
* **§ 8 Abs 3 mit § 123 Abs 1 NRWO:** `verbesserungsfristEnde = aufforderung + 3` ohne Verschiebung, durch VfGH WI-6/04 belegt (Zitat wörtlich). Fall 7.15 sichert die Grenze beidseitig ab (Sonntag rechtzeitig, Montag nicht). Dass der Tag der Aufforderung nicht mitzählt, ist als Lesart gekennzeichnet.
* **§ 8 Abs 4:** „mindestens sechs und höchstens zehn Wochen“ ergibt 42 bis 70 Tage, beide eingeschlossen, beidseitig für jeden Termin bewiesen. Richtig.
* **§ 17, § 18, § 20 Abs 2 und 3, Art 60 Abs 2 B-VG:** siehe Gesamturteil. `zweiterWahlgang` gibt für einen Montag +34 Tage (fünfter Sonntag) und für einen Samstag +29 Tage zurück (1 + 28; die Sonntage danach liegen bei +1, +8, +15, +22, +29). Richtig.
* **§ 21 Abs 2:** `anfechtungsfristEnde = verlautbarung + 7` und die Nichtverschiebung durch Wochenenden stimmen; das bestätigt auch VfGH WI11/2022 (Fund 1). Offen gelassen hat das Modell nur die Frage nach dem Postlauf, die das Gesetz entscheidet (Fund 1).

### Prosa gegen Lean (Achse 2)

* `hoechstens_einer_gewaehlt`, `zwei_wahlwerber_mehrheit`, `wiederholen_genau_bei_gleichstand`, `abstimmung_wie_mehrheit`, `zweiter_wahlgang_sonntag`, `verschiebung_grenzen`, `kostenbeitrag_nicht_verbesserungsfaehig`, `unterstuetzungen_verbesserungsfaehig`: Die Aussage in Worten deckt sich mit dem Lean-Satz, und die Quantoren stimmen.
* Fall 7.15: 1 500 000 + 2 × 1 050 000 = 3 600 000; 1 500 000 ist weniger als die Hälfte; die Termine stimmen (21. 5., 2. 5., 31. 5. 2034).
* `site/befunde.md`: Der neue Absatz sagt nicht mehr, als die Sätze beweisen. Einschränkung zu „sofort“ siehe Fund 6.

### Rechtsprechung

Wörtlich und richtig zugeordnet: WI-9/98 (VfSlg 15168), WI-15/92 (VfSlg 13071), WI5/2016, WI-6/04 (VfSlg 17192), WI-11/98 (VfSlg 15169), WI6/2016 (VfSlg 20071; „zur Gänze“, Art 3 1. ZPEMRK), WI12/2016 (Zitat wörtlich, aber gekürzt, siehe Fund 2). `kostenbeitrag_nicht_verbesserungsfaehig` ist zu Recht ein Rechtsprechungssatz („Ein derartiger Mangel ist nicht verbesserungsfähig“ steht in drei Rechtssätzen). Die Begründung dazu ist aber ungenau (Fund 5).

### Integration

`stand.json` enthält alle zitierten Normen mit den richtigen Dokumentnummern (§§ 1, 4, 6 bis 11, 17 bis 21, 24 BPräsWG, Art 60 B-VG, §§ 41, 123 NRWO). Die Judikatur-Einträge haben eine wirkungslose Normbezeichnung (Fund 3). Bei § 123 NRWO fehlt eine Datei (Fund 11). `site/build.py`: `BPraesWG` ist in `THEMA_GESETZ[7]` eingetragen und `"Bundespraesidentenwahl": 7` in `FRAGEN_GRUPPE`; sonst ist nichts geändert. `site/module.md`: drei Zeilen, die Satznamen existieren. Fall 7.15 ist nicht doppelt vergeben (bisher höchster Fall 7.14, `Faelle/ZugangZumAmt.lean`).

## Funde

### Klasse 2: Direkte sachliche Widersprüche

**Fund 1 (Klasse 2): Postlauf bei der Anfechtung ist durch Gesetz und VfGH entschieden, das Modell hält ihn für offen.**

* **Ort:** `AustrianLawLean/BPraesWG/Ergebnis.lean`, Z. 108 bis 110 („Nicht modelliert: Ob für die Rechtzeitigkeit der Anfechtung die Postaufgabe oder das Einlangen zählt …“), Z. 339 bis 342 (`anfechtungRechtzeitig`: „maßgeblicher Tag (Einlangen oder Postaufgabe, siehe ‚Nicht modelliert‘)“). Dazu `AustrianLawLean/Faelle/Bundespraesidentenwahl.lean`, Z. 99 bis 100 und 184 bis 191 („ficht am Mittwoch, 31. Mai 2034 an“) und Kopf von `Wahlvorschlag.lean` Z. 55 bis 58 (§ 123 NRWO nur mit Abs 1 zitiert).
* **Problem:** § 24 Abs 1 BPräsWG erklärt § 123 NRWO für anwendbar, und dessen Abs 2 rechnet den Postlauf in die Frist ein. Dann zählt das Einlangen beim VfGH. Der VfGH hat das für genau diese Frist entschieden. Das Modell nennt die Postaufgabe als mögliche Lesart, und der Fall lässt eine Anfechtung am letzten Tag ohne Angabe des Einlangens als rechtzeitig gelten. Gerade der Zusatz „zur Post gegeben“ im zitierten Rechtssatz WI12/2016 kann zum falschen Schluss verleiten, die Postaufgabe genüge.
* **Beleg:** § 123 Abs 2 NRWO (`NOR40137000`): „Die Tage des Postlaufes werden in die Frist eingerechnet.“ VfGH **WI11/2022, 14. 11. 2022** (`ECLI:AT:VFGH:2022:WI11.2022`), Rechtssatz: „Die Berechnung der Frist für die Einbringung einer Anfechtung der Wahl des Bundespräsidenten wird nicht im BPräsWG geregelt; das BPräsWG verweist in §24 Abs1 auf §123 NRWO. Nach dieser Bestimmung haben Samstage, Sonntage, gesetzliche Feiertage und der Karfreitag keinen Einfluss auf den Lauf sowie den Ablauf von Fristen (Abs1), zudem sind die Tage des Postlaufes gemäß §123 Abs2 NRWO in die Frist einzurechnen. […] Im vorliegenden Fall ist die einwöchige Anfechtungsfrist gem §21 Abs2 BPräsWG am Montag, 24.10.2022, abgelaufen (die Verlautbarung der Bundeswahlbehörde betreffend das Ergebnis der Wahl gemäß §21 Abs1 iVm §17 BPräsWG erfolgte am 17.10.2022). Obwohl das als Wahlanfechtung bezeichnete Anbringen bereits an diesem Tag zur Post gegeben wurde, ist die Frist damit nicht gewahrt, weil das Anbringen erst am Freitag, 28.10.2022, und damit verspätet beim VfGH einlangte.“
* **Gegenbeispiel:** Mit `massgeblich` = Tag der Postaufgabe hält `anfechtungRechtzeitig (tagNr 2022 10 17) (tagNr 2022 10 24)` die Anfechtung aus WI11/2022 für rechtzeitig (`true`). Der VfGH hat sie als verspätet zurückgewiesen.
* **Spannung (Hinweis):** § 35 Abs 2 VfGG (`NOR40166292`) sagt für das Verfahren vor dem VfGH das Gegenteil: „die Tage des Postlaufs werden in die Fristen nicht eingerechnet“. WI6/2016 (Rz 128) zieht für das Ende der Woche § 35 Abs 1 VfGG mit der ZPO heran, WI11/2022 für Postlauf und Wochenenden § 123 NRWO. Das ist ein Kandidat für `## Spannungen` (Wortlaut § 35 Abs 2 VfGG gegen WI11/2022; das Modell folgt WI11/2022).
* **Vorschlag:** Den Parameter in `einlangen` umbenennen und den Docstring auf § 123 Abs 2 NRWO und WI11/2022 stützen. Den Punkt in „Nicht modelliert“ streichen. § 123 Abs 2 NRWO in den Kopf aufnehmen und in `stand.json` die Notiz „nur Abs 1 zitiert“ anpassen. Einen Rechtsprechungssatz `vfgh_wi11_2022` anlegen: Ende am 24. 10. 2022, Einlangen am 24. 10. rechtzeitig, Einlangen am 28. 10. verspätet. Im Fall 7.15 „langt am 31. Mai 2034 beim VfGH ein“ schreiben.

### Klasse 3: Überzogene Behauptungen, fehlende oder falsch eingeordnete Rechtsprechung

**Fund 2 (Klasse 3): WI12/2016 ist für das Wochenende kein Rechtsprechungssatz; der eigentliche Inhalt fehlt.**

* **Ort:** `Ergebnis.lean`, Z. 63 bis 69 („dass die Woche am gleichen Wochentag der Folgewoche endet, legt erst die Entscheidung fest (Rechtsprechungssatz `vfgh_wi12_2016`)“), Z. 97 bis 98 (Befund), Z. 334 bis 352 (`anfechtungsfristEnde` „nach VfGH WI12/2016“, `vfgh_wi12_2016` als **Rechtsprechungssatz**).
* **Problem:** Wann eine Wochenfrist endet, regelt das Gesetz selbst. Der VfGH sagt das in WI6/2016 ausdrücklich, als Antwort auf den Einwand, § 21 Abs 2 sei insoweit unbestimmt. WI12/2016 rechnet nur nach. Nach `AGENTS.md` 3.2 gehört eine solche Entscheidung als Quelle in den Kopf und ist kein Rechtsprechungssatz. Was WI12/2016 über das Gesetz hinaus sagt, steht in den beiden mit „[…]“ ausgelassenen Stellen: Die Frist für die Anfechtung des **ersten** Wahlgangs beginnt erst mit der Verlautbarung des Gesamtergebnisses nach dem zweiten Wahlgang („(§17 iVm §21 BPräsWG)“), und daran ändert auch die Aufhebung des zweiten Wahlgangs durch WI6/2016 nichts („auch unter Bedachtnahme auf den Spruch des E v 01.07.2016, WI6/2016“). Laut Leitsatz ging es um die „Zurückweisung einer Anfechtung des ersten Wahlgangs“. Das Modell bildet das nicht ab und erwähnt es nicht.
* **Beleg:** VfGH WI 6/2016, Erkenntnis vom 1. 7. 2016, Rz 128: „Gemäß § 35 Abs. 1 VfGG ist – soweit im VfGG nicht anderes bestimmt ist – auf das Verfahren vor dem Verfassungsgerichtshof die ZPO sinngemäß anzuwenden. In § 125 Abs. 2 ZPO ist ausdrücklich geregelt, dass eine nach Wochen bestimmte Frist mit Ablauf desjenigen Tages der letzten Woche endet, welcher durch seine Benennung dem Tag entspricht, an welchem die Frist begonnen hat (vgl. im Übrigen auch die im Wesentlichen gleichlautenden Vorschriften der § 32 Abs. 2 AVG, § 902 ABGB und § 108 BAO).“ Rechtssatz WI6/2016: „§21 Abs2 BPräsWG ist somit hinsichtlich des Zeitpunktes, in dem die einwöchige Anfechtungsfrist endet, hinreichend determiniert.“ Rechtssatz WI12/2016 (ungekürzt): „Damit begann die einwöchige Anfechtungsfrist gemäß §21 Abs2 BPräsWG zu laufen (§17 iVm §21 BPräsWG); das Ende der Anfechtungsfrist fiel somit - auch unter Bedachtnahme auf den Spruch des E v 01.07.2016, WI6/2016 - für den ersten Wahlgang auf den 08.06.2016.“
* **Vorschlag:** `anfechtungsfristEnde` auf § 125 Abs 2 ZPO (über § 35 Abs 1 VfGG, nach WI6/2016 Rz 128) stützen. `vfgh_wi12_2016` als Anwendungsbeispiel ausweisen, nicht als Rechtsprechungssatz. Die Aussage „legt erst die Entscheidung fest“ streichen. Den Satz über den ersten Wahlgang als Rechtsprechung in den Kopf aufnehmen und die zugehörige Rechenregel in „Nicht modelliert“ nennen, oder modellieren: Die Frist für beide Wahlgänge beginnt mit der Verlautbarung nach § 21 Abs 1. Als Rechtsprechungssatz eignet sich stattdessen WI11/2022 (Fund 1).

**Fund 3 (Klasse 3): Judikatur-Abfragen mit falscher Normbezeichnung; unvollständige Rechtsprechung und wirkungslose Überwachung.**

* **Ort:** Kopf `Wahlvorschlag.lean`, Z. 62 bis 63, und `Ergebnis.lean`, Z. 59 bis 61 („Abgefragt: `ris.py judikatur "BPräsWG 1971 §17"` (ebenso §§ 10, 18, 21) beim VfGH ohne Treffer“). `stand.json`, `judikatur`: `{"norm": "BPräsWG 1971 §7", …}` und `{"norm": "BPräsWG 1971 §21", …}`.
* **Problem:** Das RIS führt die neueren Entscheidungen unter „BundespräsidentenwahlG 1971 §…“. „BPräsWG 1971 §7“ findet nur zwei Rechtssätze von 1974/75, „BPräsWG 1971 §21“ gar keinen. Die Volltextsuche „Bundespräsidentenwahl“ fand 16 Rechtssätze, die drei Entscheidungen zur Wahl 2022 aber nicht, weil sie von der „Wahl des Bundespräsidenten“ sprechen. „Ohne Treffer“ heißt hier also „mit falscher Bezeichnung gesucht“ (PAKET.md, „Nicht gefunden ist nicht gibt es nicht“). Weil `ris.py stand` die Einträge mit derselben Bezeichnung abfragt, meldet er auch künftige Entscheidungen zu § 21 nie.
* **Beleg:** `ris.py judikatur "BundespräsidentenwahlG 1971 §21" --gericht Vfgh` liefert „21 Treffer“, darunter **WI11/2022** (Fund 1), **WI9/2022** (Fund 4), **WI6/2022** (keine Legitimation bei Anfechtung im eigenen Namen ohne Wahlvorschlag), **WI14/2016, G1/2017** („Ausdrückliche und abschließende Regelung über die Anfechtungslegitimation in §21 Abs2 BPräsWG“), WI6/2016 vom 23. 9. 2016 (Parteien des Verfahrens), WI7/2016 ua, WI10/2016 ua, WI-12/98 (Verfahrenshilfe, einwöchige Frist versäumt). In `jj21.txt` steht dagegen: „0 Treffer für Norm 'BPräsWG 1971 §21'“.
* **Vorschlag:** In `stand.json` die Bezeichnungen auf `BundespräsidentenwahlG 1971 §7` und `BundespräsidentenwahlG 1971 §21` ändern (möglichst auch § 8 und § 17), dazu je eine `notiz` mit den verwendeten Entscheidungen. Die Köpfe korrigieren („abgefragt mit …, 21 Treffer zu § 21“) und WI11/2022, WI9/2022 und WI14/2016 aufnehmen.

**Fund 4 (Klasse 3): Die Legitimation des Vertreters eines nicht veröffentlichten Wahlvorschlags ist nach dem VfGH beschränkt.**

* **Ort:** `Ergebnis.lean`, Z. 354 bis 398 (`Anfechtender.vertreterZuUnrechtNichtVeroeffentlicht`, `legitimiert`, `anfechtung_legitimation`: „der Vertreter eines Vorschlags, der dem Gesetz entsprochen hätte, auch ohne Veröffentlichung schon“).
* **Problem:** `legitimiert .vertreterZuUnrechtNichtVeroeffentlicht = true` steht ohne Einschränkung da. Der Leser schließt daraus, dieser Vertreter könne die Wahl „wegen jeder behaupteten Rechtswidrigkeit“ anfechten wie der Vertreter eines veröffentlichten Vorschlags. Der VfGH beschränkt die Legitimation aber auf die Prüfung der Nichtzulassung.
* **Beleg:** VfGH **WI9/2022, 14. 11. 2022** (`ECLI:AT:VFGH:2022:WI9.2022`), Rechtssatz: „Die Anfechtungslegitimation des zustellungsbevollmächtigten Vertreters eines nicht veröffentlichten Wahlvorschlages betrifft lediglich die Überprüfung der Entscheidung, den Wahlvorschlag nicht zuzulassen und zu veröffentlichen.“
* **Vorschlag:** Den Docstring von `legitimiert` und `anfechtung_legitimation` um diese Einschränkung ergänzen und WI9/2022 zitieren. Besser wäre ein Ergebnistyp für den Umfang, etwa `Legitimation.voll | .nurNichtzulassung | .keine`, mit einem Satz, der für `.vertreterZuUnrechtNichtVeroeffentlicht` nie `.voll` liefert. Für `.sonstige` und `.wahlwerberSelbst` zusätzlich WI14/2016 („abschließende Regelung“) und WI6/2022 nennen.

### Klasse 4: Kleinere Unschärfen und Kennzeichnung

**Fund 5 (Klasse 4): Begründung des Rechtsprechungssatzes zum Kostenbeitrag ungenau, Anwendung zu vorsichtig gekennzeichnet.**

* **Ort:** `Wahlvorschlag.lean`, Z. 73 bis 75 („Das geht über den Wortlaut hinaus, der die Verbesserung nur für fehlende Unterstützungserklärungen und die fehlende Zustimmung anordnet und zum Kostenbeitrag schweigt“). `Ergebnis.lean`, Z. 387 bis 389 („Anwendung von WI-15/92 und WI-9/98: Ohne Kostenbeitrag und ohne Veröffentlichung fehlt die Legitimation“).
* **Problem:** Zum Kostenbeitrag schweigt der Wortlaut nicht. § 7 Abs 9 letzter Satz ordnet die Folge an („gilt der Wahlvorschlag als nicht eingebracht“), mit derselben Formel wie § 8 Abs 3 Satz 1 für verspätete Vorschläge. Über den Wortlaut hinaus geht nur der ausdrückliche Ausschluss jeder Verbesserung. Umgekehrt ist der vierte Teil von `anfechtung_legitimation` keine bloße Anwendung. WI-15/92, WI-9/98, WI-5/04 und WI5/2016 haben jeweils genau diese Anfechtung „mangels Legitimation“ zurückgewiesen, weil der Kostenbeitrag nicht erlegt war (Leitsätze).
* **Vorschlag:** Formulieren: „Der Wortlaut ordnet die Folge ohne Verbesserungsauftrag an; dass der Mangel nicht verbesserungsfähig ist, spricht erst der VfGH aus.“ Den vierten Teil von `anfechtung_legitimation` WI5/2016 und WI-5/04 zuschreiben und die Kennzeichnung „Anwendung“ streichen.

**Fund 6 (Klasse 4): „Nachzahlen: Nein“ und „sofort draußen“ ohne den Hinweis auf eine neue Vorlage innerhalb der Frist; § 42 Abs 1 NRWO fehlt in „Nicht modelliert“.**

* **Ort:** `Fragen/Bundespraesidentenwahl.lean`, Z. 37 bis 44 (`frage_kostenbeitrag_nachzahlen`). `Wahlvorschlag.lean`, Befund Z. 88 bis 91 („ist sofort draußen“). `site/befunde.md` („sofort als nicht eingebracht“).
* **Problem:** Ein Vorschlag ohne Kostenbeitrag „gilt als nicht eingebracht“. Bis zum 37. Tag vor dem Wahltag, 17 Uhr, hindert nach dem Wortlaut nichts daran, einen neuen Vorschlag mit Kostenbeitrag vorzulegen. § 7 Abs 1 erklärt außerdem § 42 Abs 1 NRWO für sinngemäß anwendbar, und der sieht bei offensichtlichen Mängeln die Wiedervorlage innerhalb der Frist vor. Ob das den Kostenbeitrag erfasst, ist offen. Die Antwort „Nein“ stimmt für den Verbesserungsauftrag des § 8 Abs 3 und für die Zeit nach Fristablauf. Die Frage nennt aber keinen Zeitpunkt.
* **Beleg:** § 42 Abs 1 NRWO (`NOR40250836`): „Fallen dem Landeswahlleiter an einem rechtzeitig vorgelegten Landeswahlvorschlag offensichtliche Mängel auf, so hat der Landeswahlleiter der wahlwerbenden Partei über ihr Verlangen die Möglichkeit zur Verbesserung einzuräumen, wobei die Wiedervorlage des verbesserten Landeswahlvorschlages gleichfalls innerhalb der für die Einbringung von Landeswahlvorschlägen vorgeschriebenen Frist erfolgen muß“.
* **Vorschlag:** Die Frage auf die Zeit nach Ablauf der Vorlagefrist stellen („Die Frist ist abgelaufen. Können wir …?“) oder die Antwort entsprechend einschränken. In „Nicht modelliert“ § 7 Abs 1 Satz 1 zweiter Halbsatz mit § 42 Abs 1 NRWO aufnehmen (Eingangsvermerk, Verbesserung offensichtlicher Mängel innerhalb der Frist, neue Vorlage).

**Fund 7 (Klasse 4): Briefwahl und Anordnung des zweiten Wahlgangs ohne Entscheidungsfunktion; die Frage stützt ihr „Nein“ auf eine Addition.**

* **Ort:** `Ergebnis.lean`, Z. 324 bis 330 (`briefwahl_nach_anordnung`: erster Teil `t + 8 < t + 9`). `Fragen/Bundespraesidentenwahl.lean`, Z. 57 bis 66 (`frage_termin_zweiter_wahlgang`).
* **Problem:** Der erste Teil von `briefwahl_nach_anordnung` ist reine Arithmetik und sagt nichts über das Gesetz; als solcher ist er nicht ausgewiesen (SKILL Achse 1, Punkt 6). Die Frage antwortet „Nein“ auf die Briefwahl am Tag nach dem ersten Wahlgang. Der Lean-Satz zeigt aber nur `tagNr 2027 4 25 + 9 = tagNr 2027 5 4`; keine Funktion des Modells entscheidet, ob eine Stimmabgabe an einem Tag zulässig ist. Damit fehlen für § 10 Abs 4 (9. Tag) und § 19 Abs 1 (8. Tag) auch die beidseitigen Grenzsätze (PAKET.md, Punkt 3).
* **Vorschlag:** `briefwahlZweiterWahlgangZulaessig (erster tag : Nat) : Bool := erster + 9 ≤ tag` mit Grenzsatz (8. Tag `false`, 9. Tag `true`) und analog `anordnungRechtzeitig` (8. Tag `true`, 9. Tag `false`). Die Frage auf die Funktion stützen und den trivialen Teil streichen.

**Fund 8 (Klasse 4): „Genau die Hälfte reicht nie“ nur an Beispielen gezeigt.**

* **Ort:** `Ergebnis.lean`, Befund Z. 90 („Genau die Hälfte der Stimmen reicht nie.“).
* **Problem:** Belegt ist das nur durch `mehrheit_grenze` (50 von 100) und den Gleichstand bei zwei Wahlwerbern (`zwei_wahlwerber_mehrheit`). Bei drei Wahlwerbern gibt es keinen allgemeinen Satz, obwohl der Beweis eine Zeile wäre.
* **Vorschlag:** `theorem haelfte_nie (s : Nat) : mehrheit s (2 * s) = false` (mit `simp [mehrheit]`) und im Befund nennen.

**Fund 9 (Klasse 4): Zwei Docstrings sagen mehr als ihr Satz.**

* **Ort:** `Ergebnis.lean`, Z. 224 bis 228 (`platz_grenze`: „bei 40, 30, 30 entscheidet das Los“ steht nicht im Satz, sondern in `platz_beispiele`). `Fragen/Bundespraesidentenwahl.lean`, Z. 27 bis 35 (`frage_5999_unterschriften`: Die Antwort sagt „erst wenn das fruchtlos bleibt, gilt der Vorschlag als nicht eingebracht“, der Satz zeigt nur den Fall `behoben = true`).
* **Vorschlag:** In `platz_grenze` den Teilsatz streichen oder `platz [40, 30, 30] 1 _ = .los` aufnehmen. In der Frage `entsprichtNachPruefung { musterVorschlag with unterstuetzungen := 5999 } false = false` als weiteren Teil ergänzen.

**Fund 10 (Klasse 4): `hoechstens_zwoelf_jahre` entfaltet nur die Definition.**

* **Ort:** `Wahlvorschlag.lean`, Z. 183 bis 190 und Befund Z. 96 bis 97.
* **Problem:** `6 * (n + 1) ≤ 12` folgt unmittelbar aus `n ≤ 1` in `wiederwahlZulaessig`. Der Satz ist richtig, aber kein Befund über das Gesetz, sondern über die Lesart. Der Befund sagt „Mit der Grenze für die Wiederwahl folgt …“ und kennzeichnet die Lesart; dass es nur eine Entfaltung ist, fehlt (SKILL Achse 1, Punkt 6).
* **Vorschlag:** Im Docstring „Ausgewiesen: entfaltet `wiederwahlZulaessig`“ ergänzen.

**Fund 11 (Klasse 4): Kleinigkeiten in `stand.json` und bei den Verweisen.**

* **Ort:** `stand.json`, Eintrag NRWO § 123 (`"dateien": ["AustrianLawLean/BPraesWG/Wahlvorschlag.lean"]`, `"notiz": "nur Abs 1 zitiert"`). `Ergebnis.lean`, Z. 158 bis 159 und 285 bis 287 (Verweise auf § 14 Abs 1 lit c und d und § 14 Abs 2 BPräsWG).
* **Problem:** `Ergebnis.lean` stützt `anfechtungsfristEnde` ebenfalls auf § 123 NRWO, die Datei fehlt im Eintrag. Nach Fund 1 wird auch Abs 2 gebraucht. § 14 BPräsWG trägt die Annahme „gültige Stimmen = Summe der Wahlwerbersummen“ bzw. „= Ja + Nein“, steht aber weder zitiert im Kopf noch in `stand.json`.
* **Vorschlag:** `Ergebnis.lean` beim Eintrag § 123 NRWO ergänzen und die Notiz anpassen. § 14 Abs 1 und 2 BPräsWG (`NOR40250966`) kurz im Kopf zitieren und in `stand.json` eintragen.

## Issue-Kandidaten

* Nach Fund 1: die Spannung zwischen § 35 Abs 2 VfGG und § 123 Abs 2 NRWO bei der Anfechtung der Bundespräsidentenwahl (das Modell folgt WI11/2022). Das ist kein offenes Issue, sondern ein Eintrag unter `## Spannungen`.
* Nach Fund 6: ob ein Wahlvorschlag ohne Kostenbeitrag vor Ablauf der Vorlagefrist durch Wiedervorlage oder neue Vorlage geheilt werden kann (§ 7 Abs 1 mit § 42 Abs 1 NRWO). Im RIS-Bestand des Pakets ist dazu keine Entscheidung zu finden; vor einem Issue mit der richtigen Normbezeichnung `BundespräsidentenwahlG 1971 §7` suchen.

## Erledigung

Jeder Fund wurde zuerst an der Quelle geprüft: WI11/2022, WI9/2022, WI6/2022 und WI14/2016 sind mit
`ris.py judikatur "BundespräsidentenwahlG 1971 §21" --gericht Vfgh --text` nachgelesen (21 Treffer), § 35 VfGG
(`NOR40166292`) mit `ris.py`.

| Fund | Erledigung |
|---|---|
| 1 | Übernommen. `anfechtungRechtzeitig` nimmt den Tag des Einlangens (§ 123 Abs 2 NRWO über § 24 Abs 1, VfGH WI11/2022); § 123 Abs 2 und § 24 Abs 1 stehen im Kopf von `Ergebnis.lean`. Neuer Rechtsprechungssatz `vfgh_wi11_2022` (Ende 24. 10. 2022, Einlangen 24. 10. rechtzeitig, 25. 10. und 28. 10. verspätet). Der Punkt in „Nicht modelliert“ ist gestrichen. Fall 7.15 sagt jetzt „langt … beim VfGH ein“ und hat eine Variante (Postaufgabe am 31. Mai, Einlangen am 2. Juni: verspätet). Die vorgeschlagene Spannung steht im Kopf (`## Spannungen`, Art: Höchstgericht) mit `rechtzeitigNachVfGGWortlaut` und `vfgg_wortlaut_anders`. |
| 2 | Übernommen, mit einer Abweichung. `vfgh_wi12_2016` ist jetzt eine Anwendung, nicht mehr Rechtsprechungssatz; die Aussage „legt erst die Entscheidung fest“ ist gestrichen, die ausgelassenen Stellen und die Frist je Wahlgang sind im Kopf genannt („Nicht modelliert“). Die Rechnung der Woche ist als Lesart ausgewiesen, die WI11/2022 und WI12/2016 ebenso anwenden. Rz 128 von WI6/2016 (§ 125 Abs 2 ZPO über § 35 Abs 1 VfGG) habe ich nicht selbst im Entscheidungstext nachgelesen und daher nicht zitiert. |
| 3 | Übernommen. Die Köpfe nennen die Abfragen mit `BundespräsidentenwahlG 1971 §7` (13 Treffer) und `§21` (21 Treffer); die `judikatur`-Einträge der Übergabe verwenden diese Bezeichnung, mit Notiz der verwendeten Entscheidungen. WI11/2022, WI9/2022, WI6/2022 und WI14/2016 stehen im Kopf von `Ergebnis.lean`. |
| 4 | Übernommen. Neuer Ergebnistyp `Legitimation` (`voll`, `nurNichtzulassung`, `keine`), Funktion `legitimation`; `anfechtung_legitimation` zeigt für jeden Vorschlag, dass der Vertreter eines nicht veröffentlichten Vorschlags nie `voll` bekommt (WI9/2022). |
| 5 | Übernommen. „schweigt“ ersetzt: § 7 Abs 9 ordnet die Rechtsfolge an, sagt aber nicht, ob der Mangel nach Aufforderung behoben werden kann; das entscheidet der VfGH. Der letzte Teil von `anfechtung_legitimation` ist als von WI-15/92, WI-9/98 und WI5/2016 entschieden bezeichnet, nicht als Anwendung. |
| 6 | Übernommen. Die Frage spielt jetzt nach Ablauf der Vorlagefrist und fragt nach einer Frist zum Nachzahlen. „Nicht modelliert“ nennt § 42 Abs 1 NRWO (sinngemäß, mit Zitat, `NOR40250836`) und eine neue Vorlage vor Fristende. Der Befund sagt „keinen Verbesserungsauftrag“ statt „sofort draußen“. Die Frage der Heilung vor Fristende bleibt offen (im PR-Text unter offenen Punkten; die gelesenen Rechtssätze sagen dazu nichts, von den 13 Treffern zu § 7 sind WI10/2022, WI10/2016, G12/04 und WI-11/86 nicht im Volltext gelesen). |
| 7 | Übernommen. Neue Entscheidungsfunktionen `anordnungRechtzeitig` (§ 19 Abs 1) und `briefwahlZweiterWahlgangMoeglich` (§ 10 Abs 4, Obergrenze zweiter Wahltag als Lesart) mit Grenzsätzen `briefwahl_grenzen` (8. und 9. Tag, für jeden Tag); `briefwahl_nach_anordnung` folgt jetzt aus den Funktionen. Die Frage stützt sich auf die Funktion (3. Mai 2027 nein, 4. Mai ja). |
| 8 | Übernommen. `haelfte_reicht_nie` (für alle Zahlen mit `2 · stimmen ≤ gültige`), im Befund genannt. |
| 9 | Übernommen. `platz_grenze` enthält den Fall 40, 30, 30; `frage_5999_unterschriften` auch den fruchtlosen Zweig. |
| 10 | Übernommen. Docstring „Ausgewiesen (folgt unmittelbar aus `wiederwahlZulaessig`)“. |
| 11 | Übernommen. Übergabe: § 123 NRWO mit beiden Dateien und Notiz „Abs 1 und 2 zitiert“; § 14 BPräsWG (`NOR40250966`) im Kopf zitiert und eingetragen; dazu § 42 NRWO und § 35 VfGG. |

Nachtrag (Neuaufsetzung auf den aktuellen `main`): `CONTRIBUTING.md` verlangt Fälle „ohne selbst vergebene Fallnummer“,
und 7.15 ist inzwischen an `Faelle/KritikAmDienstgeber.lean` vergeben. Der Fall trägt deshalb keine Nummer mehr
(„Fall: Die Bundespräsidentenwahl 2034“); die Verweise auf „Fall 7.15“ oben betreffen denselben Fall.
