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

/-- **Frage:** Muss eine Betriebsansiedlung mit 10 000 m2 Grund- und Geschoßfläche die Verkehrsanschlussabgabe
    zahlen, auch wenn dort viele Kunden hinkommen?
    **Antwort:** Nein, § 32 Abs 2 verlangt „mehr als 10 000 m2“; bei genau 10 000 m2 greift die Abgabe nicht. -/
theorem frage_schwelle_10000 :
    Betriebsansiedlung.abgabeFaehig { flaecheM2 := 10000, kundenstrom := .ja } = .nein := by
  decide

/-- **Frage:** Ist für eine Anlage mit 10 001 m2 seit 1. Jänner 2002 der Mindestbetrag je Kalendermonat
    genau 700,07 Euro?
    **Antwort:** Ja, § 34 verlangt mindestens 7 Cent je Quadratmeter und Kalendermonat; das sind 70 007 Cent. -/
theorem frage_mindest_10001 : mindestMonatCent { jahr := 2026, monat := 12, tag := 29 } 10001 = some 70007 := by
  decide

/-- **Frage:** Zählen zwei Hallen zu je 6 000 m2 für die Schwelle als 12 000 m2, wenn sie eine Gesamtanlage nach
    § 32 Abs 3 lit a bilden, und viele Kunden anziehen?
    **Antwort:** Ja, wenn sie eine Einheit bilden (Lesart zu § 32 Abs 3 lit a, Naheverhältnis); ob die Abgabe dann
    anfällt, hängt zusätzlich am Gemeindebeschluss (§ 32 Abs 1) und an § 35 Abs 2. -/
theorem frage_gesamtanlage :
    Betriebsansiedlung.abgabeFaehig { flaecheM2 := 6000 + 6000, kundenstrom := .ja } = .ja := by
  decide

/-! ## Straßentunnel-Sicherheitsgesetz -/

/-- **Frage:** Ist ein Tunnel von genau 500 m auf einer Bundesstraße A vom Straßentunnel-Sicherheitsgesetz erfasst?
    **Antwort:** Nein, § 1 erfasst nur Tunnel mit „mehr als 500 m“ auf Bundesstraßen A oder S. -/
theorem frage_tunnel_500 : gilt { jahr := 2026, monat := 12, tag := 29 } .bundesstrasseA [500] = some false := by
  decide

/-- **Frage:** Ein Tunnel im Verlauf einer Bundesstraße S hat zwei Röhren mit 480 m und 520 m. Zählt er für das Gesetz als 520 m?
    **Antwort:** Ja, § 2 Z 1 nimmt den längsten Fahrstreifen, also 520 m, und ist damit erfasst. -/
theorem frage_tunnel_roehren : gilt { jahr := 2026, monat := 12, tag := 29 } .bundesstrasseS [480, 520] = some true := by
  decide

/-- **Frage:** Ist eine Sperre von 59 Minuten für Unfallbergung eine erhebliche Störung im Sinne des § 2 Z 6?
    **Antwort:** Nein, eine Sperre von weniger als einer Stunde ist jedenfalls kein unvorhersehbares Ereignis (Lesart: das gilt auch
    für die Sperre nach einem Unfall). -/
theorem frage_sperre_59 :
    erheblicheStoerung { jahr := 2026, monat := 12, tag := 29 } (ereignis .ja .ja .nein false (some 59)) = some .nein := by
  decide

/-- **Frage:** Darf ein Tunnel-Manager, der ohne Genehmigung baut, mit einer Geldstrafe über 3 000 Euro belangt werden?
    **Antwort:** Nein, § 14 Abs 1 lit a nennt eine Geldstrafe „bis zu Euro 3 000“, also höchstens 3 000 Euro. Ist die Tat
    gerichtlich strafbar, gilt § 14 nicht. -/
theorem frage_geldstrafe_bau : geldstrafe { jahr := 2026, monat := 12, tag := 29 } .z2 .nein = .hoechstens 3000 := by
  decide

end AustrianLawLean.Fragen.OeffisBahn1
