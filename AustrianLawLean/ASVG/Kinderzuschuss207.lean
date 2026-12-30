import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.BKUVG.Versehrtenrente
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kinderzuschuss zur Versehrtenrente (§ 207 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 207 (`NOR40021970`).

Zitate:
* **§ 207 Abs 1 ASVG:** „Schwerversehrten wird für jedes Kind (§ 252) ein Kinderzuschuß im Ausmaß von 10 v. H. der Versehrtenrente
  gewährt.“ „Der sich aus der Summe von Versehrtenrente und Zusatzrente (§ 205a) ergebende Betrag des Kinderzuschusses darf den Betrag von
  76,31 € nicht übersteigen.“ „Die Rente und die Kinderzuschüsse dürfen zusammen die Bemessungsgrundlage nicht übersteigen.“
* **§ 207 Abs 2 ASVG:** „Nach Vollendung des 18. Lebensjahres wird der Kinderzuschuß nur auf besonderen Antrag gewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) zu § 207 abgefragt am 30. Dezember 2026 (2 Treffer, beide gelesen): RS0083720 (Antrag nach Abs 2), RS0111442
(Unterhaltsbemessung). Zur Höhe der Obergrenze keine Entscheidung; die Praxis der Zusprüche je Kind zeigt `Praxisfaelle/ASVGKinderzuschuss.lean`.

## Annahmen und Lesarten

* Der Zuschuss je Kind sind 10 v. H. der Summe aus Versehrtenrente und Zusatzrente, abgerundet auf Cent, höchstens 76,31 Euro je Kind
  (dieselbe Rechnung wie § 105 Abs 1 B-KUVG, `BKUVG.Versehrtenrente.kinderzuschussJeKind`; Analogie). Gegenlesarten: nur die
  Versehrtenrente als Basis (Satz 1), Obergrenze für alle Kinder zusammen.
* Beträge je Monat (§ 207 nennt keinen Zeitraum; die Entscheidungen sprechen Monatsbeträge zu). Die Bemessungsgrundlage ist auf denselben
  Zeitraum umgelegt Eingabe.
* Satz 3 nennt ‚die Rente‘; ob die Zusatzrente dazu zählt, ist nicht ausgesprochen. Beide Lesarten werden gerechnet; weichen sie ab, ist das
  Ergebnis offen.
* Die 76,31 Euro stehen nicht in BGBl. II Nr. 386/2026 (Art. 1 § 2), werden also für 2027 nicht vervielfacht.

## Spannungen

**Wortlautfragen ohne Rechtssatz**
* Basis des Zuschusses (Satz 1 nennt die Versehrtenrente, Satz 2 die Summe mit der Zusatzrente), Obergrenze je Kind oder insgesamt, und ob
  ‚die Rente‘ in Satz 3 die Zusatzrente enthält.

## Befunde

* **Ohne Schwerversehrung kein Zuschuss (`asvg_zuschuss_nur_schwerversehrt`).**
* **Nie mehr als die Bemessungsgrundlage (`asvg_zuschuss_hoechstens_rest`):** Rente und Zuschüsse übersteigen sie nicht.

## Nicht modelliert

* Die Kindeseigenschaft (§ 252, `ASVG/Kindeseigenschaft.lean`) ist Eingabe.
* Mutationsprüfung: Der Überlebende vertauscht Rente und Zusatzrente in `gesamt`; die Basis ist ihre Summe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 207 ASVG | `asvg_zuschuss_nur_schwerversehrt`, `asvg_zuschuss_hoechstens_rest`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Kinderzuschuss207

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 207 Abs 1 Satz 1 und Abs 2 für ein Kind: `kindeseigenschaft` nach § 252, ab 18 ein besonderer Antrag.
    @key 10008147/p207/abs1/satz1 -/
def anspruchFuerKind (grade : List Nat) (alter : Nat) (kindeseigenschaft : Wertung) (antrag : Bool) : Wertung :=
  und (ofBool (Versehrtenrente.schwerversehrt grade))
    (und kindeseigenschaft (ofBool (!Versehrtenrente.kinderzuschussNurAufAntrag alter || antrag)))

/-- § 207 Abs 1 Satz 1 und 2: Zuschuss je Kind in Cent je Monat, gedeckelt mit 76,31 Euro; nur bei Schwerversehrten.
    @key 10008147/p207/abs1/satz2 -/
def jeKind (grade : List Nat) (rente zusatz : Nat) : Nat :=
  BKUVG.Versehrtenrente.kinderzuschussJeKind (grade.foldl (· + ·) 0) rente zusatz

/-- § 207 Abs 1 Satz 3: Summe der Zuschüsse für `kinder` anspruchsberechtigte Kinder, begrenzt so, dass Rente und Zuschüsse die
    Bemessungsgrundlage nicht übersteigen. Zählt die Zusatzrente zur ‚Rente‘ oder nicht: Stimmen beide Lesarten überein, `some`, sonst
    `none`.
    @key 10008147/p207/abs1/satz3 -/
def gesamt (bgl : Nat) (grade : List Nat) (rente zusatz kinder : Nat) : Option Nat :=
  let mit_ := min (kinder * jeKind grade rente zusatz) (bgl - (rente + zusatz))
  let ohne := min (kinder * jeKind grade rente zusatz) (bgl - rente)
  if mit_ = ohne then some mit_ else none

/-- Gegenlesart zur Obergrenze: höchstens 76,31 Euro für alle Kinder zusammen. -/
def gesamtObergrenzeInsgesamt (grade : List Nat) (rente zusatz kinder : Nat) : Nat :=
  if Versehrtenrente.schwerversehrt grade then min (kinder * ((rente + zusatz) * 10 / 100)) 7631 else 0

theorem asvg_zuschuss_nur_schwerversehrt (grade : List Nat) (r z a : Nat) (k : Wertung) (b : Bool)
    (h : Versehrtenrente.schwerversehrt grade = false) :
    anspruchFuerKind grade a k b = nein ∧ jeKind grade r z = 0 := by
  have hm : BKUVG.Versehrtenrente.schwerversehrt (grade.foldl (· + ·) 0) = false := by
    simpa [BKUVG.Versehrtenrente.schwerversehrt, Versehrtenrente.schwerversehrt] using h
  refine ⟨?_, ?_⟩
  · cases k <;> simp [anspruchFuerKind, h, und, ofBool]
  · simp [jeKind, BKUVG.Versehrtenrente.kinderzuschussJeKind, hm]

theorem asvg_zuschuss_hoechstens_rest (bgl : Nat) (grade : List Nat) (r z k g : Nat) (h : gesamt bgl grade r z k = some g) :
    g ≤ bgl - (r + z) := by
  unfold gesamt at h
  simp only at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact Nat.min_le_right _ _
  · exact absurd h (by simp)

/-- 60 v. H., Rente 1 200 Euro, Zusatzrente 240 Euro: je Kind 10 v. H. wären 144 Euro, gedeckelt auf 76,31; zwei Kinder 152,62. Nach der
    Gegenlesart nur 76,31. Schmale Grundlage: die Lesarten weichen ab. -/
theorem asvg_zuschuss_beispiel :
    jeKind [60] 120000 24000 = 7631 ∧ gesamt 300000 [60] 120000 24000 2 = some 15262 ∧
    gesamtObergrenzeInsgesamt [60] 120000 24000 2 = 7631 ∧ jeKind [30] 120000 24000 = 0 ∧ jeKind [50] 50000 10000 = 6000 ∧
    jeKind [20, 30] 50000 10000 = 6000 ∧ gesamt 150000 [60] 120000 24000 2 = none ∧ gesamt 144000 [60] 120000 24000 2 = none ∧
    gesamt 100000 [60] 120000 24000 2 = some 0 ∧ gesamtObergrenzeInsgesamt [30] 120000 24000 2 = 0 ∧ gesamtObergrenzeInsgesamt [60] 30000 6000 2 = 7200 := by decide

example : anspruchFuerKind [50] 17 ja false = ja ∧ anspruchFuerKind [50] 18 ja false = nein ∧ anspruchFuerKind [50] 18 ja true = ja ∧
    anspruchFuerKind [49] 17 ja false = nein ∧ anspruchFuerKind [20, 30] 17 offen false = offen ∧
    anspruchFuerKind [50] 17 nein true = nein := by decide

end AustrianLawLean.ASVG.Kinderzuschuss207
