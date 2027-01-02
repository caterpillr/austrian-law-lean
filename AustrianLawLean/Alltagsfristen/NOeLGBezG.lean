import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeLGBezG.Bezug

/-!
# Bezugsfortzahlung für Bürgermeister in Niederösterreich für die Übersicht (§§ 6, 17 Abs 3 NÖ LBG 1997)

Die Zeile zum Antrag auf Bezugsfortzahlung. Die drei Monate stehen nicht im Gesetz; das LVwG nennt sie (`NOeLGBezG.Bezug`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Bezugsfortzahlung für Bürgermeister beantragen (§§ 6, 17 NÖ LBG 1997) | `noe_buergermeister_fortzahlung_drei_monate`

namespace AustrianLawLean.Alltagsfristen.NOeLGBezG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Bezugsfortzahlung (nach der Rechtsprechung des LVwG). -/
  | fortzahlungBeantragen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fortzahlungBeantragen => .monate 3

def beginn : Zeile → Beginn
  | .fortzahlungBeantragen => .ausscheiden

def frei : Zeile → Frei
  | .fortzahlungBeantragen => .offen

open AustrianLawLean.NOeLGBezG.Bezug in
/-- Ende der Funktion am 31. März 2027: Antrag am 30. Juni rechtzeitig, am 1. Juli nicht mehr. -/
theorem noe_buergermeister_fortzahlung_drei_monate :
    dauer .fortzahlungBeantragen = .monate 3 ∧
    noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = .ja ∧
    noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.NOeLGBezG
