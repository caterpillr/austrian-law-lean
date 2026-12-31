import AustrianLawLean.ASVG.PensionRehabilitation300
import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.KvVorsorge

/-!
# GSVG: Gesundheitsvorsorge der Pensionsversicherung, Familiengeld und Taggeld (§§ 169 bis 171)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 169 (`NOR40264405`),
§ 170 (`NOR40022030`), § 171 (`NOR12098668`). Ergänzend gelesen: § 100 Abs 3 (`GSVG.KvVorsorge`) und § 99a Abs 7
(`GSVG.KvAnstalt`). Grenze für Angehörige 2026 (RIS-Anmerkung) und 2027 (BGBl. II Nr. 386/2026). BGBl. I Nr. 147/2026 ändert
diese Paragraphen nicht. § 171a gilt erst seit 1. September 2026 und gehört nicht zu diesem Paket.

Personenkreis: Versicherte und Pensionisten der Pensionsversicherung nach dem GSVG; kein Geburtsjahrgang. Zuzahlung und
Angehörige mit Tuberkulosegefahr stimmen mit § 100 Abs 3 GSVG und § 307d ASVG überein.

Zitate:
* **§ 169 Abs 1 GSVG:** „Versicherten und Pensionisten geeignete Maßnahmen der Gesundheitsvorsorge gewähren.“
* **§ 169 Abs 4 GSVG:** „sofern die Gefahr einer tuberkulösen Erkrankung besteht.“
* **§ 170 Abs 2 GSVG:** „wenn der Versicherte das Ruhen seines Gewerbebetriebes bzw. seiner Befugnis zur Ausübung der die
  Pflichtversicherung begründenden Erwerbstätigkeit angezeigt hat“
* **§ 170 Abs 3 GSVG:** „Das Familiengeld beträgt 1,96 € täglich, das Taggeld beträgt 0,87 € täglich.“
* **§ 171 GSVG:** „Familien- und Taggeld nach § 170 werden Pensionisten aus eigener Versicherung … nicht gewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §169` und `GSVG §170` je 0 Treffer in den Rechtssätzen. § 171 nicht abgefragt.
VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 170 Abs 1 Satz 1 verlangt den Wegfall eines Krankengeldanspruchs nach § 139 ASVG im Halbsatz zum Taggeld; ob er auch für das
  Familiengeld gilt, sagt der Satzbau nicht. Ohne Wegfall ist das Ergebnis mit Angehörigen `offen`.
* § 170 Abs 1 nennt für das Familiengeld Angehörige nach § 83, Abs 4 für mehrere Angehörige solche nach § 159. Die Zählung
  wer Angehöriger ist, ist Eingabe.
* § 170 Abs 1 nennt die Unterbringung „eines Versicherten“; ob eine nicht versicherte Person, die nur eine Pension bezieht,
  die Leistungen bekommt, ist `offen` (außer § 171 schließt sie aus).
* Die Richtlinien des Dachverbandes zu Kuren (§ 30a Abs 1 Z 28 ASVG) und zur Befreiung von der Zuzahlung sind nicht gelesen.

## Befunde

* **Kur und Gesundheitsvorsorge sind nie ein Anspruch (`gsvg_vorsorge_nie_anspruch`).**
* **Familiengeld und Taggeld setzen das angezeigte Ruhen des Gewerbes und notwendige Mitarbeit voraus (`gsvg_unterbringungsgeld_faelle`).**

## Annahmen und Lesarten

* Für Pensionisten gilt § 169 Abs 4 (Angehörige) nicht: er nennt „Angehörigen (§ 159) eines Versicherten“; für deren Angehörige `offen`.
* Das Familiengeld zählt, wenn mindestens ein Angehöriger die Voraussetzungen erfüllt (Abs 4); Taggeld, wenn keiner.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Alle gültigen
Mutanten der eigenen Regeln wurden getötet; `einAngehoerigerZaehlt` erlaubt keinen gültigen Mutanten.

## Nicht modelliert

* @nicht-modelliert p169/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘.
* @nicht-modelliert p169/abs2/z1: Kuraufenthalt oder Zuschuss nach Richtlinien des Dachverbandes; Beispiel, Ermessen.
* @nicht-modelliert p169/abs2/z2: Unterbringung in Rehabilitationsanstalten; Beispiel, Ermessen.
* @nicht-modelliert p169/abs3: Krankenanstalten dürfen für Diagnostik geöffnet werden; keine Leistung an die versicherte Person.
* @nicht-modelliert p169/abs5/satz2: Zuzahlung ist bei Antritt im Voraus zu leisten; Fälligkeit ohne eigene Frist.
* @nicht-modelliert p170/abs1/satz2: Das Familiengeld kann direkt an die Angehörigen gezahlt werden; Zahlungsweg nach Ermessen.
* @nicht-modelliert p170/abs5/satz3: RIS-Anmerkung mit den aufgewerteten Grenzbeträgen; die Werte sind in `grenzeAngehoerige`.
* @nicht-modelliert p171/t1/satz1: Der Aufenthalt allein berührt den Pensionsanspruch nicht; das Ruhen nach § 61a gehört zu jenem Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 169 bis 171 GSVG (Gesundheitsvorsorge, Zuzahlung, Familiengeld und Taggeld) | `gsvg_vorsorge_nie_anspruch`, `gsvg_unterbringungsgeld_faelle`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvGesundheitsvorsorge

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## § 169: Gesundheitsvorsorge -/

/-- Wer die Maßnahme begehrt. -/
inductive Person where
  | versichertOderPension
  | angehoerigeVersicherter
  /-- Angehörige einer Person, die nur eine Pension bezieht. -/
  | angehoerigePensionist
  deriving DecidableEq, Repr

/-- § 169 Abs 1 und 4: Versicherte und Pensionisten ‚können‘ Maßnahmen bekommen, Angehörige Versicherter nur bei Gefahr einer
    tuberkulösen Erkrankung; für Angehörige von Pensionisten sagt der Text nichts.
    @key p169/abs1
    @key p169/abs4 -/
def vorsorge (p : Person) (tbcGefahr : Wertung) : Wertung :=
  match p with
  | .versichertOderPension => PensionRehabilitation300.gesundheitsvorsorge .versichertOderPension tbcGefahr
  | .angehoerigeVersicherter => PensionRehabilitation300.gesundheitsvorsorge .angehoerige tbcGefahr
  | .angehoerigePensionist => offen

theorem gsvg_vorsorge_nie_anspruch :
    (∀ p w, vorsorge p w ≠ ja) ∧ vorsorge .angehoerigeVersicherter nein = nein ∧ vorsorge .angehoerigeVersicherter ja = offen ∧
    vorsorge .versichertOderPension nein = offen ∧ vorsorge .angehoerigePensionist nein = offen := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro p w; cases p <;> cases w <;> decide

/-- § 169 Abs 2 Z 3: Reisekosten nur in den Fällen der Z 1 und 2, nach der Satzung unter Bedachtnahme auf die
    wirtschaftlichen Verhältnisse.
    @key p169/abs2/z3 -/
def reisekosten (beiZ1oderZ2 : Bool) : Wertung := GSVG.KvAnstalt.rehaReisekosten beiZ1oderZ2

/-- § 169 Abs 5 und Abs 2 Schlussteil (mit § 100 Abs 3 und § 99a Abs 7 Satz 2 bis 4): Zuzahlung (Cent) für die zu Rechnung
    des Trägers untergebrachten Tage; beim bloßen Zuschuss keine, bei besonderer sozialer Schutzbedürftigkeit weniger (`none`),
    über 28 Tage je Kalenderjahr offen (`none`), weil die Verweisung die Grenze nicht nennt.
    @key p169/abs5/satz1
    @key p169/abs2/s1 -/
def zuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (nurZuschuss schutzbeduerftig : Bool) : Option Nat :=
  GSVG.KvVorsorge.kurZuzahlung jahr einkommenMonat bisherImJahr neu nurZuschuss schutzbeduerftig

theorem gsvg_vorsorge_zuzahlung :
    zuzahlung 2027 193295 0 14 false false = some 16198 ∧ zuzahlung 2027 193296 0 14 false false = some 27762 ∧
    zuzahlung 2027 300000 0 29 false false = none ∧ zuzahlung 2027 300000 0 14 true false = some 0 ∧
    zuzahlung 2027 300000 0 14 false true = none ∧ reisekosten false = nein := by decide

/-! ## §§ 170 und 171: Familiengeld und Taggeld -/

/-- § 170 Abs 5 Satz 1 und 2: Die Grenze des Einkommens eines Angehörigen in Cent je Monat.
    @key p170/abs5/satz2 -/
def grenzeAngehoerige : Nat → Option Nat
  | 2026 => some 70874
  | 2027 => some 74134
  | _ => none

/-- § 170 Abs 1 Satz 1 und Abs 5 Satz 1: Ein Angehöriger (§ 83) zählt für das Familiengeld bei gewöhnlichem Aufenthalt im
    Inland und Einkommen (ohne Leistungen wegen des körperlichen Zustandes) nicht über der Grenze.
    @key p170/abs5/satz1 -/
def angehoerigerZaehlt (jahr einkommenMonat : Nat) (aufenthaltImInland : Bool) : Option Bool :=
  (grenzeAngehoerige jahr).map (fun g => aufenthaltImInland && decide (einkommenMonat ≤ g))

/-- § 170 Abs 4: Es genügt, wenn die Voraussetzungen bei einem Angehörigen erfüllt sind.
    @key p170/abs4 -/
def einAngehoerigerZaehlt (zaehlt : List Bool) : Bool := zaehlt.any id

theorem gsvg_familiengeld_angehoerige :
    angehoerigerZaehlt 2027 74134 true = some true ∧ angehoerigerZaehlt 2027 74135 true = some false ∧
    angehoerigerZaehlt 2026 70874 true = some true ∧ angehoerigerZaehlt 2026 70875 true = some false ∧
    angehoerigerZaehlt 2027 0 false = some false ∧ angehoerigerZaehlt 2028 0 true = none ∧
    einAngehoerigerZaehlt [false, true] = true ∧ einAngehoerigerZaehlt [false, false] = false ∧
    einAngehoerigerZaehlt [] = false := by decide

/-- Ergebnis des § 170. -/
inductive Geld where
  | keines
  | familiengeld
  | taggeld
  | offen
  deriving DecidableEq, Repr

/-- § 170 Abs 1 und 2 mit § 171 Satz 2: Familiengeld (mit einem zählenden Angehörigen) oder Taggeld während der Unterbringung in
    einer Einrichtung nach § 169 Abs 2: nur bei angezeigtem Ruhen des Gewerbes und vorher notwendiger persönlicher
    Arbeitsleistung; nicht für Pensionisten aus eigener Versicherung, außer pflichtversichert oder die Pension ruht nach § 61a.
    Ohne Wegfall eines Krankengeldanspruchs ist mit Angehörigen offen, ohne sie nichts.
    § 170 Abs 1 nennt den Versicherten; wer nicht versichert ist und nicht nach § 171 ausscheidet, bekommt `offen`.
    @key p170/abs1/satz1
    @key p170/abs2
    @key p171/t1/satz2 -/
def unterbringungsgeld (untergebracht versichert krankengeldWeggefallen ruhenAngezeigt : Bool) (arbeitNotwendig : Wertung)
    (angehoerige eigenePension pflichtversichert ruhtNach61a : Bool) : Geld :=
  if !untergebracht || (eigenePension && !(pflichtversichert || ruhtNach61a)) then .keines
  else if !versichert then .offen
  else match und (ofBool ruhenAngezeigt) arbeitNotwendig with
    | nein => .keines
    | .offen => .offen
    | ja =>
      if krankengeldWeggefallen then (if angehoerige then .familiengeld else .taggeld)
      else if angehoerige then .offen else .keines

theorem gsvg_unterbringungsgeld_faelle :
    unterbringungsgeld true true true true ja true false false false = .familiengeld ∧
    unterbringungsgeld true true true true ja false false false false = .taggeld ∧
    unterbringungsgeld true true true false ja true false false false = .keines ∧
    unterbringungsgeld true true true true nein true false false false = .keines ∧
    unterbringungsgeld true true true true .offen true false false false = .offen ∧
    unterbringungsgeld true true false true ja true false false false = .offen ∧
    unterbringungsgeld true true false true ja false false false false = .keines ∧
    unterbringungsgeld false true true true ja true false false false = .keines ∧
    unterbringungsgeld true true true true ja true true false false = .keines ∧
    unterbringungsgeld true true true true ja true true true false = .familiengeld ∧
    unterbringungsgeld true true true true ja true true false true = .familiengeld ∧
    unterbringungsgeld true false true true ja true false false false = .offen ∧
    unterbringungsgeld true false true true ja true true false true = .offen ∧
    unterbringungsgeld true false true true ja true true false false = .keines ∧
    unterbringungsgeld false false true true ja true false false false = .keines := by decide

/-- § 170 Abs 3: Betrag in Cent je Tag.
    @key p170/abs3 -/
def tagessatz : Geld → Option Nat
  | .familiengeld => some 196
  | .taggeld => some 87
  | .keines => some 0
  | .offen => none

theorem gsvg_familiengeld_hoehe :
    tagessatz .familiengeld = some 196 ∧ tagessatz .taggeld = some 87 ∧ tagessatz .keines = some 0 ∧ tagessatz .offen = none := by
  decide

end AustrianLawLean.GSVG.PvGesundheitsvorsorge
