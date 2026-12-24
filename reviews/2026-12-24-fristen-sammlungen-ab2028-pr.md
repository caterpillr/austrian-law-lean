# Review: Rückfristen der Sammlungsgesetze, Feiertage jedes Jahres, Materialien zu § 33 ForstG

Geprüft: (a) `KtnSG`, `SbgSG`, `TirSG`, `WrSG`, `Grundlagen/Sammlungsrecht` (Issue #1312); (b) `Grundlagen/FristendeWerktag` und die Umstellung in
`BFAVG/Beschwerde`, `BFAVG/Schubhaftkontrolle`, `FPG/Ausreisefrist`, `GRBG/Beschwerde`, `GSchG/Listen`, `LFG/Strafen`, `PassG/Ausstellung`
(Issue #935); (c) der Punkt ‚Materialien zu Abs 2 und 3‘ in `ForstG/Betreten`. Grundlage: Wortlaut § 33 Abs 2 AVG (`NOR40254631`), § 84 Abs 1
Z 5 StPO (`NOR40124598`), § 7 Abs 2 ARG, ErläutRV 1266 und AB 1677 BlgNR XIII. GP (Texterkennung der gescannten Originale).

**Urteil: nach kleinem Fix.** Kein falsches Ergebnis in den Modellen gefunden.

## Gegenrechnung

| Fall | erwartet | Modell |
|---|---|---|
| AVG / StPO, rechnerisch 24. 12. 2025 (Mi) | 29. 12. / 24. 12. | gleich |
| AVG / StPO, rechnerisch 22. 12. 2029 (Sa) | 27. 12. / 24. 12. | gleich |
| beide, Karfreitag 14. 4. 2028 | 18. 4. 2028 | gleich |
| beide, 30. 12. 2028 (Sa) | 2. 1. 2029 | gleich |
| beide, 29. 2. 2028 (Di) | 29. 2. 2028 | gleich |
| zwei Monate vor 29. 4. 2028 und vor 30. 4. 2028 | 29. 2. 2028 | gleich |
| zwei Monate vor 29. 2. 2028 (Monatsletzter) | offen 29. bis 31. 12. 2027 | gleich |
| zwei Monate vor 30. 6. 2028 (rechnerisch So 30. 4.) | offen 28. bis 30. 4. 2028 | gleich |
| zwei Monate vor 1. 3. 2027 (rechnerisch 1. 1.) | offen 31. 12. 2026 bis 1. 1. 2027 | gleich |

Die Grenztage der Sätze in den vier Sammlungsmodulen (Samstag, Sonntag, Karfreitag, 24. Dezember) und die Beispiele für 2028 und 2029 in den
sieben Modulen stimmen mit der eigenen Rechnung überein. Die Regelwahl (StPO in `GRBG` und beim Einspruch nach § 16 Abs 2 `GSchG`, sonst AVG)
passt zu den Köpfen. Die geänderten Sätze sagen, was ihre Docstrings sagen; keiner hat eine unerfüllbare Voraussetzung. `Fragen/Sammlungen`
und die übrigen Fragen und Fälle, die die Module verwenden, wurden durchgesehen: keine veraltete Stelle zum alten Verhalten gefunden.

Die wörtlichen Stellen in `ForstG/Betreten` wurden in der Texterkennung wiedergefunden (Zeilenumbrüche und zwei Spalten beachtet). Auch die
Angaben zu lit b und lit c, zu den zwei und drei Metern, zum ‚Lagern über den Tag hinaus‘ und zum Ausschussbericht (zu § 33 nur Abs 3) treffen zu.

## Befunde

1. **Klasse 4: `ForstG/Betreten.lean`, ‚Materialien zu Abs 2 und 3‘.** „Im Allgemeinen Teil (S. 95)“: Die Stelle steht nicht im Allgemeinen Teil
   der Erläuterungen, sondern in deren Besonderem Teil, in der Einleitung ‚ZUM UNTERABSCHNITT C (Benützung des Waldes zu Erholungszwecken)‘, die
   auf S. 94 beginnt. Die Seitenzahl stimmt. Richtig etwa: ‚In der Einleitung zum Unterabschnitt über die Benützung des Waldes zu
   Erholungszwecken (S. 95)‘.
2. **Klasse 4: `Grundlagen/FristendeWerktag.lean`, ‚Nicht modelliert‘.** Genannt ist nur, dass § 7 Abs 2 ARG nicht zeitlich unterschieden wird.
   Dasselbe gilt für § 33 Abs 2 AVG und § 84 Abs 1 Z 5 StPO: Die Bausteine wenden den heutigen Wortlaut auf jedes Jahr ab 2000 an, die
   herangezogenen Fassungen gelten erst seit 2023 bzw. 2011. Frühere Fassungen sind nicht geprüft. Einen Satz ergänzen.

## Nicht geprüft

Kein Bau, keine Mutation, kein ganzes Gate; nur eine Testdatei mit `#eval` für die Grenztage. Keine Abfrage beim RIS. Frühere Fassungen der
Vorschriften nicht gelesen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Fundstelle S. 95 als Allgemeiner Teil bezeichnet (Klasse 4) | In `ForstG/Betreten.lean` als Einleitung zum Unterabschnitt bezeichnet, ebenso im früheren Review. |
| Frühere Fassungen von § 33 Abs 2 AVG und § 84 Abs 1 Z 5 StPO nicht genannt (Klasse 4) | In `Grundlagen/FristendeWerktag.lean` unter „Nicht modelliert“ ergänzt. |
