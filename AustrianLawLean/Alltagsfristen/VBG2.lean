import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Bezuege

/-!
# Fristen aus dem VBG für die Übersicht (§ 18a Abs 1)

Die Zeile der Fristen-Seite: Verjährung von Ansprüchen auf Leistungen nach dem VBG (`VBG.Bezuege.verjaehrung`). Für
Vertragsbedienstete des Bundes. Fällt das Ende auf einen freien Tag, bleibt bis zum nächsten Werktag offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verjährung von Ansprüchen nach dem VBG (§ 18a Abs 1 VBG) | `vbg_uebersicht_verjaehrung`

namespace AustrianLawLean.Alltagsfristen.VBG2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.VBG.Bezuege (verjaehrung geltendmachungMuster)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ansprüche auf Leistungen nach dem VBG geltend machen (§ 18a Abs 1). -/
  | vertragsbediensteteAnsprueche
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vertragsbediensteteAnsprueche => .jahre 3

def beginn : Zeile → Beginn
  | .vertragsbediensteteAnsprueche => .leistungOderAufwand

def frei : Zeile → Frei
  | .vertragsbediensteteAnsprueche => .offen

/-- Leistung am 10. Februar 2027: nach drei Jahren am 12. Februar 2030 verjährt; der 11. Februar (Montag nach dem
    Sonntag) bleibt offen. -/
theorem vbg_uebersicht_verjaehrung :
    dauer .vertragsbediensteteAnsprueche = .jahre 3 ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 2, 11⟩ } = .offen ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 2, 12⟩ } = .verjaehrt ∧
    verjaehrung geltendmachungMuster = .nichtVerjaehrt := by decide +kernel

end AustrianLawLean.Alltagsfristen.VBG2
