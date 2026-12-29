import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.Grundlagen.Fristende

/-!
# Anfall der Pensionen aus der Pensionsversicherung (§ 86 Abs 3 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 86 (`NOR40264341`).
Von § 86 ist nur Abs 3 modelliert (Pensionen der Pensionsversicherung); der Rest kommt mit dem Paket zum Leistungsanfall.

Zitate:
* **§ 86 Abs 3 Z 1 ASVG:** „wenn der Antrag binnen sechs Monaten nach Eintritt des Versicherungsfalles gestellt wird.“ „so fällt die Pension
  erst mit dem Tag der Antragstellung an.“
* **§ 86 Abs 3 Z 2 ASVG:** „sofern die Pension binnen einem Monat nach Erfüllung der Voraussetzungen beantragt wird.“ „so fällt die Pension
  mit dem Stichtag an.“ „zusätzlich die Aufgabe oder Karenzierung der Tätigkeit“ „es sei denn, der (die) Versicherte bezieht ein Pflegegeld
  ab Stufe 3“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0127739** (`ECLI:AT:OGH0002:2012:RS0127739`): »Eine zum Zeitpunkt des Antrags auf Weitergewährung der Invaliditätspension mittlerweile aufgenommene Tätigkeit ist nicht unter dem Blickwinkel des § 86 Abs 3 Z 2 ASVG (Anfallshemmung), sondern nach § 254 Abs 6 ASVG (Teilpension) zu prüfen.«

Sonst nicht abgefragt.

## Annahmen und Lesarten

* Die Fristenunterbrechung 2020 (COVID-19) ist nicht modelliert; die Funktionen rechnen den Text des § 86.
* Ob sich das Ende einer Antragsfrist an einem freien Tag verschiebt, lässt das Modell an solchen Tagen offen.
* Die Verlängerungen der Frist (Volljährigkeit, Geschäftsfähigkeit, Vaterschaftsverfahren, spätere Feststellung des Todestags) gibt die Eingabe
  Fristbeginn wieder.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p86/abs1: Allgemeiner Anfall mit Entstehen des Anspruches, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs2: Unfallversicherung, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs3/satz1: Überschrift der Aufzählung.
* @nicht-modelliert 10008147/p86/abs3/z1/satz3: Endtermin bei Minderjährigen und eingeschränkter Geschäftsfähigkeit, Eingabe Fristbeginn.
* @nicht-modelliert 10008147/p86/abs3/z1/satz4: Verlängerung um das Vaterschaftsverfahren, Waisen; Eingabe Fristbeginn.
* @nicht-modelliert 10008147/p86/abs3/z1/satz5: Späterer Beginn bei nachträglicher Feststellung des Todestags, Eingabe Fristbeginn.
* @nicht-modelliert 10008147/p86/abs3/z1/satz6: Wirkung eines Antrags auf Waisenpension für beide Elternteile, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs4/satz1: Unfallversicherung, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs4/satz2: Unfallversicherung, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs4/satz3: Unfallversicherung, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs5: Präsenzdienst, kommt mit dem Paket zum Leistungsanfall.
* @nicht-modelliert 10008147/p86/abs6: Entziehung des Rehabilitationsgeldes, kommt mit dem Paket zum Leistungsanfall.
-/

-- Modultabelle: § 86 Abs 3 ASVG (Anfall der Pensionen, Antragsfristen, Aufgabe der Tätigkeit), OGH RS0127739 | `asvg_hinterbliebene_sechs_monate`, `asvg_pension_anfall_monat`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Pensionsanfall86

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 86 Abs 3 Z 1: Antrag binnen sechs Monaten nach `fristbeginn` (Regelfall: der Versicherungsfall, also der Tod).
    @key 10008147/p86/abs3/z1/satz1 -/
def hinterbliebenenAntragRechtzeitig (fristbeginn antrag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (fristbeginn.plusMonate 6) antrag

/-- § 86 Abs 3 Z 1 Satz 1 und 2: Anfall der Hinterbliebenenpension: der Tag nach dem Versicherungsfall, sonst der Antragstag; `none`,
    wenn die Rechtzeitigkeit offen ist.
    @key 10008147/p86/abs3/z1/satz2 -/
def hinterbliebenenAnfall (versicherungsfall fristbeginn antrag : Datum) : Option Datum :=
  match hinterbliebenenAntragRechtzeitig fristbeginn antrag with
  | ja => some (versicherungsfall.plusTage 1)
  | nein => some antrag
  | offen => none

theorem asvg_hinterbliebene_sechs_monate :
    hinterbliebenenAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some ⟨2027, 1, 13⟩ ∧
    hinterbliebenenAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some ⟨2027, 7, 13⟩ ∧
    hinterbliebenenAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 30⟩ ⟨2027, 7, 30⟩ = some ⟨2027, 1, 13⟩ := by decide +kernel

/-- § 86 Abs 3 Z 2 Satz 1: Antrag binnen einem Monat nach Erfüllung der Voraussetzungen.
    @key 10008147/p86/abs3/z2/satz1 -/
def pensionsAntragRechtzeitig (erfuellt antrag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (erfuellt.plusMonate 1) antrag

/-- § 86 Abs 3 Z 2 Satz 1 und 2: Anfall der übrigen Pensionen: der Monatserste ab der Erfüllung, sonst der Stichtag (§ 223 Abs 2);
    `none`, wenn die Rechtzeitigkeit offen oder der Stichtag nicht bestimmbar ist.
    @key 10008147/p86/abs3/z2/satz2 -/
def pensionsAnfall (erfuellt antrag : Datum) : Option Datum :=
  match pensionsAntragRechtzeitig erfuellt antrag with
  | ja => some (VersicherungsfallPension223.naechsterErster erfuellt)
  | nein => VersicherungsfallPension223.stichtag (.antragAlterOderMinderung antrag)
  | offen => none

theorem asvg_pension_anfall_monat :
    pensionsAnfall ⟨2027, 1, 12⟩ ⟨2027, 2, 12⟩ = some ⟨2027, 2, 1⟩ ∧ pensionsAnfall ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    pensionsAnfall ⟨2027, 1, 12⟩ ⟨2027, 2, 16⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel

/-- § 86 Abs 3 Z 2 Satz 3: Für eine Pension aus der geminderten Arbeitsfähigkeit ist zusätzlich die Aufgabe oder Karenzierung der
    Tätigkeit nötig, außer bei Pflegegeld ab Stufe 3. Bei der Weitergewährung gilt das nicht (RS0127739, § 254 Abs 6).
    @key 10008147/p86/abs3/z2/satz3 -/
def taetigkeitAufgegebenGenug (aufgegebenOderKarenziert : Bool) (pflegegeldStufe : Nat) : Bool :=
  aufgegebenOderKarenziert || decide (3 ≤ pflegegeldStufe)

theorem asvg_aufgabe_oder_pflegegeld :
    taetigkeitAufgegebenGenug true 0 = true ∧ taetigkeitAufgegebenGenug false 3 = true ∧ taetigkeitAufgegebenGenug false 2 = false := by
  decide

end AustrianLawLean.ASVG.Pensionsanfall86
