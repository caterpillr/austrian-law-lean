import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.LehrpersonenKuendigung

/-!
# Frist für das Studium von Vertragslehrpersonen des Bundes (§ 48 Abs 1 VBG)

Die Zeile der Fristen-Seite `site/beitraege/fristen/VBG-6.md`, gebunden an `VBG.LehrpersonenKuendigung.fristende` und
`kuendigungsgrundStudium`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Studium der Vertragslehrpersonen des Bundes (§ 48 Abs 1 VBG) | `vbg_studium_acht_jahre`

namespace AustrianLawLean.Alltagsfristen.VBG6

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vorgeschriebenes Studium abschließen (§ 48 Abs 1). -/
  | vbgStudiumAbschliessen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vbgStudiumAbschliessen => .jahre 8

def beginn : Zeile → Beginn
  | .vbgStudiumAbschliessen => .eintrittEreignis

def frei : Zeile → Frei
  | .vbgStudiumAbschliessen => .keine

/-- Acht Jahre ab der ersten Anstellung: am letzten Tag ist noch kein Grund gegeben, am Tag danach schon. -/
theorem vbg_studium_acht_jahre :
    dauer .vbgStudiumAbschliessen = .jahre 8 ∧
    VBG.LehrpersonenKuendigung.fristende ⟨2019, 9, 1⟩ 0 0 = ⟨2027, 9, 1⟩ ∧
    VBG.LehrpersonenKuendigung.kuendigungsgrundStudium true .masterAllgemein false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    VBG.LehrpersonenKuendigung.kuendigungsgrundStudium true .masterAllgemein false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VBG6
