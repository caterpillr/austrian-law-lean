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
/-- **Frage:** Ich forste eine bisher landwirtschaftlich genutzte Wiese an und stehe dabei 5 Meter von der
Grenze des Nachbarn entfernt. Muss ich zehn Meter freilassen? (Tirol, § 6 Abs 1)
**Antwort:** Ja, wenn der Bewuchs freiwillig und nicht in Erfüllung einer Pflicht gepflanzt wurde. Die
Pflichtaufforstung nach Gesetz, Verordnung oder Bescheid ist ausgenommen, eine Ersatzaufforstung nicht. -/
theorem frage_zehn_meter :
    mindestabstandVerletzt { musterGrundflaeche with abstandCm := 500 } = true := by
  decide

open AustrianLawLean.TirFeldSchG.Feldschutz in
/-- **Frage:** Wie lange kann die Bezirksverwaltungsbehörde den Wald an der Grenze noch wegschaffen lassen,
wenn die Aufforstung 61 Monate zurückliegt? (Tirol, § 7 Abs 4 lit a)
**Antwort:** Nein, nach 60 vollendeten Monaten darf kein Beseitigungsauftrag mehr erteilt werden. -/
theorem frage_fuenf_jahre :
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
/-- **Frage:** Wie hoch kann die Geldstrafe für einen Verstoß gegen das Ausbringungsverbot ausfallen?
(Burgenland, § 15 Abs 1 lit c) **Antwort:** Ja, bis zu 7.300 Euro, mindestens 145 Euro: 730 000 Cent liegt im
Rahmen, 730 001 Cent nicht. Ob für einen Fall wirklich der Höchstbetrag gilt, entscheidet die Behörde. -/
theorem frage_strafe_abs1 :
    strafeImRahmen rahmenAbs1 730000 = true ∧ strafeImRahmen rahmenAbs1 730001 = false := by
  decide

end AustrianLawLean.Fragen.FeldschutzBoden
