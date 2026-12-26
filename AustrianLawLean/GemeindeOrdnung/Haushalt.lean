import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Gemeindehaushalt: gemeinsame Bausteine

Keine Rechtsauskunft. Siehe README.

Gemeinsame Hilfsfunktionen der Module `AustrianLawLean/<Land>GO/Haushalt.lean`. Sie enthalten selbst keine Vorschrift.

## Geltungsbeginn

Jedes Haushaltsmodul nennt je Vorschrift den Tag, ab dem die modellierte Fassung gilt, und antwortet für einen früheren
Stichtag mit `none` (`Sitzungsfristen.seit`).

## Lesarten

* **Anteile.** „übersteigt“ und „nicht überschreiten“ werden ohne Rundung durch Kreuzmultiplikation gerechnet; genau der Anteil
  ist noch nicht „übersteigen“.
* **Fristen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`: endet eine Frist an einem freien Tag, ist der Tag bis zum nächsten
  Werktag offen.
-/

namespace AustrianLawLean.GemeindeOrdnung.Haushalt

/-- `wert` liegt nicht über `z/n` der `basis`. -/
def imAnteil (wert basis z n : Nat) : Bool := decide (wert * n ≤ basis * z)

/-- Genau der Anteil liegt noch im Anteil. -/
theorem imAnteil_genau (k z n : Nat) : imAnteil (k * z) (k * n) z n = true := by
  unfold imAnteil
  rw [decide_eq_true_eq]
  exact Nat.le_of_eq (by ac_rfl)

/-- Liegt ein Wert im Anteil, liegt auch jeder kleinere darin. -/
theorem imAnteil_mono {w w' basis z n : Nat} (h : w ≤ w') (hw : imAnteil w' basis z n = true) : imAnteil w basis z n = true := by
  unfold imAnteil at *
  rw [decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right n h) hw

/-- Beispiel: 25 von 100 ist ein Viertel, 26 nicht mehr. -/
example : imAnteil 25 100 1 4 = true ∧ imAnteil 26 100 1 4 = false := by decide

end AustrianLawLean.GemeindeOrdnung.Haushalt
