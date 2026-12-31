import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.WrPSMG.Aufzeichnungen

/-!
# Aufbewahrung nach dem Wiener Pflanzenschutzmittelrecht für die Übersicht (§§ 5 Abs 2, 10b Abs 3 Wr. PSMG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Pflanzenschutz in Wien | `zahl_wrpsmg_anwendungen`, `zahl_wrpsmg_unterlagen`

namespace AustrianLawLean.Aufbewahrung.WrPSMG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | anwendungen
  | unterlagen
  deriving DecidableEq, Repr

/-- Jahre der Aufbewahrung. -/
def jahre : Zeile → Nat
  | .anwendungen => 3
  | .unterlagen => 7

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .anwendungen => 0
  | .unterlagen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .anwendungen => .pflicht
  | .unterlagen => .pflicht

/-- Aufzeichnungen über die Anwendung: zumindest drei Jahre. -/
theorem zahl_wrpsmg_anwendungen :
    jahre .anwendungen = 3 ∧ monateDazu .anwendungen = 0 ∧ art .anwendungen = .pflicht ∧
    AustrianLawLean.WrPSMG.Aufzeichnungen.aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ ⟨2029, 12, 1⟩ = .ja := by
  decide +kernel

/-- Unterlagen für die Kontrolle: sieben Jahre. -/
theorem zahl_wrpsmg_unterlagen :
    jahre .unterlagen = 7 ∧ monateDazu .unterlagen = 0 ∧ art .unterlagen = .pflicht ∧
    AustrianLawLean.WrPSMG.Aufzeichnungen.unterlageAufzubewahren ⟨2026, 7, 1⟩ ⟨2033, 7, 1⟩ = .ja ∧
    AustrianLawLean.WrPSMG.Aufzeichnungen.unterlageAufzubewahren ⟨2026, 7, 1⟩ ⟨2033, 7, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.WrPSMG
