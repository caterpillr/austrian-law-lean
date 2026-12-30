# Zweites Review: K-OG (Kärnten), Objektivierung bei der Aufnahme (30. 12. 2026)

Geprüft: `KtnOG/Objektivierung.lean` (M), `Fragen/Objektivierung.lean` (F), Eintrag in `site/beitraege/befunde/APneu.md`.
Trotz des Paketnamens enthält der Beitrag nur Kärnten. Zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich; das erste
Review danach gelesen. Klassen: 1 falsches Rechtsergebnis, 2 fehlender Fall, 3 Aussage weiter als der Text, 4 Prosa.

## Befunde

1. **Klasse 1. M, `ueberpruefungBegehrbar` (Zeile 296).** § 10 Abs 3: „Beträgt der Durchschnittswert eines Bewerbers … mindestens 3,
   so hat er die Möglichkeit“. Die Werte sind Schulnoten (1 bis 5, § 11 Abs 2: „schlechter als die Note 3“). „mindestens 3“ kann den
   Zahlenwert ab 3,00 meinen oder mindestens die Note 3 (also bis 3,00). Nach der Zahlenlesart dürfte, wer mit 1,80 nicht zum Zug
   kommt, keine Überprüfung begehren, wer 4,80 hat, schon. Das Modell entscheidet fest: `true true 180 …` ergibt `nein`, 450 `ja`.
   Das erste Review hat das als Wortlaut verworfen; der Wortlaut trägt aber beide Lesarten (AGENTS.md: offene Lesarten nicht im Code
   entscheiden). Kleinster Fix: bei 300 wie bisher `fristGewahrt`, sonst `und .offen (fristGewahrt antwort begehren 3)`; beide Lesarten
   im Befund nennen, Beispiele 299 auf `offen`; `PR`-Text und Modulkopf angleichen.
2. **Klasse 2. M, `fristGewahrt` (Zeilen 166 bis 178).** Liegt das rechnerische Ende auf Karfreitag oder 24. 12., oder folgt auf das
   Wochenende ein solcher Tag, ist jede spätere Handlung `offen`, ohne Grenze. Nachgerechnet: `fristGewahrt ⟨2026,12,21⟩ ⟨2027,3,1⟩ 3`,
   `⟨2029,12,20⟩ ⟨2030,3,1⟩ 3` und `⟨2026,3,31⟩ ⟨2026,9,1⟩ 3` ergeben `offen`. Auch bei jeder denkbaren Verschiebung steht `nein`
   fest (§ 10 Abs 1: „binnen drei Tagen“). Die Erledigung des ersten Reviews („danach nein“) gilt für diese Fälle nicht.
   Fix: `naechsterWerktag` geht über unsichere Tage weiter (`| offen => naechsterWerktag e k`); in `fristGewahrt` bei Endstatus
   `nein` oder `offen` bis zu diesem Tag `offen`, danach `nein`; ein Beispiel dazu.
3. **Klasse 3. M, `weiterBeteiligte` (Zeile 272).** § 6 Abs 3: „die zehn besten Bewerber … es sei denn, dass einer der vorgesehenen
   Verfahrensschritte … mit der Note 5 bewertet worden ist“. Docstring „Zahl der weiter beteiligten Bewerber: zehn“; bei 11 Bewerbern,
   davon 3 mit einer Note 5, ist die Zahl unter keiner naheliegenden Lesart sicher zehn. Fix: Docstring und Name oder Kommentar als
   Höchstzahl der Gereihten („höchstens, ohne die Ausnahme der Note 5“; Gleichstand nicht gerechnet).
4. **Klasse 3. M, Kopf „Übergangsrecht“ (Zeilen 26 bis 27).** „2025 (LGBl 26/2025); sie betreffen § 4 Abs 5“ ist nicht belegt: § 4
   gilt in der Fassung LGBl 90/2023 (`LKT40018541`), eine Novelle 2025 hat ihn also nicht geändert. Deren Art. I ist laut
   Übergangsregel nicht auf Aufnahmen mit schon erfolgter Ausschreibung anzuwenden; was er ändert, nennt das Modul nicht.
   Fix: „sie betreffen § 4 Abs 5“ auf 2020 beschränken; zu 2025 nur „nicht gelesen“.
5. **Klasse 3. APneu, Eintrag Kärnten.** „die Vorauswahl ab zehn Bewerbern“: § 6 Abs 3 sagt „mehr als zehn Bewerber“ (10 ergibt
   `false`), bei Sammelausschreibungen mehr als zwanzig. Bei § 4 Abs 3 fehlt lit a (früheres Verfahren). Fix: „bei mehr als zehn
   (Sammelausschreibung: zwanzig) Bewerbern“, lit a nennen; „die Fristen nur bis zum Feiertag“ durch „an arbeitsfreien Tagen offen“.
6. **Klasse 4. F, Frage 4 (Zeile 34).** „Bis wann können Sie … verlangen, wenn Sie am Montag … fragen?“ ist keine verständliche Frage.
   Fix: „Ist eine Anfrage am Montag, 28. Dezember 2026, noch rechtzeitig?“; Antwort: offen; bis 26. 12. ja, ab 29. 12. nein.
7. **Klasse 4. F, Frage 3 (Zeile 29) und M Zeile 97.** „wie die Verordnung rundet, ist nicht gelesen“: § 3 der Verordnung
   (LGBl, `Krnt 20000044`) sagt „Errechnete Durchschnittsnoten sind mit zwei Dezimalstellen zu ermitteln“. Fix: so angeben; die
   Hundertstel des Modells sind damit belegt.

## Geprüft ohne Befund

13/14 Tage (§ 5 Abs 2), Schwellen 10/11 und 20/21, lit h ab 1. 9. 2022, lit i ab 1. 1. 2024, Zwei-Jahres-Grenze samt 29. Februar,
3,00/3,01 (§ 11 Abs 2), § 8 Abs 5 nie sicher `ja`, die Fragen 1 bis 3 im Ergebnis. Die übrigen Korrekturen des ersten Reviews
(Gründe als Wertung, Lesart „oder“, Tatsachen in § 10 Abs 3, Voraussetzungen in § 4 Abs 6) stehen im Code.

## Erledigung

| Nr | Was geschah |
|----|-------------|
| 1 | Sicher `ja` nur bei genau 3,00, sonst innerhalb der Frist `offen`; Doc-Kommentar, Befund und Beispiele nachgezogen. |
| 2 | `naechsterWerktag` geht über unsichere Tage weiter; danach `nein`; Beispiele mit dem 24. Dezember ergänzt. |
| 3 | Doc-Kommentar von `weiterBeteiligte` nennt die Zahl als Höchstzahl ohne die Ausnahme der Note 5. |
| 4 | Die Aussage zu § 4 Abs 5 auf die Novelle 2020 beschränkt. |
| 5 | Eintrag auf der Befundseite berichtigt (mehr als zehn, lit a, arbeitsfreie Tage). |
| 6 | Frage zum Begehren neu gefasst. |
| 7 | Zwei Dezimalstellen nach § 3 der Verordnung angegeben. |
