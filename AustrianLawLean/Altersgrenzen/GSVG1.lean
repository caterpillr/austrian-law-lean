import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.GSVG.Ausnahmen

/-!
# Übersicht „Altersgrenzen“: GSVG, Paket 1

Zeile der Seite `site/beitraege/altersgrenzen/GSVG-1.md`, gebunden an `GSVG.Ausnahmen.berechtigt`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Kleinunternehmer-Ausnahme ab 57 (§ 4 Abs 1 Z 7 GSVG) | `gsvg_kleinunternehmer_ab_57`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.GSVG1

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | gsvgKleinunternehmer57
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .gsvgKleinunternehmer57 => 57

def beginn : Zeile → Beginn
  | .gsvgKleinunternehmer57 => .geburtstag

def thema : Zeile → Thema
  | .gsvgKleinunternehmer57 => .geldPension

/-- § 4 Abs 1 Z 7 lit c: Mit 13 Pflichtmonaten in 60 Monaten ist mit 56 nicht, mit 57 und fünf früheren Jahren ja. -/
theorem gsvg_kleinunternehmer_ab_57 :
    GSVG.Ausnahmen.berechtigt ⟨true, true, 0, 0, 13, false, alter .gsvgKleinunternehmer57 - 1, 5⟩ = .nein ∧
    GSVG.Ausnahmen.berechtigt ⟨true, true, 0, 0, 13, false, alter .gsvgKleinunternehmer57, 5⟩ = .ja := by decide

end AustrianLawLean.Altersgrenzen.GSVG1
