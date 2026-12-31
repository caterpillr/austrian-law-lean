# Review: Fristen K-BQAG und Oö. BQAG (29. 12. 2026)

Geprüft: die Kopien in `/tmp/w1229-65-review/` gegen die Gesetzestexte; ohne Netz, ohne Build. Während der Prüfung wurden
`KBQAG/Fristen.lean` und `OoeBQAG/Fristen.lean` im Worktree geändert (Kopf und Stichtage, keine Rumpfänderung); Befunde 1–9 gelten dort
dem Inhalt nach weiter, Befund 10 betrifft nur den neuen Stand.

## Befunde

1. **Klasse 1, bestätigt.** `Fragen…`, `frage_krnt_ausweis_dienstleistung`. § 16a Abs 2 K-BQAG: „Die Frist gemäß Abs. 1 beginnt mit dem Eingang der fehlenden Dokumente oder nach Ablauf der einwöchigen Frist gemäß Art. 4b Abs. 3 …“.
   Die Frage sagt „alle Unterlagen eingereicht“ (nichts fehlt), also läuft zuerst die Woche (1. 3. + 1 Woche = 8./9. 3.), dann drei Wochen: Ende 29. 3. (Sonntag) → 30. 3. Die Antwort „23. März, am 24. März verspätet“ ist falsch.
2. **Klasse 1, bestätigt.** Dieselbe Frage und die Docstrings `ausweisDienstleistung` (beide Länder). § 16a Abs 1 gilt „In den Fällen des § 4a Abs. 2“: Inhaber, in Kärnten niedergelassen, der „Dienstleistungen außerhalb von Kärnten erbringen will“, keine Tätigkeit nach § 16 Abs 1 (Oö.: § 17 Abs 2, § 15 Abs 1).
   Die Frage „Ich will in Kärnten Dienstleistungen erbringen“ kehrt die Richtung um. Die Module nennen weder Richtung noch Ausschluss; bei Gesundheit/Sicherheit gilt § 12a bzw. § 20 sinngemäß (§ 16a Abs 7, § 21 Abs 7), nicht drei Wochen. K nennt Abs 7 nicht einmal unter „Nicht modelliert“.
3. **Klasse 1, bestätigt.** `KBQAG.pruefungEntschieden`. § 16 Abs 3 Schlussteil: „Ist wegen der besonderen Schwierigkeiten des Falles eine Überprüfung … innerhalb eines Monats nicht möglich, ist dies … mitzuteilen. … Die Entscheidung hat jedenfalls innerhalb von zwei Monaten nach der Behebung der Schwierigkeiten zu erfolgen.“
   Das Modell hat keine Eingabe dafür und sagt nach einem Monat stets `nein` (Bsp. 11. 3. 2026), auch bei mitgeteilter Verlängerung; der Kopf schweigt dazu. Oö. hat die Eingabe, K nicht.
4. **Klasse 2, bestätigt.** `OoeBQAG.pruefungEntschieden`, Zweig `| _`: vergleicht mit `b.plusMonate 1` ohne Werktagsverschiebung (auch ohne Kalendergrenze/Karfreitag). Bsp. b = 14. 1. 2026, Ende Samstag 14. 2.; am Montag 16. 2.: `.nein` → `ja`, `.offen`/`.ja` → `offen`, obwohl jeder Fall `ja` ergibt.
   Ferner: Die Verlängerung setzt die Mitteilung „innerhalb dieser Monatsfrist“ voraus (ohne sie `nein`), und sie ist begrenzt (1 + 1 + 2 Monate); das Modell bleibt unbegrenzt `offen`. Als Vereinfachung im Kopf nennen.
5. **Klasse 2, bestätigt.** Fehlende Rechtsfolge des Fristablaufs: Oö. § 15 Abs 5 „Erlässt die Behörde keinen Bescheid … innerhalb der … Fristen, so ist die Ausübung … zulässig“; K § 17 Abs 1 lit a: Dienstleistung darf erbracht werden, wenn die Entscheidung nicht in der (auch verlängerten) Frist erfolgt.
   Nicht modelliert; K nennt es nirgends, Oö. führt „Abs 3 bis 5“ nur als „Entscheidungen, Eignungsprüfung“.
6. **Klasse 2, bestätigt.** `ausweisNiederlassung(Fiktiv)`. § 12a Abs 6 / § 20 Abs 6: „einmalig um zwei Wochen verlängern“ (feste Länge). Modell und Kopf („nur die Grenze“) behandeln sie als „höchstens“: 11.–24. 4. ist `offen`, nach dem Wortlaut ist es bei Ende Fr 10. 4. und einer Verlängerung `ja`. Entweder rechnen oder als Lesart ausweisen (bei der zweiten ist die Länge nicht ausdrücklich genannt).
7. **Klasse 2, bestätigt.** § 12a Abs 5 / § 20 Abs 5: Fiktion auch, wenn „der Eignungstest nicht innerhalb der Frist gemäß § 7 Abs. 6“ (Oö.: Abs. 7) durchgeführt wird. Fehlt in `…Fiktiv`; die Begründung im K-Kopf („keine Frist der Behörde im Verfahren des § 12a“) ist falsch, Oö. nennt es in der Kopie gar nicht.
8. **Klasse 2/3, bestätigt.** K § 12 Abs 2: „unverzüglich, spätestens jedoch innerhalb von vier Monaten“. `anerkennungEntschieden` und die Frage prüfen nur das Höchstmaß; „unverzüglich“ fehlt in Docstring und Kopf.
9. **Klasse 2, unsicher.** `OoeBQAG.dokumentenpruefung`: § 20 Abs 1 verweist auf „§ 17 Abs. 4 Z 1“, das ist in Oö. die *Dienstleistung* nach § 15 Abs 1 in einem anderen Staat (Niederlassung ist Z 2; in K ist Z 1 die Niederlassung). Wohl Redaktionsversehen; Docstring/Kopf („für die Niederlassung“) sollten das sagen.
10. **Klasse 3, bestätigt (neuer Stand).** „Nicht modelliert“: K „§ 11 Abs 6 (… Bestätigungen innerhalb von zwei Monaten)“ → Bestätigungen stehen in § 19a Abs 6. Oö. „§ 9 Abs 7“ → § 7 Abs 7; „§ 10 Abs 6 (Bestätigungen …)“ → § 24 Abs 6 (§ 10 Abs 6: Bescheinigungen höchstens drei Monate alt); „§ 25 Abs 2 und § 26“ → Warnfristen nur in § 26.
    Die Angabe „alle Fassungen … gleicher Wortlaut (gelesen)“: Texte zu `LKT40005316`, `LKT40010608`, `LKT40010613` lagen mir nicht vor (nicht im `.ris-cache`), also nicht nachgeprüft.
11. **Klasse 3, bestätigt (Kopie).** Oö.-Kopf: „§§ 17 bis 19 … keine eigene Frist“: § 17 Abs 4 nennt „innerhalb von zwei Wochen“ (K: § 4a Abs 4). „§ 14 und § 13 (… Warnung … binnen drei Tagen)“: die Warnung steht in § 26. Abs 4 von § 15 „kein Stichtag“: die Monatsfrist läuft ab der Entscheidung nach Abs 2 Z 2 lit a, nicht ab der Prüfung (im neuen Stand unverändert).
12. **Klasse 3, bestätigt.** `frage_ooe_pruefung`: „wenn die Behörde Schwierigkeiten mitteilt oder ob es welche gibt“ ist kein Satz; gemeint wohl „mitteilt oder offen ist, ob es welche gibt“.
13. **Klasse 4.** K-Kopf zählt § 12a Abs 1 (`dokumentenpruefung`) nicht als modelliert, und die Funktion hat kein Beispiel (auch Oö. keines).

Ohne Befund: Fristbeginn und -länge in § 11 Oö./§ 12 K, § 12a/§ 20 Abs 1–3; Lesart „späterer Tag“ (als Lesart ausgewiesen); Wochentage aller Beispiele 2026.

## Gegenprüfung (eigene Rechnung vor Lektüre der Modelle)

- K § 12 Abs 1 (1 Monat ab Einlangen), Abs 2 (4 Monate ab vollständiger Vorlage): stimmt (Abs 2 siehe Befund 8).
- K § 12a Abs 1 (1 Monat ab Vorlage), Abs 2 (1 Monat ab Zugang), Abs 3 (2 Monate ab Eingang): stimmt. Abs 4 (zwei Wochen, Beginn nicht genannt): nicht modelliert. Abs 6: weicht ab (6). Abs 5: weicht ab (7).
- K § 16 Abs 3: weicht ab (3, 5). Abs 5 (1 Monat nach Entscheidung; der Verweis „§ 3 Abs. 1 Z 2 lit. a“ geht wohl fehl): nicht modelliert.
- K § 16a Abs 1–2 (3 Wochen): Funktion stimmt, Anwendung weicht ab (1, 2). Abs 8 (6 Wochen): nicht modelliert.
- Oö. § 11 Abs 1, 2: stimmt. § 15 Abs 2: weicht ab (4, 5). Abs 4: nicht modelliert. § 20 Abs 1–3: stimmt (Abs 1 siehe 9); Abs 5/6: weicht ab (6, 7). § 21 Abs 1–2: weicht ab (2).
- Grenztage (Sa/So/Feiertag → nächster Werktag, § 33 Abs 2 AVG; das Gesetz schweigt): stimmt, außer Befund 4. Nach Verlängerung: siehe 3 und 6.
- Vor den Stichtagen (K § 12 vor 31. 10. 2020; §§ 12a, 16a vor 1. 12. 2018): der geltende Text sagt nichts; Kopie antwortet `none`: stimmt.

## Ausgelassen (nach meinem Urteil ohne rechenbare Regel oder zu Recht Eingabe)

- K § 12 Abs 3, § 12a Abs 7: Verweis bzw. Wirkung ohne Frist.
- K § 16 Abs 1, 2, 4; Oö. § 15 Abs 1, 3: Wertungen und Verfahren ohne Zeitmaß.
- K § 16a Abs 3, 5, 6; Oö. § 21 Abs 3, 5, 6: Erweiterung und Übermittlung ohne eigene Frist (Abs 4 „18 Monate“ wäre rechenbar).

## Erledigung

Der Bericht wurde an Kopien geprüft, die während der Prüfung geändert wurden (Stichtage). Die Fassungen von § 12, § 12a und § 16a wurden danach im RIS-Zwischenspeicher nachgelesen (`LKT40005316`, `LKT40010608`, `LKT40010613`): gleicher Wortlaut der Fristen.

| Befund | Erledigung |
| --- | --- |
| 1 (Beginn § 16a Abs 2) | Frage und Docstring: der Beginn ist Eingabe, Alternativen des § 16a Abs 2 im Kopf benannt; die Frage rechnet ab dem Eingang der fehlenden Unterlagen. |
| 2 (Richtung § 16a Abs 1) | Erledigt: Umfang nun Niedergelassene, die außerhalb Kärntens leisten (§ 4a Abs 2); Frage umformuliert. |
| 3 (Schlussteil § 16 Abs 3) | Erledigt: `pruefungEntschieden` nimmt die Eingabe `schwierigkeiten` wie in Oö.; Beispiele angepasst. |
| 4 (Wochenende im ja/offen-Zweig) | Docstring: bewusst konservativ `offen`. |
| 5 (Folge des Fristablaufs) | Im Kopf unter „Nicht modelliert“ benannt, nicht als Funktion gerechnet. |
| 6 („um zwei Wochen“) | Lesart im Kopf: Obergrenze, zwischen den Enden `offen`. |
| 7 (Fiktion Eignungstest) | Begründung im Kopf korrigiert; Frist § 7 Abs 6 nicht modelliert. |
| 8 („unverzüglich“) | Im Kopf benannt: kein Zahlenwort, keine Frist. |
| 9 (§ 20 Abs 1 verweist auf § 17 Abs 4 Z 1) | Unsicher; im Kopf als offen benannt, nicht entschieden. |
| 10 (falsche Fundstellen „Nicht modelliert“) | Erledigt: K § 19a Abs 6, Oö § 7 Abs 7, Oö § 24 Abs 6, Warnfristen nur § 26. |
| 11 (Oö-Kopf) | Erledigt mit 10. |
| 12 (kaputter Satz in `frage_ooe_pruefung`) | Erledigt. |
| 13 (fehlende Beispiele `dokumentenpruefung`) | Erledigt: Beispiel ergänzt. |
