import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.Faelligkeit

/-!
# Fristen aus dem GSVG für die Übersicht (§ 35)

Zeilen der Fristen-Seite zu den Beiträgen der Selbständigen. Die Grenzen stammen aus `GSVG.Faelligkeit.verzugsfolgenlos` und
`GSVG.Faelligkeit.zuschlagPflicht`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verzugszinsen und Beitragszuschlag der Selbständigen (§ 35 GSVG) | `gsvg_zahlen_fuenfzehn_tage`, `gsvg_melden_acht_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zahlung ohne Verzugszinsen (§ 35 Abs 5). -/
  | gsvgOhneZinsen
  /-- Meldung gegen den Beitragszuschlag (§ 35 Abs 6). -/
  | gsvgZuschlag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgOhneZinsen => .tage 15
  | .gsvgZuschlag => .wochen 8

def beginn : Zeile → Beginn
  | .gsvgOhneZinsen => .faelligkeit
  | .gsvgZuschlag => .eintrittEreignis

def frei : Zeile → Frei
  | .gsvgOhneZinsen => .offen
  | .gsvgZuschlag => .offen

/-- Fünfzehn Tage ab Fälligkeit und drei Tage Nachfrist: am 18. Juni folgenlos, am 19. nicht. -/
theorem gsvg_zahlen_fuenfzehn_tage :
    dauer .gsvgOhneZinsen = .tage 15 ∧
    AustrianLawLean.GSVG.Faelligkeit.verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 18⟩ = .ja ∧
    AustrianLawLean.GSVG.Faelligkeit.verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 19⟩ = .nein := by decide +kernel

/-- Acht Wochen ab Ausstellung des Steuerbescheids: am letzten Tag rechtzeitig, ohne Meldung fällt der Zuschlag an. -/
theorem gsvg_melden_acht_wochen :
    dauer .gsvgZuschlag = .wochen 8 ∧
    AustrianLawLean.GSVG.Faelligkeit.zuschlagPflicht true false ⟨2027, 3, 1⟩ (some ⟨2027, 4, 26⟩) = .nein ∧
    AustrianLawLean.GSVG.Faelligkeit.zuschlagPflicht true false ⟨2027, 3, 1⟩ none = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG2
