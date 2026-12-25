import AustrianLawLean.BgldLBG.Grab

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Verwaltungsstrafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, LGBl.Nr. 76/2018, Gesetzesnummer 20001189, Fassung
vom 25. Dezember 2026, CC BY 4.0. **§ 41** (`LBG40020424`, in Kraft seit 1. Jänner 2019).

**§ 41 Abs 1:** „Wer den Bestimmungen dieses Gesetzes oder den auf Grund desselben erlassenen Verordnungen zuwiderhandelt,
ferner wer die bei einer Bestattungsanlage gebotene Pietät und Würde verletzt, begeht eine Verwaltungsübertretung und wird,
sofern nicht ein von einem ordentlichen Gericht zu ahndender Tatbestand vorliegt, von der Bezirksverwaltungsbehörde mit einer
Geldstrafe bis zu 1 000 Euro oder mit Ersatzfreiheitsstrafe bis zu 14 Tagen bestraft.“ Abs 2: „Der Versuch ist strafbar.“

## Geltungsbeginn

In Kraft seit 1. Jänner 2019. `strafbarkeit` nimmt den Tag der Tat und sagt für frühere Taten nichts (`none`): Für sie gilt
nach § 1 Abs 2 VStG grundsätzlich das damalige Recht, das nicht modelliert ist.

## Lesarten

* „Zuwiderhandelt“ und die Pietätsverletzung sind Eingaben; ob ein Verhalten den Tatbestand erfüllt, ist nicht modelliert.
* Der Höchstbetrag ist der Strafrahmen, nicht die verhängte Strafe; die Strafbemessung (§ 19 VStG), die Verjährung (§ 31
  VStG) und Ausnahmen wie § 33a VStG sind nicht modelliert.

## Nicht modelliert

* § 41 Abs 3 (Herstellung des gesetzmäßigen Zustands), Verfall, Verjährung, Strafbemessung.
-/

-- Modultabelle: § 41 BgldLBG (Burgenland), Verwaltungsstrafen | `gericht_geht_vor`, `versuch_strafbar`

namespace AustrianLawLean.BgldLBG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldLBG.Grab (abInKraft inKraft)

/-- Wie eine Tat nach den Strafbestimmungen der Bestattungsgesetze steht (auch von den anderen Ländern verwendet). -/
inductive Strafbarkeit where
  /-- Verwaltungsübertretung mit dem Höchstbetrag der Geldstrafe in Cent. -/
  | uebertretung (hoechstCent : Nat)
  /-- Ein Gericht oder eine strengere Norm geht vor: nicht nach diesem Gesetz als Verwaltungsübertretung. -/
  | verdraengt
  /-- Die Bestimmung erfasst die Tat nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Tat. -/
structure Tat where
  zuwiderhandlung : Bool
  pietaetVerletzt : Bool
  /-- Nur versucht. -/
  versuch : Bool
  /-- Der Sachverhalt ist auch von einem ordentlichen Gericht zu ahnden. -/
  gerichtlich : Bool

/-- § 41 Abs 1 und 2 BgldLBG: Höchststrafe 1 000 Euro. Der Versuch ist strafbar und ändert daher nichts. -/
def strafbarkeit (tattag : Datum) (t : Tat) : Option Strafbarkeit :=
  abInKraft tattag <|
    if !(t.zuwiderhandlung || t.pietaetVerletzt) then .nichtErfasst
    else if t.gerichtlich then .verdraengt
    else .uebertretung 100000

/-- § 41 Abs 1: Ersatzfreiheitsstrafe höchstens 14 Tage. -/
def ersatzfreiheitsstrafeZulaessig (tattag : Datum) (tage : Nat) : Option Bool :=
  abInKraft tattag (decide (tage ≤ 14))

/-- Ein von einem Gericht zu ahndender Sachverhalt ist nie eine Verwaltungsübertretung nach § 41. -/
theorem gericht_geht_vor (d : Datum) (t : Tat) (h : t.gerichtlich = true) (n : Nat) :
    strafbarkeit d t ≠ some (.uebertretung n) := by
  unfold strafbarkeit abInKraft
  cases t.zuwiderhandlung <;> cases t.pietaetVerletzt <;> simp [h] <;> split <;> simp

/-- Anwendung: eine Störung der Totenruhe, die auch vor Gericht gehört. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨true, true, false, true⟩ ≠ some (.uebertretung 100000) :=
  gericht_geht_vor _ _ rfl _

/-- Der Versuch wird wie die Vollendung behandelt (§ 41 Abs 2). -/
theorem versuch_strafbar (d : Datum) (t : Tat) :
    strafbarkeit d { t with versuch := true } = strafbarkeit d { t with versuch := false } := rfl

/-- Anwendung: Pietätsverletzung allein reicht; ohne beides nicht; vor 2019 keine Antwort; 14 Tage ja, 15 nein. -/
theorem straf_faelle :
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, true, false, false⟩ = some (.uebertretung 100000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, true, false⟩ = some (.uebertretung 100000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩ = some .nichtErfasst ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, true⟩ = some .verdraengt ∧
    strafbarkeit ⟨2018, 12, 31⟩ ⟨true, false, false, false⟩ = none ∧
    ersatzfreiheitsstrafeZulaessig ⟨2026, 1, 1⟩ 14 = some true ∧
    ersatzfreiheitsstrafeZulaessig ⟨2026, 1, 1⟩ 15 = some false := by decide

end AustrianLawLean.BgldLBG.Strafen
