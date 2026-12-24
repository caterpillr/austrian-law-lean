# Review: Feiertage jedes Jahres statt der Liste 2026/27 (Issue #935, teilweise)

Geprüft: `Grundlagen/FristendeWerktag.lean` und die Umstellung in `BFAVG/Beschwerde.lean`, `BFAVG/Schubhaftkontrolle.lean`, `FPG/Ausreisefrist.lean`,
`GRBG/Beschwerde.lean`, `GSchG/Listen.lean`, `LFG/Strafen.lean`, `PassG/Ausstellung.lean`, dazu die Importeure. Grundlage: Wortlaut § 33 AVG (`NOR40254631`)
und § 84 StPO (`NOR40124598`), § 7 Abs 2 ARG wie im Repository. Nichts gebaut, keine Mutation, kein Gate; frühere Fassungen der Vorschriften nicht geprüft.

**Urteil: nach kleinem Fix.** In der Umstellung selbst kein falsches Ergebnis gefunden.

## Gegenrechnung (vor dem Lesen des Codes)

| rechnerischer Endtag | § 33 Abs 2 AVG | § 84 Abs 1 Z 5 StPO |
|---|---|---|
| 1. 5. 2028 (Mo) | 2. 5. 2028 | 2. 5. 2028 |
| 24. 12. 2029 (Mo) | 27. 12. 2029 | 24. 12. 2029 |
| 24. 12. 2026 (Do) | 28. 12. 2026 | 24. 12. 2026 |
| 31. 12. 2027 (Fr) | 31. 12. 2027 | 31. 12. 2027 |
| 26. 12. 2028 (Di) | 27. 12. 2028 | 27. 12. 2028 |
| Karfreitag 14. 4. 2028 | 18. 4. 2028 | 18. 4. 2028 |

Die Bausteine `werktagAvg` und `werktagStPO` stimmen damit überein. Die Regelwahl passt in allen Modulen zum Kopf: StPO in `GRBG` (über § 10 GRBG) und beim
Einspruch nach § 16 Abs 2 `GSchG` (über § 19 GSchG), AVG in den übrigen. `FPG.Ausreisefrist` hält die Verschiebung offen und zeigt weiter beide Enden.
Keine rückwärts laufende Frist wird verschoben (`aktenvorlageSpaetestens`). `werktagAvg_wie_liste` und `werktagStPO_wie_liste` tragen die Aussage zu 2026 und 2027;
auch am Rand läuft nichts nach 2028 hinüber (31. 12. 2027 ist frei in keiner der beiden Regeln).

## Befunde

1. **Klasse 4: `PassG/Ausstellung.lean`, Kopf, ‚Annahmen‘ (3).** Dort steht: „Die Fristen des § 17 laufen ohne Verschiebung auf einen Werktag (§ 33 Abs 2 AVG).“
   `fristEnde` verschiebt aber, der Befund ‚Entscheidungsfrist‘ und der Docstring sagen das auch, und das neue Beispiel zum 1. Mai 2028 zeigt es. Der Widerspruch bestand
   schon vorher; die Umstellung hat nur den Punkt ‚Werktagsverschiebung der Frist‘ unter ‚Nicht modelliert‘ gestrichen und diesen stehen gelassen. Annahme (3)
   streichen oder auf die Verschiebung als Analogie umschreiben.
2. **Klasse 3: Verhalten vor 2026 ändert sich und ist nirgends genannt.** Die Liste kannte vor 2026 nur Samstage und Sonntage. Jetzt gelten Feiertage, Karfreitag und
   (nach AVG) der 24. Dezember für jedes Jahr ab 2000. Beispiele: `GRBG.Beschwerde.fristEnde` mit Kenntnis am 11. 12. 2025 gab den 25. 12. 2025, jetzt den 29. 12. 2025;
   `LFG.Strafen.auskunftsfrist` mit Zustellung am 10. 12. 2025 gab den 24. 12. 2025, jetzt den 29. 12. 2025; `PassG.Ausstellung.fristEnde` mit Antrag am 1. 2. 2025 gab
   den 1. 5. 2025, jetzt den 2. 5. 2025. Die neuen Werte folgen dem heutigen Wortlaut. In den ‚Befunden‘ von `FristendeWerktag` ergänzen; ebenso, dass auch die
   Fassungen von § 33 AVG und § 84 StPO nicht zeitlich unterschieden werden (‚Nicht modelliert‘ nennt nur § 7 Abs 2 ARG). Eine Zeile in `CORRECTIONS.md`
   (AGENTS.md, Korrekturenliste) fehlt: ab 2028 und vor 2026 ändern sich Ergebnisse veröffentlichter Modelle.
3. **Klasse 3: Die neuen Beispiele unterscheiden die beiden Regeln nicht.** Alle liegen auf dem 1. Mai 2028. In `BFAVG/Beschwerde.lean`,
   `BFAVG/Schubhaftkontrolle.lean`, `FPG/Ausreisefrist.lean` und `PassG/Ausstellung.lean` wurde auch sonst kein Beispiel gefunden, das bei Tausch von
   `werktagAvg` gegen `werktagStPO` bräche (Durchsicht, kein Mutationslauf). Vorschlag je ein Beispiel mit Endtag 24. 12. 2029 (Ergebnis 27. 12.), etwa
   `fristende (.wochen 2) (tagNr 2029 12 10)` und `fristEnde ⟨2029, 9, 24⟩`.
4. **Klasse 4: unvollständige Aufzählung der freien Tage.** Der Kopf von `BFAVG/Schubhaftkontrolle.lean` (‚Samstag, Sonntag oder Feiertag‘) und der Docstring von
   `PassG.Ausstellung.fristEnde` lassen Karfreitag und 24. Dezember weg, die `werktagAvg` mitrechnet. Vorbestehend.
5. **Klasse 4: `GSchG/Listen.lean`, Kopf, Annahme (4).** ‚über § 19 der StPO‘ meint § 19 GSchG, der auf die StPO verweist. Vorbestehend.

## Außerhalb der Änderung (Hinweise, vorbestehend)

* **Klasse 1 unter der Lesart des Moduls: `GRBG.Beschwerde.verbesserungsFrist`** rechnet die Wochenfrist des § 3 Abs 2 ohne § 84 Abs 1 Z 5 StPO, während die
  14-Tage-Frist über § 10 GRBG verschoben wird. Zurückstellung am 18. 12. 2026: Modell 25. 12. 2026 (Feiertag), nach derselben Lesart 28. 12. 2026. Entweder
  `werktagStPO` anwenden oder die Frist als offen bzw. unverschoben ausweisen. Mit dieser Umstellung wäre das eine Zeile.
* `VwGVG.Beschwerde` rechnet weiter mit dem übergebenen Kalender (Beispiele: Liste `kalender2026`). Für 2028 kann dieselbe Vierwochenfrist dort anders enden als in
  `BFAVG.Beschwerde.fristende`. Die Verweise auf die Liste in `GSchG.Listen.entscheidungsfrist_vs_avg` und in den Fällen mit Daten 2026/2027 sind richtig.
* `BFAVG.Schubhaftkontrolle.entscheidungSpaetestens` verschiebt eine Frist, die eine Haft begrenzt, mit einer einzigen Antwort. Der Kopf nennt das als Lesart;
  AGENTS.md verlangt für Höchstfristen ohne Anordnung eher beide Enden.

Veraltete Namen: `kalenderStPO` kommt nur noch in einem älteren Review vor. In den geänderten Modulen, ihren Importeuren und `site/` wurde kein Text gefunden,
der noch eine Beschränkung auf 2026 und 2027 behauptet.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (PassG, Annahme 3) | Annahme neu gefasst: Die Entscheidungsfrist des § 17 wird verschoben. |
| 2 (Verhalten vor 2026) | Befund in `Grundlagen/FristendeWerktag.lean` ergänzt, Beispiel 25. Dezember 2025 in `liste_kennt_2028_nicht`, Zeile in `CORRECTIONS.md`. |
| 3 (Beispiele unterscheiden AVG und StPO nicht) | In `BFAVG/Beschwerde`, `BFAVG/Schubhaftkontrolle`, `FPG/Ausreisefrist`, `LFG/Strafen` und `PassG/Ausstellung` je ein Beispiel mit dem 24. Dezember 2029. |
| 4 (Aufzählungen ohne Karfreitag, 24. Dezember) | Ergänzt. |
| 5 (§ 19 in GSchG, Annahme 4) | Auf „§ 19 GSchG mit der StPO“ berichtigt. |
| Außerhalb: `GRBG.Beschwerde.verbesserungsFrist` ohne Verschiebung | Verschiebt nun nach § 84 Abs 1 Z 5 StPO (Anwendung nach § 10 GRBG wie bei `fristEnde`), mit Satz `verbesserungsFrist_mindestens` und Beispielen. |
| Außerhalb: `VwGVG.Beschwerde` mit übergebenem Kalender | Nicht geändert: Dort ist der Kalender ein Parameter des Aufrufers. Offen für Folgearbeit zu #935. |
