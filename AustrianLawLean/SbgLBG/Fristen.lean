import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Totenbeschau-Zeitpunkt und Erdbestattung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986 (LGBl. 84/1986), Gesetzesnummer 10000519, Fassung vom
14. Dezember 2026 (Abruf der Gesamtfassung und der Paragraphenseiten am 14. Dezember 2026), CC BY 4.0.
Dokumentnummern der geltenden Fassungen: § 6 `LSB12005867` (gültig ab 1. Oktober 1986), § 19 `LSB12005880` (gültig ab
1. April 1989), § 20 `LSB40020418` (gültig ab 1. Jänner 2018). Keine künftige Fassung ist angekündigt.

**§ 6 Abs 1 Sbg. LBG 1986:** „Die Totenbeschau ist nach Einlangen der Anzeige (§ 3) so rasch wie möglich, jedoch nicht
vor Ablauf von drei Stunden nach dem vermutlichen Eintritt des Todes, vorzunehmen.“

**§ 19 Abs 3 Sbg. LBG 1986:** „Eine Leiche ist in der Regel nach Ablauf von 48 Stunden und vor Ablauf von 96 Stunden
nach dem Eintritt des Todes zu beerdigen. Ausnahmen hievon können von der Bezirksverwaltungsbehörde bewilligt werden,
wenn sanitätspolizeiliche Bedenken nicht bestehen.“

**§ 19 Abs 4 Sbg. LBG 1986:** „Werden Leichen in besonderen, die Verwesung hindernden Einrichtungen (Kühlräumen)
aufbewahrt, kann die Beerdigung bis längstens 10 Tage nach dem Eintritt des Todes aufgeschoben werden. Ausnahmen hievon
können von der Bezirksverwaltungsbehörde bewilligt werden, wenn sanitätspolizeiliche Bedenken nicht bestehen. Ob und
inwieweit eine Einrichtung zur Aufbewahrung von Leichen in dieser Art geeignet ist, hat die Bezirksverwaltungsbehörde
über Antrag des Eigentümers festzustellen.“

**§ 20 Abs 2 Sbg. LBG 1986:** „Die Bestimmungen des § 19 Abs 3 bis 5 sind auf die Feuerbestattung sinngemäß
anzuwenden.“ Die Regel gilt also auch für die Einäscherung (nicht eigens modelliert).

## Lesarten

* **„In der Regel“ (Lesart):** Das Gesetz gibt die Frist als Regel, die die Bezirksverwaltungsbehörde durch Bewilligung
  durchbrechen kann. Das Modell nennt außerhalb der Regel das Ergebnis `Wertung` (Parameter `ausnahme`), nie „verboten“.
* **„Nach Ablauf von 48 Stunden“ und „vor Ablauf von 96 Stunden“ (Lesart):** Eine Beerdigung, zu der 48 Stunden
  vollständig verstrichen sind, liegt in der Regel; bei 47 verstrichenen Stunden noch nicht. Die Grenze 96 Stunden ist
  eine Obergrenze: bei 95 verstrichenen Stunden liegt die Beerdigung noch in der Regel, bei 96 nicht mehr.
* **Stunden seit dem Eintritt des Todes:** § 19 Abs 3 und 4 zählen ab dem Eintritt des Todes; § 6 Abs 1 zählt ab dem
  vermuteten Eintritt. Das Modell übernimmt die Stunden als Eingabe.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 (Lvwg und Vwgh, Suchworte ‚Leichen- und Bestattungsgesetz‘ und ‚Erdbestattung‘): Kein
Treffer des Lvwg betrifft Salzburg. Der VwGH 2003/11/0191 vom 21. November 2006 (ECLI:AT:VWGH:2006:2003110191.X00)
betrifft eine Enteignung nach § 27, nicht § 19 oder § 20. Die Regel des § 19 Abs 3 (48 bis 96 Stunden) ist deshalb nach dem Wortlaut gelesen.

## Befunde

* **Die Regel läuft auf eine halboffene Spanne (`inRegel_iff`):** In der Regel ist eine Erdbestattung genau dann,
  wenn die Stunden `h` die Ungleichung `48 ≤ h < 96` erfüllen.
* **Außerhalb der Regel entscheidet die Ausnahme, nicht die Zeit allein (`erdbestattungW_ausserhalb`):** Eine Beerdigung
  vor Ablauf von 48 Stunden und eine ab 96 Stunden hängen nur an der Wertung der Ausnahme.
* **Der Kühlraum öffnet bis zur 240. Stunde einen zweiten Weg, aber nur bei Aufbewahrung in einer Einrichtung und
  Eignung (`kuehlraum_verlaengert`):** Ist die Einrichtung geeignet, reicht das allein; sonst bleibt die Ausnahme, und die
  Ausnahme hebt der Kühlraum nie auf. Ohne Aufbewahrung im Kühlraum bleibt es bei der Ausnahme
  (`ohne_kuehlraum_nur_ausnahme`).
* **Ein Fall über zehn Tagen ist nie `ja` ohne Ausnahme (`nach_zehn_tagen_nur_ausnahme`).**

## Nicht modelliert

* Die Totenbeschau nach § 6 Abs 1 „so rasch wie möglich“; die Anzeige nach § 3 und der Totenbeschaubefund stehen in
  `SbgLBG/Totenbeschau.lean`. Nach § 19 Abs 5 lässt die Verwaltung der Bestattungsanlage die Beerdigung nur zu, wenn ihr eine
  Ausfertigung des Befundes vorliegt; diese Tatsache erfasst das Modell nicht.
* Bestimmung der Bestattungsart und des Bestattungsortes (§ 15 Abs 1 bis 3), Vorsorge für die Bestattung (§ 16), Kosten.
* Die Ausnahmen selbst: Das Modell nennt ihren Ausgang als Wertung, nicht als Rechtsfolge.
* Erdbestattung nur auf Friedhöfen oder genehmigten Begräbnisstätten (§ 19 Abs 1 und 2), die Feuerbestattungsanlage und
  die Entfernung von Implantaten (§ 20 Abs 1 und 2 Satz 2 und 3), die Beisetzung der Urne (§ 21).
-/

-- Modultabelle: §§ 6 Abs 1, 19 Abs 3 und 4, 20 Abs 2 Sbg. LBG 1986: Totenbeschau, Erdbestattung in der Regel, Kühlraum | `inRegel_iff`, `erdbestattungW_ausserhalb`, `kuehlraum_verlaengert`

namespace AustrianLawLean.SbgLBG.Fristen

open AustrianLawLean.Grundlagen.Wertung

/-- § 6 Abs 1 Sbg. LBG 1986: Die Totenbeschau ist frühestens drei Stunden nach dem vermuteten Eintritt des Todes
vorzunehmen. -/
def totenbeschauFruehestensStunden : Nat := 3

/-- § 6 Abs 1 (Lesart: „nicht vor Ablauf von drei Stunden“ heißt ab der dritten Stunde zulässig): Der Zeitpunkt der
Totenbeschau ist zulässig, wenn er `stunden` Stunden nach dem vermuteten Eintritt des Todes liegt. -/
def totenbeschauZeitpunktZulaessig (stunden : Nat) : Bool :=
  decide (totenbeschauFruehestensStunden ≤ stunden)

/-- Lage einer Erdbestattung zur Regelfrist des § 19 Abs 3 (Lesart: `48 ≤ h < 96`). -/
inductive Lage where
  /-- Vor Ablauf von 48 Stunden: außerhalb der Regel, nur mit Ausnahme. -/
  | vorRegel
  /-- Nach Ablauf von 48 und vor Ablauf von 96 Stunden: in der Regel. -/
  | inRegel
  /-- Ab 96 Stunden: außerhalb der Regel, nur mit Ausnahme. -/
  | nachRegel
  deriving DecidableEq, Repr

/-- § 19 Abs 3 Sbg. LBG 1986, Lesart der Stunden seit dem Eintritt des Todes. -/
def erdbestattungLage (stunden : Nat) : Lage :=
  if stunden < 48 then .vorRegel
  else if stunden < 96 then .inRegel
  else .nachRegel

/-- § 19 Abs 3 Satz 1 und Satz 2 als Ergebnis: in der Regel `ja`; außerhalb der Regel entscheidet die Ausnahme der
Bezirksverwaltungsbehörde (`ausnahme`, Wertung). -/
def erdbestattungW (stunden : Nat) (ausnahme : Wertung) : Wertung :=
  match erdbestattungLage stunden with
  | .inRegel => .ja
  | _ => ausnahme

/-- § 19 Abs 3 und 4 zusammen: Vor Ablauf von 48 Stunden entscheidet die Ausnahme; in der Regel ist die Beerdigung `ja`.
Ab 96 Stunden, bis zur 240. Stunde (zehn Tage), gibt es zwei Wege: die Ausnahme (`ausnahme`) oder den Kühlraum des
§ 19 Abs 4, wenn die Leiche in einer Einrichtung aufbewahrt wird (`kuehlraumAufbewahrt`, Tatsache) und die Eignung
festgestellt ist (`geeignet`, Wertung der Bezirksverwaltungsbehörde). Beide Wege sind alternativ, daher `oder`. -/
def erdbestattungGesamtW (stunden : Nat) (kuehlraumAufbewahrt : Bool) (geeignet : Wertung)
    (ausnahme : Wertung) : Wertung :=
  if stunden < 48 then ausnahme
  else if stunden < 96 then .ja
  else if decide (stunden ≤ 240) && kuehlraumAufbewahrt then Wertung.oder geeignet ausnahme
  else ausnahme

/-- Die Regelfrist ist eine halboffene Spanne: in der Regel genau für `48 ≤ h < 96`. -/
theorem inRegel_iff (h : Nat) : erdbestattungLage h = .inRegel ↔ 48 ≤ h ∧ h < 96 := by
  unfold erdbestattungLage
  by_cases h1 : h < 48 <;> by_cases h2 : h < 96 <;> simp [h1, h2] <;> omega

/-- Außerhalb der Regel entscheidet die Ausnahme allein. -/
theorem erdbestattungW_ausserhalb (h : Nat) (a : Wertung) (hr : ¬ (48 ≤ h ∧ h < 96)) :
    erdbestattungW h a = a := by
  unfold erdbestattungW
  cases hl : erdbestattungLage h with
  | vorRegel => rfl
  | nachRegel => rfl
  | inRegel => exact absurd ((inRegel_iff h).mp hl) hr

/-- Mit Aufbewahrung im Kühlraum bis zur 240. Stunde gilt Kühlraum oder Ausnahme, alternativ. -/
theorem kuehlraum_verlaengert (h : Nat) (a g : Wertung) (h96 : 96 ≤ h) (h240 : h ≤ 240) :
    erdbestattungGesamtW h true g a = Wertung.oder g a := by
  unfold erdbestattungGesamtW
  have h1 : ¬ h < 48 := by omega
  have h2 : ¬ h < 96 := by omega
  simp [h1, h2, h240]

/-- Ohne Aufbewahrung im Kühlraum bleibt es ab 96 Stunden bei der Ausnahme, auch bei geeigneter Einrichtung. -/
theorem ohne_kuehlraum_nur_ausnahme (h : Nat) (a g : Wertung) (h96 : 96 ≤ h) :
    erdbestattungGesamtW h false g a = a := by
  unfold erdbestattungGesamtW
  have h1 : ¬ h < 48 := by omega
  have h2 : ¬ h < 96 := by omega
  simp [h1, h2]

/-- Nach zehn Tagen (mehr als 240 Stunden) ist eine Erdbestattung nur mit Ausnahme zulässig, auch im Kühlraum. -/
theorem nach_zehn_tagen_nur_ausnahme (h : Nat) (hh : 240 < h) (a g : Wertung) (k : Bool) :
    erdbestattungGesamtW h k g a = a := by
  unfold erdbestattungGesamtW
  have h1 : ¬ h < 48 := by omega
  have h2 : ¬ h < 96 := by omega
  have h3 : ¬ h ≤ 240 := by omega
  simp [h1, h2, h3]

/-- Beispiele, die die Ergebnisse erreichen: Grenze 47 und 48 Stunden, Grenze 95 und 96 Stunden. -/
example : erdbestattungLage 47 = .vorRegel ∧ erdbestattungLage 48 = .inRegel := by decide
example : erdbestattungLage 95 = .inRegel ∧ erdbestattungLage 96 = .nachRegel := by decide
example : erdbestattungW 60 .nein = .ja := by decide
example : erdbestattungW 47 .nein = .nein := by decide
example : erdbestattungW 97 .offen = .offen := by decide
example : erdbestattungGesamtW 120 true .ja .nein = .ja := by decide
example : erdbestattungGesamtW 120 false .ja .nein = .nein := by decide

/-- Die allgemeinen Sätze an Zahlen: 30 Stunden liegen außerhalb der Regel, es entscheidet die Ausnahme; 72 Stunden
liegen in der Regel; nach 150 Stunden im Kühlraum genügt die festgestellte Eignung, ohne Kühlraum entscheidet die
Ausnahme; nach 300 Stunden entscheidet auch im Kühlraum nur die Ausnahme. -/
example : erdbestattungW 30 .offen = .offen := erdbestattungW_ausserhalb 30 .offen (by decide)
example : erdbestattungLage 72 = .inRegel := (inRegel_iff 72).mpr (by decide)
example : erdbestattungGesamtW 150 true .ja .nein = .ja := by
  rw [kuehlraum_verlaengert 150 .nein .ja (by decide) (by decide)]; decide
example : erdbestattungGesamtW 150 false .ja .nein = .nein :=
  ohne_kuehlraum_nur_ausnahme 150 .nein .ja (by decide)
example : erdbestattungGesamtW 300 true .ja .nein = .nein :=
  nach_zehn_tagen_nur_ausnahme 300 (by decide) .nein .ja true

/-- Totenbeschau: nach drei verstrichenen Stunden zulässig, nach zwei nicht. -/
theorem totenbeschau_grenze :
    totenbeschauZeitpunktZulaessig 2 = false ∧ totenbeschauZeitpunktZulaessig 3 = true := by
  decide

end AustrianLawLean.SbgLBG.Fristen
