import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Leistungsantrag361

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 16

Zeile der Seite `site/beitraege/altersgrenzen/ASVG-16.md`. Sie ist an `ASVG.Leistungsantrag361.antragsberechtigt` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG16

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | sozialversicherungAntragSelbst
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .sozialversicherungAntragSelbst => 14

def beginn : Zeile → Beginn
  | .sozialversicherungAntragSelbst => .geburtstag

def thema : Zeile → Thema
  | .sozialversicherungAntragSelbst => .geldPension

/-- § 361 Abs 2 Satz 2: Mit dem vollendeten 14. Lebensjahr kann der Antrag auch selbst gestellt werden; darunter sagt der Satz nichts. -/
theorem asvg_antrag_ab_14 :
    ASVG.Leistungsantrag361.antragsberechtigt (.selbst (alter .sozialversicherungAntragSelbst)) = ja ∧
    ASVG.Leistungsantrag361.antragsberechtigt (.selbst (alter .sozialversicherungAntragSelbst - 1)) = offen := by decide

end AustrianLawLean.Altersgrenzen.ASVG16
