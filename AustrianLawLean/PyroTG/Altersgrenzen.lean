/-!
# Feuerwerk: ab welchem Alter (§ 15 PyroTG 2010)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Pyrotechnikgesetz 2010 (Gesetzesnummer `20006629`): § 15 (`NOR40113770`).

* **§ 15:** „Pyrotechnische Gegenstände und Sätze dürfen nur von Personen besessen und verwendet werden, die das folgende Lebensjahr
  vollendet haben: 1. Kategorie F1: 12 Jahre; 2. Kategorien F2 und S1: 16 Jahre; 3. Kategorien F3, F4, T1, T2, P1, P2 und S2: 18 Jahre.“

## Nicht modelliert

Bewilligungen und Fachkenntnis (etwa für F3 und F4), örtliche Verbote, die Kategorien T, P und S.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 PyroTG, Alter beim Feuerwerk | `besitzErlaubt_gdw`

namespace AustrianLawLean.PyroTG.Altersgrenzen

/-- Die vier Feuerwerkskategorien. -/
inductive Kategorie
  | f1
  | f2
  | f3
  | f4
  deriving DecidableEq, Repr

/-- § 15: Das Mindestalter je Kategorie. -/
def mindestalter : Kategorie → Nat
  | .f1 => 12
  | .f2 => 16
  | .f3 => 18
  | .f4 => 18

/-- § 15: Ist Besitz und Verwendung dem Alter nach zulässig? Die übrigen Voraussetzungen sind nicht geprüft.
@key 20006629/p15 -/
def alterGenuegt (k : Kategorie) (alter : Nat) : Bool := decide (mindestalter k ≤ alter)

/-- Die Grenze je Kategorie ist genau. -/
theorem besitzErlaubt_gdw (k : Kategorie) (n : Nat) : alterGenuegt k n = true ↔ mindestalter k ≤ n := by
  simp [alterGenuegt]

end AustrianLawLean.PyroTG.Altersgrenzen
