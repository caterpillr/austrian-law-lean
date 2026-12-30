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
/-- **Frage:** Sie leben allein in Österreich. Ihr Richtsatz für die Ausgleichszulage liegt bei 1 000 Euro im Monat, Ihr Nettoeinkommen bei 1 120 Euro. Gelten Sie nach dem Energiearmuts-Definitions-Gesetz als schutzbedürftig?
    **Antwort:** Ja, denn bis zu 12 % über dem Richtsatz sind erlaubt; ein Cent mehr wäre zu viel. Das gilt seit 1. April 2026. Ob eine Förderung diesen Begriff verwendet, ist freigestellt (§ 7 Abs 1). Den Nachweis regelt § 8. -/
theorem frage_schutz :
    schutzbeduerftig ⟨112000, 100000⟩ = true ∧ schutzbeduerftig ⟨112001, 100000⟩ = false := by
  decide

open AustrianLawLean.EnergiearmutsG.Schutz in
/-- **Frage:** Sie leben in Österreich: Ihr Nettoeinkommen liegt bei 1 500 Euro, Ihr Richtsatz bei 1 000 Euro. Sind Sie wenigstens förderungswürdig?
    **Antwort:** Ja, förderungswürdig, aber nicht schutzbedürftig. Die Grenze ist der zweifache Richtsatz plus 12 %, hier also 2 240 Euro (§ 7 Abs 1 Z 2, seit 1. April 2026). Ob eine Förderung Sie berücksichtigt, steht in deren Bedingungen. -/
theorem frage_energie_foerderung :
    schutzbeduerftig ⟨150000, 100000⟩ = false ∧ foerderungswuerdig ⟨150000, 100000⟩ = true := by
  decide

/-! ## Energiearmut: objektive Indikatoren -/

open AustrianLawLean.EnergiearmutsG.Indikatoren in
/-- **Frage:** In Österreich liegt Ihr Haushaltseinkommen unter der Armutsgefährdungsschwelle, und Sie geben 15 % davon für Energie aus. Gelten Sie als energiearm?
    **Antwort:** Das ist offen. Der Anteil ist nur ein Indikator, und bei genau 15 % ist der Text nicht eindeutig (§ 5 Abs 1 Z 1 lit c). Über 15 % ist der Indikator erfüllt, bis 10 % nicht. Daneben können die lit a oder b gelten. -/
theorem frage_anteil_offen :
    anteilC ⟨10000, 1500, 1500, 0, 0⟩ = .offen ∧ anteilC ⟨10000, 1501, 1501, 0, 0⟩ = .ja ∧ anteilC ⟨10000, 1000, 1000, 0, 0⟩ = .nein := by
  decide

/-! ## KWK-Gesetz: Effizienz und Zuschuss -/

open AustrianLawLean.KWKG.Effizienz in
/-- **Frage:** Ihre österreichische KWK-Anlage verbraucht im Monat 30 000 kWh Brennstoff, liefert 20 000 kWh Wärme ins Fernwärmenetz und speist 6 000 kWh Strom ein. Erfüllt sie das Effizienzkriterium?
    **Antwort:** Ja, für diesen Monat: Die Kennzahl ist rund 0,64 und liegt über 0,6 (§ 8 Abs 2 KWK-Gesetz). Ob es dafür Geld gab, ist eine eigene Frage: Nach 2020 gibt es keinen neuen Zuschuss mehr (§ 13 Abs 4). -/
theorem frage_effizienz :
    (Monat.mk 20000 30000 6000).erfuellt = some true := by
  decide

open AustrianLawLean.KWKG.Foerderung in
/-- **Frage:** Sie haben in Österreich am 1. März 2011 eine Zusicherung nach dem KWK-Gesetz in der Fassung von 2009 erhalten, die Frist wurde nicht verlängert. Ihre Anlage geht am 2. März 2015 in Betrieb. Verfällt die Zusicherung?
    **Antwort:** Das ist offen. Die vier Jahre endeten am Sonntag, 1. März 2015; rückt das Ende auf Montag, sind Sie rechtzeitig. Ob das gilt, lässt das Gesetz offen (§ 11 Abs 4 KWK-Gesetz, § 903 ABGB). Am 1. März selbst wäre die Zusicherung nicht verfallen. -/
theorem frage_kwk_verfall :
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 1⟩ .nein .ja = some .nein ∧
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 2⟩ .nein .ja = some .offen := by
  decide

end AustrianLawLean.Fragen.EnergiearmutKwk
