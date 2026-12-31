import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Tierzuchtgesetz 2020: Pflichten der Gemeinden bei Vatertieren und künstlicher Besamung (§ 20)

Gesetzesnummer `20001291`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 20 (`LNO40049496`). Seit dem 18. August 2020.

§ 20 Abs 2 NÖ TZG 2020 (Auszug): „Der Beitrag hat bei jährlich mindestens 100 nachgewiesenen Rinderbelegungen, mindestens 25 % der Anschaffungskosten und bei jährlich mindestens 50 nachgewiesenen Belegungen 12,5 % der Anschaffungskosten zu betragen.“

Geld in ganzen Cent. Ein Mindestanteil ist erreicht, wenn der Betrag mindestens so hoch ist wie der Anteil; das Gesetz rundet
nicht, der kleinste passende Betrag in Cent ist deshalb der aufgerundete Anteil.

Lesarten: Ein Vatertier „bis zu 100 belegfähige Tiere einer Rasse“ heißt, dass ab dem 101. ein zweites nötig ist. Für das Halten
nennt der Text keinen Mindestbeitrag; wer nur dafür zahlt, hat die Pflicht offen erfüllt.

## Geltungsbeginn

Seit 18. August 2020. § 20 steht unter der Verordnung (EU) Nr. 1408/2013 (De-minimis im Agrarsektor) in der Fassung der
Verordnung (EU) 2019/316; ob ihre Höchstbeträge eingehalten sind, prüft das Modell nicht.

## Nicht modelliert

* Die De-minimis-Grenzen und spätere Änderungen der Verordnung (§ 19 Abs 4).
* Die landesüblichen Durchschnittskosten der künstlichen Besamung (jährlich von der Landes-Landwirtschaftskammer ermittelt;
  Parameter) und der durchschnittliche Fleischpreis (Parameter `deckel`).
* § 20 Abs 3 (Die Gemeinde „kann“ auch bei Schweinen, Schafen, Ziegen und Equiden fördern).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG NÖ 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Vatertierhaltung‘ (VwGH, LVwG, VfGH, Justiz; 30. Dezember 2026) fand keinen Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 NÖ TZG 2020 (Vatertiere je 100 Rinder, Besamungsbeitrag ein Drittel, Anschaffungsbeitrag) | `vatertiereNoetig_scharf`, `anschaffungsAnteil_viertel`

namespace AustrianLawLean.NOeTZG.Gemeinden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 25 Abs 1: seit diesem Tag gilt das Gesetz. -/
def inkraft : Datum := ⟨2020, 8, 18⟩

/-- Ein Beitrag, den § 20 verlangt: ein Mindestbetrag in Cent, kein Mindestbetrag im Text, oder offen (vor dem Inkrafttreten). -/
inductive Mindestbeitrag where
  | cent (betrag : Nat)
  | nichtGenannt
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 1: Wie viele männliche Zuchttiere einer Rasse sind für `faehige` belegfähige weibliche Rinder nötig, wenn die
    Gemeinde Vatertiere zur Verfügung stellt? Eines je angefangene 100 Tiere (Lesart).
    @key p20/abs1/satz1 -/
def vatertiereNoetig (faehige : Nat) : Nat := (faehige + 99) / 100

/-- Die nötige Zahl reicht für alle Tiere, und eines weniger reicht nicht. -/
theorem vatertiereNoetig_scharf (n : Nat) (h : 0 < n) :
    n ≤ 100 * vatertiereNoetig n ∧ 100 * (vatertiereNoetig n - 1) < n := by
  unfold vatertiereNoetig; omega

/-- § 20 Abs 1 Satz 2: Bei weniger als 50 belegfähigen Rindern der Rasse ist der Förderung der künstlichen Besamung der
    Vorzug zu geben (ein Vorzug, kein Verbot der Vatertierhaltung).
    @key p20/abs1/satz2 -/
def besamungVorzuziehen (faehige : Nat) : Bool := faehige < 50

/-- § 20 Abs 1 Satz 3: Reicht der Beitrag zur künstlichen Besamung? Mindestens ein Drittel der landesüblichen
    Durchschnittskosten.
    @key p20/abs1/satz3 -/
def besamungsbeitragReicht (durchschnittskosten beitrag : Nat) : Bool := durchschnittskosten ≤ 3 * beitrag

/-- § 20 Abs 1: Erfüllt die Gemeinde ihre Pflicht? Durch genügend Vatertiere, durch den Mindestbeitrag zur künstlichen
    Besamung oder durch Beiträge für das Halten (ohne Mindesthöhe im Text, deshalb offen).
    @key p20/abs1/satz1 -/
def pflichtErfuellt (stichtag : Datum) (faehige gestellt : Nat) (haltungsbeitrag : Bool) (besamungsbeitrag : Option Nat)
    (durchschnittskosten : Nat) : Wertung :=
  if Datum.lt stichtag inkraft then .offen
  else if vatertiereNoetig faehige ≤ gestellt then .ja
  else if besamungsbeitrag.any (besamungsbeitragReicht durchschnittskosten) then .ja
  else if haltungsbeitrag then .offen
  else .nein

/-- § 20 Abs 2: Der gesetzliche Mindestanteil des einmaligen Beitrags zu den Anschaffungskosten in Cent, bei öffentlicher oder
    gemeinschaftlicher Zuchtverwendung: ein Viertel ab 100 nachgewiesenen Rinderbelegungen im Jahr, ein Achtel ab 50. Unter
    50 Belegungen ist nach Satz 1 zwar ein Beitrag zu leisten, der Text nennt aber keine Mindesthöhe (`none`); ohne solche
    Verwendung verlangt er keinen (ebenfalls `none`).
    @key p20/abs2 -/
def anschaffungsAnteil (oeffentlichOderGemeinschaftlich : Bool) (belegungen kosten : Nat) : Option Nat :=
  if !oeffentlichOderGemeinschaftlich then none
  else if 100 ≤ belegungen then some ((kosten + 3) / 4)
  else if 50 ≤ belegungen then some ((kosten + 7) / 8)
  else none

/-- § 20 Abs 2 letzter Satz: Der Mindestbeitrag kann auf den durchschnittlichen Fleischpreis für vergleichbare
    Mastkategorien begrenzt werden. `deckel`: der angewandte Höchstbetrag, `none`, wenn die Gemeinde nicht begrenzt.
    @key p20/abs2 -/
def anschaffungMindestbeitrag (stichtag : Datum) (oeffentlichOderGemeinschaftlich : Bool) (belegungen kosten : Nat)
    (deckel : Option Nat) : Mindestbeitrag :=
  if Datum.lt stichtag inkraft then .offen
  else match anschaffungsAnteil oeffentlichOderGemeinschaftlich belegungen kosten with
    | none => .nichtGenannt
    | some a => .cent (match deckel with | none => a | some d => min a d)

/-- § 20 Abs 2 Satz 3: Wie lange gilt der Beitrag? Grundsätzlich für die Dauer der Zuchtverwendung, mindestens aber zwei
    Jahre (Angabe in Jahren der Zuchtverwendung).
    @key p20/abs2 -/
def beitragsJahre (verwendungsJahre : Nat) : Nat := max 2 verwendungsJahre

/-- Die Begrenzung auf den Fleischpreis erhöht den Mindestbeitrag nie. -/
theorem anschaffung_mit_deckel_le (t : Datum) (g : Bool) (b k d a : Nat) (ht : Datum.lt t inkraft = false)
    (h : anschaffungsAnteil g b k = some a) : ∃ c, anschaffungMindestbeitrag t g b k (some d) = .cent c ∧ c ≤ a := by
  refine ⟨min a d, ?_, Nat.min_le_left a d⟩
  simp [anschaffungMindestbeitrag, ht, h]

/-- Ab 100 Belegungen ist der Anteil ein Viertel der Kosten, auf den Cent aufgerundet. -/
theorem anschaffungsAnteil_viertel (b k a : Nat) (hb : 100 ≤ b) (h : anschaffungsAnteil true b k = some a) :
    k ≤ 4 * a ∧ 4 * a < k + 4 := by
  simp [anschaffungsAnteil, hb] at h
  omega

example : vatertiereNoetig 100 = 1 ∧ vatertiereNoetig 101 = 2 ∧ vatertiereNoetig 0 = 0 ∧
    besamungVorzuziehen 49 = true ∧ besamungVorzuziehen 50 = false ∧
    besamungsbeitragReicht 6000 2000 = true ∧ besamungsbeitragReicht 6000 1999 = false := by
  decide

example : pflichtErfuellt ⟨2026, 6, 1⟩ 101 2 false none 6000 = .ja ∧ pflichtErfuellt ⟨2026, 6, 1⟩ 101 1 false none 6000 = .nein ∧
    pflichtErfuellt ⟨2026, 6, 1⟩ 101 1 true none 6000 = .offen ∧ pflichtErfuellt ⟨2026, 6, 1⟩ 101 0 false (some 2000) 6000 = .ja ∧
    pflichtErfuellt ⟨2026, 6, 1⟩ 101 0 false (some 1999) 6000 = .nein ∧ pflichtErfuellt ⟨2020, 8, 17⟩ 101 2 false none 6000 = .offen := by
  decide +kernel

example : anschaffungMindestbeitrag ⟨2026, 6, 1⟩ true 100 400000 none = .cent 100000 ∧
    anschaffungMindestbeitrag ⟨2026, 6, 1⟩ true 99 400000 none = .cent 50000 ∧
    anschaffungMindestbeitrag ⟨2026, 6, 1⟩ true 49 400000 none = .nichtGenannt ∧
    anschaffungMindestbeitrag ⟨2026, 6, 1⟩ false 100 400000 none = .nichtGenannt ∧
    anschaffungMindestbeitrag ⟨2026, 6, 1⟩ true 100 400000 (some 90000) = .cent 90000 ∧
    anschaffungMindestbeitrag ⟨2020, 8, 17⟩ true 100 400000 none = .offen ∧
    anschaffungsAnteil true 50 1001 = some 126 ∧ beitragsJahre 1 = 2 ∧ beitragsJahre 5 = 5 := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p20/abs1/satz4: Verlautbarung der Durchschnittskosten in den Amtlichen Nachrichten; keine Rechnung.
@nicht-modelliert p20/abs3: Befugnis der Gemeinde („kann“) ohne Betrag.
-/

end AustrianLawLean.NOeTZG.Gemeinden
