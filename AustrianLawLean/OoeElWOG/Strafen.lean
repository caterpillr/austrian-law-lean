import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Elektrizitaet.Strafrahmen

/-!
# Oö. Elektrizitätswirtschafts- und -organisationsgesetz 2006: Strafrahmen (§ 63 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. ElWOG 2006, Gesetzesnummer 20000397, Gesamtfassung am 2. Jänner 2027. Dokumentnummer
des § 63: `LOO40018850` (in Fassung seit 23. Juni 2018; davor 18. Dezember 2014 bis 22. Juni 2018 und ältere). Für Taten
vor dem 23. Juni 2018 gibt das Modell `offen` aus.

Zitate (Wortlaut der Gesamtfassung):
* **§ 63 Abs 1:** „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe von mindestens 50.000 Euro
  bis zu 100.000 Euro zu bestrafen, wer 1. entgegen § 24 in Verbindung mit § 27 Abs. 1 seinen Pflichten gegenüber
  Netzzugangsberechtigten nicht nachkommt, 2. entgegen § 29 seinen Pflichten als Übertragungsnetzbetreiber nicht nachkommt, 3. …“
  Z 4 bis 15 nennen die Bedingung „an dessen Netz mindestens 100.000 Kundinnen bzw. Kunden angeschlossen sind“, Z 4 etwa so:
  „entgegen § 31 als Verteilernetzbetreiber, an dessen Netz mindestens 100.000 Kundinnen bzw. Kunden angeschlossen sind, ein
  Verteilernetz ohne Konzession betreibt,“.
* **§ 63 Abs 2:** „… mit einer Geldstrafe bis zu 50.000 Euro zu bestrafen, wer entgegen § 25 Abs. 7 bis 9 seinen Pflichten als
  Netzbetreiber nicht oder nicht rechtzeitig nachkommt.“
* **§ 63 Abs 3:** „… mit einer Geldstrafe bis zu 20.000 Euro zu bestrafen, wer 1. entgegen § 6 Abs. 1 und 3 eine
  Stromerzeugungsanlage errichtet, wesentlich ändert oder betreibt …, 2. entgegen § 21 seinen Pflichten als Stromerzeuger nicht
  nachkommt, wobei bei Verstößen gegen § 21 Abs. 3 die Mindeststrafe mindestens 10.000 Euro beträgt, … 5. entgegen § 31 ein
  Verteilernetz ohne Konzession betreibt, … 10. entgegen § 50a Abs. 2 seinen Pflichten als Regelzonenführer nicht nachkommt, wobei die
  Mindeststrafe 10.000 Euro beträgt, …“ Z 3 bis 9 und 11 bis 13 nennen keine Kundenschwelle.
* **§ 63 Abs 4:** „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.000 Euro zu
  bestrafen, wer …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Die Kundenzahl ist eine Eingabe (`Elektrizitaet.istGrossNetz`, mindestens 100 000 Kunden am Netz). Der Text sagt nicht, zu welchem
  Zeitpunkt sie gezählt wird.
* Einige Pflichten stehen in Abs 1 mit Schwelle und in Abs 3 ohne (§ 29 in Abs 1 Z 2 und Abs 3 Z 4; § 31 in Abs 1 Z 4 und Abs 3 Z 5;
  § 40, § 50, § 54 und § 55 ebenso). Der Text hat keine Klausel, die einen Vorrang anordnet (anders als § 71 Abs 1 des Kärntner
  Gesetzes). Für diese Überlappung gibt das Modell bei einem Großnetz `offen` aus: zwei Lesarten, 50 000 bis 100 000 Euro oder
  bis 20 000 Euro.
* Pflichten nur aus Abs 1 mit Schwelle (§ 33, § 47 Abs 1 Z 4, § 51a, § 51b) nennt Abs 3 nicht. Unter 100 000 Kunden gibt das Modell
  dort `offen` aus, nicht „straflos“: § 63 enthält für diese Fälle keinen Rahmen.
* Abs 3 Z 5 (§ 31, Betrieb ohne Konzession) hat keine Kundenschwelle.

## Geltungsbeginn

Vor dem 23. Juni 2018 gibt `strafe` `offen` aus.

## Befunde

* **Übertragungsnetz und Netzzugang (Abs 1 Z 1 und 3) kosten bei jeder Größe 50 000 bis 100 000 Euro** (`uebertragung`).
  Für § 29 gibt es zwei Rahmen (Abs 1 Z 2 und Abs 3 Z 4), deshalb `offen` (`uebertragungUeberlappung`).
* **Der Betrieb ohne Konzession kennt in Abs 3 keine Kundenschwelle.** Ein Verteilernetz mit 60 000 Kunden: bis 20 000 Euro
  (`verteilerGrossUeberlappung`). Bei mindestens 100 000 Kunden: `offen`, zwei Lesarten.
* **Die Mindeststrafe von 10 000 Euro gilt in Abs 3 für zwei Verstöße**: § 21 Abs 3 (Z 2) und § 50a Abs 2 (Z 10).

## Nicht modelliert

* Die einzelnen Pflichten der Z 1 bis 15 und Abs 3 Z 1 bis 13 (Zuordnung der Tatbestände zu den Pflichten der §§ 24 bis 60): nur als
  Tatgruppen (`Tat`-Eingaben) nachgebildet, nicht inhaltlich geprüft; der Aufrufer ordnet den Verstoß zu.
* § 63 Abs 3 Z 1a und Abs 4 Z 1 bis 4 (Einzelheiten): nicht modelliert.
* Das Zusammentreffen mit dem Bundesrecht (ElWG 2025, §§ 100 bis 104 des Netzzugangs): der Landestext sagt dazu nichts; das Modell
  gibt den Rahmen des Landesgesetzes aus und prüft das Bundesrecht nicht.
-/

-- Modultabelle: § 63 Oö. ElWOG 2006 (Strafrahmen: 50 000 bis 100 000 Euro bei Übertragung und Großnetzen, bis 20 000 Euro ohne Kundenschwelle in Abs 3, Mindeststrafen 10 000 Euro) | `ooe_strafe_gross`, `ooe_strafe_konzession`, `ooe_strafe_mindest`

namespace AustrianLawLean.OoeElWOG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet

/-- Beginn der Fassung von § 63 (23. Juni 2018). -/
def fassungAb : Datum := ⟨2018, 6, 23⟩

/-- Tatgruppen:
    `uebertragung`: Abs 1 Z 1 und Z 3 (jede Netzgröße, 50 000 bis 100 000 Euro);
    `uebertragungUeberlappung`: Abs 1 Z 2 bei § 29, der auch Abs 3 Z 4 nennt;
    `verteilerGross`: Abs 1 Z 5, 6, 8, 10, 11 (nur Netze mit mindestens 100 000 Kunden; Abs 3 nennt sie nicht);
    `verteilerGrossUeberlappung`: Abs 1 Z 4, 7, 9, 12 bis 15 (bei Großnetzen zugleich Abs 3, sonst nur Abs 3 bis 20 000 Euro);
    `abs2`: § 25 Abs 7 bis 9 (bis 50 000 Euro); `abs3`: Abs 3 ohne Kundenschwelle (bis 20 000 Euro);
    `abs3Mindest`: Abs 3 Z 2 bei § 21 Abs 3 und Z 10 bei § 50a Abs 2 (10 000 bis 20 000 Euro); `abs4`: Abs 4 (bis 2 000 Euro). -/
inductive Tat where
  | uebertragung
  | uebertragungUeberlappung
  | verteilerGross
  | verteilerGrossUeberlappung
  | abs2
  | abs3
  | abs3Mindest
  | abs4
  deriving DecidableEq, Repr

/-- Ergebnis: `geldstrafe` mit Rahmen in Cent, `keinVerstoss`, `offen` (zwei Lesarten oder kein Rahmen im Text). -/
inductive Ausgang where
  | geldstrafe (r : Strafrahmen)
  | keinVerstoss
  | offen
  deriving DecidableEq, Repr

/-- Der Rahmen einer Tatgruppe bei `kunden` Kunden am Netz. Großnetz: mindestens 100 000 Kunden (`istGrossNetz`). -/
def rahmenFuer (tat : Tat) (kunden : Nat) : Ausgang :=
  match tat with
  | .uebertragung => .geldstrafe ⟨euro 50000, euro 100000⟩
  | .uebertragungUeberlappung => .offen
  | .verteilerGross => if istGrossNetz kunden then .geldstrafe ⟨euro 50000, euro 100000⟩ else .offen
  | .verteilerGrossUeberlappung => if istGrossNetz kunden then .offen else .geldstrafe ⟨0, euro 20000⟩
  | .abs2 => .geldstrafe ⟨0, euro 50000⟩
  | .abs3 => .geldstrafe ⟨0, euro 20000⟩
  | .abs3Mindest => .geldstrafe ⟨euro 10000, euro 20000⟩
  | .abs4 => .geldstrafe ⟨0, euro 2000⟩

/-- § 63 für die Tat am Datum `stichtag`. `verstoss`: ja, nein, offen. Welche Tatgruppe den Verstoß erfasst, entscheidet der Aufrufer
    anhand des Wortlauts; nennen Abs 1 und Abs 3 denselben Verstoß, nimmt er die Gruppe mit „Überlappung“. -/
def strafe (stichtag : Datum) (kunden : Nat) (tat : Tat) (verstoss : Wertung) : Ausgang :=
  if Datum.le fassungAb stichtag then
    match verstoss with
    | nein => .keinVerstoss
    | offen => .offen
    | ja => rahmenFuer tat kunden
  else .offen

/-! ## Beispiele -/

/-- Übertragungsnetz: 50 000 bis 100 000 Euro, auch bei einem kleinen Netz. -/
example : strafe ⟨2025, 6, 1⟩ 10 .uebertragung ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Verteilernetz ohne Konzession bei 60 000 Kunden: Abs 3 Z 5 ohne Schwelle, bis 20 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 60000 .verteilerGrossUeberlappung ja = .geldstrafe ⟨0, euro 20000⟩ := by decide

/-- Bei einem Großnetz (100 000 Kunden) bei derselben Pflicht: zwei Lesarten, offen. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .verteilerGrossUeberlappung ja = .offen := by decide

/-- Eine Pflicht nur aus Abs 1 (§ 33, kein Gegenstück in Abs 3): unter 100 000 Kunden kein Rahmen im Text, offen. -/
example : strafe ⟨2025, 6, 1⟩ 99999 .verteilerGross ja = .offen := by decide
example : strafe ⟨2025, 6, 1⟩ 100000 .verteilerGross ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Ohne Verstoß keine Strafe, auch bei einem Großnetz. -/
example : strafe ⟨2025, 6, 1⟩ 100000 .verteilerGross nein = .keinVerstoss := by decide

/-- § 21 Abs 3 und § 50a Abs 2: Mindeststrafe 10 000 Euro. -/
example : strafe ⟨2025, 6, 1⟩ 3 .abs3Mindest ja = .geldstrafe ⟨euro 10000, euro 20000⟩ := by decide

/-- Vor dem 23. Juni 2018 gibt es kein Ergebnis. -/
example : strafe ⟨2018, 6, 22⟩ 100000 .verteilerGross ja = .offen := by decide
example : strafe ⟨2018, 6, 23⟩ 100000 .verteilerGross ja = .geldstrafe ⟨euro 50000, euro 100000⟩ := by decide

/-- Die Pflichten nur aus Abs 1 mit Kundenschwelle kosten genau ab 100 000 Kunden 50 000 bis 100 000 Euro. -/
theorem ooe_strafe_gross (kunden : Nat) :
    strafe ⟨2025, 6, 1⟩ kunden .verteilerGross ja = .geldstrafe ⟨euro 50000, euro 100000⟩ ↔ 100000 ≤ kunden := by
  have h : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  by_cases hk : 100000 ≤ kunden <;> simp [strafe, h, hk, rahmenFuer, istGrossNetz, grossNetzSchwelle, euro]

/-- Unter 100 000 Kunden bleibt bei den auch in Abs 3 genannten Pflichten (etwa Betrieb ohne Konzession) der Rahmen bis 20 000 Euro. -/
theorem ooe_strafe_konzession (kunden : Nat) (h : kunden < 100000) :
    strafe ⟨2025, 6, 1⟩ kunden .verteilerGrossUeberlappung ja = .geldstrafe ⟨0, euro 20000⟩ := by
  have h1 : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  have h2 : ¬ 100000 ≤ kunden := by omega
  simp [strafe, h1, rahmenFuer, istGrossNetz, grossNetzSchwelle, h2]

/-- Eine Mindeststrafe gibt es nur bei den Übertragungs- und Großnetzpflichten des Abs 1 und den zwei Fällen mit 10 000 Euro. -/
theorem ooe_strafe_mindest (kunden : Nat) (tat : Tat) (r : Strafrahmen)
    (h : strafe ⟨2025, 6, 1⟩ kunden tat ja = .geldstrafe r) (hr : r.mindestCent ≠ 0) :
    tat = .uebertragung ∨ tat = .verteilerGross ∨ tat = .abs3Mindest := by
  have h1 : Datum.le fassungAb ⟨2025, 6, 1⟩ = true := by decide
  simp only [strafe, h1, ite_true] at h
  cases tat <;> simp only [rahmenFuer] at h <;> (try split at h) <;> simp_all [euro] <;> (subst h; simp at hr)

end AustrianLawLean.OoeElWOG.Strafen
