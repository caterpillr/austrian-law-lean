import AustrianLawLean.OePNRV.Verkehrsanschlussabgabe
import AustrianLawLean.StrassentunnelSG.Geltung
import AustrianLawLean.StrassentunnelSG.Strafen

/-!
# Fragen: Nahverkehr und Straßentunnel

Beispielfragen an die Module der Verkehrsanschlussabgabe (ÖPNRV-G 1999 §§ 32 bis 35) und des
Straßentunnel-Sicherheitsgesetzes (§§ 1, 2 Z 1, 2 Z 5, 2 Z 6, 14). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OeffisBahn1

open AustrianLawLean.OePNRV.Verkehrsanschluss
open AustrianLawLean.StrassentunnelSG.Geltung
open AustrianLawLean.StrassentunnelSG.Strafen

/-! ## Verkehrsanschlussabgabe -/

/-- **Frage:** Müssen Sie in Österreich die Verkehrsanschlussabgabe zahlen, wenn Ihr Betrieb genau 10 000 m² Grund- und
Geschoßfläche hat und viele Kunden anzieht?
**Antwort:** Nein. Die Abgabe setzt „mehr als 10 000 m2“ voraus (§ 32 Abs 2 ÖPNRV-G 1999). -/
theorem frage_schwelle_10000 :
    Betriebsansiedlung.abgabeFaehig { flaecheM2 := 10000, kundenstrom := .ja } = .nein := by
  decide

/-- **Frage:** Wie hoch ist in Österreich der Mindestbetrag je Kalendermonat, wenn Ihr Betrieb 10 001 m² hat und die
Verkehrsanschlussabgabe erhoben wird?
**Antwort:** 700,07 Euro. Das Gesetz verlangt mindestens 7 Cent je Quadratmeter und Kalendermonat (§ 34 ÖPNRV-G 1999). -/
theorem frage_mindest_10001 : mindestMonatCent { jahr := 2026, monat := 12, tag := 29 } 10001 = some 70007 := by
  decide

/-- **Frage:** Zählen in Österreich Ihre zwei Hallen zu je 6 000 m² zusammen, wenn sie eine Gesamtanlage bilden und viele
Kunden anziehen?
**Antwort:** Ja, wenn die Hallen durch ihr Naheverhältnis eine Einheit bilden, dann ist die Schwelle überschritten (§ 32 Abs 3
lit a ÖPNRV-G 1999). Zahlen müssen Sie die Abgabe aber nur, wenn die Gemeinde sie beschlossen hat und keine Ausnahme greift. -/
theorem frage_gesamtanlage :
    Betriebsansiedlung.abgabeFaehig { flaecheM2 := 6000 + 6000, kundenstrom := .ja } = .ja := by
  decide

/-! ## Straßentunnel-Sicherheitsgesetz -/

/-- **Frage:** Gilt in Österreich das Straßentunnel-Sicherheitsgesetz für einen Tunnel von genau 500 m auf einer
Bundesstraße A, den Sie durchfahren?
**Antwort:** Nein. Erfasst sind nur Tunnel mit „mehr als 500 m“ auf Bundesstraßen A oder S (§ 1). -/
theorem frage_tunnel_500 : gilt { jahr := 2026, monat := 12, tag := 29 } .bundesstrasseA [500] = some false := by
  decide

/-- **Frage:** Ein Tunnel einer Bundesstraße S in Österreich hat zwei Röhren mit 480 m und 520 m. Gilt für ihn das
Straßentunnel-Sicherheitsgesetz?
**Antwort:** Ja. Maßgeblich ist der längste Fahrstreifen, hier 520 m (§ 2 Z 1). -/
theorem frage_tunnel_roehren : gilt { jahr := 2026, monat := 12, tag := 29 } .bundesstrasseS [480, 520] = some true := by
  decide

/-- **Frage:** Ist in Österreich eine Sperre von 59 Minuten nach einem Unfall in einem Straßentunnel, die Sie erleben, eine
erhebliche Störung?
**Antwort:** Nein. Eine Sperre von weniger als einer Stunde ist jedenfalls kein unvorhersehbares Ereignis (§ 2 Z 6). Das gilt nach
dieser Lesart auch für eine Sperre nach einem Unfall. -/
theorem frage_sperre_59 :
    erheblicheStoerung { jahr := 2026, monat := 12, tag := 29 } (ereignis .ja .ja .nein false (some 59)) = some .nein := by
  decide

/-- **Frage:** Kann Ihnen als Tunnel-Manager in Österreich eine Geldstrafe von mehr als 3 000 Euro drohen, wenn Sie ohne
Genehmigung bauen?
**Antwort:** Nein, das Gesetz nennt eine Geldstrafe „bis zu Euro 3 000“ (§ 14 Abs 1 lit a Straßentunnel-Sicherheitsgesetz). Ist die
Tat gerichtlich strafbar, gilt diese Bestimmung nicht. -/
theorem frage_geldstrafe_bau : geldstrafe { jahr := 2026, monat := 12, tag := 29 } .z2 .nein = .hoechstens 3000 := by
  decide

end AustrianLawLean.Fragen.OeffisBahn1
