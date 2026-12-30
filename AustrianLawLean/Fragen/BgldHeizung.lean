import AustrianLawLean.BgldHKV.Strafen

/-!
# Fragen zur Heizung im Burgenland

Alltagsfragen zum Burgenländischen Heizungs- und Klimaanlagengesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BgldHeizung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldHKV.Feuerungsanlagen
open AustrianLawLean.BgldHKV.Maengel

/-- **Sie haben im Burgenland eine Gasheizung mit 15 kW. Müssen Sie sie jedes Jahr überprüfen lassen?** Nein. Alle vier Jahre
genügt; erst ab 26 kW sind es zwei Jahre (§ 27 Abs 1 Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_gasheizung : einfachAbstand musterGasheizung ⟨2027, 1, 1⟩ = .jahre 4 := by decide

/-- **Sie haben in Ihrem Haus im Burgenland einen neuen Heizkessel in Betrieb genommen. Haben Sie für die Meldung sechs Wochen Zeit?** Nein. Sie
haben vier Wochen ab der Inbetriebnahme; melden Sie an die zuständige Rauchfangkehrerin oder den zuständigen Rauchfangkehrer (§ 23 Abs 2
Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_bgldheizung_meldung : binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 4, 19⟩ = .nein := by decide +kernel

/-- **Bei Ihrer Heizung mit weniger als 100 kW im Burgenland werden die Abgasgrenzwerte nicht eingehalten. Haben Sie ein halbes Jahr Zeit zur Sanierung?**
Nein. Zunächst haben Sie höchstens acht Wochen ab der Feststellung. Muss die Anlage erneuert werden, kann die Behörde später mit
Bescheid länger Zeit geben (§ 32 Abs 1 und 5a Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_sanierung : sanierungRechtzeitig 20000 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein := by decide +kernel

/-- **Darf die Behörde Ihre Heizung im Burgenland mitten in der Heizsaison sperren, weil Sie die Frist versäumt haben?** Nein, solange
keine Gefahr im Verzug ist (§ 32 Abs 6 Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_heizsaison : verbotNachAbsatz6 true true .nein ⟨2027, 1, 1⟩ = .nein := by decide

/-- **Ihr Heizkessel mit 80 kW in Ihrem Haus im Burgenland muss erneuert werden und überschreitet die Grenzwerte nur wenig. Kann die
Behörde Ihnen bis zu drei Jahre Zeit geben?** Ja, wenn die Emissionsgrenzwerte um höchstens 100 % und die Abgasverluste um höchstens
20 % überschritten sind (§ 32 Abs 5a Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_bgldheizung_drei_jahre : hoechstfrist musterKessel ⟨2027, 1, 1⟩ = .dreiJahre := by decide

/-- **Ihre Wärmepumpe im Burgenland ist zu laut und bereitet auch das Warmwasser. Gilt die Frist von acht Wochen aus dem Bescheid
wegen Lärm?** Nein, diese Regel gilt für eine solche Wärmepumpe nicht (§ 35a Abs 4 Burgenländisches Heizungs- und Klimaanlagengesetz). -/
theorem frage_laerm : laermFristTage true ⟨2027, 1, 1⟩ = none := by decide

end AustrianLawLean.Fragen.BgldHeizung
