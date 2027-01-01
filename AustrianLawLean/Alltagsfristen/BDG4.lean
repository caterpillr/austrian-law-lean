import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.DisziplinarVerfahren

/-!
# Fristen der Bundesbeamten im Disziplinarverfahren für die Übersicht (§§ 116, 132 BDG)

Die Zeilen der Fristen-Seite: Einspruch gegen eine Disziplinarverfügung (`BDG.DisziplinarVerfahren.einspruchRechtzeitig`) und Wiederaufnahmeantrag
(`BDG.DisziplinarVerfahren.wiederaufnahmeAntragRechtzeitig`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch gegen die Disziplinarverfügung und Wiederaufnahme im Disziplinarverfahren (§§ 116, 132 BDG) | `bdg_frist_einspruch_zwei_wochen`, `bdg_frist_wiederaufnahme_zwei_wochen_zehn_jahre`

namespace AustrianLawLean.Alltagsfristen.BDG4

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einspruch gegen die Disziplinarverfügung (§ 132). -/
  | beamtenDisziplinarEinspruch
  /-- Antrag auf Wiederaufnahme des Disziplinarverfahrens (§ 116 Abs 2). -/
  | beamtenDisziplinarWiederaufnahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamtenDisziplinarEinspruch => .wochen 2
  | .beamtenDisziplinarWiederaufnahme => .wochen 2

def beginn : Zeile → Beginn
  | .beamtenDisziplinarEinspruch => .zustellung
  | .beamtenDisziplinarWiederaufnahme => .kenntnisSachverhalt

def frei : Zeile → Frei
  | .beamtenDisziplinarEinspruch => .auchHeiligabend
  | .beamtenDisziplinarWiederaufnahme => .auchHeiligabend

def zusatz : Zeile → Zusatz
  | .beamtenDisziplinarEinspruch => .keiner
  | .beamtenDisziplinarWiederaufnahme => .hoechstens (.jahre 10)

/-- Zwei Wochen ab Zustellung am Montag, 1. März 2027: Montag, 15. März, rechtzeitig, der Tag danach nicht. -/
theorem bdg_frist_einspruch_zwei_wochen :
    dauer .beamtenDisziplinarEinspruch = .wochen 2 ∧
    AustrianLawLean.BDG.DisziplinarVerfahren.einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧
    AustrianLawLean.BDG.DisziplinarVerfahren.einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = false := by decide +kernel

/-- Zwei Wochen ab Kenntnis, höchstens zehn Jahre nach Erlassung. -/
theorem bdg_frist_wiederaufnahme_zwei_wochen_zehn_jahre :
    dauer .beamtenDisziplinarWiederaufnahme = .wochen 2 ∧ zusatz .beamtenDisziplinarWiederaufnahme = .hoechstens (.jahre 10) ∧
    AustrianLawLean.BDG.DisziplinarVerfahren.wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 1⟩ none none ⟨2026, 12, 4⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.BDG.DisziplinarVerfahren.wiederaufnahmeAntragRechtzeitig ⟨2036, 11, 28⟩ none none ⟨2026, 12, 4⟩ ⟨2036, 12, 5⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BDG4
