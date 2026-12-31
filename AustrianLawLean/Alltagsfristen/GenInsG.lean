import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GenInsG.Beitraege

/-!
# Genossenschaftsinsolvenz: Erinnerung gegen die Beitragsberechnung für die Fristen-Seite (§ 6 Abs 1 GenInsG)

Eine Zeile der Fristen-Seite.

## Geltungsbeginn

§ 6 gilt in der gelesenen Fassung seit 1. August 2010; die Zeile gibt den Stand vom 30. Dezember 2026 wieder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Erinnerung gegen die Beitragsberechnung (§ 6 GenInsG) | `geninsg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.GenInsG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erinnerung gegen die Beitragsberechnung (§ 6 Abs 1). -/
  | erinnerungBeitragsberechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .erinnerungBeitragsberechnung => .tage 14

def beginn : Zeile → Beginn
  | .erinnerungBeitragsberechnung => .bekanntgabe

def frei : Zeile → Frei
  | .erinnerungBeitragsberechnung => .offen

/-- Bekanntmachung am 1. März 2027: am 15. März rechtzeitig, am 16. März nicht mehr. -/
theorem geninsg_fristen_uebersicht :
    dauer .erinnerungBeitragsberechnung = .tage 14 ∧
    AustrianLawLean.GenInsG.Beitraege.erinnerungRechtzeitig Regel.zivilrecht ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.GenInsG.Beitraege.erinnerungRechtzeitig Regel.zivilrecht ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GenInsG
