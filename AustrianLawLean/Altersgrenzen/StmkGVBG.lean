import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.StmkGVBG.Freistellung

/-!
# Übersicht „Altersgrenzen“: Pflegefreistellung im steirischen Gemeindedienst (§ 30b)

Die Zeile der Seite `site/beitraege/altersgrenzen/StmkGVBG.md`, gebunden an `StmkGVBG.Freistellung`.

## Geltungsbeginn

Die Altersgrenze gilt für den Betreuungsausfall ab dem 31. Dezember 2026; davor nennt `alterGrenze` keine Grenze (`none`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Pflegefreistellung im steirischen Gemeindedienst (§ 30b) | `stmkgvbg_betreuung_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.StmkGVBG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | betreuungsausfall
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .betreuungsausfall => 18

def beginn : Zeile → Beginn
  | .betreuungsausfall => .geburtstag

def thema : Zeile → Thema
  | .betreuungsausfall => .arbeit

/-- § 30b: Die Grenze am Stichtag; vor dem 31. Dezember 2026 gibt es sie nicht. -/
def alterGrenze (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 12, 31⟩ then none else some (alter .betreuungsausfall)

/-- § 30b: Seit 31. Dezember 2026 trägt der Betreuungsausfall mit 17 Jahren, mit 18 nicht mehr. -/
theorem stmkgvbg_betreuung_alter_zeile :
    alterGrenze ⟨2026, 12, 30⟩ = none ∧
    alterGrenze ⟨2026, 12, 31⟩ = some 18 ∧
    AustrianLawLean.StmkGVBG.Freistellung.grundTraegt ⟨2026, 12, 31⟩
      { AustrianLawLean.StmkGVBG.Freistellung.beispielFall with grund := .betreuungsausfall, alter := 17 } = some .ja ∧
    AustrianLawLean.StmkGVBG.Freistellung.grundTraegt ⟨2026, 12, 31⟩
      { AustrianLawLean.StmkGVBG.Freistellung.beispielFall with grund := .betreuungsausfall, alter := 18 } = some .nein := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.StmkGVBG
