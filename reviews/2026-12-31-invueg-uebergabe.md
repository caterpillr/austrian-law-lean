# Review: INVUEG/Uebergabe.lean and Fragen/Auslieferung.lean (static, no Lean build)

Step 1 answers (statute only, written before opening Lean): (a) Iceland/Norway, warrant, custodial sentence or measure in absentia: any of Z 1-3 yes = not barred by Abs 3; all no = inadmissible; else unclear. (b) 6.8.2002: §§ 1, 2 not applied, ARHG + agreements; 7.8.2002: §§ 1, 2 apply. (c) UK: no cut-off. (d) §§ 1, 2(1)(2), 3-6, 7(1)(3), 8, 9.
The core results (Z 1-3 as alternatives, 6/7 August boundary, UK exempt from Abs 2) agree. Uebergabe = U, Fragen = F.

| # | cl | file, place | finding | statute (exact) | fix |
|---|----|-------------|---------|-----------------|-----|
| 1 | 1 | U header "Modell" l.40-42; `Ergebnis.stehtNichtEntgegen` docstring l.115 | Says § 11 EU-JZG is the "übergeordnete Norm" whose other requirements are not checked. For Iceland/Norway § 11 does not apply at all; Abs 3 replaces it. | § 2 Abs 3: „§ 11 EU-JZG ist im Verhältnis zu Island und Norwegen nicht anzuwenden“ | "§ 11 EU-JZG gilt hier nicht; die übrigen Voraussetzungen der Übergabe (EU-JZG nach § 2 Abs 1, § 2 Abs 2) sind nicht geprüft." |
| 2 | 1 | F `frage_norwegen_vorladung` l.24-25 | Question "Steht dem ... etwas im Weg?", answer "Ja, dieses Hindernis steht nicht entgegen." The "Ja" says the opposite of the answer. | § 2 Abs 3: „nur zulässig, wenn“ | "Ist die Übergabe nach § 2 Abs 3 wegen des Abwesenheitsurteils ausgeschlossen? Nein. ... Weitere Voraussetzungen sind nicht geprüft." |
| 3 | 1 | U `anwendung` l.153-161, `Staat` docstring l.88, title l.5 | `Staat` is "an den ... oder von dem übergeben wird" and `anwendung` has no direction. § 7 Abs 2 covers only warrants FROM Island/Norway; for an Austrian warrant to Iceland with a 2002 offence `arhgGilt` is wrong. § 2 Abs 3 likewise concerns surrender from Austria only. | § 7 Abs 2: „auf die Vollstreckung eines Haftbefehls aus Island und Norwegen“ | State in `Staat`, `anwendung`, `Anwendung` and Befunde that only incoming warrants are meant (or add a direction parameter). |
| 4 | 1 | U `uebergabeAbwesenheit` l.131-138 (also docstring, Befunde l.58) | The flag `inAbwesenheit : Bool` and the text say "Strafe". A non-custodial sentence in absentia with three `nein` yields `unzulaessig`, though Abs 3 does not cover it. The custodial preventive measure is missing from docstring and Befund. | § 2 Abs 3: „einer in Abwesenheit verhängten Freiheitsstrafe oder zur Vollziehung einer in Abwesenheit angeordneten vorbeugenden Maßnahme, die mit Freiheitsentziehung verbunden ist“ | Rename/document the flag as "Freiheitsstrafe oder freiheitsentziehende vorbeugende Maßnahme in Abwesenheit"; adjust Befund. |
| 5 | 2 | U l.61-62, `Anwendung.arhgGilt`, `anwendung` docstring; F `frage_island_tat_6_8_2002` | "gilt das ARHG, nicht das INVÜG" / "Gilt ... das Übergabegesetz? Nein": only §§ 1 and 2 are excluded, not the whole law. | § 7 Abs 2: „§§ 1 und 2 sind jedoch ... nicht anzuwenden“ | Say "§§ 1 und 2 INVÜG gelten nicht"; question: "Gelten dafür die Übergaberegeln der §§ 1 und 2?" |
| 6 | 2 | U "Rechtsprechung" l.52-54 | Claims the title search covered Justiz; INDEX.md says Vwgh, Lvwg, Vfgh only. The Justiz search (judikatur-1.txt) was a search in the Norm field for 'Übergabeverfahren Island Norwegen', headnotes only, not decision texts. Justiz is the court that matters here. | (search record, not statute) | "Titelsuche Vwgh, Lvwg, Vfgh ohne Treffer; bei Justiz nur Normfeld der Rechtssätze abgefragt, Entscheidungstexte nicht durchsucht." Or run the Justiz search. Drop `bin/ris_gate.py`. |
| 7 | 2 | U l.47-48, l.195 (unsicher) | "One of several offences early, so the whole warrant goes to ARHG" is a reading; a per-offence split is arguable. The Lesart covers dates and continuing offences, not this; „zumindest teilweise“ is used to justify it. | § 7 Abs 2: „dem Taten zugrunde liegen, die zumindest teilweise vor dem 7. August 2002 begangen worden sind“ | Name it as Lesart with the counter-reading (split by offence). |
| 8 | 3 | U "Nicht modelliert" l.69-76 | § 1 is missing; for § 2 Abs 2 only the second sentence is named. | § 2 Abs 2: „§ 5a EU-JZG ist nicht anzuwenden.“ / § 1: „Dieses Bundesgesetz regelt das Übergabeverfahren ...“ | Add § 1 and § 2 Abs 2 Satz 1. |
| 9 | 3 | F `frage_island_tat_6_8_2002` answer; U Befunde l.62 | Only ARHG is named; the agreements are dropped. | § 7 Abs 2: „und zwischenstaatliche Vereinbarungen anzuwenden, die am 31. Oktober 2019 in Geltung standen“ | Add them. |
| 10 | 4 | U l.14 | "(Satzanfang)": the quote is the second half of the sentence, after the semicolon. | § 2 Abs 3 | "(Satz, zweiter Halbsatz)". |
| 11 | 4 | U l.33-34 | "das Modell übernimmt den Tag (1. 11. 2025)": no definition uses it. | § 7 Abs 3: „mit dem der Kundmachung folgenden Tag“ | "laut RIS 1. 11. 2025". |
| 12 | 4 | U l.69 | "§ 3 bis § 6: Verweise auf das EU-JZG": § 6 Abs 2 and 3 are not. | § 6 Abs 3: „Bestimmungen über die Auslieferung in anderen Bundesgesetzen ...“ | List § 6 Abs 2, 3 separately. |
| 13 | 4 | U `island_vor_stichtag` l.205; F l.29 | "jede Tat vor dem Stichtag ausreichend" is proven only for a one-element list. "betrifft in Österreich eine Tat" reads as if the offence was in Austria. | n/a | "eine einzelne Tat"; "Österreich soll einen Haftbefehl aus Island wegen einer Tat ... vollstrecken". |

Otherwise: constructors `unzulaessig`, `offen`, `nichtModelliert`, `nichtGeklaert` are honest; `stehtNichtEntgegen` is honest apart from finding 1. All four answers begin with Ja/Nein (finding 2: wrong one). Boundary correct. "Fassung ab 1. 11. 2025" agrees with INDEX.md.
Outside scope: the worktree also modifies `stand/StKBFG-Durchfuehrungsverordnung-2023-20001761.json` (added `indizes`); harmless, but decide whether it belongs in the commit.

Gesamturteil: the decision logic is largely right, but not ready to merge as is: fix findings 1-6 (wrong statement on § 11 EU-JZG, a reversed answer, direction and custodial scope, overstated search); 7-13 are small.

## Erledigung

| # | Stand | Was geschah |
|---|-------|-------------|
| 1 | erledigt | Modell-Abschnitt und Docstring: § 11 EU-JZG ist für Island und Norwegen durch § 2 Abs 3 ersetzt (Zitat). |
| 2 | erledigt | Frage 2 umformuliert; Antwort „Nein, dieses Hindernis steht nicht entgegen“. |
| 3 | erledigt (Dokumentation) | Der Staat im Modell ist der Aussteller; die Richtung ist als Lesart im Dateikopf genannt, nicht im Code entschieden. |
| 4 | teilweise | Der Schalter heißt jetzt `inAbwesenheitFreiheitsentziehend` (Docstring nennt Geldstrafen als `false`). Die Befunde-Zeile nennt noch „Strafe“ (offen). |
| 5 | erledigt | Befund: nur §§ 1 und 2 fallen weg, der Rest bleibt. |
| 6 | erledigt | Rechtsprechung beschreibt jetzt Titelsuche (Vwgh, Lvwg, Vfgh) und die beiden Justiz-Rechtssatzabfragen; Entscheidungstexte nicht durchsucht. |
| 7 | teilweise | Als Lesart „unsicher“ markiert; Aufteilung nach einzelnen Taten nicht modelliert (offen). |
| 8 | erledigt | „Nicht modelliert“: § 1, § 2 Abs 2 Satz 1 (§ 5a EU-JZG) und die Übereinkommen ergänzt. |
| 9 | erledigt | Befund und „Nicht modelliert“ nennen die Vereinbarungen vom 31. 10. 2019. |
| 10 | offen | Zitat „(Satzanfang)“ noch nicht präzisiert. |
| 11 | offen | „1. 11. 2025“ im Modell ungenutzt; steht als RIS-Datum im Kopf. |
| 12 | offen | § 6 Abs 2 und 3 nicht getrennt aufgeführt. |
| 13 | offen | `island_vor_stichtag` gilt nur für eine Tat (Docstring sagt „jede Tat“); Frage 1 nennt „in Österreich eine Tat“. |

Offen geblieben sind 4 (Befundzeile), 7, 10 bis 13: kleine Wort- und Beleg-Fragen; sie stehen in `PR.md` unter offenen Punkten.
