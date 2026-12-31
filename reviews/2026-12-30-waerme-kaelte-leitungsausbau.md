# Review: Wärme- und Kälteleitungsausbaugesetz (WKLAG, Fragen/WaermeKaelteleitung), 30. 12. 2026

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-waerme-kaelte-leitungsausbau-pr.md`.

Grundlage: RIS-Texte im Zwischenspeicher (§§ 2, 4, 5, 6, 8, 15). Klassen: 1 = falsches Ergebnis für eine Person, 2 = falsche Aussage
oder fehlende Bedingung in Prosa oder Kopf, 3 = Kleinigkeit. Keine Rechtsauskunft.

| Nr | Kl | Stelle | Gesetz (Wortlaut) | Was das Modell tut |
|---|---|---|---|---|
| 1 | 1 | `Foerderhoehe.eingehalten`, `hoechstgrenzenAm`; Befund „Beide Prozentgrenzen gelten immer“ | § 6 Abs 2 Z 1: „in Sanierungsgebieten … 50 vH der gesamten Investitionskosten, höchstens jedoch 200 000 Euro pro Megawatt“; § 5 Abs 2: „höchstens 35 vH in Bezug auf die Gesamtinvestitionen“ | Gesamt 100, Mehrkosten 100, Förderung 40 im belasteten Sanierungsgebiet: hartes `false`. Die Funktion hat keine Eingabe dafür, „Nicht modelliert“ schützt das Ergebnis nicht. Der Konflikt § 5/§ 6 wird im Code entschieden und nicht genannt; offen führen und als Wortlautfrage ausweisen. |
| 2 | 1 | `Fristen.umstellungsplanRueckzug` | § 15 Abs 3: „Förderansuchen, für die … kein Umstellungsplan … vorgelegt wird, gelten als zurückgezogen.“ | Keine Eingabe, ob das Ansuchen noch offen ist. Ein 2015 gestelltes, längst zugesagtes und vertraglich erledigtes Ansuchen ohne Plan ergibt `some .ja` („zurückgezogen“). Dass die Regel erledigte Ansuchen nicht trifft, ist zumindest eine offene Lesart. |
| 3 | 1 | `Fristen.beginnRechtzeitig` (auch `abschlussInFrist` mit Spielraum 0 und Beispiel 1. 2. 2026 = `nein`) | § 8 Abs 2: „spätestens 12 Monate nach Förderzusage zu beginnen“; Verschiebung am Wochenende (§ 903 ABGB) nicht geklärt | Zusage 30. 4. 2022: Fristende Sonntag, 30. 4. 2023, danach Feiertag; Beginn am 2. 5. 2023 ergibt `some false`. Anders als beim Abschluss gibt es keine Spielraum-Eingabe, obwohl Annahme (3) eine „Eingabe“ ankündigt. Das Ende B für 31. 1. 2022 ist ein Samstag (31. 1. 2026), das Beispiel legt Sonntag = `nein` fest. |
| 4 | 2 | Frage `frage_foerderhoehe` | § 15 Abs 4: „Für Förderansuchen, die nach diesem Zeitpunkt eingereicht wurden, werden keine Fördermittel … zur Verfügung gestellt.“ | Antwort im Präsens „höchstens 20 000 Euro“ ohne Hinweis, dass für neue Ansuchen (nach dem 31. 12. 2020) gar nichts zugesagt wird. Der Satz beweist zudem nicht, dass 20 000 Euro zulässig sind. |
| 5 | 2 | `Fristen`, Befunde „zwei Lesarten“, „Vor Lesart A … sicher `ja`“; Frage `frage_bauzeit` | § 8 Abs 2: „zu beginnen und spätestens 36 Monate danach abzuschließen“ | Die naheliegende Lesart „36 Monate nach dem (tatsächlichen) Beginn“ fehlt. Bei Baubeginn vor der Zusage (z. B. 1. 3. 2021, Zusage 31. 1. 2022) endet sie am 1. 3. 2024, das Modell sagt bis 31. 1. 2025 `ja`; „in jedem Fall rechtzeitig“ stimmt dann nicht. |
| 6 | 2 | `Foerderhoehe`, „Nicht modelliert“ und Annahmen | § 6 Abs 3: „sowohl für das Infrastrukturprojekt als auch die Infrastrukturleitung jeweils eine Förderung“ | Ein kombiniertes Projekt hat je Teil eine eigene Leistungsgrenze; `eingehalten` hat nur ein `kW` und kann bei der Summe fälschlich `false` geben. Abs 3 wird nirgends genannt. |
| 7 | 2 | `Foerderhoehe`, „Nicht modelliert“, erster Punkt | § 6 Abs 2 Z 2: nur ein Satz („bei Infrastrukturleitungen …“) | Der Kopf nennt „Z 2 Satz 2 (Sanierungsgebiete …)“. Den gibt es nicht; gemeint sind Z 1 Satz 2 und 3 und Z 5 Satz 2. |
| 8 | 2 | `Voraussetzungen.kumulierungOk`, Befund „trifft nur Fernwärme und Fernkälte“ | § 4 Abs 4: „für ein Fernwärmeausbauprojekt … Dies gilt nicht für Infrastrukturanlagen“; § 5 Abs 4: „Grenzen … zu reduzieren“ | Bei `infrastruktur` ergibt sich `some true` auch, wenn die Bundesförderung allein die Grenze übersteigt; ausgenommen ist nur die Zusammenrechnung. Fernkälte stützt sich auf § 5 Abs 4, der weder zitiert noch unter „Nicht modelliert“ steht. |
| 9 | 2 | `Fristen`, „Geltungsbeginn“; auch `Voraussetzungen` | Fassung § 8 und § 15 seit 28. 7. 2021 | „Die Funktionen antworten für ein Beurteilungsdatum davor mit `none`“ gilt für `umstellungsplanRueckzug` nicht (Stichtag 2020 ergibt `some .offen`). Die Fristen gelten im Modell auch für Zusagen vor dem 28. 7. 2021, wenn nur heute beurteilt wird; die alte Fassung ist nicht gelesen und das Übergangsrecht nicht genannt. |
| 10 | 3 | `Foerderhoehe`, Befund „Geothermie-Projekte bleiben bei der Leistungsgrenze“ | § 6 Abs 2 Z 5: „in Z 1 bis Z 3 … gilt nicht für Fernkälteprojekte“ | Es gibt keine Geothermie-Eingabe; `fernkaelte = true` streicht die Grenze auch für Z 4. |
| 11 | 3 | `Voraussetzungen`, Befund zu `mittelFuerAnsuchen` | § 15 Abs 4 | „sagt nur ‚nein‘ …, nicht ‚ja‘ für Ansuchen davor“; die Funktion liefert aber `some true`. |
| 12 | 3 | Frage `frage_bauzeit` | — | Antwort beginnt mit „Das ist zum Teil offen“ statt Ja, Nein oder „Das ist offen“. Der Satz prüft weder das Ende 31. 1. 2026 noch das `nein` danach. |
| 13 | 3 | „Nicht modelliert“ aller Module | § 4 Abs 2 Schlussteil: „nur in jenem Ausmaß gewährt, das dem Anteil der Jahreserzeugung … entspricht“; § 4 Abs 6; § 1 Abs 2: „nur dann zu fördern, wenn“ | Die anteilige Kürzung ist rechenbar und wird nicht genannt; § 4 Abs 6 und § 1 Abs 2 fehlen in der Liste. |

Geprüft ohne Befund: 35 vH, 50 vH (inklusive), 200 000 Euro/MW = 20 000 Cent/kW, 24 Mio je Land, § 2 Abs 1 („nach“, exklusiv),
§ 4 Abs 3 („mehr als 50 vH“), Stichtag 31. 12. 2020, Umstellungsfrist 28. 7. 2022, Klemmregel.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `Foerderhoehe.hoechstgrenzenW` mit Schalter `sanierung`; in einem Sanierungsgebiet ist die 35-vH-Gesamtgrenze bei Verletzung `offen` (Lesart 50 vH der Gesamtkosten), sonst `nein`. Befund und Beispiele angepasst. `eingehalten` bleibt `Bool`. |
| 2 | Behoben: `umstellungsplanRueckzug` nimmt `erledigt` als Eingabe; erledigte Ansuchen und Stichtage vor 28. 7. 2021 ergeben `none`. Lesart in Befund und Kopf benannt. |
| 3 | Behoben: `beginnRechtzeitig` hat den Spielraum in Tagen als Eingabe wie der Abschluss; Beispiel mit Sonntag als Fristende. |
| 4 | Behoben: Frage und Antwort nennen § 15 Abs 4 (keine Mittel nach dem 31. 12. 2020). |
| 5 | Teilweise: Lesart C (36 Monate ab tatsächlichem Beginn) als Befund und Annahme 5 benannt, nicht gerechnet; die Frage sagt jetzt „nach der Zusage begonnen“. |
| 6 | Benannt: § 6 Abs 3 (Summe über Teile) steht unter „Nicht modelliert“. |
| 7 | Behoben: Verweis auf „Z 1 Satz 2 und Z 5 Satz 2“ statt „Z 2 Satz 2“. |
| 8 | Behoben: Befund und Docstring sagen, dass für Infrastruktur nur die Zusammenrechnung entfällt; § 5 Abs 4 steht unter „Nicht modelliert“. |
| 9 | Behoben: `umstellungsplanRueckzug` gibt `none` vor dem 28. 7. 2021. |
| 10 | Behoben: Befund zu Geothermie korrigiert. |
| 11 | Behoben: Befund zu `mittelFuerAnsuchen` sagt, dass `some true` nur „nicht entgegenstehend“ heißt. |
| 12 | Behoben: Antwort beginnt mit „Das ist offen.“ |
| 13 | Behoben: § 4 Abs 2 Schlussteil, § 4 Abs 6 und § 1 Abs 2 stehen unter „Nicht modelliert“ in `Voraussetzungen.lean`. |

Zweite Prüfrunde nach den Änderungen: nicht durchgeführt (Haiku-Lauf, ein unabhängiger Reviewer).
