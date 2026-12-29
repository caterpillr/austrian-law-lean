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
/-- **Frage:** Ich forste eine bisher landwirtschaftlich genutzte Wiese auf und pflanze 5 Meter von der Grenze zu
fremdem landwirtschaftlichem Grund entfernt. Muss ich zehn Meter freilassen? (Tirol, § 6 Abs 1)
**Antwort:** Ja, wenn die Grenze zu fremdem landwirtschaftlichem Grund verläuft. Ausgenommen ist nur eine
Aufforstung in Erfüllung einer Pflicht nach Gesetz, Verordnung oder Bescheid, und zwar nicht als Ersatzaufforstung. -/
theorem frage_zehn_meter :
    mindestabstandVerletzt { musterGrundflaeche with abstandCm := 500 } = true := by
  decide

open AustrianLawLean.TirFeldSchG.Feldschutz in
/-- **Frage:** Darf die Bezirksverwaltungsbehörde, wenn die Aufforstung 61 Monate zurückliegt, noch die
Beseitigung des Bewuchses anordnen? (Tirol, § 7 Abs 4 lit a)
**Antwort:** Nein, nach 60 vollendeten Monaten darf kein Beseitigungsauftrag mehr erteilt werden. -/
theorem frage_feldschutzboden_fuenf_jahre :
    auftragAusgeschlossen { musterBewuchsstand with aufforstungMonate := some 61 } = true := by
  decide

/-! ## Burgenland: Bodenschutzgesetz -/

open AustrianLawLean.BgldBodSchG.Bodenschutz in
/-- **Frage:** Darf ich auf einer Wiese Klärschlamm ausbringen, der nicht hygienisiert ist? (Burgenland, § 7
Abs 3) **Antwort:** Nein, auf Wiesen und Weiden ist nur hygienisierter Klärschlamm und Müllkompost erlaubt. -/
theorem frage_wiese_klaerschlamm :
    aufbringungVerboten .klaerschlamm false { musterFlaeche with wiese := true } = true := by
  decide

open AustrianLawLean.BgldBodSchG.Bodenschutz in
/-- **Frage:** Darf eine Geldstrafe von 7.300 Euro für einen Verstoß gegen das Ausbringungsverbot nach § 7 verhängt
werden? (Burgenland, § 15 Abs 1 lit c) **Antwort:** Ja, 7.300 Euro ist der Höchstbetrag des Abs 1; 7.300,01 Euro
sind nicht zulässig. -/
theorem frage_strafe_abs1 :
    strafeImRahmen rahmenAbs1 730000 = true ∧ strafeImRahmen rahmenAbs1 730001 = false := by
  decide

end AustrianLawLean.Fragen.FeldschutzBoden
