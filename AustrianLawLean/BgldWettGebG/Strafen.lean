import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Strafen nach § 11 (Ordnungsstrafen und Geldstrafen für Wetten und Geldwäsche-Pflichten)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000338, geltende Fassung am 29. Dezember 2026.
§ 11 in der Fassung LBG40022531 (ab 26. Mai 2020); frühere Fassungen LBG40021183 (ab 3. August 2019, Fassung LGBl. Nr. 55/2019),
LBG40019412 (2017 bis 2. August 2019), LBG40005335 (1919 bis 25. Juli 2017). Nach § 19 Abs 2 des Gesetzes ist § 11 in der Fassung
LGBl. Nr. 55/2019 mit dem Tag nach der Kundmachung in Kraft getreten; die Kundmachung selbst steht nicht im Zwischenspeicher.

Zitate (wörtlich, gekürzt mit …):
* **§ 11 Abs 1** (LBG40022531): „Jede Übertretung der in den §§ 2a bis 9 enthaltenen Vorschriften … kann mit Ordnungsstrafen bis 2 180 Euro geahndet werden.“
* **§ 11 Abs 2** (LBG40022531): „Wenn es sich bei Übertretungen der in den §§ 2a bis 2h enthaltenen Vorschriften um schwerwiegende, wiederholte oder systematische Übertretungen oder eine Kombination davon handelt, beträgt die Geldstrafe bis zum Zweifachen der infolge der Übertretung erzielten Gewinne, soweit sich diese beziffern lassen, oder bis zu einer Million Euro.“

## Lesarten

Der Satz in § 11 Abs 2 nennt zwei Höchstbeträge, verbindet sie mit „oder“ und setzt die Zahl „bis zum Zweifachen“ unter die Bedingung „soweit sich diese beziffern lassen“. Das Gesetz sagt nicht, ob
* **Lesart A:** der Zweifache-Gewinn gilt, wenn er sich beziffern lässt, sonst eine Million Euro (wie in der Parallelregel des
  NÖ Wettgesetzes, § 28 Abs 3), oder
* **Lesart B:** die Geldstrafe darf bis zum größeren der beiden Beträge reichen (eine Million oder der Zweifache des Gewinns).

Beide Lesarten sind im Modell angelegt. `schwerHoechstbetrag` gibt einen Betrag nur an, wo beide übereinstimmen, sonst `none`.
Übereinstimmung besteht ohne bezifferbaren Gewinn und bei einem Gewinn ab 500 000 Euro (`bgld_lesarten_gleich_gdw`).

## Geltungsbeginn

Der zitierte Wortlaut des § 11 ist der ab 26. Mai 2020 (LBG40022531). § 19 Abs 3 setzt § 11 in der Fassung LGBl. Nr. 36/2020 in Kraft. Ob frühere Fassungen dieselben Höchstbeträge hatten, ist
nicht geprüft; vor diesem Tag macht das Modell keine Aussage.

## Befunde

* **Die Lesarten A und B nennen bei einem Gewinn von 100 Euro Höchstbeträge von 200 Euro beziehungsweise
  1 000 000 Euro.** Das ist ein echter Unterschied, keine Rundung. Die Frage ist `offen`, bis die Materialien
  (Erläuterungen zu LGBl. Nr. 55/2019, nicht im Zwischenspeicher) oder eine Entscheidung eines Gerichts sie klären.
* **Umkehrschluss vermieden:** Liegt keine schwere Übertretung vor, gilt nur § 11 Abs 1 (2 180 Euro). Das Modell sagt damit nichts
  über die Höhe einer Strafe nach § 11 Abs 2 bei einer leichten Übertretung.

## Nicht modelliert

* § 11 Abs 1 zweiter Satz: weitere Ordnungsstrafen für jeden Wiederholungsfall und jede fruchtlose Mahnung. 2 180 Euro sind
  deshalb der Höchstbetrag je Ordnungsstrafe, nicht für alle zusammen.

* § 11 Abs 3 und 4 (Verantwortung juristischer Personen, Veröffentlichung von Strafen nach § 11 Abs 4 mit Ausnahmen):
  eine Verantwortungsregel und ein Veröffentlichungsverfahren, kein Höchstbetrag; nicht modelliert.
* § 11 Abs 6 (Umstände für die Strafbemessung): Wertung im Einzelfall, kein Rechenbaustein; nicht modelliert.
* § 11 Abs 8 (Strafregisterauskunft vor Verhängung): Verfahrensregel; nicht modelliert.
* § 2 Abs 1 bis 6 (Arrest von drei Tagen bis sechs Monaten, Geldstrafe bis 2 180 Euro bei Wetten ohne Bewilligung): eigene
  Vorschrift, nicht modelliert (gehört zu den Bewilligungsregeln).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 Bgld. Gesetz 20000338 | `bgld_lesarten_gleich_gdw`

namespace AustrianLawLean.BgldWettGebG

open AustrianLawLean.Grundlagen

/-- Höchstbetrag der Ordnungsstrafe nach § 11 Abs 1 in Euro (Übertretung der §§ 2a bis 9). -/
def ordnungsstrafeHoechstbetrag : Nat := 2180

/-- Höchstbetrag der Geldstrafe nach § 11 Abs 2 in Lesart A (Zweifacher Gewinn, soweit beziffert; sonst eine Million Euro). -/
def schwerLesartA (gewinn : Option Nat) : Nat :=
  match gewinn with
  | some g => 2 * g
  | none => 1000000

/-- Höchstbetrag der Geldstrafe nach § 11 Abs 2 in Lesart B (das Größere aus einer Million Euro und dem Zweifachen des
    beziffert erzielten Gewinns). -/
def schwerLesartB (gewinn : Option Nat) : Nat :=
  match gewinn with
  | some g => max (2 * g) 1000000
  | none => 1000000

/-- Ab diesem Tag gilt der zitierte Wortlaut des § 11 (LBG40022531). -/
def schwerAb : Datum := { jahr := 2020, monat := 5, tag := 26 }

/-- Höchstbetrag nach § 11 Abs 2 am Tag `stichtag`: `none` vor dem 26. Mai 2020 und dort, wo die Lesarten A und B
    verschiedene Beträge ergeben. -/
def schwerHoechstbetrag (stichtag : Datum) (gewinn : Option Nat) : Option Nat :=
  if Datum.lt stichtag schwerAb then none
  else if schwerLesartA gewinn = schwerLesartB gewinn then some (schwerLesartA gewinn) else none

/-- Bei bezifferbarem Gewinn stimmen die Lesarten genau ab 500 000 Euro überein. -/
theorem bgld_lesarten_gleich_gdw (g : Nat) : schwerLesartA (some g) = schwerLesartB (some g) ↔ 500000 ≤ g := by
  simp only [schwerLesartA, schwerLesartB]
  omega

/-- Höchstbetrag der Ordnungsstrafe (§ 11 Abs 1) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def ordnungsstrafeAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag schwerAb then none else some ordnungsstrafeHoechstbetrag

example : ordnungsstrafeAm ⟨2020, 5, 25⟩ = none ∧ ordnungsstrafeAm ⟨2020, 5, 26⟩ = some 2180 := by decide

/-- Lesart A beim Gewinn 100 Euro: 200 Euro. -/
example : schwerLesartA (some 100) = 200 := by decide

/-- Lesart B beim Gewinn 100 Euro: eine Million Euro. Die beiden Lesarten sind verschieden. -/
example : schwerLesartB (some 100) = 1000000 := by decide

/-- Der Unterschied der beiden Lesarten bei einem bezifferten Gewinn von 100 Euro ist echt. -/
theorem lesarten_verschieden_bei_100 : schwerLesartA (some 100) ≠ schwerLesartB (some 100) := by
  decide

/-- Ohne bezifferbaren Gewinn stimmen beide Lesarten überein (eine Million Euro). -/
theorem lesarten_ohne_gewinn : schwerLesartA none = schwerLesartB none := by
  decide

/-- Beispiele: vor dem 26. Mai 2020 keine Aussage; bei 100 Euro Gewinn offen; ab 500 000 Euro eindeutig. -/
example : schwerHoechstbetrag { jahr := 2020, monat := 5, tag := 25 } none = none := by decide
example : schwerHoechstbetrag { jahr := 2020, monat := 5, tag := 26 } none = some 1000000 := by decide
example : schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } (some 100) = none := by decide
example : schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } (some 500000) = some 1000000 := by decide

/-- Beispiel: Ordnungsstrafe 2 180 Euro, je Ordnungsstrafe nach § 11 Abs 1. -/
example : ordnungsstrafeHoechstbetrag = 2180 := by decide

end AustrianLawLean.BgldWettGebG
