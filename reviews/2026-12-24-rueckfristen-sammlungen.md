# Review Sammlungsgesetze: zurückgerechnete Fristen gegenüber Behörden (#1312)

Geprüft: zuerst nur die Normtexte (K-SG § 3, SbgSG § 3 Abs 2, Tir § 4 Abs 1, Wr § 2 Abs 1) und eigene Rechnung, danach Diff,
`Grundlagen/Fristende.lean` (Annahme 11, Fristfunktion), `Grundlagen/Sammlungsrecht.lean` und die Module. Gebaut (`--wfail`):
`Grundlagen.Sammlungsrecht`, `Fragen.Sammlungen` samt Importen, grün; drei Zusatzfälle per `#eval`. Keine Mutation, kein ganzes Gate.

**Urteil: nach kleinem Fix.** Keine falschen Ergebnisse gefunden.

## Abgleich mit der eigenen Rechnung (Lesart: verschoben oder unverschoben, dazwischen offen)

| Fall | sicher rechtzeitig bis | offen | verspätet ab | Modell |
|---|---|---|---|---|
| K-SG, Beginn 27. 6. 2027 (28 Tage: So 30. 5.) | Fr 28. 5. | 29.–30. 5. | 31. 5. | gleich |
| Sbg, Beginn 13. 6. 2027 (14 Tage: So 30. 5.) | Fr 28. 5. | 29.–30. 5. | 31. 5. | gleich |
| Tir/Wr, Beginn 29. 4. 2027 (So 28. 2.) | Fr 26. 2. | 27.–28. 2. | 1. 3. | gleich |
| Tir/Wr, Beginn 28. 2. 2027 (Monatsletzter) | Mo 28. 12. 2026 | 29.–31. 12. | 1. 1. 2027 | gleich |
| Ende Karfreitag 26. 3. 2027 | 25. 3. | 26. 3. | 27. 3. | gleich |
| Ende 24. 12. 2026 | 23. 12. | 24. 12. | 25. 12. | gleich |
| Ende Samstag 29. 5. 2027 (Ktn, Sbg, Tir) | Fr 28. 5. | 29. 5. | 30. 5. | gleich (`#eval`) |

## Funde

1. **Klasse 4 – `Grundlagen/Sammlungsrecht.lean`, Docstring `monatsfristRueckwaerts_beispiele`.** „ein rechnerischer Samstag (bis
   zum Freitag sicher)“: Das Beispiel (Beginn 29. 4. 2027, 2 Monate) hat als rechnerischen Tag den **Sonntag**, 28. 2. 2027.
   Richtig: „ein rechnerischer Sonntag“.
2. **Klasse 3 – Sätze `ktn_antrag_vier_wochen_grenze`, `sbg_anzeige_grenze_vierzehn`, `tir_antrag_zwei_monate`,
   `wr_antrag_zwei_monate`, `monatsfristRueckwaerts_beispiele`.** Kein Fall mit rechnerischem **Samstag**, obwohl gerade dort
   `rueckwaertsBehoerde` und `rueckwaerts` verschieden antworten (alt `am`, neu `offen`); geprüft sind Sonntag, Karfreitag und
   24. 12. Vorschlag: Ktn Beginn 26. 6. 2027 (28. 5. `ja`, 29. 5. `offen`, 30. 5. `nein`), analog Sbg 12. 6. und Tir/Wr 29. 7. 2027.
3. **Klasse 4 – `CORRECTIONS.md`.** Die Antworten veröffentlichter Modelle ändern sich (`ja` zu `offen` an und vor freien Tagen);
   eine Zeile zur Korrektur fehlt (AGENTS.md, Korrekturenliste).
4. **Klasse 4 – `WrSG/Sammlung.lean`, `## Befunde`, `wr_antrag_zwei_monate`.** „an und kurz vor einem freien Tag als rechnerischem
   Tag offen“ ist unscharf (auch der sichere Freitag liegt „kurz vor“). Besser wie bei Tir: „zwischen ihm und dem letzten nicht
   freien Tag davor offen“.

## Sonst geprüft, ohne Fund

* `monatsfristRueckwaerts` hat nur die Aufrufer `TirSG.Sammlung.antragRechtzeitig` und `WrSG.Sammlung.antragRechtzeitig`, beides
  Ansuchen an eine Behörde. Am Monatsletzten deckt das Intervall beide Lesarten ab.
* In `{Ktn,Sbg,Tir,Wr,Stmk,Vbg}SG` rechnet keine zurückgerechnete Frist mehr mit `rueckwaerts`; Stmk und Vbg haben keine solche
  Frist. Die vorwärts gerechneten Abrechnungsfristen sind unberührt.
* Keine veralteten Stellen („Sonntag oder Feiertag“, „verschieben rückwärts nicht“) in diesen Modulen und in
  `Fragen/Sammlungen.lean`; `site/befunde.md` sagt zu diesen Fristen nichts, `site/module.md` nennt nur Satznamen.
* Außerhalb des Auftrags: `ZivMediatG/Eintragung.lean` (Antrag an eine Behörde) rechnet weiter mit `rueckwaerts`; laut
  `reviews/2026-12-23-pr1313-maintainer.md` ist das zu #1312 noch offen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Docstring in `Grundlagen/Sammlungsrecht.lean` auf „rechnerischer Sonntag“ berichtigt. |
| 2 | Fälle mit rechnerischem Samstag in `ktn_antrag_vier_wochen_grenze`, `sbg_anzeige_grenze_vierzehn`, `tir_antrag_zwei_monate` und `wr_antrag_zwei_monate` ergänzt. |
| 3 | Zeile in `CORRECTIONS.md` (Integrations-Commit). |
| 4 | Befund `wr_antrag_zwei_monate` umformuliert. |
