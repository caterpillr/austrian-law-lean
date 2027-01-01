import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.PvErwerbsunfaehigkeit
import AustrianLawLean.BSVG.PvHinterbliebene

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 124b und 127)

Zeilen der Fristen-Seite zur Weitergewährung befristeter Pensionen. Dauer und Beginn stammen aus
`BSVG.PvErwerbsunfaehigkeit` und `BSVG.PvHinterbliebene`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weitergewährung befristeter BSVG-Pensionen (§§ 124b, 127 BSVG) | `bsvg6_fristen_weitergewaehrung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG6

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weitergewährung der befristeten Erwerbsunfähigkeitspension beantragen (§ 124b Abs 1). -/
  | bsvgErwerbsunfaehigkeitWeitergewaehren
  /-- Weitergewährung der befristeten Witwenpension beantragen (§ 127 Abs 2). -/
  | bsvgWitwenpensionWeitergewaehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgErwerbsunfaehigkeitWeitergewaehren => .monate 3
  | .bsvgWitwenpensionWeitergewaehren => .monate 3

def beginn : Zeile → Beginn
  | .bsvgErwerbsunfaehigkeitWeitergewaehren => .wegfallBefristetePension
  | .bsvgWitwenpensionWeitergewaehren => .wegfallBefristetePension

def frei : Zeile → Frei
  | .bsvgErwerbsunfaehigkeitWeitergewaehren => .offen
  | .bsvgWitwenpensionWeitergewaehren => .offen

open AustrianLawLean.BSVG AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- Die beiden Fristen am letzten Tag und danach. -/
theorem bsvg6_fristen_weitergewaehrung :
    PvErwerbsunfaehigkeit.weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 29⟩ ja = ja ∧
    PvErwerbsunfaehigkeit.weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 6, 1⟩ ja = nein ∧
    PvHinterbliebene.weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 31⟩ ja ja = ja ∧
    PvHinterbliebene.weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 11, 3⟩ ja ja = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG6
