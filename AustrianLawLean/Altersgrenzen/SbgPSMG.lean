import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SbgPSMG.Verwendung

/-!
# Übersicht „Altersgrenzen“: Salzburger Pflanzenschutzmittelgesetz

Zeilen der Seite `site/beitraege/altersgrenzen/SbgPSMG.md`, gebunden an `SbgPSMG.Verwendung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Salzburger Pflanzenschutzmittelgesetz (§ 6 Abs 1) | `sbg_pflanzenschutz_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.SbgPSMG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | pflanzenschutzSalzburg
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .pflanzenschutzSalzburg => 14

def beginn : Zeile → Beginn
  | .pflanzenschutzSalzburg => .geburtstag

def thema : Zeile → Thema
  | .pflanzenschutzSalzburg => .arbeit

/-- § 6 Abs 1: vor Vollendung des 14. Lebensjahres verboten, danach steht diese Grenze nicht mehr entgegen. -/
theorem sbg_pflanzenschutz_alter_zeile :
    alter .pflanzenschutzSalzburg = 14 ∧
    AustrianLawLean.SbgPSMG.Verwendung.verwendungSteht ⟨14, false, false, false, false, false, false⟩ = ja ∧
    AustrianLawLean.SbgPSMG.Verwendung.verwendungSteht ⟨13, false, false, false, false, false, false⟩ = nein := by decide

end AustrianLawLean.Altersgrenzen.SbgPSMG
