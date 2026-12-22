import AustrianLawLean.VStG.Verjaehrung

/-!
# Ortsbild: Verjährung, wenn der rechtswidrige Zustand fortdauert

Gemeinsamer Baustein für die Strafmodule in Kärnten und Salzburg, deren Gesetze das Ende des strafbaren Verhaltens selbst
bestimmen; die Fristen nach § 31 VStG kommen aus `VStG.Verjaehrung`. Dieses Modul zitiert selbst keine Norm.

**Lesarten** (§ 31 Abs 1 VStG sagt zu Handlungen während eines andauernden Verhaltens nichts Besonderes):
* Wird das Straferkenntnis erlassen, solange das Verhalten noch andauert, hat die Frist noch nicht begonnen: `dauert`.
* Liegt eine Verfolgungshandlung nur *vor* dem Ende des Verhaltens und keine im Jahr danach, ist nicht modelliert, ob sie die
  Verfolgungsverjährung hindert (das hängt am Tatzeitraum, den sie erfasst): `handlungWaehrendDauer`.
* Feststehendes schlägt Offenes: Ist die Strafbarkeit nach § 31 Abs 2 verjährt, ist das Ergebnis die Verjährung, gleich was für
  die Verfolgungshandlungen gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsamer Baustein: Verjährung nach § 31 VStG bei fortdauerndem rechtswidrigem Zustand | `solange_dauert_nie_verjaehrt`, `handlung_im_jahr_hindert_verfolgungsverjaehrung`

namespace AustrianLawLean.Ortsbild.Verjaehrung

open AustrianLawLean.VStG.Verjaehrung
open AustrianLawLean.AVG.Fristen

/-- Ergebnis der Prüfung bei fortdauerndem Verhalten. -/
inductive Ergebnis where
  /-- Das Verhalten dauert am Tag des Erkenntnisses noch an: Die Fristen haben nicht begonnen. -/
  | dauert
  /-- Nur eine Verfolgungshandlung vor dem Ende, keine im Jahr danach, und nicht nach § 31 Abs 2 verjährt: nicht modelliert. -/
  | handlungWaehrendDauer
  /-- Die Prüfung nach § 31 Abs 1 und 2 VStG ab dem Ende des Verhaltens. -/
  | geprueft (a : Ausgang)
  deriving DecidableEq, Repr

/-- Verjährung, wenn das strafbare Verhalten am Tag `ende` aufgehört hat (`none`: es dauert an). `handlungen`: Tage der
Verfolgungshandlungen gegen den Beschuldigten, `erlassen`: Tag des Straferkenntnisses. Das Erkenntnis ist selbst eine
Amtshandlung gegen den Beschuldigten (§ 32 Abs 2 VStG) und zählt daher zu den Handlungen. -/
def pruefeDauer (kalender : Option Kalender) (ende : Option Datum) (nichtEingerechnet : Nat) (handlungen : List Tag)
    (erlassen : Tag) : Ergebnis :=
  match ende with
  | none => .dauert
  | some e =>
    let t : Tat := { abgeschlossen := e }
    let alle := erlassen :: handlungen
    if erlassen ≤ e.toTag then .dauert
    else if verfolgungszeitig kalender t alle then .geprueft (pruefe kalender t nichtEingerechnet alle erlassen)
    else if strafbarkeitsfristEndeKal kalender t nichtEingerechnet < erlassen then .geprueft .strafbarkeitsverjaehrt
    else if handlungen.any fun h => decide (h < e.toTag) then .handlungWaehrendDauer
    else .geprueft .verfolgungsverjaehrt

/-- Ausgewiesen (folgt unmittelbar aus der Definition). **Nie verjährt, solange es dauert:** Ist der Zustand nicht beendet, gibt es zu keinem Tag eine Verjährung, gleich wie lange
er schon besteht. -/
theorem solange_dauert_nie_verjaehrt (kal : Option Kalender) (n : Nat) (hs : List Tag) (erlassen : Tag) (a : Ausgang) :
    pruefeDauer kal none n hs erlassen ≠ .geprueft a := by
  simp [pruefeDauer]

/-- Eine Verfolgungshandlung zwischen dem Ende des Verhaltens und dem Ablauf des Jahres (nach § 33 Abs 2 AVG nie früher als
`plusJahre`) schließt die Verfolgungsverjährung aus. -/
theorem handlung_im_jahr_hindert_verfolgungsverjaehrung (kal : Option Kalender) (e : Datum) (n : Nat) (hs : List Tag)
    (erlassen h : Tag) (hm : h ∈ hs) (hvon : e.toTag ≤ h) (hbis : h ≤ verfolgungsfristEnde kal { abgeschlossen := e }) :
    pruefeDauer kal (some e) n hs erlassen ≠ .geprueft .verfolgungsverjaehrt := by
  have hz : verfolgungszeitig kal { abgeschlossen := e } (erlassen :: hs) = true := by
    simp only [verfolgungszeitig, List.any_eq_true]
    exact ⟨h, List.mem_cons_of_mem _ hm, by simp [Tat.beginn, hvon, hbis]⟩
  simp only [pruefeDauer]
  split
  · simp
  · simp only [hz, ↓reduceIte, pruefe, Bool.not_true, Bool.false_eq_true]
    split <;> simp

/-- Beispiel: Die Anlage steht noch (kein Ende): nie verjährt. -/
example : pruefeDauer (some kalender2026) none 0 [] (tagNr 2027 6 1) = .dauert := rfl

/-- Beispiel: Beseitigt am 1. März 2027, keine Verfolgungshandlung: am 1. Juni 2028 verfolgungsverjährt; mit einer
Verfolgungshandlung am 1. Juni 2027 nicht. -/
example : pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2028 6 1) = .geprueft .verfolgungsverjaehrt ∧
    pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [tagNr 2027 6 1] (tagNr 2028 6 1)
      = .geprueft .nichtVerjaehrt := by decide +kernel

/-- Beispiel: Ein Erkenntnis noch innerhalb des Jahres wahrt die Frist selbst. -/
example : pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2027 6 1) = .geprueft .nichtVerjaehrt := by
  decide +kernel

/-- Beispiel: Die Verfolgungshandlung liegt vor dem Ende: nicht modelliert; fünf Jahre später ist die Strafbarkeit jedenfalls
verjährt; ein Erkenntnis während des Zustandes trifft auf keine Verjährung. -/
example : pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [tagNr 2027 1 10] (tagNr 2028 6 1)
      = .handlungWaehrendDauer ∧
    pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [tagNr 2027 1 10] (tagNr 2032 3 1)
      = .geprueft .strafbarkeitsverjaehrt ∧
    pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2027 2 1) = .dauert := by decide +kernel

/-- Beispiel zu `handlung_im_jahr_hindert_verfolgungsverjaehrung`. -/
example : pruefeDauer (some kalender2026) (some ⟨2027, 3, 1⟩) 0 [tagNr 2027 6 1] (tagNr 2028 6 1)
    ≠ .geprueft .verfolgungsverjaehrt :=
  handlung_im_jahr_hindert_verfolgungsverjaehrung _ _ _ _ _ (tagNr 2027 6 1) (by simp) (by decide +kernel)
    (by decide +kernel)

end AustrianLawLean.Ortsbild.Verjaehrung
