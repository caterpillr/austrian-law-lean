# Zweitprüfung vor dem PR: Forstgesetz 1975

Frischer Prüfer (KI), nur Gesetzestexte und Diff.

## Zweitprüfung ForstG §§ 14, 15, 15a, 17a, 80, 81, 85, 86, 91, 92 (30. Dezember 2026)

Nur gelesen (kein Build, kein RIS). Eigene Grenztage stimmen mit den Sätzen überein: § 91 (Einlangen 2.3.2026, Fällen ab 14.4.), § 92 (letzter Tag 2.3.2031),
§ 17a (Ende der sechs Wochen 13.4.2026; ein Jahr bis 2.3.2027). Die Fragen halten dem Gesetzestext stand. Geprüfte Altfassungswerte (6/10, drei Jahre, lit b ohne Kurzumtrieb, § 80 ohne Abs 3a) stimmen.

## Funde

**1. Klasse 1 – `ForstG/Deckungsschutz.lean`, `bescheidAusserKraft`: Frühjahr 2020 fehlt, falsches `nein`.**
§ 2 1. COVID-19-JuBG (`NOR40221458`, im Repo in `AHG/Haftung.lean` zitiert): die Zeit vom 22.3. bis 30.4.2020 wird in die Zeit, „in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet“.
§ 14 Abs 1 Satz 4 ist ein Antrag beim Bezirksgericht. Beispiel: Rechtskraft 1.6.2019, Antrag 30.6.2020: Modell `nein`; mit 40 Tagen Verlängerung läuft die Frist bis 13.7.2020.
Fix: `GrundverkehrFrist.antragsfrist rechtskraft (Datum.plusJahre rechtskraft 1) antrag` verwenden (ergibt dort `offen`), dazu Satz und Lesart.

**2. Klasse 1 – `ForstG/Teilung.lean`, `antragRechtzeitig` und Lesart 4: 2020 nur für Fristenden im Fenster behandelt.**
Eine Frist, die über das Fenster hinwegläuft und später endet, wird ebenso verlängert (§ 2 1. COVID-19-JuBG, Antrag beim Grundbuchsgericht) bzw. nach der eigenen Neubeginn-Überlegung neu gerechnet.
Beispiel: Eintragung 1.1.2018, Antrag 1.2.2021: Modell `nein`; mit 40 Tagen endet die Frist erst am 10.2.2021 (Neubeginn 1.5.2020: noch später). Das Modell sagt selbst, die Anwendung sei nicht gelesen, gibt aber ein festes `nein`.
Fix: Bedingung auf `beruehrt2020 eintragung ende` umstellen (dann `offen` bis 2.5.2023) oder `antragsfrist` mit `offen` bis zum Neubeginn-Ende; Satz für Ende 2021. Lesart 4 neu fassen: der Halbsatz „konnte erst für Eintragungen ab 21. Juni 2013 zwischen 2016 und 2020 enden“ ist falsch (Fristen enden auch danach).

**3. Klasse 2 – `ForstG/Faellung.lean`, `ausnahme81` (`.missverhaeltnis`): Abweisungsgrund aus § 81 Abs 5 fehlt.**
„Ergeben die hiezu durchgeführten Erhebungen, daß diese Maßnahmen geeignet sind, die angegebenen Zwecke zu erreichen, so hat sie die Behörde im Bewilligungsbescheid als Auflagen vorzuschreiben, andernfalls ist der Antrag abzuweisen.“
Das Modell liefert bei bestehendem Missverhältnis `zuBewilligen`, auch wenn die angegebenen Maßnahmen ungeeignet sind. Kopf und Tag nennen Abs 5 nur als „Inhalt des Bescheides“.
Fix: zweite Wertung `massnahmenGeeignet` in `.missverhaeltnis` (mit `Wertung.und`), Satz „ungeeignet → `.nicht`“, `@key p81/abs5`; Kopfzeile anpassen.

**4. Klasse 3 – `Faellung.fiktionNach91` und `Rodungsanmeldung.anmeldung`, `verlaengertBis`.**
§ 91 Abs 2 verlängert eine laufende Frist, „Hievon ist der Antragsteller durch Bescheid in Kenntnis zu setzen.“ Das Modell nimmt jedes Datum an, auch von einem erst nach Fristablauf zugestellten Bescheid.
Fix: im Docstring als Annahme nennen (Bescheid innerhalb der sechs Wochen zugestellt) oder Zustelltag als Eingabe.

**5. Klasse 3 – `Faellung.fiktionNach91`, `entschieden`.**
Ob die Behörde „eine Entscheidung“ innerhalb der Frist trifft, hängt am Erlassen (Zustellung), nicht am Bescheiddatum. Fix: Docstring „am Tag `e` erlassen (zugestellt)“.

**6. Klasse 4 – `Teilung.lean`, Rechtsprechung zu OGH 5 Ob 739/80.**
Der Rechtssatz stammt von 1981 (frühere Fassung) und sagt nur, gegen die NÖ Grenzen bestünden keine Bedenken. „Landesrecht kann also … eine Breite verlangen“ als eigenen Schluss zur damaligen Rechtslage kennzeichnen.

**7. Klasse 4 – `Faellung.litB`.**
Kahlfläche und ungesicherte Verjüngung werden nie zusammengezählt (3000 + 1999 + 1999 m² → `nein`, so auch im Satz `halbes_hektar`). Das ist eine Lesart von „die danach entstehende gesamte unbestockte Fläche oder …“; als Lesart nennen oder diesen Fall `offen` lassen.

**8. Klasse 4 – `site/beitraege/fristen/ForstG.md`.**
Zeile 2: „Einlangen Ihres Ansuchens“ meint die Anmeldung; es fehlt, dass erst nach sechs Wochen ohne Mitteilung gerodet werden darf (§ 17a Abs 1 Z 3). Zeile 1 ist in Ordnung; „rückt nicht“ ist die Lesart 3 des Moduls.

## Ergebnis

Klasse 1: 2 (Funde 1, 2; beide nur für Sachverhalte um 2020). Klasse 2: 1 (Fund 3). Klasse 3: 2. Klasse 4: 3.
Für den geltenden Stand außerhalb der Übergangsfälle 2020 kein Klasse-1-Fund; die neuen Sätze sind nicht leer und decken ihre Docstrings.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `bescheidAusserKraft` rechnet über `GrundverkehrFrist.antragsfrist` (Frühjahr 2020 offen), mit Grenzfall. |
| 2 | `antragRechtzeitig`: jede Frist, die das Frühjahr 2020 berührt, ist für sonst verspätete Anträge bis 2. Mai 2023 offen; Lesart neu gefasst. |
| 3 | Eignung der Maßnahmen (§ 81 Abs 5 Satz 2) ist eine zweite Wertung in lit c. |
| 4, 5 | Zustellung innerhalb der Frist und Erlassung als Annahmen im Docstring. |
| 6 | Als eigener Schluss zur damaligen Rechtslage gekennzeichnet. |
| 7 | Lesart im Docstring von `litB` genannt. |
| 8 | Wartezeit von sechs Wochen in der Zeile ergänzt. |
