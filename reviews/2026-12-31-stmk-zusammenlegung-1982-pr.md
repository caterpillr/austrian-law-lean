# Review: Zusammenlegungsgesetz 1982 (Steiermark), §§ 14, 20, 27, 37

Geprüft: `AustrianLawLean/StmkZLG/Zusammenlegung.lean`, `AustrianLawLean/Fragen/StmkZusammenlegung.lean`, gegen den RIS-Text der
§§ 14, 20, 27, 37 und die Nachbarbestimmungen (§§ 10, 13, 32, 50, 51, 56, 71). Zahlen und Zitate stimmen (50 %, fünf v. H.
einschließlich, Gleichstand, zwei Monate, vier Wochen, beide VwGH-Sätze). Nicht gebaut.

## Klasse 1: falsches Ergebnis

1. **Verschiebung des Fristendes** (`fristWahrung`, `neubewertungsantragRechtzeitig`, `wertausgleichBegehrbar`,
   `schadenBeschwerdeRechtzeitig`, `stmk_frist_samstag`, `frage_stmk_wertausgleich_samstag`). Die Lesart „ohne Verschiebung“ stützt
   sich darauf, dass das Stmk Gesetz nichts sagt. Nach § 1 AgrVG 1950 (`NOR40151826`) gilt aber vor der Agrarbehörde das AVG;
   § 51 Abs 2 weist ihr Anträge nach § 37 ausdrücklich zu; für die Beschwerde nach § 27 Abs 9 gilt über § 17 VwGVG § 33 AVG.
   Der 16. Mai 2027 ist daher rechtzeitig (`ja`), nicht `offen`; auch Art 5 EuFrÜb verschiebt. Die Befund- und Frage-Texte sind so falsch.
   Vorschlag: `Flurverfassung.Fristen` (`antragRechtzeitig`, `vierWochenRechtzeitig`, für § 37 `begehrenRechtzeitig`) verwenden
   oder `fristendeAvg33` als Ende; Kopf, Befund, Satz und Frage anpassen.
2. **COVID-Berührung am rechnerischen Ende** (`fristWahrung`, `fruehjahr2020Beruehrt`). Übernahme 21. 1. 2020: rechnerisches Ende
   Samstag, 21. 3. 2020, nach § 33 Abs 2 AVG Montag, 23. 3. Die Frist war am 22. 3. noch offen (§§ 1, 2 COVID-19-VwBG). Das Modell
   sieht sie als unberührt und sagt z. B. am 24. 3. `nein`. Ebenso Rechtskraft 22. 2. 2020 bei § 27 Abs 9.
   Vorschlag: `Flurverfassung.Fristen.mitCovid2020` nutzen (prüft das verschobene Ende).

## Klasse 2: irreführend oder überzogen

3. `wertausgleichBegehrbar`, Docstring und Docstring von `stmk_wertausgleich_neubewertung`: „vorgenommen heißt vor dem Begehren“.
   Kopf und Befund sagen „jede Neubewertung, auch eine spätere“. Eine Lesart wählen und überall gleich schreiben.
4. `neubewertungsantragRechtzeitig`: Antrag vor der Übernahme ist `offen`. § 20 Abs 3 sagt „spätestens zwei Monate nach“, das ist
   nur ein Endtermin; ein früherer Antrag (nach der Bodenwertänderung) ist nicht verspätet. Vorschlag: `ja` (wie im Flur-Baustein)
   und die Begründung „Ereignis noch nicht da“ streichen.
5. `frage_stmk_abfindung_fuenf_prozent`: setzt ohne Hinweis den Anspruch nach Abs 6 gleich dem nach lit a (also kein Abzug nach
   lit b). Vorschlag: in die Frage „ohne Abzug für gemeinsame Anlagen“ aufnehmen.
6. `stmk_fuenf_bezug`: Anspruch nach Abs 6 (10 000) über dem nach lit a (8 000), obwohl lit b nur verringert. Das Beispiel nimmt eine
   Eingabe, die der Text nach Abs 6 nicht ergibt (lit a enthält die Werte nach Abs 2 bis 5 schon). Vorschlag: Beispiel mit
   nachAbs6 ≤ lit a, unmögliche Eingaben `offen`.
7. `schadenBeschwerdeRechtzeitig`: Die Fassung wird am Antragstag geprüft. Rechtskraft vor dem 1. 1. 2014 (Vorfassung des § 27 Abs 9,
   § 71 Abs 8) wird nach der neuen Fassung beantwortet. Vorschlag: `ausFassung` mit `zahl rechtskraft`.

## Klasse 3: fehlt

8. `## Nicht modelliert` nennt § 56 Abs 2 nicht (Geldvergütung, binnen zwei Monaten nach der Übernahme; § 51 Abs 2); er steckt nur
   pauschal in „§ 49 bis § 63 (Behörde, Verfahren, Grundbuch, Vermessung)“. Eigens nennen.
9. `beschlussfaehigJetzt`: nicht gesagt, ob `anwesend` den Obmann mitzählt (in `beschlussAngenommen` steht es), und wie
   Miteigentümer zählen (§ 14 Abs 4; § 13 Abs 1 Z 4 zählt sie bei Wahlen als eine Person, § 14 Abs 2 schweigt). Die Frage „kommen
   vier, der Obmann ist dabei“ hängt daran: bei vier plus Obmann wären es fünf. Annahme nennen, Frage „vier, darunter der Obmann“.

## Klasse 4: Kleinigkeiten

10. Grenztage fehlen: 4./5. 3. 2027 (Neubewertung), 1./2. 2. 2027 (Beschwerde); die Sätze prüfen den 12. 3.
11. COVID-Zeit: auch ein Antrag lange vor dem rechnerischen Ende ist `offen`, obwohl sicher rechtzeitig.
12. Rechtsprechung: „14 Rechtssätze, die Normen des Modells nennen“ trifft nicht zu (die Auswahl enthält auch Entscheidungstexte und
    Stellen ohne §§ 14, 20, 27, 37); der letzte Satz des Absatzes ist unverständlich.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1, 2 | Fristen über `Flurverfassung.Fristen` (`antragRechtzeitig`, `vierWochenRechtzeitig`): § 33 Abs 2 AVG verschiebt, Frühjahr 2020 am verschobenen Ende; Kopf, Befund, Satz, Frage angepasst. |
| 3 | Eine Lesart überall: jede Neubewertung, auch eine spätere. |
| 4 | Früherer Antrag ist rechtzeitig. |
| 5 | Frage nennt, dass es keinen Abzug gibt. |
| 6 | Anspruch nach Abs 6 über lit a ist `offen`. |
| 7 | Fassung nach dem Tag der Rechtskraft. |
| 8, 9 | § 56 Abs 2 genannt; Obmann und Miteigentümer als Annahme; Frage präzisiert. |
| 10, 12 | Grenztage ergänzt, Satz zur Rechtsprechung berichtigt. |
| 11 | Mit dem Baustein erledigt (Antrag vor dem Ende ist `ja`). |
