# Review vom 6. Dezember 2026: Paper, Abschnitt „Stufenbau und Unionsrecht“ (sec:stufenbau)

Geprüft: `git diff paper/oesterreichisches-recht-in-lean4.tex` (neuer Abschnitt, Zusammenfassung, Datum) gegen `Grundlagen/Stufenbau.lean`,
`Grundlagen/Unionsrecht.lean`, `reviews/2026-12-06-ap101.md`, `-ap102.md`.

## Funde und Änderungen (nur in der .tex-Datei)

1. **Baugesetze als Rang** war als Tatsache formuliert („Über dem sonstigen Verfassungsrecht stehen seine Grundprinzipien“). Der Modulkopf nennt es eine
   Lesart, G 75/92 trägt den Rang nicht. Umformuliert: Wortlaut nennt nur „Gesamtänderung“, Rang ist Lesart des Modells.
2. **`nicht_total`**: Satz vermischte Rechenergebnis und Rechtsaussage. Jetzt: Rechenergebnis über `direkt`; dass Bund und Land nebeneinander stehen, ist eine Entscheidung.
3. **„Welche Regel dann gewinnt, sagt kein Gesetz“** war zu stark (RS0008900 Kodifikation, RS0008785, RS0108891). Ergänzt; vermerkt, dass ein ausdrücklicher Satz
   zu lex specialis nicht gefunden wurde; `metaregel_aendert_antwort` als Beispiel, nicht als Erkenntnis.
4. **Anlassfall / Fehlerkalkül**: Vorbehalt „sofern der VfGH nicht anderes ausspricht“ (Art 139 Abs 6, Art 140 Abs 7) fehlte; ergänzt, im Modell nicht abgebildet.
5. **Anwendungsvorrang gegenüber Verfassungsrecht**: Annahme des Moduls (EuGH 11/70 Rn 3 belegt die Sicht des EuGH, VfGH-Rechtssatz fehlt). Ergänzt mit Fußnote;
   Simmenthal mit Rn 21/23.
6. **„dann bleibt nur die richtlinienkonforme Auslegung“** widersprach dem folgenden Charta-Satz; eingeschränkt („soweit keine Charta-Bestimmung eingreift“).
7. **`charta_verdraengt_richtlinie_nicht`**: gilt nur mit den Parametern `unbedingt`, `durchfuehrung`, `auslegungMoeglich := false`; im Text ergänzt, Beleg nur für Art 31 Abs 2 GRC.

Ohne Fund: alle genannten Satznamen existieren (`halbordnung_hoeher`, `nicht_total`, `jede_regel_halbordnung`, `regelkonflikt_posterior_specialis`,
`metaregel_aendert_antwort`, `aufhebung_wirkt_ab_inkrafttreten`, `anlassfall_nie_anwendbar`, `richtlinie_unmittelbar_iff`, `charta_verdraengt_richtlinie_nicht`) und beweisen,
was der Text sagt (nach den Änderungen). Das `direkt`-Listing stimmt mit dem Modul überein. Offene Frage zu 8 ObA 23/23z (Weg des OGH) und Unilever-Ausnahme sind im Text richtig
wiedergegeben; die Ausnahmen Bund/Land (Art 12, 15 Abs 6) stehen im Text.

## Stichproben EuGH (publications.europa.eu, deutsche Fassung)

| Urteil | Datum | Rn |
|---|---|---|
| Pfeiffer C-397/01 | 5. 10. 2004 stimmt | Rn 116 stimmt |
| Dominguez C-282/10 | 24. 1. 2012 stimmt | Rn 23 und 25 stimmen |
| Unilever Italia C-443/98 | 26. 9. 2000 stimmt | Rn 49 bis 51 stimmen |
| Max-Planck C-684/16 | 6. 11. 2018 stimmt | Rn 66 bis 68, 74, 81 stimmen |
| LB C-120/21 | 22. 9. 2022 stimmt | (Tenor) |
| Ratti 148/78, Marshall 152/84, Faccini Dori C-91/92, Costa 6/64, Simmenthal 106/77, 11/70 | alle Daten stimmen | nicht einzeln geprüft |

## Bau

`latexmk -pdf` baut ohne Fehler, keine Overfull-Boxen (Log: 0).
