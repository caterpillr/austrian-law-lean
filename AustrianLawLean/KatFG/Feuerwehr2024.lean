import AustrianLawLean.Grundlagen.Datum

/-!
# Katastrophenfonds: Aufstockung der Feuerwehr-Mittel ab 2024 (§ 5 Abs 2b KatFG 1996)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Regel gilt nach ihrem Wortlaut „ab dem Jahr 2024“. Für einen Stichtag vor dem 1. Jänner 2024 gibt `erhoehung` 0 aus (Grenzfall: 31. Dezember 2023). Die Einfügung von Abs 2b ist im Zwischenspeicher nicht mit einer Kundmachung versehen; die Materialien sind nicht gelesen (siehe „Nicht modelliert“).

Fassung: Gesamtfassung des Katastrophenfondsgesetzes 1996 (Gesetzesnummer 10005030) im Zwischenspeicher, Stand 16. Dezember 2026. Quelle des Wortlauts: § 5 Abs 2b, Dokumentnummer `NOR40263051`. Die Einfügung von Abs 2b ist im Zwischenspeicher nicht mit einer Kundmachung versehen, und § 7 enthält dafür keine eigene Inkrafttretensregel (siehe „Nicht modelliert“).

Zitat (§ 5 Abs 2b KatFG, Anfang):
„Ab dem Jahr 2024 werden die Mittel zur Beschaffung von Einsatzgeräten der Feuerwehren gemäß § 3 Z 2 aus der Rücklage erforderlichenfalls um den Betrag erhöht, um den die Summe aus den Überweisungen des Bundes an die Länder aus der Feuerschutzsteuer in diesen Jahren“

Zitat (§ 5 Abs 2b KatFG, Schluss):
„… den Betrag von 140 Millionen Euro unterschreitet.“

Rechtsprechung: Die Abfragen zu `KatFG 1996` (siehe Dateikopf von `KatFG.Landesmittel`) ergaben keine Entscheidung zu § 5 Abs 2b. Die Gerichte haben die Vorschrift nach diesem Stand nicht ausgelegt.

## Modellannahmen

* Beträge in ganzen Cent: „140 Millionen Euro“ sind 14 000 000 000 Cent (`grenzeCent`).
* Die Summe ist eine Eingabe: die Überweisungen aus der Feuerschutzsteuer und die Anteile nach § 3 Z 2 (Einkommen- und Körperschaftsteuer) für dieses Jahr, je in Cent. Das Modell rechnet sie nicht aus den Aufkommen nach (§ 20 Abs 3 FAG 2024 ist nicht modelliert).
* Der Stichtag ist ein `Datum`; die Regel hängt am Jahr des Stichtags (`ersteJahr` = 2024).

## Lesarten

* **Lesart 1 (Ergänzung auf die Grenze):** „um den Betrag erhöht, um den die Summe … den Betrag von 140 Millionen Euro unterschreitet“ wird als Fehlbetrag bis zur Grenze gelesen: Erhöhung = 140 Millionen minus Summe, und 0, wenn die Summe die Grenze erreicht oder übersteigt (`erhoehung`). Die Wortfolge „unterschreitet“ verlangt Gleichheit als Erreichen, also keine Erhöhung bei genau 140 Millionen.
* **Lesart 2 (Rücklage als Obergrenze):** „aus der Rücklage erforderlichenfalls“ wird so gelesen, dass die Erhöhung aus der Rücklage bezahlt wird und nicht höher sein kann als diese (`erhoehungAusRuecklage`). Der Wortlaut sagt das nicht ausdrücklich; eine Erhöhung über die Rücklage hinaus wäre die andere Lesart, und dann wäre der Betrag nicht gedeckt.

## Nicht modelliert

* Der Zeitpunkt der Einfügung von Abs 2b und das Inkrafttreten: Die Materialien sind nicht gelesen. Das Modell nimmt den Wortlaut „ab dem Jahr 2024“ beim Wort; eine frühere Fassung wird nicht dargestellt.
* Die Verteilung der Erhöhung auf die Länder und die Abwicklung (§ 5 Abs 4 spricht nur von Mitteln aus § 3 Z 4): nicht geregelt im Wortlaut von Abs 2b.
* Die Feuerschutzsteuer-Überweisungen und die Anteile nach § 20 Abs 3 FAG 2024 selbst (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KatFG.Feuerwehr2024

open AustrianLawLean.Grundlagen

/-- „den Betrag von 140 Millionen Euro“ in Cent. -/
def grenzeCent : Nat := 14000000000

/-- „Ab dem Jahr 2024“. -/
def ersteJahr : Nat := 2024

/-- Die Summe aus Feuerschutzsteuer-Überweisungen und den Anteilen nach § 3 Z 2 (Eingaben, in Cent). -/
def summe (feuerschutz anteileZ2 : Nat) : Nat := feuerschutz + anteileZ2

/-- Die Erhöhung nach § 5 Abs 2b, bevor die Rücklage begrenzt. Vor 2024 gibt es keine Erhöhung; sonst der Fehlbetrag bis 140 Millionen Euro (0, wenn er erreicht ist). -/
def erhoehung (stichtag : Datum) (feuerschutz anteileZ2 : Nat) : Nat :=
  if stichtag.jahr < ersteJahr then 0 else grenzeCent - summe feuerschutz anteileZ2

/-- Lesart 2: die Erhöhung kommt aus der Rücklage und ist höchstens so hoch, wie sie reicht. -/
def erhoehungAusRuecklage (stichtag : Datum) (feuerschutz anteileZ2 ruecklage : Nat) : Nat :=
  min (erhoehung stichtag feuerschutz anteileZ2) ruecklage

/-! ## Vor 2024 und Erreichen der Grenze -/

theorem vor_2024_keine_erhoehung (s : Datum) (f a : Nat) (h : s.jahr < 2024) : erhoehung s f a = 0 := by
  have h' : s.jahr < ersteJahr := h
  unfold erhoehung
  simp only [h', ↓reduceIte]

theorem erreicht_keine_erhoehung (s : Datum) (f a : Nat) (h : 2024 ≤ s.jahr) (hs : grenzeCent ≤ summe f a) :
    erhoehung s f a = 0 := by
  have h' : ¬ s.jahr < ersteJahr := Nat.not_lt.mpr h
  unfold erhoehung
  simp only [h', ↓reduceIte]
  unfold grenzeCent summe at *
  omega

/-- Unter der Grenze füllt die Erhöhung die Summe genau auf 140 Millionen Euro auf. -/
theorem unter_grenze_fuellt_auf (s : Datum) (f a : Nat) (h : 2024 ≤ s.jahr) (hs : summe f a ≤ grenzeCent) :
    summe f a + erhoehung s f a = grenzeCent := by
  have h' : ¬ s.jahr < ersteJahr := Nat.not_lt.mpr h
  unfold erhoehung
  simp only [h', ↓reduceIte]
  unfold grenzeCent summe at *
  omega

/-- Die Rücklage begrenzt die Erhöhung nie. -/
theorem ruecklage_begrenzt (s : Datum) (f a r : Nat) : erhoehungAusRuecklage s f a r ≤ r :=
  Nat.min_le_right _ _

/-- Die Erhöhung übersteigt nie den Fehlbetrag. -/
theorem ausRuecklage_le_erhoehung (s : Datum) (f a r : Nat) :
    erhoehungAusRuecklage s f a r ≤ erhoehung s f a :=
  Nat.min_le_left _ _

/-! ## Beispiele an beiden Seiten der Grenze -/

/-- Grenze genau erreicht: keine Erhöhung; einen Cent darunter: genau ein Cent. -/
example :
    erhoehung ⟨2024, 1, 1⟩ 14000000000 0 = 0 ∧ erhoehung ⟨2024, 1, 1⟩ 13999999999 0 = 1 := by decide

/-- Der letzte Tag vor dem Stichtag 2024 gibt keine Erhöhung; der erste Tag 2024 gibt die volle Lücke. -/
example : erhoehung ⟨2023, 12, 31⟩ 0 0 = 0 ∧ erhoehung ⟨2024, 1, 1⟩ 0 0 = 14000000000 := by decide

/-- Summe 130 Millionen Euro im Jahr 2024: Erhöhung 10 Millionen Euro, aber die Rücklage (5 Millionen Euro) begrenzt sie. -/
example :
    erhoehung ⟨2024, 6, 1⟩ 9000000000 4000000000 = 1000000000 ∧
    erhoehungAusRuecklage ⟨2024, 6, 1⟩ 9000000000 4000000000 500000000 = 500000000 := by decide

end AustrianLawLean.KatFG.Feuerwehr2024
