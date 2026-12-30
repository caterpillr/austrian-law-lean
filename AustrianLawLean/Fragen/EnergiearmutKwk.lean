import AustrianLawLean.EnergiearmutsG.Schutz
import AustrianLawLean.EnergiearmutsG.Indikatoren
import AustrianLawLean.KWKG.Effizienz
import AustrianLawLean.KWKG.Foerderung

/-!
# Fragen: Energiearmut und KWK-Anlagen (Bund)

Beispielfragen an die Module zum Energiearmuts-Definitions-Gesetz (`EnergiearmutsG/Schutz.lean`,
`EnergiearmutsG/Indikatoren.lean`) und zum KWK-Gesetz (`KWKG/Effizienz.lean`, `KWKG/Foerderung.lean`). Die Antworten
gelten im Modell und nur für die Beträge im Beispiel; der Richtsatz und die Armutsgefährdungsschwelle ändern sich jedes
Jahr. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EnergiearmutKwk

/-! ## Energiearmut: schutzbedürftige Haushalte -/

open AustrianLawLean.EnergiearmutsG.Schutz in
/-- **Frage:** Ich wohne in Österreich und bin alleinstehend. Mein Richtsatz für die Ausgleichszulage liegt bei 1 000 Euro im Monat, mein Nettoeinkommen bei 1 120 Euro. Gelte ich als schutzbedürftig im Sinne des Energiearmuts-Definitions-Gesetz?
    **Antwort:** Ja, bei genau 1 120 Euro, denn das Gesetz lässt bis zu 12 % über dem Richtsatz zu. Ein Cent mehr wäre nicht mehr schutzbedürftig. Das gilt seit 1. April 2026. Ob eine Förderung diesen Begriff verwendet, steht frei (§ 7 Abs 1 „können … herangezogen werden“), und den Nachweis regelt § 8. -/
theorem frage_schutz :
    schutzbeduerftig ⟨112000, 100000⟩ = true ∧ schutzbeduerftig ⟨112001, 100000⟩ = false := by
  decide

open AustrianLawLean.EnergiearmutsG.Schutz in
/-- **Frage:** In Österreich: Mein Nettoeinkommen liegt bei 1 500 Euro, mein Richtsatz bei 1 000 Euro. Bin ich wenigstens förderungswürdig?
    **Antwort:** Ja, förderungswürdig, aber nicht schutzbedürftig. Die Grenze für die Förderungswürdigkeit liegt beim zweifachen Richtsatz plus 12 %, bei 1 000 Euro Richtsatz also bei 2 240 Euro; das gilt seit 1. April 2026 (§ 7 Abs 1 Z 2). -/
theorem frage_energie_foerderung :
    schutzbeduerftig ⟨150000, 100000⟩ = false ∧ foerderungswuerdig ⟨150000, 100000⟩ = true := by
  decide

/-! ## Energiearmut: objektive Indikatoren -/

open AustrianLawLean.EnergiearmutsG.Indikatoren in
/-- **Frage:** In Österreich liegt mein Haushaltseinkommen unter der Armutsgefährdungsschwelle, und ich gebe 15 % davon für Energie aus. Gelte ich als energiearm?
    **Antwort:** Das ist offen. Der Energiekostenanteil allein entscheidet nicht, ob Sie energiearm sind; er ist nur ein Indikator (§ 5 Abs 1 Z 1 lit c). Bei 15 % ist der Text nicht eindeutig (über 10 % oder über 15 %). Über 15 % erfüllt der Anteil den Indikator, bis 10 % nicht; daneben können lit a oder lit b gelten. -/
theorem frage_anteil_offen :
    anteilC ⟨10000, 1500, 1500, 0, 0⟩ = .offen ∧ anteilC ⟨10000, 1501, 1501, 0, 0⟩ = .ja ∧ anteilC ⟨10000, 1000, 1000, 0, 0⟩ = .nein := by
  decide

/-! ## KWK-Gesetz: Effizienz und Zuschuss -/

open AustrianLawLean.KWKG.Effizienz in
/-- **Frage:** In Österreich verbraucht meine KWK-Anlage im Monat 30 000 kWh Brennstoff, gibt 20 000 kWh Wärme an das Fernwärmenetz ab und speist 6 000 kWh Strom ein. Erfüllt sie das Effizienzkriterium?
    **Antwort:** Ja, für diesen Monat. Die Rechnung 2/3 · W/B + E/B = 2/3 · 2/3 + 0,2 ≈ 0,64 liegt über 0,6 (§ 8 Abs 2 KWK-Gesetz). Ob die Anlage neu ist und keine andere Förderung hat, ist eine eigene Frage (§ 2, § 5). -/
theorem frage_effizienz :
    (Monat.mk 20000 30000 6000).erfuellt = some true := by
  decide

open AustrianLawLean.KWKG.Foerderung in
/-- **Frage:** In Österreich habe ich am 1. März 2011 eine Zusicherung nach dem KWK-Gesetz in der Fassung von 2009 erhalten. Meine Anlage geht am 2. März 2015 in Betrieb. Die Frist wurde nicht verlängert. Verfällt die Zusicherung?
    **Antwort:** Das ist offen. Die Vier-Jahres-Frist endete am 1. März 2015, einem Sonntag. Rückt das Ende auf Montag, den 2. März, ist die Anlage noch rechtzeitig; ob das gilt, lässt das Gesetz offen (§ 11 Abs 4 KWK-Gesetz, § 903 ABGB). Am 1. März 2015 selbst in Betrieb gegangen, wäre die Zusicherung nicht verfallen. -/
theorem frage_kwk_verfall :
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 1⟩ .nein .ja = some .nein ∧
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 2⟩ .nein .ja = some .offen := by
  decide

end AustrianLawLean.Fragen.EnergiearmutKwk
