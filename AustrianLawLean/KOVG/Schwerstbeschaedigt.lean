import AustrianLawLean.KOVG.Leistungsbetrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schwerstbeschädigtenzulage (§ 11a KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 11a (`NOR40094970`, seit 1. 1. 2008). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt seit 1. 1. 2008 (§ 115 Abs 11 betrifft Abs 2). Seit 1. 2. 2017 erfolgen keine Erhöhungen der Zulage
mehr (§ 113j Abs 1 Z 4, `KOVG/Leistungsbetrag.lean`); wer die Zulage schon bezog, hat sie im Leistungsbetrag. Das Modell
beantwortet die Voraussetzungen und den Hundertsatz nach § 11a; `gebuehrtNeu` sagt, ob sie noch neu zuerkannt werden kann.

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
Abs 1 Satz 2 mitumfasst ist. Ein Rechtssatz verlangt auch hier, dass eine abgeheilte Dienstbeschädigung ohne Minderung
außer Betracht bleibt (Eingabe: die Liste enthält nur Dienstbeschädigungen mit ihrem geltenden Hundertsatz).

## Befunde

* **Eine Summe von 125 ist offen (`summe_125_offen`):** Abs 1 Satz 2 erklärt § 9 Abs 1 für „entsprechend“ anwendbar, ohne
  zu sagen, ob das die einzelnen Hundertsätze oder die Summe meint. Für Summen ab fünf unter einer Grenze gibt das Modell
  `.offen`.
* **Kleine Beschädigungen zählen nur gemeinsam (`eine_kleine_zaehlt_nicht`, `zwei_kleine_zusammen`).**
* **Die Zulage für Pflegebedürftige ist eine Untergrenze (`pflege_nie_weniger`):** Abs 5 senkt sie nie.

**Annahmen:** (1) Die Hundertsätze sind nach Abs 3 schon je Gliedmaße oder Organsystem als Einheit eingeschätzt (Eingabe).
(2) Die Gesamteinschätzung der Beschädigungen unter 20 vH ist Eingabe (`gesamtKlein`). (3) Die Voraussetzung
„erwerbsunfähig“ ist Eingabe.

## Nicht modelliert

* Die Richtsatzverordnung und die Einschätzung selbst; die Höhe in Euro (der Grundrentenbetrag steht in der jährlichen
  Verordnung nach § 63 Abs 4, hier Hundertsätze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11a KOVG | `summe_125_offen`, `zwei_kleine_zusammen`, `pflege_nie_weniger`

namespace AustrianLawLean.KOVG.Schwerstbeschaedigt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KOVG.Leistungsbetrag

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

/-- § 11a Abs 1 KOVG: Erreicht die Summe die Zahl 130? `.offen` für 125 bis 129 (entsprechende Anwendung des § 9 Abs 1
auf die Summe ist nicht geklärt). Nur für erwerbsunfähige Schwerbeschädigte.
@key 10008166/p11a/abs1 -/
def anspruch (erwerbsunfaehig : Bool) (saetze : List Nat) (gesamtKlein : Nat) : Wertung :=
  if !erwerbsunfaehig then .nein
  else if 130 ≤ summe saetze gesamtKlein then .ja
  else if 125 ≤ summe saetze gesamtKlein then .offen
  else .nein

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

/-- § 11a Abs 4 und 5 KOVG: Der Hundertsatz der Zulage für einen erwerbsunfähigen Schwerbeschädigten mit der Summe `s`
(nach Abs 1 bis 3): der höhere aus Abs 4 und Abs 5. -/
def satz (s : Nat) (p : Pflegebezug) : Nat := max (satzNachSumme s) (satzNachPflege p)

/-- § 11a Abs 5 KOVG: Ein Bezug nach Abs 5 senkt die Zulage nach Abs 4 nie. -/
theorem pflege_nie_weniger (s : Nat) (p : Pflegebezug) : satzNachSumme s ≤ satz s p ∧ satzNachPflege p ≤ satz s p :=
  ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Stufe III mit kleiner Summe gibt 50 vH, eine Summe von 280 gibt auch mit Z 8 bis 12 80 vH. -/
example : satz 0 .stufe3 = 50 ∧ satz 280 .ziffer8bis12 = 80 := by decide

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
    summe [90, 30, 15] 20 = 120 ∧ anspruch true [90, 30, 15] 20 = .nein := by decide

/-- § 11a Abs 2 Satz 2 KOVG: Zwei Beschädigungen unter 20 vH zählen mit ihrer Gesamteinschätzung ab 20 vH; bei 19 nicht. -/
theorem zwei_kleine_zusammen :
    summe [90, 20, 15, 10] 20 = 130 ∧ anspruch true [90, 20, 15, 10] 20 = .ja ∧
    summe [90, 20, 15, 10] 19 = 110 := by decide

/-- § 11a Abs 1 KOVG: 125 ist offen, 124 und 130 sind entschieden; ohne Erwerbsunfähigkeit nie. -/
theorem summe_125_offen :
    anspruch true [100, 25] 0 = .offen ∧ anspruch true [100, 24] 0 = .nein ∧ anspruch true [100, 30] 0 = .ja ∧
    anspruch false [100, 30] 0 = .nein := by decide

/-- § 113j Abs 1 Z 4 und 6 KOVG: Kann die Zulage am `tag` noch neu zuerkannt oder erhöht werden? Ab dem 1. 2. 2017 nur
für Personen, die noch nie einen Antrag eingebracht haben (Erstantrag); danach gilt Z 4 (`KOVG/Leistungsbetrag.lean`). -/
def gebuehrtNeu (schonGeltendGemacht : Bool) (tag : Datum) : Bool :=
  antragMoeglich .schwerstbeschaedigtenzulage schonGeltendGemacht tag

/-- § 113j: Grenze zum 1. 2. 2017. -/
theorem neu_grenze :
    gebuehrtNeu true ⟨2017, 1, 31⟩ = true ∧ gebuehrtNeu true ⟨2017, 2, 1⟩ = false ∧
    gebuehrtNeu false ⟨2026, 12, 25⟩ = true := by decide

end AustrianLawLean.KOVG.Schwerstbeschaedigt
