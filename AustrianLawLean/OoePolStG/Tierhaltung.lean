import AustrianLawLean.OoePolStG.Strafrahmen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Polizeistrafgesetz: Halten von Tieren und gefährlichen Tieren (§§ 5, 6, 8, 10 Abs 3 und 4)

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000161, Stand 25. Dezember 2026. § 5 `LOO40017864`, § 6
`LOO12001931`, § 8 `LOO40017865`, § 10 `LOO40017866`. CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 5 Abs 1** (Auszug): „Wer als Halter eines Tieres dieses in einer Weise beaufsichtigt oder verwahrt, daß durch das Tier
  dritte Personen gefährdet oder über das zumutbare Maß hinaus belästigt werden“.
* **§ 5 Abs 3:** „Die Bestimmungen des § 5 Abs. 1 und 2 gelten nicht für die Haltung von Hunden.“
* **§ 6 Abs 1:** „Das Halten von gefährlichen Tieren ist nur auf Grund einer Bewilligung der Gemeinde zulässig. Wer ein
  gefährliches Tier ohne Bewilligung der Gemeinde hält, begeht eine Verwaltungsübertretung.“
* **§ 6 Abs 4** (Auszug): „Die Gemeinde hat die Bewilligung gemäß Abs. 1 zu erteilen, wenn keine Gefährdung des Lebens, der
  Gesundheit und der Sicherheit von Menschen, keine Belästigung von Menschen und keine Gefährdung des Eigentums dritter Personen
  zu besorgen ist sowie eine sachgemäße Verwahrung unter Berücksichtigung des Tierschutzes gewährleistet ist.“
* **§ 8** (Auszug): „Von der Anwendung der §§ 5 und 6 ist das Halten von Tieren ausgenommen: a) im Rahmen von Veranstaltungen,
  die einer Bewilligungspflicht auf Grund des Veranstaltungssicherheitsgesetzes unterliegen; b) zu wissenschaftlichen Zwecken an
  Universitäten und ihren Einrichtungen; c) im Rahmen von Tätigkeiten, die der Gewerbeordnung 1994 unterliegen; d) im Rahmen der
  ortsüblichen land- und forstwirtschaftlichen Produktion.“
* **§ 10 Abs 3** (Auszug): „Wer als Bewilligungsinhaber Auflagen gemäß § 6 Abs. 4 zuwiderhandelt oder den im § 7 Abs. 3
  genannten Organen den Zutritt zu Liegenschaften und Räumen verweigert“.

## Geltungsbeginn

§ 5 und § 8 in der Fassung ab dem 28. Juli 2017 (vorher galt § 5 auch für Hunde und § 8 hatte andere Verweise); die Funktionen
liefern davor `none`. § 6 gilt seit dem 31. August 1979.

## Befunde

* `hund_nie_nach_paragraph5`: Für einen Hund ist § 5 nie verletzt, auch wenn er Menschen gefährdet (für jede Lage seit dem
  28. Juli 2017). Dafür gilt das Oö. Hundehaltegesetz (nicht modelliert).
* `ausnahme_auch_gefaehrlich`: Die Ausnahmen des § 8 gelten auch für gefährliche Tiere: Für das Halten im Rahmen von
  Tätigkeiten, die der Gewerbeordnung unterliegen, braucht es keine Bewilligung nach § 6 (nicht für jedes Tier eines
  Gewerbetreibenden).
* `belaestigung_versagt_bewilligung`: Schon jede zu besorgende Belästigung steht der Bewilligung entgegen; das Gesetz sagt hier
  nicht „über das zumutbare Maß“ (anders § 5 Abs 1 und `StLSG.Tierhaltung`).

## Rechtsprechung

* VwGH 29. 3. 1989, 89/01/0067, zu § 5 Abs 1: »Bei einer Übertretung nach § 5 Abs 1 OÖ PolizeistrafG handelt es sich um ein Erfolgsdelikt.« (ECLI:AT:VWGH:1989:1989010067.X01, zur damaligen Fassung). Gefährdung oder Belästigung müssen also eingetreten sein; so
  sind `gefaehrdetDritte` und `belaestigtUnzumutbar` zu füllen.

## Nicht modelliert

* § 5 Abs 2 (Untersagung oder Anordnungen der Gemeinde) als eigene Entscheidung; § 6 Abs 2 (welche Tierarten die Verordnung der
  Landesregierung nennt), Abs 3 (Antrag).
* § 7 (Sofortmaßnahmen, Zutritt), die Befristung und Auflagen der Bewilligung, das Verschulden.
* § 9 und § 9a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 8, 10 Abs 3 und 4 Oö. PolStG: Tierhaltung, gefährliche Tiere, Ausnahmen | `hund_nie_nach_paragraph5`, `ausnahme_auch_gefaehrlich`

namespace AustrianLawLean.OoePolStG.Tierhaltung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
  AustrianLawLean.OoePolStG.Strafen

/-- § 8: Ausnahmen von §§ 5 und 6. -/
inductive Ausnahme where
  | keine
  | bewilligteVeranstaltung
  | wissenschaftUniversitaet
  | gewerbeordnung
  | ortsueblicheLandUndForstwirtschaft
  deriving DecidableEq, Repr

/-- Die Haltung eines Tieres. -/
structure Haltung where
  hund : Bool
  ausnahme : Ausnahme
  gefaehrdetDritte : Wertung
  belaestigtUnzumutbar : Wertung
  verstoesstGegenVerordnungOderAnordnung : Bool

/-- Fassung ab 28. Juli 2017. -/
def giltAb2017 : Datum := ⟨2017, 7, 28⟩

/-- § 5 Abs 1 mit Abs 3 und § 8: Gefährdung, unzumutbare Belästigung oder Verstoß gegen Verordnung oder Anordnung; nie bei
Hunden und nie in den Ausnahmefällen.

@key 10000161/p5/abs1
@key 10000161/p5/abs3
@key 10000161/p8

@nicht-modelliert 10000161/p5/abs2: Untersagung und Anordnungen der Gemeinde sind nicht gerechnet; ob dagegen verstoßen wurde, ist Eingabe -/
def uebertretung5 (tat : Datum) (h : Haltung) : Option Wertung :=
  if Datum.lt tat giltAb2017 then none
  else some (if h.hund || h.ausnahme != .keine then .nein
    else oder (oder h.gefaehrdetDritte h.belaestigtUnzumutbar) (ofBool h.verstoesstGegenVerordnungOderAnordnung))

theorem hund_nie_nach_paragraph5 (tat : Datum) (h : Haltung) (hd : h.hund = true) (ht : Datum.lt tat giltAb2017 = false) :
    uebertretung5 tat h = some .nein := by simp [uebertretung5, hd, ht]

/-- § 6 Abs 1 mit § 8: Halten eines gefährlichen Tieres ohne Bewilligung; die Ausnahmen des § 8 gelten auch hier.

@key 10000161/p6/abs1
@key 10000161/p8

@nicht-modelliert 10000161/p6/abs2: der Begriff des gefährlichen Tieres (Stand der Wissenschaft, Verordnung der Landesregierung) ist die Eingabe gefaehrlich
@nicht-modelliert 10000161/p6/abs3: Ansuchen und Unterlagen (Verfahren) sind nicht modelliert -/
def uebertretung6 (tat : Datum) (gefaehrlich : Wertung) (ausnahme : Ausnahme) (bewilligt : Bool) : Option Wertung :=
  if Datum.lt tat giltAb2017 then none
  else some (if ausnahme != .keine || bewilligt then .nein else gefaehrlich)

theorem ausnahme_auch_gefaehrlich (tat : Datum) (g : Wertung) (b : Bool) (a : Ausnahme) (ha : a ≠ .keine)
    (ht : Datum.lt tat giltAb2017 = false) : uebertretung6 tat g a b = some .nein := by
  simp [uebertretung6, ht, ha]

/-- § 6 Abs 4: Die Bewilligung ist zu erteilen, wenn nichts davon zu besorgen ist und die Verwahrung gewährleistet ist. Die
ersten drei Merkmale sind „zu besorgen“, das vierte muss gewährleistet sein.

@key 10000161/p6/abs4 -/
def bewilligungZuErteilen (gefaehrdungMenschen belaestigung gefaehrdungEigentum verwahrungGewaehrleistet : Wertung) : Wertung :=
  und (nicht gefaehrdungMenschen) (und (nicht belaestigung) (und (nicht gefaehrdungEigentum) verwahrungGewaehrleistet))

/-- Ist eine Belästigung zu besorgen, gibt es keine Bewilligung, was immer sonst gilt. -/
theorem belaestigung_versagt_bewilligung (g e v : Wertung) : bewilligungZuErteilen g .ja e v = .nein := by
  cases g <;> cases e <;> cases v <;> rfl

/-- Widerruf: „wenn auch nur eine der Voraussetzungen für ihre Erteilung weggefallen ist“.

@key 10000161/p6/abs4 -/
def widerruf (gefaehrdungMenschen belaestigung gefaehrdungEigentum verwahrung : Wertung) : Wertung :=
  nicht (bewilligungZuErteilen gefaehrdungMenschen belaestigung gefaehrdungEigentum verwahrung)

/-- § 10 Abs 3: Auflagen nicht eingehalten oder Zutritt verweigert. -/
def uebertretung103 (auflagenVerletzt zutrittVerweigert bewilligungsinhaber : Bool) : Bool :=
  (bewilligungsinhaber && auflagenVerletzt) || zutrittVerweigert

/-- § 10 Abs 4: Verfall der Tiere nur, wenn sie Gegenstand einer Übertretung nach §§ 5 oder 6 sind, Dritte ernsthaft gefährdet oder unzumutbar belästigt wurden **und** Abhilfe nicht
anders als durch Abnahme erreichbar ist.

@key 10000161/p10/abs4 -/
def tierverfallZulaessig (uebertretung5oder6 ernsthaftGefaehrdetOderUnzumutbarBelaestigt nurDurchAbnahme : Wertung) : Wertung :=
  und uebertretung5oder6 (und ernsthaftGefaehrdetOderUnzumutbarBelaestigt nurDurchAbnahme)

/-- Zu Abs 3: Der Zutritt kann von jedem verweigert werden, die Auflagen nur vom Bewilligungsinhaber verletzt werden
(*Lesart* der Satzstellung: „Wer als Bewilligungsinhaber … zuwiderhandelt oder den … Organen den Zutritt … verweigert“; das
„als Bewilligungsinhaber“ wird auf das Zuwiderhandeln bezogen). -/
example : uebertretung103 true false true = true ∧ uebertretung103 true false false = false ∧
    uebertretung103 false true false = true := by decide

example : uebertretung5 ⟨2026, 1, 2⟩ ⟨false, .keine, .ja, .nein, false⟩ = some .ja ∧
    uebertretung5 ⟨2026, 1, 2⟩ ⟨true, .keine, .ja, .ja, true⟩ = some .nein ∧
    uebertretung5 ⟨2026, 1, 2⟩ ⟨false, .gewerbeordnung, .ja, .ja, true⟩ = some .nein ∧
    uebertretung5 ⟨2017, 7, 27⟩ ⟨false, .keine, .ja, .nein, false⟩ = none ∧
    uebertretung6 ⟨2026, 1, 2⟩ .ja .keine false = some .ja ∧ uebertretung6 ⟨2026, 1, 2⟩ .ja .keine true = some .nein ∧
    bewilligungZuErteilen .nein .nein .nein .ja = .ja ∧ bewilligungZuErteilen .nein .nein .nein .offen = .offen ∧
    widerruf .nein .nein .nein .nein = .ja ∧ tierverfallZulaessig .ja .ja .nein = .nein ∧ tierverfallZulaessig .nein .ja .ja = .nein ∧
    tierverfallZulaessig .ja .ja .ja = .ja := by decide

end AustrianLawLean.OoePolStG.Tierhaltung
