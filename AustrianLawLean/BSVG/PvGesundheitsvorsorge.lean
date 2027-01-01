import AustrianLawLean.GSVG.PvGesundheitsvorsorge
import AustrianLawLean.BSVG.KvZahnReha

/-!
# BSVG: Gesundheitsvorsorge der Pensionsversicherung, Familiengeld und Taggeld (§§ 161 bis 163)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 161 (`NOR40264427`), § 162 (`NOR40022096`), § 163 (`NOR40006260`). Ergänzend gelesen: § 100 Abs 3 und § 96a
Abs 7 (`BSVG.KvZahnReha`). Grenze für Angehörige 2026 (RIS-Anmerkung) 708,74 Euro, 2027 741,34 Euro (BGBl. II Nr. 386/2026,
Art 1 Z 39). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Personenkreis: Versicherte und Pensionisten der Pensionsversicherung der Bauern, Angehörige nur, wo genannt; kein
Geburtsjahrgang.

**Vergleich mit dem GSVG:** §§ 161 und 163 gleichen §§ 169 und 171 GSVG. § 162 weicht von § 170 GSVG in einem Punkt ab: Er
verlangt kein angezeigtes Ruhen eines Gewerbes, nur dass unmittelbar vor der Unterbringung die persönliche Arbeitsleistung
zur Aufrechterhaltung des Betriebes notwendig war. Vorsorge, Reisekosten und Grenzbeträge sind aus
`GSVG.PvGesundheitsvorsorge` importiert, die Zuzahlung aus `BSVG.KvZahnReha`.

Zitate:
* **§ 161 Abs 1 BSVG:** „Der Versicherungsträger kann unter Berücksichtigung des Fortschrittes der medizinischen
  Wissenschaft“
* **§ 161 Abs 4 BSVG:** „sofern die Gefahr einer tuberkulösen Erkrankung besteht.“
* **§ 162 Abs 2 BSVG:** „seine persönliche Arbeitsleistung zur Aufrechterhaltung des Betriebes notwendig war.“
* **§ 163 BSVG:** „Familien- und Taggeld nach § 162 werden Pensionisten aus eigener Versicherung“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §161`, `§162`, `§163` je 0 Treffer. Volltext, VwGH, VfGH und BVwG
nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 162 Abs 1 Satz 1 verlangt den Wegfall eines Krankengeldanspruchs nach § 139 ASVG im Halbsatz zum Taggeld; ob er auch für
  das Familiengeld gilt, sagt der Satzbau nicht. Ohne Wegfall ist das Ergebnis mit Angehörigen offen.
* § 162 Abs 1 nennt für das Familiengeld Angehörige nach § 78, Abs 4 für mehrere Angehörige solche nach § 151. Wer
  Angehöriger ist, ist Eingabe.
* § 162 Abs 1 nennt die Unterbringung „eines Versicherten“; ob eine nicht versicherte Person, die nur eine Pension bezieht,
  die Leistungen bekommt, ist offen (außer § 163 schließt sie aus).
* Die Richtlinien des Dachverbandes zu Kuren (§ 30a Abs 1 Z 28 ASVG) und zur Befreiung von der Zuzahlung sind nicht gelesen.

## Befunde

* **Familiengeld und Taggeld gibt es nur, wenn die eigene Arbeit auf dem Hof bis dahin nötig war
  (`bsvg_gv_geld_faelle`).**
* **Angehörige bekommen Vorsorge nur bei Gefahr einer Tuberkulose (`bsvg_gv_vorsorge`).**

## Annahmen und Lesarten

* Ohne jeden Angehörigen, dem die Unterbringung Familiengeld verschafft, gebührt das Taggeld bei weggefallenem
  Krankengeldanspruch.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die aus dem GSVG übernommenen Regeln tragen keine eigenen Mutanten.

## Nicht modelliert

* @nicht-modelliert p161/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘.
* @nicht-modelliert p161/abs2/z1: Kuraufenthalt oder Zuschuss nach Richtlinien des Dachverbandes; Beispiel, Ermessen.
* @nicht-modelliert p161/abs2/z2: Unterbringung in Rehabilitationsanstalten; Beispiel, Ermessen.
* @nicht-modelliert p161/abs3: Krankenanstalten dürfen für Diagnostik geöffnet werden; keine Leistung an die versicherte Person.
* @nicht-modelliert p161/abs5/satz2: Zuzahlung ist bei Antritt im Voraus zu leisten; Fälligkeit ohne eigene Frist.
* @nicht-modelliert p162/abs1/satz2: Das Familiengeld kann direkt an die Angehörigen gezahlt werden; Zahlungsweg nach Ermessen.
* @nicht-modelliert p162/abs5/satz3: RIS-Anmerkung mit den aufgewerteten Grenzbeträgen; die Werte sind in `GSVG.PvGesundheitsvorsorge.grenzeAngehoerige`.
* @nicht-modelliert p163/t1/satz1: Der Aufenthalt allein berührt den Pensionsanspruch nicht; das Ruhen nach § 57a gehört zu jenem Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 161 bis 163 BSVG (Gesundheitsvorsorge, Zuzahlung, Familiengeld und Taggeld) | `bsvg_gv_vorsorge`, `bsvg_gv_geld_faelle`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvGesundheitsvorsorge

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG.PvGesundheitsvorsorge (Person Geld)

/-! ## § 161: Gesundheitsvorsorge -/

/-- § 161 Abs 1 und 4: Versicherte und Pensionisten ‚können‘ Maßnahmen bekommen, Angehörige Versicherter nur bei Gefahr einer
    tuberkulösen Erkrankung; für Angehörige von Pensionisten sagt der Text nichts.
    @key p161/abs1
    @key p161/abs4 -/
def vorsorge (p : Person) (tbcGefahr : Wertung) : Wertung := GSVG.PvGesundheitsvorsorge.vorsorge p tbcGefahr

theorem bsvg_gv_vorsorge :
    vorsorge .versichertOderPension nein = offen ∧ vorsorge .angehoerigeVersicherter nein = nein ∧
    vorsorge .angehoerigeVersicherter ja = offen ∧ vorsorge .angehoerigePensionist ja = offen := by decide

/-- § 161 Abs 2 Z 3: Reisekosten nur in den Fällen der Z 1 und 2, nach der Satzung unter Bedachtnahme auf die
    wirtschaftlichen Verhältnisse.
    @key p161/abs2/z3 -/
def reisekosten (beiZ1oderZ2 : Bool) : Wertung := GSVG.PvGesundheitsvorsorge.reisekosten beiZ1oderZ2

/-- § 161 Abs 5 und Abs 2 Schlussteil (mit § 100 Abs 3 und § 96a Abs 7 Satz 2 bis 4): Zuzahlung (Cent) für die auf Rechnung
    des Trägers untergebrachten Tage; beim bloßen Zuschuss keine, bei besonderer sozialer Schutzbedürftigkeit weniger (`none`),
    über 28 Tage je Kalenderjahr offen (`none`), weil die Verweisung die Grenze nicht nennt.
    @key p161/abs5/satz1
    @key p161/abs2/s1 -/
def zuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (nurZuschuss schutzbeduerftig : Bool) : Option Nat :=
  BSVG.KvZahnReha.festigungZuzahlung jahr einkommenMonat bisherImJahr neu nurZuschuss schutzbeduerftig

theorem bsvg_gv_zuzahlung :
    zuzahlung 2027 100000 0 10 false false = some 11570 ∧ zuzahlung 2027 100000 0 10 true false = some 0 ∧
    zuzahlung 2027 100000 20 9 false false = none ∧ zuzahlung 2027 100000 0 10 false true = none ∧
    reisekosten true = offen ∧ reisekosten false = nein := by decide +kernel

/-! ## §§ 162 und 163: Familiengeld und Taggeld -/

/-- § 162 Abs 1 Satz 1 und Abs 5 Satz 1 und 2: Ein Angehöriger (§ 78) zählt für das Familiengeld bei gewöhnlichem Aufenthalt im
    Inland und Einkommen (ohne Leistungen wegen des körperlichen Zustandes) nicht über der Grenze (Cent je Monat). `none`: Jahr
    ohne bekannte Grenze.
    @key p162/abs5/satz1
    @key p162/abs5/satz2 -/
def angehoerigerZaehlt (jahr einkommenMonat : Nat) (aufenthaltImInland : Bool) : Option Bool :=
  GSVG.PvGesundheitsvorsorge.angehoerigerZaehlt jahr einkommenMonat aufenthaltImInland

/-- § 162 Abs 4: Es genügt, wenn die Voraussetzungen bei einem Angehörigen erfüllt sind.
    @key p162/abs4 -/
def einAngehoerigerZaehlt (zaehlt : List Bool) : Bool := GSVG.PvGesundheitsvorsorge.einAngehoerigerZaehlt zaehlt

/-- § 162 Abs 1 und 2 mit § 163 Satz 2: Familiengeld (mit einem zählenden Angehörigen) oder Taggeld während der Unterbringung in
    einer Einrichtung nach § 161 Abs 2, wenn unmittelbar davor die persönliche Arbeitsleistung für den Betrieb notwendig war;
    nicht für Pensionisten aus eigener Versicherung, außer pflichtversichert oder die Pension ruht nach § 57a. Ohne Wegfall
    eines Krankengeldanspruchs ist mit Angehörigen offen, ohne sie nichts. Wer nicht versichert ist und nicht nach § 163
    ausscheidet, bekommt offen.
    @key p162/abs1/satz1
    @key p162/abs2
    @key p163/t1/satz2 -/
def unterbringungsgeld (untergebracht versichert krankengeldWeggefallen : Bool) (arbeitNotwendig : Wertung)
    (angehoerige eigenePension pflichtversichert ruhtNach57a : Bool) : Geld :=
  if !untergebracht || (eigenePension && !(pflichtversichert || ruhtNach57a)) then .keines
  else if !versichert then .offen
  else match arbeitNotwendig with
    | nein => .keines
    | .offen => .offen
    | ja =>
      if krankengeldWeggefallen then (if angehoerige then .familiengeld else .taggeld)
      else if angehoerige then .offen else .keines

/-- § 162 Abs 3: Betrag in Cent je Tag.
    @key p162/abs3 -/
def tagessatz (g : Geld) : Option Nat := GSVG.PvGesundheitsvorsorge.tagessatz g

theorem bsvg_gv_geld_faelle :
    unterbringungsgeld true true true ja true false false false = .familiengeld ∧
    unterbringungsgeld true true true ja false false false false = .taggeld ∧
    unterbringungsgeld true true true nein true false false false = .keines ∧
    unterbringungsgeld true true true offen true false false false = .offen ∧
    unterbringungsgeld true true false ja true false false false = .offen ∧
    unterbringungsgeld true true false ja false false false false = .keines ∧
    unterbringungsgeld false true true ja true false false false = .keines ∧
    unterbringungsgeld true false true ja true false false false = .offen ∧
    unterbringungsgeld true true true ja true true false false = .keines ∧
    unterbringungsgeld true true true ja true true true false = .familiengeld ∧
    unterbringungsgeld true true true ja false true false true = .taggeld ∧
    tagessatz .familiengeld = some 196 ∧ tagessatz .taggeld = some 87 := by decide

theorem bsvg_gv_angehoerige_grenze :
    angehoerigerZaehlt 2027 74134 true = some true ∧ angehoerigerZaehlt 2027 74135 true = some false ∧
    angehoerigerZaehlt 2026 70874 true = some true ∧ angehoerigerZaehlt 2026 70875 true = some false ∧
    angehoerigerZaehlt 2027 0 false = some false ∧ angehoerigerZaehlt 2028 0 true = none ∧
    einAngehoerigerZaehlt [false, true] = true ∧ einAngehoerigerZaehlt [false, false] = false := by decide

end AustrianLawLean.BSVG.PvGesundheitsvorsorge
