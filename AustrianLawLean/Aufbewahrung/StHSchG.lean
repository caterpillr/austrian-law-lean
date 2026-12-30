import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.StmkHSchG.Hinweisgeber

/-!
# Aufbewahrung von Hinweisgeber-Daten in der Steiermark für die Übersicht (§ 21 StHSchG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Steiermark, Daten aus Hinweisen (§ 21 StHSchG) | `zahl_stmk_hinweise`

namespace AustrianLawLean.Aufbewahrung.StHSchG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | hinweisdaten
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren. -/
def jahre : Zeile → Nat
  | .hinweisdaten => 30

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .hinweisdaten => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .hinweisdaten => .pflicht

/-- Die dreißig Jahre am Modell: am dreißigsten Jahrestag ist Löschen noch unzulässig, danach ohne Erforderlichkeit zulässig. -/
theorem zahl_stmk_hinweise :
    jahre .hinweisdaten = 30 ∧ monateDazu .hinweisdaten = 0 ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 2⟩ .nein = .nein ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 3⟩ .nein = .ja := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.StHSchG
