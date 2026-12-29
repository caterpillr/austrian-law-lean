# Review: Aufzug-Prüfintervalle Salzburg und Steiermark (29. 12. 2026)

Geprüft: `SbgHebV/Pruefintervalle.lean`, `StmkHebAG/Pruefintervalle.lean`, `Fragen/AufzuegeSbgStmk.lean` gegen die Volltexte (Fassung 30. 12. 2026). Kein Build. Ergebnis: Klasse 1: 4, Klasse 2: 3, Klasse 3: 9.

## Klasse 1
1. `StmkHebAG.Pruefintervalle` (`Anlage.gueterNichtBetretbar false`, `intervallMonate`, Lesart „Kleingüteraufzug“), `Fragen…frage_stmk_gueter`: § 2 Abs 2 Z 4: „Kleingüteraufzug: ein Güteraufzug (Z. 3), dessen Lastträger wegen seiner Maße und Ausführung für Personen nicht betretbar ist“. Ein nicht betretbarer Güteraufzug ist damit Kleingüteraufzug: alle **drei** Jahre (§ 9 Abs 3 zweiter Halbsatz), nicht zwei, wie die Frage sagt. → Frage berichtigen; die leere Zweijahresgruppe als Befund bzw. Kandidat für die Seite „Fehler“ nennen, nicht als freie Eingabe führen.
2. `StmkHebAG…rechtzeitig` (Güteraufzug), Kopf „Dreimonatsfrist“, `frage_stmk_gueter`: „Ob eine verspätete Überprüfung dort eine Folge hat, sagt der Text nicht“ und „Was dann gilt, sagt das Gesetz nicht“ sind falsch. § 23 Abs 1 Z 6: „als Betreiberin/Betreiber einer überwachungsbedürftigen Hebeanlage nicht die in § 9 festgelegten Prüfintervalle einhält;“ (Abs 2: bis 20.000 Euro). § 9 Abs 3 verlangt „zumindest einmal alle zwei/drei Jahre“; § 9 Abs 4 verlängert nur „in Abs. 1 und 2“. → Nach dem Stichtag `nein` (freier Tag wie sonst `offen`), Sätze, Beispiele, Befund und Frage anpassen.
3. `SbgHebV…erstpruefungEnde`/`erstpruefungRechtzeitig`: § 8 Abs 1 fehlt. Prüfpflichtig sind nur Anlagen, „die nicht nach den Bestimmungen der Aufzüge-Sicherheitsverordnung 1996 – ASV 1996, der ASV 2008 oder der ASV 2015 in Verkehr gebracht worden sind“ (und nach § 7 nur „Aufzügen und Hebeeinrichtungen für Personen“). Ein CE-Aufzug Baujahr 1998 bekommt `nein`. → Voraussetzung als Eingabe (und Anlagenart als Eingabe oder Annahme), in Kopf und Docstring nennen.
4. `StmkHebAG…anzeigeRechtzeitig`: kein Geltungsbeginn; eine Abnahme 2010 ergibt `nein` nach einem Gesetz, das erst „1. Mai 2016, in Kraft“ trat (§ 26 Abs 1). Der Kopf („Vor diesem Tag ist jedes Ergebnis `offen`“) ist falsch, ebenso in Salzburg für `erstpruefungRechtzeitig` (vor dem 20. 10. 2016 `ja`). → Wächter einbauen oder Kopfsatz einschränken.

## Klasse 2
5. `SbgHebV…erstpruefungEnde` (Umbauzeile): Für Baujahr 1966 mit Umbau gelten wörtlich beide Zeilen („bis 1966“: ein Jahr; „umgebaut wurden“: drei Jahre). Die Lesart ist benannt, wird aber fest entschieden (`ja`/`nein`), und kein Satz oder Beispiel hat `umgebaut = true` (AGENTS: offene Lesart `.offen` oder Beispiel mit Unterschied). → Zwischen 20. 10. 2017/2018 und 2019 `offen`, oder Gegenbeispiel ergänzen; Kopfsatz („nimmt den Umbau dann an, wenn …“) verständlich fassen.
6. `StmkHebAG…anzeigeRechtzeitig`: § 8 Abs 2 setzt der Anzeige selbst keine Frist („hat die Betrauung sowie jeden Wechsel … anzuzeigen“); die sechs Monate lösen nur die Betrauung durch die Behörde aus („Wird binnen sechs Monaten … keine Inspektionsstelle angezeigt, hat die Behörde …“). → So benennen (z. B. „Behörde muss noch nicht betrauen“), `nein` nicht als Fristversäumnis ausgeben oder als Lesart kennzeichnen.
7. `StmkHebAG` Kopf/Funktionen: § 1 Abs 2 fehlt: „Dieses Gesetz gilt nicht für überwachungsbedürftige Hebeanlagen, die eine der Bundesgesetzgebung unterliegende Anlage darstellen oder Bestandteil einer solchen sind.“ Das Prüfblatt behauptet „als Annahme genannt“; sie steht nicht im Modul. → Annahme in Kopf und Fragen nennen.

## Klasse 3
8. Beide Köpfe, „Befunde“: `sbg_hubtisch_nur_gueter_ungeregelt`, `sbg_drei_monate_fuer_abs1_und_abs2`, `stmk_drei_monate_nicht_fuer_abs3`, `stmk_hubtisch_nur_gueter_ungeregelt`, `stmk_ein_tragmittel_sechs_monate` gibt es nicht. → vorhandene Namen nennen oder Sätze anlegen (Webseitenbau löst Code-Namen auf).
9. `StmkHebAG` Kopf, `anzeigeRechtzeitig`: „§ 8 Abs 2 Satz 2“ ist Satz 3 („Wird binnen sechs Monaten …“); Satz 2 ist die Anzeigepflicht.
10. `frage_stmk_tragmittel`: Antwort beginnt mit „Alle sechs Monate“ statt Ja/Nein/„Das ist offen“. → als Ja/Nein-Frage stellen.
11. § 9 Abs 1/2 „Lesart“: Beide sagen „zumindest“; sechs Monate erfüllen beide, die kürzere Frist folgt aus dem Text. → nicht als offene Lesart darstellen.
12. `frage_slbg_erstpruefung`: „Das ist offen“ auf „Bis wann“ verschweigt, dass die Frist heute jedenfalls abgelaufen ist (spätestens 22. 10. 2018). → ergänzen.
13. Verschiebung: Köpfe sagen „verschiebt ein Ende auf den nächsten Werktag“, das Modell antwortet dazwischen `offen`; weder Verordnung noch StHebAG ordnen sie an (ehrlich gesagt). Docstring `erstpruefungRechtzeitig` („das der Text ergibt (… Verschiebung)“) → „rechnerisches Ende; Verschiebung offen“.
14. `SbgHebV` Kopf: Dass „Kleingüteraufzug“ im HebeAnlG definiert sei, steht da, obwohl es „nicht gelesen ist“. → nur „hier nicht definiert“. In beiden Köpfen: Suchbegriffe in ‚…‘ statt „…“; Abfragedatum „30. 12. 2026“ liegt nach dem Prüftag (29. 12.).
15. `StmkHebAG` „Nicht modelliert“: Treppenschrägaufzüge können auch Hebeeinrichtung für Personen (§ 2 Abs 2 Z 2) sein oder unter den Schlussteil zu Z 1 („räumlich vollständig festgelegten Bahn“) fallen, nicht nur bei „mehr als 15°“. § 8 Abs 4 kennt keinen Bescheid (Frist setzt die Inspektionsstelle).
16. Prüfblatt: Zeile Slbg § 13 falsch (§ 8 Abs 2 verweist auf ÖNORM-Positionen, nicht auf § 13); Fragendatei heißt `AufzuegeSbgStmk.lean`, nicht `Aufzuege.lean`; Zeile StHebAG § 1 siehe Nr 7.

## Geprüft und richtig
* Abstände Salzburg § 5 Abs 1–2 (12/24/36, Güter-Hubtisch ohne Gruppe); Treppenschrägaufzug und Personen-Hubtisch sind in Abs 1 genannt; Abs 3 erfasst Abs 1 und 2.
* Steiermark: 12/6/36 Monate, Abs 4 nur für Abs 1 und 2; § 20-Zeilen und Strafrahmen richtig wiedergegeben.
* Wortlautzitate beider Module stehen wörtlich in den Texten (einzige Ausnahmen: die zwei Suchbegriffe, Nr 14).
* Beispiele und Wochentage: 10. 8./10. 11. 2026, 20. 11. 2026, 20.–23. 2. 2027, 10. 2. 2027, 20./23. 10. 2017, 20.–23. 10. 2018 stimmen.
* Prüfblatt, Stichprobe „no effect“: Slbg § 3, StHebAG § 10 und § 14 richtig. „Keine ältere Fassung“ stimmt für Slbg §§ 5, 8 und StHebAG §§ 2, 8, 9 laut Index (Slbg § 17 hat eine ältere Fassung, dort nicht behauptet).

## Nicht geprüft
Kein Build, `decide`-Ergebnisse nicht nachgerechnet; keine Judikaturabfrage (die „0 Treffer“ sind ungeprüft); HebeAnlG, HBV 2009, ÖNORMen und COVID-19-Recht nicht gelesen; Kundmachungsdaten nicht geprüft.

## Erledigung

Alle Befunde wurden gegen Gesetzestext und Code geprüft. Die Module wurden neu geschrieben, gebaut (`--wfail`, Kern prüft die Beispiele mit `decide +kernel`), die Zitate erneut gegen den RIS-Zwischenspeicher geprüft (OK).

| Nr | Erledigung |
| --- | --- |
| 1 | Teilweise übernommen. Die Frage nennt jetzt den Kleingüteraufzug (drei Jahre, § 9 Abs 3 zweiter Halbsatz). Ob es nichtbetretbare Güteraufzüge ohne Kleingüteraufzug-Maße gibt (dann zwei Jahre), ist als offene Frage des Begriffs im Modul-Kopf („Zwei Gruppen für nichtbetretbare Güteraufzüge“) und im Paketbericht genannt. Die Zweijahresgruppe wird nicht gestrichen, weil § 2 Abs 2 Z 3 nicht ausschließt, dass ein Güteraufzug nicht betretbar und trotzdem kein Kleingüteraufzug ist; das ist nicht entschieden. |
| 2 | Übernommen. `rechtzeitig` gibt für nichtbetretbare Güteraufzüge nach dem Stichtag `nein` (§ 9 Abs 4 nennt Abs 3 nicht; § 23 Abs 1 Z 6 bewehrt jedes Intervall). Theorem `nicht_betretbar_nach_stichtag_nein`, Beispiele, Befund, Frage und Übersicht angepasst. |
| 3 | Übernommen. Neuer Parameter `erfasst` (§ 8 Abs 1: keine CE-Anlage nach ASV); bei `false` ist das Ergebnis `offen`, Beispiel „erfasst false“. |
| 4 | Übernommen. Geltungsbeginn-Wächter in `rechtzeitig`, `erstpruefungRechtzeitig` und `behoerdeMussBetrauen` (vor dem Inkrafttreten `offen`); Kopfsatz stimmt jetzt. |
| 5 | Übernommen. Bei Umbau werden beide Lesarten gerechnet; stimmen sie nicht überein, ist das Ergebnis `offen`. Beispiel Baujahr 1966 mit Umbau am 21. 10. 2018 `offen`. |
| 6 | Übernommen. `anzeigeRechtzeitig` ersetzt durch `behoerdeMussBetrauen`: die sechs Monate lösen die Pflicht der Behörde aus, der Betreiber hat keine Frist. |
| 7 | Übernommen. Annahme „kein Bundesrecht nach § 1 Abs 2“ im Kopf des Moduls, in der PR und im Paketbericht. |
| 8 | Übernommen. Die erfundenen Befund-Bezeichner sind aus den Befunden entfernt. |
| 9 | Übernommen. Zitat ist „Satz 3“ (Wird binnen sechs Monaten …). |
| 10 | Übernommen. Frage „Muss mein Aufzug … überprüft werden?“, Antwort beginnt mit „Ja“. |
| 11 | Übernommen. Die kürzere Frist folgt aus dem Wortlaut („zumindest“ in beiden Sätzen); keine Lesart mehr, im Kopf so benannt. |
| 12 | Übernommen. Frage umformuliert („heute noch rechtzeitig?“), Antwort „Nein“, mit Hinweis auf § 8 Abs 1 und die Verschiebung als Lesart. |
| 13 | Übernommen. Kopf und Docstrings sagen „rechnerisches Ende; Verschiebung ist eine Lesart, zwischen den Enden `offen`“. |
| 14 | Übernommen. HebeAnlG: „hier nicht definiert, nicht gelesen“. Suchbegriffe in ‚…‘. Abfragedatum auf 29. 12. 2026 geändert. |
| 15 | Übernommen. Treppenschrägaufzug als offene Einordnung (Z 1 oder Z 2, Schlussteil zu Z 1) genannt; die Mängelfrist des § 8 Abs 4 setzt die Inspektionsstelle. |
| 16 | Übernommen. Prüfblatt: Zeile Salzburg § 13 korrigiert, Fragendatei heißt `AufzuegeSbgStmk.lean`, Stmk-§ 1-Zeile als Annahme im Kopf. |

Nicht übernommen: keiner. Teilweise: Nr 1 (siehe Tabelle).
