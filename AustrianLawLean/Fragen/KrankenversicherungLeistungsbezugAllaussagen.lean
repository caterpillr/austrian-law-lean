import AustrianLawLean.AlVG.KrankenversicherungLeistungsbezugAllaussagen

/-!
# Fragen: Krankengeld, Wochengeld und Beitrag beim Bezug von Arbeitslosengeld (AlVG)

Beispielfragen an `AlVG.KrankenversicherungLeistungsbezugAllaussagen`. Die Antworten gelten im Modell (Lesarten und Annahmen im Dateikopf des Grundmoduls
`AlVG.KrankenversicherungLeistungsbezug`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrankenversicherungLeistungsbezugAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug
open AustrianLawLean.AlVG.KrankenversicherungLeistungsbezugAllaussagen

/-- **Frage:** Ich bin als Bezieher von Arbeitslosengeld drei Tage krank. Wird für diesen Krankenstand etwas abgegolten?
    **Antwort:** Nein. Im Modell zählt die Abgeltung des Krankengeldes erst ab dem vierten Tag der Erkrankung (§ 42 Abs 2 Satz 1 AlVG); bei höchstens drei Tagen sind es null
    Abgeltungstage, bei vier Tagen einer (für jede Dauer `abgeltungstage_null_gdw`). -/
theorem frage_drei_krankheitstage :
    abgeltungstage 3 = 0 ∧ abgeltungstage 4 = 1 ∧ ∀ n, abgeltungstage n = 0 ↔ n ≤ 3 :=
  ⟨by decide, by decide, abgeltungstage_null_gdw⟩

/-- **Frage:** Bekomme ich ab 2008 weniger Krankenversicherungsbeitrag vom Arbeitslosengeld abgezogen als 2006?
    **Antwort:** Im Modell Nein, sondern mehr: Der Satz beträgt ab 2008 7,65 vH, 2005 bis 2007 7,5 vH (§ 42 Abs 1 und Abs 5 Satz 1 AlVG). Für jedes Jahr ab 2008 gilt derselbe Satz
    (`beitragssatz_ab_2008`); der Satz der Jahre 2005 bis 2007 liegt unter dem davor und dem danach (`beitragssatz_2005_2007_niedriger`). -/
theorem frage_beitrag_2008_gegen_2006 :
    beitragssatz 2006 < beitragssatz 2008 ∧ (∀ j, 2008 ≤ j → beitragssatz j = 765) := by
  exact ⟨by decide, beitragssatz_ab_2008⟩

/-- **Frage:** Erhöht sich mein Wochengeld als Bezieherin von Notstandshilfe immer um 80 Prozent?
    **Antwort:** Nein, nicht immer genau: Wenn es günstiger ist, wird nach der Vergleichsrechnung des § 41 Abs 1 Satz 3 AlVG der Arbeitsverdienst der Bezugszeit herangezogen. Im Modell
    ist das Wochengeld nie niedriger als die um 80 vH erhöhte Notstandshilfe, und es ist genau dann diese, wenn der hundertfache Arbeitsverdienst höchstens 180-mal die Notstandshilfe
    beträgt (`wochengeld_nh_gdw`). Beispiel: Notstandshilfe 50 Euro je Tag, Arbeitsverdienst 90 Euro: erhöht 90 Euro; bei 90,01 Euro Arbeitsverdienst mehr. -/
theorem frage_wochengeld_notstandshilfe :
    wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9000 0) = 5000 * 180 ∧
    wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9001 0) = 9001 * 100 ∧
    ∀ nh z, nh * 180 ≤ wochengeldNotstandshilfe nh z :=
  ⟨by decide, by decide, fun nh z => (wochengeld_nh_untere_schranken nh z).1⟩

end AustrianLawLean.Fragen.KrankenversicherungLeistungsbezugAllaussagen
