import AustrianLawLean.BgldLBG.Strafen

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Verwaltungsstrafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 25. Dezember 2026, CC BY 4.0.
**§ 46** (`LSB40005716`, in Kraft seit 1. Jänner 2004).

**§ 46:** „Zuwiderhandlungen gegen die Bestimmungen dieses Gesetzes und der zu seiner Durchführung erlassenen Verordnungen
werden, sofern die Tat oder Unterlassung nicht nach anderen Vorschriften mit strengeren Strafen bedroht oder gerichtlich
strafbar ist, als Verwaltungsübertretungen von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 3.000 € geahndet.“

§ 8 Abs 1 VStG (`NOR12063090`): Der Versuch ist nur strafbar, wenn eine Verwaltungsvorschrift ihn ausdrücklich für strafbar
erklärt; § 46 tut das nicht.

## Geltungsbeginn

Diese Fassung gilt seit 1. Jänner 2004. Die Fassung davor (`LSB40002484`) sah höchstens 730 Euro vor, in besonders schweren
Fällen oder bei wiederholter Übertretung daneben Arrest bis zu zwei Wochen. `strafbarkeit` sagt für frühere Taten nichts
(`none`).

## Lesarten

* Höchstbetrag ist der Strafrahmen; Strafbemessung und Verjährung sind nicht modelliert.
* Die Pietät einer Anlage ist in § 46 nicht eigens genannt; sie zählt nur, soweit eine Bestimmung oder Verordnung sie verlangt.

## Nicht modelliert

* Verschulden und Zurechnungsfähigkeit (§§ 3 bis 6 VStG): `uebertretung` setzt voraus, dass beides vorliegt und kein
  Rechtfertigungsgrund greift.
* Strafbemessung, Verjährung, die einzelnen Gebote und Verbote.
-/

-- Modultabelle: § 46 Salzburger Leichen- und Bestattungsgesetz 1986, Verwaltungsstrafen | `versuch_nicht_strafbar_sbg`

namespace AustrianLawLean.SbgLBG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldLBG.Strafen (Strafbarkeit)

/-- Inkrafttreten der modellierten Fassung. -/
def inKraft : Datum := ⟨2004, 1, 1⟩

/-- Die Tat. -/
structure Tat where
  zuwiderhandlung : Bool
  versuch : Bool
  strengereStrafe : Bool
  gerichtlich : Bool

/-- § 46: Höchststrafe 3 000 Euro; der Versuch ist mangels Anordnung nicht strafbar. -/
def strafbarkeit (tattag : Datum) (t : Tat) : Option Strafbarkeit :=
  if !Datum.le inKraft tattag then none else
  some <|
    if !(t.zuwiderhandlung && !t.versuch) then .nichtErfasst
    else if t.strengereStrafe || t.gerichtlich then .verdraengt
    else .uebertretung 300000

/-- Der Versuch ist nie strafbar. -/
theorem versuch_nicht_strafbar_sbg (d : Datum) (t : Tat) (h : t.versuch = true) (n : Nat) :
    strafbarkeit d t ≠ some (.uebertretung n) := by
  unfold strafbarkeit
  split <;> simp [h]

/-- Anwendung: ein bloßer Versuch. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨true, true, false, false⟩ ≠ some (.uebertretung 300000) :=
  versuch_nicht_strafbar_sbg _ _ rfl _

/-- Fälle: Grenze des Inkrafttretens, Verdrängung, Versuch. -/
theorem straf_faelle_sbg :
    strafbarkeit ⟨2004, 1, 1⟩ ⟨true, false, false, false⟩ = some (.uebertretung 300000) ∧
    strafbarkeit ⟨2003, 12, 31⟩ ⟨true, false, false, false⟩ = none ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩ = some .nichtErfasst ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, true, false⟩ = some .verdraengt ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, true⟩ = some .verdraengt := by decide

end AustrianLawLean.SbgLBG.Strafen
