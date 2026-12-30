# Zweites Review: Energiearmuts-Definitions-Gesetz und KWK-Gesetz

Klasse 1: 0 · Klasse 2: 2 · Klasse 3: 2 · Klasse 4: 6. Geprüft gegen die Gesamttexte vom 30. 12. 2026; Lean nicht
gebaut. Die Beispielantworten auf die gestellten Fragen sind im Ergebnis richtig (siehe aber Funde 8 und 9).
Kürzel: F = `KWKG/Foerderung.lean`, E = `KWKG/Effizienz.lean`, S = `EnergiearmutsG/Schutz.lean`,
I = `EnergiearmutsG/Indikatoren.lean`, Q = `Fragen/EnergiearmutKwk.lean`.

## Funde

1. **Kl. 2 · F `verfallen` gegen den Kopf, „Geltungsbeginn“.** Der Kopf sagt, ein Fristende zwischen 22. 3. und
   30. 4. 2020 sei „als offen zu behandeln“. Die Funktion tut das nicht: `verfallen ⟨2014,4,1⟩ ⟨2020,4,2⟩ .ja .ja 0`
   ergibt `some .ja` (Ende mit Verlängerung am 1. 4. 2020). Kleinste Korrektur: Liegt das maßgebliche Ende in diesem
   Zeitraum, nach dem Ende `offen`; sonst den Satz im Kopf auf „nicht geprüft und nicht modelliert“ ändern.
2. **Kl. 2 · F `verfallen`, Parameter `verschiebung`.** Wortlaut: „nicht innerhalb von vier Jahren“; § 903 ABGB verschiebt
   ein Ende am Wochenende oder Feiertag. Das Modell rechnet `Tag + n` mit frei gewählter Zahl (AGENTS.md: Fristen nie
   von Hand). `verfallen ⟨2010,3,1⟩ ⟨2014,3,3⟩ .nein .ja 0` ergibt ein sicheres `ja`, obwohl der 1. 3. 2014 ein Samstag
   ist; `verschiebung := 100` macht den 1. 6. 2014 `offen`. Kleinste Korrektur: spätestes Ende mit dem Kalender aus
   `Grundlagen/Fristende` rechnen; mindestens: Wochenende aus dem Datum selbst ableiten.
3. **Kl. 3 · F `rahmen`, `rahmenFuerGewaehrung`.** § 8 Abs 1: „nur zulässig, wenn“; die weiteren Voraussetzungen des § 7
   sind nicht gelesen. Beide geben trotzdem `.ja`, `rahmenFuerGewaehrung` auch für eine Gewährung am 1. 1. 2000 mit der
   Fassung ab 2015 (`rahmenFuerGewaehrung ⟨2000,1,1⟩ .ja .ja .nein = .ja`). Kleinste Korrektur: im Docstring „`ja` heißt
   nur: die hier geprüften notwendigen Voraussetzungen fehlen nicht“; vor dem 1. 2. 2015 `offen`.
4. **Kl. 3 · F `erneuert50`.** § 5 Abs 1 Z 8 verlangt Baubeginn nach der Novelle 2014 „und“ 50 %. Der Docstring sagt
   „erneuerte Anlage, wenn die Kosten …“ (hinreichend). `erneuert50 0 0 = true` (unmögliche Eingabe gibt ja; das erste
   Review hat das nur dokumentiert). Korrektur: „Kostenschwelle des § 5 Abs 1 Z 8“ und `0 < neuinvestCent &&`.
5. **Kl. 4 · E `kriterium`, Docstring.** „`nein`, wenn die Summe nicht erfüllt ist und jeder Monat Brennstoff hat“: Der
   Code prüft den Brennstoff nicht mehr (`[⟨0,100,0⟩, ⟨0,0,0⟩]` ergibt `.nein`). Die Korrektur aus dem ersten Review ist
   im Docstring nicht nachgezogen; den Halbsatz streichen.
6. **Kl. 4 · Köpfe von F, E, S, I, Abschnitt „Rechtsprechung“.** Interne Arbeitsangaben in veröffentlichten Dateien
   (interne Vermerke mit Verweis auf eine Datei, die es im Repository nicht gibt). Streichen, nur
   Suche, Gerichte und Datum nennen.
7. **Kl. 4 · F „Befunde“, „Die Verlängerung ist eine Wertung“.** „das Modell nimmt sie als Eingabe mit dem Wert `offen`
   an, nie als `ja`“ ist falsch: `verl` hat keine Voreinstellung, `kwk_beispiel_verlaengerung` setzt `.ja`. Außerdem
   „kann … verlängert werden“: `ja` muss heißen, dass verlängert wurde, nicht nur, dass Gründe vorliegen.
8. **Kl. 4 · Q `frage_kwk_verfall`.** Die Frage sagt nicht, ob verlängert wurde; die Antwort setzt `verl = .nein`. Mit
   Verlängerung wäre sie „Nein“. Ergänzen: „Die Frist wurde nicht verlängert.“
9. **Kl. 4 · Q `frage_effizienz`, E `beispiel_waerme`.** 30 000 kWh Brennstoff, 30 000 kWh Wärme und 3 000 kWh Strom
   sind 110 % Nutzung, als Alltagsbeispiel kaum möglich. Etwa 20 000 kWh Wärme und 6 000 kWh Strom nehmen
   (2/3 · 2/3 + 0,2 ≈ 0,64).
10. **Kl. 4 · S `foerderungswuerdig`.** Ohne datierte Fassung (§ 14 Abs 2: ab 1. 4. 2026), anders als
    `schutzbeduerftigAm`; die Antworten zu `frage_schutz` und `frage_energie_foerderung` nennen das Datum nicht.

## Geprüft ohne Befund

§ 7 Abs 1 Z 1, 2 (1,12 · R und 1,12 · 2R, Grenze eingeschlossen); § 14 Abs 2; § 5 Abs 1 Z 1 lit a bis c samt `offen` bei
140 % und zwischen 10 % und 15 %; § 8 Abs 2 (10·W + 15·E ≥ 9·B); Jahrestage nach vier und sechs Jahren; § 13 Abs 4
(31. 12. 2020); wörtliche Zitate der Köpfe; die übrigen Erledigungen des ersten Reviews stehen im Code.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | Kopf geändert: Eine Hemmung 2020 ist für die Inbetriebnahmefrist nicht geprüft und nicht modelliert; `verfallen` rechnet ohne sie. |
| 2 | Eingabe `verschiebung` entfernt; das späteste Ende kommt aus `Grundlagen/Fristende` mit Feiertagskalender (`spaetestesEnde`). |
| 3 | Docstring: `ja` nennt nur notwendige Voraussetzungen; vor dem 1. 2. 2015 `offen`, mit Beispiel. |
| 4 | Als Kostenschwelle beschrieben, Baubeginn genannt; ohne Neuinvestition `false`. |
| 5 | Docstring von `kriterium` an den Code angeglichen. |
| 6 | Interne Angaben aus den vier Köpfen gestrichen. |
| 7 | Befund zur Verlängerung neu gefasst: `ja` heißt, dass verlängert wurde. |
| 8 | Frage nennt, dass nicht verlängert wurde. |
| 9 | Beispiel auf 20 000 kWh Wärme und 6 000 kWh Strom geändert (Satz und Antwort). |
| 10 | `foerderungswuerdigAm` ergänzt; die Antworten nennen den 1. April 2026. |

## Nachtrag (Schlussdurchsicht)

`verfallen` sagte auch für eine verspätete Inbetriebnahme vor dem 1. 2. 2015 sicher `ja`, obwohl die gelesene Fassung des
§ 11 Abs 4 erst seither gilt. Jetzt `offen` (`kwk_beispiel_vor_fassung`); Beispiel und Frage stehen auf 2011 und 2015.
