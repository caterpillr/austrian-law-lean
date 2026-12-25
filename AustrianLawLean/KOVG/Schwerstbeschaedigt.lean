import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schwerstbeschädigtenzulage (§ 11a KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 11a (`NOR40094970`, seit 1. 1. 2008). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt seit 1. 1. 2008 (§ 115 Abs 11 betrifft Abs 2). Seit 1. 2. 2017 erfolgen keine Erhöhungen der Zulage
mehr (§ 113j Abs 1 Z 4, `KOVG/Leistungsbetrag.lean`); wer die Zulage schon bezog, hat sie im Leistungsbetrag. Das Modell
beantwortet die Voraussetzungen und den Hundertsatz nach § 11a für eine Zuerkennung; ob sie noch beantragt werden kann,
sagt `Leistungsbetrag.antragMoeglich`. Vor dem 1. 1. 2008 gibt `anspruch` `none`.

Zitate:
* **§ 11a Abs 1 KOVG:** „Erwerbsunfähige Schwerbeschädigte erhalten zur Beschädigtenrente eine Schwerstbeschädigtenzulage,
  wenn die Summe der Hundertsätze, die nach den Richtsätzen zu § 7 Abs. 2 auf die einzelnen Dienstbeschädigungen (§ 4
  Abs. 1) entfallen, unter Berücksichtigung der Abs. 2 und 3 die Zahl 130 erreicht. § 9 Abs. 1 findet entsprechend
  Anwendung.“
* **§ 11a Abs 2 KOVG:** „Bei der Ermittlung der Summe der Hundertsätze gemäß Abs. 1 ist eine Dienstbeschädigung mit einer
  Minderung der Erwerbsfähigkeit von weniger als 20 v.H. außer Betracht zu lassen. Liegen jedoch zwei oder mehr
  Dienstbeschädigungen mit einer Minderung der Erwerbsfähigkeit von weniger als 20 v.H. vor, ist für sie eine
  Gesamteinschätzung nach den Richtsätzen zu § 7 Abs. 2 durchzuführen und der sich daraus ergebende Hundertsatz in die
  Summe der Hundertsätze gemäß Abs. 1 einzubeziehen, wenn er das Ausmaß von 20 v.H. erreicht.“
* **§ 11a Abs 4 KOVG:** „Die Schwerstbeschädigtenzulage (Anm. 1) ist nach der Summe der gemäß den Abs. 1 bis 3 ermittelten
  Hundertsätze zu bemessen und aus den folgenden Hundertsätzen des jeweiligen Betrages der Grundrente für erwerbsunfähige
  Schwerbeschädigte (§ 11 Abs. 1) zu berechnen“: ab 130 30 vH, ab 160 40, ab 190 50, ab 220 60, ab 250 70, ab 280 80.
* **§ 11a Abs 5 KOVG:** „Empfängern einer Pflegezulage oder einer Blindenzulage ist die Schwerstbeschädigtenzulage, falls
  sich nicht aus Abs. 1 bis 4 ein höherer Betrag ergibt, in folgender Höhe zu leisten“.

## Rechtsprechung

VwGH, Abfrage `KOVG §11a` (36 Treffer, 25. 12. 2026): kein Rechtssatz dazu, ob eine Summe knapp unter einer Grenze nach
Abs 1 Satz 2 mitumfasst ist. VwGH 91/09/0217 (ECLI:AT:VWGH:1993:1991090217.X02) lässt eine abgeheilte Dienstbeschädigung
ohne Minderung außer Betracht (Eingabe: die Liste enthält nur Dienstbeschädigungen mit ihrem geltenden Hundertsatz). Nach
VwGH 99/09/0122 (ECLI:AT:VWGH:2002:1999090122.X03) vermittelt ein Anspruch auf Pflegezulage nach § 18 Abs 3 Z 8
ohne weiteres die Schwerstbeschädigtenzulage nach Abs 5.

## Befunde

* **Summen knapp unter einer Grenze sind offen (`summe_125_offen`, `satz_offen`):** Abs 1 Satz 2 erklärt § 9 Abs 1 für
  „entsprechend“ anwendbar, ohne zu sagen, ob das die einzelnen Hundertsätze oder die Summe meint. Für Summen ab fünf unter
  einer Grenze der Staffel gibt `anspruch` `.offen` und `satz` `none`, außer die Untergrenze nach Abs 5 entscheidet.
* **Kleine Beschädigungen zählen nur gemeinsam (`eine_kleine_zaehlt_nicht`, `zwei_kleine_zusammen`).**
* **Die Zulage für Pflegebedürftige ist eine Untergrenze (`pflege_nie_weniger`):** Abs 5 senkt sie nie.

**Annahmen:** (1) Die Hundertsätze sind nach Abs 3 schon je Gliedmaße oder Organsystem als Einheit eingeschätzt (Eingabe).
(2) Die Gesamteinschätzung der Beschädigungen unter 20 vH ist Eingabe (`gesamtKlein`). (3) Die Voraussetzung
„erwerbsunfähig“ ist Eingabe. (4) Abs 5 verlangt für Empfänger einer Pflege- oder Blindenzulage nur diesen Bezug, nicht die
Voraussetzungen des Abs 1.

## Nicht modelliert

* Die Richtsatzverordnung und die Einschätzung selbst; die Höhe in Euro (der Grundrentenbetrag steht in der jährlichen
  Verordnung nach § 63 Abs 4, hier Hundertsätze).

@nicht-modelliert 10008166/p11a/abs3: Einschätzung je Gliedmaße oder Organsystem als Einheit (Richtsatzverordnung § 3); Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11a KOVG, VwGH 99/09/0122 | `summe_125_offen`, `zwei_kleine_zusammen`, `pflege_nie_weniger`

namespace AustrianLawLean.KOVG.Schwerstbeschaedigt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 11a Abs 2 KOVG: Summe der Hundertsätze. Jede Dienstbeschädigung mit mindestens 20 vH zählt; bei zwei oder mehr
unter 20 vH zählt ihre Gesamteinschätzung `gesamtKlein`, wenn sie 20 vH erreicht; eine einzelne unter 20 vH zählt nie.
@key 10008166/p11a/abs2 -/
def summe (saetze : List Nat) (gesamtKlein : Nat) : Nat :=
  (saetze.filter (20 ≤ ·)).sum +
    (if 2 ≤ (saetze.filter (· < 20)).length && decide (20 ≤ gesamtKlein) then gesamtKlein else 0)

/-- § 11a Abs 4 KOVG: Hundertsatz der Grundrente für erwerbsunfähige Schwerbeschädigte nach der Summe; unter 130 nichts.
@key 10008166/p11a/abs4 -/
def satzNachSumme (s : Nat) : Nat :=
  if 280 ≤ s then 80 else if 250 ≤ s then 70 else if 220 ≤ s then 60 else if 190 ≤ s then 50
  else if 160 ≤ s then 40 else if 130 ≤ s then 30 else 0

/-- Die Pflege- und Blindenzulagen, an die § 11a Abs 5 anknüpft: die Stufe und, für Gliedmaßenverluste, die Ziffer des
§ 18 Abs 3. -/
inductive Pflegebezug where
  | keiner
  /-- Pflegezulage wegen § 18 Abs 3 Z 8 bis 12 (Stufe I). -/
  | ziffer8bis12
  /-- Pflegezulage wegen § 18 Abs 3 Z 6 oder 7 (Stufe II). -/
  | ziffer6oder7
  /-- Pflege- oder Blindenzulage der Stufe III, IV oder V. -/
  | stufe3
  | stufe4
  | stufe5
  /-- Erhöhte Pflege- oder Blindenzulage der Stufe V (§ 18 Abs 5, § 19 Abs 5). -/
  | stufe5erhoeht
  deriving DecidableEq, Repr

/-- § 11a Abs 5 KOVG: Hundertsatz (lit a bis f des Abs 4), den der Bezug mindestens gibt; `0` ohne einen der genannten
Bezüge. Für eine Pflegezulage der Stufe I oder II, die nicht auf § 18 Abs 3 Z 6 bis 12 beruht, nennt Abs 5 nichts
(Eingabe `keiner`).
@key 10008166/p11a/abs5 -/
def satzNachPflege : Pflegebezug → Nat
  | .keiner => 0
  | .ziffer8bis12 => 30
  | .ziffer6oder7 => 40
  | .stufe3 => 50
  | .stufe4 => 60
  | .stufe5 => 70
  | .stufe5erhoeht => 80

/-- § 11a Abs 4 und 5 KOVG: Der Hundertsatz der Zulage mit der Summe `s` (nach Abs 1 bis 3): der höhere aus Abs 4 und 5;
ohne Erwerbsunfähigkeit zählt nur Abs 5 (Abs 1). `none`, wenn das Ergebnis davon abhängt, ob die Summe nach § 9 Abs 1 um fünf hinaufgerechnet wird. -/
def satz (erwerbsunfaehig : Bool) (s : Nat) (p : Pflegebezug) : Option Nat :=
  if !erwerbsunfaehig then some (satzNachPflege p)
  else if max (satzNachSumme s) (satzNachPflege p) = max (satzNachSumme (s + 5)) (satzNachPflege p)
  then some (max (satzNachSumme s) (satzNachPflege p)) else none

/-- § 11a Abs 1 und 5 KOVG: Besteht Anspruch? Empfänger einer Pflege- oder Blindenzulage nach Abs 5 immer; sonst nur
Erwerbsunfähige ab der Summe 130, `.offen` für 125 bis 129. `none` vor dem 1. 1. 2008 (frühere Fassung).
@key 10008166/p11a/abs1 -/
def anspruch (stichtag : Datum) (erwerbsunfaehig : Bool) (saetze : List Nat) (gesamtKlein : Nat) (p : Pflegebezug) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2008, 1, 1⟩ then none
  else some (if 0 < satzNachPflege p then .ja
    else if !erwerbsunfaehig then .nein
    else if 130 ≤ summe saetze gesamtKlein then .ja
    else if 125 ≤ summe saetze gesamtKlein then .offen
    else .nein)

/-- Ausgewiesen (folgt aus der Definition). § 11a Abs 5 KOVG: Ist der Satz bestimmt, ist er nie niedriger als die Untergrenze nach Abs 5 und als Abs 4. -/
theorem pflege_nie_weniger (e : Bool) (s : Nat) (p : Pflegebezug) (x : Nat) (h : satz e s p = some x) :
    satzNachPflege p ≤ x ∧ (e = true → satzNachSumme s ≤ x) := by
  cases e
  · simp [satz] at h; subst h; exact ⟨Nat.le_refl _, fun h => absurd h (by decide)⟩
  · unfold satz at h
    simp only [Bool.not_true, Bool.false_eq_true, ite_false] at h
    split at h
    · cases h; exact ⟨Nat.le_max_right _ _, fun _ => Nat.le_max_left _ _⟩
    · cases h

/-- Zu `pflege_nie_weniger`: Stufe III ohne Summe. -/
example : satzNachPflege .stufe3 ≤ 50 ∧ (true = true → satzNachSumme 0 ≤ 50) := pflege_nie_weniger true 0 .stufe3 50 (by decide)

/-- § 11a: Bei 125 ist der Satz offen, mit Pflegezulage der Stufe III entschieden; 280 gibt 80 vH. -/
theorem satz_offen :
    satz true 125 .keiner = none ∧ satz true 155 .keiner = none ∧ satz true 130 .keiner = some 30 ∧
    satz true 124 .keiner = some 0 ∧ satz true 125 .stufe3 = some 50 ∧ satz true 280 .ziffer8bis12 = some 80 ∧
    satz false 280 .ziffer8bis12 = some 30 := by decide

/-- § 11a Abs 4 KOVG: Die Grenzen 130, 160, 190, 220, 250 und 280 auf beiden Seiten. -/
theorem staffel_grenzen :
    satzNachSumme 129 = 0 ∧ satzNachSumme 130 = 30 ∧ satzNachSumme 159 = 30 ∧ satzNachSumme 160 = 40 ∧
    satzNachSumme 189 = 40 ∧ satzNachSumme 190 = 50 ∧ satzNachSumme 219 = 50 ∧ satzNachSumme 220 = 60 ∧
    satzNachSumme 249 = 60 ∧ satzNachSumme 250 = 70 ∧ satzNachSumme 279 = 70 ∧ satzNachSumme 280 = 80 := by decide

/-- § 11a Abs 4 KOVG: Eine höhere Summe gibt nie einen niedrigeren Hundertsatz. -/
theorem staffel_mono (a b : Nat) (h : a ≤ b) : satzNachSumme a ≤ satzNachSumme b := by
  unfold satzNachSumme
  repeat' split
  all_goals omega

/-- Zu `staffel_mono`. -/
example : satzNachSumme 130 ≤ satzNachSumme 250 := staffel_mono 130 250 (by decide)

/-- § 11a Abs 2 Satz 1 KOVG: Eine einzelne Beschädigung unter 20 vH bleibt außer Betracht, auch wenn eine
Gesamteinschätzung eingegeben ist. -/
theorem eine_kleine_zaehlt_nicht :
    summe [90, 30, 15] 20 = 120 ∧ anspruch ⟨2026, 1, 1⟩ true [90, 30, 15] 20 .keiner = some .nein := by decide

/-- § 11a Abs 2 Satz 2 KOVG: Zwei Beschädigungen unter 20 vH zählen mit ihrer Gesamteinschätzung ab 20 vH; bei 19 nicht. -/
theorem zwei_kleine_zusammen :
    summe [90, 20, 15, 10] 20 = 130 ∧ anspruch ⟨2026, 1, 1⟩ true [90, 20, 15, 10] 20 .keiner = some .ja ∧
    summe [90, 20, 15, 10] 19 = 110 := by decide

/-- § 11a Abs 1 und 5 KOVG: 125 ist offen, 124 und 130 sind entschieden; ohne Erwerbsunfähigkeit nur über Abs 5; vor 2008
weiß das Modell nichts. -/
theorem summe_125_offen :
    anspruch ⟨2026, 1, 1⟩ true [100, 25] 0 .keiner = some .offen ∧
    anspruch ⟨2026, 1, 1⟩ true [100, 24] 0 .keiner = some .nein ∧
    anspruch ⟨2026, 1, 1⟩ true [100, 30] 0 .keiner = some .ja ∧
    anspruch ⟨2026, 1, 1⟩ false [100, 30] 0 .keiner = some .nein ∧
    anspruch ⟨2026, 1, 1⟩ false [] 0 .stufe3 = some .ja ∧
    anspruch ⟨2007, 12, 31⟩ true [100, 30] 0 .keiner = none := by decide

end AustrianLawLean.KOVG.Schwerstbeschaedigt
