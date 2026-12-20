import AustrianLawLean.ElAbgG.Jahresabrechnung

/-! # Strom im Grenzbereich der Jahresabgabe

Keine Rechtsauskunft. Fiktiver Jahresfall 2026 nach § 4 und § 5 Abs. 4 und 6
ElAbgG und § 204 BAO. Zwölf Monate zu je 508 kWh zum allgemeinen Satz,
keine Gutschriften oder Abzüge. Würde die Summe gerundeter Monatswerte
dieselbe Entscheidung ergeben wie die einmal gerundete Jahresmenge?

## Befund

Die Summe überschreitet die Grenze um vier Cent. Die Jahresrechnung
bleibt einen Cent darunter. Die beiden Werte dienen dem Modellvergleich.
Die Gegenrechnung ist keine zweite Zahlungsempfehlung.
-/
-- Modultabelle: Jahresgrenze der Elektrizitätsabgabe | `stromJahresgrenze`

namespace AustrianLawLean.Faelle.Stromgrenze

open AustrianLawLean.Stromabrechnung

def verbrauch : List Monat := List.replicate 12 ⟨508,0,0⟩

/-- Der Rundungszeitpunkt ändert hier die Seite der 50-Euro-Grenze. -/
theorem stromJahresgrenze :
    (verbrauch.map (fun m => cent (millicent m))).sum = 5004 ∧
    cent (verbrauch.map millicent).sum = 4999 ∧
    abrechnung 2026 verbrauch false 0 = some (.nichtErhoben,0) := by decide

end AustrianLawLean.Faelle.Stromgrenze
