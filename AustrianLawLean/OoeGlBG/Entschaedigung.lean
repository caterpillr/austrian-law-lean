import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Gleichbehandlungsgesetz 2021: Mindestentschädigung bei Belästigung und Diskriminierung (§ 18 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001159). Quellen (RIS, Landesnormen, CC BY 4.0): § 18 in der Fassung vom
1. 8. 2021 bis 6. 6. 2026 (Abs 3: „mindestens 1.000 Euro“ für die Entschädigung nach einer sexuellen oder sonstigen Belästigung), in der
Fassung vom 7. 6. 2026 bis 18. 6. 2026 (Abs 3 noch nur für die Belästigung) und in der geltenden Fassung seit 19. 6. 2026 (LOO40027080;
Abs 3 nennt jetzt auch die Diskriminierung wegen eines Grundes nach § 3 Abs 1, LGBl. Nr. 57/2026; Abs 4 Bemessung neu).

## Geltungsbeginn

Das Gesetz gilt für Vorgänge ab dem 1. 8. 2021 (Beginn der Fassung). Der Mindestbetrag für die Belästigung gilt seit
diesem Tag (`mindestBelaestigungAb`); der Mindestbetrag für die Diskriminierung gilt erst seit 19. 6. 2026 (`mindestDiskriminierungAb`).
Vor den jeweiligen Tagen gibt die Funktion `none` zurück: das Vorgängergesetz und die Fassung von 2021 für Diskriminierung sind nicht
modelliert.

## Lesarten und Annahmen

* **Die Entschädigung für die persönliche Beeinträchtigung ist eine Mindestsumme.** Der Betrag von 1.000 Euro ist eine Untergrenze;
  die Bemessung nach § 18 Abs 4 bleibt daneben stehen.
* **Der Betrag ist eine feste Zahl in Cent** (100 000 Cent).

## Befunde

* **Der Mindestbetrag gilt für Belästigung seit 1. 8. 2021, für Diskriminierung erst seit 19. 6. 2026.** Die Fassungen bis 18. 6. 2026
  nennen nur die sexuelle oder sonstige Belästigung; erst die geltende Fassung erfasst auch die Diskriminierung wegen eines Grundes nach
  § 3 Abs 1. Ein Vorgang vor dem 19. 6. 2026 mit Diskriminierung hat deshalb keinen Mindestbetrag nach diesem Absatz.
* **Der Mindestbetrag ist keine Obergrenze und keine Pauschale.** Abs 4 verlangt, die Höhe nach Dauer, Erheblichkeit und Mehrfachdiskriminierung
  zu bemessen.

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die Bemessung nach § 18 Abs 4 (Dauer, Erheblichkeit, Mehrfachdiskriminierung): Wertungen, nicht im Modell.
* Der Vermögensschaden (§ 18 Abs 1 und 2) und die Ansprüche nach §§ 10 bis 17 (Begründung, Entgelt, Aufstieg): keine Beträge im Gesetz.
* Die Ansprüche gegen das Land oder die Gemeinde nach § 18 Abs 2 für § 7 Abs 1 Z 3: kein Betrag.
-/

-- Modultabelle: § 18 Abs 3 und 4 Oö. Gleichbehandlungsgesetz 2021 | `mindestBelaestigungAb`, `mindestDiskriminierungAb`

namespace AustrianLawLean.OoeGlBG.Entschaedigung

open AustrianLawLean.Grundlagen

/-- Der Mindestbetrag von 1 000 Euro (100 000 Cent) nach § 18 Abs 3. -/
def mindestEntschaedigungCent : Nat := 100000

/-- Beginn der Fassung für Belästigung (, 1. 8. 2021). -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Beginn der Fassung, die auch die Diskriminierung erfasst (LOO40027080, 19. 6. 2026). -/
def geltungsbeginnDiskriminierung : Datum := ⟨2026, 6, 19⟩

/-- Der Mindestbetrag für eine Belästigung bei einem Vorgang am Tag `stichtag`; davor `none`. -/
def mindestBelaestigungAb (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some mindestEntschaedigungCent else none

/-- Der Mindestbetrag für eine Diskriminierung wegen eines Grundes nach § 3 Abs 1 bei einem Vorgang am Tag `stichtag`; davor `none`. -/
def mindestDiskriminierungAb (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginnDiskriminierung stichtag then some mindestEntschaedigungCent else none

/-! ## Beispiele und Grenzfälle -/

/-- Am ersten Tag des Gesetzes gilt der Mindestbetrag für Belästigung. -/
example : mindestBelaestigungAb ⟨2021, 8, 1⟩ = some 100000 := by decide +kernel

/-- Am Vortag gilt er nicht. -/
example : mindestBelaestigungAb ⟨2021, 7, 31⟩ = none := by decide +kernel

/-- Diskriminierung: vor 19. 6. 2026 kein Mindestbetrag, am 19. 6. 2026 ja. -/
example : mindestDiskriminierungAb ⟨2026, 6, 18⟩ = none := by decide +kernel
example : mindestDiskriminierungAb ⟨2026, 6, 19⟩ = some 100000 := by decide +kernel

end AustrianLawLean.OoeGlBG.Entschaedigung
