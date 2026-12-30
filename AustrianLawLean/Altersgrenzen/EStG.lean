import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.EStG.Progressionsermaessigung

/-!
# Übersicht „Altersgrenzen“: Einkommensteuer

Zeilen der Seite `site/beitraege/altersgrenzen/EStG.md`, gebunden an `EStG.Progressionsermaessigung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Einkommensteuer (§ 37 Abs 5 Z 3) | `estg_betriebsaufgabe_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.EStG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | betriebsaufgabeErmaessigung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .betriebsaufgabeErmaessigung => 60

def beginn : Zeile → Beginn
  | .betriebsaufgabeErmaessigung => .geburtstag

def thema : Zeile → Thema
  | .betriebsaufgabeErmaessigung => .geldPension

/-- § 37 Abs 5 Z 3 (Veranlagung 2027): mit 60 Jahren ja, mit 59 nein. -/
theorem estg_betriebsaufgabe_alter_zeile :
    alter .betriebsaufgabeErmaessigung = 60 ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 false false = .ja ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2027 true false .nein 59 false 2027 0 0 0 false false = .nein ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2026 true false .nein 60 true 2027 0 0 5500000 false false = .ja := by
  decide

end AustrianLawLean.Altersgrenzen.EStG
