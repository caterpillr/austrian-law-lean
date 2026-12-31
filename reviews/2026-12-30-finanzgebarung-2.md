# Review: Finanzgebarung (K-SpvG mit DV, Vbg SpekVG, Oö. FGSVG mit Bundesschatz-VV)
**Datum:** 30. 12. 2026, nach `.agents/skills/semantische-pruefung/SKILL.md`. Nichts gebaut; Gegenbeispiele von Hand aus den Definitionen.
**Vorgehen:** Vor der Einsicht in die Modelle beantwortete die Prüfung die Fragen und Grenztage aus dem Gesetzestext.
**Klassen:** 1 = falsches Ergebnis/falsche Aussage; 2 = unrichtige Begründung/fehlende Bedingung; 3 = Formulierung.

## Klasse 1
1. `KtnSpvG/Gesetz.lean`, `dvAusnahme` (mit `Traeger.gemeinde`): § 3 Abs 1 Z 1 DV gilt nur für „Gemeinden mit weniger als 5.000 Einwohnern“, `.gemeinde` umfasst aber auch Gemeindeverbände (nur Z 2). Verband, `einwohner := 4000`, 10 Kapitalmarktdarlehen ohne Genehmigung: Modell `ja`, richtig `nein`; damit auch `vierAugenSteht` `ja`. **Vorschlag:** eigener Trägerfall oder Feld für den Verband.

## Klasse 2
2. `VbgSpekVG`/`OoeFGSVG`, `veranlagungSteht`, `darlehenZweckSteht`: Strategische Unternehmensbeteiligungen sind keine Veranlagung (§ 2 Abs 1 lit c Z 3, 6 bzw. Z 3 lit c, f). Weder Eingabe noch Annahme nennt das; wer sie als `.andere` mit `verordnung := nein` einordnet, bekommt `nein`, ein Kredit dafür wirkt wie „zum Zweck der Veranlagung“. Kärnten nennt seine Ausnahme (§ 2 Abs 2) in den Annahmen.
3. `KtnSpvG`, `berichtRechtzeitig`: keine Grenze zum Inkrafttreten (§ 15 Abs 1). `.land 2016 ⟨2017, 7, 1⟩ = some nein` für eine Pflicht, die es nicht gab; auch Geschäftsjahr 2017 (`ktnspvg_bericht_grenzen`) wird wie pflichtig gerechnet. Der Kopf sagt `offen` für Zeiten davor zu. **Vorschlag:** vor Geschäftsjahr 2018 `offen`.
4. `VbgSpekVG`, `veranlagungSteht` `.gemischterFonds` und `Fragen`, `frage_vorarlberg_fonds`: `nein` bei 69 % auch mit `verordnung := ja`, obwohl § 6 Abs 2 weitere Formen zulassen kann und solche Verordnungen nicht gelesen sind. Antwort „Nein“ braucht den Vorbehalt (oder `verordnung` auch bei verfehlter Listenform).
5. `uebergangRollierung` (alle drei): „Anschlussfinanzierung oder risikoreduzierende Absicherung“ „im direkten Zusammenhang“ ist keine Eingabe; `vorInkraft` sagt nur dem Namen nach „altes Geschäft“, ohne Doc am Parameter. Ein neues, bloß irgendwie verknüpftes Geschäft erhält mit späterem Endtermin `ja`. **Vorschlag:** Eingabe oder ausgewiesene Annahme.

## Klasse 3
6. `KtnSpvG` (ebenso Vbg, Oö), `uebergangRollierung`: bis zum gesetzlichen Endtermin `offen` (Anpassung läuft), innerhalb eines späteren Endtermins `ja`, obwohl dieselbe Bedingung läuft.
7. `abschlusspruefungBestaetigungFestgestellt`: „Geschäftsjahr 2025“ als Beginn ab 1. 1. 2025 ist bei abweichendem Geschäftsjahr eine Lesart, nicht genannt.
8. `frage_ooe_bundesschatz`: „Ja“ ohne Hinweis, dass §§ 3 und 8 (Risikoarmut, Prüfung) daneben gelten.
9. Prüfblatt: § 2 K und § 2 Vbg als „ohne Wirkung“ ist falsch (Ausnahmen für strategische Beteiligungen ändern Ergebnisse, Befund 2). Oö § 12 nochmals gelesen: zutreffend.

## Geprüft
* Alle neun Fragen stimmen mit meinen Antworten aus Schritt 1 überein (Vorbehalte: Befunde 4, 8).
* Grenztage 31. 12. 2017/2019, 1. 7. 2025, 1. 5. 2021, 12. 5. 2026 (RIS: Inkrafttreten Oö. VV), Wochenend- und Feiertagsfrist: ohne weiteren Fund.
* Judikatur „Spekulationsverbot“ (Justiz-Rechtssätze) wiederholt: 0 Treffer.
* Früheres Review (`finanzgebarung-1`): die Befunde 1 bis 24 sind behoben bzw. als Lesart ausgewiesen; Befund 11 (Befundzeile) ebenfalls.

## Erledigung

| Befund | Erledigt |
|---|---|
| 1 | Eigener Trägerfall `gemeindeverband`; die Ausnahme für kleine Gemeinden gilt nur für `gemeinde`, mit Grenzbeispiel. |
| 2 | Annahme in beiden Modulköpfen: Strategische Beteiligungen sind keine Veranlagung. |
| 3 | `berichtRechtzeitig` gibt für Geschäftsjahre vor 2018 `offen`. |
| 4 | Docstring und Frage nennen den Vorbehalt der Verordnung nach § 6 Abs 2. |
| 5 | Eingaben `anschlussZuAltgeschaeft` (Wertung) und `anpassung` mit Beschreibung am Parameter, in allen drei Modulen. |
| 6 | Vor und nach dem gesetzlichen Endtermin hängt das Ergebnis gleich an der Anpassung (`anpassung`). |
| 7 | Lesart zum Geschäftsjahr 2025 im Docstring genannt. |
| 8 | Die Antwort nennt §§ 3 und 8. |
| 9 | Prüfblatt zu § 2 berichtigt. |
