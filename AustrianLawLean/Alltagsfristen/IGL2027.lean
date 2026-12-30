import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.IGL2027.Grenzwerte
import AustrianLawLean.IGL2027.Messstellen
import AustrianLawLean.IGL2027.Plaene
import AustrianLawLean.IGL2027.Rechtsschutz

/-!
# Fristen aus dem Immissionsschutzgesetz – Luft 2027 für die Übersicht (§§ 12, 21, 37 und 43)

Die Zeilen der Fristen-Seite: die Stellungnahme zum Entwurf eines Luftqualitätsplans oder eines Aktionsplans, der Antrag auf Überprüfung und das Vorbringen der Grundeigentümer zu einer Messstelle. Die Fristen beginnen mit der
Veröffentlichung im Internet, die letzte mit der Aufforderung. Ob ihr Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Stellungnahmen, Überprüfungsantrag und Messstellen-Vorbringen (§§ 12, 21, 37 und 43 IG-L 2027) | `igl27_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.IGL2027

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Stellungnahme zum Planentwurf (§ 21 Abs 3). -/
  | stellungnahmePlanentwurf
  /-- Antrag auf Überprüfung des Plans (§ 43 Abs 1 Z 2). -/
  | ueberpruefungPlan
  /-- Stellungnahme zum Entwurf eines Aktionsplans (§ 37 Abs 7). -/
  | stellungnahmeAktionsplan
  /-- Vorbringen, Beweise und Anträge zu einer Messstelle auf eigenem Grund (§ 12 Abs 1). -/
  | vorbringenMessstelle
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .stellungnahmePlanentwurf => .wochen 6
  | .ueberpruefungPlan => .wochen 8
  | .stellungnahmeAktionsplan => .wochen 6
  | .vorbringenMessstelle => .wochen 4

def beginn : Zeile → Beginn
  | .stellungnahmePlanentwurf => .bekanntgabe
  | .ueberpruefungPlan => .bekanntgabe
  | .stellungnahmeAktionsplan => .bekanntgabe
  | .vorbringenMessstelle => .zustellung

def frei : Zeile → Frei
  | .stellungnahmePlanentwurf => .offen
  | .ueberpruefungPlan => .offen
  | .stellungnahmeAktionsplan => .offen
  | .vorbringenMessstelle => .offen

/-- Sechs, acht, sechs und vier Wochen, gerechnet in den Modulen. -/
theorem igl27_fristen_uebersicht :
    dauer .stellungnahmePlanentwurf = .wochen 6 ∧ dauer .ueberpruefungPlan = .wochen 8 ∧
    dauer .stellungnahmeAktionsplan = .wochen 6 ∧ dauer .vorbringenMessstelle = .wochen 4 ∧
    AustrianLawLean.IGL2027.Plaene.stellungnahmeEnde ⟨2029, 3, 1⟩ false = some (.am (Datum.toTag ⟨2029, 4, 12⟩)) ∧
    AustrianLawLean.IGL2027.Rechtsschutz.ueberpruefungsfristEnde ⟨2029, 3, 1⟩ = .am (Datum.toTag ⟨2029, 4, 26⟩) ∧
    AustrianLawLean.IGL2027.Grenzwerte.aktionsplanStellungnahmeEnde ⟨2029, 3, 1⟩ = .am (Datum.toTag ⟨2029, 4, 12⟩) ∧
    AustrianLawLean.IGL2027.Messstellen.vorbringenFristEnde ⟨2029, 3, 1⟩ 0 = .am (Datum.toTag ⟨2029, 3, 29⟩) := by decide +kernel

end AustrianLawLean.Alltagsfristen.IGL2027
