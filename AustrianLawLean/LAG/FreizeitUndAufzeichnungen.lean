import AustrianLawLean.LAG.Ruhezeit
import AustrianLawLean.LAG.Ueberstundenentgelt

/-!
# Landarbeitsgesetz 2021: Ausnahmen von der Ruhe, Ausgleichsruhe und Arbeitszeitaufzeichnungen (§§ 163 bis 168 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 163 (`NOR40232782`), § 164 (`NOR40232783`), § 165 (`NOR40232784`), § 166 (`NOR40232785`), § 167 (`NOR40232786`), § 168 (`NOR40232787`).

Die Grundregeln der §§ 161 bis 163 und 166 stehen in `LAG.Ruhezeit` und `LAG.Ueberstundenentgelt`.

Zitate:
* **§ 164 Abs 1 Z 1 LAG:** „Viehpflege, Melkung und unaufschiebbare Arbeiten im Haushalt, wobei ein Sonn- oder gesetzlicher Feiertag im Monat arbeitsfrei zu sein hat;“
* **§ 165 Abs 5 LAG:** „Wird die Ausgleichsruhe nicht zu dem nach Abs. 2 festgelegten Zeitpunkt gewährt, ist die nach Abs. 1 ausgleichsruhepflichtige Zeit mit einem Zuschlag von 100% abzugelten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt.

## Annahmen und Lesarten

1. § 165 Abs 5: Die ausgleichsruhepflichtige Zeit wird mit dem Stundenlohn zuzüglich eines Zuschlags von 100 % abgegolten (insgesamt das Doppelte). Ob daneben bereits Bezahltes anzurechnen ist, sagt der Wortlaut nicht.
2. § 163 Abs 3 und 6: „gleichwertige Ruhezeiten“ oder, nur wenn diese aus objektiven Gründen nicht möglich sind, „einen angemessenen Schutz“.

## Nicht modelliert

* `@nicht-modelliert 20011524/p163/abs4: Der Schichtplan darf die Ruhezeit abweichend regeln; Grenzen stehen in Abs 5.`
* `@nicht-modelliert 20011524/p165/abs6: Das fiktive Entgelt der Ausgleichsruhe ist bei Überstundenzuschlag, Krankheit und einmaligen Bezügen mitzurechnen; die Berechnung selbst steht dort nicht.`
* `@nicht-modelliert 20011524/p164/abs4: Auftrag an den Kollektivvertrag zum Inhalt.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 163 bis 168 LAG (Arbeiten in der Ruhezeit, Ausgleichsruhe, Aufzeichnungen) | `lag_ernteruhe_grenzen`, `lag_ausgleichsruhe_grenzen`, `lag_aufzeichnung_grenzen`

namespace AustrianLawLean.LAG.FreizeitUndAufzeichnungen

/-- § 163 Abs 3: Darf die wöchentliche Ruhezeit auf der Alm kürzer sein oder ausfallen? Mit Kollektivvertrag und objektiven Gründen, wenn gleichwertige Ruhe oder, wo diese unmöglich ist, angemessener Schutz geboten wird.
    @key 20011524/p163/abs3 -/
def lag_almRuheAbweichung (kv objektiveGruende gleichwertigeRuhe gleichwertigUnmoeglich angemessenerSchutz : Bool) : Bool :=
  kv && objektiveGruende && (gleichwertigeRuhe || (gleichwertigUnmoeglich && angemessenerSchutz))

/-- § 163 Abs 5: Darf die Ruhe im Schichtplan auf `ruheStunden` gekürzt werden? Nicht unter 24; der Durchschnitt über vier Wochen muss 36 sein, gerechnet nur mit Ruhezeiten von mindestens 24 Stunden.
    @key 20011524/p163/abs5/satz1, 20011524/p163/abs5/satz2, 20011524/p163/abs5/satz3 -/
def lag_schichtRuheGekuerztOk (ruhezeiten : List Nat) : Bool :=
  AustrianLawLean.LAG.Ruhezeit.schichtRuheOk ruhezeiten

/-- § 163 Abs 6: Reduktion auf 24 Stunden bei der Ernteübernahme: höchstens sechs Wochen im Kalenderjahr, höchstens drei in Folge, mit Ausgleich oder Schutz.
    @key 20011524/p163/abs6 -/
def lag_ernteRuheReduktion (kv verantwortlicheFunktion : Bool) (wocheImJahr inFolge ruheStunden : Nat) (gleichwertigeRuhe schutzBeiUnmoeglichkeit : Bool) : Bool :=
  kv && verantwortlicheFunktion && decide (wocheImJahr ≤ 6) && decide (inFolge ≤ 3) && decide (24 ≤ ruheStunden) &&
    (gleichwertigeRuhe || schutzBeiUnmoeglichkeit)

/-- § 163 Abs 9: Ist eine Karfreitagsregel einer Norm kollektiver Rechtsgestaltung unwirksam, die nur für Angehörige dieser Kirchen gilt?
    @key 20011524/p163/abs9 -/
def lag_karfreitagSonderregelUnwirksam (nurFuerEvangelischAltkatholischMethodistisch karfreitag : Bool) : Bool :=
  nurFuerEvangelischAltkatholischMethodistisch && karfreitag

/-- Die Art der Arbeit in der Wochenend- oder Feiertagsruhe. -/
inductive Arbeit
  | viehpflegeMelkenHaushalt
  | almOderBuschenschank
  | freizeitUndFremdenverkehr
  | ernteOderElementarereignis
  | kvAusnahme
  | nach163Abs3Bis6
  | gewoehnlich
  deriving DecidableEq, Repr

/-- § 163 Abs 1 Satz 3 und § 164 Abs 1 bis 3: Darf in der Wochenend- oder Feiertagsruhe gearbeitet werden? Bei der Viehpflege muss ein Sonn- oder Feiertag im Monat arbeitsfrei sein; die Kollektivvertragsausnahme braucht Nachteil und Beschäftigungssicherung. `nach163Abs3Bis6` steht für Arbeit, die eine Regelung nach § 163 Abs 3 bis 6 zulässt (Alm, Schichtplan, Ernteübernahme); deren Voraussetzungen prüfen `lag_almRuheAbweichung`, `lag_schichtRuheGekuerztOk` und `lag_ernteRuheReduktion`.
    @key 20011524/p163/abs1/satz3, 20011524/p164/abs1/satz1, 20011524/p164/abs1/z1, 20011524/p164/abs1/z2, 20011524/p164/abs1/z3, 20011524/p164/abs2, 20011524/p164/abs3 -/
def lag_ruheArbeitZulaessig (a : Arbeit) (freierSonntagImMonat kvAusnahmeNoetig : Bool) : Bool :=
  match a with
  | .viehpflegeMelkenHaushalt => freierSonntagImMonat
  | .almOderBuschenschank | .freizeitUndFremdenverkehr | .ernteOderElementarereignis | .nach163Abs3Bis6 => true
  | .kvAusnahme => kvAusnahmeNoetig
  | .gewoehnlich => false

/-- § 164 Abs 5: Muss die Zeit für religiöse Pflichten an Sonn- und Feiertagen freigegeben werden?
    @key 20011524/p164/abs5 -/
def lag_religioesePflichtFreigeben (sonnOderFeiertag erforderlich : Bool) : Bool := sonnOderFeiertag && erforderlich

/-- § 165 Abs 1: Ausmaß der Ausgleichsruhe: die in der wöchentlichen Ruhe geleisteten Stunden innerhalb von 36 Stunden vor Arbeitsbeginn der nächsten Woche.
    @key 20011524/p165/abs1/satz1, 20011524/p165/abs1/satz2 -/
def lag_ausgleichsruheStunden (geleistetInRuhe davonInDen36StundenVorBeginn : Nat) : Nat :=
  min geleistetInRuhe davonInDen36StundenVorBeginn

/-- § 165 Abs 2: Muss die Ausgleichsruhe unmittelbar vor der nächsten wöchentlichen Ruhezeit liegen? Nicht, wenn vor Antritt der Arbeit anderes vereinbart wurde.
    @key 20011524/p165/abs2 -/
def lag_ausgleichsruheVorRuhezeit (andersVorherVereinbart : Bool) : Bool := !andersVorherVereinbart

/-- § 165 Abs 3 und 4: Darf während der Ausgleichsruhe gearbeitet werden? In der ersten nur nach § 164 Abs 2 (Ernte, Elementarereignis, unaufschiebbar); in der nachgeholten nur bei unmittelbarer Gefahr für Leben oder Gesundheit oder bei Notstand.
    @key 20011524/p165/abs3/satz1, 20011524/p165/abs3/satz2, 20011524/p165/abs4/satz1 -/
def lag_arbeitInAusgleichsruheZulaessig (nachgeholt : Bool) (a : Arbeit) (gefahrOderNotstand : Bool) : Bool :=
  if nachgeholt then gefahrOderNotstand else a == .ernteOderElementarereignis

/-- § 165 Abs 4 Satz 2: Nach der Beschäftigung in der nachgeholten Ruhe gebührt keine weitere Ausgleichsruhe.
    @key 20011524/p165/abs4/satz2 -/
def lag_weitereAusgleichsruhe (beschaeftigtInNachgeholter : Bool) : Nat → Nat :=
  fun stunden => if beschaeftigtInNachgeholter then 0 else stunden

/-- § 165 Abs 5: Abgeltung der nicht zeitgerecht gewährten Ausgleichsruhe: Stundenlohn mit 100 % Zuschlag.
    @key 20011524/p165/abs5 -/
def lag_ausgleichsruheAbgeltungCent (stundenlohnCent stunden : Nat) (zeitgerechtGewaehrt : Bool) : Nat :=
  if zeitgerechtGewaehrt then 0 else AustrianLawLean.LAG.Ueberstundenentgelt.mindestentgeltCent stundenlohnCent stunden 100

/-- § 166 Abs 3: Grundlohn der Überstunden eines Lehrlings ab 18: der niedrigste im Betrieb vereinbarte Facharbeiterlohn.
    @key 20011524/p166/abs3 -/
def lag_lehrlingGrundlohnCent (alter lehrlingsEinkommenCent facharbeiterLohnCent : Nat) : Nat :=
  if 18 ≤ alter then facharbeiterLohnCent else lehrlingsEinkommenCent

/-- § 166 Abs 6: Bei mehrschichtiger Arbeitsweise darf der Kollektivvertrag abweichen.
    @key 20011524/p166/abs6 -/
def lag_schichtEntgeltAbweichungZulaessig (mehrschichtig kv : Bool) : Bool := mehrschichtig && kv

/-- § 167: Freigabe ohne Entlohnung für unaufschiebbare Arbeit in der eigenen Wirtschaft, im Einvernehmen. Ohne Einvernehmen sagt die Bestimmung nichts.
    @key 20011524/p167/t1/satz1, 20011524/p167/t1/satz2 -/
def lag_eigeneWirtschaftFreizeit (unaufschiebbar einvernehmen : Bool) : Bool := unaufschiebbar && einvernehmen

/-- Wer aufzeichnungspflichtig ist bzw. für wen Aufzeichnungen zu führen sind. -/
inductive Personenkreis
  | gewoehnlich
  | lageSelbstBestimmt
  | heimarbeitstag
  | leitungsfunktion
  | betriebsleitungAngestellt
  | selbstaendigeEntscheidungNichtMessbar
  deriving DecidableEq, Repr

/-- Der Umfang der Aufzeichnungen. -/
inductive Aufzeichnung
  | vollstaendig
  | nurDauerDerTagesarbeitszeit
  | keine
  deriving DecidableEq, Repr

/-- § 168 Abs 1, 5 bis 7: Welche Aufzeichnungen sind zu führen? Die Ausnahme für selbständige Entscheidungsbefugnis (Abs 7) gilt nur, wenn der Kollektivvertrag den Personenkreis festlegt (`imKollektivvertragFestgelegt`); sonst ist offen, was gilt (`none`).
    @key 20011524/p168/abs1/satz1, 20011524/p168/abs1/z1, 20011524/p168/abs1/z2, 20011524/p168/abs5/satz1, 20011524/p168/abs5/z1, 20011524/p168/abs5/z2, 20011524/p168/abs5/z3, 20011524/p168/abs5/s1, 20011524/p168/abs6, 20011524/p168/abs7/satz1, 20011524/p168/abs7/satz2 -/
def lag_aufzeichnungUmfang (imKollektivvertragFestgelegt : Bool) : Personenkreis → Option Aufzeichnung
  | .gewoehnlich => some .vollstaendig
  | .lageSelbstBestimmt | .heimarbeitstag | .leitungsfunktion => some .nurDauerDerTagesarbeitszeit
  | .betriebsleitungAngestellt => some .keine
  | .selbstaendigeEntscheidungNichtMessbar => if imKollektivvertragFestgelegt then some .keine else none

/-- § 168 Abs 2: Bei Gleitzeit mit Selbstaufzeichnung: anleiten, aushändigen lassen und kontrollieren; führt der Arbeitgeber per Zeiterfassung, dann auf Verlangen eine Abschrift, sonst Einsicht.
    @key 20011524/p168/abs2/satz1, 20011524/p168/abs2/satz2, 20011524/p168/abs2/satz3 -/
def lag_gleitzeitAufzeichnungPflichtenErfuellt (selbstaufzeichnung angeleitet ausgehaendigtUndKontrolliert abschriftVerlangt abschrift einsicht : Bool) : Bool :=
  if selbstaufzeichnung then angeleitet && ausgehaendigtUndKontrolliert
  else if abschriftVerlangt then abschrift else einsicht

/-- § 168 Abs 3 und 4: Ist die Pflicht anders erfüllt? Durch andere Aufzeichnungen oder, im Betrieb mit dauernd weniger als fünf Arbeitnehmern, durch die Kollektivvertragsregel.
    @key 20011524/p168/abs3, 20011524/p168/abs4 -/
def lag_aufzeichnungAndersErfuellt (ausAnderenAufzeichnungen : Bool) (beschaeftigte : Nat) (kvRegelErfuellt : Bool) : Bool :=
  ausAnderenAufzeichnungen || (decide (beschaeftigte < 5) && kvRegelErfuellt)

/-- § 168 Abs 8: Werden Verfallsfristen gehemmt? Wenn Aufzeichnungen fehlen und die Feststellung der Arbeitszeit dadurch unzumutbar ist.
    @key 20011524/p168/abs8 -/
def lag_verfallGehemmt (aufzeichnungFehlt feststellungUnzumutbar : Bool) : Bool := aufzeichnungFehlt && feststellungUnzumutbar

/-- **Ernte und Alm:** höchstens sechs Wochen, höchstens drei in Folge, nie unter 24 Stunden. -/
theorem lag_ernteruhe_grenzen :
    lag_ernteRuheReduktion true true 6 3 24 true false = true ∧ lag_ernteRuheReduktion true true 7 1 24 true false = false ∧
      lag_ernteRuheReduktion true true 4 4 24 true false = false ∧ lag_ernteRuheReduktion true true 1 1 23 true false = false ∧
      lag_ernteRuheReduktion true true 1 1 24 false true = true ∧ lag_ernteRuheReduktion true true 1 1 24 false false = false ∧
      lag_ernteRuheReduktion false true 1 1 24 true true = false ∧ lag_ernteRuheReduktion true false 1 1 24 true true = false ∧
      lag_almRuheAbweichung true true true false false = true ∧ lag_almRuheAbweichung true true false true true = true ∧
      lag_almRuheAbweichung true true false false true = false ∧ lag_almRuheAbweichung false true true true true = false := by decide

/-- **Ausgleichsruhe und Ruhearbeit:** höchstens die Stunden innerhalb der letzten 36; in der nachgeholten Ruhe nur noch bei Gefahr oder Notstand. -/
theorem lag_ausgleichsruhe_grenzen :
    lag_ausgleichsruheStunden 10 6 = 6 ∧ lag_ausgleichsruheAbgeltungCent 1500 6 false = 18000 ∧
      lag_ausgleichsruheAbgeltungCent 1500 6 true = 0 ∧ lag_arbeitInAusgleichsruheZulaessig false .ernteOderElementarereignis false = true ∧
      lag_arbeitInAusgleichsruheZulaessig false .viehpflegeMelkenHaushalt true = false ∧
      lag_arbeitInAusgleichsruheZulaessig true .ernteOderElementarereignis false = false ∧
      lag_arbeitInAusgleichsruheZulaessig true .gewoehnlich true = true ∧ lag_weitereAusgleichsruhe true 5 = 0 ∧
      lag_ruheArbeitZulaessig .viehpflegeMelkenHaushalt false true = false ∧
      lag_ruheArbeitZulaessig .gewoehnlich true true = false ∧ lag_ruheArbeitZulaessig .kvAusnahme true false = false ∧
      lag_ausgleichsruheVorRuhezeit true = false ∧ lag_lehrlingGrundlohnCent 18 500 1400 = 1400 ∧
      lag_lehrlingGrundlohnCent 17 500 1400 = 500 := by decide

/-- **Aufzeichnungen:** Umfang je Personenkreis, abweichende Kollektivvertragsregel nur unter fünf Beschäftigten, Hemmung des Verfalls. -/
theorem lag_aufzeichnung_grenzen :
    lag_aufzeichnungUmfang false .gewoehnlich = some .vollstaendig ∧ lag_aufzeichnungUmfang false .heimarbeitstag = some .nurDauerDerTagesarbeitszeit ∧
      lag_aufzeichnungUmfang false .betriebsleitungAngestellt = some .keine ∧
      lag_aufzeichnungUmfang true .selbstaendigeEntscheidungNichtMessbar = some .keine ∧
      lag_aufzeichnungUmfang false .selbstaendigeEntscheidungNichtMessbar = none ∧ lag_aufzeichnungAndersErfuellt false 4 true = true ∧
      lag_aufzeichnungAndersErfuellt false 5 true = false ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt true true false true true true = false ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt false false false false false true = true ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt false false false true false true = false ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt false false false true true false = true ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt false true true false true false = false ∧
      lag_verfallGehemmt true false = false ∧ lag_verfallGehemmt true true = true ∧
      lag_karfreitagSonderregelUnwirksam true true = true ∧ lag_karfreitagSonderregelUnwirksam false true = false ∧
      lag_religioesePflichtFreigeben true false = false ∧ lag_schichtEntgeltAbweichungZulaessig true false = false ∧
      lag_eigeneWirtschaftFreizeit true false = false := by decide

/-- Die ohne weitere Bedingung erlaubten Arbeiten in der Ruhezeit und die Bedingungen der übrigen Regeln. -/
theorem lag_freizeit_faelle :
    lag_ruheArbeitZulaessig .almOderBuschenschank false false = true ∧
      lag_ruheArbeitZulaessig .freizeitUndFremdenverkehr false false = true ∧
      lag_ruheArbeitZulaessig .ernteOderElementarereignis false false = true ∧
      lag_ruheArbeitZulaessig .nach163Abs3Bis6 false false = true ∧
      lag_religioesePflichtFreigeben true true = true ∧ lag_religioesePflichtFreigeben false true = false ∧
      lag_schichtEntgeltAbweichungZulaessig true true = true ∧ lag_schichtEntgeltAbweichungZulaessig false true = false ∧
      lag_eigeneWirtschaftFreizeit true true = true ∧ lag_eigeneWirtschaftFreizeit false true = false ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt true true true false false false = true ∧
      lag_gleitzeitAufzeichnungPflichtenErfuellt true false true false false false = false := by decide

end AustrianLawLean.LAG.FreizeitUndAufzeichnungen
