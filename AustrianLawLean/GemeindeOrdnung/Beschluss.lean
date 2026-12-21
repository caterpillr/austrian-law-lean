import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Gemeinderat: gemeinsame Grundbegriffe für Sitzung und Beschluss (sieben Gemeindeordnungen)

Keine Rechtsauskunft. Siehe README.

Dieses Modul enthält nur das, was die Gemeindeordnungen gemeinsam haben: Anwesenheit und Zustimmung als ganze Zahlen
gezählt. Die Zahlen und Ausnahmen je Land stehen in den Modulen `AustrianLawLean.KtnAGO.Gemeinderat`,
`AustrianLawLean.StmkGO.Gemeinderat`, `AustrianLawLean.TirGO.Gemeinderat`, `AustrianLawLean.BgldGO.Gemeinderat`,
`AustrianLawLean.NOeGO.Gemeinderat`, `AustrianLawLean.OoeGO.Gemeinderat` und `AustrianLawLean.SbgGO.Gemeinderat`.

Brüche werden als Kreuzmultiplikation geprüft (kein Bruch, keine Rundung). „Mindestens zwei Drittel“ heißt
`2 * mitglieder ≤ 3 * anwesend`. Die Aufrundung einer Teilzahl (Steiermark, § 56 Abs 3) ist dieselbe Schwelle, siehe
`mindestensZweiDrittel_iff_aufgerundet`.

Ergebnis einer Abstimmung: `angenommen`, `abgelehnt` oder `offen`. `offen` kommt in zwei Fällen vor: bei einer unmöglichen Eingabe
(mehr Zustimmungen als Anwesende), die das Modell nicht entscheidet, und im Burgenland bei einem Gleichstand, dessen Bescheid-Eigenschaft
eine offene Wertung ist. Dringlichkeit und Einvernehmen sind `Wertung`en in den Vorlauf-Funktionen der Module, nicht hier.

Die Lesart „einfache Mehrheit“ ist hier „mehr als die Hälfte der anwesenden Mitglieder stimmt zu“. Das ist die Lesart,
die die Texte selbst bestätigen, wo sie den Gleichstand regeln: Stimmenthaltung oder Nein zählen gegen den Antrag, und
bei Gleichstand gilt der Antrag als abgelehnt (etwa StmkGO § 57 Abs 5 und 6, TirGO § 45 Abs 2; KtnAGO § 39 Abs 2 regelt nur die Enthaltung, der Gleichstand folgt dort
aus der einfachen Mehrheit, Lesart).
-/

-- Modultabelle: Grundbegriffe für Anwesenheit, Mehrheit und Vorlauf in den Gemeindeordnungen | `zweiDrittel_stark_genug`, `mehrAlsHaelfte_gleichstand_abgelehnt`, `mindestensZweiDrittel_iff_aufgerundet`

namespace AustrianLawLean.GemeindeOrdnung.Beschluss


/-- Ausgang einer Abstimmung im Gemeinderat. `offen`: nicht entschieden (siehe Dateikopf). -/
inductive Ergebnis where
  | angenommen
  | abgelehnt
  | offen
  deriving DecidableEq, Repr

/-- Einfache Mehrheit der anwesenden Mitglieder: mehr als die Hälfte stimmt zu, `ja` von `anwesend`. -/
def mehrAlsHaelfte (ja anwesend : Nat) : Bool := 2 * ja > anwesend

/-- Einfache Mehrheit mit Gleichstand als Ablehnung, für die Gesetze ohne Stichentscheid und ohne weitere Bedingung:
mehr als die Hälfte der Anwesenden stimmt zu, sonst abgelehnt. Eine unmögliche Eingabe (mehr Zustimmungen als Anwesende) entscheidet
das Modell nicht: `offen`. -/
def einfacheMehrheit (ja anwesend : Nat) : Ergebnis :=
  if anwesend < ja then .offen else if mehrAlsHaelfte ja anwesend then .angenommen else .abgelehnt

/-- Mindestens zwei Drittel der Mitglieder sind anwesend: `2 * mitglieder ≤ 3 * anwesend`. -/
def mindestensZweiDrittel (anwesend mitglieder : Nat) : Bool := 2 * mitglieder ≤ 3 * anwesend

/-- Mindestens die Hälfte der Mitglieder ist anwesend: `mitglieder ≤ 2 * anwesend`. -/
def mindestensHaelfte (anwesend mitglieder : Nat) : Bool := mitglieder ≤ 2 * anwesend

/-- Mehr als die Hälfte der Mitglieder ist anwesend: `mitglieder < 2 * anwesend`. -/
def mehrAlsHaelfteDerMitglieder (anwesend mitglieder : Nat) : Bool := mitglieder < 2 * anwesend

/-- Mindestens ein Teil `1/k` der Mitglieder verlangt etwas: `n` von `mitglieder`, `mitglieder ≤ k * n`. -/
def mindestensEinTeil (k n mitglieder : Nat) : Bool := mitglieder ≤ k * n

/-- Der Vorlauf in Stunden reicht für eine Frist von `minStunden` Stunden. -/
def vorlaufReicht (vorlauf minStunden : Nat) : Bool := minStunden ≤ vorlauf

/-- Zweidrittelmehrheit der Anwesenheit ist stärker als die Hälfte (Monotonie: wer zwei Drittel erreicht, erreicht die Hälfte). -/
theorem zweiDrittel_stark_genug (anwesend mitglieder : Nat)
    (h : mindestensZweiDrittel anwesend mitglieder = true) :
    mindestensHaelfte anwesend mitglieder = true := by
  simp only [mindestensZweiDrittel, mindestensHaelfte, decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel: zehn Mitglieder, sieben anwesend, erfüllen die Zweidrittelschwelle; sechs nicht. -/
example : mindestensZweiDrittel 7 10 = true ∧ mindestensZweiDrittel 6 10 = false := by decide

/-- Beispiel: die Hälfte von zehn ist nicht mehr als die Hälfte; sechs ist es. -/
example : mehrAlsHaelfte 5 10 = false ∧ mehrAlsHaelfte 6 10 = true := by decide

/-- Bei Gleichstand (`ja` ist genau die Hälfte der Anwesenden) ist eine einfache Mehrheit nie erreicht. -/
theorem mehrAlsHaelfte_gleichstand_abgelehnt (n : Nat) : mehrAlsHaelfte n (2 * n) = false := by
  simp only [mehrAlsHaelfte, decide_eq_false_iff_not]
  omega

/-- Bei Gleichstand (`ja` genau die Hälfte der Anwesenden) ist `einfacheMehrheit` abgelehnt, für jedes `n`. -/
theorem einfacheMehrheit_gleichstand (n : Nat) : einfacheMehrheit n (2 * n) = .abgelehnt := by
  have h1 : ¬ (2 * n < n) := by omega
  simp [einfacheMehrheit, mehrAlsHaelfte_gleichstand_abgelehnt, h1]

/-- Unmögliche Eingabe: mehr Zustimmungen als Anwesende ist `offen`, nicht angenommen. -/
example : einfacheMehrheit 11 10 = .offen := by decide

/-- Die Zweidrittelschwelle ist genau die Aufrundung der Teilzahl: `anwesend ≥ ⌈2 · mitglieder / 3⌉`.
Das ist die Regel des § 56 Abs 3 StmkGO („jede sich ergebende Teilzahl nach oben aufzurunden“). -/
theorem mindestensZweiDrittel_iff_aufgerundet (anwesend mitglieder : Nat) :
    mindestensZweiDrittel anwesend mitglieder = true ↔ (2 * mitglieder + 2) / 3 ≤ anwesend := by
  simp only [mindestensZweiDrittel, decide_eq_true_eq]
  omega

/-- Beispiel für die Aufrundung: bei zehn Mitgliedern sind sieben nötig (2/3 von 10 ist 6,67, aufgerundet 7). -/
example : (2 * 10 + 2) / 3 = 7 := by decide

/-- Die Zahl der Vorlauf-Stunden: eine Woche sind 168 Stunden, ein Tag 24 Stunden. -/
example : vorlaufReicht 168 168 = true ∧ vorlaufReicht 167 168 = false := by decide

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

end AustrianLawLean.GemeindeOrdnung.Beschluss
