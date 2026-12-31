import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SbgLTWO.Waehlerverzeichnis

/-!
# Übersicht „Altersgrenzen“: Salzburger Auslands-Wählerevidenz (§ 22a Abs 3 Z 3 LTWO 1998)

Zeile der Seite `site/beitraege/altersgrenzen/SbgLTWO.md`. Sie ist an `SbgLTWO.Verzeichnis.einzutragen` gebunden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Salzburger Auslands-Wählerevidenz ab 14 (§ 22a LTWO 1998) | `sbg_auslandsevidenz_vierzehn`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.SbgLTWO

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | auslandsevidenz
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .auslandsevidenz => 14

def beginn : Zeile → Beginn
  | .auslandsevidenz => .jahresbeginn

def thema : Zeile → Thema
  | .auslandsevidenz => .waehlenStaat

/-- § 22a Abs 3 Z 3: Für die Eintragung 2027 muss das 14. Lebensjahr vor dem 1. Jänner 2027 vollendet sein; wer genau am 1. Jänner Geburtstag hat,
ist offen. -/
theorem sbg_auslandsevidenz_vierzehn :
    SbgLTWO.Verzeichnis.einzutragen
      { SbgLTWO.Verzeichnis.musterAntrag with geburt := ⟨2027 - alter .auslandsevidenz - 1, 12, 31⟩ } = some true ∧
    SbgLTWO.Verzeichnis.einzutragen
      { SbgLTWO.Verzeichnis.musterAntrag with geburt := ⟨2027 - alter .auslandsevidenz, 1, 1⟩ } = none ∧
    SbgLTWO.Verzeichnis.einzutragen
      { SbgLTWO.Verzeichnis.musterAntrag with geburt := ⟨2027 - alter .auslandsevidenz, 1, 2⟩ } = some false := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.SbgLTWO
