# Review SchUG-BKV (Aufnahme, Beurteilung, Prüfungen, Verfahren, Fragen)

Stand 28. 12. 2026, gegen die gespeicherte RIS-Gesamtfassung. Nichts gebaut, nichts abgerufen. Keine Klasse 1 gefunden.
Nachgerechnet und in Ordnung: § 38 Abs 6 (auch ungerade Zahl), §§ 23/28/32 Z 5 (Antritte), § 32 Z 4 (Lesarten), § 23a, § 45, § 36 Abs 1,
§ 40 Abs 1, § 63 (Zahlen), Beispieltage (1./6./7. 7. 2025, 21. 6. 2026, 7. 6. 2026, 30. 6. 2030). Prüfblatt: §§ 9/10, 22, 26 ohne Wirkung bestätigt.

## Klasse 2

1. **Verfahren.lean `widerspruchsEnde`, `ausfertigungVerlangbar`; Beurteilung.lean `endeFernbleiben`; Fragen `frage_widerspruch_montag`; Befund `widerspruch_sonntag`.**
   Ende auf Samstag/Sonntag wird `offen` (`Ende.aus t (r.verschiebe …)`), Begründung: „§ 61 Abs 1 schließt das AVG aus, der Text sagt nichts“.
   Übersehen: EuFrÜb Art 1 Abs 1 (auch Verwaltungsrecht samt Verfahren, Fristen „durch Gesetz“) und Art 5, unmittelbar anwendbar
   (`Grundlagen/Fristende.lean`, Kopf: OGH 5 Ob 147/98y; „Ein Fristende auf einem Sonntag … ist … nicht mehr als Lesart zu führen“). Bei Zustellung
   Di 1. 7. 2025 wahrt der Widerspruch am Mo 7. 7. demnach die Frist. Die Antwort „Offen“ ist zu vorsichtig und die Begründung unvollständig.
   Vorschlag: für diese drei Handlungsfristen `r.ende k t` (Regel bleibt Parameter; `.keine` gibt den rechnerischen Tag), Beispiele, Befund,
   Frage und Annahme (2) anpassen (Antwort „Ja“, gestützt auf Art 5 EuFrÜb). Falls bewusst `offen` bleiben soll: Art 5 als Gegenlesart nennen und
   erklären, warum er nicht gelten sollte. (§ 38 Abs 2 und § 40 Abs 3 als Höchstfristen: `offen` in Ordnung.)

2. **Pruefungen.lean `externistenZulassung` (§ 42 Abs 7, 8).** `true` liest sich als „zugelassen“; Abs 7 nennt nur eine Voraussetzung. Es fehlen
   Abs 1 Schlussteil (keine vergleichbare Tagesform, nur als eigene Funktion) und bei Abs 1 Z 4 die Zulassungsprüfungen nach Abs 5 Satz 2
   („Vor dem Antritt … sind Zulassungsprüfungen … abzulegen“), dazu § 36 über Abs 12 (nicht geführt). Gegenbeispiel: Z-4-Externist ohne
   Zulassungsprüfungen, Aufnahmsvoraussetzungen erfüllt: Modell `true`. Vorschlag: in `externistenZulassungNichtAusgeschlossen`/`…Voraussetzungen`
   umbenennen (auch Stichtag-Variante), Docstring: „notwendige Bedingung; Abs 1 Schlussteil, Abs 5 Satz 2, Abs 12 nicht geprüft“.

## Klasse 3

3. **Verfahren.lean `widerspruchGewahrt`/`widerspruchsEnde` (§ 62 Abs 2, § 61 Abs 3).** Wird nach mündlicher Verkündung die schriftliche
   Ausfertigung verlangt, beginnt die Widerspruchsfrist „jedoch mit der Zustellung“. Der Docstring sagt nur „Verkündung oder Zustellung (`beginn`)“;
   `ausfertigungVerlangbar` braucht als `beginn` die Verkündung, der Widerspruch dann die Zustellung. Vorschlag: beides in die Docstrings.
4. **Verfahren.lean, Annahme (3), `behoerdenfristEnde`, `gerichtsfristEnde`.** Das AVG ist nur für Schulorgane ausgeschlossen (§ 61 Abs 1); für
   Schulbehörde und Verwaltungsgericht (§ 17 VwGVG) gilt § 33 Abs 2 AVG, außerdem EuFrÜb. „Ebenso offen“ begründen oder verschieben wie in Fund 1.
5. **Pruefungen.lean `gesamtStichtag`, `kompensationsnoteStichtag` (§ 69 Abs 9).** Die neuen §§ 33 bis 41 gelten ab Haupttermin 2017 oder nach
   Verordnung später, die alten weiter für Wiederholungen alter Prüfungen. Ab 2017 wird ohne diese Einschränkung geantwortet. Vorschlag: in
   „Geltungsbeginn“ nennen.
6. **Pruefungen.lean `arbeitStandStichtag` (§ 69 Abs 25).** Die alte Fassung des § 38 Abs 2 gilt auch für Wiederholungen früher begonnener
   Prüfungen. Docstring: `haupttermin` ist der Haupttermin der abschließenden Prüfung beim erstmaligen Antreten, nicht der einer Wiederholung.
7. **Aufnahme.lean `ordentlich`, `ausserordentlich`.** § 7 Abs 2 erlaubt die Ablehnung nach Kriterien, wenn nicht alle aufgenommen werden können;
   `.ja` sagt das nicht. Als „nicht modelliert“ steht Abs 2 da; im Docstring ergänzen „Platzgründe (§ 7 Abs 2) nicht geprüft“.

## Klasse 4

8. `je_zehn_kein_ende`, Docstring: ergänzen „ohne den Fall HLPS ohne Praktikumsnachweis“ (Satz hat `pflegeOhneNachweis = false`).
9. `frage_fernbleiben`: Bedingung „ohne zulässige Zurücknahme des Antrags“ fehlt in der Frage.
10. `versaeumnisfolge`: Lesart „mit Verschulden `none`“ auch unter „Annahmen“ im Kopf führen (§ 27 Abs 2 Satz 2 „im genannten Ausmaß“ ließe
    sich auch als `nichtZuBeurteilen` lesen).
11. § 27 Abs 1 verweist auf „§ 13 Abs. 4“ statt Abs 5 (im Kopf vermerkt): nach AGENTS 8a nach Prüfung der Fassungsgeschichte ein Kandidat für
    `site/fehler/`.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Fristende am Wochenende | Widerspruch, Ausfertigungsverlangen und Frist zur Rechtfertigung rücken nach Art 5 EuFrÜb (wie `SchUG.Widerspruch`); Sätze, Frage, Befund und Übersichtszeile angepasst. Entscheidungs- und Prüfungsfristen bleiben `offen`, im Kopf bzw. Docstring begründet |
| 2 `externistenZulassung` | in `externistenZulassungVoraussetzungen` umbenannt, Docstring nennt das Nichtgeprüfte |
| 3 Fristbeginn bei verlangter Ausfertigung | im Docstring von `widerspruchsEnde` |
| 4 AVG für Schulbehörde | Docstring `behoerdenfristEnde`, Annahme (3) |
| 5, 6 § 69 Abs 9 und Abs 25 | Geltungsbeginn und Docstring ergänzt |
| 7 bis 10 | Docstrings, Annahme (4) und Frage ergänzt |
| 11 Verweis in § 27 Abs 1 | unverändert: im Kopf genannt, Fassungsgeschichte nicht geprüft, daher keine Fehlerseite |
