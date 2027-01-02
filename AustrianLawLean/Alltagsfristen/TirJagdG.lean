import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirJagdG.Versteigerung

/-!
# Fristen der Tiroler Jagdgenossenschaft (§§ 14 und 26 TJG 2004) für die Übersicht

## Geltungsbeginn

§ 14 seit 31. März 2017, § 26 seit 1. April 2022.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Aufsichtsantrag und Einspruch gegen die Abrechnung (§§ 14, 26 TJG 2004) | `tirjagdg_fristen_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.TirJagdG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Aufhebung eines Beschlusses oder einer Wahl (§ 14 Abs 1). -/
  | aufsichtsantrag
  /-- Einspruch gegen die Abrechnung (§ 26 Abs 3). -/
  | abrechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aufsichtsantrag => .wochen 2
  | .abrechnung => .wochen 2

def beginn : Zeile → Beginn
  | .aufsichtsantrag => .beschlussOderEinbeziehung
  | .abrechnung => .anschlag

def frei : Zeile → Frei
  | .aufsichtsantrag => .offen
  | .abrechnung => .offen

/-- Beide Fristen am Modell: ein rechtzeitiger Tag und der erste sicher verspätete. -/
theorem tirjagdg_fristen_uebersicht :
    dauer .aufsichtsantrag = .wochen 2 ∧ dauer .abrechnung = .wochen 2 ∧
    AustrianLawLean.TirJagdG.Versteigerung.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    AustrianLawLean.TirJagdG.Versteigerung.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    AustrianLawLean.TirJagdG.Versteigerung.einspruchInFrist ⟨2027, 4, 6⟩ ⟨2027, 4, 19⟩ = some .ja ∧
    AustrianLawLean.TirJagdG.Versteigerung.einspruchInFrist ⟨2027, 4, 6⟩ ⟨2027, 4, 21⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirJagdG
