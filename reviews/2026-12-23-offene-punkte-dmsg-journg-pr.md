# Semantische Prüfung: offene Punkte DMSG § 37 (Verjährung) und JournG

Stand: 23. Dezember 2026. Geprüft wurde nur der Diff zu `DMSG/Strafen.lean`, `JournG/*.lean` und den zugehörigen Fragen
gegen DMSG § 37 (`NOR40261044`), die frühere Fassung (`NOR40152005`), VStG § 22 (`NOR40147707`), §§ 31, 32 VStG (Zitate
in `VStG/Verjaehrung.lean`), IO § 25 (`NOR40236896`) und JournG §§ 3, 4, 8, 10, 14, 16, 19, 20, 22. Die Rechtssatz-Zitate
»…« zu RS0120259, RS0134935 und Ro 2025/04/0007 (J15) stimmen mit dem RIS überein. Build und Gate wurden nicht gefahren.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde. Die Fristgrenzen (Jahres-, Dreijahres-, Höchstfrist, 14 Tage, eine Woche, drei Tage) und ihre Beispiele
gehen auf.

## Klasse 2 (Widerspruch zum Rechtstext)

1. **`DMSG.Strafen.verjaehrungAbs9`: feste Antwort für Taten vor dem 1. September 2024.** Die Funktion nimmt jedes
   `beendet` an und wendet die Fassung BGBl. I Nr. 41/2024 an. Bis 31. August 2024 verschob § 37 Abs 7 DMSG
   (`NOR40152005`) nur den Beginn der Frist des **§ 31 Abs 2** VStG, und nur für die Abs 2 bis 4; die Jahresfrist des
   § 31 Abs 1 lief ab der Tat. Beispiel: Tat beendet am 1. Juni 2023, keine Verfolgungshandlung, Kenntnis erst 2028,
   Straferkenntnis 2027: Die Funktion gibt `nichtVerjaehrt`, nach der damaligen Fassung war seit Juni 2024
   Verfolgungsverjährung eingetreten. Der Kopf nennt das Übergangsrecht unter „Nicht modelliert“, aber „nicht
   modelliert“ darf nicht als Ergebnis erscheinen. Vorschlag: für `beendet` vor dem 1. September 2024 einen eigenen
   Ausgang (`offen` oder „nicht modelliert“), mit Beispiel am 31. August und 1. September 2024.

## Klasse 3 (überzogene Behauptungen)

2. **`Fragen.Journalisten.frage_insolvenzverwalter_frist`:** Im
   Docstring steht nach der Aufzählung aller Annahmen „sonst sechs Monate nach § 10 JournG“. Das gilt nur, wenn die
   Annahme „keine Auflassung“ fehlt. Bei einem längeren Kollektivvertrag (etwa vier Monate) oder wenn § 25 Abs 1 IO
   nicht greift, folgt nicht § 10. Vorschlag: „wird sie aufgelassen, sechs Monate (§ 10 JournG)“.
3. **`JournG/Kuendigung.lean`, Befunde zu `feststehend_none_gdw`:** „Von der Zählung des § 4 hängt die Frist genau
   zwischen dem fünften und dem vierzehnten vollendeten Jahr ab“ gilt nur für die gesetzliche Frist des § 4 allein. Bei
   Auflassung (§ 10) sind es im fünften bis siebenten Jahr nach beiden Zählungen sechs Monate, und eine längere
   Vereinbarung kann den Unterschied ebenfalls aufheben. Vorschlag: „die gesetzliche Frist des § 4“.

## Klasse 4 (kleinere Unschärfen)

4. `fristInsolvenzverwalter` rechnet mit der frühen Zählung des § 4 (`kuendigungsfristMonate`) und gibt im 5. bis
   13. Jahr eine feste Zahl; sein Docstring nennt diese Lesart nicht.
5. `fristInsolvenzverwalter` und „Nicht modelliert“ sagen nichts zu „unter Bedachtnahme auf die gesetzlichen
   Kündigungsbeschränkungen“ (§ 25 Abs 1 IO). § 3 Abs 1 ArbVG wird im Docstring inhaltlich wiedergegeben, ohne
   Dokumentnummer in diesem Modul.
6. Modultabelle in `DMSG/Strafen.lean`: `geraetGesondert_offen_gdw` und `hoechstfrist_endgueltig` entfalten im
   Wesentlichen die Definition und stehen als Schlüsselsätze da.
7. `frage_denkmal_verjaehrung`: Der zweite Prüftag (Straferkenntnis am 2. Juni 2026) liegt vor der Kenntnis des
   Bundesdenkmalamtes (2028); ein Straferkenntnis ist dann kaum denkbar. Die Frage rechnet mit `kalender2026` bis 2030,
   obwohl der Kalender nur 2026 und 2027 abdeckt (`argKalender` wäre richtig; am Ergebnis ändert sich an diesen Tagen
   nichts).
8. `hinterlegungRechtzeitig`: Der Docstring nennt Samstag, Sonntag, Feiertag, die Rechnung rückt auch am Karfreitag und
   24. Dezember (der Modulkopf sagt es).
9. `FreieMitarbeiter.lean`, „Nicht modelliert“: Die unverschobene Jahres- und Dreimonatsfrist des § 22 Abs 1 heißt
   „Lesart“, die Gegenlesart ist nicht genannt.

## Issue #1154, Punkte zum JournG

| Punkt | Stand |
| --- | --- |
| Lesart der Kündigungsfristen nur im Docstring | Beantwortet: `kuendigungsfristFeststehend`, `feststehend_none_gdw` (den Unterschied zeigte schon `lesarten_zaehlung`). Die Ergebnisfunktionen rechnen weiter fest mit der frühen Zählung (Punkt 4). |
| Konkursfall an IO § 25 nicht nachgelesen | Beantwortet für die Frist des Verwalters (`fristInsolvenzverwalter`); Zeiträume, Austritt und Abs 1a bis 4 sind als nicht modelliert ausgewiesen. |
| 14 Tage, 1 Woche, 3 Tage, 1 Jahr, 3 Monate nicht verschoben | 14 Tage, 1 Woche, 3 Tage: beantwortet (`Fristende.rechtzeitigMitOderOhneVerschiebung`, `offen` im Band). 1 Jahr und 3 Monate: bewusst nicht verschoben und so begründet, nicht über `Grundlagen/Fristende` (Punkt 9). |
| `wirtschaftlicheAbhaengigkeit` nur teilweise durch Satz gezeigt | Beantwortet: `abhaengigkeit_aendert_gdw` (Äquivalenz für alle Eingaben, nachgeprüft). |
| `erklaerung_grenze` und `anzeigeRechtzeitig` behandeln Vortag bzw. Ende als `false` | Beantwortet: beides `offen`. |

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 (Klasse 2, Altfälle) | `verjaehrungAbs9` gibt für vor dem 1. September 2024 beendete Taten `altfallNichtModelliert`; Grenzbeispiel `abs9_altfall_grenze`. |
| 2 (Frage zur Verwalterfrist) | „sonst sechs Monate“ auf die Auflassung beschränkt. |
| 3 (Befund zur Zählung) | Auf die gesetzliche Frist des § 4 beschränkt. |
| 6 (Modultabelle DMSG) | Die zwei entfaltenden Sätze aus der Modultabelle genommen. |
| 4, 5, 7, 8, 9 (Klasse 4) | Nicht geändert: Darstellung, kein Ergebnis betroffen. |
