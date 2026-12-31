import AustrianLawLean.ASVG.Angehoerige123
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Zusatzbeitrag für Angehörige (§ 51d ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 51d (`NOR40275016`).

Zitate:
* **§ 51d Abs 1 ASVG:** „Für Angehörige (§ 123) ist ein Zusatzbeitrag im Ausmaß von 3,4% der für den Versicherten (die Versicherte) heranzuziehenden
  Beitragsgrundlage (Pension) zu leisten.“
* **§ 51d Abs 3 ASVG:** „Kein Zusatzbeitrag nach Abs. 1 ist einzuheben 1. für Personen nach § 123 Abs. 2 Z 2 bis 6 sowie Abs. 4 und 7a; 2. wenn und solange sich der (die) Angehörige der
  Erziehung eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach § 123 Abs. 4 erster Satz widmet oder durch mindestens vier Jahre hindurch der Kindererziehung gewidmet hat;“
  „3. wenn und solange der (die) Angehörige Anspruch auf Pflegegeld zumindest in Höhe der Stufe 3“
* **§ 51d Abs 4 ASVG:** „von der Einhebung des Zusatzbeitrages nach Abs. 1 abzusehen oder diesen herabzusetzen.“ „Eine besondere soziale Schutzbedürftigkeit liegt jedenfalls dann vor, wenn das
  Nettoeinkommen im Sinne des § 292 des (der) Versicherten den Richtsatz nach § 293 Abs. 1 lit. a sublit. aa nicht übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen

* Der Richtsatz nach § 293 Abs 1 lit a sublit aa ist 2026 2.064,12 € (`Beitragsgrundlage.richtsatzPaar2026`), 2027 2.132,24 € (`richtsatzPaar2027`); für andere Jahre rechnet das Modell nicht.
* Die Richtlinien des Dachverbandes zum Absehen oder Herabsetzen sind nicht gerechnet: Bei Schutzbedürftigkeit ist das Ergebnis ‚erlassen oder herabgesetzt‘.

## Nicht modelliert

Abs 2 (Einzahlung), die Höhe in Euro, Schutzbedürftigkeit außerhalb des Richtsatz-Falls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 51d ASVG (Zusatzbeitrag für Angehörige) | `asvg_zusatz_kinder_nie`, `asvg_zusatz_richtsatz_grenze`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Zusatzbeitrag51d

open Grundlagen.Wertung (Wertung)

/-- Was nach § 51d geschuldet ist. -/
inductive Folge where
  | keiner
  /-- Besondere Schutzbedürftigkeit: Der Träger sieht ab oder setzt herab. -/
  | erlassenOderHerabgesetzt
  /-- 3,4 Prozent der Beitragsgrundlage. -/
  | voll
  deriving DecidableEq, Repr

/-- Angaben zur angehörigen Person und zum Einkommen der versicherten Person. -/
structure Lage where
  /-- Kind, Enkel, Stief- oder Pflegekind (§ 123 Abs 2 Z 2 bis 6, Abs 4) oder pflegende Person (Abs 7a). -/
  befreiteGruppe : Bool
  /-- Erzieht derzeit ein Kind nach § 123 Abs 4 erster Satz im Haushalt. -/
  erziehtKind : Bool
  /-- Jahre der Kindererziehung bisher. -/
  erziehungsjahre : Nat
  /-- Anspruch der angehörigen Person auf Pflegegeld der Stufe 3 oder höher (0: keines). -/
  pflegestufe : Nat
  /-- Nettoeinkommen der versicherten Person (§ 292) in Cent je Monat. -/
  nettoCent : Nat

/-- § 51d Abs 3: Ist kein Zusatzbeitrag einzuheben?
    @key 10008147/p51d/abs3/z1
    @key 10008147/p51d/abs3/z2
    @key 10008147/p51d/abs3/z3 -/
def befreit (l : Lage) : Bool := l.befreiteGruppe || l.erziehtKind || decide (4 ≤ l.erziehungsjahre) || decide (3 ≤ l.pflegestufe)

/-- § 51d Abs 1, 3 und 4: Folge für das Jahr 2026.
    @key 10008147/p51d/abs1/satz1
    @key 10008147/p51d/abs4/satz2 -/
def folge2026 (l : Lage) : Folge :=
  if befreit l then .keiner
  else if l.nettoCent ≤ Beitragsgrundlage.richtsatzPaar2026 then .erlassenOderHerabgesetzt
  else .voll

/-- § 51d Abs 1, 3 und 4: Folge für das Jahr 2027 (Richtsatz nach BGBl. II Nr. 386/2026).
    @key 10008147/p51d/abs4/satz2 -/
def folge2027 (l : Lage) : Folge :=
  if befreit l then .keiner
  else if l.nettoCent ≤ Beitragsgrundlage.richtsatzPaar2027 then .erlassenOderHerabgesetzt
  else .voll

/-- § 51d Abs 1: 3,4 Prozent, in Cent, abgerundet.
    @key 10008147/p51d/abs1/satz1 -/
def betrag (beitragsgrundlageCent : Nat) : Nat := beitragsgrundlageCent * 34 / 1000

/-- **Satz:** Für Kinder, Enkel und Pflegende fällt nie ein Zusatzbeitrag an. -/
theorem asvg_zusatz_kinder_nie (e : Bool) (j s n : Nat) : folge2026 ⟨true, e, j, s, n⟩ = .keiner := by
  simp [folge2026, befreit]

/-- **Satz:** 2027 gilt die Grenze 2.132,24 €. -/
theorem asvg_zusatz_richtsatz_2027 :
    folge2027 ⟨false, false, 0, 0, 213224⟩ = .erlassenOderHerabgesetzt ∧ folge2027 ⟨false, false, 0, 0, 213225⟩ = .voll ∧
    folge2027 ⟨true, false, 0, 0, 300000⟩ = .keiner := by decide +kernel

/-- **Satz:** Die Grenzen: Vier Erziehungsjahre und Stufe 3 befreien, drei und Stufe 2 nicht; bis 2.064,12 € netto gibt es den Erlass oder die Herabsetzung. -/
theorem asvg_zusatz_richtsatz_grenze :
    folge2026 ⟨false, false, 4, 0, 300000⟩ = .keiner ∧ folge2026 ⟨false, false, 3, 0, 300000⟩ = .voll ∧
    folge2026 ⟨false, false, 0, 3, 300000⟩ = .keiner ∧ folge2026 ⟨false, false, 0, 2, 300000⟩ = .voll ∧
    folge2026 ⟨false, true, 0, 0, 300000⟩ = .keiner ∧ folge2026 ⟨false, false, 0, 0, 206412⟩ = .erlassenOderHerabgesetzt ∧
    folge2026 ⟨false, false, 0, 0, 206413⟩ = .voll ∧ betrag 100000 = 3400 := by decide +kernel

end AustrianLawLean.ASVG.Zusatzbeitrag51d
