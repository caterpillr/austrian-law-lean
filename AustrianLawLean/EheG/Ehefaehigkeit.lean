import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Ehefähigkeit (§ 1 EheG)

Fassung: RIS, geltende Fassung am 3. Dezember 2026, NOR40270601 (in Kraft seit 1. August 2025).
Dazu § 21 Abs 2 ABGB (Volljährigkeit): NOR40192976.

§ 1 EheG: „Ehefähig ist, wer volljährig und entscheidungsfähig ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Seit 1. August 2025 kennt § 1 EheG **keine Ausnahme für Minderjährige** mehr: Die frühere gerichtliche
  Ehemündigerklärung ab dem 16. Lebensjahr besteht nicht mehr (`minderjaehrig_nie_ehefaehig`).
* Der Begriff „volljährig“ steht nicht im EheG selbst, sondern folgt aus § 21 Abs 2 ABGB (vollendetes
  18. Lebensjahr). Das Modell importiert deshalb `ABGB.Geschaeftsfaehigkeit`.
* Entscheidungsfähigkeit ist neben der Volljährigkeit zweite notwendige Voraussetzung; auch ein
  Volljähriger ohne Entscheidungsfähigkeit ist nicht ehefähig (`ohne_entscheidungsfaehigkeit_nicht`).

## Nicht modelliert

* Was „entscheidungsfähig“ bedeutet (§ 24 ABGB): Wertung im Einzelfall, daher Parameter.
* Eheverbote und Nichtigkeitsgründe der §§ 6 ff EheG (etwa Blutsverwandtschaft, bestehende Ehe oder
  eingetragene Partnerschaft).
* Die eingetragene Partnerschaft (EPG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EheG.Ehefaehigkeit

open ABGB.Geschaeftsfaehigkeit

/-- § 1 EheG: Ehefähig ist, wer volljährig (§ 21 Abs 2 ABGB) und entscheidungsfähig ist. -/
def ehefaehig (alter : Nat) (entscheidungsfaehig : Bool) : Bool :=
  !minderjaehrig alter && entscheidungsfaehig

/-- Minderjährige sind ausnahmslos nicht ehefähig (geltende Fassung seit 1. August 2025). -/
theorem minderjaehrig_nie_ehefaehig (alter : Nat) (e : Bool) (h : alter < 18) :
    ehefaehig alter e = false := by
  have : minderjaehrig alter = true := by simp [minderjaehrig]; omega
  simp [ehefaehig, this]

/-- Wer nicht entscheidungsfähig ist, ist in keinem Alter ehefähig. -/
theorem ohne_entscheidungsfaehigkeit_nicht (alter : Nat) : ehefaehig alter false = false := by
  simp [ehefaehig]

/-- Vollständige Charakterisierung: Ehefähigkeit liegt genau ab 18 und bei Entscheidungsfähigkeit vor. -/
theorem ehefaehig_iff (alter : Nat) (e : Bool) :
    ehefaehig alter e = true ↔ 18 ≤ alter ∧ e = true := by
  cases e
  · simp [ehefaehig]
  · simp only [ehefaehig, minderjaehrig, Bool.and_true, Bool.not_eq_true', decide_eq_false_iff_not,
      and_true]
    omega

/-- Nicht-Leerheit: Mit 18 und Entscheidungsfähigkeit ehefähig, mit 17 noch nicht. -/
theorem beispiele : ehefaehig 18 true = true ∧ ehefaehig 17 true = false := by
  decide

end AustrianLawLean.EheG.Ehefaehigkeit
