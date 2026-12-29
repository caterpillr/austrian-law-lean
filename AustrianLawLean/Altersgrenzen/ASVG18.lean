import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Ecard31a

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 18

Zeile der Seite `site/beitraege/altersgrenzen/ASVG-18.md`. Sie ist an `ASVG.Ecard31a.lichtbildNoetig` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG18

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | ecardLichtbild
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .ecardLichtbild => 14

def beginn : Zeile → Beginn
  | .ecardLichtbild => .geburtstag

def thema : Zeile → Thema
  | .ecardLichtbild => .gesundheitKoerper

/-- § 31a Abs 8 Satz 1: Eine ab 2020 neu ausgegebene oder ausgetauschte e-card trägt ab dem vollendeten 14. Lebensjahr ein Lichtbild;
    darunter sagt der Satz nichts. -/
theorem asvg_ecard_foto_ab_14 :
    ASVG.Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ (alter .ecardLichtbild) nein = ja ∧
    ASVG.Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ (alter .ecardLichtbild - 1) nein = offen := by decide

end AustrianLawLean.Altersgrenzen.ASVG18
