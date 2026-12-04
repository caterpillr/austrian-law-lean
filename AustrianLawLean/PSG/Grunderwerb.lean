import AustrianLawLean.GrEStG.Steuer

/-!
# Widmung eines Grundstücks an eine Privatstiftung: Grunderwerbsteuer mit Stiftungseingangssteueräquivalent (GrEStG § 7 Abs 2)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer
10004531). § 7 (`NOR40273540`).

Zitate:
* **§ 7 Abs 2 GrEStG:** „Fällt bei unentgeltlichen oder teilentgeltlichen Erwerben durch eine
  privatrechtliche Stiftung oder durch eine damit vergleichbare Vermögensmasse eine Steuer gemäß
  Abs. 1 und keine Steuer gemäß § 1 Stiftungseingangssteuergesetz (StiftEG), BGBl. I Nr. 85/2008, in
  der jeweils geltenden Fassung, an, erhöht sich diese Steuer um 3,5% des Unterschiedsbetrages
  zwischen dem Grundstückswert und einer allfälligen Gegenleistung (Stiftungseingangssteueräquivalent).“
* **§ 7 Abs 1 Z 2 lit a GrEStG** (Stufentarif, zur Berechnung der Steuer nach Abs 1): „Die Steuer
  beträgt beim unentgeltlichen Erwerb von Grundstücken – für die ersten 250 000 Euro 0,5%, – für die
  nächsten 150 000 Euro 2%, – darüber hinaus 3,5% des Grundstückswertes gemäß § 6 Abs. 1 Z 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "GrEStG 1987 §7 Abs2" --gericht Vwgh`: keine Treffer (0). Kein Rechtssatz
zur Norm gefunden.

## Befunde

* **Die Stiftung zahlt Stufentarif und noch einmal 3,5 Prozent (`stiftung_zwischen_3_5_und_7_prozent`):**
  Wird ein Grundstück unentgeltlich (ohne Gegenleistung) an eine Privatstiftung gewidmet und fällt
  keine Steuer nach dem Stiftungseingangssteuergesetz an, beträgt die Grunderwerbsteuer mindestens
  3,5 Prozent und höchstens 7 Prozent des Grundstückswerts (über 1 100 Euro Grundstückswert; Rundung
  auf Cent beachtet): der Stufentarif von höchstens 3,5 Prozent und der Zuschlag von genau 3,5 Prozent.
  Bei 800 000 Euro Grundstückswert sind es 18 250 Euro Stufentarif plus 28 000 Euro Äquivalent, zusammen
  46 250 Euro (`widmung_zinshaus`), während die Tochter dasselbe Haus für 18 250 Euro bekäme
  (`widmung_zinshaus`).
* **Kein Zuschlag beim Kauf (`kauf_durch_stiftung_ohne_aequivalent`):** Ist der Erwerb entgeltlich
  (Gegenleistung über 70 Prozent des Grundstückswerts), bleibt es beim Normaltarif; der Zuschlag setzt
  einen unentgeltlichen oder teilentgeltlichen Erwerb voraus, gleichgültig, ob eine Steuer nach dem
  Stiftungseingangssteuergesetz anfällt (bewiesen für jede Gegenleistung über 70 Prozent).

**Annahmen:** (1) Die Stiftung gehört in keinen der begünstigten Personenkreise (§ 7 Abs 1 Z 1 lit c
GrEStG; eine juristische Person ist nicht Angehörige), das Verhältnis ist im Modell `sonstige`.
(2) Der Zuschlag wird vom Unterschiedsbetrag zwischen Grundstückswert und Gegenleistung berechnet und
abgerundet. (3) Ob eine Steuer nach dem Stiftungseingangssteuergesetz anfällt, ist Eingabe.

## Nicht modelliert

* Das Stiftungseingangssteuergesetz selbst, Zuwendungen an die Stiftung von Anteilen an
  Kapitalgesellschaften (der Zuschlag nach Abs 2 bei einem Vorgang nach § 1 Abs 3 ist offen: Ob der
  Unterschiedsbetrag vom Grundstückswert oder vom gemeinen Wert zu rechnen ist, regelt der Text nicht
  eindeutig), Zusammenrechnung mit Vorerwerben, die Befreiungen des § 3.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PSG.Grunderwerb

open GrEStG.Steuer

/-- § 7 Abs 2: das Stiftungseingangssteueräquivalent, 3,5 Prozent des Unterschiedsbetrages zwischen
    Grundstückswert und Gegenleistung (Cent; ohne Unterschiedsbetrag null). -/
def aequivalent (e : Erwerb) : Nat := (e.grundstueckswert - e.gegenleistung) * 35 / 1000

/-- Grunderwerbsteuer bei einem Erwerb durch eine privatrechtliche Stiftung (Cent): die Steuer nach
    § 7 Abs 1 und, wenn der Erwerb unentgeltlich oder teilentgeltlich ist, Steuer nach Abs 1 anfällt
    und keine Steuer nach dem Stiftungseingangssteuergesetz (`stiftEGSteuer`, Eingabe), zusätzlich das
    Äquivalent. -/
def steuerStiftung (e : Erwerb) (stiftEGSteuer : Bool) : Nat :=
  if decide (einstufung e ≠ .entgeltlich) && decide (0 < steuer e) && !stiftEGSteuer then
    steuer e + aequivalent e
  else steuer e

/-- Befund: Bei unentgeltlicher Widmung (ohne Gegenleistung) über der Freigrenze von 1 100 Euro ist die
    Steuer mit Äquivalent mindestens 3,5 Prozent des Grundstückswerts (das Äquivalent allein) und
    höchstens 7 Prozent (Stufentarif höchstens 3,5 Prozent plus Äquivalent 3,5 Prozent), jeweils
    abgerundet auf Cent, mit beliebigen Vorerwerben. -/
theorem stiftung_zwischen_3_5_und_7_prozent (w v : Nat) (hw : 110000 < w) :
    let e : Erwerb := { gegenleistung := 0, grundstueckswert := w, verhaeltnis := .sonstige,
                        vorerwerbe := v }
    w * 35 / 1000 ≤ steuerStiftung e false ∧
    steuerStiftung e false ≤ w * 35 / 1000 + w * 35 / 1000 := by
  intro e
  have h1 : einstufung e = .unentgeltlich := by
    simp [e, einstufung, entgeltlichkeit, GGG.Eintragungsgebuehr.beguenstigt]
  have h2 : steuer e = stufenSteuer v w := by
    simp [e, steuer, grundlage, h1, Nat.not_le.mpr hw]
  have h3 : aequivalent e = w * 35 / 1000 := by simp [e, aequivalent]
  have h4 := stufentarif_nie_ueber_regeltarif v w
  have h7 : 0 < stufenSteuer v w := by
    simp only [stufenSteuer, stufenBetrag]
    omega
  have hp : 0 < steuer e := by rw [h2]; exact h7
  have h8 : steuerStiftung e false = steuer e + aequivalent e := by
    simp [steuerStiftung, h1, hp]
  rw [h8, h3, h2]
  unfold regelSteuer at h4
  constructor <;> omega

/-- Befund: Beim Kauf (Gegenleistung über 70 Prozent des Grundstückswerts) gibt es keinen Zuschlag,
    gleichgültig ob eine Steuer nach dem Stiftungseingangssteuergesetz anfällt (`stiftEGSteuer`) oder
    nicht. -/
theorem kauf_durch_stiftung_ohne_aequivalent (g w : Nat) (h : 70 * w < 100 * g) (s : Bool) :
    steuerStiftung { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } s =
      steuer { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } := by
  have h1 : einstufung { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } =
      .entgeltlich := by
    have n1 : ¬ g * 100 ≤ 30 * w := by omega
    have n2 : ¬ g * 100 ≤ 70 * w := by omega
    simp [einstufung, entgeltlichkeit, GGG.Eintragungsgebuehr.beguenstigt, n1, n2]
  simp [steuerStiftung, h1]

/-- Beispiele zum Kauf: Ein Kauf um 800 000 Euro (Grundstückswert gleich hoch) kostet 28 000 Euro,
    mit und ohne Steuer nach dem Stiftungseingangssteuergesetz; unter der Freigrenze (Grundstückswert
    1 000 Euro ohne Gegenleistung) fällt keine Steuer und kein Äquivalent an. -/
theorem kauf_durch_stiftung_beispiele :
    let kauf : Erwerb := { gegenleistung := 80000000, grundstueckswert := 80000000,
                           verhaeltnis := .sonstige }
    steuerStiftung kauf false = steuer kauf ∧ steuerStiftung kauf true = steuer kauf ∧
    steuer kauf = 2800000 ∧
    steuerStiftung { kauf with gegenleistung := 0, grundstueckswert := 100000 } false = 0 := by
  decide

/-- Nicht-Leerheit und Beispiel zur Variante des Falls: Das Zinshaus (Grundstückswert 800 000 Euro) wird
    unentgeltlich an die Privatstiftung gewidmet: Stufentarif 18 250 Euro plus Äquivalent 28 000 Euro,
    zusammen 46 250 Euro. Fällt eine Steuer nach dem Stiftungseingangssteuergesetz an, entfällt das
    Äquivalent (18 250 Euro). Die Tochter zahlte für dasselbe Haus nur 18 250 Euro. Bei teilentgeltlichem
    Erwerb (Gegenleistung 320 000 Euro, 40 Prozent) gibt es das Äquivalent auf den Unterschiedsbetrag von 480 000 Euro (16 800 Euro) zusätzlich zu 7 050 Euro Stufentarif und 11 200 Euro Normaltarif. -/
theorem widmung_zinshaus :
    let haus : Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    steuer haus = 1825000 ∧ aequivalent haus = 2800000 ∧
    steuerStiftung haus false = 4625000 ∧ steuerStiftung haus true = 1825000 ∧
    steuer { haus with verhaeltnis := .geradeLinie } = 1825000 ∧
    steuerStiftung { haus with gegenleistung := 32000000 } false = 705000 + 1120000 + 1680000 := by
  decide

end AustrianLawLean.PSG.Grunderwerb
