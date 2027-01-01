# Review: Klubfinanzierung Burgenland, Niederösterreich, Oberösterreich (parteien-klubs-2)

## Prüfung

Unabhängige Gegenprüfung: zuerst eigene Antworten aus den drei Gesetzestexten (Fassung 1. Jänner 2027), dann Vergleich mit den fünf Lean-Dateien. Kein Netzzugriff, kein Build.

| Funktion | Stelle | tragende Worte | Ergebnis |
|---|---|---|---|
| `anteilCent?` | Bgld/Oö § 2 Abs 2 | „im Verhältnis der Anzahl ihrer Mitglieder“ | stimmt; Fund 7 |
| `monatserstesNach` | Bgld/Oö § 3 Abs 2 | „der Monatserste, der der Veränderung folgt“ | Fund 4 |
| `zaehlendeMitglieder` | Bgld § 2 Abs 3 | „nicht zu berücksichtigen“ | stimmt |
| `teilbetragCent?`, `zahlungstermine` | Bgld § 3 Abs 1 | „in vier gleich großen Teilbeträgen“ | stimmt |
| `zahlungstermineAm` | Bgld § 4 Abs 1 | „mit 1. Jänner 2013 in Kraft“ | Fund 5 |
| `klubBildet` | NÖ § 1 Abs 1 | „Mehr als drei Abgeordnete“ | Grenze stimmt; Fund 3 |
| `klubAnteilCent?`, `klubAnteilAm` | NÖ § 2 Abs 2, § 4 | „erhöhen sich im gleichen Verhältnis“ | Fund 1, 5 |
| `foerderBeginn` | NÖ § 2 Abs 3 | „folgenden Quartal“ | stimmt |
| `letzterFoerdertag` | NÖ § 2 Abs 3 | „mit Ablauf jenes Quartals“ | Ergebnis stimmt; Fund 8 |
| `aenderungWirksamAb` | NÖ § 2 Abs 4 | „am Beginn eines Quartals“ | stimmt |
| `ersteRate`, `weitereRate`, `klubraten_summe` | NÖ § 3 Abs 2 | „Ausgleich auf den vollen Beitrag“ | stimmt (Centrundung als Lesart) |
| `antragsfrist` | Oö § 1 Abs 3 | „bis zum 31. Dezember für das Folgejahr“ | stimmt; Fund 2 |
| `gesamtbetragCent?`, `anpassung_2026_entfaellt` | Oö § 2 Abs 1, 4 | „entfällt für das Jahr 2026“ | stimmt unter der markierten Index-Lesart |
| `gesamtbetragAm` | Oö § 2 | „in den folgenden Jahren“ | Fund 5 |
| `frauenanteilUeber40` | Oö § 2 Abs 3 | „über 40 % liegt“ | Grenze stimmt; Fund 2a |
| `zuschlagCent?`, `landesbeitragCent?` | Oö § 2 Abs 3 | „erhöht sich um 3 %“ | Fund 2, 2a |
| `halbjahresrateCent?` | Oö § 4 Abs 1, 2 | „in zwei gleichen Halbjahresraten“ | Fund 6 |
| `veroeffentlichungsfrist` | Oö § 5 Abs 1 | „bis spätestens 31. März des Folgejahres“ | stimmt |
| Fragen (neun) | alle | Antworten gegen die Texte | Inhalt bis auf Fund 2a, 3 richtig; Fund 10 |

## Funde

1. **Klasse 1.** `NOeLKFG/Klubbeitrag.lean`, `klubAnteilCent?`, `klubAnteilAm`: § 4 „Die ... Förderungen erhöhen sich im gleichen Verhältnis“ wie ein Beamtengehalt. Das Modell gibt für jeden Stichtag ab 2015 `some` mit dem Satz von 2003 als Anteil „am Stichtag“ aus, also einen sicher wirkenden, zu niedrigen Betrag. Der Kopf sagt, der geltende Betrag sei offen; der Typ sagt es nicht. Entweder Erhöhungsfaktor als Eingabe (ohne ihn `none`) oder Namen und Docstrings als Grundbetrag ohne § 4 und `klubAnteilAm` streichen.
2. **Klasse 2.** `OoeLKFG/Landesbeitrag.lean`, `landesbeitragCent?`: § 1 Abs 1 „auf ihren Antrag“, Abs 3 „bei sonstigem Anspruchsverlust“. Die Funktion kennt keinen Antrag und gibt auch bei verspätetem Antrag einen Betrag. Der Kopf („Folge `antragsfrist` gerechnet“, Antrag „Eingaben“) trifft nicht zu: es gibt weder Eingabe noch Folge.
2a. **Klasse 2.** Ebenda, `landesbeitragCent?`, `frauenanteilUeber40`, und `frage_ooe_zuschlag`: § 2 Abs 3 „Anteil der Frauen an den Mitgliedern des Landtags, die diesem Klub angehören“. Modell und Frage sagen „Klubmitglieder“ und verwenden dieselbe Zahl `mitglieder` wie für die Verteilung nach Abs 2 („Anzahl ihrer Mitglieder“). Beide Bezugsgrößen trennen.
3. **Klasse 2.** `NOeLKFG`, `klubBildet`, `frage_noe_drei_nein`: § 1 Abs 1 spricht von „Abgeordnete“, Abs 2 nur davon, dass Regierungsmitglieder dem Klub „angehören“. Der Kopf zählt sie als Lesart mit (und führt Abs 2 unter „Nicht modelliert“ als „Klubstärke“). Nach dieser Lesart bilden drei Abgeordnete plus ein Regierungsmitglied einen Klub; die Frage antwortet dennoch unbedingt „Nein“, und kein Satz zeigt den Unterschied. Offen führen oder nur Abgeordnete zählen.
4. **Klasse 2.** `Landtagsklubs/Bausteine.lean`, `monatserstesNach` (Bgld/Oö § 3 Abs 2): Bei einer Veränderung am Monatsersten lässt „der der Veränderung folgt“ auch die Lesart zu, dass schon dieser Tag zählt (NÖ § 2 Abs 4 regelt den Fall ausdrücklich, Bgld und Oö nicht). Der Befund sagt „immer“, ohne „Lesart“.
5. **Klasse 2.** `gesamtbetragAm`, `klubAnteilAm`, `zahlungstermineAm`: Die Sperre hängt am `stichtag`, nicht am gerechneten Jahr. `gesamtbetragAm ⟨2027,1,1⟩ 2019 …` rechnet mit der neuen Fassung, obwohl der Docstring sagt, Finanzierungsjahre vor 2026 ergäben `none`; `zahlungstermineAm ⟨2027,1,1⟩ 2000` liefert Termine vor dem Inkrafttreten.
6. **Klasse 2.** `OoeLKFG`, `halbjahresrateCent?`, `zahlungstermine`: § 4 Abs 2 teilt in Jahren, in die das Ende einer Gesetzgebungsperiode fällt, den Restbetrag anders auf. Beide Funktionen antworten auch dann wie im Normaljahr; es fehlt eine Eingabe mit `none`. Satz 2 („zählt hiebei voll“) wäre eindeutig rechenbar.
7. **Klasse 2.** `anteilCent?`, `klubAnteilCent?`, `landesbeitragCent?`: unmögliche Eingaben (Klubmitglieder über der Summe, Klubstimmen über allen gültigen Stimmen, mehr Frauen als Mitglieder) liefern `some` statt `none`.
8. **Klasse 3.** `NOeLKFG`, `letzterFoerdertag`, Abschnitt „Annahmen“: „mit Ablauf jenes Quartals ... in dem die Voraussetzung des § 1 wegfällt“ ist eindeutig; die behauptete Gegenlesart (dieses Quartal zählt nicht) widerspricht dem Wortlaut.
9. **Klasse 3.** „Nicht modelliert“ ist unvollständig: NÖ § 3 Abs 1 („vierteljährlich im vorhinein“) und Abs 3 (Neuberechnung der Teilbeträge); Oö § 4 Abs 3 (Rücklage), § 5 Abs 1 (Aufzeichnungen, Wirtschaftsprüfer), § 3 Abs 2 („oder einzustellen“). `basisbetragCent` liest keine Funktion (nur Beispiele).
10. **Klasse 4.** `Fragen/LandtagsklubsFinanzierung.lean`: keine Frage in der Sie-Form; `frage_bgld_neuberechnung`, `frage_noe_beginn`, `frage_ooe_antrag` beginnen nicht mit Ja, Nein oder ‚Das ist offen‘; `frage_noe_anteil` („nicht gerechnet“) spricht über das Modell. Land ist überall genannt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 1) | Bestätigt. `klubAnteilAm` entfernt; `klubAnteilCent?` trägt jetzt im Doc den Hinweis, dass das Ergebnis eine Untergrenze ist (§ 4 erhöht nur). Frage NÖ zum Anteil: „Das ist offen“, mit der Untergrenze. |
| 2 | Bestätigt. Annahme im Kopf (Oö): `landesbeitragCent?` setzt einen fristgerechten Antrag voraus, den das Modell nicht prüft. |
| 2a | Nicht übernommen: § 2 Abs 3 zählt die Frauen unter den Landtagsmitgliedern, die dem Klub angehören; das ist dieselbe Menge wie die Klubmitglieder, die Abs 2 verteilt. Die Zahl `mitglieder` ist also dieselbe Größe. Frage unverändert. |
| 3 | Bestätigt für die Frage: Sie nennt jetzt drei Abgeordnete ohne Regierungsmitglied. `klubBildet` trägt die Lesart im Doc. |
| 4 | Nicht übernommen: „der Monatserste, der der Veränderung folgt“ sagt, dass der Stichtag nach der Veränderung liegt, auch am Monatsersten selbst; keine Lesart nötig. |
| 5 | Bestätigt. Die Sperre hängt jetzt am Stichtag und am Finanzierungsjahr (`zahlungstermineAm`, `gesamtbetragAm`), Beispiele dazu. |
| 6 | Teilweise. Doc von `halbjahresrateCent?` sagt, dass die Aufteilung nach § 4 Abs 2 nicht gerechnet ist; Eingabe mit `none` nicht eingeführt (Fund betrifft nicht gerechnete Sonderjahre). |
| 7 | Bestätigt. `anteilCent?` gibt `none` bei mehr Mitgliedern als Summe; `klubAnteilCent?` bei mehr Klubstimmen; `landesbeitragCent?` bei mehr Frauen als Mitgliedern. Beispiele. |
| 8 | Bestätigt. Die Lesart ist gestrichen: der Wortlaut sagt, das Quartal ist noch voll gefördert. |
| 9 | Bestätigt. Nicht modelliert ergänzt (NÖ § 3 Abs 3; Oö § 3 Abs 2, § 4 Abs 3, § 5 Abs 1; NÖ § 2 Abs 1 und 3). `basisbetragCent` entfernt (unbenutzt). |
| 10 | Bestätigt. Alle Fragen neu in Sie-Form, mit Antwort Ja, Nein oder „Das ist offen“, Land genannt. |

Gegenprüfung durch Mutanten (tools/mutiere.py): überlebende Mutanten durch Beispiele getötet (Grenzfälle in `Landtagsklubs/Bausteine`, `BgldLKFG`, `OoeLKFG`). Nicht getötet bleiben gleichwertige Mutanten: `foerderBeginn` ist als `naechsterQuartalsbeginn` definiert, daher sind die Mutanten `aenderungWirksamAb … foerderBeginn d` und `letzterFoerdertag … foerderBeginn wegfall` gleichwertig.
