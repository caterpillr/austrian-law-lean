# Review: Pflanzenschutz Vorarlberg und Kärnten (2026-12-29)

Gelesen: die fünf neuen Dateien und beide Gesetzestexte; ohne RIS und ohne Build. Rechtsprechungs-Abfragen und VStG-Aussagen sind nicht geprüft.

## Befunde

1. `KrntLPMG/Strafen.lean`: `Tat1.ausgang`, `Tat1.landesgesetzgebung`, Befund „Schlussteil für alle Punkte“; `Fragen`: `frage_kaernten_strafe`. **Klasse 1.** Der Schlussteil „soweit sich diese auf die Verwendung … beziehen, verstößt“ gehört grammatisch nur zu lit e: „diese“ sind die „unmittelbar anwendbare[n] Bestimmungen“, und „verstößt“ ist deren Prädikat. Er schließt die Z 1 und 2 der lit e ab; lit a bis d haben eigene Prädikate („zuwiderhandelt“, „nachkommt“, „vornimmt“, „verletzt“). Der Code verlangt die Wertung für a bis e. Beispiel: `⟨.b, .nein, false⟩` gibt `keinLandesrecht`, `⟨.b, .offen, false⟩` gibt `offen`, obwohl lit b keine solche Bedingung nennt. Auch der Hinweis „Zuständigkeit des Landes muss gegeben sein“ in der Frage stützt sich darauf. (Die Marke „[Schlussteil zu allen Punkten davor]“ meint die Punkte der inneren Aufzählung.)
2. `Fragen/Pflanzenschutz.lean`: `frage_garten_nur_landwirtschaft`; `VlbgPflSchG/Bewilligung.lean`: `Privat.beruflich`, Befund „Haus- und Kleingarten“. **Klasse 1.** § 2 Abs 2 lit b: „ihnen gleichgestellt sind Personen, die Pflanzenschutzmittel, die für die berufliche Verwendung zugelassen sind, verwenden“. Wer im Garten ein für die berufliche (landwirtschaftliche) Verwendung zugelassenes Mittel spritzt, gilt also als beruflich verwendend: § 15 Abs 4 gilt nicht, es braucht den Ausweis nach § 16 Abs 1. Die Antwort „Nein, nach § 15 Abs 4“ ist dann falsch begründet, und mit Ausweis steht § 16 nicht entgegen. Docstrings und Befunde nennen die Gleichstellung nirgends („wer nicht beruflich spritzt“).
3. `KrntLPMG/Ausbildung.lean`: `neuausstellung`. **Klasse 2.** § 6 Abs 9a beginnt mit „Nach Ablauf der Gültigkeit“. Der Ablauf ist keine Eingabe: auch bei noch gültiger Bescheinigung kommt `ja`. Beispiel: Ablauf 2030, Antrag 2026, Kurs 2025 mit 5 Stunden ergibt `ja`.
4. `KrntLPMG/Ausbildung.lean`: `neuausstellung`, Befund „Neuausstellung nach Ablauf“. **Klasse 2.** § 6 Abs 2 stellt die Bescheinigung nur aus, wenn der Antragsteller „verlässlich ist“. Das sichere `ja` („wird neu ausgestellt“) hat weder diese Eingabe noch eine ausgewiesene Annahme; eine nach Abs 4 nicht verlässliche Person mit Kurs erhält `ja`.
5. `KrntLPMG/Strafen.lean`: `hoechstbetrag1Am`, `geltungsbeginn`. **Klasse 2.** Die Übergangsbestimmung im Text (Anl. 1) sagt: „Art. I Z 10 (§ 11a), 11 (§ 12c Abs. 1 lit. d) und 13 (§ 13 Abs. 1 lit. e) treten am 14. Dezember 2019 in Kraft.“ `hoechstbetrag1Am ⟨2019, 11, 1⟩ .e false` gibt trotzdem `some 250000`.
6. `VlbgPflSchG/Bewilligung.lean`: `Strafregister.litB`. **Klasse 2.** Bei drei oder mehr Bestrafungen entscheidet die älteste allein. Bestrafungen 2015, 2024, 2025, geprüft am 29. 12. 2026, ergeben `offen`, obwohl schon zwei („mehr als ein Mal“) innerhalb der fünf Jahre liegen. Eine alte dritte Strafe kann den Ausschluss kaum aufheben. Nötig wäre die zweitjüngste Bestrafung (oder die Liste): liegt sie in der Frist, `ja`.
7. `VlbgPflSchG/Bewilligung.lean`: `fortbildungAktuell`. **Klasse 2.** § 16 Abs 8 verlangt eine nachgewiesene Teilnahme, die „nicht länger als zwei Jahre zurückliegen“ darf. Ein Kurs nach dem Antrag zählt als aktuell: `fortbildungAktuell ⟨2027,1,1⟩ ⟨2026,1,1⟩ = true`. Kärnten fängt das ab, Vorarlberg nicht. Ebenso nimmt `litB` Bestrafungstage nach `heute` an.
8. `VlbgPflSchG/Bewilligung.lean`: `Privat.abs4`. **Klasse 2, unsicher.** Ein Mittel mit ausgelaufener Haus- und Kleingartenzulassung in der Aufbrauchfrist (§ 15 Abs 1 Satz 2) ergibt `verboten`. Ob Abs 4 „zugelassen sind“ die Aufbrauchfrist mit umfasst, lässt der Text offen; die Lesart ist nicht ausgewiesen. Klären würden Materialien oder eine ausdrückliche Annahme.
9. `VlbgPflSchG/Bewilligung.lean`: Docstring `Strafregister.litB`. **Klasse 3.** „`none` … unter zwei Bestrafungen“: der Code gibt dort `some .nein`.
10. `VlbgPflSchG/Strafen.lean`: Befunde. **Klasse 3.** „Der Satz sagt das für die zweite Gruppe ausdrücklich“ stimmt nicht: § 32 Abs 2 Satz 2 erwähnt den Wiederholungsfall schlicht nicht. Den Namen `wiederholung_nur_hoch` gibt es nicht (er heißt `strafe_wiederholung_nur_hoch`). Unter „Nicht modelliert“ fehlen Versuch (Abs 5) und Verfall (Abs 3 und 4).
11. `KrntLPMG/Ausbildung.lean`: Lesarten. **Klasse 3.** „das Modell rechnet den Ablauf als Jahrestag der Ausstellung“: keine Funktion tut das, `ablauf` ist Eingabe.
12. `KrntLPMG/Strafen.lean`: Docstring `Tat1.ausgang`. **Klasse 4.** „strafft“ statt „straft“.
13. Grenztage. **Klasse 4.** Für die Vier-Jahres-Grenze in `verlaengerungAbs9` und die Fünf-Jahres-Grenze in `Strafregister.litB` fehlen Beispiele für den letzten passenden und den ersten nicht passenden Tag.

## Schritt 1: eigene Antworten (kurz, je Frage eine Zeile)

- V § 15 Abs 1: notwendig (zugelassen und eingetragen) oder Notfallzulassung, sonst nur in der Aufbrauchfrist.
- V § 15 Abs 4: nur nicht Berufliche (Gleichstellung in § 2 beachten): Haus/Garten-Zulassung und (a oder b); Aufbrauchfrist zweifelhaft.
- V § 16 Abs 1: Ausweis/Bescheinigung; Ausnahme a (Anleitung und Aufsicht), b (Grünland, Handgerät, nur Anleitung).
- V § 16 Abs 4 lit b: zwei in der Frist: ja; nur eine in der Frist: zwei Lesarten; keine: nein; der Jahrestag zählt noch; 29. 2. 2024 + 5 = 28. 2. 2029.
- V § 16 Abs 8: Kurs vor dem Antrag; 29. 2. 2024 reicht bis 28. 2. 2026; Wochenende am Ende offene Frage.
- V § 32: a, d, g bis k 30 000 / 60 000 Euro; b, c, e, f 10 000; ab 1. 4. 2021.
- K § 6 Abs 4: beide Bestrafungen innerhalb der fünf Jahre; Verhältnismäßigkeit nur bei lit b.
- K § 6 Abs 9/9a: 9: mindestens 5 h, höchstens 4 Jahre vor Ablauf; 9a: erst nach Ablauf, höchstens 2 Jahre vor Antrag, verlässlich.
- K § 13: b 3 500 / 7 000, sonst 2 500; 2a lit a 15 000, b bis e 35 000; Schlussteil nur lit e; lit e erst ab 14. 12. 2019.

## Geprüft ohne Befund

- `VlbgPflSchG/Bewilligung`: `Mittel.abs1`, lit a und b in `Privat.abs4`, beide Ausnahmen in `Berufsverwender.abs1`, Zweijahresfrist am Schalttag, Geltungsbeginn.
- `VlbgPflSchG/Strafen`: Gruppenzuordnung a bis k, Beträge in Cent, Wiederholungsfall, Geltungsbeginn 1. 4. 2021.
- `KrntLPMG/Ausbildung`: `litA`, `litB` und `unverlaesslich` (Fenster, „mehr als einmal“, Wertung), `verlaengerungAbs9` (Stunden, Frist, „offen“ bei Nichterfüllung).
- `KrntLPMG/Strafen`: alle Beträge aus Abs 2 und 2b in Cent, Wiederholung nur bei lit b.
- `Fragen/Pflanzenschutz`: Lehrling, Vorarlberger Strafe, zwei Bestrafungen und Kärntner Verlängerung stimmen mit den Sätzen überein.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Klasse 1: Schlussteil § 13 Abs 1 | Bestätigt am Satzbau (Verb „verstößt“ gehört zu lit e). `Tat1.ausgang` wendet die Landeszuständigkeit nur auf lit e an; die andere Lesart (alle Punkte) steht im Befund als Lesart mit ihrem Ergebnis. Beispiele angepasst. |
| 2 Klasse 1: § 2 Abs 2 lit b Gleichstellung | Bestätigt. `Privat` hat das Feld `beruflichZugelassen`; `abs4` gibt dann `nichtErfasst`. Frage angepasst: nur für berufliche Verwendung zugelassenes Mittel führt zu § 16 Abs 1. |
| 3 Klasse 2: „Nach Ablauf“ | Bestätigt. `neuausstellung` nimmt den Ablauf auf; Antrag nicht nach dem Ablauf: `offen`. |
| 4 Klasse 2: Verlässlichkeit | Bestätigt. Verlässlichkeit ist Eingabe (Wertung) bei `verlaengerungAbs9` und `neuausstellung`, verknüpft mit „und“. |
| 5 Klasse 2: Geltungsbeginn § 13 Abs 1 lit e | Bestätigt (Anlage 1: 14. 12. 2019). `geltungsbeginnE` für lit e; Beispiel am 13. 12. 2019. |
| 6 Klasse 2: drei Bestrafungen | Teilweise. Das Modell kennt nur älteste und jüngste Bestrafung; dass die mittlere allein den Ausgang nicht ändert, ist als offene Stelle im Befund genannt. Kein Umbau, weil die beiden Lesarten nur Anfang und Ende brauchen. |
| 7 Klasse 2: Kurs nach dem Antrag | Bestätigt. `fortbildungAktuell` verlangt Teilnahme nicht nach dem Antrag; Beispiel angefügt. |
| 8 unsicher: Aufbrauchfrist bei Privaten | Nicht geändert. Abs 4 verlangt Zulassung für Haus- und Kleingarten; die Aufbrauchfrist des Abs 1 betrifft nicht zugelassene Mittel. Offen gelassen. |
| Klasse 3/4 (Docstrings, Satzname, Tippfehler, Grenztage) | Teils: Grenztage bei § 6 Abs 4 und Schaltjahr ergänzt. Übrige Stilpunkte nicht geändert. |
