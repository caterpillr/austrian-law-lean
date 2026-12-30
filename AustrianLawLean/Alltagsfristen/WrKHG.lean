import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.WrKHG.Entschaedigung

/-!
# Wiener Katastrophenhilfe: Schadenersatz für Helfer anmelden (§ 23 Abs 2)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wien, Schadenersatz für Helfer anmelden (§ 23 Abs 2) | `wrkhg_schaden_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.WrKHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftlich bei der Gemeinde anmelden. -/
  | helferSchadenAnmelden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .helferSchadenAnmelden => .monate 6

def beginn : Zeile → Beginn
  | .helferSchadenAnmelden => .eintrittEreignis

def frei : Zeile → Frei
  | .helferSchadenAnmelden => .offen

/-- Sechs Monate ab dem Eintritt: am letzten Tag rechtzeitig, am nächsten Werktag danach nur noch mit Nachweis. -/
theorem wrkhg_schaden_sechs_monate :
    dauer .helferSchadenAnmelden = .monate 6 ∧
    AustrianLawLean.WrKHG.Entschaedigung.schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 5⟩ .nein = .ja ∧
    AustrianLawLean.WrKHG.Entschaedigung.schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 8⟩ .nein = .nein ∧
    AustrianLawLean.WrKHG.Entschaedigung.schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 8⟩ .ja = .ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.WrKHG
