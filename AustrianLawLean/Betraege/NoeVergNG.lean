import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NoeVergNG.Fristen

/-!
# Mutwillensstrafe im Vergabe-Nachprüfungsverfahren in Niederösterreich für die Übersicht (§ 20 NÖ Vergabe-Nachprüfungsgesetz)

## Geltungsbeginn

§ 20 gilt in der gelesenen Fassung seit 9. Juli 2019 (LGBl. Nr. 54/2019); davor liefert `noeMutwillenAm` kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Niederösterreich, Höchstbetrag der Mutwillensstrafe bei Vergaben (§ 20) | `zeileMutwillenNoe`

namespace AustrianLawLean.Betraege.NoeVergNG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 20: absoluter Höchstbetrag der Mutwillensstrafe in Cent. -/
def noeMutwillen : Jahr → List Nat
  | .j2026 => [2000000]
  | .j2027 => [2000000]

/-- Höchstbetrag in Cent am Tag `stichtag`; vor dem 9. Juli 2019 `none`. -/
def noeMutwillenAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2019, 7, 9⟩ then none else some 2000000

example : noeMutwillenAm ⟨2019, 7, 8⟩ = none ∧ noeMutwillenAm ⟨2019, 7, 9⟩ = some 2000000 := by decide

theorem zeileMutwillenNoe : noeMutwillen .j2026 = [2000000] ∧ noeMutwillen .j2027 = [2000000] := by decide

/-- Der Betrag ist die Grenze des Gesetzesmoduls (bei einem Auftragswert von 3 Millionen Euro). -/
theorem noeMutwillen_grenze :
    AustrianLawLean.NoeVergNG.Fristen.mutwillenstrafeImRahmen 300000000 2000000 = true ∧
    AustrianLawLean.NoeVergNG.Fristen.mutwillenstrafeImRahmen 300000000 2000001 = false := by decide

end AustrianLawLean.Betraege.NoeVergNG
