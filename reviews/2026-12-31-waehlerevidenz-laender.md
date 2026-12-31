# Review: Wählerevidenz und Wählerkartei (Burgenland, Vorarlberg, Oberösterreich), 31. 12. 2026

Unabhängige Gegenprüfung nur gegen die lokal abgelegten Gesetzestexte (Fassung 31. 12. 2026). Zuerst wurde der Text ohne Modell
beantwortet (Gegenprobe), dann mit den Lean-Modulen verglichen. Nichts gebaut.

Klassen: 1 falsches Ergebnis für eine Person; 2 fehlende oder falsche Voraussetzung oder Frist ohne falsches Ergebnis in den
modellierten Fällen; 3 Wortlaut oder Docstring sagt mehr als der Code; 4 Prosa.

## Befunde

1. **Klasse 1 (blockierend; kein Rechtsfehler, aber Datenverlust).** `AustrianLawLean/Fragen/Waehlerevidenz.lean`, ganze Datei.
   Die Datei gab es schon: Fragen zum Wählerevidenzgesetz 2018 des Bundes (`frage_vierzehn_jahre`, `frage_auskunftssperre`,
   `frage_antrag_ausland`, `frage_zehn_jahre`, `frage_weihnachten`, `frage_pauschale_2026`). Sie ist vollständig überschrieben,
   `stand/WEviG-2018-20009720.json` verweist noch darauf. (Kein Gesetzessatz.)
   Fix: die alte Datei aus `HEAD` wiederherstellen, die neuen Fragen in eine eigene Datei (etwa `Fragen/WaehlerevidenzLaender.lean`) mit eigenem Import legen.

2. **Klasse 1.** `Fragen/Waehlerevidenz.lean`, `frage_bgld_neujahr_offen` und `frage_bgld_zweiter_jaenner_nein`.
   Text: „2. vor dem 1. Jänner des Jahres der Eintragung das 14. Lebensjahr vollendet haben,“ (§ 2 Abs 1, Fassung seit 23. 10. 2019).
   Die Fragen beantworten die Eintragung im Jahr 2014 mit „offen“ bzw. „Nein, … fehlt die Voraussetzung des § 2 Abs 1 Z 2“. 2014 galt diese
   Fassung nicht; das Modul selbst liefert dafür `offen` (`inFassung`, `vor_fassung_2019_offen`) und nennt für die alte Fassung eine andere
   Altersgrenze. Die Sätze prüfen nur `vierzehnVorJahr`, nicht die Eintragung.
   Fix: Jahrgang und Jahr verschieben (geboren 1. bzw. 2. 1. 2010, Eintragung 2024).

3. **Klasse 1.** `BgldWEG/Eintragung.lean`, `landesVoraussetzungen`, `landes_wohnsitz_fehlt`.
   Text: „(2) In die Landes-Wählerevidenz sind jedenfalls jene Personen einzutragen, die in dieser Gemeinde in der Bundes-Wählerevidenz eingetragen sind.“
   Abs 2 ist ein eigener Eintragungsgrund (Ausnahme: die dort genannten Auslandsösterreicher). Das Modell liefert bei fehlendem Wohnsitz
   nach § 24 LTWO `nein`, und der Docstring des Satzes sagt „ist nicht einzutragen“, auch wenn die Person nach Abs 2 einzutragen ist. Im Kopf
   steht Abs 2 nur als nicht modelliert unter „Mehrfachwohnsitze, Streichung …“; das Prüfblatt nennt ihn „Gemeindezuordnung und Streichung“.
   Fix: Eingabe `inBundesWaehlerevidenz` (mit Auslandsausnahme) ergänzen oder `nein` zu `offen` machen und Docstring auf „Abs 1 nicht erfüllt“ beschränken.

4. **Klasse 2.** `BgldWEG/Eintragung.lean`, `gemeindeVoraussetzungenUnion`, `Person`, `EUWohnsitz`.
   Text: „Ebenso sind Angehörige eines anderen Mitgliedstaates der Europäischen Union in die Gemeinde-Wählerevidenz der Gemeinde einzutragen, in der sie einen Wohnsitz gemäß § 17 Abs. 1 … aufweisen.“
   Die Unionsbürgerschaft ist keine Eingabe: Jede Person (auch mit `oesterreich := false` aus einem Drittstaat) bekommt `ja`. `EUWohnsitz` hat
   keinen Fall „kein Wohnsitz“ und keinen offenen. Das Vorarlberger Modul hat ein Feld `unionsbuerger`.
   Fix: Feld `unionsbuerger` und einen Wohnsitzfall „keiner“ (oder eine `Wertung`) ergänzen.

5. **Klasse 2.** `VlbgWKG/Eintragung.lean`, `ehemaligeAufnahme` und Kopf.
   Text: „(2) Neben Landesbürgern nach Abs. 1 lit. a sind auf Antrag (§ 4) auch jene Staatsbürger in die Wählerkartei einzutragen, die unmittelbar vor Verlegung ihres Hauptwohnsitzes ins Ausland Landesbürger waren (ehemalige Landesbürger), sofern …“
   Der Kopf sagt, „die Gesamtvoraussetzungen von § 3 Abs 1“ gälten „nach dem Einleitungssatz“ auch für sie. Der Einleitungssatz von Abs 1 spricht
   nur von den „nachstehenden Personen“; die Erstreckung ist eine Lesart. Zudem übernimmt der Code nur das Alter, nicht den Wahlrechtsausschluss
   (`p.wahlrecht` wird nicht gelesen): Eine nach § 20 Landtagswahlgesetz ausgeschlossene Person erhält `ja`.
   Fix: beides als Lesart ausweisen und bei `wahlrecht ≠ ja` bzw. unter 14 `offen` liefern (oder `wahlrecht` einbeziehen, mit Gegenlesart).

6. **Klasse 2.** `BgldWEG/Eintragung.lean` (Eingaben `wohnsitzLandtag`, `wohnsitzGemeinde`), `VlbgWKG/Eintragung.lean` (`hauptwohnsitz`).
   Text: „(3) Für Personen, die auf Grund der Entscheidung eines Gerichtes oder einer Verwaltungsbehörde festgenommen oder angehalten werden, gilt der letzte Hauptwohnsitz vor der Festnahme oder Anhaltung als Hauptwohnsitz.“ (Vlbg § 3); Bgld § 4 Abs 4: „… sind, außer im Falle einer Verlegung des Wohnsitzes, während der Leistung dieser Dienste in die Landes-Wählerevidenz oder die Gemeinde-Wählerevidenz der Gemeinde einzutragen, in der sie vor dem Zeitpunkt, für den sie einberufen oder zugewiesen wurden, ihren Wohnsitz hatten.“ (ebenso § 2 Abs 7 und § 3 Abs 5 für Angehaltene).
   Die Eingaben sagen nicht, dass diese Fiktionen schon eingerechnet sein müssen; wer den tatsächlichen Wohnsitz einsetzt, erhält `nein`.
   Der Bgld-Kopf nennt Präsenzdienst und Anhaltung nicht („§ 4 (Führung, Wahlsprengel)“).
   Fix: in den Feld-Docstrings und im Kopf nennen (oder als Eingabe modellieren).

7. **Klasse 2.** `BgldWEG/Eintragung.lean`, `beschwerdeRechtzeitig` (ebenso `entscheidungRechtzeitig`), `fruehjahr2020Offen`.
   Text: „… innerhalb von zwei Wochen nach Zustellung der Entscheidung schriftlich eine Beschwerde an das Landesverwaltungsgericht erheben.“
   Übergeben wird das unverschobene Ende. Zustellung 7. 3. 2020: rechnerisches Ende Samstag 21. 3., verschobenes Ende Montag 23. 3. Nach der
   Verschiebungs-Lesart lief die Frist am 22. 3. noch; das Modell liefert für den 24. 3. trotzdem `nein`.
   Fix: für die Überschneidung `fristendeAvg33 ende` übergeben.

8. **Klasse 3.** `BgldWEG/Eintragung.lean`, `entscheidung_fruehjahr2020_offen`, `entscheidungRechtzeitig`.
   Text: „Die Gemeindewahlbehörde hat über den Berichtigungsantrag innerhalb von drei Monaten zu entscheiden.“
   Die COVID-Behandlung ist in dieser Funktion unerreichbar: `inFassung ⟨2025, 9, 1⟩ einlangen` gibt für jedes Einlangen 2020 ohnehin `offen`.
   Der Satz prüft nur die Hilfsfunktion, sein Docstring spricht von „einer Entscheidung“; das Prüfblatt nennt die Umsetzung für „Entscheidung, Beschwerde“.
   Außerdem nennt kein Modul die Rechtsgrundlage der Frühjahrs-Hemmung 2020; verwiesen wird auf `HemmungFruehjahr2020`, das § 2 1. COVID-19-JuBG
   (Klagen und Anträge bei Gericht) behandelt, nicht Fristen im Verwaltungsverfahren.
   Fix: die Norm für Verwaltungsfristen lesen und nennen (oder „Rechtsgrundlage nicht gelesen“), Docstring und Prüfblatt berichtigen.

9. **Klasse 3.** `BgldWEG/Eintragung.lean`, `entscheidung_vor_2025_offen`.
   Text: § 15 Abs 6: „§ 6 Abs. 3 in der Fassung des Gesetzes LGBl. Nr. 58/2025 tritt mit 1. September 2025 in Kraft.“
   Der Docstring spricht von § 7, der Berufung vor 2014; der Satz betrifft `entscheidungRechtzeitig` (§ 6) und ein Einlangen am 1. 6. 2025.
   Fix: „Vor dem 1. September 2025 ist die Fassung von § 6 nicht vollständig gelesen: `offen`.“

10. **Klasse 3.** `BgldWEG/Eintragung.lean`, `union_ohne_antrag_nein` und Lesart zu Z 2/Z 3 für Unionsbürger.
    Text: „3. vom Wahlrecht zum Gemeinderat nicht ausgeschlossen sind und“ (§ 3 Abs 1, Aufzählung nach „die“, der Unionsbürger-Satz folgt in Z 4).
    Der Docstring beginnt mit „Die Altersregel gilt für Unionsbürger ebenso“, der Satz prüft aber nur den Antrag. Kein Satz zeigt, wo die
    Lesart von der Gegenlesart abweicht (Unionsbürger unter 14 oder ausgeschlossen).
    Fix: Satz mit einem unter 14-jährigen Unionsbürger ergänzen oder den ersten Halbsatz streichen.

11. **Klasse 3.** `OoeUWEVKV/Bauschbetrag.lean`, `bauschbetragZum`.
    Text: „… der für jede zum Ende des Jahres in der Unionsbürger-Wählerevidenz erfasste Person mit 2,18 Euro festgesetzt wird.“
    Der Docstring sagt „Stichtag (Ende des Jahres)“, die Funktion nimmt jeden Tag an (etwa 1. 6. 2026 gibt `some`).
    Fix: Parameter auf das Jahr umstellen oder die Annahme „31. Dezember“ nennen.

12. **Klasse 3.** `Fragen/Waehlerevidenz.lean`, `frage_vlbg_keine_beschwerde`.
    Text: § 4 Abs 2: „Anträge, die zu keiner Eintragung in die Wählerkartei geführt haben, sind als Berichtigungsanträge (§ 9) zu behandeln.“
    Die Frage („Die Gemeinde hat Ihren Antrag auf Aufnahme abgelehnt“) springt zum Bescheid der Gemeindewahlbehörde; die Ablehnung durch die
    Gemeinde ist noch nicht der Bescheid nach § 10 Abs 2. Der Satz ist eine Konstante.
    Fix: nach dem Bescheid der Gemeindewahlbehörde über den Berichtigungsantrag fragen.

13. **Klasse 4.** `Fragen/Waehlerevidenz.lean`, `frage_ooe_bauschbetrag`.
    Text: „Den Gemeinden werden die mit der Führung der Unionsbürger-Wählerevidenz verbundenen Kosten zur Hälfte in Form eines Bauschbetrags ersetzt“.
    Auf „Wie viel“ antwortet der Text mit „Ja, …“; „vom Land“ steht nicht in § 1.
    Fix: „Ja,“ und „vom Land“ streichen.

14. **Klasse 4.** Köpfe und Prüfblatt.
    Text: Vlbg § 4: in Kraft seit 14. 5. 2014 ist `LVB40001119` (INDEX).
    Das Prüfblatt nennt `LVB40001119` als frühere Fassung („§ 4 bis 2014 (LVB40001119 vorher)“; frühere ist `LVB40039468`). Der OÖ-Kopf zitiert § 2
    „ohne Dokumentnummer“, der INDEX führt `LOO40002589`. Der Bgld-Kopf sagt „Frühere Fassungen sind nicht gelesen“, das Prüfblatt nennt drei
    als gelesen. Die Zeile zu Bgld § 4 im Prüfblatt („keine Wirkung … nach Wahlsprengeln“) übersieht Abs 4 (Befund 6).
    Fix: Angaben angleichen.

15. **Klasse 4.** `VlbgWKG/Eintragung.lean`, Kopf, und `BgldWEG/Eintragung.lean`, `entscheidungRechtzeitig`.
    Text: „Die Gemeindewahlbehörde hat über den Berichtigungsantrag innerhalb von drei Monaten mit Bescheid zu entscheiden.“
    „Ordnungsfrist“ ist eine Einordnung ohne Fundstelle. Im Burgenland nennt § 6 Abs 5 keinen Fristbeginn; dass ab dem Einlangen gezählt wird,
    ist eine Annahme (die Klammer „Annahme“ bezieht sich im Docstring nur auf das Monatsende).
    Fix: beides ausdrücklich als Annahme bezeichnen.

## Gegenprobe

Antworten aus dem Text allein (Schritt 1) und Vergleich.

| Grenzfall | Antwort aus dem Text | Modell |
| --- | --- | --- |
| Alter: geboren 1. 1. (Jahr minus 14) | offen (Vollendung am Vortag oder am Geburtstag) | gleich |
| Alter: geboren 2. 1. (Jahr minus 14) | nein | gleich (außer Befund 5: Lesart) |
| Alter: geboren 31. 12. (Jahr minus 15) | ja | gleich |
| Zehn Jahre, am Jahrestag (Verlegung 1. 3. 2016, 1. 3. 2026) | Aufnahme möglich, keine Streichung nach lit c | gleich (`ja`, Streichung `offen`) |
| Zehn Jahre, einen Tag danach | Aufnahme nein, Streichung ja | gleich |
| Vlbg drei Monate, Einlangen 30. 5. 2026 | Ende So 30. 8., nach § 33 Abs 2 AVG Mo 31. 8. | gleich |
| Bgld drei Monate, Einlangen 1. 9. 2026 | Ende Di 1. 12. (Beginn ab Einlangen angenommen) | gleich |
| Bgld zwei Wochen, Zustellung 1. 9. 2026 | Ende Di 15. 9. | gleich |
| Bgld Ende an freiem Tag | Gesetz schweigt: offen | gleich |
| COVID 22. 3. bis 30. 4. 2020 | nicht in den Gesetzestexten; ohne die Norm kein `nein` für berührte Fristen | `offen`, außer Befund 7 und 8 |
| OÖ, je Person | 2,18 Euro Bauschbetrag (nicht noch einmal halbiert) | gleich |
| Unionsbürger mit Wohnsitz § 17 Abs 2 ohne Antrag | nicht einzutragen | gleich |
| Person in der Bundes-Wählerevidenz ohne Wohnsitz nach Abs 1 Z 4 | einzutragen (§ 2 Abs 2) | `nein` (Befund 3) |

## Nicht geprüft

* Nichts gebaut oder ausgeführt (`lake`, Gate, Werkzeuge); ob die Sätze durchgehen, ist nicht geprüft.
* Kein RIS-Zugriff: keine früheren Fassungen, keine Rechtsprechung, keine COVID-19-Gesetze, weder AVG noch LTWO, GemWO, LTWG, GemWG, WEviG.
* Dokumentnummern und Daten nur gegen den INDEX; „seit“-Daten nicht gegen das RIS.
* Die neuen Dateien in `stand/`, die Modultabellen-Zeilen, `PLAN.md`, `site/`.
* `Grundlagen/Fristende` und `Datum` nur an den benutzten Funktionen; der Feiertagskalender nicht.
* Vom Prüfblatt wurden drei Einträge „keine Wirkung“ nachgelesen (Bgld § 4, Vlbg § 5, Vlbg § 6): Bgld § 4 trifft nicht zu (Befund 6), bei
  Vlbg § 6 Abs 2 gilt dasselbe für die Eingabe Hauptwohnsitz, Vlbg § 5 wurde nicht beanstandet.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Fragen überschrieben) | `Fragen/Waehlerevidenz.lean` aus `HEAD` unverändert wiederhergestellt; die neuen Fragen stehen in `Fragen/WaehlerevidenzLaender.lean`. |
| 2 (Bgld-Fragen 2014 mit Fassung 2019) | Fragen auf Geburt 1. bzw. 2. Jänner 2010, Eintragung 2024 umgestellt; Theoreme angepasst. |
| 3 (Bgld § 2 Abs 2 fehlt) | Eingabe `inBundesWaehlerevidenz`, Eintragung als `oder` mit Abs 1; Theorem `landes_bundes_wohnsitz_ja`. |
| 4 (Union ohne Staatsangehörigkeit, kein „kein Wohnsitz“) | Feld `unionsbuerger` in `gemeindeVoraussetzungenUnion`; Fall `EUWohnsitz.keiner`; Theorem `union_unter_vierzehn_nein`. |
| 5 (Vlbg: Wahlrecht nicht gelesen, Lesart unausgewiesen) | `p.wahlrecht` in die Kette aufgenommen; Lesart im Kopf ausgewiesen. |
| 6 (Fiktionen Festnahme/Präsenzdienst) | Im Kopf unter „Nicht modelliert“ genannt; die Wohnsitzfelder sind als einzusetzende Eingaben beschrieben. Nicht im Modell gerechnet. |
| 7 (Frist-Überschneidung ohne Verschiebung) | Die Überschneidung nutzt das späteste Ende (`fristendeAvg33`). |
| 8 (COVID-Zweig in der Entscheidung unerreichbar; Rechtsgrundlage) | Im Modell bleibt die Entscheidung vor 2025 `offen`; der Docstring nennt die nicht gelesene Rechtsgrundlage (COVID-19-VwBG). |
| 9 (falscher Docstring zu § 6) | Docstring auf § 6 Abs 3/5 und 1. September 2025 berichtigt. |
| 10 (Altersregel für Unionsbürger ohne Test) | Theorem `union_unter_vierzehn_nein` ergänzt. |
| 11 (Bauschbetrag: jeder Tag) | Stichtag ist Eingabe; Docstring nennt den Jahresende-Tag als Annahme nach § 1; `none` vor dem 16. 2. 2002. |
| 12 (Beschwerde-Frage nach Ablehnung) | Frage auf den Bescheid nach § 10 Abs 2 umgestellt. |
| 13 (Ja „vom Land“) | Frage ohne „vom Land“; Antwort beginnt mit „Ja“ auf die Frage nach 2 180 Euro. |
| 14 (Fassungsangaben im Prüfblatt) | Prüfblatt: LVB40001119 nicht mehr als frühere Fassung; Nummern nach RIS-Liste. Kopf Bgld: einzelne frühere Fassungen werden genannt. |
| 15 (Ordnungsfrist, Annahme) | Im Kopf als Lesart bzw. Annahme ausgewiesen (Vlbg Ordnungsfrist; Bgld Zählung ab Einlangen). |
