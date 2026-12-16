import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017 (K-StrG 2017): Bauten außerhalb des Ortsgebiets an Straßen (§ 48) und Zustimmung (§ 49)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000303,
Stammfassung LGBl. Nr. 8/2017 (Wiederverlautbarung), zuletzt geändert durch LGBl. Nr. 98/2024. Dokumentnummern der geltenden
Fassung: § 47 `LKT40018195` (gültig ab 1. 7. 2023), § 48 `LKT40018194` (gültig ab 1. 7. 2023), § 49 `LKT40011382` (gültig ab 10. 3. 2017).

Zitate:
* **§ 48 Abs 1:** „Bei Landes- und Eisenbahnzufahrtsstraßen außerhalb der Ortsgebiete (§ 7 Abs. 2) dürfen innerhalb einer
  Entfernung von 15 m vom Straßenrand (§ 7 Abs. 3) bauliche Anlagen gemäß § 6 lit. a und b sowie Vorhaben gemäß § 7 Abs. 1 –
  ausgenommen lit. b bis d und o – der Kärntner Bauordnung 1996 und sonstige Anlagen jeder Art, wie Anschüttungen,
  Düngerstätten, Düngergruben, Einfriedungen, private Parkplätze oder Leitungen, weder errichtet noch geändert werden. Die
  Straßenverwaltung (§ 63) hat auf Antrag Ausnahmen zuzustimmen, soweit durch diese Ausnahmen Rücksichten der
  Straßenerhaltung (§ 47 Abs. 4) nicht beeinträchtigt werden.“
* **§ 48 Abs 2:** „Bei Bauführungen und Anlagen der in Abs. 1 angeführten Art an anderen öffentlichen Straßen, ausgenommen an
  überregionalen Radverkehrswegen, außerhalb der Ortsgebiete (§ 7 Abs. 2) ist eine Entfernung von mindestens vier Metern vom
  Straßenrand (§ 7 Abs. 3) einzuhalten. Die Straßenverwaltung darf in berücksichtigungswürdigen Fällen auf Antrag eine geringere
  Entfernung zulassen, wobei die Entfernung von zwei Metern bei Gebäuden und von einem Meter bei Einfriedungen nicht
  unterschritten werden darf.“
* **§ 49 Abs 1:** „Die Straßenbehörde (§ 59) entscheidet auf Antrag über die Ausnahmebewilligung gemäß § 47 Abs. 3 und § 48 Abs. 1
  und 2, wenn die Zustimmung der Straßenverwaltung nicht binnen sechs Wochen nach Einlangen des Antrags erteilt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Kärnten.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche `K-StrG 2017 Bauten`, ein Treffer:
VwGH Ra 2026/06/0065, 15. 9. 2026 (Beschluss). Er nennt § 47 und § 49 K-StrG 2017, nicht § 48; zur 15-m-Zone steht darin nichts.
Eine Entscheidung zu § 48 wurde nicht gefunden. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Die 15-m-Zone gilt nur für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets (`abs1_grenze`):** Auf einer
  Landesstraße ist eine bauliche Anlage in 15 m Abstand ohne Ausnahme verboten, in 16 m nicht. Die Grenze gehört zur Zone
  (Lesart: „innerhalb einer Entfernung von 15 m“ als Abstand ≤ 15).
* **Auf anderen Straßen gilt eine Mindestentfernung von vier Metern (`abs2_mindest_vier`):** Darunter hilft nur eine Ausnahme,
  und die Ausnahme hat eine Untergrenze: zwei Meter bei Gebäuden, ein Meter bei Einfriedungen. Für „sonstige Anlagen“ nennt
  der Wortlaut keine Untergrenze (`sonstige_ohne_untergrenze`, Lesart unten).
* **Die Ausnahme ist nicht unbegrenzt (`ausnahme_untergrenze`):** Der Wortlaut begrenzt nur die Zustimmung; ob sie erteilt wird,
  ist eine Wertung und bleibt offen, solange sie es ist.
* **Ermessen (Abs 2):** Die Straßenverwaltung „darf“ in berücksichtigungswürdigen Fällen auf Antrag zulassen. Das Modell führt
  die Ausnahme als Wertung (Ermessen), nicht als Anspruch. Das Merkmal „berücksichtigungswürdig“ ist eine Wertung und nicht
  formalisiert; die Wertung `ja` heißt deshalb nur „Ausnahme erteilbar“.

## Nicht modelliert

* **§ 47 (Bauten im Ortsgebiet):** Baulinie (Abs 1) und Abstandsvorschriften der Bebauungspläne (Abs 2) sind nicht formalisiert;
  die Straßenbehörde-Ausnahme nach Abs 3 ist nur als Wortlaut genannt.
* **§ 48 Abs 3 (größere Entfernung für gastgewerbliche und ähnliche Betriebe):** eine Wertung der Straßenverwaltung, nicht modelliert.
* **Die Bauordnung 1996 (§ 6 lit a und b, § 7 Abs 1):** nur als Verweis; das Modell nennt die Anlagen nicht.
* **Der Straßenrand (§ 7 Abs 3):** Das Modell nimmt den Abstand bereits vom Straßenrand gemessen an.
* **Straßenart als Voraussetzung:** Abs 1 gilt nur für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets; das Modell
  nimmt die Straßenart als Tatsache an (`abs1Pruefe` hat keine Eingabe dafür). Eisenbahnzufahrtsstraßen und die Ortsgebiets-
  Abgrenzung (§ 7 Abs 2) sind nicht geprüft.
* **Sonstige Anlagen ohne Untergrenze (Abs 2):** Der Wortlaut nennt für sonstige Anlagen keine Untergrenze der Ausnahme. Das Modell
  liest das als Lesart: Die Ausnahme ist dann ohne Untergrenze möglich, nur durch die Wertung begrenzt.
* **§ 49 Abs 2 bis 4 (Beseitigung, Schneeräumung):** nur der Wortlaut in der Übersicht.
-/

namespace AustrianLawLean.KtnStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art der Anlage: bauliche Anlagen nach § 6 lit a und b der Bauordnung, Gebäude, Einfriedungen oder sonstige Anlagen. -/
inductive Anlage where
  | gebaeude
  | einfriedung
  | sonstige
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Zone in Metern für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets. -/
def landesZone : Nat := 15

/-- § 48 Abs 2: Mindestentfernung in Metern für andere öffentliche Straßen außerhalb des Ortsgebiets. -/
def mindestEntfernung : Nat := 4

/-- § 48 Abs 2 Satz 2: Untergrenze der Ausnahme in Metern. `none`: der Wortlaut nennt keine Untergrenze (Lesart: Untergrenze 0). -/
def ausnahmeUntergrenze : Anlage → Option Nat
  | .gebaeude => some 2
  | .einfriedung => some 1
  | .sonstige => none

/-- Ergebnis für eine Anlage nach § 48 Abs 1 (Landes- und Eisenbahnzufahrtsstraße, außerhalb des Ortsgebiets). -/
inductive Ergebnis1 where
  /-- Außerhalb der 15-m-Zone (§ 48 Abs 1 erfasst nur innerhalb). -/
  | ausserhalbZone
  /-- Innerhalb der Zone; die Straßenverwaltung kann die Ausnahme erteilen (Wertung ja, Ermessen). -/
  | ausnahmeZulaessig
  /-- Innerhalb der Zone, Ausnahme nicht zu erteilen (Wertung nein): verboten. -/
  | verboten
  /-- Innerhalb der Zone, Ausnahme offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 1: `ausnahme` ist die Wertung, ob die Straßenverwaltung die Ausnahme zustimmt (Rücksichten der Straßenerhaltung
    nicht beeinträchtigt). -/
def abs1Pruefe (abstand : Nat) (ausnahme : Wertung) : Ergebnis1 :=
  if decide (abstand ≤ landesZone) then
    match ausnahme with
    | ja => .ausnahmeZulaessig
    | nein => .verboten
    | offen => .offen
  else .ausserhalbZone

/-- Ergebnis für eine Anlage nach § 48 Abs 2 (andere öffentliche Straße, außerhalb des Ortsgebiets). -/
inductive Ergebnis2 where
  /-- Mindestentfernung von vier Metern eingehalten. -/
  | ausreichend
  /-- Unterschritten, die Ausnahme kann in berücksichtigungswürdigen Fällen erteilt werden (Wertung ja, über der Untergrenze). -/
  | ausnahmeZulaessig
  /-- Unterschritten, und die Ausnahme scheidet aus (Wertung nein oder unter der Untergrenze). -/
  | zuNah
  /-- Unterschritten, Ausnahme offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 2: `ausnahme` ist die Wertung, ob die Straßenverwaltung auf Antrag eine geringere Entfernung zulässt. Fehlt im
    Wortlaut eine Untergrenze (sonstige Anlagen), gilt die Untergrenze 0 (Lesart). -/
def abs2Pruefe (anlage : Anlage) (abstand : Nat) (ausnahme : Wertung) : Ergebnis2 :=
  if decide (mindestEntfernung ≤ abstand) then .ausreichend
  else if decide ((ausnahmeUntergrenze anlage).getD 0 ≤ abstand) then
    match ausnahme with
    | ja => .ausnahmeZulaessig
    | nein => .zuNah
    | offen => .offen
  else .zuNah

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 48 Abs 1):** Auf einer Landesstraße ist eine Anlage in 15 m Abstand ohne Ausnahme verboten, in 16 m
    liegt sie außerhalb der Zone. -/
theorem abs1_grenze : abs1Pruefe 15 nein = .verboten ∧ abs1Pruefe 16 nein = .ausserhalbZone := by
  decide

/-- **Satz (Mindestentfernung, § 48 Abs 2):** Bei vier Metern ist die Entfernung eingehalten, bei drei nicht. -/
theorem abs2_mindest_vier : abs2Pruefe .gebaeude 4 nein = .ausreichend ∧ abs2Pruefe .gebaeude 3 nein = .zuNah := by
  decide

/-- **Satz (Untergrenze der Ausnahme, § 48 Abs 2 Satz 2):** Bei Gebäuden genügen zwei Meter, bei Einfriedungen ein Meter, darunter
    nicht. Die Ausnahme ist bis zur Untergrenze wirksam. -/
theorem ausnahme_untergrenze :
    abs2Pruefe .gebaeude 2 ja = .ausnahmeZulaessig ∧ abs2Pruefe .gebaeude 1 ja = .zuNah ∧
      abs2Pruefe .einfriedung 1 ja = .ausnahmeZulaessig ∧ abs2Pruefe .einfriedung 0 ja = .zuNah := by
  decide

/-- **Satz (sonstige Anlagen ohne Untergrenze, Lesart):** Für sonstige Anlagen nennt der Wortlaut keine Untergrenze der Ausnahme; die
    Ausnahme ist dann nur durch die Wertung begrenzt. Ohne Ausnahme bleibt es bei „zu nah“. -/
theorem sonstige_ohne_untergrenze :
    abs2Pruefe .sonstige 3 ja = .ausnahmeZulaessig ∧ abs2Pruefe .sonstige 3 nein = .zuNah ∧
      abs2Pruefe .sonstige 4 nein = .ausreichend := by
  decide

/-- **Satz (Zone nach innen, § 48 Abs 1):** Liegt eine Anlage in der 15-m-Zone, liegt jede nähere ebenfalls darin. -/
theorem zone_nach_innen (a b : Nat) (h : a ≤ b) (hb : abs1Pruefe b nein ≠ .ausserhalbZone) :
    abs1Pruefe a nein ≠ .ausserhalbZone := by
  unfold abs1Pruefe at *
  by_cases hbz : b ≤ landesZone
  · have haz : a ≤ landesZone := by unfold landesZone at *; omega
    simp [hbz] at hb
    simp [haz]
  · simp [hbz] at hb

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Gebäude in 10 m Abstand von einer Landesstraße außerhalb des Ortsgebiets ist ohne Ausnahme verboten. -/
example : abs1Pruefe 10 nein = .verboten := by decide

/-- Beispiel: Eine Einfriedung in 1 m Abstand von einer anderen Straße ist mit Ausnahme zulässig. -/
example : abs2Pruefe .einfriedung 1 ja = .ausnahmeZulaessig := by decide

/-- Beispiel: Eine Ausnahme ist für die Straßenverwaltung offen, wenn die Rücksichten offen sind. -/
example : abs1Pruefe 12 offen = .offen := by decide

/-- Beispiel: Ein Gebäude in 4 m Abstand auf einer anderen Straße braucht keine Ausnahme. -/
example : abs2Pruefe .gebaeude 4 offen = .ausreichend := by decide

end AustrianLawLean.KtnStrG.Bauabstand
