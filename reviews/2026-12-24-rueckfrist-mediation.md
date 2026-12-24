# Review: Rückfrist des § 13 Abs 2 ZivMediatG

## Eigene Antworten vor dem Blick auf Modell und Diff (nur Wortlaut)

| Ende der Eintragung | drei Monate davor | ja bis | offen | nein ab |
| --- | --- | --- | --- | --- |
| 15.6.2031 | Sa 15.3.2031 | Fr 14.3. | 15.3. | 16.3. |
| 15.6.2026 | So 15.3.2026 | Fr 13.3. | 14. und 15.3. | 16.3. |
| 26.6.2027 | Karfreitag 26.3.2027 | Do 25.3. | 26.3. | 27.3. |
| 24.3.2028 | Fr 24.12.2027 | Do 23.12. | 24.12. | 25.12. |
| 15.6.2032 | Mo 15.3.2032 | Mo 15.3. | keiner | 16.3. |

Grundlage: § 33 Abs 2 AVG spiegelbildlich und „keine Wirkung des freien Tags“ als zwei Lesarten; § 903 Satz 3 ABGB spiegelbildlich liegt
dazwischen; Art 5 EuFrÜb gilt nicht (Art 1 Abs 1 letzter Satz).

## Ergebnis

`antragRechtzeitigW`, `fenster_freier_tag` und `fenster_karfreitag_heiligabend` stimmen mit allen Grenztagen oben überein. Kein Fund der
Klassen 1 und 2. Die Zeile in `CORRECTIONS.md` trifft zu (alt `ja`, neu `offen` genau an den genannten Tagen; `antragRechtzeitig`
unverändert). Die Docstrings von `antragSpaetEnde`, `antragRechtzeitigW` und der beiden Fenstersätze sagen nicht mehr, als bewiesen ist.
Außerhalb von `ZivMediatG/Eintragung.lean` wurde im Modell und unter `site/` keine Stelle gefunden, die die alte Antwort behauptet (gesucht
nach den Namen der Deklarationen und nach dem Modul). Die Zeile vom 18. 12. 2026 in `CORRECTIONS.md` beschreibt den damaligen Stand.

Die Rechtssätze des VwGH zu § 13 ZivMediatG (Ra 2020/03/0048 L01 und L02, 2006/06/0220 X01) und die Texte zu Ra 2020/03/0048 und
2006/06/0220 wurden nach dem freien Tag am Fristende und nach der Einordnung der Frist durchsucht: nichts gefunden.

## Funde

### 1. Klasse 3: `antragZulaessig` sagt an offenen Tagen weiter fest „zulässig“

`AustrianLawLean/ZivMediatG/Eintragung.lean`, `antragZulaessig`, `antrag_zulaessig_grenzen`, `antragRechtzeitig`.

`antragZulaessig ⟨2031, 6, 15⟩ ⟨2031, 3, 15⟩ = true`, während `fenster_freier_tag` für denselben Fall `offen` beweist; ebenso am 14. und
15. 3. 2026 bei Ende 15. 6. 2026. Die Docstrings („Ein Antrag auf Aufrechterhaltung ist zulässig, wenn er im Fenster … liegt“; „Der Antrag
am letzten Tag des Fensters (15. 3. 2031) ist zulässig“) und der von `antragRechtzeitig` nennen die Lesart ‚keine Wirkung des freien Tags‘
nicht. Sie steht nur im Dateikopf und bei `fenster_grenzen`. Das Verhalten war schon vorher so, der Widerspruch zur `…W`-Sicht betrifft jetzt
mehr Tage (auch Samstag, Karfreitag, 24. Dezember).

Vorschlag: in diesen drei Docstrings je einen Halbsatz zur Lesart mit Verweis auf `antragRechtzeitigW`.

### 2. Klasse 4: Was `antrag` für ein Tag ist, steht nirgends

`antragRechtzeitig`, `antragRechtzeitigW`, Dateikopf. Unter der Prämisse der neuen Lesart (Verfahrensfrist, AVG) läge nahe, auch § 33 Abs 3
AVG zu prüfen: Die Tage des Postlaufs werden in die Frist nicht eingerechnet. Ein vor dem Fristende aufgegebener, danach eingelangter Antrag
wäre dann rechtzeitig. Wer als `antrag` den Tag des Einlangens eingibt, erhält `nein`. Ob § 33 Abs 3 auf eine zurückberechnete Frist passt,
ist nicht geprüft.

Vorschlag: im Dateikopf oder unter „Nicht modelliert“ sagen, welcher Tag gemeint ist und dass der Postlauf nicht gerechnet wird.

### 3. Klasse 4 (schon vorher vorhanden): An Monatsenden steht `ja`, wo die Rückrechnung zu spät ergibt

`spaetesterAntragSuche`, `antragRechtzeitigW`. Ende 30. 6. 2031: Das Modell antwortet für Montag, 31. 3. 2031, mit `ja`; drei Monate vom Ende
zurückgerechnet wäre der letzte Tag Sonntag, 30. 3. (spiegelbildlich Freitag, 28. 3.). Ende 28. 2. 2031: `ja` am 29. 11. 2030, rückgerechnet
28. 11. Der Dateikopf nennt die Vorwärtsrechnung als Lesart mit Abweichung an Monatsenden; die Gegenlesart führt aber kein Ergebnis auf
`offen`, und kein Satz zeigt den Unterschied. Nicht Teil dieser Änderung.

### 4. Klasse 4: Obere Grenze am Karfreitag ohne Satz

`fenster_karfreitag_heiligabend` zeigt für den 24. Dezember beide Seiten, für den Karfreitag fehlt `antragRechtzeitigW ⟨2027, 6, 26⟩
⟨2027, 3, 27⟩ = .nein`.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Klasse 3) | Docstrings von `antragRechtzeitig` und `antragZulaessig` nennen die Lesart ‚keine Wirkung‘ und verweisen auf `antragRechtzeitigW`. |
| 2 (Klasse 4) | Dateikopf: `antrag` ist der Tag des Einlangens (Annahme), § 33 Abs 3 AVG nicht modelliert. |
| 3 (Klasse 4) | Unverändert: Monatsenden bestanden schon vorher und sind im Dateikopf als Lesart benannt. |
| 4 (Klasse 4) | Fall 27. 3. 2027 = `nein` in `fenster_karfreitag_heiligabend` ergänzt. |
