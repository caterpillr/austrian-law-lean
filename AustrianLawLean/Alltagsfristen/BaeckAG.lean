import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BaeckAG.Verwaltung

/-!
# Persönlicher Feiertag in Bäckereien für die Übersicht (§ 14a BäckAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bäckerei, selbst gewählten Urlaubstag drei Monate vorher bekannt geben (§ 14a BäckAG) | `baeck_urlaubstag_frist`

namespace AustrianLawLean.Alltagsfristen.BaeckAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bekanntgabe des selbst gewählten Urlaubstags (§ 14a Abs 1). -/
  | urlaubstag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urlaubstag => .monate 3

def beginn : Zeile → Beginn
  | .urlaubstag => .eintrittEreignis

def frei : Zeile → Frei
  | .urlaubstag => .offen

/-- Urlaubstag 10. 3. 2027: am 9. 12. 2026 bekannt gegeben ist rechtzeitig, am 11. 12. nicht. -/
theorem baeck_urlaubstag_frist :
    dauer .urlaubstag = .monate 3 ∧
    AustrianLawLean.BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 9⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    AustrianLawLean.BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 11⟩ ⟨2027, 3, 10⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BaeckAG
