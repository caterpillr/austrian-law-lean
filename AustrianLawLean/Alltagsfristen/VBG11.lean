import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Vergleichsstichtag

/-!
# Fristen aus dem VBG §§ 90 bis 94e für die Übersicht (§ 94b Abs 7)

Die Zeile der Fristen-Seite: weitere Zeiten nach der Aufforderung zur Neufestsetzung der besoldungsrechtlichen Stellung geltend machen
(`VBG.Vergleichsstichtag.zeitenBeruecksichtigbar`). Ob das Ende am Wochenende oder Feiertag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: weitere Zeiten zur Neufestsetzung geltend machen (§ 94b Abs 7 VBG) | `vbg_lalt_zeiten_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.VBG11

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.VBG.Vergleichsstichtag (zeitenBeruecksichtigbar)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weitere Zeiten geltend machen und nachweisen (§ 94b Abs 7). -/
  | vbgNeufestsetzungZeiten
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vbgNeufestsetzungZeiten => .monate 6

def beginn : Zeile → Beginn
  | .vbgNeufestsetzungZeiten => .zustellungMitteilung

def frei : Zeile → Frei
  | .vbgNeufestsetzungZeiten => .offen

/-- Mitteilung am 10. Jänner 2027: bis 10. Juli (Samstag) rechtzeitig, bis 12. Juli offen, danach zu spät. -/
theorem vbg_lalt_zeiten_sechs_monate :
    dauer .vbgNeufestsetzungZeiten = .monate 6 ∧ zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ none false = ja ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 12⟩ none false = offen ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ none false = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VBG11
