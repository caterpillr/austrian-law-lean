# Nachtrag der Maintainer zu PR #1255

Stand 22. 12. 2026. Der Bericht des zweiten Lesers steht in `reviews/2026-12-22-nachtraege-review.md` (11 Befunde). Jeder Befund wurde am Normtext oder am Repo geprüft; alle elf treffen zu.

## Befunde und Erledigung

1. **Überholter Betrag.** Bestätigt an der Verlautbarung der Statistik Austria (siehe unten) und an § 16 Abs 6 MRG. Neu `betraegeAb2026`; die Frage antwortet 2,25 Euro mit Stand und Hinweis auf den 1. April 2027.
2. **§ 45 Abs 2 als Befund statt Lesart.** Der strittige Fall (bisher unter zwei Dritteln des zulässigen Betrags, aber nicht unter dem Betrag der Kategorie A) ist jetzt `.offenAbs1Voraussetzung`; Lesart und Gegenlesart stehen in Docstring und Köpfen. Kein Issue angelegt.
3. **`test_richtlinien.py`.** Rz 811a und 811e nachgetragen, Zahl 111, Abrufdatum 22. 12. 2026.
4. **CORRECTIONS.** Drei Zeilen ergänzt.
5. **`FRAGEN_GRUPPE`.** `MietAltvertraege` eingetragen.
6. **Satzname.** `runde46b_mono`.
7. **Übergangsrecht.** Verweis auf `MRG.Uebergang1993`; im GKTG Art. XVII § 17 BGBl. I Nr. 111/2007 (Wortlaut im Bundesgesetzblatt geprüft).
8. **§ 33 Abs 8 EStG.** Abrufdatum, Jahr in `site/befunde.md`, Z 4 unter ‚Nicht modelliert‘, Rechtsprechungsabfrage mit Ergebnis.
9. **K-BStG.** Beide weiteren Lesarten im Kopf.
10. **`zahlungspflichtigAntrag182`.** Im Docstring als reine Abbildung der Eingabe ausgewiesen; eine Verbindung mit der Rolle hätte einen Parameter ohne Wirkung ergeben.
11. **Kopf der Altvertragsfragen.** Berichtigt.

## Beträge ab 1. April 2026

Außerhalb des PR, als eigener Commit. Quelle: Statistik Austria, ‚Valorisierung nach dem Richtwertgesetz und dem Mietrechtsgesetz‘, https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf, abgerufen am 22. 12. 2026 (SHA-256 `f8b429d65bf2c79cb626efb314131bc6753f3da94f08b83da7540cc5cdd388b4`).

Jeder neue Betrag ist der alte mal 1,01, auf ganze Cent gerundet (bis zu einem halben Cent ab). Die Grenze von einem Prozent gilt vor der Rundung; gerundet kann der Schritt etwas größer sein (2,96 auf 2,99 Euro).

| Bestimmung | bis 31. 3. 2026 | ab 1. 4. 2026 | im Repo |
| --- | --- | --- | --- |
| § 45 Abs 1 MRG, A / B / C, D brauchbar / D unbrauchbar | 2,96 / 2,23 / 1,49 / 1,12 | 2,99 / 2,25 / 1,50 / 1,13 | `betraegeAb2026` |
| § 45 Abs 2, § 46 Abs 2 MRG | 4,47 | 4,51 | `betraegeAb2026` |
| § 15a Abs 3 MRG, A / B / C / D | 4,47 / 3,35 / 2,23 / 1,12 | 4,51 / 3,38 / 2,25 / 1,13 | `kategoriebetragAb2026` |
| § 16 Abs 5 MRG, unbrauchbar / brauchbar | 1,12 / 2,23 | 1,13 / 2,25 | `KategorieD` |
| § 18 Abs 5 Z 1 MRG | 1,12 | 1,13 | Prosa |
| § 20 Abs 1 Z 1 lit b MRG | 1,12 | 1,13 | `kategorieDBetrag` |
| Richtwert Burgenland / Kärnten / Niederösterreich | 6,09 / 7,81 / 6,85 | 6,15 / 7,89 / 6,92 | `richtwertAb2026` |
| Richtwert Oberösterreich / Salzburg / Steiermark | 7,23 / 9,22 / 9,21 | 7,30 / 9,31 / 9,30 | `richtwertAb2026` |
| Richtwert Tirol / Vorarlberg / Wien | 8,14 / 10,25 / 6,67 | 8,22 / 10,35 / 6,74 | `richtwertAb2026` |

Die Beispielverträge der Mietvertragsprüfung sind vor dem 1. April 2026 geschlossen und behalten die alten Beträge; die Schnappschüsse sind unverändert.

## Offen

* WWBG: Die Wohnbeihilfe-Beispiele rechnen weiter mit dem Richtwert von 2023; der Zuschlag nach § 6 Abs 4 WWBG ändert sich mit dem Richtwert und ist nicht nachgerechnet. Das Jahr steht dabei.
* § 45 Abs 2 MRG: keine Rechtsprechung zur Voraussetzung des Abs 1 gelesen.
* K-BStG: Obsorge bei minderjährigen Nachkommen bleibt `nichtGeregelt`.

## Prüfungen

Geänderte Module samt Aufrufern mit `--wfail` gebaut; Quellen-, Zitate-, Hinweise-, Stellen-, Kernlogik-, Hash- und Richtlinienprüfung, `test_richtlinien.py`, `test_ris.py`, `test_gesetze.py` und der Schnappschuss der Mietvertragsprüfung sind grün. Kein Gate und kein Vollbau.

## Mutationstest

`tools/mutiere.py`, ein Prozess, 22. 12. 2026. Kein Überlebender außer zwei gleichwertigen.

| Definitionen | Mutanten / gültig / getötet / überlebt |
| --- | --- |
| `KtnBStG.obsorge` | 15 / 15 / 15 / 0 |
| `StmkLBG`: `hoechstfristW`, `rechtzeitigW` | 10 / 9 / 9 / 0 |
| `OoeLBG.obergrenzeMitKuehlungW` | 6 / 6 / 6 / 0 |
| `BgldLBG.obergrenzeAchtTageW` | 6 / 6 / 6 / 0 |
| `GKTG`: `gesamt`, `einzelgebuehr`, `zuschlag21`, `zahlungspflichtigAntrag182` | 75 / 64 / 62 / 2 |
| `erstattungEinzeln`, `erstattungGesamt` | 9 / 7 / 7 / 0 |
| `geordnet` | 3 / 3 / 3 / 0 |
| `anhebung45Geschaeft`, `betraegeAb2026` | 31 / 31 / 31 / 0 |
| `kategoriebetragAb2026`, `kategorieDAb2023` | 12 / 12 / 12 / 0 |
| `kategorieDBetrag`, `letzterBekannterStand` | 91 / 87 / 87 / 0 |
| `richtwertAb2026` | 18 / 18 / 18 / 0 |

Die zwei Überlebenden im GKTG (`einzelgebuehr`, `zuschlag21`) vertauschen die Argumente von `vH`; `vH p betrag` rechnet mit dem Produkt, die Mutanten sind gleichwertig.

## Gate

Volles Gate auf `b1b26628` (22. 12. 2026): alle 18 Prüfungen grün, einschließlich der Negativkontrollen.
