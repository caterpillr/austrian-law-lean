/-!
# Pflegefreistellung: die Altersgrenzen beim Kind (§ 16 UrlG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Urlaubsgesetz (Gesetzesnummer `10008376`): § 16 (`NOR40255835`).

* **§ 16 Abs 1 Z 3:** „wegen der Begleitung seines erkrankten Kindes (Wahl- oder Pflegekindes) oder eines im gemeinsamen Haushalt lebenden
  leiblichen Kindes des anderen Ehegatten, des eingetragenen Partners oder Lebensgefährten bei einem stationären Aufenthalt in einer
  Heil- und Pflegeanstalt, sofern das Kind das zehnte Lebensjahr noch nicht vollendet hat“.
* **§ 16 Abs 2:** eine weitere Woche „wegen der notwendigen Pflege seines im gemeinsamen Haushalt lebenden erkrankten Kindes (Wahl- oder
  Pflegekindes) oder im gemeinsamen Haushalt lebenden leiblichen Kindes des anderen Ehegatten oder eingetragenen Partners oder
  Lebensgefährten, welches das zwölfte Lebensjahr noch nicht überschritten hat“. Ob „überschritten“ den zwölften Geburtstag
  einschließt, ist hier nicht entschieden.

## Nicht modelliert

Die übrigen Gründe (Abs 1 Z 1 und 2), der gemeinsame Haushalt, der Verbrauch der ersten Woche und Abs 3 bis 5.

* @nicht-modelliert 10008376/p16/abs1/z1: Pflege eines nahen Angehörigen, ohne eigene Altersgrenze
* @nicht-modelliert 10008376/p16/abs1/z2: Betreuung des Kindes bei Ausfall der Betreuungsperson
* @nicht-modelliert 10008376/p16/abs3: Verbrauch von Urlaub nach Erschöpfung des Anspruchs
* @nicht-modelliert 10008376/p16/abs4: Anspruch des nicht im Haushalt lebenden Elternteils (nur zitiert)
* @nicht-modelliert 10008376/p16/abs5: Kündigungsanfechtung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 UrlG, Alter des Kindes | `spital_ab10_nein`, `zusatz_grenze`

namespace AustrianLawLean.UrlG.Pflegefreistellung

/-- § 16 Abs 1 Z 3: Begleitung ins Spital nur, solange das Kind unter 10 ist.
@key 10008376/p16/abs1/z3, 10008376/p16/abs1/satz1, 10008376/p16/abs1/s1 -/
def begleitungSpital (kindAlter : Nat) : Bool := decide (kindAlter < 10)

/-- § 16 Abs 2: die weitere Woche für das kranke Kind, nach dem Alter in vollendeten Jahren. Unter 12 `some true`, mit 12 offen
(`none`, „noch nicht überschritten“), ab 13 `some false`.
@key 10008376/p16/abs2 -/
def weitereWoche (kindAlter : Nat) : Option Bool :=
  if kindAlter < 12 then some true else if kindAlter = 12 then none else some false

theorem spital_ab10_nein (n : Nat) : begleitungSpital n = false ↔ 10 ≤ n := by
  simp [begleitungSpital]

theorem zusatz_grenze : weitereWoche 11 = some true ∧ weitereWoche 12 = none ∧ weitereWoche 13 = some false := by decide

end AustrianLawLean.UrlG.Pflegefreistellung
