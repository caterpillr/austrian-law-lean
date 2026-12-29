import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.TirSBBG.Zulassung

/-!
# Übersicht „Altersgrenzen“: Tiroler Sozialbetreuungsberufe

Zeilen der Seite `site/beitraege/altersgrenzen/TirSBBG.md`, gebunden an `TirSBBG.Zulassung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Tiroler Sozialbetreuungsberufe (§ 5 lit a) | `tir_heimhelfer_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.TirSBBG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | heimhelferTirol
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .heimhelferTirol => 18

def beginn : Zeile → Beginn
  | .heimhelferTirol => .geburtstag

def thema : Zeile → Thema
  | .heimhelferTirol => .arbeit

/-- § 5 lit a: am 18. Geburtstag ist das Alter erreicht, am Tag davor nicht. -/
theorem tir_heimhelfer_alter_zeile :
    alter .heimhelferTirol = 18 ∧
    AustrianLawLean.TirSBBG.altersErfuellt .heimhelfer ⟨2008, 6, 1⟩ ⟨2026, 6, 1⟩ = ja ∧
    AustrianLawLean.TirSBBG.altersErfuellt .heimhelfer ⟨2008, 6, 2⟩ ⟨2026, 6, 1⟩ = nein := by decide

end AustrianLawLean.Altersgrenzen.TirSBBG
