import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldGrStBG.Befreiung

/-!
# Fristen aus dem Burgenländischen Grundsteuerbefreiungsgesetz 1995 für die Übersicht (§ 3 Abs 2)

Zeile der Fristen-Seite zum Antrag auf Grundsteuerbefreiung. Die Grenzen stammen aus `BgldGrStBG.befreitImJahr`. Ob ein
Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Grundsteuerbefreiung im Burgenland | `grundsteuer_antrag_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BgldGrStBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Grundsteuerbefreiung (§ 3 Abs 2). -/
  | grundsteuerAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .grundsteuerAntrag => .monate 6

def beginn : Zeile → Beginn
  | .grundsteuerAntrag => .erlassungBescheid

def frei : Zeile → Frei
  | .grundsteuerAntrag => .offen

/-- Sechs Monate ab Ausstellung des Bescheids am 13. März 2025: rechtzeitig gilt die Befreiung schon 2025, am 16. September erst
    ab 2026. -/
theorem grundsteuer_antrag_sechs_monate :
    dauer .grundsteuerAntrag = .monate 6 ∧
    AustrianLawLean.BgldGrStBG.befreitImJahr AustrianLawLean.BgldGrStBG.beispielAntrag 2025 = .ja ∧
    AustrianLawLean.BgldGrStBG.befreitImJahr AustrianLawLean.BgldGrStBG.beispielSpaet 2025 = .nein ∧
    AustrianLawLean.BgldGrStBG.befreitImJahr AustrianLawLean.BgldGrStBG.beispielSpaet 2026 = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.BgldGrStBG
