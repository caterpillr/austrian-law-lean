# Semantische Prüfung: Wiener Kindergartengesetz (WKGG)

Geprüfte Dateien:
- `AustrianLawLean/WrKGG/Gruppen.lean`
- `AustrianLawLean/WrKGG/Personal.lean`
- `AustrianLawLean/WrKGG/Betrieb.lean`
- `AustrianLawLean/Fragen/WienerKindergarten.lean`
- `AustrianLawLean/Faelle/Kindergartenplatz.lean`

## Überblick nach Schwerpunkten

1. **Definitionen gegen Gesetzestext (Zahlen, Grenzen, Ungleichungsrichtungen):** Alle geprüften Ungleichungen und Grenzen weisen in die richtige Richtung (`70 * m ≤ 100 * stunden` und `10 * (m - s) ≤ 3 * m` für die 30-%-Kürzung in § 3a Abs 5; `2 * gruppenBetroffen < gruppenGesamt` für die Hälfte aller Gruppen in § 3b Abs 6; `0 < kinder ∧ kinder ≤ 4 * verlangende` für das Viertel der Kinder in § 4 Abs 4; `bisherInFolge + 1 ≤ 2` für zwei Jahre in Folge in § 3b Abs 7). Es gibt keine `Nat`-Divisions- oder Rundungsfehler.
2. **Als „Lesart“ bezeichnete Stellen:**
   - *Beginn der Sechswochenfrist (§ 3b Abs 4, `Personal.lean` Lesart 7):* Im Kopf korrekt als Lesart ausgewiesen. Der Wortlaut sagt nur „binnen sechs Wochen“; verwaltungsverfahrensrechtlich (§ 32 AVG) liegt das **Einlangen der Anzeige bei der Behörde** (statt bloß „Tag der Anzeige“) näher, und bei unterbliebener Anzeige die behördliche Kenntnis bzw. der Einsatzbeginn.
   - *„Kindergartengruppe“ (§ 3a Abs 4, `Gruppen.lean` Lesart 4):* Im Kopf korrekt ausgewiesen. Allerdings verwendet `ausreichend` denselben Parameter `gruppen : Nat` für Abs 4 („Kindergartengruppen“) und Abs 5 Satz 2 („Ab sieben Gruppen“), siehe Fund 4.2.
   - *„Gruppen gemäß § 3 Abs. 1 Z 2“ (§ 3b Abs 6 und 7, `Personal.lean` Lesarten 4 und 5):* Im Kopf ausgewiesen; kleine Unschärfe beim Begriff „Sonderformen“ zwischen `Gruppen.lean` und `Personal.lean`, siehe Fund 4.3.
   - *Kalenderjahr (§ 1a Abs 3, `Personal.lean` Lesart 6):* Im Kopf korrekt ausgewiesen und systematisch mit Z 2 („ab dem folgenden Kalenderjahr“) begründet. Der Wortlaut von Z 1 („im ersten Jahr ihrer Bestellung“) ließe zwar auch zwölf Monate ab Bestellung zu, die gewählte Lesart ist aber transparent deklariert.
   - *Fehler/Lücken bei Lesarten:* Lesart 8 in `Personal.lean` behauptet fälschlich einen Parameter für § 3b Abs 1 (Fund 2.1); die Lesart in `Betrieb.entscheidungsfristEnde` fehlt im Dateikopf (Fund 4.5).
3. **Prosa ↔ Sätze:** Drei direkte Widersprüche (Klasse 2) und eine überzogene Behauptung zu `aufnahme_offen` / `## Befunde` (Klasse 3) sowie kleinere Unschärfen (Klasse 4).
4. **VwGH-Rechtssatz Ra 2022/10/0174 (`Betrieb.lean`):** Der zitierte Wortlaut in `Betrieb.lean` (Z. 51–56) stimmt wörtlich mit dem RIS-Rechtssatz (`JWR_2022100174_20260211L01`) überein. `z1_unabhaengig_vom_entscheidungszeitpunkt` bildet die Kernaussage (Maßgeblichkeit der EWR-Mitgliedschaft zum Erwerbszeitpunkt) korrekt ab. `z1_umgekehrt_offen` ist im Kopf und Docstring klar von der Rechtsprechung abgegrenzt (begrifflich handelt es sich allerdings um ein ausdrückliches Offenlassen einer unentschiedenen Konstellation, nicht um eine Analogie).
5. **Ehrliche Ergebnistypen und Defaults:** Alle Strukturen nutzen Pflichtfelder ohne stille Defaults; offene Wertungen und ungeregelte Fälle werden sauber über `Option` bzw. eigene `offen`-Konstruktoren modelliert. Zwei Randfälle (`kinderInGruppe = 0` in `Betrieb.formalErfuellt`, `gruppenGesamt = 0` mit `sonderform = true` in `Personal.weitereAnzeigeZulaessig`) sind unter Klasse 4 erfasst.
6. **Beispiele und Randfälle:** Mehrere Grenzen in `Gruppen.istKind`, `Gruppen.regelAlter`, `Gruppen.fruehMoeglich` sowie die inklusiven Stellen in `Personal.untersagungsPflicht` sind nicht beidseitig bzw. nicht für beide Ausgänge belegt (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/WrKGG/Personal.lean` — Annahmen, Lesart 8 (Z. 91) vs. `untersagungsPflicht` (Z. 244), `weitereAnzeigeZulaessig` (Z. 322), `folgejahrZulaessig` (Z. 335)
- **Behauptung im Dateikopf (Z. 91):** „(8) Die Wertung ‚nicht in ausreichendem Maße zur Verfügung‘ (§ 3a Abs 1, § 3b Abs 1) ist ein Parameter.“
- **Tatsächlicher Lean-Code:** Nur `leiterStand` (§ 3a Abs 1, Z. 141) hat den Parameter `knappheit : Wertung`. Keine einzige Funktion zu § 3b (`untersagungsPflicht`, `weitereAnzeigeZulaessig`, `folgejahrZulaessig`) nimmt diese Wertung entgegen; auch unter `## Nicht modelliert` (Z. 93–98) fehlt der Hinweis, dass die Knappheitsvoraussetzung des § 3b Abs 1 nicht modelliert ist.
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zwischen den deklarierten Annahmen und den Funktionssignaturen im Lean-Code.

### 2.2 `AustrianLawLean/Fragen/WienerKindergarten.lean` — `frage_hort_inklusion` (Z. 49)
- **Behauptung in der Antwort (Z. 49):** „Annahme: Die Tatsachen (Diagnose, **rechtzeitige Anzeige am 15. Tag**, Inklusionskonzept) liegen vor.“
- **Tatsächlicher Lean-Code / Gesetzestext:** Nach § 3c Abs 2 Satz 1 WKGG gilt eine Frist von **14 Tagen** ab Kenntnis. In `Betrieb.beispiel` liegt die Kenntnis am 1. September 2026 und die Anzeige am 15. September 2026 — das ist der **14. Tag nach Kenntnis**, nicht der 15. Tag.
- **Gegenbeispiel:** Am 15. Tag nach Kenntnis (`⟨2026, 9, 16⟩`) ist die Anzeige verspätet (`Betrieb.anzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = false`), sodass auch `Betrieb.inklusionPruefung { Betrieb.beispiel with art := .kindergarten, anzeige := ⟨2026, 9, 16⟩ } .ja = .nichtErfuellt` gilt.
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zum Gesetzestext und zu `Betrieb.anzeige_grenze` (Verwechslung des Kalendertags 15. September mit dem 15. Tag der Frist).

### 2.3 `AustrianLawLean/WrKGG/Betrieb.lean` — `elternabend_grenzen` (Z. 212–213)
- **Behauptung im Docstring (Z. 212–213):** „bei 21 Kindern sechs, fünf nicht (**fünf Viertel sind 5,25**)“.
- **Tatsächliche Rechnung:** Fünf Viertel (`5 / 4`) sind **1,25**, nicht `5,25`. Ein Viertel von 21 (`21 / 4`) ist `5,25`.
- **Warum Klasse 2:** Direkter Rechenfehler in der Prosa des Docstrings.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/WrKGG/Gruppen.lean` — `aufnahme_offen` (Z. 249–254) und `## Befunde` (Z. 49–54)
- **Behauptung im Docstring von `aufnahme_offen` (Z. 249–250):** „Der offene Ausgang tritt nur bei offener Wertung und nur in der Frühaufnahme auf (Folge der Definition): Steht das Ergebnis aus dem Alter fest, ist es für jede Wertung dasselbe“.
- **Behauptung in `## Befunde` (Z. 51):** „... eine Wertung, die das Modell offen lässt (`aufnahme_offen`).“ Und Z. 52–54 zu `aufnahme_monoton_exakt`: „Steht aus dem Alter fest, dass die Aufnahme passt oder nicht passt, ist die Wertung gleichgültig; offen bleibt nur die Frühaufnahme.“
- **Tatsächlicher Lean-Code:** `aufnahme_offen` beweist ausschließlich zwei konkrete Beispiele für `.kleinkind` (`∀ w, aufnahme .kleinkind ⟨2024, 6, 1⟩ ⟨2026, 9, 1⟩ w = .zulaessig` und `∀ w, aufnahme .kleinkind ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ w = .unzulaessig`). Der Satz erwähnt weder `.offen` noch die Frühaufnahme und beweist keine allgemeine Charakterisierung (`aufnahme art geb stichtag w = .offen → w = .offen ∧ fruehMoeglich art geb stichtag = true`). Auch `aufnahme_monoton_exakt` beweist nur `Monoton ∧ Exakt`, nicht die inhaltliche Eingrenzung auf die Frühaufnahme. Der Verweis in `## Befunde` (Z. 51) müsste zudem auf `aufnahme_grenzen` (Z. 242) zeigen.
- **Warum Klasse 3:** Der Docstring und `## Befunde` behaupten eine allgemeine Eigenschaft bzw. den offenen Frühaufnahme-Ausgang, die durch `aufnahme_offen` und `aufnahme_monoton_exakt` nicht mitbewiesen werden.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/WrKGG/Gruppen.lean` — `istKind_grenze` (Z. 170–173), `regelAlter_kleinkind_kindergarten` (Z. 225–228), `frueh_grenze` (Z. 233–236): Fehlende Grenzbeispiele
- **Befund:** Mehrere Alters- und Gruppengrenzen sind nicht beidseitig durch Beispielsätze abgesichert:
  - `istKind_grenze` prüft an der unteren Grenze („von der Geburt“) nur `⟨2020, 5, 31⟩ = false`, nicht den Geburtstag selbst (`⟨2020, 6, 1⟩ = true`).
  - `regelAlter` wird nur am 3. Geburtstag für `.kleinkind` und `.kindergarten` getestet; es fehlen beidseitige Grenzbeispiele für `.kindergarten` (Schulpflichtbeginn), `.hort` (Beginn und Ende der Schulpflicht), `.familieBisSchulpflicht` (Geburt und Schulpflichtbeginn) sowie `.familie3bis10` (3. und 11. Geburtstag).
  - `frueh_grenze` prüft nur `.kindergarten`, nicht `.familie3bis10` (ebenfalls in § 3 Abs 1 Z 3 genannt) und keine ausgeschlossene Gruppenart.
- **Vorschlag für fehlende Sätze:**
  - `istKind ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ = true`
  - `regelAlter .kindergarten ⟨2020, 6, 1⟩ ⟨2026, 8, 31⟩ = true ∧ regelAlter .kindergarten ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = false`
  - `regelAlter .hort ⟨2020, 6, 1⟩ ⟨2026, 8, 31⟩ = false ∧ regelAlter .hort ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = true ∧ regelAlter .hort ⟨2020, 6, 1⟩ ⟨2035, 8, 31⟩ = true ∧ regelAlter .hort ⟨2020, 6, 1⟩ ⟨2035, 9, 1⟩ = false`
  - `regelAlter .familieBisSchulpflicht ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ = true ∧ regelAlter .familieBisSchulpflicht ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = false`
  - `regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2023, 5, 31⟩ = false ∧ regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ = true ∧ regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2031, 5, 31⟩ = true ∧ regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2031, 6, 1⟩ = false`
  - `fruehMoeglich .familie3bis10 ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = true ∧ fruehMoeglich .hort ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = false`

### 4.2 `AustrianLawLean/WrKGG/Gruppen.lean` — `ausreichend` (Z. 64–66, 310–315)
- **Befund:** Lesart 4 (Z. 64–66) weist zutreffend darauf hin, dass § 3a Abs 4 von „Kindergartengruppe“ spricht. § 3a Abs 5 Satz 2 spricht dagegen von „Ab sieben Gruppen“. Da `ausreichend` nur einen einzigen Parameter `gruppen : Nat` für beide Absätze nutzt, koppelt das Modell stillschweigend beide Zählweisen aneinander (bei enger Lesart von Abs 4 wären etwa 4 Kindergartengruppen + 4 Kleinkindergruppen nicht darstellbar).

### 4.3 `AustrianLawLean/WrKGG/Personal.lean` — `nurAssistenz_beispiel` (Z. 266–269), `weitereAnzeigeZulaessig` (Z. 322–323) und Lesart 5 (Z. 87–88)
- **Befund:**
  - Für `.inklusivElementar` und `.inklusivHort` zeigt kein Beispiel den Ausgang `untersagungsPflicht = false` (erfüllte Ausbildung nach § 3b Abs 2 Z 2 bzw. Z 4 mit 16 UE Fortbildung). Vorschlag: `untersagungsPflicht .inklusivElementar ⟨0, 0, false, false, false, false, false, true, false, 16⟩ = false` und analog für `.inklusivHort`.
  - Bei `gruppenGesamt = 0` und `sonderform = true` liefert `weitereAnzeigeZulaessig 0 0 true = true` (anders als `Gruppen.stundenAbs4 0 = none` und `Betrieb.elternabendPflicht 0 0 = false`).
  - Terminologische Abweichung: `Personal.lean` (Z. 87–88) bezeichnet mit „Sonderformen“ § 3 Abs 1 Z 2 (Integrationsgruppen und Heilpädagogische Gruppen, ohne dass § 3 Abs 1 Z 2 lit b irgendwo zitiert wäre), während `Gruppen.lean` (Z. 71) unter „Sonderformen“ Heilpädagogische Gruppen, Campus und Projekte nach § 3 Abs 1a und 1b fasst.

### 4.4 `AustrianLawLean/WrKGG/Betrieb.lean` — `formalErfuellt` (Z. 140–141) und `## Nicht modelliert` (Z. 92)
- **Befund:**
  - `formalErfuellt` prüft nur `i.kinderInGruppe ≤ 2` und lässt damit `i.kinderInGruppe = 0` als `.erfuellt` durch, obwohl Lesart 4 (Z. 84–85) die Zahl „einschließlich des angezeigten“ Kindes definiert (erwartbar `1 ≤ i.kinderInGruppe ∧ i.kinderInGruppe ≤ 2`).
  - `## Nicht modelliert` (Z. 92) nennt „Der Inhalt der Anzeige (§ 3c Abs 2 Satz 2)“, obwohl `Inklusion` und `formalErfuellt` zwei Bestandteile dieses Satzes (`diagnose` nach § 3c Abs 2 Z 3 und `inklusionskonzept` nach § 3c Abs 2 Z 4) ausdrücklich modellieren und prüfen — ohne dass § 3c Abs 2 Satz 2 im Dateikopf zitiert ist.

### 4.5 `AustrianLawLean/WrKGG/Betrieb.lean` — `entscheidungsfristEnde` (Z. 287) vs. `**Annahmen (Lesarten):**` (Z. 80–88)
- **Befund:** Der Docstring von `entscheidungsfristEnde` (Z. 287) kennzeichnet eine Lesart (`Lesart: plusMonate, ab dem Tag des Antrags`), diese fehlt aber in der Liste `**Annahmen (Lesarten):**` im Dateikopf (Z. 80–88).

### 4.6 `AustrianLawLean/Faelle/Kindergartenplatz.lean` — `## Was der Fall zeigt` (Z. 28, 37–38) vs. `fall_frueh` (Z. 59–62) und `fall_elternabend` (Z. 86–89)
- **Befund:** Der Befundtitel „Frühaufnahme offen (`fall_frueh`)“ (Z. 28) nennt den offenen Ausgang, `fall_frueh` beweist jedoch nur `.ja = .zulaessig` (15. August) und `.ja = .unzulaessig` (14. August), nicht `.offen = .offen`. Ebenso nennt Z. 37–38 „der Termin liegt in den nächsten drei Betriebswochen“, was `fall_elternabend` nicht mitbeweist (`Betrieb.elternabendRechtzeitig` fehlt im Satz).

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 1, Klasse 4: 6

## Erledigung

Prüfer: Gemini 4 Neon (medium). Alle Funde gegen Code und Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| 2.1 Lesart 8 und § 3b Abs 1 | Richtig. Lesart 8 beschränkt auf `leiterStand`; die Knappheit nach § 3b Abs 1 steht jetzt unter „Nicht modelliert“ in `Personal.lean`. |
| 2.2 „15. Tag“ in `frage_hort_inklusion` | Richtig. Text auf „am 14. Tag nach der Kenntnis“ geändert (`Fragen/WienerKindergarten.lean`). |
| 2.3 „fünf Viertel sind 5,25“ | Richtig. Docstring von `elternabend_grenzen` korrigiert (ein Viertel von 21 Kindern sind 5,25 Kinder). |
| 3.1 `aufnahme_offen` beweist weniger als behauptet | Richtig. Neuer Satz `aufnahme_offen_nur_frueh` (offenes Ergebnis ⇒ Wertung offen, Alter passt nicht, Frühaufnahme möglich; für alle Gruppenarten und Daten); das Beispiel heißt jetzt `aufnahme_alter_geht_vor`; Befunde im Dateikopf nennen beide mit ihren Grenzen. |
| 4.1 fehlende Grenzbeispiele | Übernommen: `regelAlter_grenzen` (alle Gruppenarten beidseitig), `frueh_grenze` um Familiengruppe lit e, Hort und Kleinkindgruppe erweitert, `istKind_grenze` um den Geburtstag selbst. |
| 4.2 eine Gruppenzahl für Abs 4 und Abs 5 Satz 2 | Richtig. Lesart 4 im Kopf von `Gruppen.lean` nennt die gemeinsame Zählung ausdrücklich. |
| 4.3 inklusive Stellen, null Gruppen, Begriff „Sonderformen“ | Beispiele für `inklusivElementar` und `inklusivHort` mit `false` in `nurAssistenz_beispiel`; Randfall null Gruppen im Docstring von `weitereAnzeige_grenzen` genannt; „Sonderformen“ in `Gruppen.lean` auf Heilpädagogische Gruppen, Campus und Projekte präzisiert. |
| 4.4 `kinderInGruppe = 0`, § 3c Abs 2 Satz 2 | `formalErfuellt` verlangt jetzt 1 bis 2 Kinder (Lesart 4); § 3c Abs 2 Satz 2 Z 3 und 4 sind im Kopf zitiert, „Nicht modelliert“ nennt nur noch Z 1 und 2. Beispiel mit 0 Kindern in `inklusion_grenzen`. |
| 4.5 Lesart zu `entscheidungsfristEnde` fehlte | Lesart 7 im Kopf von `Betrieb.lean` ergänzt. |
| 4.6 Prosa im Fall | `fall_frueh` enthält jetzt das offene Ergebnis, `fall_elternabend` die Frist (`elternabendRechtzeitig`). |

Zum Hinweis unter Punkt 4 des Überblicks (Offenlassen statt Analogie bei `z1_umgekehrt_offen`): Die Kennzeichnung bleibt, weil das Modell
dort aus der Lage der Rechtsprechung (Rechtssatz nur zur Beendigung der Mitgliedschaft nach dem Erwerb) nichts folgert und es offen
lässt; beides steht im Kopf von `Betrieb.lean`. Zur Lesart des Fristbeginns nach Einlangen (Abs 4): Der Wortlaut nennt keinen Anfang
(„binnen sechs Wochen“); die Lesart 7 im Kopf von `Personal.lean` bleibt, mit Beginn am Tag der Anzeige.
