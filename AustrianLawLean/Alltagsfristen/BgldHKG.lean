import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldHKG.Ueberpruefung
import AustrianLawLean.BgldHKG.Maengel
import AustrianLawLean.BgldHKG.Registrierung

/-!
# Heizungsüberprüfung im Burgenland für die Übersicht (§§ 25, 27, 32 Bgld. HKG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, erste und wiederkehrende Überprüfung der Heizung und Mangelbehebung (§§ 25, 27, 32 Bgld. HKG) | `bgld_heizung_fristen`, `bgld_heizung_mangel`, `bgld_altanlage_registrierung`

namespace AustrianLawLean.Alltagsfristen.BgldHKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erste Überprüfung nach der Inbetriebnahme (§ 25 Abs 1). -/
  | erstpruefung
  /-- Einfache Überprüfung einer Gasheizung unter 26 kW (§ 27 Abs 1). -/
  | gasEinfach
  /-- Festgestellten Mangel beheben (§ 32 Abs 1 und 2). -/
  | mangel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .erstpruefung => .wochen 4
  | .gasEinfach => .jahre 4
  | .mangel => .wochen 8

def beginn : Zeile → Beginn
  | .erstpruefung => .inbetriebnahmeAnlage
  | .gasEinfach => .letztePruefung
  | .mangel => .eintrittEreignis

def frei : Zeile → Frei
  | .erstpruefung => .offen
  | .gasEinfach => .offen
  | .mangel => .offen

/-- Vier Wochen: am 28. Tag rechtzeitig, am 29. nicht. Vier Jahre nur unter 26 kW, ab 26 kW sind es zwei. -/
theorem bgld_heizung_fristen :
    dauer .erstpruefung = .wochen 4 ∧ dauer .gasEinfach = .jahre 4 ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = .ja ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = .nein ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.einfachIntervall .gasfeuerung 25999 ⟨2027, 1, 1⟩ = .jahre 4 ∧
    AustrianLawLean.BgldHKG.Ueberpruefung.einfachIntervall .gasfeuerung 26000 ⟨2027, 1, 1⟩ = .jahre 2 := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Acht Wochen ab der Feststellung am 4. Jänner 2027 enden am 1. März. -/
theorem bgld_heizung_mangel :
    dauer .mangel = .wochen 8 ∧
    AustrianLawLean.BgldHKG.Maengel.sanierungsfrist .emissionen 20000 false ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ := by
  decide +kernel

/-- § 45 Abs 4: bestehende Anlagen bis 5 MW bis 31. Dezember 2028, über 5 MW bis 31. Dezember 2023. -/
theorem bgld_altanlage_registrierung :
    AustrianLawLean.BgldHKG.Registrierung.bestehendeRechtzeitig false 2000 ⟨2028, 12, 31⟩ = some .ja ∧
    AustrianLawLean.BgldHKG.Registrierung.bestehendeRechtzeitig false 5000 ⟨2028, 12, 31⟩ = some .ja ∧
    AustrianLawLean.BgldHKG.Registrierung.bestehendeRechtzeitig false 5001 ⟨2023, 12, 31⟩ = some .ja ∧
    AustrianLawLean.BgldHKG.Registrierung.bestehend ⟨2018, 12, 19⟩ = true ∧
    AustrianLawLean.BgldHKG.Registrierung.bestehend ⟨2018, 12, 20⟩ = false := by decide +kernel

end AustrianLawLean.Alltagsfristen.BgldHKG
