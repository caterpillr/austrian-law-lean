/-!
# Landtage: Beschlussfähigkeit und Mehrheiten (gemeinsame Zählregeln)

Keine Rechtsauskunft. Siehe README.

Gemeinsame Rechenregeln für drei Landtags-Geschäftsordnungen: Kärnten (Modul `KLTGO`), Salzburg (`SLTGOG`) und
Steiermark (`StmkLTGO`). Dieses Modul sagt nur, wie gezählt wird; welche Regel für welchen Beschluss gilt, steht in
den Modulen der Länder, mit ihrem Wortlaut im Kopf.

**Enthaltungen.** Die Zählregeln rechnen nur mit Ja- und Nein-Stimmen. Die Geschäftsordnungen regeln Enthaltungen
selbst: Salzburg (§ 38 Abs 4) und Steiermark (§ 59 Abs 2) lassen sie nicht zu; Kärnten (§ 65 Abs 2) zählt sie als
Gegenstimme. Wer Kärnten rechnet, gibt die Enthaltungen als `nein` an (siehe `KLTGO.Beschluss`).

**Lesart: „mindestens zwei Drittel“.** 2 Ja zu 1 Nein erfüllt die Mehrheit von zwei Dritteln, weil 2 von 3 genau
zwei Drittel sind. Das Modell rechnet „mindestens“. Für Kärnten (§ 68a Abs 3, § 19 Abs 6) und die Steiermark (§ 58 Abs 2)
steht „Mehrheit von zwei Dritteln“ ohne „wenigstens“; die Grenze ist dort nicht eindeutig. Salzburg sagt
„wenigstens zwei Drittel“ (§ 37 Abs 6), dort ist die Lesart sicher.

## Geltungsbeginn

Die Zählregeln selbst sind zeitlos; welche Fassung einer Geschäftsordnung gilt, steht in den Modulen der Länder
(dort mit Datum). Ältere Fassungen mit anderen Zahlen sind hier nicht modelliert.

**Gleichstand** erreicht keine Mehrheit. Das folgt für Kärnten und die Steiermark aus „mehr als die Hälfte“ (K-LTGO § 68a Abs 1),
beziehungsweise der unbedingten Mehrheit (Steiermark § 58 Abs 1) und ausdrücklich aus Steiermark § 59 Abs 3
(„Stimmengleichheit gilt als Ablehnung.“) und § 34 Abs 11 für Ausschüsse; für Salzburg aus § 37 Abs 8
(„Bei Stimmengleichheit gilt die gestellte Frage … als verneint.“).

-/

namespace AustrianLawLean.Landtag.Mehrheit

/-- Art der Stimmenmehrheit einer Abstimmung. -/
inductive Art where
  /-- mehr als die Hälfte der abgegebenen Stimmen (unbedingte Mehrheit) -/
  | mehrAlsHaelfte
  /-- mindestens zwei Drittel der abgegebenen Stimmen (Lesart, siehe Kopf) -/
  | zweiDrittel
  deriving DecidableEq, Repr

/-- Ist die Mehrheit der Art `a` erreicht, wenn `ja` Ja-Stimmen und `nein` Nein-Stimmen abgegeben wurden?
    Ohne abgegebene Stimme gibt es keine Mehrheit. -/
def mehrheitErreicht : Art → Nat → Nat → Bool
  | .mehrAlsHaelfte, ja, nein => decide (nein < ja)
  | .zweiDrittel, ja, nein => decide (0 < ja + nein ∧ 2 * (ja + nein) ≤ 3 * ja)

/-- Anwesenheit von „wenigstens der Hälfte“ der `m` Mitglieder, `a` sind anwesend (K-LTGO § 68a Abs 1,
    Salzburg § 37 Abs 1, Steiermark § 58 Abs 1). -/
def anwesendMindestensHaelfte (m a : Nat) : Bool := decide (m ≤ 2 * a)

/-- Mögliche Zählung: nicht mehr Anwesende als Mitglieder, nicht mehr abgegebene Stimmen als Anwesende. -/
def moeglich (m a ja nein : Nat) : Bool := decide (a ≤ m) && decide (ja + nein ≤ a)

/-- Anwesenheit von ‚mehr als der Hälfte‘ der `m` Mitglieder (Steiermark § 34 Abs 2 für Ausschüsse). -/
def anwesendMehrAlsHaelfte (m a : Nat) : Bool := decide (m < 2 * a)

/-- Anwesenheit von „mindestens zwei Dritteln“ der `m` Mitglieder (K-LTGO § 68a Abs 2). -/
def anwesendZweiDrittel (m a : Nat) : Bool := decide (2 * m ≤ 3 * a)

/-- ‚nicht weniger als einem Drittel‘ (K-LTGO § 41 Abs 1, dort eine Regel für Ausschussmitglieder) und ‚auf schriftlichen Antrag eines Drittels‘ (Steiermark § 31 Abs 1): `n` der `m` Mitglieder reichen. -/
def mindestensDrittel (m n : Nat) : Bool := decide (m ≤ 3 * n)

/-- Ein Beschluss mit zwei Dritteln der abgegebenen Stimmen erfüllt auch die einfache Mehrheit. -/
theorem zweiDrittel_impl_mehrAlsHaelfte (ja nein : Nat)
    (h : mehrheitErreicht .zweiDrittel ja nein = true) : mehrheitErreicht .mehrAlsHaelfte ja nein = true := by
  simp only [mehrheitErreicht, decide_eq_true_eq] at h ⊢
  omega

/-- Bei Gleichstand gibt es weder die einfache Mehrheit noch die Mehrheit von zwei Dritteln. -/
theorem landtag_gleichstand_keine_mehrheit (n : Nat) :
    mehrheitErreicht .mehrAlsHaelfte n n = false ∧ mehrheitErreicht .zweiDrittel n n = false := by
  simp only [mehrheitErreicht, Bool.eq_false_iff, ne_eq, decide_eq_true_eq]
  constructor <;> omega

/-- Mindestens zwei Drittel der Mitglieder anwesend heißt mindestens die Hälfte anwesend. -/
theorem zweiDrittel_anwesend_impl_haelfte (m a : Nat) (h : anwesendZweiDrittel m a = true) :
    anwesendMindestensHaelfte m a = true := by
  simp only [anwesendZweiDrittel, anwesendMindestensHaelfte, decide_eq_true_eq] at h ⊢
  omega

/-- Mehr als die Hälfte anwesend ist strenger als wenigstens die Hälfte (Steiermark: Ausschuss gegen Landtag). -/
theorem mehrAlsHaelfte_anwesend_impl_mindestensHaelfte (m a : Nat) (h : anwesendMehrAlsHaelfte m a = true) :
    anwesendMindestensHaelfte m a = true := by
  simp only [anwesendMehrAlsHaelfte, anwesendMindestensHaelfte, decide_eq_true_eq] at h ⊢
  omega

-- Beispiele: Grenzfälle auf beiden Seiten.
example : mehrheitErreicht .zweiDrittel 2 1 = true := by decide
example : mehrheitErreicht .zweiDrittel 3 2 = false := by decide
example : mehrheitErreicht .mehrAlsHaelfte 3 2 = true := by decide
example : mehrheitErreicht .mehrAlsHaelfte 2 2 = false := by decide
example : mehrheitErreicht .zweiDrittel 0 0 = false := by decide
example : anwesendMindestensHaelfte 6 3 = true := by decide
example : anwesendMehrAlsHaelfte 6 3 = false := by decide
example : anwesendZweiDrittel 9 5 = false ∧ anwesendZweiDrittel 9 6 = true := by decide
example : mindestensDrittel 36 12 = true ∧ mindestensDrittel 36 11 = false := by decide

end AustrianLawLean.Landtag.Mehrheit
