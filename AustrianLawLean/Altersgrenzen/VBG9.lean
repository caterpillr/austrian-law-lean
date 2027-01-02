import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.VBG.VerwaltungFunktionen

/-!
# Übersicht „Altersgrenzen“: VBG, Paket 9

Zeile der Seite `site/beitraege/altersgrenzen/VBG-9.md`. Sie ist an `VBG.VerwaltungFunktionen.fuenfzigVollendet` und
`VBG.VerwaltungFunktionen.einverstaendnisNoetig` gebunden. Für Vertragsbedienstete des Bundes.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Einstufung in eine niedrigere Bewertungsgruppe ohne Zustimmung ab 50 (§ 69 Abs 2 VBG) | `vbg_fuenfzig_bewertungsgruppe_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.VBG9

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | niedrigereBewertungsgruppe
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .niedrigereBewertungsgruppe => 50

def beginn : Zeile → Beginn
  | .niedrigereBewertungsgruppe => .geburtstag

def thema : Zeile → Thema
  | .niedrigereBewertungsgruppe => .arbeit

/-- § 69 Abs 2: ab dem 50. Geburtstag (mit zehn Dienstjahren) braucht die niedrigere Bewertungsgruppe keine Zustimmung, am Tag davor schon. -/
theorem vbg_fuenfzig_bewertungsgruppe_zeile :
    alter .niedrigereBewertungsgruppe = 50 ∧
    AustrianLawLean.VBG.VerwaltungFunktionen.einverstaendnisNoetig false true true
      (AustrianLawLean.VBG.VerwaltungFunktionen.fuenfzigVollendet ⟨1977, 5, 10⟩ ⟨2027, 5, 10⟩) true false = nein ∧
    AustrianLawLean.VBG.VerwaltungFunktionen.einverstaendnisNoetig false true true
      (AustrianLawLean.VBG.VerwaltungFunktionen.fuenfzigVollendet ⟨1977, 5, 10⟩ ⟨2027, 5, 9⟩) true false = ja := by decide

end AustrianLawLean.Altersgrenzen.VBG9
