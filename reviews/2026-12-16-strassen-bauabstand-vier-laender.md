Gemini nicht verfügbar (Kontingent). Die Gegenprüfung hat ein zweiter Agent (Claude) nach dem Skill durchgeführt.

# Review: Bauabstand an Landesstraßen (OÖ, K, Stmk, T) und Fragen

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, Wortlaut gegen die RIS-Texte (Abruf 16. 12. 2026, Dateien aus den Gesamtfassungen und Paragraphenseiten) geprüft.

## Befunde nach Schwere

**1. Wertung verworfen, falsche Rechtsfolge (TirStrG/Bauabstand.lean, Z. 134–151; Sätze Z. 158–173)**
Ist keine Untergrenze genannt (`zustimmungUntergrenze = none`), liefert `pruefe` immer `untergrenzeNichtGeregelt`, egal ob die Wertung `ja`, `nein` oder `offen` ist. Nach § 49 Abs 4 kann der Straßenverwalter aber einem geringeren Abstand zustimmen. Ohne Zustimmung gilt Abs 2, und Abs 6 verlangt die Beseitigung. Beispiel: Carport an Landesstraße L, 9 m, Wertung `nein`. Lean: `untergrenzeNichtGeregelt`. Richtig wäre `zuNah`. Bei `ja` sagt das Lean „nicht zulässig“, obwohl der Wortlaut für diese Anlage keine Untergrenze nennt. Der Docstring von `mindest_tabelle` (Z. 155–157: „nicht „zu nah““, „nie „zulässig““) behauptet damit das Falsche. `zustimmung_untergrenze_gebaeude` (Z. 172) beweist `pruefe .freiland .andere .gebaeude 2 ja = .untergrenzeNichtGeregelt`, und der Wortlaut gäbe hier die Wertung frei. Die Frage `frage_tir_carport_neun` (Z. 75–77) verspricht „offen“, beweist aber nur `≠ .ausreichend`. Fix: Bei `none` die Wertung auswerten (ja: zulässig, nein: zuNah, offen: offen), dann Sätze und Befund neu fassen.

**2. Falsche Tabellenzeile: Einfriedungen auf anderen Straßen (TirStrG, Z. 104)**
`| .andere, .einfriedung => none`. Wortlaut (RIS A4-tir-par49, Abs 2 lit a): „mit Ausnahme der Einfriedungen von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m“. Die Ausnahme betrifft nur Landesstraßen L, für andere Straßen gelten 5 m. Der Befund (Z. 42–43: „auf anderen Straßen 5 m“) widerspricht der Zeile.

**3. Dieselbe Lücke bei § 48 Abs 2 K-StrG (KtnStrG, Z. 117–128, Satz Z. 148–152)**
`sonstige` ohne Untergrenze liefert `untergrenzeNichtGeregelt` auch bei Wertung `nein`. Richtig wäre `zuNah` (4 m Mindestentfernung, keine Ausnahme). Der Satz `sonstige_untergrenze_offen` prüft „nie zulässig“ nur an einem Punkt. Gleiches Muster bei StmkStrG Z. 124 (Schneezaun, „nie zulässig“, nur an zwei Punkten).

**4. Ermessen als Pflicht (KtnStrG, Z. 106, Z. 116)**
Docstring von `ausnahmeZulaessig`: „die Ausnahme ist zu erteilen“. Der Wortlaut lautet: „darf … auf Antrag eine geringere Entfernung zulassen“ (Ermessen). Das Tatbestandsmerkmal „in berücksichtigungswürdigen Fällen“ fehlt im Docstring von `abs2Pruefe`.

**5. Kopfrechnen (StmkStrG, Z. 36)**
„Bei Landesstraßen ist die Zone dreimal so tief“ stimmt für Bauten (15:5), für Einfriedungen aber nur 5:2 = 2,5.

**6. Befundumfang (KtnStrG, Z. 37)**
„gilt nur für Landes- und Eisenbahnzufahrtsstraßen“: Das Modell hat keine Straßenart-Eingabe, `abs1Pruefe` gilt für jeden Eingabewert. Eisenbahnzufahrtsstraßen fehlen unter „Nicht modelliert“.

**7. Kleinere Unschärfen**
* StmkStrG, Fragen Z. 65–67: Die Antwort beginnt mit „Offen.“, das Ergebnis ist `nichtGeregelt`. Das Wort verwechselt sich mit der Wertung `offen`; besser „Nein, der Wortlaut nennt keine Grenze“.

## Geprüft ohne Fund
* Ungleichungen: „innerhalb“ als `≤` (OÖ § 18, K § 48 Abs 1, Stmk Z 2) und „mindestens“ als `≥` (Tirol) stimmen mit dem Wortlaut überein.
* Zahlen: OÖ 8 m Zone, Anrainer 25/50 m; K § 48 Abs 1 15 m, Abs 2 4 m, Untergrenzen 2 m und 1 m; Stmk Z 2 Tabelle; Tirol Abs 4 Untergrenze 5 m.
* Lesarten sind als solche markiert. Die Ausnahme im Stmk-Modell (Z 3, „zuzustimmen“) ist zwingend formuliert und korrekt übernommen.
* Feststehend vor offen: in OÖ, Stmk und K Abs 1 korrekt; der Fehler oben betrifft die Auswertung der Wertung bei `none`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Tirol: keine Untergrenze → Wertung wird verworfen | `TirStrG/Bauabstand.lean`, `pruefe`: ohne Untergrenze gilt 0 (Lesart), die Wertung entscheidet (ja zulässig, nein zu nah). Sätze `mindest_tabelle`, `zustimmung_untergrenze_gebaeude` angepasst; Konstruktor `untergrenzeNichtGeregelt` entfernt. |
| 2 Tirol: Einfriedungen auf übrigen Straßen | `mindestAbstand .andere .einfriedung = 5` (Lesart: Ausnahme für Einfriedungen nur bei L); Satz `mindest_tabelle` prüft 4 m zu nah. |
| 3 Kärnten § 48 Abs 2 und Steiermark Schneezaun | Kärnten: Untergrenze 0 bei sonstigen Anlagen (Lesart), `abs2Pruefe` wertet nein als zu nah; Satz `sonstige_ohne_untergrenze` mit ja/nein. Steiermark: Schneezaun bleibt „nicht geregelt“ (Wortlaut nennt keine Grenze), kein Fehler. |
| 4 Ermessen als Pflicht (Kärnten) | Konstruktoren und Befund: „kann erteilen“, Ermessen, Merkmal „berücksichtigungswürdig“ als nicht formalisiert. |
| 5 Stmk: „dreimal so tief“ | Befund korrigiert: 15:5 dreimal, 5:2 zweieinhalbmal. |
| 6 Kärnten: Straßenart als Voraussetzung | Befund und „Nicht modelliert“: Straßenart ist Tatsache, Eisenbahnzufahrtsstraßen und Ortsgebietsabgrenzung nicht geprüft. |
| 7 Stmk Fragen: „Offen.“ | Antwort präzisiert: „Offen (das Modell sagt „nicht geregelt“)“. |

Geprüft ohne Fund: Ungleichungen und Zahlen (siehe oben), Feststehend vor offen in OÖ, Steiermark und Kärnten Abs 1.
