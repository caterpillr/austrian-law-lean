import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.StmkPSMG.Aufzeichnungen
import AustrianLawLean.StmkPSMG.Geraete

/-!
# Aufbewahrung nach dem steirischen Pflanzenschutzrecht für die Übersicht (§ 3 Abs 8 Stmk. PSMG, § 6 Abs 1 Überprüfungsverordnung)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Spritzaufzeichnungen und Überprüfungsbericht in der Steiermark | `zahl_stmkpsmg_aufzeichnungen`, `zahl_stmkpsmg_bericht`

namespace AustrianLawLean.Aufbewahrung.StmkPSMG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | spritzaufzeichnungen
  | pruefbericht
  deriving DecidableEq, Repr

/-- Jahre der Aufbewahrung. -/
def jahre : Zeile → Nat
  | .spritzaufzeichnungen => 3
  | .pruefbericht => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .spritzaufzeichnungen => 0
  | .pruefbericht => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .spritzaufzeichnungen => .pflicht
  | .pruefbericht => .pflicht

/-- Spritzaufzeichnungen: drei Jahre ab der Verwendung. -/
theorem zahl_stmkpsmg_aufzeichnungen :
    jahre .spritzaufzeichnungen = 3 ∧ monateDazu .spritzaufzeichnungen = 0 ∧ art .spritzaufzeichnungen = .pflicht ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 1⟩ = .ja ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by
  decide +kernel

/-- Überprüfungsbericht eines Pflanzenschutzgeräts: fünf Jahre ab dem Bericht. -/
theorem zahl_stmkpsmg_bericht :
    jahre .pruefbericht = 5 ∧ monateDazu .pruefbericht = 0 ∧ art .pruefbericht = .pflicht ∧
    AustrianLawLean.StmkPSMG.Geraete.berichtAufzubewahren ⟨2024, 7, 1⟩ ⟨2029, 7, 1⟩ = .ja ∧
    AustrianLawLean.StmkPSMG.Geraete.berichtAufzubewahren ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.StmkPSMG
