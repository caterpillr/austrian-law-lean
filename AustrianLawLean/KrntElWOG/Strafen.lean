import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Elektrizitaet.Strafrahmen
import AustrianLawLean.KrntElWOG.Genehmigung

/-!
# Kärntner Elektrizitätswirtschafts- und -organisationsgesetz 2011: Strafrahmen (§ 71 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-ElWOG 2011, Gesetzesnummer 20000239, Gesamtfassung am 2. Jänner 2027. Dokumentnummer des
§ 71: `LKT40019729` (in Kraft seit 15. August 2024; davor 1. April 2019 bis 14. August 2024, 18. November 2014 bis 31. März 2019 und ältere). Für Taten vor dem 15. August 2024 gibt das Modell `offen` aus; die älteren
Strafrahmen sind nicht gelesen.

Zitate (Wortlaut der Gesamtfassung):
* **§ 71 Abs 1:** „Sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begehen
  Unternehmen, an deren Netz mindestens 100.000 Kunden angeschlossen sind und die gegen die Bestimmungen der §§ 47 Abs. 4, 48 Abs. 2
  oder 65 Abs. 3 bis 5 verstoßen, eine Verwaltungsübertretung und sind mit einer Geldstrafe bis zu 50.000 Euro, mindestens jedoch
  10.000 Euro, zu bestrafen.“
* **§ 71 Abs 2:** „… Unternehmen, an deren Netz mindestens 100.000 Kunden angeschlossen sind, die gegen die Bestimmungen der §§ 27
  Abs. 1, 28 Abs. 2, 30 Abs. 2, 31 Abs. 1, 32, 33, 34 Abs. 2, 39 Abs. 1 bis 3, 43, 56, 57, 62 und 63 Abs. 1 verstoßen, eine
  Verwaltungsübertretung und sind mit einer Geldstrafe bis zu 75.000 Euro, mindestens jedoch 50.000 Euro zu bestrafen.“
* **§ 71 Abs 3 lit a:** „… begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 20.000 Euro zu bestrafen, wer a) eine
  nach § 6 Abs. 1 genehmigungspflichtige Erzeugungsanlage ohne Genehmigung oder abweichend von der Genehmigung errichtet oder betreibt;“
* **§ 71 Abs 4:** „… begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 10.000 Euro zu bestrafen, wer andere
  Gebote und Verbote nach diesem Gesetz nicht beachtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Der Großnetz-Schwellenwert (mindestens 100 000 Kunden am Netz) ist eine Eingabe: die Zahl der angeschlossenen Kunden zur Tat.
  Der Text sagt nicht, zu welchem Zeitpunkt sie gezählt wird (`Elektrizitaet.istGrossNetz`).
* Die Einleitung „Sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“ ist die Eingabe
  `strengere`. Ist sie bejaht, nennt das Modell die andere Norm, es rechnet deren Strafe nicht.
* Abs 3 und Abs 4 sind Auffangtatbestände („Sofern die Tat nicht nach Abs. 1 oder 2 … bedroht ist“). Abs 3 lit n und o nennen auch
  §§ 47 Abs 4 und 48; ob der konkrete Verstoß eines Unternehmens unter 100 000 Kunden dort steht, wählt der Aufrufer mit `abs3`.
  Wer `abs1` oder `abs2` mit weniger Kunden aufruft, erhält `offen`.
* Abs 3 lit a: „genehmigungspflichtig“ übernimmt das Modell aus `KrntElWOG` (§ 6 Abs 1). Ob die Anlage ohne Genehmigung errichtet
  oder abweichend betrieben wird, ist eine Eingabe.

## Geltungsbeginn

Vor dem 15. August 2024 gibt `strafe` `offen` aus (die älteren Strafrahmen sind nicht gelesen).

## Befunde

* **Die Strafrahmen der Großnetze sind nach Tatgruppe verschieden:** 10 000 bis 50 000 Euro für §§ 47 Abs 4, 48 Abs 2 und 65 Abs 3
  bis 5 (`rahmenAbs1`), 50 000 bis 75 000 Euro für die Liste des Abs 2 (`rahmenAbs2`). Die Mindeststrafe steht dabei im Text.
* **Unter 100 000 Kunden gelten Abs 1 und 2 nicht.** Abs 3 nennt viele dieser Pflichten ohne Kundenschwelle (etwa lit d, n und o);
  welcher Buchstabe einen Verstoß erfasst, prüft der Aufrufer und wählt dann `abs3`. Für `abs1` und `abs2` unter 100 000 Kunden
  gibt das Modell `offen` aus.
* **Abs 3 gilt nur, wenn die Tat nicht nach Abs 1 oder 2 bedroht ist.** Bei einem Großnetz geht Abs 2 daher vor; welche Gruppe
  zutrifft, gibt der Aufrufer mit `tat` an.
* **Eine Eingabe `verstoss` mit `nein` ergibt `keinVerstoss`**, nie eine Geldstrafe von 0 Euro.

## Nicht modelliert

* § 71 Abs 3 lit b bis w (Einzelfälle der §§ 6 Abs 3, 12, 14, 23, 27 bis 34, 37 bis 46, 47 Abs 4 bis 6, 48 bis 54, 56 bis 63,
  66 Abs 4, 5 und 5a): Tatbestände, die nur als Verweis auf andere Paragraphen stehen, sind nicht geprüft; `abs3` ist eine Eingabe.
* § 71 Abs 5 (keine Ersatzfreiheitsstrafe) und Abs 6 (Versuch ist strafbar): nicht modelliert.
* Die Strafbarkeit von Taten, die nach einer Rechtsvorschrift des Bundes (ElWG 2025) zu bestrafen sind: der Text sagt nichts dazu.
-/

-- Modultabelle: § 71 K-ElWOG 2011 (Strafrahmen 10 000 bis 75 000 Euro für Großnetze, 20 000 und 10 000 Euro für den übrigen Verstoß) | `krnt_strafe_grossnetz`, `krnt_strafe_genehmigung`

namespace AustrianLawLean.KrntElWOG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet

/-- Beginn der Fassung von § 71 (in Kraft 15. August 2024). -/
def fassungAb : Datum := ⟨2024, 8, 15⟩

/-- Tatgruppen: `abs1` §§ 47 Abs 4, 48 Abs 2, 65 Abs 3 bis 5 (nur Großnetz), `abs2` die Liste des Abs 2 (nur Großnetz), `abs3` Verstöße des
    Abs 3 (Z a bis w, jede Kundenzahl), `abs4` andere Gebote und Verbote. -/
inductive Tat where
  | abs1
  | abs2
  | abs3
  | abs4
  deriving DecidableEq, Repr

/-- Ergebnis: `geldstrafe` mit Rahmen in Cent, `keinVerstoss`, `andereNorm` (eine strengere Strafe geht vor), `offen`. -/
inductive Ausgang where
  | geldstrafe (r : Strafrahmen)
  | keinVerstoss
  | andereNorm
  | offen
  deriving DecidableEq, Repr

/-- Abs 1: 10 000 bis 50 000 Euro. -/
def rahmenAbs1 : Strafrahmen := ⟨euro 10000, euro 50000⟩

/-- Abs 2: 50 000 bis 75 000 Euro. -/
def rahmenAbs2 : Strafrahmen := ⟨euro 50000, euro 75000⟩

/-- Abs 3: bis 20 000 Euro, ohne Mindeststrafe. -/
def rahmenAbs3 : Strafrahmen := ⟨0, euro 20000⟩

/-- Abs 4: bis 10 000 Euro, ohne Mindeststrafe. -/
def rahmenAbs4 : Strafrahmen := ⟨0, euro 10000⟩

/-- Der Rahmen einer Tatgruppe für `kunden` Kunden am Netz. Abs 1 und 2 greifen nur bei Großnetzen (`istGrossNetz`); unter 100 000
    Kunden ist der Rahmen `offen` (Abs 3 und 4 sind nicht daraufhin geprüft, ob sie den Verstoß erfassen). -/
def rahmenFuer (tat : Tat) (kunden : Nat) : Ausgang :=
  match tat with
  | .abs1 => if istGrossNetz kunden then .geldstrafe rahmenAbs1 else .offen
  | .abs2 => if istGrossNetz kunden then .geldstrafe rahmenAbs2 else .offen
  | .abs3 => .geldstrafe rahmenAbs3
  | .abs4 => .geldstrafe rahmenAbs4

/-- § 71 Abs 1 bis 4 für die Tat am Datum `stichtag`. `verstoss`: der Verstoß steht fest (ja, nein, offen); `strengere`: eine andere
    Norm mit strengerer Strafe ist einschlägig. Die Gruppe `tat` wählt der Aufrufer (Abs 1 und 2 vor Abs 3 bei einem Großnetz). Wegen der Reihenfolge gilt: ohne Verstoß keine Strafe, bei strengerer Norm nicht
    dieser Rahmen. -/
def strafe (stichtag : Datum) (kunden : Nat) (tat : Tat) (verstoss strengere : Wertung) : Ausgang :=
  if Datum.le fassungAb stichtag then
    match verstoss with
    | nein => .keinVerstoss
    | offen => .offen
    | ja =>
      match strengere with
      | ja => .andereNorm
      | offen => .offen
      | nein => rahmenFuer tat kunden
  else .offen

/-- Abs 3 lit a: genehmigungspflichtige Anlage ohne Genehmigung oder abweichend davon. Der Verstoß setzt voraus, dass die Anlage nach
    § 6 Abs 1 genehmigungspflichtig ist (`KrntElWOG.genehmigungspflicht`). -/
def abs3Genehmigung (stichtag : Datum) (kw : Nat) (erneuerbar ausnahme ohneGenehmigung strengere : Wertung) : Ausgang :=
  strafe stichtag 0 .abs3 (und (genehmigungspflicht stichtag kw erneuerbar ausnahme) ohneGenehmigung) strengere

/-! ## Beispiele -/

/-- Großnetz mit genau 100 000 Kunden: Abs 1 mit 10 000 bis 50 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .abs1 ja nein = .geldstrafe ⟨euro 10000, euro 50000⟩ := by decide

/-- Knapp unter der Schwelle (99 999 Kunden) gibt es keinen Rahmen nach Abs 1. -/
example : strafe ⟨2025, 6, 1⟩ 99999 .abs1 ja nein = .offen := by decide

/-- Abs 2 bei einem Großnetz: 50 000 bis 75 000 Euro; bei 99 999 Kunden offen. -/
example : strafe ⟨2025, 6, 1⟩ 250000 .abs2 ja nein = .geldstrafe ⟨euro 50000, euro 75000⟩ := by decide
example : strafe ⟨2025, 6, 1⟩ 99999 .abs2 ja nein = .offen := by decide

/-- Eine strengere Norm geht vor; ohne Verstoß gibt es keine Strafe. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .abs1 ja ja = .andereNorm := by decide
example : strafe ⟨2025, 6, 1⟩ 100000 .abs1 nein nein = .keinVerstoss := by decide

/-- Abs 3 für jeden Betreiber: bis 20 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 5 .abs3 ja nein = .geldstrafe ⟨0, euro 20000⟩ := by decide

/-- Abs 3 lit a: eine Anlage von 600 kW ohne Genehmigung, die nach § 6 Abs 1 genehmigungspflichtig ist (ohne Ausnahme). -/
example : abs3Genehmigung ⟨2025, 6, 1⟩ 600 nein nein ja nein = .geldstrafe ⟨0, euro 20000⟩ := by decide

/-- Dieselbe Anlage mit 500 kW ist nicht genehmigungspflichtig: kein Verstoß nach lit a. -/
example : abs3Genehmigung ⟨2025, 6, 1⟩ 500 nein nein ja nein = .keinVerstoss := by decide

/-- Vor dem 15. August 2024 sagt das Modell nichts. -/
example : strafe ⟨2024, 8, 14⟩ 100000 .abs1 ja nein = .offen := by decide
example : strafe ⟨2024, 8, 15⟩ 100000 .abs1 ja nein = .geldstrafe ⟨euro 10000, euro 50000⟩ := by decide

/-- Der Rahmen des Abs 1 (10 000 bis 50 000 Euro) trifft genau die Unternehmen ab 100 000 Kunden. -/
theorem krnt_strafe_grossnetz (kunden : Nat) :
    strafe ⟨2025, 6, 1⟩ kunden .abs1 ja nein = .geldstrafe rahmenAbs1 ↔ 100000 ≤ kunden := by
  have h : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  by_cases hk : 100000 ≤ kunden <;> simp [strafe, h, hk, rahmenFuer, istGrossNetz, grossNetzSchwelle, euro, rahmenAbs1]

/-- Bis 500 kW ist die Anlage nicht genehmigungspflichtig; der Tatbestand der lit a ist dann nie erfüllt. -/
theorem krnt_strafe_genehmigung (kw : Nat) (h : kw ≤ 500) (erneuerbar ausnahme ohne strengere : Wertung) :
    abs3Genehmigung ⟨2025, 6, 1⟩ kw erneuerbar ausnahme ohne strengere = .keinVerstoss := by
  have h1 : Datum.le AustrianLawLean.KrntElWOG.fassungAb ⟨2025, 6, 1⟩ = true := by decide
  have h2 : Datum.le AustrianLawLean.KrntElWOG.eabgAb ⟨2025, 6, 1⟩ = false := by decide
  have h3 : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  unfold abs3Genehmigung strafe genehmigungspflicht genehmigungspflichtLeistung
  simp [h, h1, h2, h3, und]

end AustrianLawLean.KrntElWOG.Strafen
