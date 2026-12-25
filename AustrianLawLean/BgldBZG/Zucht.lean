import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Burgenländisches Bienenzuchtgesetz (BgldBZG): Anerkannte Belegstellen und Schutzgebiete (§ 16, § 17)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 25. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`10000056`, LGBl.Nr. 14/1965). Dokumentnummern: § 16 `LBG12000907`, § 17 `LBG40009483`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 17 Abs 1:** „Das Schutzgebiet umfaßt das Gelände um die Belegstelle mit einem Radius von mindestens 4 km und höchstens
  5 km, von der Belegstelle aus gemessen.“
* **§ 17 Abs 2:** „Die zur Zeit der Erklärung eines Gebietes zum Schutzgebiet in demselben befindlichen Wandervölker sind
  sofort mit Beendigung der Tracht abzuziehen. Neue Wanderungen in das Schutzgebiet sind unzulässig.“
* **§ 17 Abs 3:** „Standvölker sind innerhalb eines Jahres nach der Festlegung des Schutzgebietes aus diesem zu verbringen. In
  Grenzlagen des Schutzgebietes kann auch eine Umweiselung der Standvölker auf die entsprechende Rasse erfolgen, die in der
  Belegstelle gezüchtet wird.“

## Rechtsprechung

VwGH 12. 12. 2002, 2002/07/0109 (Anerkennung einer Belegstelle; RIS-Rechtssätze):
* Standimker zeigen mit dem Hinweis, dass § 17 sie zur Verbringung zwinge, keine Rechtswidrigkeit des Anerkennungsbescheides auf
  (ECLI:AT:VWGH:2002:2002070109.X07).
* In das Eigentum an einem Grundstück greift die Verbringungspflicht nach § 17 Abs 3 nur insoweit ein, als Imker ihre
  Standvölker von eigenen Liegenschaften verbringen müssen (X08).
* Die Verbringungspflicht entsteht erst mit einem weiteren normativen Verwaltungsakt, der Festlegung des Schutzgebiets. Erginge er
  als Verordnung, reichte er gegenüber allen Imkern, »die im betroffenen Gebiet bereits Bienenstände errichtet haben oder in
  Zukunft erst errichten wollen« (ECLI:AT:VWGH:2002:2002070109.X10). Die Stelle steht im Zusammenhang mit der Anfechtbarkeit
  der Festlegung; über erst später aufgestellte Stände hat der VwGH nicht entschieden. `anordnung` bleibt dafür
  `.nichtGeregelt`; der Tag der Festlegung ist die Eingabe `festlegung`.

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Belegstelle‘ und ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh).
Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: zum Burgenländischen Bienenzuchtgesetz nichts gefunden.

**Annahmen (Lesarten):** (1) Der Radius der Verordnung ist eine Eingabe; liegt er außerhalb von 4 bis 5 km, ist das Ergebnis
`none` (unmögliche Festlegung). (2) Eine Entfernung genau am Radius liegt im Schutzgebiet. (3) Grenzlage und Umweiselung
stellt der Aufrufer fest; die Umweiselung ist eine Möglichkeit (‚kann‘), keine Pflicht der Behörde. (4) Ob das Ende der
Jahresfrist auf einem freien Tag rückt, ist offen. (5) Das Kalenderjahr der Frist läuft ab dem Tag der Festlegung.

## Geltungsbeginn

§ 16 gilt seit 18. März 1965, § 17 (`LBG40009483`) seit 31. Jänner 1970. Die Fristrechnungen antworten für frühere Tage
`none`; `imSchutzgebiet` hat keinen Tag als Eingabe und beschreibt die Fassung vom 25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

Die Voraussetzungen und das Verfahren der Anerkennung (§ 16 Abs 1 bis 4, Anhörung der Landwirtschaftskammer), die
Zuchtbedingungen, die Zustimmung der Belegstelle zu jeder nachträglichen Umweiselung (§ 17 Abs 3 letzter Satz) und die
Kontrolle durch die Organe der Belegstelle (§ 17 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16, 17 Bgld. Bienenzuchtgesetz (Schutzgebiete) | `bgld_schutzgebiet_grenzen`, `bgld_standvolk_ein_jahr`

namespace AustrianLawLean.BgldBZG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn des § 17 in der geltenden Fassung. -/
def geltungsbeginn : Datum := ⟨1970, 1, 31⟩

/-- Liegt ein Ort in `meter` Entfernung im Schutzgebiet mit dem festgelegten Radius? `none`, wenn der Radius nicht zwischen
4 000 und 5 000 Metern liegt (§ 17 Abs 1). -/
def imSchutzgebiet (radius meter : Nat) : Option Bool :=
  if 4000 ≤ radius ∧ radius ≤ 5000 then some (decide (meter ≤ radius)) else none

/-- § 17 Abs 2 und 3: Was mit einem Volk im Schutzgebiet geschieht. -/
inductive Anordnung where
  /-- Außerhalb des Schutzgebiets: § 17 ordnet nichts an. -/
  | keine
  /-- Wandervolk, das schon da war: mit Beendigung der Tracht sofort abziehen. -/
  | nachTrachtAbziehen
  /-- Neue Wanderung: unzulässig. -/
  | wanderungUnzulaessig
  /-- Standvolk: binnen eines Jahres verbringen. -/
  | verbringen
  /-- Standvolk in Grenzlage: verbringen oder umweiseln. -/
  | verbringenOderUmweiseln
  /-- Erst nach der Festlegung aufgestelltes Standvolk: § 17 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ein Bienenvolk in der Lage zum Schutzgebiet. -/
structure Volk where
  wandervolk : Bool
  schonDaBeiErklaerung : Bool
  grenzlage : Bool

/-- § 17 Abs 2 und 3. `festlegung`: Tag, an dem das Schutzgebiet festgelegt wurde; `none` vor dem 31. Jänner 1970. -/
def anordnung (festlegung : Datum) (im : Bool) (v : Volk) : Option Anordnung :=
  if le geltungsbeginn festlegung then
    some (if !im then .keine
      else if v.wandervolk then (if v.schonDaBeiErklaerung then .nachTrachtAbziehen else .wanderungUnzulaessig)
      else if !v.schonDaBeiErklaerung then .nichtGeregelt
      else if v.grenzlage then .verbringenOderUmweiseln else .verbringen)
  else none

/-- § 17 Abs 3 Satz 1: Ist das Verbringen am Tag `verbracht` innerhalb eines Jahres nach der Festlegung? -/
def verbringungRechtzeitig (festlegung verbracht : Datum) : Option Wertung :=
  if le geltungsbeginn festlegung then bisW (plusJahre festlegung 1) verbracht else none

/-- § 17 Abs 1: 4 km und 5 km sind die Grenzen des Radius; die Entfernung am Radius liegt im Gebiet. -/
theorem bgld_schutzgebiet_grenzen :
    imSchutzgebiet 4000 4000 = some true ∧ imSchutzgebiet 4000 4001 = some false ∧
    imSchutzgebiet 5000 4500 = some true ∧ imSchutzgebiet 3999 100 = none ∧ imSchutzgebiet 5001 100 = none := by decide

/-- § 17 Abs 2 und 3: die Anordnungen je nach Volk. -/
theorem bgld_anordnungen :
    anordnung ⟨2027, 4, 1⟩ false ⟨false, false, false⟩ = some .keine ∧
    anordnung ⟨2027, 4, 1⟩ true ⟨true, true, false⟩ = some .nachTrachtAbziehen ∧
    anordnung ⟨2027, 4, 1⟩ true ⟨true, false, false⟩ = some .wanderungUnzulaessig ∧
    anordnung ⟨2027, 4, 1⟩ true ⟨false, true, false⟩ = some .verbringen ∧
    anordnung ⟨2027, 4, 1⟩ true ⟨false, true, true⟩ = some .verbringenOderUmweiseln ∧
    anordnung ⟨2027, 4, 1⟩ true ⟨false, false, false⟩ = some .nichtGeregelt ∧
    anordnung ⟨1969, 4, 1⟩ true ⟨true, false, false⟩ = none := by decide +kernel

/-- § 17 Abs 3: ein Jahr ab der Festlegung am 1. April 2027: bis Samstag, 1. April 2028 `ja`; der Samstag lässt den Montag offen. -/
theorem bgld_standvolk_ein_jahr :
    verbringungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 1⟩ = some .ja ∧
    verbringungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 3⟩ = some .offen ∧
    verbringungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 4⟩ = some .nein := by decide +kernel

/-- Für jeden zulässigen Radius gilt: Was bei 4 km im Gebiet liegt, liegt auch bei 5 km darin. -/
theorem bgld_radius_monoton (r r' meter : Nat) (hr : 4000 ≤ r) (h : r ≤ r') (hr' : r' ≤ 5000)
    (hm : imSchutzgebiet r meter = some true) : imSchutzgebiet r' meter = some true := by
  have h1 : 4000 ≤ r ∧ r ≤ 5000 := ⟨hr, Nat.le_trans h hr'⟩
  have h2 : 4000 ≤ r' ∧ r' ≤ 5000 := ⟨Nat.le_trans hr h, hr'⟩
  simp only [imSchutzgebiet, h1, h2, and_self, ite_true, Option.some.injEq, decide_eq_true_eq] at hm ⊢
  omega

example : imSchutzgebiet 4800 4500 = some true :=
  bgld_radius_monoton 4500 4800 4500 (by omega) (by omega) (by omega) (by decide)

end AustrianLawLean.BgldBZG.Zucht
