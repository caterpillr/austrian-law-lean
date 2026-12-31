import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Ecard31a

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 18

Zeilen der Seite `site/beitraege/altersgrenzen/ASVG-18.md`. Sie sind an `ASVG.Ecard31a.lichtbildNoetig` und
`ASVG.Ecard31a.altersausnahme` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG18

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | ecardLichtbild
  | ecardBefreitAb70
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .ecardLichtbild => 14
  | .ecardBefreitAb70 => 70

def beginn : Zeile → Beginn
  | .ecardLichtbild => .geburtstag
  | .ecardBefreitAb70 => .jahresbeginn

def thema : Zeile → Thema
  | .ecardLichtbild => .gesundheitKoerper
  | .ecardBefreitAb70 => .gesundheitKoerper

/-- § 31a Abs 8 Satz 1: Eine ab 2020 neu ausgegebene oder ausgetauschte e-card trägt ab dem vollendeten 14. Lebensjahr ein Lichtbild;
    darunter sagt der Satz nichts. -/
theorem asvg_ecard_foto_ab_14 :
    ASVG.Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ (alter .ecardLichtbild) none nein = ja ∧
    ASVG.Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ (alter .ecardLichtbild - 1) none nein = offen := by decide

/-- § 2 Abs 3 der Verordnung BGBl. II Nr. 231/2019: Bis 2031 muss kein Foto bringen, wer im Jahr der Ausgabe 70 wird oder ist. -/
theorem asvg_ecard_kein_foto_bringen_ab_70 :
    ASVG.Ecard31a.altersausnahme ⟨2027, 1, 1⟩ (2027 - alter .ecardBefreitAb70) = true ∧
    ASVG.Ecard31a.altersausnahme ⟨2027, 1, 1⟩ (2027 - alter .ecardBefreitAb70 + 1) = false ∧
    ASVG.Ecard31a.altersausnahme ⟨2032, 1, 1⟩ (2032 - alter .ecardBefreitAb70) = false := by decide

end AustrianLawLean.Altersgrenzen.ASVG18
