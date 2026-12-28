import AustrianLawLean.FeZG.Zuschuss

/-!
# Beträge der Fernsprechentgeltzuschussverordnung (FeZGV, §§ 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20001184`, Verordnung auf Grund des § 6 FeZG).
Modelliert sind allein die Beträge dieser Fassung. § 1 gilt in der Fassung ab 10. Jänner 2017 (`NOR40190113`, BGBl. II
Nr. 9/2017); § 2 Abs 1 gilt unverändert seit 1. Jänner 2002 (`NOR40024890`, BGBl. II Nr. 388/2001). Frühere Fassungen von
§ 1 (2011, BGBl. II Nr. 180/2011) sind nicht modelliert; der Modul gibt für frühere Tage keine Beträge aus.
Die Übergangsbestimmung § 3 nennt diese Fassungen und hat für die heutigen Beträge keine eigene Wirkung.

Zitate:
* **§ 1 FeZGV** (Auszug): „Dem einzelnen Anspruchsberechtigten steht monatlich eine Zuschussleistung in der Höhe von
  10 Euro zu.“
* **§ 1 Abs 1a FeZGV:** „Dem einzelnen Anspruchsberechtigten steht monatlich ein Pauschalbetrag in der Höhe von
  € 140,00 als anrechenbarer Wohnungsaufwand zu.“
* **§ 2 Abs 1 FeZGV** (Auszug): „Der Gebühren Info Service GmbH gebührt für die im Fernsprechentgeltzuschussgesetz
  genannten Tätigkeiten eine Abgeltung in Höhe von 13,08 Euro je bescheidmäßiger Erledigung.“

## Geltungsbeginn

Die Beträge gelten in der Fassung ab 10. Jänner 2017 (§ 1, `NOR40190113`) und für die Abgeltung seit 1. Jänner 2002
(§ 2, `NOR40024890`). Die Konstanten im Modul sind die Beträge dieser Fassungen; für frühere Tage gibt es keine Funktion.
Geprüft: § 3 der Verordnung (Übergangsbestimmung).

## Hinweis zur Rechnung

Die Summe aus § 10 Abs 2 FeZG ist ein Höchstbetrag (‚bis zu‘). Die Rechnung unten sagt nur, ab welcher Zahl voller
Jahresbeträge er überschritten wäre. Sie ist keine Aussage über die tatsächliche Zahl der Anspruchsberechtigten.
-/

-- Modultabelle: §§ 1 und 2 FeZGV, § 10 Abs 2 FeZG | `deckel_ueberschritten_ab`, `abgeltung_linear`

namespace AustrianLawLean.FeZGV

/-- § 1 Satz 1: monatlicher Zuschuss, 10 Euro, in Cent. -/
def monatlichCent : Nat := 1000

/-- § 1 Abs 1a: monatlicher Pauschalbetrag als anrechenbarer Wohnungsaufwand, 140 Euro, in Cent. Er gilt nur, wenn kein
Mietrechtsverhältnis nach MRG, WGG oder vergleichbaren Gesetzen besteht (§ 2 Abs 3 Z 1 FeZG). -/
def wohnaufwandPauschaleCent : Nat := 14000

/-- § 2 Abs 1: Abgeltung der Gebühren Info Service GmbH je bescheidmäßiger Erledigung, 13,08 Euro, in Cent. Der Name
der Gesellschaft stammt aus 2002; das FeZG nennt seit 2024 die ORF-Beitrags Service GmbH (§ 4 Abs 1 FeZG). Annahme: Gemeint ist dieselbe Aufgabe; die Verordnung wurde nicht angepasst. -/
def abgeltungProErledigungCent : Nat := 1308

/-- Der Zuschuss eines vollen Jahres (zwölf Monatsbeträge), in Cent. -/
def jahresZuschussCent : Nat := 12 * monatlichCent

/-- Abgeltung für `n` bescheidmäßige Erledigungen, in Cent. -/
def abgeltungFuer (n : Nat) : Nat := n * abgeltungProErledigungCent

/-- Summe der vollen Jahreszuschüsse für `n` Anspruchsberechtigte, in Cent. -/
def jahresBedarfCent (n : Nat) : Nat := n * jahresZuschussCent

/-- **Satz (Rechnung, kein Befund über die Praxis):** Der Erstattungsdeckel des § 10 Abs 2 FeZG (in Cent) ist bei
`n` vollen Jahreszuschüssen genau dann überschritten, wenn `n ≥ 454 206` ist. -/
theorem deckel_ueberschritten_ab (n : Nat) :
    FeZG.erstattungsdeckelCent < jahresBedarfCent n ↔ 454206 ≤ n := by
  unfold FeZG.erstattungsdeckelCent FeZG.erstattungsdeckelEuro jahresBedarfCent jahresZuschussCent monatlichCent
  omega

/-- Beide Seiten der Grenze: 454 205 volle Jahreszuschüsse liegen unter dem Deckel, 454 206 darüber. -/
example : jahresBedarfCent 454205 ≤ FeZG.erstattungsdeckelCent ∧
    FeZG.erstattungsdeckelCent < jahresBedarfCent 454206 := by
  decide

/-- Beispiel: Ein Jahreszuschuss sind 120 Euro. -/
example : jahresZuschussCent = 12000 := by
  decide

/-- Beispiel: Die Abgeltung für drei bescheidmäßige Erledigungen sind 39,24 Euro. -/
example : abgeltungFuer 3 = 3924 := by
  decide

/-- **Ausgewiesen (entfaltet nur die Definition):** Die Abgeltung ist je Erledigung ein fester Betrag; zwei Gruppen von
Erledigungen ergeben zusammen die Summe. -/
theorem abgeltung_linear (n m : Nat) : abgeltungFuer (n + m) = abgeltungFuer n + abgeltungFuer m := by
  unfold abgeltungFuer
  rw [Nat.add_mul]

end AustrianLawLean.FeZGV
