import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.PvErwerbsunfaehigkeit
import AustrianLawLean.GSVG.PvHinterbliebene

/-!
# Fristen aus dem GSVG für die Übersicht (§§ 133b und 136)

Zeilen der Fristen-Seite zur Weitergewährung befristeter Pensionen. Dauer und Beginn stammen aus `GSVG.PvErwerbsunfaehigkeit`
und `GSVG.PvHinterbliebene`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weitergewährung befristeter GSVG-Pensionen (§§ 133b, 136 GSVG) | `gsvg6_fristen_weitergewaehrung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG6

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weitergewährung der befristeten Erwerbsunfähigkeitspension beantragen (§ 133b Abs 1). -/
  | gsvgErwerbsunfaehigkeitWeitergewaehren
  /-- Weitergewährung der befristeten Witwenpension beantragen (§ 136 Abs 2). -/
  | gsvgWitwenpensionWeitergewaehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgErwerbsunfaehigkeitWeitergewaehren => .monate 3
  | .gsvgWitwenpensionWeitergewaehren => .monate 3

def beginn : Zeile → Beginn
  | .gsvgErwerbsunfaehigkeitWeitergewaehren => .wegfallBefristetePension
  | .gsvgWitwenpensionWeitergewaehren => .wegfallBefristetePension

def frei : Zeile → Frei
  | .gsvgErwerbsunfaehigkeitWeitergewaehren => .offen
  | .gsvgWitwenpensionWeitergewaehren => .offen

open AustrianLawLean.GSVG AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- Die beiden Fristen am letzten Tag und danach. -/
theorem gsvg6_fristen_weitergewaehrung :
    PvErwerbsunfaehigkeit.weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 29⟩ ja = ja ∧
    PvErwerbsunfaehigkeit.weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 6, 1⟩ ja = nein ∧
    PvHinterbliebene.weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 31⟩ ja ja = ja ∧
    PvHinterbliebene.weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 11, 3⟩ ja ja = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG6
