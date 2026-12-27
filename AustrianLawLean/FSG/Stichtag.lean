import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hilfsbaustein: Fassungsstichtage im Führerscheingesetz

Jede Regel der §§ 1 bis 4c, und jede weitere, die diesen Baustein nutzt, antwortet nur ab dem Tag, ab dem ihr Wortlaut gelesen ist; davor ist die Antwort `offen`. Die Stichtage nennen die Module selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hilfsbaustein (Stichtage der FSG-Module) | `vor_stichtag_offen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Stichtag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- `w` ab dem `stichtag` (der Tag zählt schon), davor `offen`. -/
def seit (stichtag tag : Datum) (w : Wertung) : Wertung := if tag.lt stichtag then .offen else w

/-- Vor dem Stichtag ist jede Antwort `offen`, ab ihm die der Regel. -/
theorem vor_stichtag_offen :
    seit ⟨2013, 1, 19⟩ ⟨2013, 1, 18⟩ .ja = .offen ∧ seit ⟨2013, 1, 19⟩ ⟨2013, 1, 19⟩ .ja = .ja ∧ seit ⟨2013, 1, 19⟩ ⟨2013, 1, 19⟩ .nein = .nein := by
  decide

end AustrianLawLean.FSG.Stichtag
