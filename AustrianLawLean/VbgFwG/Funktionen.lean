import AustrianLawLean.VbgFwG.Mitglieder
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Feuerpolizeiordnung: Übungen ohne Ortsfeuerwehr, Einsatzleitung, Betriebsfeuerwehr

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Feuerpolizeiordnung Vorarlberg (Gesetzesnummer 20000264), abgerufen am 28. Dezember 2026. Dokumente: § 15
`LVB40003639`, § 24 `LVB40003640`, § 36 `LVB40003646`, § 38 `LVB40003648`, § 41 `LVB40003621`.

## Geltungsbeginn

§ 15 und §§ 36 und 38 in den Fassungen seit 1. Jänner 2014, § 24 seit 1. Jänner 1980, § 41 seit der Kundmachung am
9. April 1949. Für frühere Tage geben die Funktionen `none`; die früheren Fassungen sind nicht gelesen.

**§ 15 Abs 2 Satz 1 Feuerpolizeiordnung (Auszug):** „… ihren Fähigkeiten entsprechend mit feuerpolizeilichen Aufgaben zu
betrauen und in der Durchführung dieser Aufgaben sowie im Gebrauch der vorhandenen Feuerlöscheinrichtungen jährlich
wenigstens viermal einzuüben.“
**§ 24 Abs 1 Feuerpolizeiordnung (Auszug):** „… bis zu seinem Eintreffen am Brandplatz dem Kommandanten der zuerst dort
angelangten Feuerwehr und bis zum Eintreffen einer Feuerwehr dem Bürgermeister …“
**§ 36 Abs 5 Satz 1 Feuerpolizeiordnung:** „Angehörige einer Betriebsfeuerwehr sind in die Ortsfeuerwehr nicht
einzureihen, desgleichen nicht Personen, die ständig außerhalb der Gemeinde beruflich beschäftigt sind.“
**§ 38 Abs 3 Feuerpolizeiordnung (Auszug):** „Auch ohne im Sinne des Abs. 2 verpflichtet zu sein, kann ein Betrieb eine
Betriebsfeuerwehr … aufstellen, wenn er hiezu die Genehmigung der Bezirksverwaltungsbehörde erhält und den in dieser
Genehmigung festgesetzten Bedingungen entspricht.“
**§ 41 Abs 4 Feuerpolizeiordnung:** „Angehörige der Ortsfeuerwehr sind jedoch in die Betriebsfeuerwehr nicht
einzureihen.“

## Lesarten

* **Einsatzleitung:** Die Reihenfolge gilt „unbeschadet einer Sonderregelung gemäß § 34 Abs. 2“; die Sonderregelung ist
  Eingabe. ‚Bürgermeister‘ steht auch für das vertretende Gemeinderatsmitglied.
* **Einreihungsverbote:** Die Funktionen sagen nur, ob eines der beiden Verbote greift; `false` sagt nichts über die
  übrigen Voraussetzungen.

## Nicht modelliert

* § 24 Abs 1 Satz 1 und Abs 3 bis 6 (Einheitlichkeit, Befugnisse, Zustimmung zu Eingriffen).
* § 36 Abs 3 Reihenfolge der Heranziehung (jüngere vor älteren, je Haushalt), § 38 Abs 1 und 2 (Bescheidpflicht),
  § 41 Abs 1 bis 3.

## Rechtsprechung

Abfragen im RIS am 25. und 28. Dezember 2026 (siehe `VbgFwG.Mitglieder`); keine Entscheidung zu den hier modellierten
Sätzen bekannt. Das Modell folgt dem Wortlaut.

## Befunde

* **Wechselseitiger Ausschluss (`einreihung_wechselseitig`):** Wer einer Betriebsfeuerwehr angehört, wird nicht in die
  Ortsfeuerwehr eingereiht, und umgekehrt.
-/

-- Modultabelle: §§ 15, 24, 36, 38, 41 Vbg. Feuerpolizeiordnung (Übungen, Einsatzleitung, Einreihung, Betriebsfeuerwehr) | `einreihung_wechselseitig`, `leitung_reihenfolge`

namespace AustrianLawLean.VbgFwG.Funktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.VbgFwG

def giltAb1949 : Datum := ⟨1949, 4, 9⟩
def giltAb1980 : Datum := ⟨1980, 1, 1⟩
def giltAb2014 : Datum := ⟨2014, 1, 1⟩

/-- § 15 Abs 2: kann keine Ortsfeuerwehr aufgestellt werden, sind die Dienstpflichtigen jährlich wenigstens viermal
einzuüben. Kann eine aufgestellt werden, sagt Abs 2 nichts (`none`). -/
def uebungenGenuegen (ortsfeuerwehrMoeglich : Bool) (uebungenImJahr : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb2014 || ortsfeuerwehrMoeglich then none
  else some (decide (4 ≤ uebungenImJahr))

inductive Leitung where
  | sonderregelung
  | oertlicherKommandant
  | ersterEingetroffener
  | buergermeister
  deriving DecidableEq, Repr

/-- § 24 Abs 1: wem die technische Leitung der Lösch- und Rettungsarbeiten zusteht. -/
def technischeLeitung (sonderregelung oertlicherAmPlatz feuerwehrAmPlatz : Bool) (stichtag : Datum) :
    Option Leitung :=
  if Datum.lt stichtag giltAb1980 then none
  else some (if sonderregelung then .sonderregelung else if oertlicherAmPlatz then .oertlicherKommandant
    else if feuerwehrAmPlatz then .ersterEingetroffener else .buergermeister)

/-- § 36 Abs 5 Satz 1: ob das Verbot der Einreihung in die Ortsfeuerwehr greift (Angehörige einer Betriebsfeuerwehr
und ständig außerhalb der Gemeinde beruflich Beschäftigte). -/
def ortsfeuerwehrEinreihungAusgeschlossen (betriebsfeuerwehr staendigAuswaertsBeschaeftigt : Bool)
    (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb2014 then none else some (betriebsfeuerwehr || staendigAuswaertsBeschaeftigt)

/-- § 41 Abs 4: ob das Verbot der Einreihung in die Betriebsfeuerwehr greift (Angehörige der Ortsfeuerwehr): das
Gegenteil von `VbgFwG.Mitglieder.betriebsfeuerwehrMoeglich`, mit Stichtag. -/
def betriebsfeuerwehrEinreihungAusgeschlossen (ortsfeuerwehr : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb1949 then none else some (!Mitglieder.betriebsfeuerwehrMoeglich ortsfeuerwehr)

/-- § 38 Abs 3: eine freiwillige Betriebsfeuerwehr braucht die Genehmigung der Bezirksverwaltungsbehörde und muss
deren Bedingungen entsprechen. -/
def freiwilligeBetriebsfeuerwehrZulaessig (genehmigt bedingungenErfuellt : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb2014 then none else some (genehmigt && bedingungenErfuellt)

/-! ## Sätze -/

theorem uebungen_grenzen :
    uebungenGenuegen false 3 ⟨2026, 1, 1⟩ = some false ∧ uebungenGenuegen false 4 ⟨2026, 1, 1⟩ = some true ∧
    uebungenGenuegen true 0 ⟨2026, 1, 1⟩ = none ∧ uebungenGenuegen false 4 ⟨2013, 12, 31⟩ = none := by
  decide +kernel

theorem leitung_reihenfolge :
    technischeLeitung false true true ⟨2026, 1, 1⟩ = some .oertlicherKommandant ∧
    technischeLeitung false false true ⟨2026, 1, 1⟩ = some .ersterEingetroffener ∧
    technischeLeitung false false false ⟨2026, 1, 1⟩ = some .buergermeister ∧
    technischeLeitung true true true ⟨2026, 1, 1⟩ = some .sonderregelung ∧
    technischeLeitung false false false ⟨1979, 12, 31⟩ = none := by decide +kernel

theorem einreihung_wechselseitig :
    ortsfeuerwehrEinreihungAusgeschlossen true false ⟨2026, 1, 1⟩ = some true ∧
    ortsfeuerwehrEinreihungAusgeschlossen false true ⟨2026, 1, 1⟩ = some true ∧
    ortsfeuerwehrEinreihungAusgeschlossen false false ⟨2026, 1, 1⟩ = some false ∧
    betriebsfeuerwehrEinreihungAusgeschlossen true ⟨2026, 1, 1⟩ = some true ∧
    betriebsfeuerwehrEinreihungAusgeschlossen false ⟨2026, 1, 1⟩ = some false ∧
    betriebsfeuerwehrEinreihungAusgeschlossen true ⟨1949, 4, 8⟩ = none := by decide +kernel

theorem freiwillige_betriebsfeuerwehr :
    freiwilligeBetriebsfeuerwehrZulaessig true true ⟨2026, 1, 1⟩ = some true ∧
    freiwilligeBetriebsfeuerwehrZulaessig true false ⟨2026, 1, 1⟩ = some false ∧
    freiwilligeBetriebsfeuerwehrZulaessig false true ⟨2026, 1, 1⟩ = some false := by decide +kernel

end AustrianLawLean.VbgFwG.Funktionen
