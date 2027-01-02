import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirLWSchG.Schulverhaeltnis

/-!
# Landwirtschaftliche Schulen in Tirol für die Übersicht

Die Zeilen der Fristen-Seite zu Beschwerde und Widerspruch gegen Entscheidungen der landwirtschaftlichen Schule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Tirol, Beschwerde und Widerspruch an landwirtschaftlichen Schulen | `tir_lwschule_beschwerde`, `tir_lwschule_widerspruch`

namespace AustrianLawLean.Alltagsfristen.TirLWSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschwerde gegen einen Bescheid. -/
  | beschwerde
  /-- Widerspruch gegen eine Entscheidung. -/
  | widerspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beschwerde => .tage 5
  | .widerspruch => .tage 5

def beginn : Zeile → Beginn
  | .beschwerde => .zustellung
  | .widerspruch => .zustellungOderVerkuendung

def frei : Zeile → Frei
  | .beschwerde => .auchHeiligabend
  | .widerspruch => .offen

open AustrianLawLean.TirLWSchG.Schulverhaeltnis in
/-- Zustellung am 8. Juni 2026: ein Fall innerhalb, einer außerhalb. -/
theorem tir_lwschule_beschwerde :
    dauer .beschwerde = .tage 5 ∧
    beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ = some .ja ∧
    beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel

open AustrianLawLean.TirLWSchG.Schulverhaeltnis in
/-- Zustellung am 8. Juni 2026: ein Fall innerhalb, einer außerhalb. -/
theorem tir_lwschule_widerspruch :
    dauer .widerspruch = .tage 5 ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .schriftlich = some .ja ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .email = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.TirLWSchG
