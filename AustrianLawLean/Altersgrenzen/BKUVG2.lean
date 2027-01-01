import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BKUVG.Angehoerige

/-!
# Übersicht „Altersgrenzen“: B-KUVG, Paket 2

Zeile der Seite `site/beitraege/altersgrenzen/BKUVG-2.md`, gebunden an `BKUVG.Angehoerige.anspruch`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Mitversicherung in der Ausbildung bei Beamten bis 27 (§ 56 Abs 3 B-KUVG) | `bkuvg_mitversicherung_ausbildung_27`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BKUVG2

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | bkuvgMitversicherung27
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bkuvgMitversicherung27 => 27

def beginn : Zeile → Beginn
  | .bkuvgMitversicherung27 => .geburtstag

def thema : Zeile → Thema
  | .bkuvgMitversicherung27 => .geldPension

/-- § 56 Abs 3 Z 1: In Ausbildung mitversichert mit 26, mit 27 nicht mehr. -/
theorem bkuvg_mitversicherung_ausbildung_27 :
    BKUVG.Angehoerige.anspruch { verhaeltnis := .kind, alter := alter .bkuvgMitversicherung27 - 1, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    BKUVG.Angehoerige.anspruch { verhaeltnis := .kind, alter := alter .bkuvgMitversicherung27, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .altersgrenze := by
  decide

end AustrianLawLean.Altersgrenzen.BKUVG2
