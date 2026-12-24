import AustrianLawLean.Grundlagen.Datum

/-!
# Kopien bei der Kriminalpolizei im Strafverfahren (Art. 1 § 29a GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 29a (`NOR40243699`). Übergang: Art. VI Z 74.

Zitate:
* **Art. 1 § 29a GGG:**
  * Art 1 § 29a Satz 1: „Die Tarifpost 15 ist in Strafverfahren auch auf die bei der Kriminalpolizei im Rahmen der Gewährung von Akteneinsicht hergestellten Kopien oder Ausdrucke anzuwenden.“
  * Art 1 § 29a Satz 2: „§ 52 Abs. 2 und 3 sowie § 68 Abs. 1 und 2 StPO bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung gelesen; zu § 29a wurde nicht abgefragt.

## Spannungen

* Keine gefunden.

## Befunde

* **Auch Kopien, die die Kriminalpolizei bei der Akteneinsicht macht, kosten nach Tarifpost 15** (`ggg29a_akteneinsicht`).

**Annahmen:** Verfahren, Stelle und Anlass sind Eingaben.

## Nicht modelliert

* § 29a Satz 2, die Höhe nach TP 15.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29a GGG | `ggg29a_akteneinsicht`

namespace AustrianLawLean.GGG.Akteneinsicht

open AustrianLawLean.Grundlagen (Datum)

/-- § 29a idF BGBl. I Nr. 61/2022, seit dem 1. Mai 2022. -/
def lesestand : Datum := ⟨2022, 5, 1⟩

/-- § 29a Satz 1: Die Tarifpost 15 ist in Strafverfahren auch auf die bei der Kriminalpolizei im Rahmen der Akteneinsicht
    hergestellten Kopien oder Ausdrucke anzuwenden. Außerhalb sagt der Satz nichts (`none`); Satz 2 lässt §§ 52 Abs 2 und 3, 68
    Abs 1 und 2 StPO unberührt.
    @key 10002667/art1p29a/t1/satz1
    @nicht-modelliert 10002667/art1p29a/t1/satz2: Vorbehalt zugunsten von StPO-Bestimmungen, die hier nicht gelesen sind -/
def tp15Anzuwenden (strafverfahren beiKriminalpolizei imRahmenDerAkteneinsicht : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag lesestand then none
  else if strafverfahren && beiKriminalpolizei && imRahmenDerAkteneinsicht then some true else none

/-! ## Sätze -/

theorem ggg29a_akteneinsicht :
    tp15Anzuwenden true true true ⟨2026, 1, 2⟩ = some true ∧ tp15Anzuwenden false true true ⟨2026, 1, 2⟩ = none ∧
      tp15Anzuwenden true false true ⟨2026, 1, 2⟩ = none ∧ tp15Anzuwenden true true false ⟨2026, 1, 2⟩ = none ∧
      tp15Anzuwenden true true true ⟨2022, 4, 30⟩ = none := by decide

theorem ggg29a_stichtag : tp15Anzuwenden true true true ⟨2022, 5, 1⟩ = some true := by decide

end AustrianLawLean.GGG.Akteneinsicht
