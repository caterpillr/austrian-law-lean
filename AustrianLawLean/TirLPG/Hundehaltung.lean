import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Tirol: Hunde führen, melden, Sachkunde, Haftpflicht (Tiroler Landes-Polizeigesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Tirol, Gesetzesnummer `20000176`; die
Sachkundenachweis-Verordnung 20000818). § 6a (`LTI40052150`), Verordnung § 2 (`LTI40043782`).

Zitate:
* **§ 6a Abs 2 Satz 1 und 2:** „Hunde sind an öffentlichen Orten innerhalb geschlossener Ortschaften,
  ausgenommen in durch Verordnung der Gemeinde ausgewiesenen Hundefreilaufzonen, an der Leine oder mit
  Maulkorb zu führen. Hunde sind an öffentlichen Orten, an denen sich üblicherweise größere
  Menschenansammlungen bilden, jedenfalls in öffentlichen Verkehrsmitteln, Kinderbetreuungs- und
  Schuleinrichtungen, Spielanlagen und Einkaufszentren, an der Leine und mit Maulkorb oder in geschlossenen
  Behältnissen zu führen.“
* **§ 6a Abs 8 Satz 1** (Auszug): „Der Halter eines mehr als drei Monate alten Hundes hat der Behörde“ […]
  „innerhalb einer Woche seinen Namen und seine Adresse sowie die Rasse, die Farbe und das Geschlecht des
  gehaltenen Hundes“ […] „innerhalb eines Monats den Abschluss einer Haftpflichtversicherung, die das vom Hund
  ausgehende Risiko abdeckt, nachzuweisen.“
* **§ 6a Abs 9 Satz 1:** „Der Halter, der erstmals einen Hund anmeldet (Abs. 8 lit. a), hat den Nachweis
  einer theoretischen Ausbildung (Sachkundenachweis) zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LPolG Tir 1976 §6a"` (LVwG 14 Treffer, VwGH 1 Rechtssatz zu
§ 6a Abs 5); die Entscheidungen wurden nicht gelesen und werden nicht zitiert.

## Befunde

* **Ortschaft: eines von beiden (`tir_ortschaft_leine_oder_maulkorb`):** Innerhalb geschlossener Ortschaften
  genügt Leine oder Maulkorb; an Orten mit größeren Menschenansammlungen braucht es beides.
* **Keine Mindestsumme im Gesetz:** Die Haftpflichtversicherung muss nur das Risiko abdecken (Abs 8 lit b).

**Annahmen:** Freilaufzonen und Gemeindeverordnungen nach Abs 2a sind nicht eingerechnet; das geschlossene
Behältnis nach Abs 2 Satz 2 ist keine Ausstattung und nicht modelliert. Vor dem 4. April 2025 gibt die
Funktion nichts aus.

## Nicht modelliert

* Überlassen an Dritte und Beaufsichtigung (Abs 1), Freilaufzonen, Verordnungen und Ausnahmen (Abs 2a, 2b),
  auffällige Hunde mit Bescheid (Abs 3 bis 7), Änderungsmeldungen, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6a Tiroler Landes-Polizeigesetz, Sachkunde-Verordnung | `tir_ortschaft_leine_oder_maulkorb`

namespace AustrianLawLean.TirLPG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der gelesenen Fassung (4. April 2025). -/
def inkraft : Datum := ⟨2025, 4, 4⟩

/-- § 6a Abs 2: Ist der Hund an einem öffentlichen Ort in der Ortschaft mit dieser Ausstattung erlaubt?
    `menschen`: Ort mit größeren Menschenansammlungen (auch Verkehrsmittel, Schulen, Spielanlagen,
    Einkaufszentren). `none` vor dem 4. April 2025.

@key 20000176/p6a/abs2/satz1
@key 20000176/p6a/abs2/satz2
@nicht-modelliert 20000176/p6a/abs2/satz3: Beschaffenheit des Maulkorbs
@nicht-modelliert 20000176/p6a/abs1: Beaufsichtigung und Überlassen
@nicht-modelliert 20000176/p6a/abs1a: Diensthunde
@nicht-modelliert 20000176/p6a/abs2a: Gemeindeverordnung außerhalb der Ortschaften
@nicht-modelliert 20000176/p6a/abs2b: Ausnahmen
@nicht-modelliert 20000176/p6a/abs3: auffällige Hunde
@nicht-modelliert 20000176/p6a/abs4-7: Vorführung beim Amtstierarzt, Untersagung, Abnahme -/
def erlaubt (d : Datum) (menschen maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none else some (if menschen then maulkorb && leine else maulkorb || leine)

/-- § 6a Abs 8 lit a: Meldefrist in Wochen.

@key 20000176/p6a/abs8 -/
def meldefristWochen : Nat := 1

/-- § 6a Abs 8 lit b: Frist für den Haftpflichtnachweis in Monaten. Das Gesetz nennt keine Mindestsumme. -/
def haftpflichtfristMonate : Nat := 1

/-- Die Meldepflicht gilt erst für Hunde über 3 Monate. -/
def meldealterMonate : Nat := 3

/-- § 6a Abs 8 lit b: Eine Haftpflichtversicherung ist nachzuweisen. -/
def haftpflichtPflicht : Bool := true

/-- Eine Mindestsumme nennt das Gesetz nicht. -/
def haftpflichtMindestsumme : Geregelt Nat := .schweigt "§ 6a Abs 8 lit b nennt keine Mindestsumme"

/-- Die gelesenen Gesetze kennen keine Rassenliste. -/
def rassenliste : Geregelt (List String) := .schweigt "keine Rassenliste in § 6a und der Sachkunde-Verordnung"

/-- Höchstzahl: in den gelesenen Gesetzen keine. -/
def hoechstzahl : Geregelt Nat := .schweigt "keine Höchstzahl in den gelesenen Bestimmungen"

/-- Mindestalter: in den gelesenen Gesetzen keines. -/
def mindestalter : Geregelt Nat := .schweigt "kein Mindestalter in den gelesenen Bestimmungen"

/-- § 6a Abs 8: Meldepflichtig ist, wer einen mehr als drei Monate alten Hund hält. -/
def meldepflichtig (alterMonate : Nat) : Bool := meldealterMonate < alterMonate

/-- Verordnung § 2: Unterrichtseinheiten zu je 50 Minuten für den Sachkundenachweis der erstmals
    anmeldenden Person.

@key 20000176/p6a/abs9
@key 20000818/p2 -/
def sachkundeEinheiten : Nat := 3

/-- Befund: In der Ortschaft genügt eines von beiden, unter vielen Menschen braucht es beides. -/
theorem tir_ortschaft_leine_oder_maulkorb :
    erlaubt ⟨2026, 12, 25⟩ false false true = some true ∧
    erlaubt ⟨2026, 12, 25⟩ false true false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ false false false = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true false true = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true true true = some true ∧
    erlaubt ⟨2025, 4, 3⟩ false true true = none := by decide

/-- Beispiel: Meldung ab dem vierten Lebensmonat. -/
example : meldepflichtig 3 = false ∧ meldepflichtig 4 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    meldefristWochen = 1 ∧ meldealterMonate = 3 ∧ haftpflichtfristMonate = 1 ∧ sachkundeEinheiten = 3 ∧
    erlaubt ⟨2025, 4, 4⟩ false true false = some true := by decide

/-- Beispiel: Tirol verlangt eine Haftpflichtversicherung. -/
example : haftpflichtPflicht = true := rfl

end AustrianLawLean.TirLPG.Hundehaltung
