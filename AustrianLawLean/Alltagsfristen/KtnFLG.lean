import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnFLG.Fristen

/-!
# K-FLG: Fristen im Zusammenlegungsverfahren für die Fristen-Seite (§ 17 Abs 5, § 116 Abs 2)

Zwei Zeilen der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Kostenbeitrag bestreiten und Entschädigung beantragen (§§ 116, 17 K-FLG) | `ktnflg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.KtnFLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Streit über den Kostenbeitrag (§ 116 Abs 2). -/
  | kostenbeitragStreit
  /-- Antrag auf Entschädigung (§ 17 Abs 5). -/
  | entschaedigungBeantragen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kostenbeitragStreit => .wochen 2
  | .entschaedigungBeantragen => .monate 2

def beginn : Zeile → Beginn
  | .kostenbeitragStreit => .zustellung
  | .entschaedigungBeantragen => .eintrittEreignis

def frei : Zeile → Frei
  | .kostenbeitragStreit => .offen
  | .entschaedigungBeantragen => .offen

/-- Beide Fristen am Modell: letzter Tag ja, Tag danach nein. -/
theorem ktnflg_fristen_uebersicht :
    dauer .kostenbeitragStreit = .wochen 2 ∧ dauer .entschaedigungBeantragen = .monate 2 ∧
    AustrianLawLean.KtnFLG.Fristen.zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ false = .ja ∧
    AustrianLawLean.KtnFLG.Fristen.zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ false = .nein ∧
    AustrianLawLean.KtnFLG.Fristen.antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 16⟩ = .ja ∧
    AustrianLawLean.KtnFLG.Fristen.antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 17⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnFLG
