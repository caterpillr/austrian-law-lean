import AustrianLawLean.PakStG.SteuerAllaussagen

/-!
# Fragen: Paketsteuer, für alle Fälle

Beispielfragen an `PakStG.SteuerAllaussagen` (Ergänzung zu `PakStG.Steuer`, §§ 2 bis 3 und 17 PakStG). Die Antworten gelten im Modell (siehe Dateikopf der Module); Beträge und Bestellungen sind frei gewählte Beispielwerte.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Paketsteuer

open AustrianLawLean.PakStG.Steuer
open AustrianLawLean.PakStG.SteuerAllaussagen

/-- **Frage:** Ein großer Versandhändler hat drei Bestellungen mit 1, 3 und 2 Paketen zugestellt. Spart er Steuer, wenn er die Steuer je Bestellung statt je Paket berechnet?
    **Antwort:** Ja. Nach § 3 Abs 2 PakStG kann er die Steuer je Bestellung berechnen: 3 Bestellungen mal 2 Euro = 6 Euro statt 6 Pakete mal 2 Euro = 12 Euro. Die Ersparnis ist 2 Euro für jedes Paket, das über das erste
    seiner Bestellung hinausgeht (hier 3 Pakete, `steuer_ersparnis`). Nur wenn keine Bestellung mehr als ein Paket umfasst, kostet beides dasselbe (`steuer_gleich_gdw`). Die Wahl gilt für alle Bestellungen
    des Erklärungszeitraums. -/
theorem frage_je_bestellung_sparen :
    steuer .jePaket [1, 3, 2] = 1200 ∧ steuer .jeBestellung [1, 3, 2] = 600 ∧ zusatzPakete [1, 3, 2] = 3 ∧
    steuer .jeBestellung [1, 3, 2] < steuer .jePaket [1, 3, 2] := by
  decide

/-- **Frage:** Ein Onlinehändler stellt ausschließlich Einzelpakete zu (jede Bestellung ein Paket). Lohnt sich für ihn die Wahl der Berechnung je Bestellung?
    **Antwort:** Nein, sie bringt ihm nichts. Umfasst keine Bestellung mehr als ein Paket (Bestellungen ohne Zustellung zählen nicht), ist die Steuer je Bestellung gleich der Steuer je Paket
    (`steuer_gleich_gdw`); schon eine einzige Bestellung mit zwei Paketen macht die Wahl je Bestellung aber billiger (`steuer_echt_billiger`). -/
theorem frage_einzelpakete :
    steuer .jeBestellung [1, 1, 0, 1] = steuer .jePaket [1, 1, 0, 1] ∧
    steuer .jeBestellung [1, 2, 1] < steuer .jePaket [1, 2, 1] := by
  decide

/-- **Frage:** Eine Plattform setzte im Vorjahr 40 Millionen Euro mit eigenen Paketen und 60 Millionen Euro mit Paketen anderer Händler um, die sie über ihren Marktplatz vermittelte. Ist sie Versandhändler im Sinn der Paketsteuer?
    **Antwort:** Nein, im Modell nicht: Zusammen sind es genau 100 Millionen Euro, und die Schwelle muss überschritten sein (§ 2 Abs 4 PakStG). Ein Cent mehr genügt (`versandhaendler_kipp`).
    Für die Schwelle zählt nur die Summe, nicht die Aufteilung zwischen eigenen und unterstützten Umsätzen (`versandhaendler_nur_summe`; Lesart des Moduls `PakStG.Steuer`: Umsätze, die sie durch die Schnittstelle unterstützt,
    gelten nach § 2 Abs 4 Satz 2 als von ihr ausgeführt). -/
theorem frage_plattform_schwelle :
    versandhaendler true 4000000000 6000000000 = false ∧ versandhaendler true 4000000001 6000000000 = true := by
  decide

/-- **Frage:** Meine Zahlung wurde im September 2026 vom Händler angenommen, die zwei Pakete kamen im Oktober 2026. Ist die Zustellung nach dem Paketsteuergesetz steuerpflichtig (Annahme: die Lieferung ist im Übrigen steuerbar; das Modell rechnet in Monaten)?
    **Antwort:** Nein. Das Gesetz ist auf Zustellungen anzuwenden, für die die Steuerschuld nach dem 30. September 2026 entsteht (§ 17 PakStG); die Schuld entsteht mit der Annahme der Zahlung (§ 5), also im September.
    Für jede Zahlung vor Oktober 2026 ist die Steuer null (`steuerDerZustellung_vor_inkrafttreten`). -/
theorem frage_zahlung_september :
    steuerDerZustellung 202609 beispielLieferung .jePaket [2] = 0 ∧ steuerDerZustellung 202610 beispielLieferung .jePaket [2] = 400 := by
  decide

end AustrianLawLean.Fragen.Paketsteuer
