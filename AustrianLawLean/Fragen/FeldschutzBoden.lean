import AustrianLawLean.TirFeldSchG.Feldschutz
import AustrianLawLean.BgldBodSchG.Bodenschutz

/-!
# Fragen: Feldschutz und Bodenschutz (Tirol, Burgenland)

Beispielfragen an die Module zum Tiroler Feldschutzgesetz 2000 und zum Burgenländischen Bodenschutzgesetz.
Die Antworten gelten im Modell (siehe Dateikopf der Module), in der Fassung ab den dort genannten Daten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeldschutzBoden

/-! ## Tirol: Feldschutzgesetz 2000 -/

open AustrianLawLean.TirFeldSchG.Feldschutz in
/-- **Frage:** Sie forsten in Tirol eine bisher landwirtschaftlich genutzte Wiese auf und pflanzen 5 Meter von der Grenze
zu fremdem landwirtschaftlichem Grund. Müssen Sie zehn Meter freilassen?
**Antwort:** Ja, wenn die Grenze zu fremdem landwirtschaftlichem Grund verläuft (§ 6 Abs 1 Tiroler Feldschutzgesetz).
Ausgenommen ist nur eine Aufforstung, zu der Sie durch Gesetz, Verordnung oder Bescheid verpflichtet sind, aber keine
Ersatzaufforstung. -/
theorem frage_zehn_meter :
    mindestabstandVerletzt ⟨2026, 12, 29⟩ { musterGrundflaeche with abstandCm := 500 } = some true := by
  decide

open AustrianLawLean.TirFeldSchG.Feldschutz in
/-- **Frage:** Ihre Aufforstung in Tirol liegt 61 Monate zurück. Darf die Bezirksverwaltungsbehörde Ihnen noch die
Beseitigung des Bewuchses auftragen?
**Antwort:** Nein, sobald fünf Jahre seit der Aufforstung verstrichen sind, darf kein Beseitigungsauftrag mehr erteilt
werden (§ 7 Abs 4 Tiroler Feldschutzgesetz). -/
theorem frage_feldschutzboden_fuenf_jahre :
    auftragAusgeschlossen ⟨2026, 12, 29⟩ { musterBewuchsstand with aufforstungMonate := some 61 } = some true := by
  decide

/-! ## Burgenland: Bodenschutzgesetz -/

open AustrianLawLean.BgldBodSchG.Bodenschutz in
/-- **Frage:** Dürfen Sie im Burgenland auf einer Wiese Klärschlamm ausbringen, der nicht hygienisiert ist?
**Antwort:** Nein, auf Wiesen und Weiden darf nur hygienisierter Klärschlamm oder Müllkompost ausgebracht werden
(§ 7 Abs 3 Burgenländisches Bodenschutzgesetz). -/
theorem frage_wiese_klaerschlamm :
    aufbringungVerboten ⟨2026, 12, 29⟩ .klaerschlamm false { musterFlaeche with wiese := true } = some true := by
  decide

open AustrianLawLean.BgldBodSchG.Bodenschutz in
/-- **Frage:** Kann Ihnen im Burgenland für einen Verstoß gegen ein Ausbringungsverbot eine Geldstrafe von 7.300 Euro
drohen?
**Antwort:** Ja, 7.300 Euro ist der Höchstbetrag (§ 15 Abs 1 Burgenländisches Bodenschutzgesetz). Mehr ist nicht
zulässig. -/
theorem frage_strafe_abs1 :
    strafeImRahmen rahmenAbs1 730000 = true ∧ strafeImRahmen rahmenAbs1 730001 = false := by
  decide

end AustrianLawLean.Fragen.FeldschutzBoden
