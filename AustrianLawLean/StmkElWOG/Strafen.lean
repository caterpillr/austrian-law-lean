import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Elektrizitaet.Strafrahmen

/-!
# Steiermärkisches Elektrizitätswirtschafts- und -organisationsgesetz 2005: Strafrahmen (§ 64 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, StmkElWOG 2005, Gesetzesnummer 20000343, Gesamtfassung am 2. Jänner 2027. Dokumentnummer des
§ 64: `LST40015493` (in Fassung seit 1. Jänner 2014; davor 20. September 2011 bis 31. Dezember 2013 und ältere). Für Taten
vor dem 1. Jänner 2014 gibt das Modell `offen` aus.

Zitate (Wortlaut der Gesamtfassung):
* **§ 64 Abs 1:** „Eine Verwaltungsübertretung begeht, wer 1. entgegen § 5 Abs. 1 eine Stromerzeugungsanlage ohne elektrizitätsrechtliche
  Bewilligung oder entgegen dieser errichtet, wesentlich ändert oder betreibt, …“ (Z 2 bis 21 nennen weitere Pflichten).
* **§ 64 Abs 2 (erster Satz):** „Verwaltungsübertretungen gemäß Abs. 1 sind mit einer Geldstrafe bis zu € 20.000,– zu bestrafen.“
* **§ 64 Abs 2 (zweiter Satz, erster Teil):** „Werden die Übertretungen nach Abs. 1 gemäß den § 37 Abs. 2, § 33b Abs. 2 oder § 59 Abs. 5 von
  Unternehmen, an deren Netz mindestens 100.000 Kundinnen/Kunden angeschlossen sind, begangen, so ist eine Geldstrafe von mindestens
  € 10.000,– und höchstens € 50.000,– zu verhängen.“
* **§ 64 Abs 2 (zweiter Satz, zweiter Teil):** „Werden die Übertretungen nach Abs. 1 gemäß § 22 Abs. 3, § 29, § 32, § 33 Abs. 3 und § 42 Abs. 4,
  § 33a Abs. 1, § 36a Abs. 1, 3 und 4, § 36b Abs. 1 und 2, § 39 Abs. 8, 9 und 11 sowie § 44 Abs. 1, 14, 16, 17 und 18 von Unternehmen, an deren
  Netz mindestens 100.000 Kundinnen/Kunden angeschlossen sind, begangen, so ist eine Geldstrafe von mindestens € 50.000,– und höchstens
  € 100.000,– zu verhängen.“
* **§ 64 Abs 4:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Die Großnetz-Schwelle (mindestens 100 000 Kunden an dessen Netz) ist die Eingabe der Kundenzahl zur Tat (`Elektrizitaet.istGrossNetz`).
  Der Text nennt den Zeitpunkt der Zählung nicht.
* Die Tatgruppe ist eine Eingabe: der Verstoß steht nach Abs 1 in einer der Ziffern; ob er den Gruppen der Abs 2 angehört, prüft der
  Aufrufer anhand des Wortlauts (`grossA`, `grossB`).
* Für ein Unternehmen unter 100 000 Kunden bleibt es bei Abs 2 erster Satz: bis 20 000 Euro (`Tat.normal`). Das ist der Text, nicht
  eine Auslegung.
* § 33b Abs 2 hat keine Tatgruppe: Abs 2 nennt Übertretungen „nach Abs. 1“ gemäß § 33b Abs 2, die Liste des Abs 1 nennt § 33b aber nicht.
  Ob ein Verstoß gegen § 33b strafbar ist, ist damit offen und hier nicht beantwortet.
* § 64 Abs 9 (Geldstrafen fließen dem Fonds zu) und Abs 3 (Betriebsleiter) sind nicht Gegenstand.

## Geltungsbeginn

Vor dem 1. Jänner 2014 gibt `strafe` `offen` aus.

## Befunde

* **Die Großnetz-Rahmen beginnen bei einem Mindestbetrag** (10 000 und 50 000 Euro): auch bei einer geringen Übertretung eines
  Großnetzes liegt die Strafe dort darüber (`rahmenGrossA`, `rahmenGrossB`). Milderungen nach dem VStG sind nicht geprüft.
* **Ein kleines Unternehmen trifft nur der Satz bis 20 000 Euro.** Das Modell gibt dann ohne Mindeststrafe aus (`0`), nicht `offen`,
  weil der Satz die Obergrenze klar nennt.
* **§ 33b steht nur im Strafrahmen, nicht im Tatbestand:** Abs 2 droht für § 33b Abs 2 eine Strafe an, Abs 1 zählt § 33b nicht auf.
* **Die Zweiteilung der Großnetz-Liste folgt dem Wortlaut**, nicht einer Sachlogik: § 37 Abs 2 und § 59 Abs 5 stehen im unteren Rahmen,
  § 36a und § 36b im oberen.

## Nicht modelliert

* Die einzelnen Ziffern des Abs 1 (Z 2 bis 21) und ihre Pflichten; Abs 3 (strafrechtliche Verantwortung des Betriebsleiters); Abs 5
  (Pächter); Abs 6 (Zuständigkeit der Bezirksverwaltungsbehörde): nicht modelliert.
* Abs 4 (Versuch ist strafbar): nicht als Ergebnis geprüft.
* Die Unterschiede zu den Verwaltungsstrafgesetzen des Bundes (VStG § 22 und § 31): nicht geprüft.
-/

-- Modultabelle: § 64 StmkElWOG 2005 (Geldstrafe bis 20 000 Euro; Großnetze mit 10 000 bis 50 000 und 50 000 bis 100 000 Euro) | `stmk_strafe_normal`, `stmk_strafe_gross`

namespace AustrianLawLean.StmkElWOG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet

/-- Beginn der Fassung von § 64 (1. Jänner 2014). -/
def fassungAb : Datum := ⟨2014, 1, 1⟩

/-- Tatgruppen: `normal` (Abs 1, bis 20 000 Euro), `grossA` (Abs 2 erster Teil: §§ 37 Abs 2 und 59 Abs 5; § 33b Abs 2 siehe Kopf), `grossB` (Abs 2 zweiter
    Teil: die Liste der §§ 22 Abs 3 bis 44 Abs 18 im Wortlaut, siehe Kopf). -/
inductive Tat where
  | normal
  | grossA
  | grossB
  deriving DecidableEq, Repr

/-- Ergebnis: `geldstrafe` mit Rahmen in Cent, `keinVerstoss`, `offen`. -/
inductive Ausgang where
  | geldstrafe (r : Strafrahmen)
  | keinVerstoss
  | offen
  deriving DecidableEq, Repr

/-- Abs 2 erster Teil: 10 000 bis 50 000 Euro. -/
def rahmenGrossA : Strafrahmen := ⟨euro 10000, euro 50000⟩

/-- Abs 2 zweiter Teil: 50 000 bis 100 000 Euro. -/
def rahmenGrossB : Strafrahmen := ⟨euro 50000, euro 100000⟩

/-- Abs 2 erster Satz: bis 20 000 Euro, ohne Mindeststrafe. -/
def rahmenNormal : Strafrahmen := ⟨0, euro 20000⟩

/-- Der Rahmen einer Tatgruppe bei `kunden` Kunden am Netz: Die Großnetz-Rahmen gelten nur ab 100 000 Kunden; sonst bleibt es bei
    bis 20 000 Euro (Abs 2 erster Satz). -/
def rahmenFuer (tat : Tat) (kunden : Nat) : Strafrahmen :=
  match tat with
  | .normal => rahmenNormal
  | .grossA => if istGrossNetz kunden then rahmenGrossA else rahmenNormal
  | .grossB => if istGrossNetz kunden then rahmenGrossB else rahmenNormal

/-- § 64 für die Tat am Datum `stichtag`. `verstoss`: ja, nein, offen. -/
def strafe (stichtag : Datum) (kunden : Nat) (tat : Tat) (verstoss : Wertung) : Ausgang :=
  if Datum.le fassungAb stichtag then
    match verstoss with
    | nein => .keinVerstoss
    | offen => .offen
    | ja => .geldstrafe (rahmenFuer tat kunden)
  else .offen

/-! ## Beispiele -/

/-- Normale Übertretung: bis 20 000 Euro, auch bei einem Großnetz. -/
example : strafe ⟨2025, 6, 1⟩ 200000 .normal ja = .geldstrafe ⟨0, euro 20000⟩ := by decide

/-- Abs 2 erster Teil an der Schwelle: 10 000 bis 50 000 Euro; darunter gilt nur bis 20 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .grossA ja = .geldstrafe ⟨euro 10000, euro 50000⟩ := by decide
example : strafe ⟨2025, 6, 1⟩ 99999 .grossA ja = .geldstrafe ⟨0, euro 20000⟩ := by decide

/-- Abs 2 zweiter Teil: 50 000 bis 100 000 Euro bei einem Großnetz. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .grossB ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Ohne Verstoß keine Strafe. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .grossB nein = .keinVerstoss := by decide

/-- Vor dem 1. Jänner 2014 gibt es kein Ergebnis. -/
example : strafe ⟨2013, 12, 31⟩ 100000 .grossB ja = .offen := by decide
example : strafe ⟨2014, 1, 1⟩ 100000 .grossB ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Unter 100 000 Kunden trifft jede Tatgruppe nur der Rahmen bis 20 000 Euro. -/
theorem stmk_strafe_normal (kunden : Nat) (tat : Tat) (h : kunden < 100000) :
    strafe ⟨2025, 6, 1⟩ kunden tat ja = .geldstrafe rahmenNormal := by
  have h1 : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  have h2 : ¬ 100000 ≤ kunden := by omega
  simp only [strafe, h1, ite_true]
  cases tat <;> simp [rahmenFuer, istGrossNetz, grossNetzSchwelle, h2]

/-- Ab 100 000 Kunden hat jeder Großnetz-Rahmen eine Mindeststrafe. -/
theorem stmk_strafe_gross (kunden : Nat) (tat : Tat) (h : 100000 ≤ kunden) (ht : tat ≠ .normal) :
    0 < (rahmenFuer tat kunden).mindestCent := by
  cases tat
  · exact absurd rfl ht
  all_goals simp [rahmenFuer, istGrossNetz, grossNetzSchwelle, h, rahmenGrossA, rahmenGrossB, euro]

end AustrianLawLean.StmkElWOG.Strafen
