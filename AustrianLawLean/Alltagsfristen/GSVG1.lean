import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.Freiwillig

/-!
# Fristen aus dem GSVG für die Übersicht (§§ 8, 12)

Zeilen der Fristen-Seite zur freiwilligen Weiterversicherung. Dauer und Beginn stammen aus `GSVG.Freiwillig.weiterFrist` und
`GSVG.Freiwillig.pvFrist`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weiterversicherung in Kranken- und Pensionsversicherung (§§ 8, 12 GSVG) | `gsvg_kv_weiter_sechs_monate`, `gsvg_pv_weiter_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weiterversicherung in der Krankenversicherung (§ 8 Abs 2). -/
  | gsvgKvWeiter
  /-- Weiterversicherung in der Pensionsversicherung (§ 12 Abs 3). -/
  | gsvgPvWeiter
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgKvWeiter => .monate 6
  | .gsvgPvWeiter => .monate 6

def beginn : Zeile → Beginn
  | .gsvgKvWeiter => .zustellung
  | .gsvgPvWeiter => .ausscheidenPension

def frei : Zeile → Frei
  | .gsvgKvWeiter => .offen
  | .gsvgPvWeiter => .offen

/-- Sechs Monate ab Zustellung: am letzten Tag rechtzeitig, danach nicht. -/
theorem gsvg_kv_weiter_sechs_monate :
    dauer .gsvgKvWeiter = .monate 6 ∧
    AustrianLawLean.GSVG.Freiwillig.weiterFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ none = .ja ∧
    AustrianLawLean.GSVG.Freiwillig.weiterFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ none = .nein := by decide +kernel

/-- Bis zum Ende des sechsten folgenden Monats; mit 60 Versicherungsmonaten jederzeit. -/
theorem gsvg_pv_weiter_sechs_monate :
    dauer .gsvgPvWeiter = .monate 6 ∧
    AustrianLawLean.GSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ 24 = .ja ∧
    AustrianLawLean.GSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ 24 = .nein ∧
    AustrianLawLean.GSVG.Freiwillig.pvFrist ⟨2026, 3, 31⟩ ⟨2029, 1, 1⟩ 60 = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG1
