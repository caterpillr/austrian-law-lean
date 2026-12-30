import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.IGL2027.Plaene
import AustrianLawLean.IGL2027.Rechtsschutz

/-!
# Fristen aus dem Immissionsschutzgesetz – Luft 2027 für die Übersicht (§§ 21 und 43)

Die beiden Zeilen der Fristen-Seite: die Stellungnahme zum Entwurf eines Luftqualitätsplans und der Antrag auf seine Überprüfung. Die Fristen beginnen mit der
Veröffentlichung im Internet. Ob ihr Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Stellungnahme und Überprüfungsantrag zum Luftqualitätsplan (§§ 21 und 43 IG-L 2027) | `igl27_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.IGL2027

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Stellungnahme zum Planentwurf (§ 21 Abs 3). -/
  | stellungnahmePlanentwurf
  /-- Antrag auf Überprüfung des Plans (§ 43 Abs 1 Z 2). -/
  | ueberpruefungPlan
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .stellungnahmePlanentwurf => .wochen 6
  | .ueberpruefungPlan => .wochen 8

def beginn : Zeile → Beginn
  | .stellungnahmePlanentwurf => .bekanntgabe
  | .ueberpruefungPlan => .bekanntgabe

def frei : Zeile → Frei
  | .stellungnahmePlanentwurf => .offen
  | .ueberpruefungPlan => .offen

/-- Sechs und acht Wochen ab der Veröffentlichung, gerechnet in den Modulen. -/
theorem igl27_fristen_uebersicht :
    dauer .stellungnahmePlanentwurf = .wochen 6 ∧ dauer .ueberpruefungPlan = .wochen 8 ∧
    AustrianLawLean.IGL2027.Plaene.stellungnahmeEnde ⟨2029, 3, 1⟩ false = some (.am (Datum.toTag ⟨2029, 4, 12⟩)) ∧
    AustrianLawLean.IGL2027.Rechtsschutz.ueberpruefungsfristEnde ⟨2029, 3, 1⟩ = .am (Datum.toTag ⟨2029, 4, 26⟩) := by decide +kernel

end AustrianLawLean.Alltagsfristen.IGL2027
