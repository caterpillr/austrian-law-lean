/-!
# Großrisiken in der Versicherungsaufsicht (§ 5 Z 34 VAG 2016)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Versicherungsaufsichtsgesetz 2016 (VAG 2016), Gesetzesnummer `20009095`: § 5 (`NOR40275927`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung von § 5 gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselbe Norm).

Zitate:
* **§ 5 Z 34 lit a VAG 2016:** „Transport- und Transporthaftpflichtrisiken nach Z 4 bis 7, 11 und 12 der Anlage A“
* **§ 5 Z 34 lit b VAG 2016:** „Kredit- und Kautionsrisiken nach Z 14 und 15 der Anlage A, wenn der Versicherungsnehmer eine Erwerbstätigkeit im industriellen oder gewerblichen Sektor oder eine freiberufliche Tätigkeit ausübt und das Risiko damit im Zusammenhang steht“
* **§ 5 Z 34 lit c VAG 2016:** „Risiken nach Z 3, 8, 9, 10, 13 und 16 der Anlage A, sofern der Versicherungsnehmer bei mindestens zwei der folgenden Kriterien die Obergrenze überschreitet: aa) 6,6 Millionen Euro Bilanzsumme; bb) 13,6 Millionen Euro Nettoumsatz; cc) eine durchschnittliche Arbeitnehmerzahl von 250 Arbeitnehmern während eines Geschäftsjahres“
* **§ 5 Z 34 Satz 2 VAG 2016:** „Gehört der Versicherungsnehmer zu einer Unternehmensgruppe, für die der konsolidierte Abschluss nach Maßgabe der Richtlinie 2013/34/EU erstellt wird, so werden die in lit. c genannten Kriterien auf den konsolidierten Abschluss angewandt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `VAG.Mindestkapital` (anderer Teil des VAG), `UGB.Rechnungslegung` (die Größenmerkmale des UGB sind andere Schwellen und kein Ersatz).

## Rechtsprechung

Abgefragt: `ris.py judikatur "VAG 2016 §5"` beim OGH (`Justiz`) und beim VwGH; jeweils 0 Treffer, kein Rechtssatz. Es wird keine Rechtsprechung zitiert.

## Befunde

* **Vier Wege zum Großrisiko (`einstufung`):** Transportrisiken (Zweige 4 bis 7, 11, 12 der Anlage A) sind immer Großrisiken; Kredit und Kaution (Zweige 14, 15) nur, wenn der Versicherungsnehmer gewerblich, industriell oder freiberuflich tätig ist und das Risiko damit zusammenhängt;
  die Zweige 3, 8, 9, 10, 13, 16 nur, wenn der Versicherungsnehmer mindestens zwei von drei Obergrenzen überschreitet. Alle anderen Zweige sind nach dieser Bestimmung keine Großrisiken (`andererZweig`).
* **Überschreiten heißt mehr als (`schwellen_genau_nicht_ueberschritten`):** Genau 6,6 Millionen Euro Bilanzsumme, genau 13,6 Millionen Euro Nettoumsatz und genau 250 Arbeitnehmer überschreiten die Obergrenze nicht. Ein Cent mehr genügt, ein Arbeitnehmer mehr genügt.
* **Zwei von drei (`zwei_von_drei`):** Ein Kriterium allein macht keinen Großrisiko-Kunden; zwei von drei genügen, gleich welche. Das Modell zählt die überschrittenen Obergrenzen (`ueberschritten`).
* **Konzernabschluss (`massgeblich`):** Gehört der Versicherungsnehmer zu einer Gruppe mit konsolidiertem Abschluss nach der Richtlinie 2013/34/EU, zählt dessen Abschluss; das Modell nimmt den Abschluss, den der Aufrufer nennt (`konsolidiert`), und nimmt sonst die eigenen Zahlen. Die Rechtsfolge gilt nach dem Wortlaut nur für lit c (die Zweige 3, 8, 9, 10, 13, 16), nicht für lit a und b.
* **Ausgewiesen:** `transport_immer`, `kredit_braucht_erwerbstaetigkeit` und `zwei_von_drei` entfalten `einstufung` und `ueberschritten`; `einstufung_beispiele` sind Rechenbeispiele.

**Annahmen:** Beträge in Cent. Die Zweige der Anlage A kommen als Zahl (die Ziffer der Anlage) vom Aufrufer; was ein Zweig bedeutet (Anlage A ist nicht im Modell), ergibt sich aus der Anlage. Dass eine Erwerbstätigkeit vorliegt und das Risiko damit zusammenhängt, ist Angabe des Aufrufers (der Bool-Parameter von `einstufung`).

## Nicht modelliert

* Die Anlage A selbst (die Beschreibung der Versicherungszweige), die Anwendung der Einstufung (zum Beispiel Vorschriften, die für Großrisiken Erleichterungen kennen), die Berechnung der Kennzahlen aus dem Jahresabschluss und die Währungsumrechnung.
* Die Rechtsfolgen für das Versicherungsvertragsrecht (siehe `VersVG.Obliegenheit`); das Modell stellt nur die Einstufung fest.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VAG.Grossrisiken

/-- Die Kennzahlen eines Versicherungsnehmers nach § 5 Z 34 lit c (Angaben des Aufrufers). -/
structure Kennzahlen where
  /-- Bilanzsumme in Cent. -/
  bilanzsummeCent : Nat
  /-- Nettoumsatz in Cent. -/
  nettoumsatzCent : Nat
  /-- Durchschnittliche Arbeitnehmerzahl während eines Geschäftsjahres. -/
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- Die maßgeblichen Kennzahlen: der konsolidierte Abschluss der Gruppe, sofern es einen gibt, sonst die eigenen Zahlen. -/
def massgeblich (eigene : Kennzahlen) (konsolidiert : Option Kennzahlen) : Kennzahlen :=
  match konsolidiert with
  | some k => k
  | none => eigene

/-- Eins, wenn die Bedingung gilt, sonst null. -/
def zaehle (b : Bool) : Nat := if b then 1 else 0

/-- Wie viele der drei Obergrenzen werden überschritten (mehr als 6,6 Millionen Euro Bilanzsumme, mehr als 13,6 Millionen Euro Nettoumsatz, mehr als 250 Arbeitnehmer)? -/
def ueberschritten (k : Kennzahlen) : Nat :=
  zaehle (decide (660000000 < k.bilanzsummeCent)) + zaehle (decide (1360000000 < k.nettoumsatzCent)) + zaehle (decide (250 < k.arbeitnehmer))

/-- Wie ist das Risiko nach § 5 Z 34 einzustufen? -/
inductive Einstufung where
  /-- Transport- und Transporthaftpflichtrisiko (lit a): immer Großrisiko. -/
  | transport
  /-- Kredit- oder Kautionsrisiko bei Erwerbstätigkeit mit Zusammenhang (lit b): Großrisiko. -/
  | kreditOderKaution
  /-- Zweig der lit c und mindestens zwei Obergrenzen überschritten: Großrisiko. -/
  | ueberSchwellen
  /-- Zweig der lit c, aber höchstens eine Obergrenze überschritten: kein Großrisiko. -/
  | unterSchwellen
  /-- Kredit oder Kaution, aber keine Erwerbstätigkeit mit Zusammenhang: kein Großrisiko. -/
  | kreditOhneErwerb
  /-- Ein anderer Zweig: nach dieser Bestimmung kein Großrisiko. -/
  | andererZweig
  deriving DecidableEq, Repr

/-- Einstufung nach § 5 Z 34: `zweig` ist die Ziffer des Zweigs der Anlage A. -/
def einstufung (zweig : Nat) (erwerbstaetigMitZusammenhang : Bool) (eigene : Kennzahlen) (konsolidiert : Option Kennzahlen) : Einstufung :=
  if zweig = 4 ∨ zweig = 5 ∨ zweig = 6 ∨ zweig = 7 ∨ zweig = 11 ∨ zweig = 12 then .transport
  else if zweig = 14 ∨ zweig = 15 then (if erwerbstaetigMitZusammenhang then .kreditOderKaution else .kreditOhneErwerb)
  else if zweig = 3 ∨ zweig = 8 ∨ zweig = 9 ∨ zweig = 10 ∨ zweig = 13 ∨ zweig = 16 then
    (if 2 ≤ ueberschritten (massgeblich eigene konsolidiert) then .ueberSchwellen else .unterSchwellen)
  else .andererZweig

/-- Ist das Risiko ein Großrisiko? -/
def istGrossrisiko : Einstufung → Bool
  | .transport => true
  | .kreditOderKaution => true
  | .ueberSchwellen => true
  | .unterSchwellen => false
  | .kreditOhneErwerb => false
  | .andererZweig => false

/-! ## Sätze -/

/-- Transportrisiken (Zweige 4 bis 7, 11, 12) sind immer Großrisiken, gleich welche Kennzahlen vorliegen; ausgewiesen. -/
theorem transport_immer (e : Kennzahlen) (k : Option Kennzahlen) (b : Bool) :
    einstufung 4 b e k = .transport ∧ einstufung 5 b e k = .transport ∧ einstufung 6 b e k = .transport ∧
    einstufung 7 b e k = .transport ∧ einstufung 11 b e k = .transport ∧ einstufung 12 b e k = .transport := by
  simp [einstufung]

/-- Kredit und Kaution brauchen die Erwerbstätigkeit mit Zusammenhang; ohne sie ist es kein Großrisiko, auch bei beliebig großem Unternehmen; ausgewiesen. -/
theorem kredit_braucht_erwerbstaetigkeit (z : Nat) (hz : z = 14 ∨ z = 15) (e : Kennzahlen) (k : Option Kennzahlen) :
    einstufung z false e k = .kreditOhneErwerb := by
  rcases hz with rfl | rfl <;> simp [einstufung]

/-- Bei den Zweigen der lit c entscheidet allein die Zahl der überschrittenen Obergrenzen: mindestens zwei genügen, höchstens eine nicht; ausgewiesen. -/
theorem zwei_von_drei (e : Kennzahlen) (k : Option Kennzahlen) (b : Bool) :
    (2 ≤ ueberschritten (massgeblich e k) → einstufung 3 b e k = .ueberSchwellen) ∧
    (ueberschritten (massgeblich e k) < 2 → einstufung 3 b e k = .unterSchwellen) := by
  constructor
  · intro h; simp [einstufung, h]
  · intro h
    have : ¬ (2 ≤ ueberschritten (massgeblich e k)) := by omega
    simp [einstufung, this]

/-- Genau auf den Obergrenzen (6,6 Millionen Euro, 13,6 Millionen Euro, 250 Arbeitnehmer) wird keine Obergrenze überschritten; ein Cent mehr oder ein Arbeitnehmer mehr genügt. -/
theorem schwellen_genau_nicht_ueberschritten :
    ueberschritten ⟨660000000, 1360000000, 250⟩ = 0 ∧
    ueberschritten ⟨660000001, 1360000000, 250⟩ = 1 ∧
    ueberschritten ⟨660000000, 1360000000, 251⟩ = 1 := by decide

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

theorem einstufung_beispiele :
    -- Transport (Zweig 4): immer
    einstufung 4 false ⟨0, 0, 0⟩ none = .transport ∧
    -- Kredit (Zweig 14) mit Erwerbstätigkeit
    einstufung 14 true ⟨0, 0, 0⟩ none = .kreditOderKaution ∧
    -- Kredit ohne Erwerbstätigkeit
    einstufung 14 false ⟨10000000000, 10000000000, 1000⟩ none = .kreditOhneErwerb ∧
    -- Zweig 8 (Feuer): 10 Millionen Euro Bilanzsumme, 15 Millionen Euro Umsatz, 100 Arbeitnehmer: zwei überschritten
    einstufung 8 false ⟨1000000000, 1500000000, 100⟩ none = .ueberSchwellen ∧
    -- Zweig 8: nur die Bilanzsumme überschritten
    einstufung 8 false ⟨1000000000, 100000000, 100⟩ none = .unterSchwellen ∧
    -- Zweig 8 mit Konzernabschluss: Gesellschaft klein, Konzern groß
    einstufung 8 false ⟨10000000, 10000000, 10⟩ (some ⟨10000000000, 20000000000, 5000⟩) = .ueberSchwellen ∧
    -- Zweig 1 (kein Großrisiko nach § 5 Z 34)
    einstufung 1 true ⟨10000000000, 10000000000, 1000⟩ none = .andererZweig := by
  decide

end AustrianLawLean.VAG.Grossrisiken
