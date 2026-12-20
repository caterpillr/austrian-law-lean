import AustrianLawLean.ElAbgG.Jahresabrechnung

/-! # Strom im Grenzbereich der Jahresabgabe

Keine Rechtsauskunft. Fiktiver Jahresfall 2026 nach § 4 und § 5 Abs 6 und 7
ElAbgG und § 204 BAO. Zwölf Monate zu je 508 kWh zum allgemeinen Satz,
keine Gutschriften oder Abzüge. Würde die Summe gerundeter Monatswerte
dieselbe Entscheidung ergeben wie die einmal gerundete Jahresmenge?

## Befund

Die Summe überschreitet die Grenze um vier Cent. Die Jahresrechnung
bleibt einen Cent darunter. Die beiden Werte dienen dem Modellvergleich.
Die Gegenrechnung ist keine zweite Zahlungsempfehlung. Das Modell rundet die Jahressumme einmal
(`Stromabrechnung.abrechnung`); wer jeden Monat einzeln rundet und addiert, kommt über die
Grenze und müsste 50,04 Euro erheben. Das Modell folgt Annahme 5 in `ElAbgG.Abgabe`: Die
kaufmännische Rundung nach § 204 BAO gilt für den selbstberechneten Abgabenbetrag, also die Summe, nicht für den einzelnen Posten.
-/
-- Modultabelle: Jahresgrenze der Elektrizitätsabgabe | `stromJahresgrenze`

namespace AustrianLawLean.Faelle.Stromgrenze

open AustrianLawLean.Stromabrechnung AustrianLawLean.Energieabgaben.Gemeinsam

/-- Zwölf Monate zu je 508 kWh zum allgemeinen Satz. -/
def verbrauch : List Monat := List.replicate 12 ⟨508,0,0⟩

/-- Der Rundungszeitpunkt ändert hier die Seite der 50-Euro-Grenze: Monat für Monat gerundet sind es 12 mal 4,17 Euro gleich
    50,04 Euro, die einmal gerundete Jahressumme ist 49,99 Euro und wird nicht erhoben. -/
theorem stromJahresgrenze :
    (millicent ⟨2026, 1⟩ ⟨508,0,0⟩).map (fun m => 12 * inCentGerundet m) = some 5004 ∧
    (millicent ⟨2026, 1⟩ ⟨508,0,0⟩).map (fun m => inCentGerundet (12 * m)) = some 4999 ∧
    abrechnung .abzugVorGrenze 2026 verbrauch false 0 = .abgabe .nichtErhoben 0 := by
  decide +kernel

end AustrianLawLean.Faelle.Stromgrenze
