import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.VerwaltungFunktionen

/-!
# Frist für die Annahme eines angebotenen Arbeitsplatzes (§ 70 Abs 3 VBG)

Die Zeile der Fristen-Seite `site/beitraege/fristen/VBG-9.md`, gebunden an `VBG.VerwaltungFunktionen.kuendigungslage`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Annahme eines angebotenen Arbeitsplatzes vor der Bedarfskündigung (§ 70 Abs 3 VBG) | `vbg_angebot_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.VBG9

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Angebotenen Arbeitsplatz annehmen (§ 70 Abs 3). -/
  | vbgAngebotAnnehmen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vbgAngebotAnnehmen => .wochen 2

def beginn : Zeile → Beginn
  | .vbgAngebotAnnehmen => .zustellung

def frei : Zeile → Frei
  | .vbgAngebotAnnehmen => .ohneHeiligabend

/-- Zwei Wochen ab Zustellung: am vierzehnten Tag angenommen ist die Kündigung unzulässig, am fünfzehnten nicht. -/
theorem vbg_angebot_zwei_wochen :
    dauer .vbgAngebotAnnehmen = .wochen 2 ∧
    VBG.VerwaltungFunktionen.kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 3, 20⟩ = .unzulaessig ∧
    VBG.VerwaltungFunktionen.kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) ⟨2027, 3, 20⟩ = .inAussichtGenommen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VBG9
