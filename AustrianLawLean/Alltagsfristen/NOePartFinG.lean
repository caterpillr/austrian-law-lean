import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOePartFinG.Foerderung

/-!
# NÖ Parteienförderung, Antrag (§ 4 Abs 1)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: NÖ Parteienförderung, Antrag (§ 4 Abs 1) | `noe_partei_antrag_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.NOePartFinG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf die Förderung der Wahlwerbung. -/
  | antragParteienfoerderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .antragParteienfoerderung => .monate 6

def beginn : Zeile → Beginn
  | .antragParteienfoerderung => .wahltag

def frei : Zeile → Frei
  | .antragParteienfoerderung => .offen

/-- § 4 Abs 1: sechs Monate ab dem Wahltag (29. 1. 2023, das Ende fällt auf einen Samstag).
    @key 20000010/p4/abs1/satz3 -/
theorem noe_partei_antrag_sechs_monate :
    dauer .antragParteienfoerderung = .monate 6 ∧
    AustrianLawLean.NOePartFinG.antragRechtzeitigW ⟨2023, 1, 29⟩ ⟨2023, 7, 28⟩ = .ja ∧
    AustrianLawLean.NOePartFinG.antragRechtzeitigW ⟨2023, 1, 29⟩ ⟨2023, 8, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOePartFinG
