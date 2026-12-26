import AustrianLawLean.Grundlagen.Datum

/-!
# Der Dienstzettel (§ 2 Abs 1 und 4 AVRAG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Arbeitsvertragsrechts-Anpassungsgesetz (Gesetzesnummer `10008872`): § 2 (`NOR40260833`).

Zitate:
* **§ 2 Abs 1 AVRAG:** „Der Arbeitgeber hat dem Arbeitnehmer unverzüglich nach Beginn des Arbeitsverhältnisses eine schriftliche Aufzeichnung über die wesentlichen Rechte und Pflichten aus dem Arbeitsvertrag (Dienstzettel) auszuhändigen oder nach Wahl des Arbeitnehmers in elektronischer Form zu übermitteln.“
* **§ 2 Abs 4 AVRAG:** „Keine Verpflichtung zur Aushändigung eines Dienstzettels besteht, wenn“ Z 1: „ein schriftlicher Arbeitsvertrag ausgehändigt wurde, der alle in Abs. 2 und 3 genannten Angaben enthält, oder“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Der Dienstzettel ist eine Aufzeichnung über den Vertrag, nicht die Form des Vertrags; § 2 nennt keine Folge für die
Gültigkeit des Arbeitsvertrags. Nicht modelliert: Abs 4 Z 2 (Auslandstätigkeit). Keine Rechtsprechung abgefragt.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 AVRAG (Dienstzettel schriftlich oder elektronisch, nach Wahl des Arbeitnehmers) | `elektronisch_nur_nach_wahl`, `vertrag_mit_allen_angaben_ersetzt`

/-! @nicht-modelliert 10008872/p2/abs1/satz2: Gebührenfreiheit.
    @nicht-modelliert 10008872/p2/abs2: Inhalt des Dienstzettels.
    @nicht-modelliert 10008872/p2/abs3: Auslandstätigkeit.
    @nicht-modelliert 10008872/p2/abs4/z2: Angaben zur Auslandstätigkeit in anderen Unterlagen.
    @nicht-modelliert 10008872/p2/abs5: Verweisungen.
    @nicht-modelliert 10008872/p2/abs6: Mitteilung von Änderungen.
    @nicht-modelliert 10008872/p2/abs7: Altverhältnisse.
    @nicht-modelliert 10008872/p2/abs8: Arbeitskräfteüberlassung. -/

namespace AustrianLawLean.AVRAG.Dienstzettel

/-- In welcher Form der Dienstzettel übergeben wird. -/
inductive Uebergabe where
  | papier
  | elektronisch
  | muendlich
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 1: Papier genügt; elektronisch nur, wenn der Arbeitnehmer das gewählt hat; mündlich nie.
    @key 10008872/p2/abs1/satz1 -/
def formErfuellt (u : Uebergabe) (arbeitnehmerWaehltElektronisch : Bool) : Bool :=
  match u with
  | .papier => true
  | .elektronisch => arbeitnehmerWaehltElektronisch
  | .muendlich => false

/-- § 2 Abs 4 Z 1: Kein Dienstzettel, wenn ein schriftlicher Arbeitsvertrag mit allen Angaben ausgehändigt wurde.
    @key 10008872/p2/abs4/satz1
    @key 10008872/p2/abs4/z1 -/
def entbehrlich (schriftlicherVertragAusgehaendigt alleAngaben : Bool) : Bool :=
  schriftlicherVertragAusgehaendigt && alleAngaben

/-- Elektronisch genügt nur nach Wahl des Arbeitnehmers, mündlich nie. -/
theorem elektronisch_nur_nach_wahl :
    formErfuellt .elektronisch false = false ∧ formErfuellt .elektronisch true = true ∧ formErfuellt .papier false = true ∧
    formErfuellt .muendlich true = false := by decide

/-- Nur der vollständige schriftliche Vertrag ersetzt den Dienstzettel. -/
theorem vertrag_mit_allen_angaben_ersetzt :
    entbehrlich true true = true ∧ entbehrlich true false = false ∧ entbehrlich false true = false := by decide

end AustrianLawLean.AVRAG.Dienstzettel
