import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BaeckAG.Verwaltung

/-!
# Persönlicher Feiertag für die Übersicht (§ 7a ARG, für Bäckereien § 14a BäckAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: selbst gewählten Urlaubstag drei Monate vorher bekannt geben (§ 7a ARG, § 14a BäckAG) | `arg_urlaubstag_frist`

namespace AustrianLawLean.Alltagsfristen.ARG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bekanntgabe des selbst gewählten Urlaubstags (§ 7a Abs 1 ARG, § 14a Abs 1 BäckAG). -/
  | urlaubstag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urlaubstag => .monate 3

def beginn : Zeile → Beginn
  | .urlaubstag => .eintrittEreignis

def frei : Zeile → Frei
  | .urlaubstag => .offen

/-- Urlaubstag 10. 3. 2027: am 10. 12. 2026 bekannt gegeben ist rechtzeitig, am 11. 12. nicht, nach beiden Gesetzen. -/
theorem arg_urlaubstag_frist :
    dauer .urlaubstag = .monate 3 ∧
    AustrianLawLean.FeiertagsruheG.Feiertage.bekanntgabe ⟨2027, 3, 10⟩ true ⟨2026, 12, 10⟩ = some .ja ∧
    AustrianLawLean.FeiertagsruheG.Feiertage.bekanntgabe ⟨2027, 3, 10⟩ true ⟨2026, 12, 11⟩ = some .nein ∧
    AustrianLawLean.BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    AustrianLawLean.BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 11⟩ ⟨2027, 3, 10⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ARG
