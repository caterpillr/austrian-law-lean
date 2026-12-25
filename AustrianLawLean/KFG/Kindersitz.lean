/-!
# Kindersicherung im Auto (§ 106 Abs 5 KFG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. KFG 1967 (Gesetzesnummer `10011384`): § 106 (`NOR40251915`).

* **§ 106 Abs 5 (Z 1 und 2):** „Der Lenker hat dafür zu sorgen, dass Kinder bis zur Vollendung des 14. Lebensjahres, die 1. 135 cm und
  größer sind, auf einem Sitzplatz eines Kraftfahrzeuges, der mit einem Sicherheitsgurt ausgerüstet ist, nur befördert werden, wenn
  sie den Sicherheitsgurt bestimmungsgemäß gebrauchen, 2. kleiner als 135 cm sind, in Kraftwagen, ausgenommen Fahrzeuge der Klassen M2
  und M3, nur befördert werden, wenn dabei geeignete, der Größe und dem Gewicht der Kinder entsprechende Rückhalteeinrichtungen
  verwendet werden“.

## Nicht modelliert

Busse (Z 3), die Ausnahmen des Abs 6 (etwa Taxi), die Sitzbank ohne Gurt und die Zahl der Plätze.

* @nicht-modelliert 10011384/p106/abs1: Sicherheit und Personenzahl bei der Beförderung
* @nicht-modelliert 10011384/p106/abs2: Gurtpflicht und Mitverschulden
* @nicht-modelliert 10011384/p106/abs3: Ausnahmen von der Gurtpflicht
* @nicht-modelliert 10011384/p106/abs4: Hinweis auf die Gurtpflicht im Omnibus
* @nicht-modelliert 10011384/p106/abs5/z3: Kinder in Omnibussen außerhalb des Linienverkehrs
* @nicht-modelliert 10011384/p106/abs5/s1: Fahrzeuge ohne Sicherheitssysteme und Front-Airbag
* @nicht-modelliert 10011384/p106/abs6: Ausnahmen von Abs 5 (etwa Taxi und Rettung), nur zitiert
* @nicht-modelliert 10011384/p106/abs7: Sturzhelmpflicht
* @nicht-modelliert 10011384/p106/abs8: Ausnahmen von der Sturzhelmpflicht
* @nicht-modelliert 10011384/p106/abs9: Feststellung einer körperlichen Beeinträchtigung
* @nicht-modelliert 10011384/p106/abs10: Schülertransporte
* @nicht-modelliert 10011384/p106/abs10a: Doppelstock-Omnibusse
* @nicht-modelliert 10011384/p106/abs11: Beförderung auf Ladeflächen und Zugmaschinen
* @nicht-modelliert 10011384/p106/abs12: Beförderung auf Krafträdern
* @nicht-modelliert 10011384/p106/abs13: Beförderung mit Anhängern
* @nicht-modelliert 10011384/p106/abs14: Ausnahmebewilligungen für Anhänger
* @nicht-modelliert 10011384/p106/abs15: Heeresfahrzeuge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 106 Abs 5 KFG, Kindersitz | `kind_ohne_sitz`

namespace AustrianLawLean.KFG.Kindersitz

/-- Was der Lenker im Pkw verlangen muss. -/
inductive Sicherung
  | rueckhalteeinrichtung
  | gurt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 106 Abs 5 Z 1 und 2: die Sicherung im Pkw nach Alter (vollendete Lebensjahre) und Körpergröße in Zentimetern.
`nichtGeregelt` heißt nur: nicht nach Abs 5; die Gurtpflicht Erwachsener steht in Abs 2.
@key 10011384/p106/abs5/satz1, 10011384/p106/abs5/z1, 10011384/p106/abs5/z2 -/
def sicherung (alter groesseCm : Nat) : Sicherung :=
  if 14 ≤ alter then .nichtGeregelt
  else if 135 ≤ groesseCm then .gurt
  else .rueckhalteeinrichtung

/-- Unter 14 ist immer eine Sicherung verlangt, ab 14 sagt Abs 5 nichts. -/
theorem kind_ohne_sitz (a g : Nat) : sicherung a g = .nichtGeregelt ↔ 14 ≤ a := by
  unfold sicherung
  by_cases h : 14 ≤ a
  · simp [h]
  · by_cases hg : 135 ≤ g <;> simp [h, hg]

/-- Die Größe 135 cm entscheidet. -/
theorem kindersitz_groesse_grenze : sicherung 8 134 = .rueckhalteeinrichtung ∧ sicherung 8 135 = .gurt := by decide

end AustrianLawLean.KFG.Kindersitz
