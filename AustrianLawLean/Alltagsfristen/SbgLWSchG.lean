import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgLWSchG.Schulverhaeltnis

/-!
# Landwirtschaftliche Schulen in Salzburg für die Übersicht

Die Zeilen der Fristen-Seite zu Beschwerde und Widerspruch gegen Entscheidungen der landwirtschaftlichen Schule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburg, Beschwerde und Widerspruch an landwirtschaftlichen Schulen | `sbg_lwschule_beschwerde`, `sbg_lwschule_widerspruch`

namespace AustrianLawLean.Alltagsfristen.SbgLWSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschwerde gegen einen Bescheid. -/
  | beschwerde
  /-- Widerspruch gegen eine Entscheidung. -/
  | widerspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beschwerde => .wochen 2
  | .widerspruch => .tage 5

def beginn : Zeile → Beginn
  | .beschwerde => .zustellung
  | .widerspruch => .zustellungOderVerkuendung

def frei : Zeile → Frei
  | .beschwerde => .auchHeiligabend
  | .widerspruch => .offen

open AustrianLawLean.SbgLWSchG.Schulverhaeltnis in
/-- Zustellung am 8. Juni 2026: ein Fall innerhalb, einer außerhalb. -/
theorem sbg_lwschule_beschwerde :
    dauer .beschwerde = .wochen 2 ∧
    beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 22⟩ = some .ja ∧
    beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 23⟩ = some .nein := by decide +kernel

open AustrianLawLean.SbgLWSchG.Schulverhaeltnis in
/-- Zustellung am 8. Juni 2026: ein Fall innerhalb, einer außerhalb. -/
theorem sbg_lwschule_widerspruch :
    dauer .widerspruch = .tage 5 ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ .papier = some .ja ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ .papier = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgLWSchG
