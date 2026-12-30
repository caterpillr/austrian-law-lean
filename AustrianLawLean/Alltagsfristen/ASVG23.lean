import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.UebergangPension658

/-!
# Fristen aus dem ASVG für die Übersicht (§ 669 Abs 5 ASVG)

Die Zeile der Fristen-Seite zur Weitergewährung der befristeten Invaliditäts-, Berufsunfähigkeits- und Knappschaftspensionen nach
dem Recht vor 2014. Dauer und Beginn kommen
aus `ASVG.UebergangPension658`. Ob das Ende an einem freien Tag rückt, ist offen: die Zeile sagt vorsichtig ‚nicht sicher‘.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weitergewährung befristeter Pensionen wegen geminderter Arbeitsfähigkeit binnen 3 Monaten (§ 669 Abs 5 ASVG) | `asvg_weitergewaehrung_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ASVG23

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Antrag auf Weitergewährung nach § 256 Abs 1 aF mit § 669 Abs 5. -/
  | weitergewaehrungInvaliditaet
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .weitergewaehrungInvaliditaet => .monate 3

def beginn : Zeile → Beginn
  | .weitergewaehrungInvaliditaet => .wegfallBefristetePension

def frei : Zeile → Frei
  | .weitergewaehrungInvaliditaet => .offen

/-- Drei Monate nach dem Ende der Befristung: am letzten Tag rechtzeitig, am nächsten nicht. -/
theorem asvg_weitergewaehrung_uebersicht :
    dauer .weitergewaehrungInvaliditaet = .monate 3 ∧
    AustrianLawLean.ASVG.UebergangPension658.weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ ja = some ja ∧
    AustrianLawLean.ASVG.UebergangPension658.weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 10, 1⟩ ja = some nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG23
