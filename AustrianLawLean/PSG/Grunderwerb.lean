import AustrianLawLean.GrEStG.Tarif

/-!
# Widmung eines Grundstücks an eine Privatstiftung: Grunderwerbsteuer mit Stiftungseingangssteueräquivalent (GrEStG § 7 Abs 2)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer
10004531). § 7 (`NOR40273540`); der Zuschlag je Fassung steht in `GrEStG/Tarif` (bis 2025 2,5 Prozent, seit 2026 3,5 Prozent; seit
24. Dezember 2025 nur ohne Stiftungseingangssteuer).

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

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **StiftR 2009 Rz 335** (BMF-Findok, Fassung 1 ab 16. 11. 2009, GZ BMF-010200/0011-VI/6/2009; Abschnitt 13, Kapitelfassung ab 16. 11. 2009; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/stiftr-2009/rz-335`; Quelle: Bundesministerium für Finanzen, Findok): „Davon zur Gänze ausgenommen sind Grundstücksübertragungen, die unter das Stiftungseingangssteuergesetz fallen.“ Und: „Grundstücksübertragungen sind vom Stiftungseingangssteuergesetz umfasst, sofern sie unentgeltlich an privatrechtliche Stiftungen oder vergleichbare Vermögensmassen erfolgen.“ Verhältnis zum modellierten Gesetz (§ 7 Abs 2 GrEStG 1987, `NOR40273540`, und § 1 Abs 6 Z 5 StiftEG, `NOR40195859`; Zitat in `StiftEG.Fassungen`): **weicht ab (überholt)**. Die Richtlinie ist die Fassung von 2009 und beschreibt die Rechtslage bis 31. Dezember 2011, in der Grundstückszuwendungen der Stiftungseingangssteuer unterlagen (siehe `StiftEG.Fassungen`). Seit 1. Jänner 2012 (BGBl. I Nr. 112/2011, § 5 Z 4 StiftEG) sind Zuwendungen von Grundstücken im Sinn des § 2 GrEStG 1987 nach dem StiftEG steuerfrei, und die Grunderwerbsteuer fällt an, erhöht um das Stiftungseingangssteueräquivalent (§ 7 Abs 2 GrEStG: „Fällt bei unentgeltlichen oder teilentgeltlichen Erwerben durch eine privatrechtliche Stiftung oder durch eine damit vergleichbare Vermögensmasse eine Steuer gemäß Abs. 1 und keine Steuer gemäß § 1 Stiftungseingangssteuergesetz (StiftEG), BGBl. I Nr. 85/2008, in der jeweils geltenden Fassung, an, erhöht sich diese Steuer um 3,5% des Unterschiedsbetrages zwischen dem Grundstückswert und einer allfälligen Gegenleistung“). Die Grenze von 50 Prozent des gemeinen Wertes der Randzahl kennt das heutige Gesetz nicht mehr: Es rechnet den Unterschiedsbetrag zwischen Grundstückswert und Gegenleistung (`aequivalent`). Das Modul folgt dem heutigen Wortlaut.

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
* **Der Satz hängt am Tag (`stiftung_je_stichtag`):** Dieselbe Widmung kostet bei Entstehen der Steuerschuld am 23. Dezember 2025
  38 250 Euro, seit 1. Jänner 2026 46 250 Euro.

**Annahmen:** (1) Die Stiftung gehört in keinen der begünstigten Personenkreise (§ 7 Abs 1 Z 1 lit c
GrEStG; eine juristische Person ist nicht Angehörige), das Verhältnis ist im Modell `sonstige`.
(2) Der Zuschlag wird vom Unterschiedsbetrag zwischen Grundstückswert und Gegenleistung berechnet. § 7 Abs 2 erhöht „diese
Steuer“: Steuer nach Abs 1 und Zuschlag sind eine Abgabe und werden zusammen einmal nach § 204 Abs 1 BAO gerundet. (3) Ob eine Steuer nach dem Stiftungseingangssteuergesetz anfällt, ist Eingabe.

## Nicht modelliert

* Das Stiftungseingangssteuergesetz selbst, Zuwendungen an die Stiftung von Anteilen an
  Kapitalgesellschaften (der Zuschlag nach Abs 2 bei einem Vorgang nach § 1 Abs 3 ist offen: Ob der
  Unterschiedsbetrag vom Grundstückswert oder vom gemeinen Wert zu rechnen ist, regelt der Text nicht
  eindeutig), Zusammenrechnung mit Vorerwerben, die Befreiungen des § 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 2 GrEStG (Stiftungseingangssteueräquivalent) | `stiftung_zwischen_3_5_und_7_prozent`, `widmung_zinshaus`, `stiftung_je_stichtag`

namespace AustrianLawLean.PSG.Grunderwerb

open GrEStG.Steuer
open GrEStG.Tarif (zuschlagMilli aequivalentPromille)
open AustrianLawLean.Grundlagen (Datum)

/-- § 7 Abs 2: das Stiftungseingangssteueräquivalent allein (Cent, für die Anzeige gerundet), wenn keine Stiftungseingangssteuer anfällt:
    der Satz nach dem Tag der Entstehung der Steuerschuld auf den Unterschiedsbetrag zwischen Grundstückswert und Gegenleistung;
    null beim entgeltlichen Erwerb und ohne Steuer nach Abs 1. `none`: vor 2016. -/
def aequivalent (e : Erwerb) (steuerschuld : Datum) : Option Nat := (zuschlagMilli e (milli e) false steuerschuld).map runden

/-- Grunderwerbsteuer bei einem Erwerb durch eine privatrechtliche Stiftung (Cent): die Steuer nach
    § 7 Abs 1, erhöht um das Äquivalent nach Abs 2, gemeinsam einmal gerundet. `stiftEG`: es fällt Stiftungseingangssteuer an.
    `none`: vor 2016 verwirklicht oder Steuerschuld vor 2016. -/
def steuerStiftung (e : Erwerb) (stiftEG : Bool) (verwirklicht steuerschuld : Datum) : Option Nat :=
  (steuer e verwirklicht).bind fun _ => (zuschlagMilli e (milli e) stiftEG steuerschuld).map fun z => runden (milli e + z)

/-- Befund: Bei unentgeltlicher Widmung (ohne Gegenleistung) über der Freigrenze von 1 100 Euro, seit 2026 und ohne
    Stiftungseingangssteuer, ist die Steuer mit Äquivalent mindestens 3,5 Prozent des Grundstückswerts (das Äquivalent allein) und
    höchstens 7 Prozent (Stufentarif höchstens 3,5 Prozent plus Äquivalent 3,5 Prozent), jeweils auf Cent gerundet, mit beliebigen
    Vorerwerben. -/
theorem stiftung_zwischen_3_5_und_7_prozent (w v : Nat) (hw : 110000 < w) :
    ∃ x, steuerStiftung { gegenleistung := 0, grundstueckswert := w, verhaeltnis := .sonstige, vorerwerbe := v } false
        ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some x ∧ runden (w * 35) ≤ x ∧ x ≤ runden (w * 70) := by
  have h1 : einstufung { gegenleistung := 0, grundstueckswert := w, verhaeltnis := .sonstige, vorerwerbe := v }
      = .unentgeltlich := by
    simp [einstufung, entgeltlichkeit, GGG.Eintragungsgebuehr.beguenstigt]
  have h2 : milli { gegenleistung := 0, grundstueckswert := w, verhaeltnis := .sonstige, vorerwerbe := v }
      = stufenMilli v w := by
    simp [milli, grundlage, h1, Nat.not_le.mpr hw]
  have h3 : 0 < stufenMilli v w ∧ stufenMilli v w ≤ w * 35 := by
    simp only [stufenMilli, stufenBetrag]
    omega
  have hp : aequivalentPromille ⟨2026, 3, 1⟩ = some 35 := by decide
  have hd : Datum.lt ⟨2026, 3, 1⟩ (GrEStG.Uebergang.stichtag .reform2016) = false := by decide
  refine ⟨runden (stufenMilli v w + w * 35), ?_, ?_, ?_⟩
  · have hs : stufenMilli v w ≠ 0 := by omega
    simp [steuerStiftung, steuer, hd, zuschlagMilli, hp, h1, h2, hs]
  · simp only [runden, EStG.Abzugsteuer.rundeKaufm]; omega
  · simp only [runden, EStG.Abzugsteuer.rundeKaufm]; omega

/-- Befund: Beim Kauf (Gegenleistung über 70 Prozent des Grundstückswerts) gibt es keinen Zuschlag,
    gleichgültig ob eine Steuer nach dem Stiftungseingangssteuergesetz anfällt (`stiftEGSteuer`) oder
    nicht (hier mit den Tagen 1. März 2026). -/
theorem kauf_durch_stiftung_ohne_aequivalent (g w : Nat) (h : 70 * w < 100 * g) (s : Bool) :
    steuerStiftung { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } s ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ =
      steuer { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } ⟨2026, 3, 1⟩ := by
  have h1 : einstufung { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige } =
      .entgeltlich := by
    have n1 : ¬ g * 100 ≤ 30 * w := by omega
    have n2 : ¬ g * 100 ≤ 70 * w := by omega
    simp [einstufung, entgeltlichkeit, GGG.Eintragungsgebuehr.beguenstigt, n1, n2]
  have hp : aequivalentPromille ⟨2026, 3, 1⟩ = some 35 := by decide
  have hd : Datum.lt ⟨2026, 3, 1⟩ (GrEStG.Uebergang.stichtag .reform2016) = false := by decide
  simp [steuerStiftung, steuer, betrag, hd, zuschlagMilli, hp, h1]

/-- Beispiele zum Kauf: Ein Kauf um 800 000 Euro (Grundstückswert gleich hoch) kostet 28 000 Euro,
    mit und ohne Steuer nach dem Stiftungseingangssteuergesetz; unter der Freigrenze (Grundstückswert
    1 000 Euro ohne Gegenleistung) fällt keine Steuer und kein Äquivalent an. -/
theorem kauf_durch_stiftung_beispiele :
    let kauf : Erwerb := { gegenleistung := 80000000, grundstueckswert := 80000000,
                           verhaeltnis := .sonstige }
    let t : Datum := ⟨2026, 3, 1⟩
    steuerStiftung kauf false t t = some 2800000 ∧ steuerStiftung kauf true t t = some 2800000 ∧
    steuer kauf t = some 2800000 ∧
    steuerStiftung { kauf with gegenleistung := 0, grundstueckswert := 100000 } false t t = some 0 := by
  decide

/-- Nicht-Leerheit und Beispiel zur Variante des Falls: Das Zinshaus (Grundstückswert 800 000 Euro) wird
    unentgeltlich an die Privatstiftung gewidmet: Stufentarif 18 250 Euro plus Äquivalent 28 000 Euro,
    zusammen 46 250 Euro. Fällt eine Steuer nach dem Stiftungseingangssteuergesetz an, entfällt das
    Äquivalent (18 250 Euro). Die Tochter zahlte für dasselbe Haus nur 18 250 Euro. Bei teilentgeltlichem
    Erwerb (Gegenleistung 320 000 Euro, 40 Prozent) gibt es das Äquivalent auf den Unterschiedsbetrag von 480 000 Euro (16 800 Euro) zusätzlich zu 7 050 Euro Stufentarif und 11 200 Euro Normaltarif. -/
theorem widmung_zinshaus :
    let haus : Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    let t : Datum := ⟨2026, 3, 1⟩
    steuer haus t = some 1825000 ∧ aequivalent haus t = some 2800000 ∧
    steuerStiftung haus false t t = some 4625000 ∧ steuerStiftung haus true t t = some 1825000 ∧
    steuer { haus with verhaeltnis := .geradeLinie } t = some 1825000 ∧
    steuerStiftung { haus with gegenleistung := 32000000 } false t t = some (705000 + 1120000 + 1680000) := by
  decide

/-- Befund: Der Zuschlag richtet sich nach dem Tag der Entstehung: bis 2025 2,5 Prozent (38 250 Euro, bis 23. Dezember 2025 auch bei
    Stiftungseingangssteuer), seit 2026 3,5 Prozent; vor 2016 nicht gerechnet. -/
theorem stiftung_je_stichtag :
    let haus : Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    steuerStiftung haus false ⟨2025, 12, 23⟩ ⟨2025, 12, 23⟩ = some 3825000 ∧
    steuerStiftung haus true ⟨2025, 12, 23⟩ ⟨2025, 12, 23⟩ = some 3825000 ∧
    steuerStiftung haus true ⟨2025, 12, 24⟩ ⟨2025, 12, 24⟩ = some 1825000 ∧
    steuerStiftung haus false ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some 4625000 ∧
    steuerStiftung haus false ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ = none := by
  decide

end AustrianLawLean.PSG.Grunderwerb
