import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Bienenwirtschaftsgesetz 2019 (TBWG 2019): Wanderung, Pflichten der Bienenhalter, Raubbienen (§ 5, § 6, § 7)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Tiroler Bienenwirtschaftsgesetz 2019
(Gesetzesnummer `20000801`, LGBl. Nr. 1/2020). Dokumentnummern: § 5 `LTI40043519`, § 6 `LTI40043520`, § 7 `LTI40043521`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 5:** „ist jedermann ohne zeitliche Beschränkung gestattet, es sei denn, dass dem veterinärrechtliche oder
  pflanzenschutzrechtliche Vorschriften entgegenstehen“
* **§ 6 Abs 1:** „Der Bienenhalter hat unbeschadet sonstiger veterinärrechtlicher Verpflichtungen jeden Bienenstand an gut
  sichtbarer Stelle in deutlich lesbarer Form dauerhaft mit seinem Namen, seiner Adresse und seiner Telefonnummer zu
  kennzeichnen.“
* **§ 6 Abs 3:** „Der Bienenhalter hat für die Aufstellung und Erhaltung einer geeigneten Bienentränke zu sorgen, es sei denn,
  es steht eine geeignete natürliche Wasserversorgung in der Nähe des Bienenstandes zur Verfügung.“
* **§ 7 Abs 1 Satz 2:** „Raubbienen dürfen jedoch nicht getötet werden.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenzucht‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘; Vwgh, Lvwg, Justiz, Vfgh): zum TBWG 2019
nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘.
Die LVwG-Suche findet LVwG Tirol 9. 12. 2019, 2019/41/2276-4; sie betrifft § 3 Abs 1 des Tiroler Bienenzuchtgesetzes 1980, also altes Recht.

**Annahmen (Lesarten):** (1) Ob veterinär- oder pflanzenschutzrechtliche Vorschriften entgegenstehen, stellt der Aufrufer fest;
das TBWG 2019 selbst nennt in § 5 keine Anzeige bei der Gemeinde, und das Modell verlangt keine (andere Vorschriften bleiben
außer Betracht). (2) Die Kennzeichnung braucht Namen, Adresse und Telefonnummer, alle drei.

## Geltungsbeginn

§§ 5 bis 7 gelten seit 1. Februar 2020. Für frühere Tage ist das Ergebnis `none` (Gesetz LGBl. Nr. 24/1980,
nicht modelliert); § 7 ist eine Verhaltensregel ohne Datum.

## Nicht modelliert

Die Verpflichtungen nach dem Veterinär- und Pflanzenschutzrecht, die Kontrollen der Landwirtschaftskammer (§ 10) und die
Datenverarbeitung (§ 13).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 6, 7 Tir. Bienenwirtschaftsgesetz 2019 | `tirol_pflichten_maengel`, `tirol_raubbienen`

namespace AustrianLawLean.TirBWG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn des TBWG 2019. -/
def geltungsbeginn : Datum := ⟨2020, 2, 1⟩

/-- § 5: Ist die Wanderung gestattet? `entgegenstehend`: veterinär- oder pflanzenschutzrechtliche Vorschriften stehen entgegen;
`gebietsverbot`: Aufstellen oder Wandern ist am Ziel nach § 8 Abs 3 oder § 9a Abs 2 verboten (`TirBWG.Zucht`). -/
def wanderungGestattet (stichtag : Datum) (entgegenstehend gebietsverbot : Bool) : Option Bool :=
  if le geltungsbeginn stichtag then some (!entgegenstehend && !gebietsverbot) else none

/-- Die Lage eines Bienenstandes für die Pflichten des § 6. -/
structure Stand where
  nameVermerkt : Bool
  adresseVermerkt : Bool
  telefonVermerkt : Bool
  /-- „an gut sichtbarer Stelle in deutlich lesbarer Form dauerhaft“. -/
  angabenDauerhaftLesbar : Bool
  beaufsichtigt : Bool
  traenke : Bool
  natuerlichesWasser : Bool
  befoerderungBienendicht : Bool

/-- Die Pflichten des § 6. -/
inductive Mangel where
  | kennzeichnung
  | aufsicht
  | traenke
  | befoerderung
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 4: die verletzten Pflichten. -/
def maengel (stichtag : Datum) (s : Stand) : Option (List Mangel) :=
  if le geltungsbeginn stichtag then some (
  (if s.nameVermerkt && s.adresseVermerkt && s.telefonVermerkt && s.angabenDauerhaftLesbar then [] else [.kennzeichnung])
    ++ (if s.beaufsichtigt then [] else [.aufsicht])
    ++ (if s.traenke || s.natuerlichesWasser then [] else [.traenke])
    ++ (if s.befoerderungBienendicht then [] else [.befoerderung]))
  else none

/-- § 7: Verhalten zu Raubbienen. -/
inductive Massnahme where
  | fortsetzungVerhindern
  | toeten
  | honigAussenVerfuettern
  | unbesiedeltOffenLassen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 3: Ist das Verhalten zulässig oder geboten? -/
def zulaessig : Massnahme → Bool
  | .fortsetzungVerhindern => true
  | .toeten => false
  | .honigAussenVerfuettern => false
  | .unbesiedeltOffenLassen => false

/-- Musterfall: alles erfüllt. -/
def musterStand : Stand := ⟨true, true, true, true, true, true, false, true⟩

/-- § 6: Ohne Telefonnummer ist die Kennzeichnung unvollständig; die natürliche Wasserversorgung ersetzt die Tränke. -/
theorem tirol_pflichten_maengel :
    maengel ⟨2027, 1, 1⟩ musterStand = some [] ∧
    maengel ⟨2027, 1, 1⟩ { musterStand with telefonVermerkt := false } = some [.kennzeichnung] ∧
    maengel ⟨2027, 1, 1⟩ { musterStand with angabenDauerhaftLesbar := false } = some [.kennzeichnung] ∧
    maengel ⟨2027, 1, 1⟩ { musterStand with traenke := false, natuerlichesWasser := true } = some [] ∧
    maengel ⟨2027, 1, 1⟩ { musterStand with traenke := false } = some [.traenke] ∧
    maengel ⟨2027, 1, 1⟩ { musterStand with beaufsichtigt := false, befoerderungBienendicht := false } =
      some [.aufsicht, .befoerderung] ∧
    maengel ⟨2020, 1, 31⟩ musterStand = none := by decide

/-- § 7: Raubbienen dürfen nicht getötet werden, auch wenn ihre Räuberei zu verhindern ist; § 5 gilt ohne entgegenstehendes
Veterinär- oder Pflanzenschutzrecht. -/
theorem tirol_raubbienen :
    zulaessig .fortsetzungVerhindern = true ∧ zulaessig .toeten = false ∧ zulaessig .honigAussenVerfuettern = false ∧
    zulaessig .unbesiedeltOffenLassen = false ∧ wanderungGestattet ⟨2027, 1, 1⟩ false false = some true ∧
    wanderungGestattet ⟨2027, 1, 1⟩ true false = some false ∧ wanderungGestattet ⟨2027, 1, 1⟩ false true = some false ∧
    wanderungGestattet ⟨2019, 1, 1⟩ false false = none := by decide

end AustrianLawLean.TirBWG.Wanderung
