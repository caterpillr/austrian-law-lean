import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ZPO.EuropaeischesMahnverfahren252

/-!
# Fristen beim Europäischen Zahlungsbefehl für die Übersicht (§ 252 ZPO, Art 16 VO (EG) Nr. 1896/2006)

Die Zeile der Fristen-Seite. Die 30 Tage stehen in Art 16 Abs 2 der Verordnung (`EuropaeischesMahnverfahren252.einspruchsfristEuropaTage`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch gegen den Europäischen Zahlungsbefehl | `zpo_europa_dreissig_tage`

namespace AustrianLawLean.Alltagsfristen.ZPO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Art 16 Abs 2 der Verordnung. -/
  | europaEinspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .europaEinspruch => .tage 30

def beginn : Zeile → Beginn
  | .europaEinspruch => .zustellung

def frei : Zeile → Frei
  | .europaEinspruch => .offen

/-- Die Dauer der Zeile ist die des Modells. -/
theorem zpo_europa_dreissig_tage :
    dauer .europaEinspruch = .tage (AustrianLawLean.ZPO.EuropaeischesMahnverfahren252.einspruchsfristEuropaTage) := rfl

end AustrianLawLean.Alltagsfristen.ZPO
