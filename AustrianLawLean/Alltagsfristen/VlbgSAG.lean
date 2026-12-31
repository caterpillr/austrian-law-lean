import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VlbgSAG.Verfahren

/-!
# Vorarlberg: Einwendungen zum veröffentlichten Plan (§ 43 Abs 4 Servituten-Ablösungsgesetz)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vorarlberg: Einwendungen zum veröffentlichten Plan (§ 43 Abs 4 Servituten-Ablösungsgesetz) | `vlbg_einwendung_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.VlbgSAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einwendungen während der Veröffentlichung des Planes. -/
  | einwendung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einwendung => .tage 14

def beginn : Zeile → Beginn
  | .einwendung => .eintrittEreignis

def frei : Zeile → Frei
  | .einwendung => .offen

/-- Beginn am 2. März 2026: eine Einwendung am 16. März fällt in die Veröffentlichung, eine am 17. März nicht. -/
theorem vlbg_einwendung_uebersicht :
    dauer .einwendung = .tage 14 ∧
    AustrianLawLean.VlbgSAG.Verfahren.einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some ja ∧
    AustrianLawLean.VlbgSAG.Verfahren.einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VlbgSAG
