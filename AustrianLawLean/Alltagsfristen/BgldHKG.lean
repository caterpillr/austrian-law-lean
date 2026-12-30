import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldHKG.Ueberpruefung

/-!
# Heizungsüberprüfung im Burgenland für die Übersicht (§§ 25, 27 Bgld. HKG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, erste und wiederkehrende Überprüfung der Heizung (§§ 25, 27 Bgld. HKG) | `bgld_heizung_fristen`

namespace AustrianLawLean.Alltagsfristen.BgldHKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erste Überprüfung nach der Inbetriebnahme (§ 25 Abs 1). -/
  | erstpruefung
  /-- Einfache Überprüfung einer Gasheizung unter 26 kW (§ 27 Abs 1). -/
  | gasEinfach
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .erstpruefung => .wochen 4
  | .gasEinfach => .jahre 4

def beginn : Zeile → Beginn
  | .erstpruefung => .inbetriebnahmeAnlage
  | .gasEinfach => .letztePruefung

def frei : Zeile → Frei
  | .erstpruefung => .offen
  | .gasEinfach => .offen

/-- Vier Wochen: am 28. Tag rechtzeitig, am 29. nicht. Vier Jahre nur unter 26 kW, ab 26 kW sind es zwei. -/
theorem bgld_heizung_fristen :
    dauer .erstpruefung = .wochen 4 ∧ dauer .gasEinfach = .jahre 4 ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = .ja ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = .nein ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.einfachIntervall .gasfeuerung 25999 ⟨2027, 1, 1⟩ = .jahre 4 ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.einfachIntervall .gasfeuerung 26000 ⟨2027, 1, 1⟩ = .jahre 2 := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldHKG
