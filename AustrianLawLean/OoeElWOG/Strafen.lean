import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Elektrizitaet.Strafrahmen

/-!
# Oö. Elektrizitätswirtschafts- und -organisationsgesetz 2006: Strafrahmen (§ 63 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. ElWOG 2006, Gesetzesnummer 20000397, Gesamtfassung am 2. Jänner 2027. Dokumentnummer
des § 63: `LOO40018850` (in Fassung seit 23. Juni 2018; davor `LOO40015787` 18. Dezember 2014 bis 22. Juni 2018 und ältere). Für Taten
vor dem 23. Juni 2018 gibt das Modell `offen` aus.

Zitate (Wortlaut der Gesamtfassung):
* **§ 63 Abs 1:** „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe von mindestens 50.000 Euro
  bis zu 100.000 Euro zu bestrafen, wer 1. entgegen § 24 in Verbindung mit § 27 Abs. 1 seinen Pflichten gegenüber
  Netzzugangsberechtigten nicht nachkommt, 2. entgegen § 29 seinen Pflichten als Übertragungsnetzbetreiber nicht nachkommt, 3. …“
  Die Ziffern 4 bis 15 nennen jeweils die Bedingung „an dessen Netz mindestens 100.000 Kundinnen bzw. Kunden angeschlossen sind“
  (Z 4 „als Verteilernetzbetreiber“, Z 8 „als Netzbetreiber“ und weitere Funktionen).
* **§ 63 Abs 2:** „… mit einer Geldstrafe bis zu 50.000 Euro zu bestrafen, wer entgegen § 25 Abs. 7 bis 9 seinen Pflichten als
  Netzbetreiber nicht oder nicht rechtzeitig nachkommt.“
* **§ 63 Abs 3 Z 1:** „entgegen § 6 Abs. 1 und 3 eine Stromerzeugungsanlage errichtet, wesentlich ändert oder betreibt oder entgegen
  § 6 Abs. 4 seinen Pflichten als Anlagenerrichter bzw. Betreiber oder Netzbetreiber nicht nachkommt,“ (mit Geldstrafe bis zu 20.000 Euro).
* **§ 63 Abs 3 Z 2:** „… entgegen § 21 seinen Pflichten als Stromerzeuger nicht nachkommt, wobei bei Verstößen gegen § 21 Abs. 3 die
  Mindeststrafe mindestens 10.000 Euro beträgt,“
* **§ 63 Abs 4:** „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.000 Euro zu
  bestrafen, wer …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Abs 1 Z 1 bis 3 gelten für jede Größe des Netzes; Z 4 bis 15 nur, wenn an das Netz mindestens 100 000 Kunden angeschlossen sind
  (`Elektrizitaet.istGrossNetz`). Die Kundenzahl ist eine Eingabe.
* Der Text hat keine Klausel „Sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen …“ in § 63: ein Vorrang anderer Normen
  ist hier nicht zu prüfen. Sonst wäre eine solche Eingabe nötig.
* Für einen Verteilernetzbetreiber unter 100 000 Kunden bei einem Verstoß gegen Z 4 bis 15 sagt § 63 nur, dass Abs 1 nicht greift.
  Ob Abs 3 oder 4 den Verstoß erfasst, prüft das Modell nicht: `offen`.
* Der Schwellenwert gilt „an dessen Netz“ (Kundenzahl des Netzes, nicht des Unternehmens; der Text sagt nichts dazu, das Modell
  nimmt die Zahl des Netzes).

## Geltungsbeginn

Vor dem 23. Juni 2018 gibt `strafe` `offen` aus.

## Befunde

* **Die Netzzugangspflichten (Z 1) und die Übertragungsnetzpflichten (Z 2, 3) sind bei jeder Größe mit 50 000 bis 100 000 Euro
  bedroht.** Ein kleiner Netzbetreiber kommt hier nicht mit einer kleineren Strafe davon.
* **Bei den Verteilernetzen unter 100 000 Kunden fehlt in Abs 1 der Rahmen.** Für die meisten Pflichten der Z 4 bis 15 gibt es
  danach in § 63 keinen Rahmen mehr; das Modell sagt `offen`, nicht „straflos“.
* **Die Mindeststrafe bei § 21 Abs 3 (10 000 Euro)** gilt nur für diesen Verstoß und liegt innerhalb des Rahmens bis 20 000 Euro.

## Nicht modelliert

* Die einzelnen Pflichten der Z 1 bis 15 (Zuordnung der Tatbestände zu den Pflichten der §§ 24 bis 60): nur als Gruppen
  (`Tat`-Eingaben) nachgebildet, nicht inhaltlich geprüft.
* § 63 Abs 3 Z 1a bis 11 und Abs 4 Z 1 bis 4 (Einzelheiten): nicht modelliert.
* Das Zusammentreffen mit dem Bundesrecht (ElWG 2025, §§ 100 bis 104 des Netzzugangs): der Text des Landesgesetzes sagt dazu nichts;
  der Befund ist `offen`.
-/

-- Modultabelle: § 63 Oö. ElWOG 2006 (Strafrahmen 50 000 bis 100 000 Euro für Großnetze und Übertragung, bis 20 000 und 2 000 Euro) | `ooe_strafe_gross`, `ooe_strafe_mindest`

namespace AustrianLawLean.OoeElWOG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet

/-- Beginn der Fassung von § 63 (23. Juni 2018). -/
def fassungAb : Datum := ⟨2018, 6, 23⟩

/-- Tatgruppen: `uebertragung` (Abs 1 Z 1 bis 3, jede Netzgröße), `verteilerGross` (Abs 1 Z 4 bis 15: nur Netze mit mindestens 100 000
    Kunden), `abs2` (§ 25 Abs 7 bis 9), `abs3` (Abs 3, bis 20 000 Euro), `abs3Mindest` (Abs 3 Z 2 bei § 21 Abs 3: 10 000 bis 20 000
    Euro), `abs4` (Abs 4, bis 2 000 Euro). -/
inductive Tat where
  | uebertragung
  | verteilerGross
  | abs2
  | abs3
  | abs3Mindest
  | abs4
  deriving DecidableEq, Repr

/-- Ergebnis: `geldstrafe` mit Rahmen in Cent, `keinVerstoss`, `offen`. -/
inductive Ausgang where
  | geldstrafe (r : Strafrahmen)
  | keinVerstoss
  | offen
  deriving DecidableEq, Repr

/-- Der Rahmen einer Tatgruppe bei `kunden` Kunden am Netz. Nur Abs 1 Z 4 bis 15 hängt an der Großnetz-Schwelle; sonst `offen`. -/
def rahmenFuer (tat : Tat) (kunden : Nat) : Ausgang :=
  match tat with
  | .uebertragung => .geldstrafe ⟨euro 50000, euro 100000⟩
  | .verteilerGross => if istGrossNetz kunden then .geldstrafe ⟨euro 50000, euro 100000⟩ else .offen
  | .abs2 => .geldstrafe ⟨0, euro 50000⟩
  | .abs3 => .geldstrafe ⟨0, euro 20000⟩
  | .abs3Mindest => .geldstrafe ⟨euro 10000, euro 20000⟩
  | .abs4 => .geldstrafe ⟨0, euro 2000⟩

/-- § 63 für die Tat am Datum `stichtag`. `verstoss`: ja, nein oder offen. -/
def strafe (stichtag : Datum) (kunden : Nat) (tat : Tat) (verstoss : Wertung) : Ausgang :=
  if Datum.le fassungAb stichtag then
    match verstoss with
    | nein => .keinVerstoss
    | offen => .offen
    | ja => rahmenFuer tat kunden
  else .offen

/-! ## Beispiele -/

/-- Übertragungs- und Netzzugangspflicht: 50 000 bis 100 000 Euro, auch bei einem kleinen Netz. -/
example : strafe ⟨2025, 6, 1⟩ 10 .uebertragung ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Verteilernetz: an der Schwelle (100 000 Kunden) 50 000 bis 100 000 Euro, darunter offen. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .verteilerGross ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide
example : strafe ⟨2025, 6, 1⟩ 99999 .verteilerGross ja = .offen := by decide

/-- Ohne Verstoß keine Strafe, auch bei einem Großnetz. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .verteilerGross nein = .keinVerstoss := by decide

/-- § 21 Abs 3: Mindeststrafe 10 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 3 .abs3Mindest ja = .geldstrafe ⟨euro 10000, euro 20000⟩ := by decide

/-- Vor dem 23. Juni 2018 gibt es kein Ergebnis. -/
example : strafe ⟨2018, 6, 22⟩ 100000 .verteilerGross ja = .offen := by decide
example : strafe ⟨2018, 6, 23⟩ 100000 .verteilerGross ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

end AustrianLawLean.OoeElWOG.Strafen
