# Review: Patientenentschädigung Steiermark, Salzburg, Tirol (2026-12-29)

Methode: zuerst eigene Antworten allein aus den RIS-Texten, dann Vergleich mit den vier Dateien; Gegenbeispiele 1, 2, 5 und 11 per `#eval` ausgewertet.

## Klasse 1 (falsches Ergebnis oder falsche Antwort)

1. `SbgPatEG/Entschaedigung.lean`, `fristZ2`, `begehrenRechtzeitig`: Ein Verfahren, das erst nach Fristablauf beginnt, verlängert die abgelaufene Frist. Kenntnis 15.6.2020, Verfahren 1.1.2024 bis 31.1.2024, Eingang 1.7.2023: beide `ja`, richtig `nein`. § 3 Abs 2 Z 2: „Die Zeit eines zivilgerichtlichen Schadenersatzverfahrens ist in diese Frist nicht einzurechnen.“ Zeit außerhalb der Frist kann nicht „in diese Frist“ fallen. Vorschlag: nur Verfahrenszeit anrechnen, die vor dem jeweiligen Fristende beginnt, und einen Grenzfall als Beispiel ergänzen.
2. `voraussetzung` in allen drei Modulen: Z 2 bzw. lit b verlangt, dass die Haftung „nicht gegeben ist“; dafür gibt es keine Eingabe. `voraussetzung … .oeffentlich .nein .ja` liefert `ja`, auch wenn die Haftung eindeutig gegeben ist (dann weder Z 1 noch Z 2). Stmk § 3 Abs 1 Z 2: „bei denen eine Haftung des Rechtsträgers nicht gegeben ist, wenn es sich um eine seltene, schwerwiegende Komplikation handelt“; ebenso Sbg § 3 Abs 1 Z 2, Tir § 2 Abs 1 lit b. Vorschlag: eigene Wertung `haftungNichtGegeben`, mit Z 2 durch `und` verknüpft; dabei je Merkmal (selten, schwerwiegend, erheblich) trennen.
3. `StmkPatEG/Entschaedigung.lean`, `antragAbs2` (auch Kopf und Befunde): Die gleichartigen Entscheidungen der Schlichtungsstellen fehlen; ohne Urteil steht `nein`. § 5 Abs 2: „dies gilt auch für gleichartige Entscheidungen der Schlichtungsstellen der Ärztekammer für Steiermark.“ Vorschlag: Parameter als Datum von Urteil oder Schlichtungsentscheidung führen und so benennen.
4. `voraussetzung` in `StmkPatEG` und `TirPatEG`: „durch die Behandlung … entstanden“ ist weder Eingabe noch ausgewiesene Annahme; `ja` auch für einen Schaden, der nicht durch die Behandlung entstand (Tir: die Anstalt ist Eingabe, die Verursachung nicht). Stmk § 3 Abs 1, Tir § 2 Abs 1. Vorschlag: Eingabe `durchBehandlung` ergänzen (Sbg § 1 Abs 1 sagt „in … Krankenanstalten … entstanden“, das gehört ebenfalls hinein).
5. `SbgPatEG`, `hemmungstage`, `Verfahren.anhaengigAm`: Die offenen Randtage werden fest entschieden. Verfahren vom 3.1.2022 bis 3.1.2022, Kenntnis 15.6.2020, Eingang 16.6.2023: `nein`, obwohl bei Mitzählen beider Tage rechtzeitig. Ebenso `zivilverfahrenFrei` am Beginn- und Endtag. Der Text sagt nur „während eines anhängigen“ und „Die Zeit“. Vorschlag: an den Randtagen `offen` (beide Zählweisen rechnen).

## Klasse 2 (falsche Lesart oder überzogene Aussage)

6. `Fragen/PatientenEntschaedigungLaender.lean`, `frage_sbg_hemmung`: Die Frage „Bis wann …?“ wird mit „Ja“ beantwortet (keine Ja/Nein-Frage). Der Satz beweist weder „bis“ (15.6.2024 fehlt) noch „Ohne Verfahren endet die Frist schon am 15. Juni 2023“ (nur 14.6.2024 `nein`). Vorschlag: als „Können Sie noch am 14. Juni 2024 …?“ stellen und die Grenztage beweisen.
7. `Fragen`, `frage_tir_aufgabe` (Antworttext): „oder bei einer seltenen, schwerwiegenden Komplikation“ lässt „nicht gegeben ist“ und den erheblichen Schaden weg (§ 2 Abs 1 lit b). Vorschlag: lit b vollständig wiedergeben.
8. Modultabellen und Befunde nennen Sätze, die es in den Modulen nicht gibt: `antrag_frist_grenze`, `antrag_oder_nachfrist` (Stmk), `hemmung_verlaengert_frist` (Sbg), `schaden_vor_stichtag_nein` (Tir); gleichnamige Sätze anderer Module würden fälschlich verlinkt. Vorschlag: Sätze beweisen oder die Namen ersetzen.
9. `SbgPatEG`, Geltungsbeginn: „Gelesen: §§ 13 und 14 (Novellen)“; das Salzburger Gesetz hat im vorliegenden Volltext keinen § 14. Vorschlag: „§ 13“.
10. `SbgPatEG`, `schadenNachStichtag` (Docstring): „`nein` heißt: vor dem 31. Dezember 2000 eingetreten“; auch der 31.12.2000 selbst ist `nein`. § 13 Abs 3: „nach dem 31. Dezember 2000“. Vorschlag: „am oder vor dem 31. Dezember 2000“.
11. `antragAbs1` (Stmk), `fristZ2`/`covidBetroffen` (Sbg): Feststehendes wird `offen`. Kenntnis 10.4.2018, Eingang 2.5.2018 ist auch ohne jede Hemmung rechtzeitig, ergibt aber `offen`. Der Docstring von `covidBetroffen` („jede Frist, die am 30. April 2020 schon lief“) trifft nicht zu: geprüft wird nur `kenntnis ≤ 30.4.2020`. Vorschlag: bis zum ungehemmten Ende `ja`, Docstring anpassen.
12. „Nicht modelliert“ nennt berechenbare Beträge, Fristen und Bedingungen, die fehlen: Rückerstattung bis zur Höhe (Sbg § 5 Abs 1; Stmk § 5 Abs 5 „soweit … abgedeckt“); Stmk § 5 Abs 6 (ein Jahr), § 11 Abs 1 (Überweisung bis Ende des Folgemonats); Sbg § 2 Abs 2 (30. Mai, 4 % Verzugszinsen), § 7 Abs 1a (mindestens vier Wochen), § 11 Abs 2 (sechs Monate); Tir § 3 Abs 2 (Folgemonat), § 9 Abs 4 (Schweigen gilt als Ablehnung), § 14 Abs 3 (sechs Monate), § 15 Abs 3 (30 Jahre). Vorschlag: mindestens die Rückerstattung modellieren, den Rest modellieren oder tragfähig begründen.
13. Titel und Modultabellen von Stmk und Sbg sagen „Anspruch“; Stmk § 3 Abs 3 und Sbg § 1 Abs 3: „kein Rechtsanspruch“. Vorschlag: „Voraussetzungen“.
14. `StmkPatEG`, Geltungsbeginn: § 14 Abs 3 nennt für 2016 nur „§ 3 Abs 2“, nicht § 3 ganz; § 3 Abs 1 wurde zuletzt durch § 14 Abs 2 (30. Juni 2012) geändert, was der Kopf übergeht. Vorschlag: so angeben.
15. `SbgPatEG`, Befund „Die Hemmung verlängert die Frist um Tage, nicht um Jahre“: Das ist laut Modulkopf nur eine Lesart, kein Befund am Text. Vorschlag: „Nach der Lesart des Modells“.

## Klasse 3 (Kleinigkeiten)

16. Köpfe: „davor antwortet jede Funktion `offen`“ gilt nicht für `abdeckungRestanspruch`, `hemmungstage`, `traegerTatbestand`; der Stichtag ist zudem nicht der Eingangstag. Vorschlag: „jede Funktion mit `stichtag`“.
17. `hemmungstage`: `none` auch bei Daten vor 2000, der Docstring nennt nur „noch anhängig“. Außerdem ist nur ein einziges Verfahren darstellbar, ohne Hinweis.
18. `frage_stmk_antragsfrist`: „noch am 15. Juni 2026 einbringen, oder erst am 16. Juni?“ ist unverständlich. Vorschlag: „auch noch am 16. Juni?“.

## Geprüft und in Ordnung

Höchstbetrag 35 000 Euro einschließlich, darüber nur Härtefall (kein neuer Deckel). Stmk: drei Jahre ab Kenntnis, Klemmregel 29. Februar, offene Verschiebung am Wochenende, sechs Monate ab Rechtskraft mit Abweisung wegen Haftung, keine Hemmung durch Verfahren, § 5 Abs 3 als „jetzt nicht zu behandeln“. Sbg: Sperre nur für das Zivilverfahren. Schadenstag Sbg und Tir ab 1.1.2001; Stmk ohne solche Grenze. Tir: keine Frist, kein Höchstbetrag. Die wörtlichen Zitate der Hauptregeln stimmen; die übrigen fünf Fragen beginnen mit Ja/Nein und ihre Kernantwort wird bewiesen. Fassungen vor den genannten Stichtagen ergeben `offen`. Dokumentnummern und Rechtsprechungssuche wurden nicht gegen das RIS geprüft; die Module wurden nicht neu gebaut.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | behoben: `hemmungstage` (Sbg) zählt nur die Zeit im Fristlauf (Anfang später von Kenntnis und Anhängigkeit, Ende früher von Beendigung und Fristende); Beispiel im Modul. |
| 2 | behoben: `voraussetzung` in allen drei Modulen hat die Eingabe `haftungNichtGegeben`; Z 2 ist `und haftungNichtGegeben seltenSchwerErheblich`. Aufrufe und Beispiele angepasst. |
| 3 | behoben: Abs 2 nennt gleichartige Entscheidungen der Schlichtungsstellen (Kommentar und Eingabe als Datum der Rechtskraft). |
| 4 | Annahme ausgewiesen: „durch die Behandlung entstanden“ wird als Tatsache vorausgesetzt; im Modul nicht eingegeben (offener Punkt). |
| 5 | nicht übernommen: Der Grenztag „bis“ ist im Modell offen gelassen (Anhängigkeit ohne Ende), das Fristende selbst ist nach dem Text ein Tag. Offener Punkt in PR.md. |
| 6 | behoben: Frage zu Sbg als Ja/Nein-Frage gefasst; der Satz beweist beide Ergebnisse. |
| 7 | behoben: Frage und Antwort zu Tirol § 2 Abs 1 nennen beide Fälle der Buchstaben a) und b). |
| 8 | behoben: Modultabellen und Befunde nennen nur vorhandene Sätze. |
| 9 | behoben: „§ 14“ aus dem Geltungsbeginn von Sbg gestrichen. |
| 10 | behoben: Docstring von `schadenNachStichtag` (Sbg) sagt „am oder vor dem 31. 12. 2000“. |
| 11 | behoben: COVID-Fenster gibt `ja`, wenn der Antrag bis zum rechnerischen Ende eingeht, sonst `offen` (Stmk Abs 1, Abs 2; Sbg). |
| 12 | teilweise behoben: `rueckzahlungCent` (Stmk § 5 Abs 5, Sbg § 5 Abs 1) als Lesart; die Pflicht selbst und Bescheide bleiben nicht modelliert. |
| 13 | behoben: „Anspruch“ in Titeln und Modultabellen durch „Entschädigung“ ersetzt. |
| 14 | behoben: Geltungsbeginn Stmk nennt § 14 Abs 3 nur für § 3 Abs 2 und § 5; § 3 Abs 1 (Novelle 2012, § 14 Abs 2) ist genannt. |
| 15 | behoben: Befund als Lesart ausgewiesen. |
| 16 | behoben: „jede Funktion“ durch „die Funktionen mit Stichtag“ ersetzt. |
| 17 | behoben: Docstring von `hemmungstage` nennt die Fälle `none`. |
| 18 | behoben: Frage Stmk umformuliert. |
