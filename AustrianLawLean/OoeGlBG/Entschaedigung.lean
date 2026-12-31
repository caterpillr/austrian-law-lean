import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Gleichbehandlungsgesetz 2021: Mindestentschädigung bei Belästigung und Diskriminierung (§ 18 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001159). Quellen (RIS, Landesnormen, CC BY 4.0): § 18 in der Fassung vom
1. 8. 2021 bis 6. 6. 2026 (LOO40022782; Abs 3 mit dem Mindestbetrag von 1 000 Euro), in der Fassung vom 7. 6. 2026 bis 18. 6. 2026
(LOO40027068; Abs 3 unverändert, Abs 4 neu) und in der geltenden Fassung seit 19. 6. 2026 (LOO40027080). Der Mindestbetrag ist in allen
drei Fassungen gleich.

## Geltungsbeginn

Das Gesetz gilt für Vorgänge ab dem 1. 8. 2021 (§ 37 Abs 1 in Verbindung mit dem Oö. Dienstrechtsderegulierungsgesetz 2021). Für einen
Vorgang davor gibt `mindestEntschaedigungAb` `none` zurück: das Vorgängergesetz ist nicht modelliert.

## Lesarten und Annahmen

* **Die Entschädigung für die persönliche Beeinträchtigung ist eine Mindestsumme.** § 18 Abs 3 nennt den Betrag „mindestens 1.000 Euro“
  für die Entschädigung wegen einer sexuellen oder sonstigen Belästigung oder einer Diskriminierung wegen eines Grundes nach § 3 Abs 1;
  hier gilt er für beide Fälle.
* **Der Betrag ist eine Eingabe in Cent**, der Mindestbetrag ist eine feste Zahl.

## Befunde

* **Der Mindestbetrag gilt seit dem ersten Tag des Gesetzes, nicht erst seit der Novelle 2026.** Abs 3 hatte die Summe schon in der
  Fassung von 2021 (LOO40022782); die Novelle 2026 hat sie unverändert gelassen und Abs 4 (Bemessung) angefügt.
* **Der Mindestbetrag ist keine Obergrenze und keine Pauschale.** Abs 4 verlangt, die Höhe nach Dauer, Erheblichkeit und Mehrfachdiskriminierung
  zu bemessen; die Untergrenze bleibt daneben stehen (`mindestEntschaedigungAb` nennt nur sie).

## Nicht modelliert

* Die Bemessung nach § 18 Abs 4 (Dauer, Erheblichkeit, Mehrfachdiskriminierung): Wertungen, nicht im Modell.
* Der Vermögensschaden (§ 18 Abs 1 und 2) und die Ansprüche nach §§ 10 bis 17 (Begründung, Entgelt, Aufstieg): keine Beträge im Gesetz.
* Die Ansprüche gegen das Land oder die Gemeinde nach § 18 Abs 2 für § 7 Abs 1 Z 3: kein Betrag.

-/

-- Modultabelle: § 18 Abs 3 und 4 Oö. Gleichbehandlungsgesetz 2021 | `mindestEntschaedigungAb`

namespace AustrianLawLean.OoeGlBG.Entschaedigung

open AustrianLawLean.Grundlagen

/-- Der Mindestbetrag von 1 000 Euro (100 000 Cent) nach § 18 Abs 3. -/
def mindestEntschaedigungCent : Nat := 100000

/-- Beginn des Gesetzes für die Vorgänge (1. 8. 2021). -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Der Mindestbetrag für einen Vorgang am Tag `stichtag`; davor `none`. -/
def mindestEntschaedigungAb (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some mindestEntschaedigungCent else none

/-! ## Beispiele und Grenzfälle -/

/-- Am ersten Tag des Gesetzes gilt der Mindestbetrag. -/
example : mindestEntschaedigungAb ⟨2021, 8, 1⟩ = some 100000 := by decide +kernel

/-- Am Vortag gilt er nicht. -/
example : mindestEntschaedigungAb ⟨2021, 7, 31⟩ = none := by decide +kernel

/-- Auch nach der Novelle 2026 gilt er. -/
example : mindestEntschaedigungAb ⟨2026, 6, 19⟩ = some 100000 := by decide +kernel

end AustrianLawLean.OoeGlBG.Entschaedigung
