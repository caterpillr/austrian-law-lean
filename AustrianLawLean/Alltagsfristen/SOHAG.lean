import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SOHAG.Verfahren

/-!
# Antrag auf einen Bescheid über die Sozialhilfe in Oberösterreich für die Übersicht (§ 24 Abs 5, § 27 Abs 4 Oö. SOHAG)

Die Zeile der Fristen-Seite aus `SOHAG.Verfahren`: 14 Tage nach Empfang der Leistung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheid über die Sozialhilfe binnen 14 Tagen (§ 24 Abs 5, § 27 Abs 4 Oö. SOHAG) | `sohag_frist_bescheidantrag`

namespace AustrianLawLean.Alltagsfristen.SOHAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SOHAG.Verfahren

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Antrag auf Feststellungs- oder Neubemessungsbescheid (§ 24 Abs 5, § 27 Abs 4). -/
  | sozialhilfeBescheid
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sozialhilfeBescheid => .tage 14

def beginn : Zeile → Beginn
  | .sozialhilfeBescheid => .eintrittEreignis

def frei : Zeile → Frei
  | .sozialhilfeBescheid => .auchHeiligabend

/-- Empfang am 7. März 2026: Der 21. März ist ein Samstag, die Frist endet am Montag, dem 23. -/
theorem sohag_frist_bescheidantrag :
    dauer .sozialhilfeBescheid = .tage 14 ∧
    bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = ja ∧
    bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ = nein := by decide +kernel

/-- Weitergewährung: bei Antrag am 10. März 2026 und Entscheidung danach steht § 24 Abs 1 Satz 4 einem Beginn am 1. März
entgegen, ab dem 10. März nicht. -/
theorem sohag_weitergewaehrung_antrag :
    weitergewaehrungZulaessig true ja = ja ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = nein ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.SOHAG
