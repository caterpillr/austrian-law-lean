# Review Gemeindeordnungen, Mitbestimmung: Salzburg, Burgenland, Tirol (26. 12. 2026)

Gegenstand: `AustrianLawLean/{SbgGO,BgldGO,TirGO}/Volksrechte.lean` und die Abschnitte dazu in `Fragen/GemeindeVolksrechte.lean`.
Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: Fragen und Grenztage zuerst nur aus Gesetzestext, Fragetext und
Signaturen beantwortet, dann mit den Modellen verglichen. Zusätzlich gelesen: Bgld Gemeindevolksrechtegesetz (GVRG) §§ 1, 50 bis 55, 61.
Keine Rechtsauskunft.

## Klasse 1: falsch

1. `SbgGO/Volksrechte.lean`, `versammlungVerpflichtend` (auch `versammlungNachfristZuSetzen`), § 76 Abs 6 und 7 Sbg GdO: „Im Jahr 2020
   braucht keine Gemeindeversammlung (§ 11) durchgeführt zu werden“, ebenso 2021. Das gilt für den ganzen § 11, also auch für die
   beantragte Versammlung nach Abs 4. `versammlungVerpflichtend 200 2000 ⟨2020, 6, 1⟩` gibt `some .ja`. Der Kopf (‚Geltungsbeginn‘)
   beschränkt die Ausnahme zu Unrecht auf „§ 11 Abs 1“. Richtig: 2020 und 2021 `some .nein`, Kopf und Doc-Kommentar anpassen.

## Klasse 2: irreführend oder unvollständig

2. `Fragen`, `frage_bgld_quorum`, und `BgldGO`, `beschlussNichtWirksam`, ‚Befunde‘, ‚Lesarten‘: „was bei weniger gilt, sagt die
   Bestimmung nicht“, Antwort „Offen“. § 56 Abs 2 Bgld GemO verweist auf das GVRG, und dessen § 61 Abs 2 regelt es: Liegt ein Ergebnis nach
   Abs 1 (40 % und Mehrheit „Nein“) nicht vor, „erlangt der der Volksabstimmung unterzogene Beschluß des Gemeinderates“ nach Ablauf der
   Einspruchsfrist bzw. nach der Entscheidung über den Einspruch „Geltung“. Die Antwort auf die Frage ist also Nein. Richtig: bei möglichen
   Zahlen ohne Quorum oder Mehrheit `nein` (§ 61 GVRG zitieren, Zeitpunkt als nicht modelliert nennen), Frage und Befund ändern.
3. `BgldGO`, `abstimmungDurchzufuehren`: Ein schriftliches Verlangen von 25 % gibt `ja` ohne jede Frist. GVRG § 51 Abs 1: Anzeige von
   mindestens 5 % „innerhalb einer Woche nach Kundmachung des Gemeinderatsbeschlusses“; § 52 Abs 1: Antrag „innerhalb von zwei Monaten nach
   Kundmachung“. Ein verspätetes Verlangen erzwingt nichts. Richtig: rechtzeitige Anzeige und Antrag als Eingaben, oder die Einschränkung in
   Doc-Kommentar und Kopf ausdrücklich nennen.
4. `BgldGO`, `gegenstandZulaessig`: antwortet `some .ja` auch für Angelegenheiten des übertragenen Wirkungsbereichs. §§ 53 Abs 1 und 54
   Abs 1 (GVRG § 1 Abs 1) beschränken Initiative und Volksabstimmung auf „Angelegenheiten des eigenen Wirkungsbereichs“, § 52 Abs 1 die
   Befragung ebenso. Nur `befragungThemaZulaessig` hat die Eingabe. Richtig: `eigenerBereich` als Eingabe.
5. `SbgGO`, `abstimmungstagZulaessig`: prüft nur § 15 Abs 2 (drei Monate ab Kundmachung). Nach einem Misstrauensbeschluss ist „binnen zwei
   Monaten nach Beschlussfassung eine Bürgerabstimmung“ durchzuführen (§ 50 Abs 1 Satz 4). Beispiel: Beschluss 1. 9. 2026, Verordnung
   29. 9., Abstimmung Sonntag 13. 12.: das Modell gibt `ja`. Richtig: eigene Funktion für die Zweimonatsfrist oder Eingabe; dazu § 50 Abs 2
   Schlusssatz (Versammlung spätestens zwei Wochen vorher) und Abs 3 und 4 (Folge des Ergebnisses) unter ‚Nicht modelliert‘ nennen.

## Klasse 3: kleiner

6. `SbgGO`, ‚Lesarten‘ zu `unterschriftZaehlt`: „zählt, wenn das Einbringen nicht nach dem Tag sechs Monate nach dem Unterschriftsdatum
   liegt“, also sonst nicht. Die Funktion gibt nach einem Samstag, Sonntag oder Feiertag zunächst `offen` (Unterschrift 5. 3. 2026,
   Einbringen 7. 9. 2026). Lesart im Kopf ergänzen oder den bloßen Zeitablauf am rechnerischen Tag enden lassen.
7. `TirGO`, `b2358_07_ohne_frage_zaehlt_nicht`: entfaltet nur die Definition `zaehlendeUnterschriften`; im Doc-Kommentar so ausweisen.
   Dass ein Sechstel erst mit der Liste erreicht wäre, zeigt nur das Beispiel darunter.
8. `TirGO`, ‚Nicht modelliert‘ § 64: Abs 2 hat eine Frist (Beschwerde „bis 17.00 Uhr des dritten Tages nach der Zustellung der
   Entscheidung“). Unter den Gründen nennen oder modellieren.

## Bestätigt

Die übrigen Antworten der Fragen zu den drei Ländern; die Schwellen 10 % (Sbg), 20 % mit mindestens 50, 10 % und 25 % (Bgld), ein Sechstel,
zwei Drittel und 10 % (Tirol) an den Grenzwerten; die Stichtage 1. 9. 2025 (§ 53 Bgld) und 14. 11. 2026 (§ 61 TGO, ältere Fassung von 2002
gegengelesen); §§ 11, 14 und 16 Sbg GdO in der Fassung 1. 6. 2020 wie heute. Die Rechtsprechungsabfrage zu § 61 TGO (VfGH) wiederholt:
B2358/07 und E800/2025, wie im Kopf angegeben. Stichprobe ‚nicht modelliert‘: §§ 17 bis 20 Sbg GdO und §§ 51, 55 Bgld GemO enthalten keine
fehlende Rechenregel.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | Behoben: 2020 und 2021 keine Versammlungspflicht und keine Nachfrist (§ 76 Abs 6 und 7). |
| 2 | Behoben: unter dem Quorum `nein` nach § 61 Abs 2 Bgld Gemeindevolksrechtegesetz (im RIS gelesen); Frage und Befund geändert. |
| 3 | Behoben: `anzeigeRechtzeitig`, `antragRechtzeitig`; `abstimmungDurchzufuehren` verlangt beide. |
| 4 | Behoben: Eingabe `eigenerBereich`. |
| 5 | Behoben: Zweimonatsfrist des § 50 Abs 1 als Eingabe `misstrauen`; § 50 Abs 2 bis 4 als nicht modelliert genannt. |
| 6 | Lesart im Kopf ergänzt. |
| 7 | Doc-Kommentar weist den Satz als Entfaltung aus. |
| 8 | Behoben: `beschwerdeRechtzeitig` (§ 64 Abs 2 TGO). |
