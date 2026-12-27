import AustrianLawLean.WaffG.Jugendliche
import AustrianLawLean.Grundlagen.Datum

/-!
# Wer darf gar keine Waffe haben? (§§ 11, 11a, 12 WaffG zusammen)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026.

Dieses Modul fasst die drei Verbote zusammen, die vor jeder Berechtigung zu prüfen sind. Papiere wie die Jagdkarte helfen dagegen nicht.

* **Unter 18** ist der Besitz verboten. Ab 16 kann die Behörde für bestimmte Schusswaffen eine Ausnahme bewilligen; siehe `WaffG.Jugendliche`.
* **Waffenverbot:** Die Behörde hat den Besitz verboten; siehe `WaffG.Waffenverbot` und `WaffG.Vorlaeufig`.
* **Bestimmte Drittstaatsangehörige** dürfen keine Waffen haben; siehe `WaffG.Drittstaatsangehoerige`.

## Befunde

* **Die Jagdkarte hebt das Verbot unter 18 nicht auf** (`waffg_besitzverbot`). Dafür braucht es eine Bewilligung der Behörde.

## Nicht modelliert

* Lehre und Ausbildung (§ 11 Abs 3, § 47 Abs 4d) und Schießstätten (§ 14).
* Behörden, Dienstwaffen und das Waffengewerbe (§ 47 Abs 1 und 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 11a, 12 WaffG zusammen | `waffg_besitzverbot`, `waffg_neue_fassung`

namespace AustrianLawLean.WaffG.Besitzverbot

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Was für die drei Verbote zählt. -/
structure Mensch where
  alter : Nat
  /-- Bewilligte Ausnahme nach § 11 Abs 2: für welchen Zweck, falls es eine gibt. Nur unter 18 von Bedeutung. -/
  ausnahme : Option Jugendliche.Zweck
  /-- Gegen ihn besteht ein Waffenverbot (§ 12) oder ein vorläufiges (§ 13). -/
  waffenverbot : Bool
  /-- Das Verbot für bestimmte Drittstaatsangehörige trifft ihn (§ 11a), siehe `Drittstaatsangehoerige.waffenVerboten`. -/
  verbot11a : Wertung
  deriving DecidableEq, Repr

/-- Darf er diese Sache schon wegen eines der drei Verbote nicht besitzen? Bei einer Ausnahme für eine Schützenvereinigung geht es um das Ausrücken. -/
def Mensch.verboten (m : Mensch) (s : Jugendliche.Sache) : Wertung :=
  oder (ofBool m.waffenverbot) (oder m.verbot11a (Jugendliche.Fall.verboten { alter := m.alter, sache := s, bewilligt := m.ausnahme, anlass := .ausruecken, fuerAusbildungNoetig := false }))

/-- Ein Mensch von 30 Jahren, den kein Verbot trifft. -/
def erwachsen : Mensch := { alter := 30, ausnahme := none, waffenverbot := false, verbot11a := nein }

/-- Seit diesem Tag gilt die Fassung des BGBl I 56/2025, mit der diese Module rechnen. -/
def neueFassungSeit : Datum := ⟨2026, 4, 28⟩

/-- Ergebnis nach der neuen Fassung. Begann der Fall vor dem 28. April 2026, ist es `offen`: Das alte Recht rechnet das Modell nicht. -/
def nachNeuerFassung (beginn : Datum) (ergebnis : Wertung) : Wertung := if Datum.le neueFassungSeit beginn then ergebnis else offen

/-- Befund: Unter 18 ist der Besitz verboten, außer die Behörde hat ab 16 eine Ausnahme bewilligt. Ein Waffenverbot gilt in jedem Alter. -/
theorem waffg_besitzverbot :
    erwachsen.verboten (.schusswaffe .c) = nein ∧ { erwachsen with alter := 18 }.verboten (.schusswaffe .c) = nein ∧ { erwachsen with alter := 17 }.verboten (.schusswaffe .c) = ja ∧
    { erwachsen with alter := 16, ausnahme := some .jagd }.verboten (.schusswaffe .c) = nein ∧ { erwachsen with alter := 15, ausnahme := some .jagd }.verboten (.schusswaffe .c) = ja ∧
    { erwachsen with alter := 16, ausnahme := some .schuetzenvereinigung }.verboten (.schusswaffe .c) = nein ∧ { erwachsen with alter := 16, ausnahme := some .jagd }.verboten (.schusswaffe .b) = ja ∧
    { erwachsen with waffenverbot := true }.verboten (.schusswaffe .c) = ja ∧ { erwachsen with alter := 16, ausnahme := some .jagd, waffenverbot := true }.verboten (.schusswaffe .c) = ja ∧
    { erwachsen with verbot11a := ja }.verboten (.schusswaffe .c) = ja ∧ { erwachsen with verbot11a := offen }.verboten (.schusswaffe .c) = offen := by
  decide

/-- Was vor dem 28. April 2026 begann, bleibt offen. -/
theorem waffg_neue_fassung :
    nachNeuerFassung ⟨2026, 4, 28⟩ ja = ja ∧ nachNeuerFassung ⟨2026, 4, 28⟩ nein = nein ∧ nachNeuerFassung ⟨2026, 4, 27⟩ ja = offen ∧ nachNeuerFassung ⟨2026, 4, 27⟩ nein = offen := by
  decide

end AustrianLawLean.WaffG.Besitzverbot
