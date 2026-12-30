import AustrianLawLean.Landtag.Mehrheit

/-!
# Salzburg: Beschlüsse des Landtages (LGO § 37, § 29 Abs 6, § 41 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: Landtags-Geschäftsordnungsgesetz Salzburg (Gesetzesnummer 10001124). Die Fassungen der Stellen (RIS-Text vom
30. 12. 2026): § 37 `LSB12014145` (seit 27. April 1999), § 29 `LSB40014089` (seit 1. August 2012), § 41 `LSB12014149`
(seit 27. April 1999). Wortlaut im Modell:

* § 37 Abs 1: „Der Landtag ist beschlussfähig, wenn wenigstens die Hälfte seiner Mitglieder anwesend ist.“
* § 37 Abs 5: „Der Landtag beschließt mit unbedingter Mehrheit der abgegebenen Stimmen.“
* § 37 Abs 6: „Ein Verfassungsgesetz oder in einem einfachen Gesetz enthaltene Verfassungsbestimmungen sowie dieses Gesetz
  und dessen Änderung können nur bei Anwesenheit von wenigstens der Hälfte der Mitglieder des Landtages und mit einer
  Mehrheit von wenigstens zwei Drittel der abgegebenen Stimmen beschlossen werden.“
* § 37 Abs 8: „Bei Stimmengleichheit gilt die gestellte Frage (§ 38 Abs 2) als verneint.“
* § 29 Abs 6: „… kann der Landtag mit einer Mehrheit von zwei Drittel der abgegebenen Stimmen beschließen, dass ein
  Verhandlungsgegenstand von der Tagesordnung abgesetzt oder dass ein nicht auf der Tagesordnung stehender Gegenstand in
  Verhandlung genommen wird.“
* § 41 Abs 1: „Auf Verlangen eines Viertels der Mitglieder des Landtages ist eine geheime Abstimmung durchzuführen.“

## Geltungsbeginn

Das Gesetz gilt seit Beginn der 12. Gesetzgebungsperiode (§ 93 Abs 1; Übergangsregeln § 94). Die Fassungen,
die das Modell nutzt, sind im Kopf genannt. Sitzungen vor diesen Fassungen sind nicht modelliert; das Modell gibt dafür keine Auskunft.

**Enthaltungen:** Nach § 38 Abs 4 ist es niemandem gestattet, sich bei der Abstimmung der Stimme zu enthalten; das Modell zählt nur Ja und Nein.

**Lesart, Anwesenheit:** § 37 Abs 1 gilt für jede Abstimmung des Landtages; § 37 Abs 6 wiederholt die Hälfte für Verfassungsrecht.
Das Modell nimmt deshalb für § 29 Abs 6 dieselbe Anwesenheit an. Der Wortlaut des § 29 Abs 6 sagt dazu nichts.

## Befunde

* **Gleichstand ist abgelehnt (`sltgog_gleichstand_abgelehnt`):** Nach § 37 Abs 8 gilt eine gestellte Frage bei Stimmengleichheit
  als verneint; 2 zu 2 ist kein Beschluss.
* **Zwei Drittel sind mehr als die einfache Mehrheit (`verfassung_impl_mehrAlsHaelfte`):** 2 zu 1 reicht für Verfassungsrecht und Geschäftsordnung, 3 zu 2 nicht; jede solche Mehrheit ist also auch eine einfache Mehrheit.

## Nicht modelliert

* § 37 Abs 2 bis 4 (Anwesenheit nur bei der Abstimmung, Präsident stellt die Beschlussfähigkeit fest, Unterbrechung):
  Verfahren; die Anwesenheit ist im Modell im Augenblick der Abstimmung gemeint.
* § 37 Abs 7 (besondere Erfordernisse in anderen Rechtsvorschriften): eigene Bestimmungen, nicht hier.
* § 41 Abs 1 (geheime Abstimmung): nur die Zählregel „ein Viertel“ als Funktion `geheimVerlangen`.
* Ausschüsse: § 51 Abs 1 wendet § 37 Abs 1 bis 5, 8 und 9 auch dort an (Anwesenheit der Hälfte, Mehrheit, Gleichstand); hier nur der Landtag. Namentliche Abstimmung auf Verlangen eines Drittels: nicht modelliert.
* Stimmenthaltung ist nach § 38 Abs 4 unzulässig (siehe Kopf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: LGO Salzburg § 37, § 29 Abs 6, § 41 Abs 1: Beschlussarten mit Anwesenheit und Mehrheit | `gueltig`, `verfassungGueltig`

namespace AustrianLawLean.SLTGOG

open AustrianLawLean.Landtag.Mehrheit

/-- Beschlussarten des Salzburger Landtages (Auswahl, siehe Kopf). -/
inductive Beschluss where
  /-- § 37 Abs 5: gewöhnlicher Beschluss, unbedingte Mehrheit der abgegebenen Stimmen. -/
  | gewoehnlich
  /-- § 37 Abs 6: Verfassungsgesetz, Verfassungsbestimmung, Landesgesetz über die Geschäftsordnung; zwei Drittel. -/
  | verfassungOderGO
  /-- § 29 Abs 6: Absetzen eines Gegenstandes von der Tagesordnung oder Aufnahme eines anderen; zwei Drittel. -/
  | tagesordnung
  deriving DecidableEq, Repr

/-- Art der erforderlichen Mehrheit. -/
def art : Beschluss → Art
  | .gewoehnlich => .mehrAlsHaelfte
  | _ => .zweiDrittel

/-- Ein Beschluss ist gültig, wenn die Hälfte der `m` Mitglieder anwesend ist (§ 37 Abs 1) und die Mehrheit erreicht ist. -/
def gueltig (b : Beschluss) (m a ja nein : Nat) : Bool :=
  anwesendMindestensHaelfte m a && mehrheitErreicht (art b) ja nein && moeglich m a ja nein

/-- Verfassungsgesetze und die Geschäftsordnung (§ 37 Abs 6), ausdrücklich mit Anwesenheit der Hälfte. -/
def verfassungGueltig (m a ja nein : Nat) : Bool :=
  anwesendMindestensHaelfte m a && mehrheitErreicht .zweiDrittel ja nein && moeglich m a ja nein

/-- Auf Verlangen eines Viertels der `m` Mitglieder ist die geheime Abstimmung durchzuführen (§ 41 Abs 1): `n` Verlangen. -/
def geheimVerlangen (m n : Nat) : Bool := decide (m ≤ 4 * n)

/-- Gleichstand bei einem gewöhnlichen Beschluss ist abgelehnt (§ 37 Abs 8). -/
theorem sltgog_gleichstand_abgelehnt (m a n : Nat) : gueltig .gewoehnlich m a n n = false := by
  unfold gueltig art
  rw [(landtag_gleichstand_keine_mehrheit n).1]
  simp

/-- Verfassungsgesetz oder Geschäftsordnung: zwei Drittel der abgegebenen Stimmen, mindestens die Hälfte anwesend. -/
theorem verfassung_impl_mehrAlsHaelfte (m a ja nein : Nat) (h : verfassungGueltig m a ja nein = true) :
    mehrheitErreicht .mehrAlsHaelfte ja nein = true := by
  unfold verfassungGueltig at h
  simp only [Bool.and_eq_true] at h
  exact zweiDrittel_impl_mehrAlsHaelfte ja nein h.1.2

-- Beispiele: Grenzfälle auf beiden Seiten.
example : gueltig .gewoehnlich 10 5 3 2 = true := by decide
example : gueltig .gewoehnlich 10 5 2 2 = false := by decide
example : verfassungGueltig 10 5 2 1 = true := by decide
example : verfassungGueltig 10 5 3 2 = false := by decide
example : geheimVerlangen 10 3 = true ∧ geheimVerlangen 10 2 = false := by decide

end AustrianLawLean.SLTGOG
