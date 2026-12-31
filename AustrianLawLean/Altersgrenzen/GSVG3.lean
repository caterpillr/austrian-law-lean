import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.GSVG.KvAnspruch

/-!
# Übersicht „Altersgrenzen“: GSVG, Paket 3

Zeile der Seite `site/beitraege/altersgrenzen/GSVG-3.md`, gebunden an `GSVG.KvAnspruch.altersgrenze`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Mitversicherung in der Ausbildung bei Selbständigen bis 27 (§ 83 Abs 4 GSVG) | `gsvg_mitversicherung_ausbildung_27`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.GSVG3

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | gsvgMitversicherung27
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .gsvgMitversicherung27 => 27

def beginn : Zeile → Beginn
  | .gsvgMitversicherung27 => .geburtstag

def thema : Zeile → Thema
  | .gsvgMitversicherung27 => .geldPension

/-- § 83 Abs 4 Z 1: In Ausbildung mitversichert mit 26, mit 27 nicht mehr. -/
theorem gsvg_mitversicherung_ausbildung_27 :
    GSVG.KvAnspruch.altersgrenze (alter .gsvgMitversicherung27 - 1) ⟨.ja, .nein, .nein, .nein, .nein, .nein, 0, .nein⟩ = .ja ∧
    GSVG.KvAnspruch.altersgrenze (alter .gsvgMitversicherung27) ⟨.ja, .nein, .nein, .nein, .nein, .nein, 0, .nein⟩ = .nein := by
  decide

end AustrianLawLean.Altersgrenzen.GSVG3
