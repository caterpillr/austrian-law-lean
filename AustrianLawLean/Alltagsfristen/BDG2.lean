import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.Verwendung
import AustrianLawLean.BDG.Teilzeit
import AustrianLawLean.BDG.Dienstzeit

/-!
# Fristen der Bundesbeamten für die Übersicht (§§ 38, 49, 50b BDG)

Die Zeilen der Fristen-Seite: Meldung nicht angeordneter Mehrdienstleistungen (`BDG.Dienstzeit.meldefristEnde`), Einwendungen gegen eine Versetzung (`BDG.Verwendung.einwendungsfolge`) und der Antrag auf Herabsetzung der
Wochendienstzeit zur Kinderbetreuung (`BDG.Teilzeit.antragRechtzeitig`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einwendungen gegen Versetzung und Antrag auf Herabsetzung der Wochendienstzeit (§§ 38, 49, 50b BDG) | `bdg_frist_mehrdienstmeldung_eine_woche`, `bdg_frist_einwendung_zwei_wochen`, `bdg_frist_kinderherabsetzung_zwei_monate`

namespace AustrianLawLean.Alltagsfristen.BDG2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einwendungen gegen die in Aussicht genommene Versetzung (§ 38 Abs 6). -/
  | beamtenVersetzungEinwendung
  /-- Antrag auf Herabsetzung der Wochendienstzeit zur Kinderbetreuung (§ 50b Abs 4). -/
  | beamtenKinderherabsetzung
  /-- Meldung einer nicht angeordneten Mehrdienstleistung (§ 49 Abs 1 Z 4). -/
  | beamtenMehrdienstMeldung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamtenVersetzungEinwendung => .wochen 2
  | .beamtenKinderherabsetzung => .monate 2
  | .beamtenMehrdienstMeldung => .wochen 1

def beginn : Zeile → Beginn
  | .beamtenVersetzungEinwendung => .zustellung
  | .beamtenKinderherabsetzung => .rueckwaertsGewollterBeginn
  | .beamtenMehrdienstMeldung => .leistungOderAufwand

def frei : Zeile → Frei
  | .beamtenVersetzungEinwendung => .auchHeiligabend
  | .beamtenKinderherabsetzung | .beamtenMehrdienstMeldung => .offen

/-- Zwei Wochen ab Zustellung; ein Ende am Samstag, 12. Dezember 2026, rückt auf Montag, den 14. Dezember. -/
theorem bdg_frist_einwendung_zwei_wochen :
    dauer .beamtenVersetzungEinwendung = .wochen 2 ∧
    AustrianLawLean.BDG.Verwendung.einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 14⟩) = .rechtzeitigEingewendet ∧
    AustrianLawLean.BDG.Verwendung.einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 15⟩) = .zustimmungFingiert := by decide +kernel

/-- Spätestens zwei Monate vor dem gewollten Beginn. -/
theorem bdg_frist_kinderherabsetzung_zwei_monate :
    dauer .beamtenKinderherabsetzung = .monate 2 ∧
    AustrianLawLean.BDG.Teilzeit.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    AustrianLawLean.BDG.Teilzeit.antragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 5, 1⟩ = false := by decide +kernel

/-- Eine Woche nach der Erbringung, verlängert um die Tage einer unverschuldeten Verhinderung. -/
theorem bdg_frist_mehrdienstmeldung_eine_woche :
    dauer .beamtenMehrdienstMeldung = .wochen 1 ∧
    AustrianLawLean.BDG.Dienstzeit.meldefristEnde ⟨2027, 3, 1⟩ 0 = ⟨2027, 3, 8⟩ ∧
    AustrianLawLean.BDG.Dienstzeit.meldefristEnde ⟨2027, 3, 1⟩ 2 = ⟨2027, 3, 10⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BDG2
