import AustrianLawLean.Grundlagen.Datum

/-!
# Form des Verbraucherkreditvertrags (§ 20 Abs 1 VKrG 2026)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Verbraucherkreditgesetz 2026 (Gesetzesnummer `20013188`): § 20 (`NOR40278366`).

Zitate:
* **§ 20 Abs 1 VKrG:** „Unbeschadet der Wirksamkeit des Rechtsgeschäfts sind Kreditverträge und etwaige Änderungen dieser Verträge auf Papier oder auf einem anderen dauerhaften Datenträger zu erstellen. Der Kreditgeber hat allen Vertragsparteien unverzüglich nach Vertragsabschluss eine Kopie des Kreditvertrags zur Verfügung zu stellen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Das Verbraucherkreditgesetz 2026 gilt seit 20. November 2026. Keine Rechtsprechung abgefragt. Keine Rechtsauskunft.
Siehe README.
-/

-- Modultabelle: § 20 Abs 1 VKrG 2026 (Kreditvertrag auf dauerhaftem Datenträger, ohne Folge für die Wirksamkeit) | `form_beruehrt_wirksamkeit_nicht`

/-! @nicht-modelliert 20013188/p20/abs2: Angaben im Kreditvertrag.
    @nicht-modelliert 20013188/p20/abs3: Lesbarkeit.
    @nicht-modelliert 20013188/p20/abs4: Kredit mit Tilgungsträger.
    @nicht-modelliert 20013188/p20/abs5: Folgen fehlender Angaben. -/

namespace AustrianLawLean.VKrG.Vertragsform

/-- Worauf der Vertrag festgehalten ist. -/
inductive Traeger where
  | papier
  | dauerhafterDatentraeger
  | nurMuendlich
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Satz 1: Pflicht zur Erstellung auf Papier oder dauerhaftem Datenträger.
    @key 20013188/p20/abs1/satz1 -/
def erstellungsPflichtErfuellt : Traeger → Bool
  | .papier | .dauerhafterDatentraeger => true
  | .nurMuendlich => false

/-- Was die verletzte Form für die Wirksamkeit bedeutet. -/
inductive Folge where
  | wirksamkeitUnberuehrt
  | unwirksam
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Satz 1 („Unbeschadet der Wirksamkeit“): Die Pflicht ändert nichts an der Wirksamkeit.
    @key 20013188/p20/abs1/satz1 -/
def formmangelFolge : Folge := .wirksamkeitUnberuehrt

/-- § 20 Abs 1 Satz 2: Eine Kopie unverzüglich nach Vertragsabschluss.
    @key 20013188/p20/abs1/satz2 -/
def kopiePflichtErfuellt (kopieZurVerfuegung unverzueglich : Bool) : Bool := kopieZurVerfuegung && unverzueglich

/-- Die fehlende Form macht den Vertrag nicht unwirksam. -/
theorem form_beruehrt_wirksamkeit_nicht : formmangelFolge = .wirksamkeitUnberuehrt := rfl

/-- Ohne Datenträger ist die Pflicht verletzt, ohne unverzügliche Kopie die zweite. -/
theorem kreditform_pflichten_beispiele :
    erstellungsPflichtErfuellt .nurMuendlich = false ∧ erstellungsPflichtErfuellt .papier = true ∧
    erstellungsPflichtErfuellt .dauerhafterDatentraeger = true ∧
    kopiePflichtErfuellt true false = false ∧ kopiePflichtErfuellt true true = true := by decide

end AustrianLawLean.VKrG.Vertragsform
