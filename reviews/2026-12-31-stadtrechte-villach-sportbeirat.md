# Review: Stadtrechte Villach und Sportbeirat Vorarlberg
## Schritt 1 (ohne Modell): Antworten aus dem Normtext
Offenlegung: Die Modulköpfe wurden mit den Quellenangaben schon vor dem Niederschreiben dieser Antworten angezeigt; Docstrings der Funktionen, Beispiele, Rümpfe und Fragen nicht.
- (a) Erste Sitzung: Bürgermeister (oder Stellvertreter) und mehr als 22 der 44 sonstigen Mitglieder, also 24; zweite Sitzung: 23 mit Vorsitz.
- (b) 4 Stadträte (Stadtsenat 7), mit dem zusätzlichen 5 (Stadtsenat 8).
- (c) 1000: 1; 5000: 1; 5001: 2; 10000: 2; 30000: 6; 30001: 7; 40001: 8; 999: keine Stufe (Entsendung scheitert allenfalls an § 2 Abs 2 lit e).
- (d) 8. und 9. Jänner: rechtzeitig nach Kalendertagen; 10.: genau acht Tage, Wochenendfrage offen; 11.: nicht rechtzeitig.
- (e) 30 von 45. (f) Dringend: 24 Stunden genügen, 23 nicht; 168 Stunden genügen immer.
## Befunde
1. AustrianLawLean/Fragen/Stadtrechte.lean:32-33. § 25 Abs 8: „binnen zwei Wochen“. Frage „Muss die Nachwahl bis zum 19. Jänner durchgeführt sein?“, Antwort „Nein“. Wer bis 18. wählen muss, muss erst recht bis 19. gewählt haben; richtig wäre Nein nur auf die Frage, ob der 19. noch genügt. Klasse 1, CONFIRMED.
2. AustrianLawLean/Fragen/Stadtrechte.lean:45. § 5: „mindestens acht Tage vor der Sitzung“. Die Antwort nennt als offen, „ob der Freitag davor genügt“. Der Freitag (8. Jänner, zehn Tage) genügt sicher, auch im Modell (`ja`). Offen ist, ob der Sonntag genügt oder schon bis Freitag zugestellt sein musste. Klasse 1, CONFIRMED.
3. AustrianLawLean/VlbgSportbeirat/Statut.lean:120. Docstring zu `sitze_monoton`: „Die Sitzzahl steigt mit der Mitgliederzahl nicht“. Bewiesen ist `n ≤ m → a ≤ b` (sie sinkt nie, sie steigt: 5000 → 1, 5001 → 2). Verdrehte Richtung. Klasse 1, CONFIRMED.
4. AustrianLawLean/KrntVStR/Gemeinderat.lean:152-155. § 23 Abs 1 beginnt mit „Im Fall des § 22 Abs. 3“ (Amtsende nach Ablauf des fünften Jahres). `nachwahlBuergermeister` hat dafür weder Eingabe noch Annahme und antwortet auch beim Amtsende davor, wo nach § 22 Abs 2 keine Wahl durch den Gemeinderat stattfindet. Klasse 2, CONFIRMED.
5. AustrianLawLean/KrntVStR/Sitzung.lean:145-157. § 39 Abs 1: „sofern das Stadtrecht nicht anderes bestimmt“ (ebenso § 38 Abs 1). Weder Eingabe noch Annahme: `beschluss` gibt bei 23 von 45 `angenommen`, auch wo § 20 Abs 2 oder § 36 Abs 5 zwei Drittel verlangen. Klasse 2, CONFIRMED.
6. AustrianLawLean/KrntVStR/Sitzung.lean:116-119. § 38 Abs 2: zweite Sitzung „mit den noch unerledigten Tagesordnungspunkten“, „innerhalb von zwei Wochen anzuberaumen“, „In der Einberufung ist darauf hinzuweisen.“ Modelliert ist nur das Anwesenheitsquorum. Die Zwei-Wochen-Frist fehlt auch unter „Nicht modelliert“, obwohl `@key p38/abs2` den ganzen Absatz beansprucht. Klasse 2, CONFIRMED.
7. AustrianLawLean/KrntVStR/Sitzung.lean:132-133 und VlbgSportbeirat/Statut.lean:139-140. § 36 Abs 1: „unter Vorschlag der Tagesordnung“; § 5: „unter gleichzeitiger Angabe des Grundes“. Beide `einberufungVerlangt` sagen allein nach der Kopfzahl `ja`, ohne Eingabe oder Annahme. Klasse 2, CONFIRMED.
8. AustrianLawLean/KrntVStR/Gemeinderat.lean:141-150. § 21 Abs 1: bei Einspruch ist von der Einberufung „abzusehen“, ebenso bei Nichtigerklärung; die Sitzung muss „zusammentreten kann“. Die Funktionen antworten ohne diese Annahme hart mit `ja`/`nein` und prüfen den tatsächlichen Sitzungstag statt der Möglichkeit. Satz 3 und 4 sind zwar als nicht modelliert markiert, die Bedingung steht aber nicht beim Ergebnis. Klasse 2, PLAUSIBLE.
9. AustrianLawLean/VlbgSportbeirat/Statut.lean:42-43. Der Befund „Stufen oben geschlossen, Grenzen gehören zur unteren Stufe“ beruft sich auf `sitze_grenzen`. Der Satz beweist nur: ab 1000 mindestens ein Sitz. Die Grenzen zeigt nur das Beispiel in Zeile 106. Klasse 3, CONFIRMED.
10. AustrianLawLean/KrntVStR/Sitzung.lean:51. „Der Vorlauf … gilt … auch für die auf Verlangen von elf Mitgliedern (`vorlauf`)“: `vorlauf` kennt kein Verlangen und beweist das nicht; es ist Lesung des § 36 Abs 2. Klasse 3, CONFIRMED.
11. AustrianLawLean/Fragen/Stadtrechte.lean:38-39. „Darf der … Sportbeirat einen Dachverband … vertreten lassen?“ verdreht die Rollen (§ 4: die Dachverbände entsenden). „Ab 5 001 … gibt es zwei Sitze“ gilt nur bis 10 000; das „Ja“ setzt § 2 Abs 2 voraus, ohne es zu sagen. Klasse 3, CONFIRMED.
12. AustrianLawLean/KrntVStR/Gemeinderat.lean:46-47, 131-132. § 25 Abs 1: „ein von den Gemeindebürgern gewählter Bürgermeister“. Modell und Befund sagen nur „der gewählte“; der vom Gemeinderat gewählte fällt nicht darunter (nach § 23 Abs 3 praktisch ohne Folge). Klasse 3, PLAUSIBLE.
13. AustrianLawLean/VlbgSportbeirat/Statut.lean:70. `@nicht-modelliert …/p5/t1/satz5` markiert die Fußnote „Fassung LGBl.Nr. …“ als Satz der Norm. Ferner deckt `satz3` (Zeile 144) nur die Acht-Tage-Frist, nicht das Anschließen der Tagesordnung. Klasse 3, PLAUSIBLE.
## Nicht-Befunde
- `sitze`: alle Grenzwerte aus (c) und 40000 (7) stimmen; `none` unter 1000 ist vertretbar.
- Quoren 24/23, Zwei Drittel (30/29), elf Verlangende, Viertel und Hälfte (inklusiv) stimmen; `vorlauf` stimmt an 23/24/167/168.
- Fristen 28/42/14 Tage und die Daten 1. Februar und 18. Jänner 2027 stimmen; `einladungRechtzeitig` trifft (d).
- Alle fünf Fragen beginnen mit Ja, Nein oder Das ist offen und nennen das Land; `aufloesung_ja_mehr_als_halbe` hält, was der Befund sagt.

Der Reviewer hat keine Datei außer diesem Bericht geändert.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | Frage umformuliert („Reicht es … am 19. Jänner?“), Antwort Nein mit Frist 18. Jänner |
| 2 | Antwort nennt den Freitag 8. Jänner als sicher rechtzeitig; offen nur der Sonntag |
| 3 | Docstring `sitze_monoton`: „nimmt … nie ab“ |
| 4 | `nachwahlBuergermeister`: Geltung nur für § 22 Abs 3 im Docstring genannt |
| 5 | `beschluss`: Geltung nur, soweit das Stadtrecht nichts anderes bestimmt, im Docstring; Zwei-Drittel-Fälle nicht gerechnet |
| 6 | § 38 Abs 2 Satz 1 (zwei Wochen, unerledigte Punkte) und Satz 3 (Hinweis) unter „Nicht modelliert“; Schlüssel auf `abs2/satz2` eingeengt |
| 7 | Vorschlag der Tagesordnung (§ 36 Abs 1) und Grund (§ 5) als nicht geprüfte Eingaben in Docstring und „Nicht modelliert“ |
| 8 | § 21 Annahme: kein Einspruch, keine Nichtigerklärung (Annahmen); Satz 3 und 4 nicht gerechnet |
| 9 | Befund auf `sitze` statt `sitze_grenzen` umgestellt |
| 10 | Befund zu `vorlauf` auf die Lesart in `vorlauf` beschränkt, ohne Verlangen |
| 11 | Frage zu den Rollen korrigiert (Dachverband entsendet, Ja nur bei § 2 Abs 2) |
| 12 | Befund und Docstring: „von den Gemeindebürgern gewählter Bürgermeister“ |
| 13 | Fußnote als „kein Satz der Norm“ markiert; Tagesordnungsteil von § 5 Satz 3 als nicht geprüft genannt |
| Zusatz (Abgleich) | Fristfunktionen des Gemeinderats prüfen jetzt, ob das Ereignis nicht vor dem Geltungsbeginn liegt (`seitEreignis`) |
