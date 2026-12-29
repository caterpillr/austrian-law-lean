import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufsunfähigkeit und Berufsunfähigkeitspension (§§ 270 bis 274 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 270 (`NOR40043198`), § 270a
(`NOR40191773`), § 270b (`NOR40147042`), § 271 (`NOR40276439`), § 273 (`NOR40134260`), § 273a (`NOR40190818`), § 273b (`NOR40206243`), § 274
(`NOR12113495`). Das Modell antwortet für Stichtage ab 1. Jänner 2016 wie § 255 (ältere Fassungen nicht gelesen).

Zitate:
* **§ 270 ASVG:** „In der Pensionsversicherung der Angestellten gelten für die Begründung der Ansprüche auf die Alterspension, die erhöhte
  Alterspension, die Hinterbliebenenpensionen und die Abfindung sowie für die Bemessung dieser Leistungen, für die Gewährung von Zuschüssen zu
  diesen und für die Abfertigung der Witwen(Witwer)pension die in Abschnitt II für die bezüglichen Leistungen aus der Pensionsversicherung der
  Arbeiter getroffenen Bestimmungen entsprechend.“
* **§ 271 Abs 1 ASVG:** „die Berufsunfähigkeit (§ 273) auf Grund des körperlichen oder geistigen Zustandes voraussichtlich dauerhaft
  vorliegt,“
* **§ 273 Abs 1 ASVG:** „wenn innerhalb der letzten 15 Jahre vor dem Stichtag (§ 223 Abs. 2) in zumindest 90 Pflichtversicherungsmonaten
  eine Erwerbstätigkeit als Angestellte/r oder nach § 255 Abs. 1 ausgeübt wurde.“ „§ 255 Abs. 2 dritter und vierter Satz sowie Abs. 2a sind
  anzuwenden.“
* **§ 273 Abs 2 ASVG:** „wenigstens die Hälfte des Entgeltes zu erwerben, das eine körperlich und geistig gesunde versicherte Person
  regelmäßig durch eine solche Tätigkeit zu erzielen pflegt.“
* **§ 273 Abs 3 ASVG:** „§ 255 Abs. 3a und 3b sowie Abs. 4 bis 7 gilt entsprechend.“
* **§ 273b ASVG:** „wenn vorübergehende Berufsunfähigkeit voraussichtlich im Ausmaß von zumindest sechs Monaten und die Voraussetzungen nach
  § 271 Abs. 1 Z 2 bis 4 vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §273‘: 175 Treffer, die ersten zehn gelesen; ‚§271‘: 16; ‚§273a‘: 1; ‚§270‘: 10).
VwGH und VfGH nicht abgefragt.
* **OGH RS0084962** (`ECLI:AT:OGH0002:1994:RS0084962`): »Eine Stationsgehilfin in einem Pflegeheim übt keine Angestelltentätigkeit aus. Ihre
  geminderte Arbeitsfähigkeit ist ungeachtet ihrer Versicherung in der Pensionsversicherung der Angestellten nach der analog anzuwendenden
  Bestimmung des § 255 Abs 3 ASVG zu beurteilen.« (Folge: Es zählt die ausgeübte Tätigkeit, nicht der Zweig.)
* **OGH RS0050891** (`ECLI:AT:OGH0002:1989:RS0050891`): Einem Versicherten mit Berufsschutz ist nicht zuzumuten, für einen fremden Beruf
  umzulernen (sinngemäß; die Verweisung bleibt Bewertung).
* **OGH RS0130217** (`ECLI:AT:OGH0002:2015:RS0130217`): »Eine Berufsunfähigkeit liegt voraussichtlich dauerhaft dann vor, wenn eine
  Besserung des Gesundheitszustands des Versicherten nicht zu erwarten ist.«
* **OGH RS0114269** (`ECLI:AT:OGH0002:2000:RS0114269`): zum früheren § 273a (kein Feststellungsanspruch nach der 51. ASVG-Novelle); die
  Bestimmung gibt es seither neu, der Satz ist nicht angewendet.

## Annahmen und Lesarten

* Ob die Arbeitsfähigkeit unter die Hälfte gesunken ist oder eine Verweisung zumutbar ist, ist Bewertung.
* Die Monate nach Abs 1 sind die mit Erwerbstätigkeit als Angestellte/r oder nach § 255 Abs 1 im Rahmenzeitraum
  (`Invaliditaet255.rahmenMonate`); anders als bei Arbeiterinnen und Arbeitern verlangt Abs 1 keinen erlernten Beruf, die
  Angestelltentätigkeit genügt.
* § 273 Abs 2 ist der Weg ohne Berufsschutz, wie § 255 Abs 3; Abs 3 nimmt die Härtefallregel (Abs 3a) dorthin mit, die Wege nach Abs 4, 6
  und 7 stehen daneben.

## Befunde

* **Büroarbeit braucht keinen Lehrabschluss für den Berufsschutz** (`asvg_berufsschutz_angestellte`): 90 Monate als Angestellte genügen.
* **Ohne diese Monate gilt das Entgelt** (`asvg_berufsunfaehig_wege`): Dann zählt nur, ob durch zumutbare Arbeit noch die Hälfte des
  üblichen Entgelts verdient werden kann.

## Mutationstest

`tools/mutiere.py` (29. Dezember 2026): Ein Mutant in `medizinischeRehabilitation` (zwei Bewertungen vertauscht) überlebt und ist
gleichwertig, weil beide nur gemeinsam mit ‚und‘ wirken.

## Nicht modelliert

* @nicht-modelliert 10008147/p270/t1: Verweisung auf die Bestimmungen der Arbeiterpensionsversicherung; deren Funktionen unterscheiden
  nicht nach dem Zweig und gelten so auch für Angestellte, eine eigene Rechtsfolge entsteht nicht.
* @nicht-modelliert 10008147/p273a/t1/satz2: Verfahrensregel (gesonderter Bescheid des Versicherungsträgers).
* @nicht-modelliert 10008147/p273b/t1/satz2: Verfahrensregel (gesonderter Feststellungsbescheid auf Antrag nach § 361 Abs 1).
* @nicht-modelliert 10008147/p273b/t1/satz3: Verweis auf § 223 Abs 2 (Stichtag); der Stichtag ist Eingabe.
* Die Anspruchsvoraussetzungen nach § 253e Abs 1 (Ersatzweg der Monate) stehen in `Invaliditaetspension254`; die Bemessung nach
  §§ 261 und 262 in `Witwenpension258` und `Kinderzuschuss262`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 270 bis 274 ASVG (Berufsunfähigkeit, Pension, Rehabilitation), OGH RS0084962, RS0130217 | `asvg_berufsschutz_angestellte`, `asvg_berufsunfaehig_wege`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Berufsunfaehigkeit273

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Invaliditaet255 (gefordert rahmenMonate)

/-- § 273 Abs 1 Satz 1 und 2 mit § 255 Abs 2 Satz 3 und 4: Berufsschutz der Angestellten. `monate`: Pflichtversicherungsmonate mit
    Erwerbstätigkeit als Angestellte/r oder nach § 255 Abs 1 im Rahmenzeitraum; `seitEnde`: Monate vom Ende der Ausbildung bis zum
    Stichtag.
    @key 10008147/p273/abs1/satz1
    @key 10008147/p273/abs1/satz2 -/
def berufsschutz (seitEnde monate : Nat) : Wertung := ofBool (decide (gefordert seitEnde ≤ monate))

theorem asvg_berufsschutz_angestellte :
    berufsschutz 200 90 = ja ∧ berufsschutz 200 89 = nein ∧ berufsschutz 24 12 = ja ∧ berufsschutz 24 11 = nein ∧
    berufsschutz 100 50 = ja ∧ berufsschutz 100 49 = nein := by decide

/-- Eingaben zur Berufsunfähigkeit. `unterHaelfteBeruf`: Arbeitsfähigkeit unter der Hälfte einer gesunden Person mit ähnlicher Ausbildung
    (Abs 1); `unterHaelfteEntgelt`: kann durch zumutbare Tätigkeit nicht mehr die Entgelthälfte erwerben (Abs 2). Die übrigen Wege wie § 255
    Abs 3a, 4, 6 und 7. -/
structure Fall where
  seitEnde : Nat
  monateAngestellt : Nat
  unterHaelfteBeruf : Wertung
  unterHaelfteEntgelt : Wertung
  haertefall : Wertung
  taetigkeitsschutz : Wertung
  nachRehabilitation : Wertung
  schonBeiEintritt : Wertung

/-- § 273 Abs 1 bis 3: berufsunfähig. Mit Berufsschutz zählt Abs 1, ohne ihn Abs 2 (mit Härtefall), daneben die Wege nach § 255 Abs 4, 6
    und 7 (`Invaliditaet255.invalid`).
    @key 10008147/p273/abs2
    @key 10008147/p273/abs3 -/
def berufsunfaehig (stichtag : Datum) (f : Fall) : Wertung :=
  Invaliditaet255.invalid stichtag
    ⟨berufsschutz f.seitEnde f.monateAngestellt, f.unterHaelfteBeruf, f.unterHaelfteEntgelt, f.haertefall, f.taetigkeitsschutz,
      f.nachRehabilitation, f.schonBeiEintritt⟩

/-- Muster: Angestellte, 120 Monate, Arbeitsfähigkeit vorhanden, keine Sonderwege. -/
def musterFall : Fall := ⟨200, 120, nein, nein, nein, nein, nein, nein⟩

theorem asvg_berufsunfaehig_wege :
    berufsunfaehig ⟨2026, 3, 1⟩ musterFall = nein ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with unterHaelfteBeruf := ja } = ja ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with monateAngestellt := 89, unterHaelfteBeruf := ja } = nein ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with monateAngestellt := 89, unterHaelfteEntgelt := ja } = ja ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with unterHaelfteEntgelt := ja } = nein ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with monateAngestellt := 89, haertefall := ja } = ja ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with taetigkeitsschutz := ja } = ja ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with unterHaelfteBeruf := offen } = offen ∧
    berufsunfaehig ⟨2015, 3, 1⟩ { musterFall with unterHaelfteBeruf := ja } = offen := by decide

/-- § 271 Abs 1 und 3 (mit § 254 Abs 3): Anspruch auf Berufsunfähigkeitspension, wie die Invaliditätspension, nur mit § 273.
    `dauerhaft`, `rechtsanspruchRehabilitation` (§ 270a), Wartezeit, keine erfüllte Alterspension (außer § 4 Abs 2 APG), keine frühere
    Eigenpension. Für Ältere nach § 669 Abs 5 bleiben Z 1 und 2 offen.
    @key 10008147/p271/abs1/satz1
    @key 10008147/p271/abs1/z1
    @key 10008147/p271/abs1/z2
    @key 10008147/p271/abs1/z3
    @key 10008147/p271/abs1/z4
    @key 10008147/p271/abs3 -/
def anspruch (geburtstag stichtag : Datum) (f : Fall) (dauerhaft rechtsanspruchRehabilitation : Wertung)
    (wartezeitErfuellt alterspensionErfuellt fruehereEigenpension : Bool) : Wertung :=
  Invaliditaetspension254.anspruch
    ⟨geburtstag, stichtag, berufsunfaehig stichtag f, dauerhaft, rechtsanspruchRehabilitation, wartezeitErfuellt, alterspensionErfuellt,
      fruehereEigenpension⟩

/-- Muster: 1980 geboren, berufsunfähig, alle Voraussetzungen erfüllt. -/
def musterBu : Fall := { musterFall with unterHaelfteBeruf := ja }

theorem asvg_bu_pension_voraussetzungen :
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja nein true false false = ja ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterFall ja nein true false false = nein ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu nein nein true false false = nein ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja ja true false false = nein ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja nein false false false = nein ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja nein true true false = nein ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja nein true false true = nein ∧
    anspruch ⟨1960, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu ja nein true false false = offen := by decide

/-- § 270a Satz 1 und 2: Berufliche Rehabilitation bei Erfüllung der Voraussetzungen für die Pension oder das Rehabilitationsgeld (ohne
    Z 2), mit dem Ersatzweg der Monate nach § 253e Abs 1.
    @key 10008147/p270a/t1/satz1
    @key 10008147/p270a/t1/satz2 -/
def beruflicheRehabilitation (geburtstag : Datum) (voraussetzungen ohneMonate : Wertung) (ersatzweg : Bool) : Wertung :=
  Invaliditaetspension254.beruflicheRehabilitation geburtstag voraussetzungen ohneMonate ersatzweg

theorem asvg_bu_berufliche_reha :
    beruflicheRehabilitation ⟨1975, 1, 1⟩ ja nein false = ja ∧ beruflicheRehabilitation ⟨1975, 1, 1⟩ nein ja false = nein ∧
    beruflicheRehabilitation ⟨1975, 1, 1⟩ nein ja true = ja ∧ beruflicheRehabilitation ⟨1960, 1, 1⟩ ja ja true = offen := by decide

/-- § 270b Abs 1 und 2 (wie § 253f): Medizinische Maßnahmen bei bescheidmäßig festgestellter vorübergehender Berufsunfähigkeit von
    mindestens sechs Monaten, notwendig und zweckmäßig, nicht über das Notwendige.
    @key 10008147/p270b/abs1
    @key 10008147/p270b/abs2/satz1
    @key 10008147/p270b/abs2/satz2
    @key 10008147/p270b/abs3 -/
def medizinischeRehabilitation (tag : Datum) (bescheid : Bool) (voraussichtlicheMonate : Nat) (notwendigUndZweckmaessig massGerecht : Wertung) :
    Wertung :=
  Invaliditaetspension254.medizinischeRehabilitation tag bescheid voraussichtlicheMonate notwendigUndZweckmaessig massGerecht

theorem asvg_bu_med_reha :
    medizinischeRehabilitation ⟨2026, 1, 1⟩ true 6 ja ja = ja ∧ medizinischeRehabilitation ⟨2026, 1, 1⟩ true 5 ja ja = nein := by decide

/-- § 273a Satz 1: gesonderter Feststellungsantrag nur zur Prüfung der Rehabilitation, vor dem Pensionsantrag.
    @key 10008147/p273a/t1/satz1 -/
def feststellungsantrag (nurZurRehabilitationspruefung vorPensionsantrag : Bool) : Wertung :=
  Invaliditaet255.feststellungsantrag nurZurRehabilitationspruefung vorPensionsantrag

theorem asvg_bu_feststellung :
    feststellungsantrag true true = ja ∧ feststellungsantrag false true = nein := by decide

/-- § 273b Satz 1: Rehabilitationsgeld bei vorübergehender Berufsunfähigkeit von mindestens sechs Monaten und den Voraussetzungen nach § 271
    Abs 1 Z 2 bis 4 (kein Rechtsanspruch auf berufliche Maßnahmen, Wartezeit, keine erfüllte Alterspension). Nur nach neuem Recht (§ 669
    Abs 5), sonst `offen`.
    @key 10008147/p273b/t1/satz1 -/
def rehabilitationsgeld (geburtstag : Datum) (voruebergehendBerufsunfaehig rechtsanspruchRehabilitation : Wertung) (monate : Nat)
    (wartezeitErfuellt alterspensionErfuellt : Bool) : Wertung :=
  match Rehabilitationsgeld143a.neuesRecht geburtstag with
  | ja => und voruebergehendBerufsunfaehig (und (ofBool (decide (6 ≤ monate) && wartezeitErfuellt && !alterspensionErfuellt))
      (nicht rechtsanspruchRehabilitation))
  | _ => offen

theorem asvg_bu_rehageld :
    rehabilitationsgeld ⟨1975, 1, 1⟩ ja nein 6 true false = ja ∧ rehabilitationsgeld ⟨1975, 1, 1⟩ ja nein 5 true false = nein ∧
    rehabilitationsgeld ⟨1975, 1, 1⟩ ja ja 6 true false = nein ∧ rehabilitationsgeld ⟨1975, 1, 1⟩ ja nein 6 false false = nein ∧
    rehabilitationsgeld ⟨1975, 1, 1⟩ ja nein 6 true true = nein ∧ rehabilitationsgeld ⟨1975, 1, 1⟩ offen nein 6 true false = offen ∧
    rehabilitationsgeld ⟨1960, 1, 1⟩ ja nein 6 true false = offen := by decide

/-- § 274 mit § 261 Abs 4: Die Verminderung bei früherer Inanspruchnahme ist die der Invaliditätspension (höchstens 13,8 vH).
    @key 10008147/p274/t1 -/
def verminderung (geburt : Datum) (monateFrueher : Nat) : Option Nat :=
  Witwenpension258.verminderung geburt monateFrueher true false

theorem asvg_bu_verminderung :
    verminderung ⟨1950, 1, 1⟩ 12 = some 420 ∧ verminderung ⟨1950, 1, 1⟩ 100 = some 1380 ∧ verminderung ⟨1960, 1, 1⟩ 12 = none := by
  decide

end AustrianLawLean.ASVG.Berufsunfaehigkeit273
