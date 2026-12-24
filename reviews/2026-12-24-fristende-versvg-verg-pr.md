# Gegenprüfung: Fristende an freien Tagen, VersVG §§ 5c, 6, 96 und VerG § 7

Nach `semantische-pruefung`. Nur gelesen: kein Bau, keine RIS-Abfrage. Grundlage: Diff, betroffene Module, `Grundlagen/Fristende.lean`.
Keine Rechtsauskunft.

## Ergebnis

Klasse 1 (verdrehte Richtung, Rundung): nichts. Klasse 2 (sachlicher Widerspruch in Code oder Rechnung): nichts.

Grenzfälle, zuerst aus dem Normtext bestimmt, dann mit dem Modell verglichen (Übereinstimmung, soweit die Anwendung der allgemeinen
Verschiebung gilt): Ende Sa/So/Feiertag rückt (10. 10. 2026 auf 12. 10.; 24. 10. 2026 über den 26. 10. auf 27. 10.; 7. 3. 2027 auf 8. 3.);
24. 12. und 31. 12. rücken als Werktage nicht, 25./26. 12. rücken; Karfreitag 26. 3. 2027: bis 26. 3. ja, 27. bis 30. 3. offen, ab 31. 3.
nein; Schalttag: Beschluss 29. 2. 2028 endet 28. 2. 2029; Erklärung vor Fristbeginn gilt als rechtzeitig (unverändert).
Ein bloßer Zeitablauf wird nicht verschoben (§ 96 Abs 2 Satz 2); alle verschobenen Enden hängen an einer Erklärung oder Klage.
Feststehende Ausschlüsse (Abs 7, unverschuldet, Folge auch bei rechtzeitiger Kündigung keine, Frist nach Abs 2 schon abgelaufen)
ergeben nicht `offen`.

## Klasse 3: Behauptungen weiter als die Sätze oder alter Stand

1. `site/befunde.md`, Punkt ‚Rücktritt und Kündigung im Versicherungsvertrag‘: Der erste Satz sagt weiter „für jeden Beginn liegt im Modell
   der letzte Tag der Rücktrittsfrist 14 Tage (30) nach dem späteren der Tage“. Das ist falsch, sobald das Ende rückt: Informationen am
   10. 10. 2026, letzter Tag 27. 10. (`b + 17`), Beispiel in `VersVG/Beendigung.lean`. Vorschlag: „rechnerisch 14 Tage; fällt dieser Tag
   auf Samstag, Sonntag oder Feiertag, der nächste Werktag“.
2. `VersVG/BeendigungAllaussagen.lean`, Kopf, Punkt ‚Der letzte Tag der Frist im Modell, scharf für jeden Beginn‘: „am Tag `b + 14`
   rechtzeitig und am Tag danach verfristet, wenn die Informationen vollständig sind …“. Die Einschränkung steht nur in der Klammer davor,
   der Titel behauptet weiter einen letzten Tag `b + 14` für jeden Beginn. Ebenso ‚Zählweise der Rücktrittsfrist‘ („wo der letzte Tag im
   Modell liegt“): `rechtzeitig_am_letzten_tag` zeigt jetzt nur „bis `b + n` rechtzeitig“, nicht, dass dort die Frist endet.

## Klasse 4: kleinere Unschärfen

3. `VersVG/BeendigungAllaussagen.lean`, Kopf: „bei einem freien Tag: dem nächsten Werktag … sicher möglich“ gilt am Karfreitag nicht
   (`moeglich_bis_erloschen` geht nur bis `frueh`, also bis zum Karfreitag selbst). Beim § 96-Punkt und bei `verfristet_am_tag_danach` ist
   „kein freier Tag“ weiter als die Hypothese `fristEnde … = .am …` (der Karfreitag ist kein Feiertag, das Ende trotzdem nicht `.am`).
4. `VersVG/Obliegenheit.lean`, Feld `Verletzung.kuendigung`: „Tag der Kündigung durch den Versicherer“; `kuendigungRechtzeitig` versteht
   darunter jetzt den Tag des Zugangs (RS0122645). Docstring angleichen.
5. `VersVG/Beendigung.lean`, Annahme 1: „RS0024393 betrifft nur den Termin selbst“. Der Rechtssatz steht weder mit Wortlaut noch mit Abfrage
   unter ‚Rechtsprechung‘; seine Reichweite ist im Repo nicht prüfbar (nicht geprüft). Zitat ergänzen oder den Halbsatz streichen.
6. `VersVG/Beendigung.lean`, `verbraucherKuendigungZulaessig` (§ 8 Abs 3, unverändert): Die Gegenlesart der Zurückrechnung ist genannt, aber
   das Ergebnis bleibt `Bool` ohne Beispiel, das den Unterschied zeigt. AGENTS.md verlangt bei Rückwärtsfristen `offen` oder einen solchen Satz.
7. Außerhalb des erklärten Umfangs, im geänderten Modul: `KHVG/Obliegenheit.lean`, `anzeigeRechtzeitig` (Wochenfrist nach § 6 KHVG,
   vorwärts, mit Erklärung des Versicherungsnehmers) rechnet weiter „keine Werktagsverschiebung“ und gibt am Montag nach einem
   Sonntagsende `false`. Ebenso die Monatsfristen in `KHVG/Laufzeit.lean`. Folgearbeit (#932), kein Hindernis.

Sonst geprüft ohne Fund: `VerG/Mitgliedschaft.lean` (Sätze, `wirkung`, Kopf), beide neuen und alten Fragen, `Faelle/UrlaubKreta.lean`,
`Fragen/VersicherungReise.lean` (`frage_sicherheitsschloss`), `CORRECTIONS.md`; RS0017537, RS0017550, RS0122645 werden nur als Anwendung
der allgemeinen Regel geführt, und die Köpfe sagen das.

## Erledigung

| Nr | Was geschah |
| --- | --- |
| 1, 2 | `site/befunde.md` und Kopf von `VersVG/BeendigungAllaussagen.lean`: rechtzeitig bis zum Tag b+14 bzw. b+30; „am Tag danach verfristet“ nur, wenn das Ende nicht rückt. |
| 3 | Kopf und Docstring nennen Samstag, Sonntag, Feiertag und Karfreitag getrennt. |
| 4 | Feld `Verletzung.kuendigung`: Tag des Zugangs. |
| 5 | RS0024393 in `VersVG/Beendigung.lean` mit Wortlaut; am 24. Dezember 2026 im RIS nachgelesen. |
| 6 | Beispiel zur Gegenlesart der Zurückrechnung nach § 8 Abs 3 an einem Feiertag. Die Funktion selbst bleibt unverändert (vorbestehend). |
| 7 | Nicht Teil dieses Beitrags; Issue #932 bleibt offen. |
