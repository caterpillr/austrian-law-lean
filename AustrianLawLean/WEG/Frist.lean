/-!
# Kalendertage und Monatsfristen im WEG (Hilfsmodul)

Die Fristen des WEG 2002 laufen nach Monaten ab einem Ereignis: § 16 Abs 5 („innerhalb von zwei
Monaten nach Zugang der Verständigung“), § 24 Abs 6 („innerhalb eines Monats ab Anschlag“), § 29 Abs 1
(drei oder sechs Monate), § 30 Abs 2 (drei Monate), § 36 Abs 4 (drei Monate), dazu § 25 Abs 2 („mindestens
zwei Wochen vor dem Versammlungstermin“). Wortlaut siehe die Module `WEG.Aenderung` und
`WEG.Minderheit` und `WEG.Ausschluss`. Dieses Hilfsmodul enthält nur die Rechnung mit Kalendertagen, keine Norm.

## Modell

Ein Tag ist Jahr, Monat (1 bis 12) und Tag im Monat. Das Ende einer Frist von `n` Monaten ist derselbe
Tag im Monat `n` Monate später; gibt es ihn dort nicht (30. Jänner plus ein Monat), ist es der letzte Tag
dieses Monats. Das liefert der lexikographische Vergleich von selbst: Kein echter Tag liegt zwischen dem
letzten Tag des Monats und dem (nicht existierenden) 30. Februar.

## Nicht modelliert

* Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, endet die Frist erst am nächsten Werktag
  (§ 903 ABGB); das Modell kennt keinen Kalender.
* Gültige Tage: Das Modell prüft nicht, ob ein Tag im Kalender existiert (31. April).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Frist

/-- Ein Kalendertag. -/
structure Tag where
  jahr : Nat
  monat : Nat
  tag : Nat
  deriving DecidableEq, Repr

/-- Fortlaufende Monatsnummer, Jänner des Jahres 0 ist 0. -/
def Tag.monatsnummer (t : Tag) : Nat := t.jahr * 12 + t.monat - 1

/-- `a` liegt nicht nach `b` (Vergleich Monat, dann Tag im Monat). -/
def Tag.hoechstens (a b : Tag) : Bool :=
  a.monatsnummer < b.monatsnummer || (a.monatsnummer = b.monatsnummer && a.tag ≤ b.tag)

/-- Der Tag `n` Monate später, mit derselben Zahl als Tag im Monat (siehe Dateikopf). -/
def Tag.plusMonate (t : Tag) (n : Nat) : Tag :=
  let m := t.monatsnummer + n
  { jahr := m / 12, monat := m % 12 + 1, tag := t.tag }

@[simp] theorem Tag.plusMonate_tag (t : Tag) (n : Nat) : (t.plusMonate n).tag = t.tag := rfl

/-- Zahl der Tage des Monats (Schaltjahre nach den Regeln 4, 100, 400). -/
def monatslaenge (jahr monat : Nat) : Nat :=
  if monat = 2 then (if (jahr % 4 = 0 && jahr % 100 ≠ 0) || jahr % 400 = 0 then 29 else 28)
  else if monat = 4 || monat = 6 || monat = 9 || monat = 11 then 30
  else 31

/-- Das tatsächliche Ende einer Frist von `n` Monaten: derselbe Tag im Monat, sonst der letzte Tag. -/
def Tag.fristende (t : Tag) (n : Nat) : Tag :=
  let p := t.plusMonate n
  { p with tag := min p.tag (monatslaenge p.jahr p.monat) }

/-- Ein Monat ab 31. Jänner endet am 28. Februar (2028: am 29.); ab 15. März am 15. April. -/
theorem fristende_beispiele :
    Tag.fristende ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ ∧ Tag.fristende ⟨2028, 1, 31⟩ 1 = ⟨2028, 2, 29⟩ ∧
    Tag.fristende ⟨2027, 3, 15⟩ 1 = ⟨2027, 4, 15⟩ ∧ Tag.fristende ⟨2027, 12, 20⟩ 2 = ⟨2028, 2, 20⟩ := by
  decide

/-- `x` liegt innerhalb einer Frist von `n` Monaten ab dem Ereignis am Tag `start`: nicht vor dem
    Ereignis und nicht nach dem Fristende. -/
def innerhalb (start x : Tag) (n : Nat) : Bool :=
  start.hoechstens x && x.hoechstens (start.plusMonate n)

/-- Fortlaufende Tagesnummer nach dem proleptischen gregorianischen Kalender (Schaltjahre nach den
    Regeln 4, 100, 400). Nur Unterschiede zweier Tage sind sinnvoll; gerechnet wird mit dem
    Jahresbeginn im März. -/
def Tag.tagesnummer (t : Tag) : Nat :=
  let y := if t.monat ≤ 2 then t.jahr - 1 else t.jahr
  let mp := if t.monat > 2 then t.monat - 3 else t.monat + 9
  let era := y / 400
  let yoe := y - era * 400
  let doy := (153 * mp + 2) / 5 + t.tag - 1
  era * 146097 + yoe * 365 + yoe / 4 - yoe / 100 + doy

/-- Mindestens `n` Tage (ganze Kalendertage) liegen zwischen `a` und dem späteren Tag `b`. -/
def Tag.mindestensTageVor (a b : Tag) (n : Nat) : Bool := a.tagesnummer + n ≤ b.tagesnummer

/-- Eine Monatsfrist ab 31. Jänner endet am letzten Februartag, der 1. März ist zu spät. -/
theorem monatsende_wird_geklemmt :
    innerhalb ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ 1 = true ∧
    innerhalb ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ 1 = false := by decide

/-- Zwischen 18. Dezember 2026 und 1. Jänner 2027 liegen 14 Tage, zwischen 28. Februar und 1. März 2028
    (Schaltjahr) zwei, 2027 einer. -/
theorem tagesnummer_beispiele :
    Tag.mindestensTageVor ⟨2026, 12, 18⟩ ⟨2027, 1, 1⟩ 14 = true ∧
    Tag.mindestensTageVor ⟨2026, 12, 19⟩ ⟨2027, 1, 1⟩ 14 = false ∧
    Tag.mindestensTageVor ⟨2028, 2, 28⟩ ⟨2028, 3, 1⟩ 2 = true ∧
    Tag.mindestensTageVor ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ 2 = false := by decide

/-- Die Monatsnummer des Fristendes ist die des Beginns plus `n`. -/
theorem monatsnummer_plusMonate (t : Tag) (n : Nat) :
    (t.plusMonate n).monatsnummer = t.monatsnummer + n := by
  simp only [Tag.plusMonate, Tag.monatsnummer]
  omega

/-- Die Frist beginnt nicht vor dem Ereignis. -/
theorem nicht_vor_dem_ereignis (s x : Tag) (n : Nat) (h : innerhalb s x n = true) :
    s.hoechstens x = true := by
  simp [innerhalb] at h
  simp [h.1]

/-- Eine längere Monatsfrist umfasst die kürzere: Was innerhalb von `n` Monaten liegt, liegt auch
    innerhalb von `n + k` Monaten. -/
theorem laengere_frist_umfasst (s x : Tag) (n k : Nat) (h : innerhalb s x n = true) :
    innerhalb s x (n + k) = true := by
  simp [innerhalb, Tag.hoechstens, monatsnummer_plusMonate] at h ⊢
  refine ⟨h.1, ?_⟩
  rcases h.2 with h2 | ⟨h2, h3⟩
  · exact Or.inl (by omega)
  · rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk; exact Or.inr ⟨by omega, h3⟩
    · exact Or.inl (by omega)

end AustrianLawLean.WEG.Frist
