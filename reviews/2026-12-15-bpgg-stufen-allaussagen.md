# Semantische Prüfung: `BPGG/PflegegeldAllaussagen.lean` und neue Fragen in `Fragen/Pflegegeld.lean`

Geprüfte Dateien:
* `AustrianLawLean/BPGG/PflegegeldAllaussagen.lean`
* `AustrianLawLean/Fragen/Pflegegeld.lean` (`frage_genau_180_stunden`, `frage_mehr_bedarf_nicht_weniger_geld`)

Verglichene Quellen:
* `sources/NOR40168007.txt` (§ 4 BPGG)
* `sources/NOR40215950.txt` (§ 5 BPGG inkl. Anm. 1–7 für 2026 gemäß BGBl. II Nr. 263/2025)

## Kurzüberblick der vier Prüfpunkte

1. **Bereiche `stufe_s1_gdw` bis `stufe_s7_gdw`, `keine_stufe_gdw` gegen § 4 Abs 1 und 2 BPGG:** Alle Stundengrenzen und Minutenumrechnungen (`65 × 60 = 3900`, `95 × 60 = 5700`, `120 × 60 = 7200`, `160 × 60 = 9600`, `180 × 60 = 10800`), die Ungleichungsrichtungen für „mehr als“ (`<` unten, `≤` oben) sowie die Voraussetzung `dauertSechsMonate = true` (§ 4 Abs 1) stimmen mit dem Gesetzestext überein. Keine Klasse-1- oder Klasse-2-Funde.
2. **Prosa (Dateikopf, Docstrings, `## Befunde`) gegen die bewiesenen Sätze:** Die Rangfolge der Stufen 5 bis 7 (`7 > 6 > 5 > 4`) ist im Dateikopf, in `## Befunde` und in den Docstrings von `stufe_s5_gdw` und `stufe_s6_gdw` sauber als Modell-Lesart gekennzeichnet. Drei Aussagen in Dateikopf und `## Befunde` behaupten jedoch mehr oder etwas anderes als die jeweils zitierten Sätze beweisen (Klasse 3).
3. **Neue Fragen in `Fragen/Pflegegeld.lean`:** Beide Fragen (`frage_genau_180_stunden`, `frage_mehr_bedarf_nicht_weniger_geld`) sind im Modell und am Gesetzestext (§ 4 Abs 2, § 5 Abs 1 iVm BGBl. II Nr. 263/2025: 592,60 € für Stufe 3, 888,50 € für Stufe 4) richtig beantwortet und nennen ihre wesentlichen Annahmen (Minutengenauigkeit, sechs Monate Dauer, kein Erschwerniszuschlag / keine Mindesteinstufung, keine Aussage zur Anrechnung nach § 7 BPGG). Ein kleiner Verweis-Unschärfepunkt bei `pflegegeld_2026_monoton` (Klasse 4).
4. **Beispiele zu den Allaussagen:** Die Grenzen der Stufen 1 bis 7 und `stufe_monoton_alles` sind belegt, aber mehrere Allaussagen und Teilfälle haben kein Beispiel (Klasse 4).

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen in `PflegegeldAllaussagen.lean` und in den beiden neuen Fragen in `Fragen/Pflegegeld.lean` haben die richtige Richtung.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde. Grenzwerte, Minutenumrechnungen, Beträge 2026 und die sachlichen Antworten der beiden Fragen stimmen mit § 4 und § 5 BPGG überein.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/BPGG/PflegegeldAllaussagen.lean`, Zeile 30 (`pflegegeld_2026_monoton`, Klasse 3)**
   * **Behauptung im Dateikopf (`## Was bewiesen ist`):** „Die Beträge 2026 sind eine Treppe (`pflegegeld_2026_monoton`).“ (Unmittelbar davor in Zeilen 28–29 wird `Treppe` als „mindestens 10 Cent Abstand“, also streng steigend, erläutert.)
   * **Tatsächliche Aussage im Lean-Code (Zeile 367):** `theorem pflegegeld_2026_monoton : Staffel betraege2026 := treppe_staffel treppe_grundbetraege.2`. Der Satz beweist nur `Staffel betraege2026` (nicht fallend, `≤`), nicht `Treppe betraege2026` (das ist `BPGG.Anpassung.treppe_grundbetraege.2`, aus dem `pflegegeld_2026_monoton` erst abgeleitet wird). Der eigene Docstring in Zeile 366 sagt korrekt „sind eine Staffel“.

2. **`AustrianLawLean/BPGG/PflegegeldAllaussagen.lean`, Zeile 42 (`stufe_s7_gdw`, Klasse 3)**
   * **Behauptung in `## Befunde`:** „**Über 180 Stunden entscheidet nur das Merkmal:** Mit Bewegungsunfähigkeit ist es immer Stufe 7, auch bei gleichzeitig unkoordinierbarer Betreuung (`stufe_s7_gdw`).“
   * **Tatsächliche Aussage im Lean-Code (Zeilen 228–229):** `stufe p = .s7 ↔ p.dauertSechsMonate = true ∧ 10800 < p.minutenMonat ∧ p.bewegungsunfaehig = true`. Der Satz trägt die wesentliche Zusatzhypothese `p.dauertSechsMonate = true` (§ 4 Abs 1 BPGG); über 180 Stunden entscheidet also nicht „nur“ das Merkmal und es ist nicht „immer“ Stufe 7.
   * **Gegenbeispiel** (steht sogar im selben Modul in Zeile 329): `{ minutenMonat := 20000, dauertSechsMonate := false, bewegungsunfaehig := true }` liegt über 180 Stunden und hat `bewegungsunfaehig = true`, ergibt aber `.keine` statt `.s7`.

3. **`AustrianLawLean/BPGG/PflegegeldAllaussagen.lean`, Zeile 46 (`pflegegeld_monoton`, Klasse 3)**
   * **Behauptung in `## Befunde`:** „**Mehr Pflegegeld nur durch mehr Stufe, nie umgekehrt** (`pflegegeld_monoton`): Das gilt für beliebige Betragstabellen mit nicht fallenden Beträgen.“
   * **Tatsächliche Aussage im Lean-Code (Zeilen 355–362):** `pflegegeld_monoton` beweist die schwache Monotonie von Pflegebedarf und Merkmalen zum Pflegegeld (`betrag b (stufe p) ≤ betrag b (stufe q) ∧ jahresbetrag b (stufe p) ≤ jahresbetrag b (stufe q)`), nicht eine Implikation zwischen „mehr Pflegegeld“ und „mehr Stufe“ (die Monotonie in der Stufe steht in `betrag_mono_stufe`). Zudem ist „nie umgekehrt“ für eine allgemeine `Staffel` unzutreffend bzw. missverständlich: Bei einer nicht fallenden `Staffel` (z. B. konstante Tabelle `b.s1 = … = b.s7 = 100`) folgt aus einer höheren Stufe gerade nicht mehr Pflegegeld, sondern nur *nicht weniger* Pflegegeld.

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/BPGG/PflegegeldAllaussagen.lean`, Zeilen 18, 318–330, 343–374 (`betrag_streng_mono_stufe`, `betrag_mono_stufe`, `stufe_s4_gdw`, `stufe_s6_gdw`, `pflegegeld_monoton`, Klasse 4)**
   * **Behauptung im Dateikopf (Zeile 18):** „Aussagen mit `∀`; Beispiele stehen bei den Sätzen“.
   * **Befund im Lean-Code:** Nicht jede Allaussage bzw. jeder wesentliche Zweig ist mit einem `example` belegt:
     * `betrag_streng_mono_stufe` (Zeile 349) hat überhaupt kein Beispiel (nirgends im Modul wird eine strenge Ungleichung `<` zwischen zwei Stufenbeträgen vorgeführt).
     * `betrag_mono_stufe` (Zeile 343) hat kein eigenes Beispiel; insbesondere fehlt ein Beleg für die im Docstring betonte Aussage „ohne Stufe zahlt das Modell 0“ (`betrag betraege2026 .keine = 0`).
     * `stufe_s4_gdw` (Zeile 173): Das Sammelbeispiel in Zeilen 318–330 belegt nur den Zweig `p.minutenMonat ≤ 10800` (Zeilen 322–324), nicht aber den zweiten Zweig der Disjunktion (mehr als 180 Stunden ohne eines der Merkmale der Stufen 5 bis 7).
     * `stufe_s6_gdw` (Zeile 211): Das Sammelbeispiel in Zeile 326 zeigt nur `dauerndeAnwesenheit := true`, nicht die Alternative `unkoordinierbar := true` (§ 4 Abs 2 Stufe 6 Z 1).
     * `pflegegeld_monoton` (Zeile 355): Das Beispiel in Zeilen 371–374 prüft nur `betrag`, nicht den ebenfalls mitbewiesenen `jahresbetrag`.
   * **Vorschlag fehlender Beispiele:** `stufe { minutenMonat := 10801 } = .s4`, `stufe { minutenMonat := 10801, unkoordinierbar := true } = .s6`, `betrag betraege2026 .keine = 0`, `betrag betraege2026 .s3 < betrag betraege2026 .s4` sowie `jahresbetrag betraege2026 .s3 ≤ jahresbetrag betraege2026 .s4`.

2. **`AustrianLawLean/Fragen/Pflegegeld.lean`, Zeile 106 (`frage_mehr_bedarf_nicht_weniger_geld`, Klasse 4)**
   * **Behauptung im Docstring:** „und die Beträge 2026 steigen mit der Stufe (`pflegegeld_2026_monoton`)“.
   * **Tatsächliche Aussage im Lean-Code:** `pflegegeld_2026_monoton` beweist `Staffel betraege2026` („fallen nicht“, `≤`), nicht strenges Steigen (`Treppe`). Im konkreten Fall (592,60 € → 888,50 €) steigen die Beträge zwar tatsächlich, der Verweis in Klammern trägt aber nur „fallen nicht“ (für echtes Steigen wäre `BPGG.Anpassung.treppe_grundbetraege.2` mit `betrag_streng_mono_stufe` der passende Beleg).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 2
