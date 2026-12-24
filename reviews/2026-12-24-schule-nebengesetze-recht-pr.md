# Rechtsreview schule-nebengesetze (SchVG, SchUG-BKV), 24. 12. 2026

Keine Rechtsauskunft. Blind gegen die Gesetzestexte beantwortet, dann mit Modell und Fragen verglichen. Kein RIS, kein `lake`.

## Ergebnis

Kein Fund der Klasse 1. Alle elf Antworten und alle Randtage stimmen mit der Blindfassung überein. Offen sind die Punkte unten.

| Frage / Randtag | Blind | Modell |
|---|---|---|
| 13 / 15 Mitglieder | Nein (nicht durch 3 teilbar) / Ja, wenn die Verordnung 15 bestimmt | gleich (ohne Verordnungsvorbehalt, F4) |
| Ausschreibung 21. 5. 2027 | Nein, spätestens Do 20. 5. (kein Feiertag) | gleich |
| Zustellbar erst 27. 5. | Offen: genau 21. Tag, Fronleichnam | gleich |
| Schulwechsel ohne Bereichswechsel | endet nicht (§ 7 Abs 3, § 20 Abs 2) | gleich |
| Auflage 20. 5. bis 2. 6. | Offen (mit Ausschreibungstag 2. 6., nach § 32 Abs 2 AVG 3. 6.) | gleich |
| Neubeginn nach Abmeldung / Abschluss | Ja / Nein (§ 5 Abs 1 Z 3) | gleich |
| 8 Semester: 9. / 17. Semester | Höchstdauer 16: steht nicht entgegen (Vorbehalt F1) / Nein | gleich |
| Zweite Wiederholung ohne Bewilligung | Nein (§ 28 Abs 1, 2) | gleich |

## Funde

**F1 (Klasse 3) `weiterbesuchUeberschreitetHoechstdauer`, Befund 1, `frage_neuntes_semester`.** § 32 Abs 1 Z 3 beendet schon mit dem Zeitpunkt, „in dem feststeht“, dass beim Weiterbesuch die Höchstdauer überschritten wird.
Das kann vor dem 16. Semester sein, wenn die offenen Module in den restlichen Semestern nicht mehr zu schaffen sind. Das Modell zählt nur die besuchten Semester, `false` wirkt also wie „nicht beendet“.
Vorschlag: als Lesart in die Annahmen und in die Docstrings („prüft nur, ob das nächste Semester noch innerhalb liegt; ob das Überschreiten schon früher feststeht, ist nicht geprüft“).

**F2 (Klasse 2) Dauer, Befund „nur nach einer Abmeldung“ und „einzige Beendigung“.** § 32 Abs 4 erlaubt Privatschulerhaltern weitere Beendigungsgründe. Diese stehen nicht in „Z 1 und 3 bis 7“ und lösen nach dem Wortlaut die Sperre nicht aus.
Vorschlag: „unter den sieben Gründen des § 32 Abs 1; vereinbarte Gründe nach Abs 4 sind nicht erfasst“.

**F3 (Klasse 3) `auflageAusreichend`.** Bei einem rechnerisch letzten Tag an einem Samstag (auch Karfreitag, 24. 12.) gibt das Modell `ja`, weil es nur § 903 ABGB prüft. Unter § 33 Abs 2 AVG liefe die Frist bis zum nächsten Werktag, ein Ende am Samstag reichte dann nicht.
Das SchVG (soweit im Text) sagt nicht, welcher Rahmen gilt. Beispiel: Ausschreibung an einem Samstag, Lesart B.
Vorschlag: Samstag zwischen beiden Rahmen `offen`, oder den Rahmen als Parameter, mindestens in Annahme 4 nennen.

**F4 (Klasse 3) SchVG, `## Nicht modelliert` und `frage_fuenfzehn_mitglieder`.** § 6 Abs 2 fehlt in der Liste: Die Zahl bestimmt die Bildungsdirektion durch Verordnung. „Ja“ heißt nur, dass 15 im gesetzlichen Rahmen liegt.
Vorschlag: § 6 Abs 2 nennen; Antwort ergänzen („wenn die Verordnung diese Zahl bestimmt“).

**F5 (Klasse 3) Wahltag 17. 6. 2027 (`beispielWahltag`, zwei Fragen).** § 7 Abs 1 verlangt die Zeit von Donnerstag der vorletzten bis Donnerstag der letzten Woche des Unterrichtsjahres.
Nach meiner Kenntnis des Schulzeitgesetzes (nicht vorgelegt, nicht geprüft) beginnen die Hauptferien 2027 am 3. bzw. 10. 7.; der 17. 6. läge dann in jedem Land davor. Annahme 6 sagt nur „nicht nachgewiesen“, die Fragen sagen nichts.
Vorschlag: in den Fragen „Rechenbeispiel; ob der Tag nach § 7 Abs 1 zulässig ist, ist nicht geprüft“, oder einen Termin im Fenster wählen (dann Randtage neu rechnen).

**F6 (Klasse 2) SchVG, Befund „Maßgeblich ist die mögliche Zustellung“.** „Wer sie erst an diesem Tag auf den Postweg gibt, hält das nicht ein“ ist eine Tatsachenbehauptung, die weder Text noch Modell trägt (Zustellung am selben Tag ist nicht ausgeschlossen). Vorschlag: Satz streichen.

**F7 (Klasse 2) Dauer, `## Nicht modelliert`, Novelle 105/2026.** Die Aufzählung der geänderten Bestimmungen ist unvollständig: § 69 Abs 25 Z 1 nennt auch § 33 Abs 5, § 37 Abs 1 (Z 8), § 65a Abs 1 und 3 und § 71. Bei § 34 Abs 2 Z 1 geht es in Z 2 um lit. c und d. Ergebnis (§§ 5, 28, 31, 32 unberührt) bleibt.
Vorschlag: ergänzen oder die Liste durch „ändert die Bestimmungen dieses Moduls nicht“ ersetzen.

**F8 (Klasse 4) Wortlaut.** „Der sechzehnte Semester“ (Befund 1, `hoechstdauer_grenze`) muss „das … Semester“ heißen. Befund 2 („keine Rechnung, die Einzelwerte nachzeichnet …“) ist unverständlich: auf den ersten Satz kürzen.
`mitglieder_drittel`: 31 ist kein Grenzbeleg, da auch nicht durch 3 teilbar (33 steht in `mitglieder_grenzen`).

## Prüfblatt und Rechtsprechung

- Nachgelesen: SchVG § 12, SchVG §§ 26 und 27, SchUG-BKV § 26. „no effect“ trifft zu (§ 12 Abs 1: Stimmzettel mit der Ausschreibung, ändert die Fristen nicht; § 26 SchVG: eigenes Funktionsende der Zentrallehranstalten, nicht modelliert).
- Prüfblatt Zeile § 38 (Klasse 4): § 6 Abs 1 Z 2 trat nach § 38 Abs 5 Z 1 schon mit der Kundmachung 2017 in Kraft, nicht am 1. 1. 2019. Der Modulkopf ist davon nicht betroffen.
- VwGH Ra 2017/22/0098 (J7a-06, Rn 31): Weder bei Kolloquien (§ 23) noch beim Wiederholen (§ 28) gebe es „eine Beschränkung etwa auf eine bestimmte Anzahl“. Der Zusammenhang ist die Häufung negativer Module.
  Der Kopf gibt das richtig wieder; „betrifft die Zahl der Module, nicht die Wiederholungen je Modul“ ist eine vertretbare eigene Einordnung (die Entscheidung zitiert § 28 Abs 1 „höchstens ein Mal“ selbst).
- R3-Seiten (Stichprobe): LVwG Wien gibt §§ 28 und 31 wieder; eine Auslegung von § 31 habe ich in den gesehenen Stellen nicht gefunden.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Annahme 6 in `SchUGBer/Dauer.lean`: früheres Feststehen der Überschreitung ist nicht geprüft. |
| 2 | Befund auf die sieben Gründe des § 32 Abs 1 eingeschränkt, § 32 Abs 4 genannt. |
| 3 | `auflageAusreichend` rechnet mit dem weitesten Rahmen (auch Samstag, Karfreitag, 24. Dezember offen). |
| 4 | § 6 Abs 2 unter „Nicht modelliert“ und in der Antwort zu 15 Mitgliedern. |
| 5 | Die Frage nennt den Wahltag als Rechenbeispiel; der Kopf sagt es in Annahme 6. |
| 6 | Satz gestrichen. |
| 7 | Liste der Änderungen durch BGBl. I Nr. 105/2026 nach § 69 Abs 25 Z 1 ergänzt. |
| 8 | Wortlaut berichtigt, Befunde neu gefasst, Docstring `mitglieder_drittel` berichtigt. |
