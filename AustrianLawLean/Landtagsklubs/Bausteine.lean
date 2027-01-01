import AustrianLawLean.Grundlagen.Datum

/-!
# Landtagsklubs: gemeinsame Bausteine der Klubfinanzierung (Burgenland, Niederösterreich, Oberösterreich)

Drei Landesgesetze verteilen einen Betrag auf die Klubs nach Zahlen, die sich nicht glatt teilen lassen:
Bgld § 2 Abs 2 und Oö § 2 Abs 2 im Verhältnis der Mitgliederzahlen, Bgld § 3 Abs 2 und Oö § 3 Abs 2 mit einem
Stichtag „der Monatserste, der der Veränderung folgt“. Die Bausteine stehen hier einmal, die Landesmodule
importieren sie.

**Rundung.** Keines der drei Gesetze sagt, wie ein Anteil gerundet wird, der nicht in ganzen Cent aufgeht.
Deshalb gibt `anteilCent?` nur dann einen Betrag, wenn der Bruch aufgeht, und sonst `none` („Rundung nicht
geregelt“). Eine Rundungsregel wäre eine Lesart und ist hier nicht festgelegt.

Keine Rechtsauskunft. Siehe README.

Die geltenden Fassungen der Gesetze, aus denen die Bausteine stammen, stehen in den Landesmodulen (`BgldLKFG`, `OoeLKFG`).

## Geltungsbeginn

Die Bausteine gelten für die Fassungen, die in den Landesmodulen zitiert sind. Sie enthalten keine Rechtsnorm,
nur Rechenregeln.

## Rechtsprechung

Suche nach den Gesetzestiteln (Vwgh, Lvwg, Vfgh): keine Entscheidung. Nach einzelnen Normen ist nicht gesucht.
Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Ein Anteil ist ganz in Cent, wenn er aufgeht; sonst gibt es keine Zahl, die das Gesetz festlegt (`anteilCent?`).
* Der Stichtag einer Neuberechnung ist immer der Erste des Monats, der der Veränderung folgt, auch wenn die
  Veränderung selbst am Ersten war (`monatserstesNach`; Lesart von „folgt“).

## Annahmen

* Die Mitgliederzahlen sind Eingaben (Tatsachen aus der Landtagswahl und den Klubbeitritten).
* Beträge in Cent (`Nat`).

## Nicht modelliert

* Die Bemessungsgrundlagen der Klubs (Gehälter, Landtagswahl-Stimmen) sind keine Bausteine, sondern Eingaben der Landesmodule.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Landtagsklubs

open AustrianLawLean.Grundlagen

/-- Der Anteil eines Klubs am Gesamtbetrag im Verhältnis seiner Mitglieder (Bgld § 2 Abs 2, Oö § 2 Abs 2):
`gesamt * mitglieder / summe`, in Cent. Gibt es keinen Bruch, der aufgeht, oder ist die Summe 0, ist das Ergebnis
`none`: das Gesetz regelt dann die Rundung nicht. Mehr Mitglieder als die Summe ist unmöglich und ergibt ebenso `none`. -/
def anteilCent? (gesamt mitglieder summe : Nat) : Option Nat :=
  if summe ≠ 0 ∧ mitglieder ≤ summe ∧ (gesamt * mitglieder) % summe = 0 then some ((gesamt * mitglieder) / summe) else none

/-- Geht der Anteil auf, ist er genau der Bruch: Anteil mal Summe gleich Gesamtbetrag mal Mitglieder. -/
theorem anteilCent?_exakt (gesamt mitglieder summe a : Nat) (h : anteilCent? gesamt mitglieder summe = some a) :
    a * summe = gesamt * mitglieder := by
  unfold anteilCent? at h
  split at h
  · rename_i hc
    cases h
    exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hc.2.2)
  · exact absurd h (by simp)

/-- Beispiel: 120.000 Euro (12.000.000 Cent) auf 20 Mitglieder; ein Klub mit 3 Mitgliedern bekommt 1.800.000 Cent. -/
example : anteilCent? 12000000 3 20 = some 1800000 := by decide

/-- Beispiel: 1.001 Cent auf 3 Mitglieder; der Bruch geht nicht auf, das Gesetz sagt nichts zur Rundung. -/
example : anteilCent? 1001 1 3 = none := by decide

/-- Beispiel: 5 Mitglieder in einer Summe von 3 ist unmöglich. -/
example : anteilCent? 100 5 3 = none := by decide

/-- Beispiel: eine Summe von 0 Mitgliedern ist keine Verteilung. -/
example : anteilCent? 100 1 0 = none := by decide

/-- Der Stichtag einer Neuberechnung: der Monatserste, der der Veränderung folgt (Bgld § 3 Abs 2, Oö § 3 Abs 2).
Ist die Veränderung am 1. eines Monats, gilt der 1. des nächsten Monats. -/
def monatserstesNach (d : Datum) : Datum :=
  if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩ else ⟨d.jahr + 1, 1, 1⟩

theorem monatserstesNach_tag (d : Datum) : (monatserstesNach d).tag = 1 := by
  unfold monatserstesNach
  split <;> rfl

/-- Beispiel: Veränderung am 31. Jänner 2027 → Stichtag 1. Februar 2027. -/
example : monatserstesNach ⟨2027, 1, 31⟩ = ⟨2027, 2, 1⟩ := by decide

/-- Beispiel: Veränderung am 1. März 2027 → Stichtag 1. April 2027 (nicht der 1. März selbst). -/
example : monatserstesNach ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Beispiel: Veränderung am 15. Dezember 2027 → Stichtag 1. Jänner 2028. -/
example : monatserstesNach ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Grenzfall: Sind alle Mitglieder zählend, ist der Anteil der ganze Betrag. -/
example : anteilCent? 20 3 3 = some 20 := by decide

/-- Grenzfall: Eine Summe von 1 gibt den ganzen Betrag. -/
example : anteilCent? 10 1 1 = some 10 := by decide

/-- Grenzfall: Am 30. November ist der Stichtag der 1. Dezember. -/
example : monatserstesNach ⟨2027, 11, 5⟩ = ⟨2027, 12, 1⟩ := by decide

end AustrianLawLean.Landtagsklubs
