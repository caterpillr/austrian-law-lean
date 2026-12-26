import AustrianLawLean.StKAG.Kostenbeitrag
import AustrianLawLean.OoeKAG.Kostenbeitrag
import AustrianLawLean.SKAG.Kostenbeitrag
import AustrianLawLean.TirKAG.Kostenbeitrag

/-!
# Kostenbeitrag 2026 in vier Ländern im Vergleich

Keine Rechtsauskunft. Siehe README.

Verglichen werden in öffentlichen Krankenanstalten nur Betrag je Tag und Höchstdauer (voller Beitrag, 2026) bei gleicher Zahl der Tage und gleicher
Zahl früherer Tage, für eine Person, die in jedem der Länder beitragspflichtig, erwachsen und nicht ausgenommen
ist (nicht bei der Bauernversicherung, siehe `bauern_mit_bundesbeitrag`). Die Ausnahmen selbst sind je Land verschieden (etwa Arbeitslosengeld nur in Salzburg), darüber sagt der
Vergleich nichts. Die Frühertage zählen je Gesetz; ob Tage aus einem anderen Bundesland auf die Höchstdauer
angerechnet werden, sagt keine der vier Bestimmungen ausdrücklich, das Modell vergleicht daher nur Gleiches mit
Gleichem. Wien ist nicht dabei (`KAKuG/Kostenbeitrag.lean`).

## Geltungsbeginn

Verpflegs- und Pflegetage des Jahres 2026 (Verordnungen und Verlautbarung siehe die Module der Länder).

## Befunde

* **Oberösterreich höchstens Tirol, Tirol höchstens Salzburg (`ooe_le_tirol`, `tirol_le_salzburg`).**
* **Steiermark ist nicht immer am billigsten:** Ohne frühere Tage höchstens so teuer wie Oberösterreich
  (`stmk_le_ooe_ohne_vortage`); nach 24 früheren Tagen kosten vier weitere Tage in der Steiermark mehr, weil in
  Oberösterreich nur noch ein Tag zählt (`stmk_teurer_als_ooe`).
-/

-- Modultabelle: § 74 StKAG, § 52 Oö. KAG 1997, § 62 SKAG, § 41a Tir KAG (Vergleich 2026) | `ooe_le_tirol`, `stmk_teurer_als_ooe`

namespace AustrianLawLean.Krankenanstalten.Vergleich

/-- Voller Beitrag 2026 ohne Ausnahme: Betrag je Tag mal zählende Tage. -/
def summe (satz hoechst tage vorher : Nat) : Nat := satz * min tage (hoechst - vorher)

/-- Steiermark: 10,30 Euro, 28 Tage. -/
def stmk (tage vorher : Nat) : Nat := summe 1030 StKAG.Kostenbeitrag.hoechstdauer tage vorher
/-- Oberösterreich: 13,42 Euro, 25 Tage. -/
def ooe (tage vorher : Nat) : Nat := summe 1342 OoeKAG.Kostenbeitrag.hoechstdauer tage vorher
/-- Salzburg: 13,50 Euro, 28 Tage. -/
def salzburg (tage vorher : Nat) : Nat := summe 1350 SKAG.Kostenbeitrag.hoechstdauer tage vorher
/-- Tirol: 13,42 Euro, 28 Tage. -/
def tirol (tage vorher : Nat) : Nat := summe 1342 TirKAG.Kostenbeitrag.hoechstdauer tage vorher

/-- Die vier Summen sind genau das, was die Module der Länder für 2026 ohne Ausnahme liefern. -/
theorem summen_wie_in_den_modulen (tage vorher : Nat) :
    StKAG.Kostenbeitrag.betrag 2026 StKAG.Kostenbeitrag.musterPflicht StKAG.Kostenbeitrag.musterAusnahmen false
        tage vorher = .cent (stmk tage vorher) ∧
    OoeKAG.Kostenbeitrag.betrag 2026 OoeKAG.Kostenbeitrag.musterPflicht OoeKAG.Kostenbeitrag.musterAusnahmen false
        tage vorher = .cent (ooe tage vorher) ∧
    SKAG.Kostenbeitrag.betrag 2026 SKAG.Kostenbeitrag.musterPflicht SKAG.Kostenbeitrag.musterAusnahmen false false
        tage vorher = .cent (salzburg tage vorher) ∧
    TirKAG.Kostenbeitrag.betrag 2026 TirKAG.Kostenbeitrag.musterPflicht TirKAG.Kostenbeitrag.musterAusnahmen false
        tage vorher = .cent (tirol tage vorher) :=
  ⟨Krankenanstalten.Kostenbeitrag.betrag_ohne_ausnahme 1030 28 _ rfl rfl rfl,
   Krankenanstalten.Kostenbeitrag.betrag_ohne_ausnahme 1342 25 _ rfl rfl rfl,
   Krankenanstalten.Kostenbeitrag.betrag_ohne_ausnahme 1350 28 _ rfl rfl rfl,
   Krankenanstalten.Kostenbeitrag.betrag_ohne_ausnahme 1342 28 _ rfl rfl rfl⟩

/-- Nach dem BSVG selbst Versicherte, bei denen der Beitrag nach § 447f Abs 7 ASVG als Kostenbeitrag nach Bundesrecht
eingegeben wird (Lesart): Steiermark, Salzburg und Tirol nehmen aus, § 52 Oö. KAG kennt diese Ausnahme nicht (dort zahlt man nach dem
Wortlaut 3 Tage zu 13,42 Euro; dazu § 64 Abs 2 Oö. KAG). -/
theorem bauern_mit_bundesbeitrag :
    StKAG.Kostenbeitrag.betrag 2026 StKAG.Kostenbeitrag.musterPflicht
      { StKAG.Kostenbeitrag.musterAusnahmen with bundesrecht := true } false 3 0 = .cent 0 ∧
    SKAG.Kostenbeitrag.betrag 2026 SKAG.Kostenbeitrag.musterPflicht
      { SKAG.Kostenbeitrag.musterAusnahmen with bundesrecht := true } false false 3 0 = .cent 0 ∧
    TirKAG.Kostenbeitrag.betrag 2026 TirKAG.Kostenbeitrag.musterPflicht
      { TirKAG.Kostenbeitrag.musterAusnahmen with bundesrecht := true } false 3 0 = .cent 0 ∧
    OoeKAG.Kostenbeitrag.betrag 2026 OoeKAG.Kostenbeitrag.musterPflicht OoeKAG.Kostenbeitrag.musterAusnahmen false 3 0
      = .cent 4026 := by decide

/-- Bei gleichen Tagen und Vortagen kostet Oberösterreich nie mehr als Tirol (gleicher Betrag, kürzere Höchstdauer). -/
theorem ooe_le_tirol (tage vorher : Nat) : ooe tage vorher ≤ tirol tage vorher := by
  simp only [ooe, tirol, summe, OoeKAG.Kostenbeitrag.hoechstdauer, TirKAG.Kostenbeitrag.hoechstdauer]
  exact Nat.mul_le_mul (Nat.le_refl _) (by omega)

/-- Bei gleichen Tagen und Vortagen kostet Tirol nie mehr als Salzburg (gleiche Höchstdauer, kleinerer Betrag). -/
theorem tirol_le_salzburg (tage vorher : Nat) : tirol tage vorher ≤ salzburg tage vorher := by
  simp only [tirol, salzburg, summe, TirKAG.Kostenbeitrag.hoechstdauer, SKAG.Kostenbeitrag.hoechstdauer]
  exact Nat.mul_le_mul (by omega) (Nat.le_refl _)

/-- Ohne frühere Tage im selben Jahr kostet die Steiermark nie mehr als Oberösterreich. -/
theorem stmk_le_ooe_ohne_vortage (tage : Nat) : stmk tage 0 ≤ ooe tage 0 := by
  simp only [stmk, ooe, summe, StKAG.Kostenbeitrag.hoechstdauer, OoeKAG.Kostenbeitrag.hoechstdauer]
  omega

/-- Nach 24 früheren Tagen: vier weitere Tage kosten in der Steiermark 41,20, in Oberösterreich 13,42 Euro. -/
theorem stmk_teurer_als_ooe : stmk 4 24 = 4120 ∧ ooe 4 24 = 1342 := by decide

/-- Beispiel: 30 Tage ohne frühere Tage. -/
example : (stmk 30 0, ooe 30 0, tirol 30 0, salzburg 30 0) = (28840, 33550, 37576, 37800) := by decide
/-- Anwendungen der Vergleichssätze. -/
example : ooe 30 0 ≤ tirol 30 0 := ooe_le_tirol 30 0
example : tirol 30 0 ≤ salzburg 30 0 := tirol_le_salzburg 30 0
example : stmk 30 0 ≤ ooe 30 0 := stmk_le_ooe_ohne_vortage 30
/-- Anwendung: Die Module liefern für 30 Tage diese Summen. -/
example : OoeKAG.Kostenbeitrag.betrag 2026 OoeKAG.Kostenbeitrag.musterPflicht OoeKAG.Kostenbeitrag.musterAusnahmen
    false 30 0 = .cent (ooe 30 0) := (summen_wie_in_den_modulen 30 0).2.1

end AustrianLawLean.Krankenanstalten.Vergleich
