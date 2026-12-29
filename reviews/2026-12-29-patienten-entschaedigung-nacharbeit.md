# Review: Patientenentschädigung Steiermark, Salzburg, Tirol, Nacharbeit (29. Dezember 2026, Stand 167a28ea3)

Geprüft: zuerst die drei Gesetzestexte (`state/topics/patienten-1/`) mit eigenen Grenzfällen, dann die drei Module `Entschaedigung.lean`, `Fragen/PatientenEntschaedigungLaender.lean`, `PRUEFBLATT.md` und das frühere Review.
`lake build AustrianLawLean.Fragen.PatientenEntschaedigungLaender --wfail` ist grün; Funde 1, 3, 4, 5 und 8 mit `#eval` nachgerechnet. Nicht gelaufen: RIS, ganzes Gate, Mutationstest. Keine `.lean`-Datei geändert.

## Eigene Fälle und Modell

| Fall (aus dem Text) | erwartet | Modell |
| --- | --- | --- |
| Stmk Abs 1, Kenntnis 10. 1. 2020: Eingang 10. 1. 2023 / 11. 1. 2023 / 21. 2. 2023 | ja / offen (Frühjahr 2020) / nein | gleich |
| Stmk Abs 2, Rechtskraft 15. 3. 2024: 16. 9. (15. 9. ist Sonntag) / 17. 9. 2024 | offen / nein | gleich |
| Stmk Abs 2 vor Fristablauf: Kenntnis 1. 6. 2018, Rechtskraft 1. 4. 2021, Eingang 2. 8. 2021 | ja | gleich |
| Sbg, Verfahren 2021, Kenntnis erst 1. 7. 2021: 30. 12. 2024 / 8. 1. 2025 | ja / nein | gleich |
| Sbg, Verfahren 1. 3. bis 1. 6. 2020, Kenntnis 1. 1. 2019: Eingang 11. 4. 2022 | nein | offen (Fund 1) |
| Sbg anhängiges Verfahren / Schaden am 31. 12. 2000 | nein / nein | gleich (Beispiele) |
| Tirol Umlauf, eine Zustimmung und ein Schweigen (ohne Vorsitz) | offen (Stimme des Vorsitzes) | nein (Fund 3) |
| Überweisung Jänner 2026: 28. 2. / 2. 3. / 3. 3.; Sbg 2025: 30. 5. / 1. 6. / 2. 6. 2026 | ja / offen / nein | gleich (Beispiele) |

Meine eigene Vorabnotiz zum langen Verfahren über das Frühjahr 2020 hatte die 40 Tage ebenfalls zusätzlich angesetzt; das war falsch (Fund 1).

## Klasse 1 (falsches Ergebnis)

1. `SbgPatEG/Entschaedigung.lean`, `bisEnde`/`fristZ2`: **Frühjahr 2020 wird doppelt ausgenommen**, wenn das Zivilverfahren den Zeitraum schon abdeckt. `verlaengertAntrag` setzt die rund 40 Tage auf das um die Verfahrenstage verlängerte Ende, obwohl dieselben Tage dort bereits fehlen.
   Kenntnis 1. 1. 2019, Verfahren 1. 3. bis 1. 6. 2020: Ende spätestens 4. 4. 2022 nach beiden Lesarten; Eingang 11. 4. und 2. 5. 2022 gibt `offen`, richtig `nein`.
   Kenntnis 3. 6. 2019, Verfahren 7. 1. bis 31. 12. 2020, Eingang 20. 6. 2023: `offen`, richtig `nein`.
   Abhilfe: nur die Tage des Zeitraums dazuzählen, die nicht schon in die Verfahrenszeit fallen (so zählt `AHG.Haftung.mitHemmung`). Beispiel dazu; dann stimmt auch PRUEFBLATT 2.

## Klasse 2 (Name, Behauptung oder Eingabe)

2. `TirPatEG`, `umlaufAngenommen`: § 9 Abs 4 erlaubt den Umlauf nur „in dringenden Fällen“. Das ist weder Eingabe noch ausgewiesene Annahme; ein nicht dringender Fall liefert `some true`. Ebenso fehlen Schriftform und Datum der Stimme.
3. Ebd., Docstring: „Mehrheit aller Mitglieder, denen der Antrag zugeleitet wurde“. Zugeleitet wird „allen übrigen Mitgliedern“, also ohne den Vorsitz; ob dessen Stimme zählt, sagt der Text nicht. Wer dem Docstring folgt, erhält bei [ja, Schweigen] `some false`, mit zustimmendem Vorsitz wären es zwei von drei. Lesart benennen oder Vorsitz als Eingabe mit `offen`.
4. `SbgPatEG`, `berichtRechtzeitig` (kein Stichtag) und `ueberweisungRechtzeitig` (Jahr ungeprüft): Jahr 1990 ergibt `ja`, obwohl das Gesetz erst seit 1. 6. 2002 gilt.
5. Köpfe `StmkPatEG` und `TirPatEG`: „Für Tage davor antwortet jede Funktion `offen`“ stimmt nicht. `abdeckungRestanspruch` und `rueckzahlungCent` haben keinen Stichtag; in Tirol antwortet `schadenNachStichtag` ab 2019, `ueberweisungRechtzeitig` ab 2001, `umlaufAngenommen` gibt `none`.
6. `SbgPatEG`, `sperre_schlaegt_frist` (und Befund „die Sperre schlägt die Frist“): Der Satz spricht nur über `zivilverfahrenFrei`, die Frist kommt nicht vor. Über `begehrenRechtzeitig` beweisen oder umbenennen.

## Klasse 3 (klein)

7. `SbgPatEG`, `Verfahren`: Es lässt sich nur ein Verfahren eingeben; das steht nirgends als Annahme.
8. Ebd.: Ein Ende vor dem Beginn wird nicht abgefangen (`von` 1. 6. 2024, `bis` 1. 2. 2024, Eingang 1. 3. 2024: `zivilverfahrenFrei` = `ja`).
9. `SbgPatEG`, „Nicht modelliert“: § 6 regelt Organe und Geschäftsstelle, keine ‚Entscheidung über das Ansuchen‘. § 5 Abs 4 (Verständigungspflicht) fehlt. `rueckzahlungCent` setzt § 5 Abs 1 um, aber § 5 steht weder in der Fassungszeile noch in der Stand-Übergabe.

## PRUEFBLATT.md und Übergabe

* Abschnitt 2, „Antragsfristen … sind bis zum verlängerten Ende `offen`“: in Salzburg mit Verfahren im Zeitraum wird über dieses Ende hinaus verlängert (Fund 1).
* Tabelle: „Tirol § 9 Abs 3, 4 modelliert“; von Abs 3 nur die einfache Mehrheit, nicht die Beschlussfähigkeit (so auch „Nicht modelliert“ im Modul).
* `uebergabe.json`, Feld `offen`: „Umlauf (Tirol § 9) nicht modelliert“ ist überholt. `PR.md` nennt sechs Fragen (es sind sieben) und lässt Stmk § 11, Sbg §§ 2, 11 und Tirol §§ 3, 9, 14 aus.
* Die Module stehen nicht in `AustrianLawLean.lean` und `site/module.md`; `module_erzeugen.py --pruefen` scheitert im Baum (vermutlich Sache der Integration, aber vor dem Gate nötig).

## Früheres Review (p1229-4)

Funde 1, 2, 4 bis 12 sind behoben; 3 ist begrenzt, mit dem Rest aus Fund 1 oben. 13: der beanstandete Satz steht nicht mehr in `site/befunde.md`. 14: im Wesentlichen behoben.
Noch offen: aus 15 `sperre_schlaegt_frist` (Fund 6); aus 16 keine Zeile in `site/fristen.md` für die Antragsfristen (Stmk, Sbg) und Rechtsprechung nur nach Titel gesucht.

## Erledigung

* 1: `bisEnde` zieht die Tage des Zeitraums ab, die schon in der Verfahrenszeit liegen (`doppelt2020`); beide Fälle als Beispiel (`nein`).
* 2, 3: `umlaufAngenommen` nimmt `dringend` und `vorsitz` als Wertung, `Stimme` verlangt Schriftform mit Datum; Ergebnis `Wertung`, bei Abweichung zwischen „mit“ und „ohne Vorsitz“ `offen`. Zuleitung mit Frist steht als Annahme im Docstring.
* 4: Jahre vor Inkrafttreten geben `offen`; `berichtRechtzeitig` (Salzburg) hat einen Stichtag.
* 5: Köpfe nennen genau, was davor `offen` ist.
* 6: `sperre_schlaegt_frist` spricht über `begehrenRechtzeitig`.
* 7: Höchstens ein Verfahren steht als Annahme im Kopf. 8: Ende vor Beginn gibt `offen`.
* 9: „Nicht modelliert“ berichtigt, § 5 (`LSB40015870`) in Fassungszeile und Übergabe.
* Aus dem früheren Review 16: Die Zeilen für `site/fristen.md` stehen in `UEBERSICHT.md`; Rechtsprechung wurde nun mit Suchworten gesucht (kein Fund, der eines der Gesetze auslegt).
