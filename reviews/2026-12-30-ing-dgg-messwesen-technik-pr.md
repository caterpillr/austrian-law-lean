# Endprüfung: IngG 2017, IngG-DV 2018, Fragen MesswesenTechnik (30. 12. 2026)

Unabhängige Gegenprüfung durch einen KI-Agenten (Claude). Inoffiziell, keine Rechtsauskunft.

Verglichen: die Gesetzestexte (IngG 2017 und IngG-DV 2018 ganz), Fragen und Signaturen (eigene Antworten zuerst), dann die drei Module, das Prüfblatt (§§ 1, 6, 10 IngG und § 4 DV nachgelesen), die Rechtssätze VwGH 2012/04/0156.X02 und 2013/04/0054.X01, zuletzt das frühere Review. Nichts gebaut, das RIS nicht abgefragt.

Abkürzungen: G = `AustrianLawLean/IngG/Ingenieurgesetz2017.lean`, V = `AustrianLawLean/IngG/Durchfuehrung2018.lean`, F = `AustrianLawLean/Fragen/MesswesenTechnik.lean`.

## Klasse 1 (falsches Ergebnis)

**1. G `Praxis.nachAbschluss`, `praxisWertung`; F `frage_praxis_vor_pruefung_offen`: Praxis nach der Prüfung geht verloren.** Das Feld heißt laut Docstring „die Praxis liegt nach dem Abschluss“, die Annahme und die Frage setzen es aber auf `false`, wenn die Praxis davor **begonnen** wurde. Gegenbeispiel: ein Jahr Praxis vor der Reife- und Diplomprüfung, danach fünf Jahre. Der Wortlaut („nachfolgenden, mindestens dreijährigen“) ist erfüllt, und auch die Rechtsprechung spricht nicht dagegen. Das Modell gibt `offen`. Vorschlag: `monate` = vollendete Monate nach dem Abschluss, dazu `monateDavor`. Reichen `monate`, gilt `ja`. Reicht erst `monate + monateDavor`, gilt `offen`. Sonst gilt `nein`.

## Klasse 2 (irreführend)

**2. G Kopf `## Rechtsprechung`, Docstring `praxisWertung`; F `frage_praxis_vor_pruefung_offen`; ebenso PR-Text: der Rechtssatz ist verdreht.** „Der Rechtssatz verlangt, dass schon vor der Prüfung eine Praxis … absolviert wird“ trifft nicht zu. X02 nennt die Bedingungen, unter denen Praxis **vor** der Prüfung zählen **kann**. X01 sagt ausdrücklich: „Sie kann auch schon vor einer solchen Prüfung absolviert worden sein“, wenn die Kenntnisse auf andere Art erworben waren. Verlangt wird Praxis davor nicht. X01 ist außerdem zu § 2 Z 4 IngG 2006 ergangen (mit Verweis auf Z 1 lit b). Vorschlag: „Nach dem VwGH (zum IngG 2006) kann auch Praxis vor der Prüfung zählen, wenn die gehobenen Kenntnisse schon vorhanden waren; der Wortlaut 2017 sagt ‚nachfolgend‘.“

## Klasse 3 (fehlende Voraussetzung, überzogene Behauptung)

**3. G `Praxis.fachbezogen`: eine Voraussetzung fehlt.** § 2 Z 1 lit b verlangt, dass die Kenntnisse in der Praxis „angewandt, vertieft und erweitert wurden“. Das ist weder Eingabe noch unter `## Nicht modelliert` genannt. Vorschlag: in den Docstring von `fachbezogen` aufnehmen (eine Wertung für fachbezogen und angewandt, vertieft, erweitert) oder ein eigenes Feld.

**4. G Annahme „Wochenstunden“, `praxisWertung`: der Durchschnitt über alles schadet.** Wer 36 Monate mit 20 Stunden und danach 12 Monate mit 10 Stunden gearbeitet hat, hat eine mindestens dreijährige Praxis mit 20 Stunden. Über alles gerechnet sind es 48 Monate mit 17,5 Stunden, also `nein`. Vorschlag: `monate` und `stunden` beziehen sich auf den geltend gemachten Praxiszeitraum, nicht auf die gesamte Tätigkeit.

**5. G `## Rechtsprechung`: die Aussage zur Suche ist zu weit.** Abgefragt wurden nur „IngG 2006“ und „IngG 1973“, nicht das IngG 2017. „Keine Entscheidung zu § 5 Abs 6, § 9 Abs 2 und § 12 gefunden“ gilt also nur für die ausgewerteten Rechtssätze zum alten Recht. Vorschlag: „Zum IngG 2017 nicht abgefragt“ hinzufügen.

**6. V `taxeAm`: Altfälle sind nicht ausgeschlossen.** Der Kopf sagt, Anträge von vor dem 1. Mai 2017 ergäben `none`. `tag` ist aber nur „am Tag“; für einen 2019 entschiedenen Altantrag mit `tag` in 2019 kommt eine Taxe heraus. Vorschlag: `tag` als Tag des Antragseingangs benennen (die Taxe ist nach § 9 Abs 2 IngG mit Eingang fällig).

## Klasse 4 (Unschärfen)

- G Annahme „Rückzahlung, Tage“: „sieben volle Kalendertage“ passt nicht zu `tageVorTermin` („wie viele Tage vor dem Termin“). Von Montag auf Montag sind es sieben Tage Abstand, aber sechs volle dazwischen. Besser: „Abstand in Kalendertagen mindestens 7“.
- G `Verstoss.fuehrenOhneBerechtigung`: Z 1 erfasst auch das Beifügen zum Namen einer Körperschaft.
- G `## Nicht modelliert`: § 13 Abs 3 (Inhaber der alten Standesbezeichnung sind berechtigt) wirkt auf die Eingabe `berechtigt` von `verstossWertung`; das gehört in den Docstring.
- G Kopf: „§ 9 Abs 2 Satz 2 und 3“ steht in derselben Zeile wie das Zitat zu § 5 Abs 6.
- G `## Rechtsprechung`: „(die Vorgängerregelung und ein anderes Gesetz)“ ist unverständlich.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Praxis` hat `monate` (nach dem Abschluss) und `monateDavor` statt `nachAbschluss`. Reichen die Monate danach, `ja`; erst die Summe, `offen`; sonst `nein`. Satz `praxis_vor_abschluss_nicht_ja` und Frage angepasst. |
| 2 | Behoben: Kopf, Docstring und Frage sagen, dass Praxis vor der Prüfung zählen kann, aber nicht verlangt ist (Rechtssätze zum IngG 2006). |
| 3 | Behoben: Die Wertung `fachbezogen` umfasst auch „angewandt, vertieft und erweitert“. |
| 4 | Behoben: Monate und Stunden beziehen sich auf den geltend gemachten Praxiszeitraum. |
| 5 | Behoben: „Zum IngG 2017 nicht abgefragt“ ergänzt, Aussage auf die ausgewerteten Rechtssätze beschränkt. |
| 6 | Behoben: `taxeAm` nimmt den Tag des Antragseingangs (Fälligkeit nach § 9 Abs 2 IngG). |
| Klasse 4 | Behoben: Wochenfrist als Abstand von mindestens 7 Kalendertagen, Z 1 mit Körperschaft, § 13 Abs 3 bei `berechtigt`, Zitate in eigenen Zeilen, Klammer zur Judikatursuche. |
| Bündel C1 (IngG) | Behoben: `zulassungAm_vor_giltAb`, beide `befangenheit_…`, `rueckzahlung_verfall` und `taxeAm_vor_inkrafttreten` mit Hypothese allgemein. |
| Bündel C2 | Behoben: Entfaltungen gekennzeichnet, `unwahr_strafbar` heißt `unwahr_tatbestand`, „weil“-Satz durch den Wortlaut des § 3 Satz 2 ersetzt, Modultabellen mit `praxis_vor_abschluss_nicht_ja` und `taxe_untere_schranke`. |
