import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NTG.Tarif

/-!
# Notariatstarifgesetz (NTG): Zeitgebühr (§§ 6, 27, 28)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267), Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 6 `NOR12029172`; § 26 `NOR40022038`; § 27 `NOR12029193`;
§ 28 `NOR12029194`.

Zitate:
* **§ 6 Abs 1 NTG:** „Kann die Gebühr nicht nach dem Wert des Gegenstandes berechnet werden, so ist, soweit nicht
  anderes bestimmt ist, eine Gebühr zu entrichten, die sich nach der auf die Tätigkeit verwendeten Zeit bestimmt.“
* **§ 6 Abs 4 NTG:** „so gebührt dem Notar neben der Wert- oder festen Gebühr die Gebühr für die Zeit, die für den
  Gang zu und von dem Ort der Vornahme der Tätigkeit außerhalb der Kanzlei des Notars aufgewendet werden mußte.“
* **§ 27 NTG:** „so hat er außer auf allfällige Entfernungsgebühren nur Anspruch auf die einfache Zeitgebühr, jedoch
  nie auf mehr, als die Gebühr des ersten Notars beträgt.“
* **§ 28 Z 1 NTG:** „für die Errichtung von letztwilligen Anordnungen das Dreifache“
* **§ 28 Z 4 NTG:** „wird hierbei jedoch ein unter die §§ 18 bis 20 oder 22 fallendes Geschäft beurkundet, so hat
  hierfür der Notar Anspruch auf die Wertgebühr, sofern diese höher ist als die Zeitgebühr.“

## Geltungsbeginn

Die Beträge gelten für Tätigkeiten ab dem 1. Mai 2023 (BGBl. II Nr. 132/2023 § 2); davor `none`. Die §§ 6, 27 und
28 gelten seit 1. Jänner 1974 unverändert (§ 36 NTG), § 26 in der Fassung BGBl. I Nr. 98/2001.

## Lesarten

* **§ 6 Abs 2** zählt neben der Verfassung die Vorbesprechungen, sonstigen Vorarbeiten und den Gang zum und vom
  auswärtigen Ort; die Minuten werden addiert und erst die Summe in angefangene halbe Stunden gerechnet.
* **§ 6 Abs 3:** Für Leistungen mit fester Gebühr gilt diese; ihre Minuten zählen dann nicht.
* **§ 28:** Die Vervielfachung bezieht sich auf die Zeitgebühr nach § 26 (je angefangene halbe Stunde 12,90 Euro).
* **Beträge** ab 1. Mai 2023 (siehe `Tarif`).

## Rechtsprechung

Abfrage: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, 25. Dezember 2026). Keiner
betrifft die §§ 6, 27 oder 28; RS0070769 (ECLI:AT:OGH0002:1993:RS0070769) behandelt die mit der Wertgebühr
abgegoltenen Besprechungen bei der Errichtung von Urkunden.

## Nicht modelliert

* Ob eine Gebühr „nach dem Wert des Gegenstandes“ berechnet werden kann (Eingabe: die Wertgebühr oder die Zeit).
* § 6 Abs 5 nur als Frage, ob der Ort auswärts liegt (`protestZeitgebuehr`); der Begriff des Ortes und in Wien des
  Gemeindebezirks ist eine Tatsache.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 27, 28 NTG (Zeitgebühr: Wege, feste Gebühren, zweiter Notar, Vielfache) | `testament_dreifach`, `zweiter_notar_hoechstens`, `beurkundung_nie_unter_wertgebuehr`

namespace AustrianLawLean.NTG.Zeitgebuehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.NTG.Tarif

/-! ## § 6: verwendete Zeit -/

/-- Die Zeitanteile nach § 6 Abs 2, in Minuten. -/
structure Zeitaufwand where
  /-- Verfassung und Niederschrift der Urkunde. -/
  verfassen : Nat
  /-- Vorbereitende Besprechungen mit den Beteiligten. -/
  besprechungen : Nat
  /-- Sonstige Vorarbeiten des Notars. -/
  vorarbeiten : Nat
  /-- Gang zu und von dem Ort der Verhandlung außerhalb der Kanzlei. -/
  wege : Nat
  /-- § 6 Abs 3: davon Zeit für Leistungen, für die feste Gebühren bestehen. -/
  mitFesterGebuehr : Nat

/-- § 6 Abs 2 und 3: die anzurechnende Zeit. Mehr Minuten mit fester Gebühr als insgesamt sind eine unmögliche
Eingabe; `minuten` zählt dann 0, `zeitgebuehrAus` gibt `none`. -/
def Zeitaufwand.minuten (z : Zeitaufwand) : Nat :=
  z.verfassen + z.besprechungen + z.vorarbeiten + z.wege - z.mitFesterGebuehr

/-- § 6 Abs 1 bis 3: Zeitgebühr am Tag `bewirkt`; `none` vor dem 1. Mai 2023 und bei mehr Minuten mit fester
Gebühr als insgesamt. -/
def zeitgebuehrAus (stichtag : Datum) (z : Zeitaufwand) : Option Nat :=
  if z.verfassen + z.besprechungen + z.vorarbeiten + z.wege < z.mitFesterGebuehr then none
  else zeitgebuehr stichtag z.minuten

/-- § 6 Abs 4: Wertgebühr (oder feste Gebühr) samt Wegzeit, wenn die gewöhnlich in der Kanzlei vorgenommene Tätigkeit,
„für die eine Wertgebühr zu entrichten ist“, auf Verlangen der Partei auswärts vorgenommen wird. Sonst bleibt der
Betrag, ohne Wegzeit nach diesem Absatz (bei einer Zeitgebühr zählt der Weg nach Abs 2). -/
def mitWegen (stichtag : Datum) (gebuehr wegMinuten : Nat)
    (gewoehnlichInKanzlei wertgebuehrGeschuldet aufVerlangenAuswaerts : Bool) : Option Nat :=
  if geltend stichtag then
    some (if gewoehnlichInKanzlei && wertgebuehrGeschuldet && aufVerlangenAuswaerts then
      gebuehr + zeitgebuehrBetrag wegMinuten
      else gebuehr)
  else none

/-- § 6 Abs 5: Für Proteste kann die Zeitgebühr angesprochen werden, wenn sie außerhalb des Amtssitzortes (in Wien
außerhalb des Gemeindebezirks) vorgenommen werden. -/
def protestZeitgebuehr (stichtag : Datum) (ausserhalbAmtssitz : Bool) (minuten : Nat) : Option Nat :=
  if geltend stichtag then some (if ausserhalbAmtssitz then zeitgebuehrBetrag minuten else 0) else none

/-! ## § 27: zweiter Notar -/

/-- § 27: Der beigezogene zweite Notar erhält die einfache Zeitgebühr, nie mehr als der erste Notar.
Entfernungsgebühren stehen daneben. -/
def zweiterNotarBetrag (minuten ersteGebuehr : Nat) : Nat := min (zeitgebuehrBetrag minuten) ersteGebuehr

/-- § 27 am Tag der Tätigkeit; `none` vor dem 1. Mai 2023. -/
def zweiterNotar (stichtag : Datum) (minuten ersteGebuehr : Nat) : Option Nat :=
  if geltend stichtag then some (zweiterNotarBetrag minuten ersteGebuehr) else none

/-! ## § 28: vervielfachte Zeitgebühr -/

/-- Die Tätigkeiten des § 28. -/
inductive Taetigkeit where
  /-- Z 1: letztwillige Anordnung. -/
  | letztwillig
  /-- Z 2: Schenkungsvertrag, Erbvertrag, Ehepakt. -/
  | schenkungErbvertragEhepakt
  /-- Z 3: sonstiger Vertrag. -/
  | sonstigerVertrag
  /-- Z 4: Beurkundung von Beratungen, Beschlüssen (§ 87 Notariatsordnung) oder Auslosungen (§ 88). -/
  | beurkundung
  deriving DecidableEq, Repr

/-- § 28: das Vielfache der Zeitgebühr. -/
def Taetigkeit.faktor : Taetigkeit → Nat
  | .letztwillig => 3
  | .schenkungErbvertragEhepakt => 4
  | .sonstigerVertrag => 6
  | .beurkundung => 8

/-- § 28: Zeitgebühr der Tätigkeit; bei der Beurkundung eines Geschäfts nach §§ 18 bis 20 oder 22 (`wert` = die
Wertgebühr, `none` = kein solches Geschäft) die höhere von beiden. -/
def vervielfachtBetrag (t : Taetigkeit) (minuten : Nat) (wert : Option Nat) : Nat :=
  let zeit := t.faktor * zeitgebuehrBetrag minuten
  if t == .beurkundung then max zeit (wert.getD 0) else zeit

/-- § 28 am Tag der Tätigkeit; `none` vor dem 1. Mai 2023. -/
def vervielfacht (stichtag : Datum) (t : Taetigkeit) (minuten : Nat) (wert : Option Nat) : Option Nat :=
  if geltend stichtag then some (vervielfachtBetrag t minuten wert) else none

/-! ## Beispiele -/

/-- § 6: Niederschrift 30, Besprechung 20, Wege 15, davon 10 mit fester Gebühr: 55 Minuten, zwei halbe Stunden. -/
example : Zeitaufwand.minuten ⟨30, 20, 0, 15, 10⟩ = 55 ∧
    zeitgebuehrAus ⟨2024, 1, 1⟩ ⟨30, 20, 0, 15, 10⟩ = some 2580 ∧
    zeitgebuehrAus ⟨2023, 4, 30⟩ ⟨30, 20, 0, 15, 10⟩ = none := by decide

/-- § 6 Abs 4: Wertgebühr und Wege nur, wenn alle drei Voraussetzungen vorliegen. -/
example : mitWegen ⟨2024, 1, 1⟩ 17430 40 true true true = some 20010 ∧
    mitWegen ⟨2024, 1, 1⟩ 17430 40 true true false = some 17430 ∧
    mitWegen ⟨2024, 1, 1⟩ 17430 40 true false true = some 17430 ∧
    mitWegen ⟨2024, 1, 1⟩ 17430 40 false true true = some 17430 ∧
    mitWegen ⟨2023, 4, 30⟩ 17430 40 true true true = none := by
  decide

/-- § 6 Abs 5. -/
example : protestZeitgebuehr ⟨2024, 1, 1⟩ true 31 = some 2580 ∧ protestZeitgebuehr ⟨2024, 1, 1⟩ false 31 = some 0 := by
  decide

/-- § 27: Zeitgebühr oder die geringere Gebühr des ersten Notars. -/
example : zweiterNotar ⟨2024, 1, 1⟩ 60 5000 = some 2580 ∧ zweiterNotar ⟨2024, 1, 1⟩ 60 2000 = some 2000 ∧
    zweiterNotar ⟨2023, 4, 30⟩ 60 2000 = none := by decide

/-- § 28: die vier Faktoren bei einer halben Stunde. -/
example : vervielfachtBetrag .letztwillig 30 none = 3870 ∧
    vervielfachtBetrag .schenkungErbvertragEhepakt 30 none = 5160 ∧
    vervielfachtBetrag .sonstigerVertrag 30 none = 7740 ∧ vervielfachtBetrag .beurkundung 30 none = 10320 ∧
    vervielfacht ⟨2023, 5, 1⟩ .letztwillig 30 none = some 3870 ∧
    vervielfacht ⟨2023, 4, 30⟩ .letztwillig 30 none = none := by decide

/-! ## Sätze -/

/-- § 28 Z 1: Wird für ein Testament eine Zeitgebühr geschuldet, ist sie für jede Dauer das Dreifache der einfachen
(ohne den Zuschlag des § 3 Abs 2). -/
theorem testament_dreifach (m : Nat) (w : Option Nat) :
    vervielfachtBetrag .letztwillig m w = 3 * zeitgebuehrBetrag m := rfl

example : vervielfachtBetrag .letztwillig 90 none = 11610 := by decide

/-- § 27: Der zweite Notar bekommt nie mehr als der erste und nie mehr als die einfache Zeitgebühr. -/
theorem zweiter_notar_hoechstens (m g : Nat) :
    zweiterNotarBetrag m g ≤ g ∧ zweiterNotarBetrag m g ≤ zeitgebuehrBetrag m :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

example : zweiterNotarBetrag 600 1000 = 1000 := by decide

/-- § 28 Z 4: Bei der Beurkundung eines Wertgeschäfts fällt die Gebühr nie unter die Wertgebühr. -/
theorem beurkundung_nie_unter_wertgebuehr (m w : Nat) : w ≤ vervielfachtBetrag .beurkundung m (some w) := by
  simp only [vervielfachtBetrag]
  exact Nat.le_max_right _ _

/-- Nur die Beurkundung (Z 4) weicht auf die Wertgebühr aus: Bei jeder anderen Tätigkeit ändert die Wertgebühr
nichts. -/
theorem wertgebuehr_nur_bei_beurkundung (t : Taetigkeit) (h : t ≠ .beurkundung) (m w : Nat) :
    vervielfachtBetrag t m (some w) = vervielfachtBetrag t m none := by
  cases t <;> first | rfl | exact absurd rfl h

example : vervielfachtBetrag .sonstigerVertrag 30 (some 100000) = 7740 ∧
    vervielfachtBetrag .beurkundung 30 (some 100000) = 100000 := by decide

end AustrianLawLean.NTG.Zeitgebuehr
