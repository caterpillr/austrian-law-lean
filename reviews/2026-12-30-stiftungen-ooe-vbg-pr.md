# Zweitprüfung vor dem PR: Stiftungs- und Fondsgesetze Oberösterreich und Vorarlberg

Frischer Prüfer (KI), nur Gesetzestexte und Diff.

## Review: Oö. (10000259) und Vbg. (20000280) Stiftungs- und Fondsgesetz

**Ergebnis:** kein Fund der Klasse 1. Klasse 2: 3. Klasse 3: 5. Klasse 4: 4. Nichts gebaut; Rechtsprechungssuche nicht nachgeprüft (kein Netz).
Blind nachgerechnet (alle Fragen): OÖ 15. 9. 2027; OÖ 26. 4. 2027; 15 Jahre offen; Vbg 15. 6. 2027; 30. 6. 2028; 49 999 € nein. Keine Abweichung.

## Klasse 2
1. `OoeSFG/Fristen.lean`, `VbgSFG/Fristen.lean`, Kopf: § 1 (Geltungsbereich) kommt nirgends vor. OÖ: „über den Interessenbereich des Landes nicht hinausgehen oder schon vor dem 1. Oktober 1925 …“; Abs 2 Kirchenstiftungen nur bei staatlicher Genehmigung/Aufsicht. Vbg: „durch privatrechtlichen Widmungsakt … sofern sie … über den Interessenbereich des Landes Vorarlberg nicht hinausgehen“. Alle Ergebnisse gelten nur dann. **Fix:** Annahme „Stiftung/Fonds fällt unter § 1“ samt Abs 2 in beide Köpfe.
2. `OoeSFG/Fristen.lean`, „Nicht modelliert“: „§ 9 Abs 5, § 15 Abs 3, § 17 Abs 2: … ohne eigene Frist“. Falsch für § 17 Abs 2: „Auf diese Satzungsänderung ist § 15 Abs. 4 bis 6 sinngemäß anzuwenden“, also gelten die acht Wochen. **Fix:** § 17 Abs 2 dort streichen und bei `Frist.satzungAuftrag` (Kopf, Docstring) als Anwendungsfall nennen.
3. `VbgSFG/Fristen.lean`, Kopf „Geltungsbeginn“: nennt auch § 5 Abs 1 lit c und § 13 (seit 4. 8. 2018) und sagt „Deshalb sagt das Modell für ein Ereignis vor diesen Tagen `offen`“. `vermoegenGrenze`, `umwandlungPflicht`, `zweckaenderungKeinHindernis` haben kein Datum und antworten auch für frühere Fälle ja/nein. **Fix:** den Satz auf `rechtzeitig`/`abschlussRechtzeitig` beschränken und für die drei anderen „gelten nur für die heutige Fassung (seit 4. 8. 2018)“ schreiben.

## Klasse 3
4. Beide `rechtzeitig`/`abschlussRechtzeitig`, „Annahmen“: Offen, was `tag` ist (Absendung oder Einlangen). Bei Postaufgabe am letzten Tag (§ 33 Abs 3 AVG, falls anwendbar) wäre `nein` nach dem Einlangetag falsch. **Fix:** „`tag` = Tag des Einlangens; Postlauf nicht geprüft“ als Annahme, ggf. `offen`.
5. OÖ Kopf „Verschiebung“: „§ 33 AVG gilt für die Stiftungsbehörde, nicht für die Fristen der Stiftungsorgane“ ist eine unbelegte Behauptung und widerspricht der Offen-Lösung. **Fix:** „ob § 33 AVG diese Fristen erfasst, ist nicht geprüft“.
6. OÖ Befund „Bekanntgabe“: „Die Pflicht trifft die Stiftung, nicht den Kurator; das Gesetz sagt nicht, wer sie erfüllt“ widerspricht sich; § 10 Abs 4 nennt keinen Adressaten („sind der Behörde … bekanntzugeben“). **Fix:** ersten Halbsatz streichen.
7. `VbgSFG`, „Nicht modelliert“ zu § 5 Abs 3: „schließt Stiftungen aus, deren Erträge nur der Liegenschaftserhaltung dienen“ lässt „voraussichtlich auf längere Sicht oder dauernd“ und die Ausnahme „ohne dass diese der unmittelbaren Erfüllung des Stiftungszwecks dienen“ weg. **Fix:** beides ergänzen. Dort auch § 5 Abs 4 nennen (Todes wegen ohne lit c: Fonds, wenn Stifterwille nicht anderes; auch in `frage_vbg_vermoegen`).
8. OÖ, „Nicht modelliert“: § 5 Abs 5 (Fonds statt Stiftung) und § 28 Abs 2 (§ 12 Abs 2 bis 4 und § 13 gelten für Fonds) fehlen. **Fix:** je eine Zeile.

## Klasse 4
9. OÖ, erster Punkt „Nicht modelliert“: „Die Behörde setzt bei § 6 Abs 6 und § 10 Abs 3 keine Frist; § 10 Abs 3 Satz 2 verlangt eine ‚angemessene Frist‘“ ist widersprüchlich; es ist Satz 3. **Fix:** „Bei § 10 Abs 3 Satz 3 setzt die Behörde die Frist; § 6 Abs 6 nennt keine.“
10. OÖ, „Nicht modelliert“: Gesetzeswortlaut in Backticks (`sofern dem Stifterwillen nicht anderes entspricht`); Backticks löst der Webseitenbau als Namen auf. **Fix:** „…“.
11. `kommissaerVorschlag` (beide Aussagen nur im Docstring): Die Frist gilt nur im Fall § 14 Abs 1 Z 1 bzw. § 29 Abs 1 Z 1; die Funktion hat dafür keine Eingabe. **Fix:** so als Annahme im Kopf nennen oder Eingabe ergänzen.
12. Beide `rechtzeitig`: Frühjahr 2020 gibt auch für `tag` ≤ rechnerisches Ende `offen`, obwohl eine Hemmung nur verlängern könnte („feststehend schlägt offen“). **Fix:** zuerst `tag` ≤ Ende → `ja`, Beispiel `fruehjahr_2020_offen` mit Tag nach dem Ende.

## Geprüft ohne Fund
Zahlen (6 Monate, 3 Monate, 2 und 8 Wochen, 30. 6., 10 Jahre, 15–20, 50 000 € inklusive), § 12 Abs 4 lit a–c als „oder“, § 17 Abs 1 Stifterwille, Geltungstage § 6/10/14/17 OÖ 16. 6. 1988, § 15 OÖ 19. 7. 2024, § 8 Vbg 4. 8. 2018, § 9 Vbg 18. 4. 2020 (§ 11–13 Vbg: nur Fassungsvermerk der Gesamtfassung), Fonds-Verweise §§ 24, 26, 29, 30 bzw. § 16, Art-5-EuFrÜb-Lesart (Fenster bleibt `offen`).

## Abdeckung
**OÖ** modelliert: § 6 Abs 4 Z 3 (und Z 4/Abs 5), § 10 Abs 4, § 14 Abs 2, § 15 Abs 4, § 17 Abs 1; über Verweis §§ 24, 26, 29, 30.
Unter „Nicht modelliert“/Annahmen: § 6 Rest, § 9 Abs 5, § 10 Rest, § 12 Abs 3, § 13, § 14 Rest, § 15 Abs 3, § 16, § 17 Abs 2, § 18, § 25 Abs 5, § 31, § 35, § 36.
Nicht erwähnt und problematisch: § 1 (Fund 1), § 5 Abs 5 und § 28 (Fund 8). Übrige unerwähnte ändern die modellierten Regeln nicht.
**Vbg** modelliert: § 5 Abs 1 lit c, § 8 Abs 2 lit b, § 9 Abs 4, § 11 Abs 2, § 12 Abs 4, § 13 Abs 1; Verweis § 16.
Unter „Nicht modelliert“: § 2 Abs 1, §§ 4–12 (Rest), § 14, § 15, § 18, § 19, § 21.
Nicht erwähnt und problematisch: § 1 (Fund 1). §§ 3, 17, 20 sind unschädlich.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | § 1 steht in beiden Köpfen als Annahme. |
| 2 | § 17 Abs 2 bei der Frist von acht Wochen genannt. |
| 3 | Stichtage nur noch für die Fristfunktionen zugesagt. |
| 4 | „Tag des Einlangens“ als Annahme. |
| 5, 6, 9, 10 | Prosa berichtigt. |
| 7, 8 | „Nicht modelliert“ ergänzt. |
| 11 | Fall des § 14 Abs 1 Z 1 steht im Docstring und in der Frage; keine eigene Eingabe. |
| 12 | Bis zum rechnerischen Ende auch im Frühjahr 2020 `ja`. |

## Prüfung der Lean-Sätze und der Prosa

1. [Klasse 1] OoeSFG „Nicht modelliert“: § 9 Abs 5 steht unter „ohne eigene Frist“, verlangt aber eine „von der Behörde festzusetzende angemessene Frist“. § 17 Abs 2 übernimmt § 15 Abs 4 bis 6 (also acht Wochen). Fix: § 9 Abs 5 zu den behördlich gesetzten Fristen; zu § 17 Abs 2 „über § 15 Abs 4 acht Wochen (nicht eigens modelliert)“.
2. [Klasse 1] OoeSFG „Nicht modelliert“, erster Punkt: „Behörde setzt bei § 6 Abs 6 und § 10 Abs 3 keine Frist; § 10 Abs 3 Satz 2 verlangt eine angemessene Frist“ widerspricht sich; die Frist steht in Satz 3. Fix: „§ 6 Abs 6 nennt keine Frist; § 10 Abs 3 Satz 3: angemessene Frist der Behörde.“
3. [Klasse 2] OoeSFG Befund zu § 10 Abs 4: „Die Pflicht trifft die Stiftung, nicht den Kurator; das Gesetz sagt nicht, wer sie erfüllt.“ Der Text ist passivisch, die erste Hälfte ist unbelegt und widerspricht der zweiten. Fix: „Das Gesetz sagt nicht, wen die Pflicht trifft.“
4. [Klasse 2] VbgSFG „Geltungsbeginn“: „Deshalb sagt das Modell für ein Ereignis vor diesen Tagen `offen`“ (auch § 5, § 12, § 13). `vermoegenGrenze`, `umwandlungPflicht`, `zweckaenderungKeinHindernis` haben keinen Tag und sagen nie deshalb `offen`. Fix: auf die Fristfunktionen beschränken; für die übrigen „nur die heutige Fassung“.
5. [Klasse 2] Beide Module: Der versprochene Zwischenfall „dazwischen `offen`“ (Ende am Wochenende/Feiertag) hat keinen einzigen Satz; AGENTS 3.2 verlangt ein solches Beispiel und eines für die fest gewählte Lesart. Fix: z. B. `rechtzeitig .organBekanntgabe ⟨2027,3,6⟩`: 20.3. `ja`, 22.3. `offen`, 23.3. `nein` (beide Länder); `abschlussRechtzeitig 2028`: ⟨2029,7,2⟩ `offen`, ⟨2029,7,3⟩ `nein`.
6. [Klasse 2] `frage_ooe_umwandlung`: Frage und Antwort handeln von der Umwandlung (samt Erträgen und Stifterwille), der Satz nur von `umwandlungDauer`. Fix: Satz mit `umwandlungPflicht false .nein 15 = .offen`, `… 20 = .ja`, `… 14 = .nein`, `umwandlungPflicht true …= .nein`, `… .ja 20 = .nein`.
7. [Klasse 2] `umwandlung_erstrecht_nein` entfaltet nur die Definition (`cases <;> rfl`), steht aber als Befund („Erträge, die reichen, …“). Name „erstrecht“ sagt nichts. Fix: Befund streichen oder Docstring „entfaltet nur die Definition“; Name `umwandlung_ertraege_reichen_nein`.
8. [Klasse 4] `frage_ooe_umwandlung`: Antwort beginnt „Das ist offen“ statt „Offen.“; die Frage ist schief. Fix: „Muss meine Stiftung bei 15 Jahren Prognose umgewandelt werden? **Antwort:** Offen. …“.
9. [Klasse 4] Grenzen nur einseitig: Frühjahr 2020 (kein `ja` knapp außerhalb, z. B. Ereignis 1.5.2020), Stichtage 16.6.1988, 4.8.2018, 18.4.2020, 19.7.2024 (nie beide Seiten), `abschlussRechtzeitig` 2017/2018; OÖ `umwandlungPflicht false .offen 30 = .offen` und `… .offen 14 = .nein` fehlen. Fix: Beispiele ergänzen.
10. [Klasse 4] OoeSFG: „§ 14 Abs 2 Satz 2 (Neubestellung obliegt der Behörde)“ ist Satz 3. § 36 Abs 2: die Behörde „hat zu ändern“, wenn erforderlich; „hängt von ihrer Entscheidung ab“ klingt nach Ermessen. Fix: Satznummer; „ob sie erforderlich ist und unterblieb, ist nicht modelliert“.
11. [Klasse 4] VbgSFG „Nicht modelliert“: § 10 Abs 3 samt 50.000-Grenze steht doppelt (zwei Punkte). Befund Vermögen: § 16 sagt „jedenfalls dann hinreichend, wenn … erwarten lässt“ (hinreichender Fall, kein Ersatzmaßstab). Fix: zusammenlegen; so formulieren.
Sonst: keine unerfüllbaren Hypothesen, keine ignorierten Parameter; die übrigen Fragen beginnen mit Ja/Nein und decken sich mit ihren Sätzen (§ 14 Abs 1 Z 2 in `frage_ooe_kommissaer` steht nur in der Prosa, vom Text gedeckt).

### Erledigung

| Fund | Was geschah |
|---|---|
| 1, 2, 3, 4 | Prosa berichtigt (Behördenfristen, § 17 Abs 2, Adressat, Stichtage). |
| 5 | Beispiele für ein Fristende am Wochenende in beiden Ländern. |
| 6, 8 | Frage zur Umwandlung neu gefasst und an `umwandlungPflicht` gebunden. |
| 7 | Befund gestrichen, Satz umbenannt und als Entfaltung ausgewiesen. |
| 9 | Teilweise: die neuen Grenzbeispiele; die Stichtage sind nicht alle von beiden Seiten belegt. |
| 10, 11 | Berichtigt. |

## Nachtrag der Schlussprüfung

| Stelle | Was geschah |
|---|---|
| Fund 12, `abschlussRechtzeitig` (Vorarlberg) | War noch nicht behoben: Für 2019 kam auch bei Vorlage bis 30. Juni 2020 `offen`. Jetzt `ja` bis zum 30. Juni, danach `offen`, mit Grenzfall im Satz `abschluss_30_juni`. |
| Köpfe, „Rechtsprechung“ | Beide Module sagen jetzt, dass beim OGH und je Paragraph nicht gesucht wurde. |
| `umwandlungDauer` (Oberösterreich) | Docstring: „Verwendung“ des Vermögens, wie im Gesetz. |
