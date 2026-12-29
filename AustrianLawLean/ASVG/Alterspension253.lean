import AustrianLawLean.APG.Pension
import AustrianLawLean.Grundlagen.Wertung

/-!
# Alterspension: Regelpensionsalter und Wartezeit (§ 253 Abs 1 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 253 (`NOR40043193`).

Zitat:
* **§ 253 Abs 1 ASVG:** „Anspruch auf Alterspension hat der Versicherte nach Vollendung des 65. Lebensjahres (Regelpensionsalter), die
  Versicherte nach Vollendung des 60. Lebensjahres (Regelpensionsalter), wenn die Wartezeit (§ 236) erfüllt ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen

* Für Frauen gilt das angehobene Alter nach § 16 Abs 6 APG und dem Bundesverfassungsgesetz über Altersgrenzen; das Modell nimmt das
  Regelpensionsalter aus `APG.Pension`.
* Die Wartezeit ist Eingabe (`ASVG.WartezeitPension236`).

## Rechtsprechung

Nicht abgefragt.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p253/abs1/satz2: Anmerkung zur Aufhebung der Abs 2 und 3, kein Rechtstext.
-/

-- Modultabelle: § 253 Abs 1 ASVG (Alterspension) | `asvg_alterspension_alter_und_wartezeit`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Alterspension253

open AustrianLawLean.APG.Pension
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 253 Abs 1: Alter in vollendeten Monaten mindestens das Regelpensionsalter und Wartezeit erfüllt.
    @key 10008147/p253/abs1/satz1 -/
def anspruch (g : Geschlecht) (b : Geburt) (lebensmonate : Nat) (wartezeit : Wertung) : Wertung :=
  und (ofBool (decide (regelalter g b ≤ lebensmonate))) wartezeit

theorem asvg_alterspension_alter_und_wartezeit :
    anspruch .maennlich ⟨1970, 1⟩ 780 ja = ja ∧ anspruch .maennlich ⟨1970, 1⟩ 779 ja = nein ∧
    anspruch .weiblich ⟨1960, 1⟩ 720 ja = ja ∧ anspruch .weiblich ⟨1960, 1⟩ 719 ja = nein ∧
    anspruch .maennlich ⟨1970, 1⟩ 780 nein = nein ∧ anspruch .maennlich ⟨1970, 1⟩ 780 offen = offen := by decide

end AustrianLawLean.ASVG.Alterspension253
