import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BDG.Freistellung

/-!
# Übersicht „Altersgrenzen“: Beamten-Dienstrechtsgesetz (§§ 76, 78f BDG)

Zeilen der Seite `site/beitraege/altersgrenzen/BDG-3.md`, gebunden an `BDG.Freistellung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Kinderalter bei Pflegefreistellung und Reha-Begleitung (§§ 76, 78f BDG) | `bdg_begleitung_alter_zeile`, `bdg_zweite_woche_alter_zeile`, `bdg_reha_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BDG3

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.BDG

inductive Zeile where
  | begleitungKind
  | zweitePflegewoche
  | rehaBegleitung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .begleitungKind => 10
  | .zweitePflegewoche => 12
  | .rehaBegleitung => 14

def beginn : Zeile → Beginn
  | .begleitungKind => .geburtstag
  | .zweitePflegewoche => .geburtstag
  | .rehaBegleitung => .geburtstag

def thema : Zeile → Thema
  | .begleitungKind => .arbeit
  | .zweitePflegewoche => .arbeit
  | .rehaBegleitung => .arbeit

/-- § 76 Abs 1 Z 3: unter zehn Jahren. -/
theorem bdg_begleitung_alter_zeile :
    alter .begleitungKind = 10 ∧ Freistellung.anlassErfuellt true (.begleitung true 9) = true ∧
    Freistellung.anlassErfuellt true (.begleitung true (alter .begleitungKind)) = false := by decide

/-- § 76 Abs 4: unter zwölf Jahren (ohne erhöhte Familienbeihilfe). -/
theorem bdg_zweite_woche_alter_zeile :
    alter .zweitePflegewoche = 12 ∧ Freistellung.zweiteWocheKind false true 11 false = true ∧
    Freistellung.zweiteWocheKind false true (alter .zweitePflegewoche) false = false := by decide

/-- § 78f Abs 1: unter vierzehn Jahren. -/
theorem bdg_reha_alter_zeile :
    alter .rehaBegleitung = 14 ∧ Freistellung.rehaBegleitung true true 13 0 1 = true ∧
    Freistellung.rehaBegleitung true true (alter .rehaBegleitung) 0 1 = false := by decide

end AustrianLawLean.Altersgrenzen.BDG3
