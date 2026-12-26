import AustrianLawLean.Grundlagen.Datum

/-!
# Katastrophenfonds: Aufstockung der Feuerwehr-Mittel ab 2024 (§ 5 Abs 2b KatFG 1996)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Nach dem Wortlaut gilt die Regel „ab dem Jahr 2024“. Für Stichtage vor 2024 gibt das Modell
`none` aus („nicht modelliert“, nicht „keine Erhöhung“): Die frühere Fassung von § 5 Abs 2b
(`NOR40216919`) enthielt „ab dem Jahr 2013“ eine Regel derselben Art mit der Grenze von 95 Millionen
Euro, die hier nicht modelliert ist. Die Summe ist ein Betrag je Jahr.

Fassung: § 5 Abs 2b KatFG 1996 (Gesetzesnummer 10005030), Dokumentnummer `NOR40263051`, im RIS
abgerufen am 26. Dezember 2026. Nach der Abfrage je Stichtag zeigt das RIS bis Juli 2024 die frühere
Fassung und ab August 2024 diese. § 7 nennt für diese Änderung keinen Tag des Inkrafttretens; im Modell
entscheidet „Ab dem Jahr 2024“. Fundstelle (BGBl.) der Änderung: nicht gelesen.

Zitat (§ 5 Abs 2b KatFG, Anfang):
„Ab dem Jahr 2024 werden die Mittel zur Beschaffung von Einsatzgeräten der Feuerwehren gemäß § 3 Z 2 aus der Rücklage erforderlichenfalls um den Betrag erhöht, um den die Summe aus den Überweisungen des Bundes an die Länder aus der Feuerschutzsteuer in diesen Jahren“

Zitat (§ 5 Abs 2b KatFG, Schluss):
„… den Betrag von 140 Millionen Euro unterschreitet.“

## Rechtsprechung

Keine zu § 5 Abs 2b gefunden (Abfragen vom 26. Dezember 2026: Rechtssätze zu „KatFG 1996 §5“ bei
Justiz, VwGH und VfGH ohne Treffer; Entscheidungstexte zu „KatFG 1996“ bei VfGH, LVwG und Justiz ohne
Treffer, die drei Treffer des VwGH nennen § 5 nicht).

## Modellannahmen

* Beträge in ganzen Cent: „140 Millionen Euro“ sind 14 000 000 000 Cent (`grenzeCent`).
* Die Summe ist eine Eingabe: die Überweisungen aus der Feuerschutzsteuer und die Anteile nach
  § 3 Z 2 für dieses Jahr, je in Cent. Das Modell rechnet sie nicht aus den Aufkommen nach
  (§ 20 Abs 3 FAG 2024 ist nicht modelliert). Nach Abs 2b zählt die Feuerschutzsteuer auf Basis des Aufkommens
  von Oktober des Vorjahres bis September, der Anteil nach § 3 Z 2 auf Basis von November des Vorjahres bis Oktober.

## Lesart

* **Ergänzung auf die Grenze:** „um den Betrag erhöht, um den die Summe … den Betrag von
  140 Millionen Euro unterschreitet“ wird als Fehlbetrag bis zur Grenze gelesen: Erhöhung =
  140 Millionen minus Summe, und 0, wenn die Summe die Grenze erreicht oder übersteigt
  (`erhoehung`). „Unterschreitet“ heißt: bei genau 140 Millionen keine Erhöhung.

## Nicht modelliert

* Die Rücklage: Der Wortlaut sagt, die Erhöhung komme „aus der Rücklage“ und „erforderlichenfalls“.
  Ob und wie die Rücklage die Erhöhung begrenzt, ist offen: § 5 Abs 4 lässt die Mittel aus § 3 Z 4
  lit a und b „für die Finanzierung der Leistungen gemäß den Abs. 2 bis 3“ zu, wenn die Rücklage erschöpft ist,
  und die Rücklage dient auch den Schäden nach Abs 2. Abs 4 nimmt dabei die „Mittel zur Beseitigung und zur
  Vorbeugung von Hochwasser- und Lawinenschäden“ aus. Das Modell gibt den Fehlbetrag vor einer
  Begrenzung aus und sagt nichts zur Deckung.
* Die frühere Grenze von 95 Millionen Euro (Jahre 2013 bis 2023, `NOR40216919`), die Kundmachung
  der Änderung, Übergangsfragen dazu und die Materialien.
* Die Verteilung der Erhöhung auf die Länder und die Abwicklung: im Wortlaut von Abs 2b nicht geregelt.
* Die Feuerschutzsteuer-Überweisungen und die Anteile nach § 20 Abs 3 FAG 2024 selbst (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 2b KatFG 1996 | `unter_grenze_fuellt_auf`, `erreicht_keine_erhoehung`, `vor_2024_nicht_modelliert`

namespace AustrianLawLean.KatFG.Feuerwehr2024

open AustrianLawLean.Grundlagen

/-- „den Betrag von 140 Millionen Euro“ in Cent. -/
def grenzeCent : Nat := 14000000000

/-- „Ab dem Jahr 2024“. -/
def ersteJahr : Nat := 2024

/-- Die Summe aus Feuerschutzsteuer-Überweisungen und den Anteilen nach § 3 Z 2 (Eingaben, in Cent). -/
def summe (feuerschutz anteileZ2 : Nat) : Nat := feuerschutz + anteileZ2

/-- Die Erhöhung nach § 5 Abs 2b vor einer Begrenzung durch die Rücklage. Vor 2024 `none` (nicht
modelliert), sonst der Fehlbetrag bis 140 Millionen Euro (0, wenn die Summe die Grenze erreicht oder übersteigt). -/
def erhoehung (stichtag : Datum) (feuerschutz anteileZ2 : Nat) : Option Nat :=
  if stichtag.jahr < ersteJahr then none else some (grenzeCent - summe feuerschutz anteileZ2)

/-! ## Vor 2024 und Grenze -/

/-- Vor 2024 gibt das Modell keine Aussage: `none`, nicht 0. -/
theorem vor_2024_nicht_modelliert (s : Datum) (f a : Nat) (h : s.jahr < 2024) :
    erhoehung s f a = none := by
  have h' : s.jahr < ersteJahr := h
  unfold erhoehung
  simp only [h', ↓reduceIte]

/-- Ab 2024 erreicht die Summe mit der Erhöhung genau die Grenze, wenn sie darunter liegt. -/
theorem unter_grenze_fuellt_auf (s : Datum) (f a e : Nat) (h : 2024 ≤ s.jahr)
    (hs : summe f a ≤ grenzeCent) (he : erhoehung s f a = some e) :
    summe f a + e = grenzeCent := by
  have h' : ¬ s.jahr < ersteJahr := Nat.not_lt.mpr h
  unfold erhoehung at he
  simp only [h', ↓reduceIte, Option.some.injEq] at he
  unfold grenzeCent summe at *
  omega

/-- Ab 2024 gibt es bei erreichter Grenze keine Erhöhung. -/
theorem erreicht_keine_erhoehung (s : Datum) (f a : Nat) (h : 2024 ≤ s.jahr)
    (hs : grenzeCent ≤ summe f a) : erhoehung s f a = some 0 := by
  have h' : ¬ s.jahr < ersteJahr := Nat.not_lt.mpr h
  unfold erhoehung
  simp only [h', ↓reduceIte]
  unfold grenzeCent summe at *
  congr 1
  omega

/-! ## Beispiele an beiden Seiten der Grenze -/

/-- Grenze genau erreicht: keine Erhöhung; einen Cent darunter: genau ein Cent. -/
example :
    erhoehung ⟨2024, 1, 1⟩ 14000000000 0 = some 0 ∧ erhoehung ⟨2024, 1, 1⟩ 13999999999 0 = some 1 := by
  decide

/-- Vor 2024 nicht modelliert (`none`), der erste Tag 2024 gibt die volle Lücke. -/
example : erhoehung ⟨2023, 12, 31⟩ 0 0 = none ∧ erhoehung ⟨2024, 1, 1⟩ 0 0 = some 14000000000 := by
  decide

/-- Summe 130 Millionen Euro am 1. Juni 2024: Fehlbetrag 10 Millionen Euro (vor einer Begrenzung durch die Rücklage). -/
example : erhoehung ⟨2024, 6, 1⟩ 9000000000 4000000000 = some 1000000000 := by decide

end AustrianLawLean.KatFG.Feuerwehr2024
