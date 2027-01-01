import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkEinfG.Elementarholz
import AustrianLawLean.StmkEinfG.Bezuege

/-!
# Fristen des Steiermärkischen Einforstungs-Landesgesetzes 1983 für die Übersicht (§§ 6 und 45)

## Geltungsbeginn

§ 45 gilt seit 22. Jänner 1983, § 6 in der gelesenen Fassung seit 28. August 2008.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Meldung eines Elementarschadens und Nachbezug gesperrter Holzgebühren (§§ 45 und 6 Einforstungs-Landesgesetz) | `stmk_einforstung_fristen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkEinfG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schaden am Heimgut melden (§ 45 Abs 1). -/
  | meldungHeimgut
  /-- Schaden an anderen Bauten melden (§ 45 Abs 1). -/
  | meldungAndere
  /-- Gesperrte Holzgebühr nachbeziehen (§ 6 Abs 4). -/
  | nachbezug
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .meldungHeimgut => .wochen 4
  | .meldungAndere => .wochen 4
  | .nachbezug => .jahre 30

def beginn : Zeile → Beginn
  | .meldungHeimgut => .eintrittEreignis
  | .meldungAndere => .kenntnisEreignis
  | .nachbezug => .einlangenSperre

def frei : Zeile → Frei
  | .meldungHeimgut => .offen
  | .meldungAndere => .offen
  | .nachbezug => .offen

/-- Ereignis und Kenntnis am 1. Juni 2026: die Meldung an beide am 29. Juni ist rechtzeitig, am 30. Juni nicht; der Nachbezug nach einer
Sperre am 2. März 2021 geht bis 2. März 2051. -/
theorem stmk_einforstung_fristen :
    dauer .meldungHeimgut = .wochen 4 ∧ dauer .nachbezug = .jahre 30 ∧
    AustrianLawLean.StmkEinfG.Elementarholz.meldungRechtzeitig .heimgut ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 29⟩) (some ⟨2026, 6, 29⟩) = some .ja ∧
    AustrianLawLean.StmkEinfG.Elementarholz.meldungRechtzeitig .andere ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 9, 30⟩) (some ⟨2026, 9, 30⟩) = some .nein ∧
    AustrianLawLean.StmkEinfG.Bezuege.nachbezugNachSperre ⟨2021, 3, 2⟩ ⟨2051, 3, 2⟩ = some .ja ∧
    AustrianLawLean.StmkEinfG.Bezuege.nachbezugNachSperre ⟨2021, 3, 2⟩ ⟨2051, 3, 3⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkEinfG
