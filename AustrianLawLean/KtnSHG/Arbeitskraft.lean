import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Wertung
/-!
# K-SHG 2021: Von wem der Einsatz der Arbeitskraft nicht verlangt werden darf (§ 10 Abs 5)

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 10
(`LKT40015149`, seit 1. Jänner 2021 unverändert).

Zitate (wörtlich, Auszüge):
* **§ 10 Abs 5 Einleitung:** „Der Einsatz der Arbeitskraft darf nicht verlangt werden von Personen, die“
* **Z 3:** „Betreuungspflichten gegenüber Kindern haben, welche das dritte Lebensjahr noch nicht vollendet haben, und keiner
  Beschäftigung nachgehen können, weil keine geeigneten Betreuungsmöglichkeiten bestehen“
* **Z 4:** „pflegebedürftige Angehörige gemäß § 123 des Allgemeinen Sozialversicherungsgesetzes, welche ein Pflegegeld mindestens der
  Stufe 3, bei nachweislich demenziell erkrankten oder minderjährigen pflegebedürftigen Personen mindestens ein Pflegegeld der
  Stufe 1 beziehen, überwiegend betreuen“
* **Z 6:** „in einer zielstrebig verfolgten Erwerbs- oder Schulausbildung stehen, die bereits vor Vollendung des 18. Lebensjahres
  begonnen wurde oder den erstmaligen Abschluss einer Lehre oder vergleichbaren Ausbildung zum Ziel hat“

## Geltungsbeginn
Die Funktionen mit Stichtag geben vor dem 1. Jänner 2021 `none`.

## Rechtsprechung
Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“): Unter den dort genannten Treffern haben wir keinen zu § 10 gefunden.

## Befunde
* **Z 3 verlangt Alter und fehlende Betreuung zusammen (`kind_braucht_beides`):** Ein Kind unter drei Jahren allein genügt nicht, wenn
  eine geeignete Betreuung besteht.
* **Pflege: Die niedrigere Stufe gilt nur für demenziell Erkrankte und Minderjährige (`pflege_stufen`).**

## Nicht modelliert
* § 10 Abs 1 bis 4 (Bereitschaft, Zumutbarkeit nach dem AlVG, arbeitsqualifizierende Maßnahmen): Wertungen ohne Rechenregel; die
  Folge der Weigerung steht in `KtnSHG.Kuerzung`.
* Wann das Regelpensionsalter nach dem ASVG erreicht ist (Tatsache).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 10 Abs 5 K-SHG 2021 (Ausnahmen vom Einsatz der Arbeitskraft) | `kind_braucht_beides`, `pflege_stufen`
namespace AustrianLawLean.KtnSHG.Arbeitskraft
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen

/-- Die Angaben zu § 10 Abs 5. -/
structure Person where
  /-- Z 1: erwerbsunfähig. -/
  erwerbsunfaehig : Bool
  /-- Z 2: Regelpensionsalter nach dem ASVG erreicht. -/
  regelpensionsalter : Bool
  /-- Z 3: Alter des jüngsten Kindes, für das Betreuungspflichten bestehen, in vollen Monaten; `none`: kein solches Kind. -/
  juengstesKindMonate : Option Nat
  /-- Z 3: keine geeignete Betreuungsmöglichkeit, deshalb keine Beschäftigung möglich. -/
  keineBetreuung : Bool
  /-- Z 4: Pflegegeldstufe der überwiegend betreuten angehörigen Person (§ 123 ASVG); `none`: keine solche Betreuung. -/
  pflegestufe : Option Nat
  /-- Z 4: die betreute Person ist nachweislich demenziell erkrankt oder minderjährig. -/
  demenzOderMinderjaehrig : Bool
  /-- Z 5: Sterbebegleitung oder Begleitung schwersterkrankter Kinder. -/
  sterbebegleitung : Bool
  /-- Z 6: in einer zielstrebig verfolgten Erwerbs- oder Schulausbildung. -/
  zielstrebigeAusbildung : Bool
  /-- Z 6: die Ausbildung wurde vor Vollendung des 18. Lebensjahres begonnen. -/
  vorDem18Begonnen : Bool
  /-- Z 6: die Ausbildung zielt auf den erstmaligen Abschluss einer Lehre oder Vergleichbarem. -/
  erstabschluss : Bool
  /-- Z 7: vergleichbar gewichtige, besonders berücksichtigungswürdige Gründe. -/
  sonstigerGrund : Wertung

/-- § 10 Abs 5 Z 1 bis 7: `ja` = der Einsatz der Arbeitskraft darf nicht verlangt werden. -/
def befreit (stichtag : Datum) (p : Person) : Option Wertung :=
  (fassung stichtag).map (fun _ =>
    oder (ofBool (p.erwerbsunfaehig || p.regelpensionsalter
      || (p.keineBetreuung && p.juengstesKindMonate.any (fun m => decide (m < 36)))
      || p.pflegestufe.any (fun s => decide (3 ≤ s) || (p.demenzOderMinderjaehrig && decide (1 ≤ s)))
      || p.sterbebegleitung
      || (p.zielstrebigeAusbildung && (p.vorDem18Begonnen || p.erstabschluss))))
      p.sonstigerGrund)

/-- Muster: arbeitsfähige Person ohne jeden Grund. -/
def musterArbeitsfaehig : Person :=
  { erwerbsunfaehig := false, regelpensionsalter := false, juengstesKindMonate := none, keineBetreuung := false, pflegestufe := none,
    demenzOderMinderjaehrig := false, sterbebegleitung := false, zielstrebigeAusbildung := false, vorDem18Begonnen := false,
    erstabschluss := false, sonstigerGrund := nein }

/-- Z 3 braucht beides: 35 Monate ohne Betreuung befreit, 36 Monate nicht; mit Betreuung auch ein Säugling nicht. -/
theorem kind_braucht_beides :
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with juengstesKindMonate := some 35, keineBetreuung := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with juengstesKindMonate := some 36, keineBetreuung := true } = some nein ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with juengstesKindMonate := some 2 } = some nein ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with keineBetreuung := true } = some nein := by decide

/-- Z 4: Stufe 3 reicht immer, Stufe 1 und 2 nur bei Demenz oder Minderjährigkeit. -/
theorem pflege_stufen :
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with pflegestufe := some 3 } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with pflegestufe := some 2 } = some nein ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with pflegestufe := some 1, demenzOderMinderjaehrig := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with pflegestufe := some 0, demenzOderMinderjaehrig := true } = some nein := by decide

/-- Z 6: zielstrebig und entweder vor 18 begonnen oder Erstabschluss; sonst zählt die Ausbildung nicht. -/
theorem ausbildung_bedingungen :
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with zielstrebigeAusbildung := true, vorDem18Begonnen := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with zielstrebigeAusbildung := true, erstabschluss := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with zielstrebigeAusbildung := true } = some nein ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with vorDem18Begonnen := true, erstabschluss := true } = some nein := by decide

/-- Z 1, 2, 5 und 7 je für sich; ein offener Grund nach Z 7 lässt die Befreiung offen, ein feststehender nicht. -/
theorem uebrige_gruende :
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with erwerbsunfaehig := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with regelpensionsalter := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with sterbebegleitung := true } = some ja ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with sonstigerGrund := offen } = some offen ∧
    befreit ⟨2026, 1, 1⟩ { musterArbeitsfaehig with erwerbsunfaehig := true, sonstigerGrund := offen } = some ja ∧
    befreit ⟨2020, 12, 31⟩ musterArbeitsfaehig = none := by decide

end AustrianLawLean.KtnSHG.Arbeitskraft
