import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.OoeVaeKG.Adoption

/-!
# Altersgrenze für die Übersicht: Karenz bei Annahme oder unentgeltlicher Pflege bis zum 7. Geburtstag (§ 5 Abs 5 Oö. VKG)

## Geltungsbeginn

Die Zeile beschreibt die geltende Fassung; siehe `AustrianLawLean.OoeVaeKG.Adoption`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Karenz bei Annahme oder unentgeltlicher Pflege bis zum 7. Geburtstag (§ 5 Abs 5 Oö. VKG) | `ooevkg_adoptivkarenz_bis_7`

namespace AustrianLawLean.Altersgrenzen.OoeVaeKG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | adoptivKarenz
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .adoptivKarenz => 7

def beginn : Zeile → Beginn
  | .adoptivKarenz => .umGeburtstag

def thema : Zeile → Thema
  | .adoptivKarenz => .arbeit

/-- § 5 Abs 5: Zwischen dem zweiten und siebenten Geburtstag sechs Monate, ab dem siebenten keine. -/
theorem ooevkg_adoptivkarenz_bis_7 :
    alter .adoptivKarenz = 7 ∧
    AustrianLawLean.OoeVaeKG.Adoption.karenzStufe ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = some .sechsMonate ∧
    AustrianLawLean.OoeVaeKG.Adoption.karenzStufe ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ = some .keiner := by
  decide +kernel

/-- Erster Tag der Fassung, die die Zeile beschreibt (§ 5 Oö. VKG, LGBl. Nr. 73/2006). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2006, 7, 1⟩

/-- Vor dem Geltungsbeginn antwortet die Fachfunktion nicht. -/
theorem ooevkg_adoptivkarenz_vorher :
    giltAb = ⟨2006, 7, 1⟩ ∧
    AustrianLawLean.OoeVaeKG.Adoption.karenzStufe ⟨2002, 3, 1⟩ ⟨2005, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.OoeVaeKG
