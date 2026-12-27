import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hilfsbaustein: Fassungsstichtage

Eine Regel antwortet nur ab dem Tag, ab dem ihr Wortlaut nach den Übergangsbestimmungen gilt oder gelesen ist. Davor ist die Antwort `offen`, nie `nein`. Den
Stichtag und die Frage, welcher Tag zählt (Geburt, Todestag, Beitragszeitraum), nennt das Modul selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hilfsbaustein (Fassungsstichtage) | `abStichtag_davor_offen`

set_option autoImplicit false

namespace AustrianLawLean.Grundlagen.Fassungsstichtag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- `w` ab dem `stichtag` (der Tag zählt schon), davor `offen`. -/
def seit (stichtag tag : Datum) (w : Wertung) : Wertung := if tag.lt stichtag then .offen else w

/-- Der Wert `a` ab dem `stichtag`, davor `none` (offen). -/
def abStichtag {α : Type} (stichtag tag : Datum) (a : α) : Option α := if tag.lt stichtag then none else some a

/-- Vor dem Stichtag ist jede Antwort offen, ab ihm die der Regel. -/
theorem abStichtag_davor_offen :
    seit ⟨2019, 1, 1⟩ ⟨2018, 12, 31⟩ .ja = .offen ∧ seit ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ .nein = .nein ∧
    abStichtag ⟨2019, 1, 1⟩ ⟨2018, 12, 31⟩ 5 = none ∧ abStichtag ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ 5 = some 5 := by
  decide

end AustrianLawLean.Grundlagen.Fassungsstichtag
