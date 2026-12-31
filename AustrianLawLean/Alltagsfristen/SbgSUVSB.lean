import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgSUVSB.Sonderbedarfe

/-!
# Fristen der Salzburger Sonderbedarfe-Verordnung für die Übersicht (§§ 3, 4 Abs 2)

Die Geburtsleistung und die Schulmittel für Bezieherinnen und Bezieher von Sozialunterstützung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Geburtsleistung und Schulmittel in Salzburg (§§ 3, 4 Abs 2 Sonderbedarfe-Verordnung) | `sbgsuv_fristen_geburt`, `sbgsuv_fristen_schulmittel`

namespace AustrianLawLean.Alltagsfristen.SbgSUVSB

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieser Verordnung. -/
inductive Zeile where
  /-- § 3 Satz 2: Ansuchen um die Geburtsleistung im Entbindungsmonat und im Folgemonat. -/
  | geburt
  /-- § 4 Abs 2 Satz 2: Ansuchen um Schulmittel vom 1. Juli bis 31. Oktober. -/
  | schulmittel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .geburt => .monate 2
  | .schulmittel => .monate 4

def beginn : Zeile → Beginn
  | .geburt => .entbindung
  | .schulmittel => .eintrittEreignis

def frei : Zeile → Frei
  | .geburt | .schulmittel => .offen

/-- Geburt am 15. April 2026: bis 31. Mai rechtzeitig (ein Sonntag, daher am Montag offen), am 2. Juni zu spät. -/
theorem sbgsuv_fristen_geburt :
    dauer .geburt = .monate 2 ∧
    AustrianLawLean.SbgSUVSB.geburtAntragFrist ⟨2026, 4, 15⟩ ⟨2026, 5, 31⟩ = some .ja ∧
    AustrianLawLean.SbgSUVSB.geburtAntragFrist ⟨2026, 4, 15⟩ ⟨2026, 6, 2⟩ = some .nein := by
  decide +kernel

/-- Schulmittel 2026: vor dem 1. Juli nicht, am 31. Oktober rechtzeitig, am 3. November zu spät. -/
theorem sbgsuv_fristen_schulmittel :
    dauer .schulmittel = .monate 4 ∧
    AustrianLawLean.SbgSUVSB.schulmittelAntragszeit ⟨2026, 6, 30⟩ = .nein ∧
    AustrianLawLean.SbgSUVSB.schulmittelAntragszeit ⟨2026, 10, 31⟩ = .ja ∧
    AustrianLawLean.SbgSUVSB.schulmittelAntragszeit ⟨2026, 11, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgSUVSB
