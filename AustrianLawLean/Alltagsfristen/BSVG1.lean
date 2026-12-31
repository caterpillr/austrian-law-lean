import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.Freiwillig

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 8, 9)

Zeilen der Fristen-Seite zur freiwilligen Weiterversicherung. Dauer und Beginn stammen aus `BSVG.Freiwillig.kvFrist` und
`BSVG.Freiwillig.pvFrist`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weiterversicherung der Bauern (§§ 8, 9 BSVG) | `bsvg_kv_weiter_sechs_monate`, `bsvg_pv_weiter_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weiterversicherung in der Krankenversicherung (§ 8 Abs 2). -/
  | bsvgKvWeiter
  /-- Weiterversicherung in der Pensionsversicherung (§ 9 Abs 3). -/
  | bsvgPvWeiter
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgKvWeiter => .monate 6
  | .bsvgPvWeiter => .monate 6

def beginn : Zeile → Beginn
  | .bsvgKvWeiter => .ausscheidenPension
  | .bsvgPvWeiter => .ausscheidenPension

def frei : Zeile → Frei
  | .bsvgKvWeiter => .offen
  | .bsvgPvWeiter => .offen

/-- Sechs Monate ab dem Ausscheiden: am letzten Tag rechtzeitig, danach nicht. -/
theorem bsvg_kv_weiter_sechs_monate :
    dauer .bsvgKvWeiter = .monate 6 ∧
    AustrianLawLean.BSVG.Freiwillig.kvFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ none none = .ja ∧
    AustrianLawLean.BSVG.Freiwillig.kvFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ none none = .nein := by decide +kernel

/-- Bis zum Ende des sechsten folgenden Monats; mit 60 Versicherungsmonaten jederzeit. -/
theorem bsvg_pv_weiter_sechs_monate :
    dauer .bsvgPvWeiter = .monate 6 ∧
    AustrianLawLean.BSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ 24 = .ja ∧
    AustrianLawLean.BSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ 24 = .nein ∧
    AustrianLawLean.BSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2029, 1, 1⟩ 60 = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG1
