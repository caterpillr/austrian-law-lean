import AustrianLawLean.Grundlagen.Datum

/-!
# Elektrizitätsrecht der Länder: gemeinsame Bausteine der Strafrahmen

Das Salzburger Landeselektrizitätsgesetz 1999 (`SbgLEG.Strafen`, § 73) und das Vorarlberger
Elektrizitätswirtschaftsgesetz (`VbgEWG.Strafen`, § 62) stufen ihre Verwaltungsübertretungen nach einer
Geldstrafe in Euro ab, die bei Großnetzen höher ausfällt. Die Bausteine sind in beiden Ländern gleich gebaut:
ein Betrag in ganzen Cent, eine Mindest- und eine Höchststrafe und die Schwelle von 100 000 angeschlossenen
Kunden. Die Anzahl der Kunden ist eine Eingabe; das Modell zählt nichts.

Fassung: Gesetze nach dem RIS, Stand 31. Dezember 2026 (Salzburg: `LSB40025590` ab 1. Jänner 2022; Vorarlberg:
`LVB40043884` ab 1. März 2024). Die Wortlaute der Strafbestimmungen stehen in den Modulen der Länder.

## Geltungsbeginn

Die Bausteine haben keinen eigenen Zeitbezug; die Zeitbezüge der Länder stehen in den Modulen `SbgLEG.Strafen` und `VbgEWG.Strafen`.

## Bundesrecht seit 2025

Das Elektrizitätswirtschaftsgesetz (ElWG, BGBl. I Nr. 91/2025) ist seit 25. Dezember 2025 in Kraft; nach seinem § 1
(Verfassungsbestimmung) sind die meisten seiner Vorschriften Bundessache, den Netzzugang regelt es in §§ 100 bis 104 als
unmittelbar anwendbares Bundesrecht. Ob die Netzzugangs-Straftatbestände der Länder daneben noch gelten, sagt der Text nicht:
**offen**. Ab 1. Jänner 2027 gilt für Energieanlagen das Erneuerbaren-Ausbau-Beschleunigungsgesetz (§§ 13, 56, 63); für solche
Anlagen sind die Tatbestände zu Erzeugungsanlagen daran zu prüfen. Näheres im Kopf von `SbgLEG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Elektrizitaet

/-- Gilt die Fassung, die am Tag `ab` in Kraft trat, für eine Tat am `stichtag` (Tag der Tat)? Ein Datum vor `ab` heißt: die Fassung gilt nicht (`false`). -/
def inFassung (ab stichtag : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.le ab stichtag

/-- Geldstrafe in ganzen Cent. `mindestCent = 0` heißt: keine Mindeststrafe (der Text nennt nur eine Obergrenze). -/
structure Strafrahmen where
  mindestCent : Nat
  hoechstCent : Nat
  deriving DecidableEq, Repr

/-- Euro in Cent. -/
def euro (e : Nat) : Nat := 100 * e

/-- Schwelle für Großnetze: mindestens 100 000 angeschlossene Kunden (Salzburg § 73 Abs 3, Vorarlberg § 62 Abs 4). -/
def grossNetzSchwelle : Nat := 100000

/-- Ist die Zahl der angeschlossenen Kunden eine Großnetz-Zahl (mindestens 100 000)? Eingabe ist die Kundenzahl am Stichtag, dem Tag der Tat. Der Text sagt nicht, zu welchem Zeitpunkt gezählt wird (Annahme). -/
def istGrossNetz (kunden : Nat) : Bool := decide (grossNetzSchwelle ≤ kunden)

theorem istGrossNetz_wahr_ab (k : Nat) (h : grossNetzSchwelle ≤ k) : istGrossNetz k = true := by
  unfold istGrossNetz
  simp [h]

theorem istGrossNetz_falsch_unter (k : Nat) (h : k < grossNetzSchwelle) : istGrossNetz k = false := by
  unfold istGrossNetz
  simp only [decide_eq_false_iff_not, Nat.not_le]
  exact h

end AustrianLawLean.Elektrizitaet
