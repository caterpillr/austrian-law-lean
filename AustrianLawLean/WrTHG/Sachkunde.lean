import AustrianLawLean.Grundlagen.Datum
/-!
# Wien: Sachkundenachweis vor der Anschaffung eines Hundes (§ 5 Abs 12 und 13 Wiener Tierhaltegesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Wien, Gesetzesnummer `20000404`).
§ 5 (`LWI40016667`).

Zitate:
* **§ 5 Abs 12 Satz 1:** „Ab 1. Juli 2019 hat jede Person vor Anschaffung eines Hundes einen
  Sachkundenachweis gemäß Abs. 14 zu erbringen.“
* **§ 5 Abs 13 Satz 1:** „Personen, die das Halten eines Hundes innerhalb der letzten zwei Jahre nachweisen
  können, benötigen keinen Sachkundenachweis gemäß Abs. 12.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "TierhalteG Wr §5"` (LVwG 29 Treffer, VwGH 0); keine
Entscheidung zu Abs 12 oder 13 gelesen und keine zitiert.

## Befunde

* **Vorher, nicht nachher (`wr_sachkunde_vor_anschaffung`):** Wer in den letzten zwei Jahren keinen Hund
  gehalten hat, braucht den Nachweis vor der Anschaffung.

**Annahmen:** Ob das Halten in den letzten zwei Jahren nachgewiesen ist, ist Eingabe (Nachweis: bestätigte
Hundeabgabe, Abs 13 Satz 2).

## Nicht modelliert

* Inhalt und Stunden des Kurses (Verordnung des Magistrats), Verlässlichkeit (Abs 15, 16), die übrigen
  Absätze des § 5 (`WrTHG.Leinenpflicht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 12, 13 Wiener Tierhaltegesetz | `wr_sachkunde_vor_anschaffung`

namespace AustrianLawLean.WrTHG.Sachkunde

open AustrianLawLean.Grundlagen

/-- § 5 Abs 12 und 13: Braucht die Person vor der Anschaffung an diesem Tag einen Sachkundenachweis? Vor dem
    1. Juli 2019 nicht.

@key 20000404/p5/abs12/satz1
@key 20000404/p5/abs13/satz1
@nicht-modelliert 20000404/p5/abs1-11: Leinen- und Maulkorbpflicht (Leinenpflicht)
@nicht-modelliert 20000404/p5/abs12/satz2: Verlässlichkeit sinngemäß
@nicht-modelliert 20000404/p5/abs13/satz2: Art des Nachweises
@nicht-modelliert 20000404/p5/abs14-16: Verordnung und Verlässlichkeit -/
def nachweisNoetig (anschaffung : Datum) (hundInLetztenZweiJahren : Bool) : Bool :=
  Datum.le ⟨2019, 7, 1⟩ anschaffung && !hundInLetztenZweiJahren

/-- Befund: Ab 1. Juli 2019 braucht die Person ohne Haltung in den letzten zwei Jahren den Nachweis. -/
theorem wr_sachkunde_vor_anschaffung :
    nachweisNoetig ⟨2026, 12, 25⟩ false = true ∧ nachweisNoetig ⟨2026, 12, 25⟩ true = false ∧
    nachweisNoetig ⟨2019, 6, 30⟩ false = false := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    nachweisNoetig ⟨2019, 7, 1⟩ false = true := by decide

end AustrianLawLean.WrTHG.Sachkunde
