import AustrianLawLean.Grundlagen.Datum

/-!
# Ab wann die heutige Fassung gilt (§§ 8 bis 60 KOVG 1957, Ausbildung, Heilfürsorge, Hilfsmittel)

Fassung: RIS, abgerufen am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer `10008166`. Die Regeln in `KOVG/Rehabilitation.lean`, `KOVG/Heilfuersorge.lean`, `KOVG/Krankengeld.lean`,
`KOVG/Ruhen.lean` und `KOVG/Orthopaedie.lean` bilden die heutigen Fassungen ab. `gilt` gibt ein Ergebnis dieser Regeln nur
für Stichtage, ab denen die jeweilige Fassung galt; davor `none`.

## Geltungsbeginn

Heutige Fassung je Paragraph: § 8 (`NOR12113128`) seit 1. 1. 1998; § 21 (`NOR40035571`) seit 1. 1. 2003; § 22 (`NOR40210393`)
seit 1. 1. 2020; § 22a (`NOR40019701`) und § 22b (`NOR40019702`) seit 1. 1. 2002; § 23 (`NOR12113132`) seit 1. 1. 1998;
§ 24 (`NOR40019703`) seit 1. 1. 2002; § 26 (`NOR40210394`) und § 28 (`NOR40210395`) seit 1. 1. 2020; § 27 (`NOR40035572`),
§ 29 (`NOR40035573`) und § 31 (`NOR40035575`) seit 1. 1. 2003; § 32 (`NOR12105996`) seit 1. 3. 1992; § 49 (`NOR12094340`)
und § 60 (`NOR12094354`) seit 1. 7. 1980.

Frühere Fassungen sind nicht modelliert. Die Zuschüsse der §§ 22a und 22b standen vor 2002 in Schilling; § 26 Abs 2 und § 28
Abs 2 nannten vor 2020 die Gebietskrankenkasse.

## Nicht modelliert

* Die früheren Fassungen und die Übergangsbestimmungen dazu (§ 115 und die in den Anmerkungen des RIS genannten Artikel der
  Novellen BGBl. Nr. 94/1975, 614/1977 und 285/1990).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KOVG, Geltungsbeginn der heutigen Fassungen | `kovg_vor_der_fassung`
namespace AustrianLawLean.KOVG.Fassungen

open AustrianLawLean.Grundlagen

/-- Die Paragraphen, deren heutige Fassung die Module abbilden. -/
inductive Par where
  | p8 | p21 | p22 | p22a | p22b | p23 | p24 | p26 | p27 | p28 | p29 | p31 | p32 | p49 | p60
  deriving DecidableEq, Repr

/-- Der erste Tag der heutigen Fassung. -/
def seit : Par → Datum
  | .p8 => ⟨1998, 1, 1⟩
  | .p21 => ⟨2003, 1, 1⟩
  | .p22 => ⟨2020, 1, 1⟩
  | .p22a => ⟨2002, 1, 1⟩
  | .p22b => ⟨2002, 1, 1⟩
  | .p23 => ⟨1998, 1, 1⟩
  | .p24 => ⟨2002, 1, 1⟩
  | .p26 => ⟨2020, 1, 1⟩
  | .p27 => ⟨2003, 1, 1⟩
  | .p28 => ⟨2020, 1, 1⟩
  | .p29 => ⟨2003, 1, 1⟩
  | .p31 => ⟨2003, 1, 1⟩
  | .p32 => ⟨1992, 3, 1⟩
  | .p49 => ⟨1980, 7, 1⟩
  | .p60 => ⟨1980, 7, 1⟩

/-- Ein Ergebnis der heutigen Fassung zum Stichtag: `none` vor ihrem ersten Tag. -/
def gilt {α : Type} (p : Par) (stichtag : Datum) (ergebnis : α) : Option α :=
  if Datum.lt stichtag (seit p) then none else some ergebnis

/-- Vor dem ersten Tag der Fassung gibt es keine Antwort, gleich welches Ergebnis die heutige Regel hätte. -/
theorem kovg_vor_der_fassung {α : Type} (p : Par) (t : Datum) (e : α) (h : Datum.lt t (seit p) = true) :
    gilt p t e = none := by
  simp [gilt, h]

example : gilt .p22b ⟨2001, 12, 31⟩ (50871 : Nat) = none := kovg_vor_der_fassung _ _ _ (by decide)

/-- Die Ränder: der Vortag und der erste Tag. -/
theorem kovg_fassung_raender :
    gilt .p29 ⟨2002, 12, 31⟩ true = none ∧ gilt .p29 ⟨2003, 1, 1⟩ true = some true ∧
    gilt .p28 ⟨2019, 12, 31⟩ true = none ∧ gilt .p32 ⟨1992, 3, 1⟩ true = some true := by decide

end AustrianLawLean.KOVG.Fassungen
