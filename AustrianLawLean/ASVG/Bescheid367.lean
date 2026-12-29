import AustrianLawLean.Grundlagen.Wertung

/-!
# Bescheide der Versicherungsträger in Leistungssachen (§ 367 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 367 (`NOR40190825`).

Zitate:
* **§ 367 Abs 1 ASVG:** „die beantragte Leistung ganz oder teilweise abgelehnt wird und der Anspruchswerber ausdrücklich einen Bescheid
  verlangt“ „ist jedenfalls ein Bescheid zu erlassen.“
* **§ 367 Abs 3 ASVG:** „nur zu erlassen, wenn der Berechtigte dies bis zum Ablauf des Kalenderjahres verlangt, für das die Anpassung
  (Vervielfachung) vorgenommen wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, ‚ASVG §367‘: 28 Treffer, alle Rechtssätze gelesen; VwGH und VfGH nicht abgefragt).
* **OGH RS0085557** (`ECLI:AT:OGH0002:1987:RS0085557`): Eine bloße Mitteilung, was mit den Beträgen der Ausgleichszulage geschieht, ist
  kein Bescheid.
* **OGH RS0130606** (`ECLI:AT:OGH0002:2016:RS0130606`): »Eine Bescheidpflicht über die Gewährung von Maßnahmen der medizinischen
  Rehabilitation aus der Pensionsversicherung besteht nur im Zusammenhang mit einem Pensionsverfahren nach den §§ 253f, 270b ASVG.«
* **OGH RS0135222** (`ECLI:AT:OGH0002:2024:RS0135222`): Die ‚vorläufige Einstellung‘ einer Ausgleichszulage ist eine Entziehung (Abs 2).

## Spannungen

### Medizinische Rehabilitation aus der Pensionsversicherung: Bescheidpflicht nur im Pensionsverfahren
**Art:** Höchstgericht

**Wortlaut:** § 367 Abs 1: „sowie über den Antrag auf Gewährung von Übergangsgeld oder medizinische Maßnahmen der Rehabilitation aus der
Pensionsversicherung ist ein Bescheid zu erlassen“.

**Rechtsprechung:** OGH RS0130606: Die Bescheidpflicht »besteht nur im Zusammenhang mit einem Pensionsverfahren nach den §§ 253f, 270b
ASVG.«

**Modell:** Außerhalb eines Pensionsverfahrens gibt `bescheid` für medizinische Rehabilitation aus der Pensionsversicherung offen aus.

## Befunde

* **Bei der Kasse nur auf Verlangen (`asvg_bescheid_kasse`):** Wird eine Leistung der Krankenversicherung abgelehnt, muss der Träger nur
  dann einen Bescheid erlassen, wenn die Person ausdrücklich einen verlangt; in der Pensionsversicherung (Leistungen des § 222) immer.

## Annahmen und Lesarten

* Abs 2 ‚entsprechend‘: Entziehung, Ruhen usw. stehen an der Stelle der Ablehnung; in der Krankenversicherung braucht es das Verlangen.
* Die Zuordnung eines Antrags zu einer `Sache` ist Eingabe; ‚Unfallheilbehandlung‘ usw. und die ‚sonstigen‘ Leistungen der
  Unfallversicherung werden danach getrennt.
* Grenzüberschreitende Gesundheitsversorgung mit Vorabgenehmigung (Abs 1 Z 3) ist ein Merkmal der Sache der Krankenversicherung.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p367/abs4/s1/satz2: Zeitpunkt der Feststellungen bei Rehabilitationsgeld.
* Was der Bescheid enthält und wie er bekämpft wird (§§ 368 ff, ASGG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 367 ASVG, OGH RS0130606, RS0085557, RS0135222 | `asvg_bescheid_kasse`, `asvg_bescheid_medrehab`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Bescheid367

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Worüber der Träger entscheidet. -/
inductive Sache where
  /-- Antrag auf Leistung der Krankenversicherung; `grenzueberschreitendMitVorabgenehmigung` nach Abs 1 Z 3. -/
  | krankenversicherung (grenzueberschreitendMitVorabgenehmigung : Bool)
  /-- Unfallheilbehandlung, Familien-, Tag-, Versehrten-, Übergangsgeld, Körperersatzstücke, Behelfe und Hilfsmittel der
      Unfallversicherung (auch bei amtswegiger Feststellung). -/
  | unfallKleinleistung
  /-- Übergangsgeld aus der Pensionsversicherung. -/
  | uebergangsgeldPv
  /-- Medizinische Maßnahmen der Rehabilitation aus der Pensionsversicherung; `pensionsverfahren` nach §§ 253f, 270b. -/
  | medizinischeRehaPv (pensionsverfahren : Bool)
  /-- Sonstige Leistung der Unfallversicherung (nicht § 173 Z 1 lit c) oder Feststellung, dass eine Gesundheitsstörung Folge eines
      Arbeitsunfalls oder eine Berufskrankheit ist. -/
  | unfallSonstige
  /-- Leistung nach § 222 Abs 1 und 2 (nicht § 222 Abs 1 Z 2 lit a), auch Feststellung von Versicherungs- und
      Schwerarbeitszeiten außerhalb des Leistungsfeststellungsverfahrens. -/
  | pension
  deriving DecidableEq, Repr

/-- Der Weg zum Antrag. -/
structure Verlauf where
  /-- Der Träger verfügt ohne Einwilligung Anstaltspflege oder Wiederaufnahme der Heilbehandlung (Z 1). -/
  anstaltspflegeOhneEinwilligung : Bool
  /-- Ganz oder teilweise abgelehnt (Z 2). -/
  abgelehnt : Bool
  /-- Ausdrücklich einen Bescheid verlangt (Z 2). -/
  bescheidVerlangt : Bool
  deriving DecidableEq, Repr

/-- § 367 Abs 1: Ist ein Bescheid zu erlassen? Bei Krankenversicherung, den genannten Unfall- und PV-Leistungen nur in den Fällen der
    Z 1 bis 3; bei sonstigen Unfall- und bei Pensionsleistungen jedenfalls.
    @key 10008147/p367/abs1/satz1
    @key 10008147/p367/abs1/z1
    @key 10008147/p367/abs1/z2
    @key 10008147/p367/abs1/z3
    @key 10008147/p367/abs1/s1/satz1 -/
def bescheid (s : Sache) (v : Verlauf) : Wertung :=
  let faelle := v.anstaltspflegeOhneEinwilligung || (v.abgelehnt && v.bescheidVerlangt)
  match s with
  | .krankenversicherung grenz => Wertung.ofBool (faelle || grenz)
  | .unfallKleinleistung => Wertung.ofBool faelle
  | .uebergangsgeldPv => Wertung.ofBool faelle
  | .medizinischeRehaPv verfahren => if faelle then (if verfahren then ja else offen) else nein
  | .unfallSonstige => ja
  | .pension => ja

/-- § 367 Abs 1 Satz 3: Bei Antrag auf Leistung wegen geminderter Arbeitsfähigkeit und erfüllter Wartezeit wird über Invalidität,
    Berufs- oder Dienstunfähigkeit gesondert entschieden.
    @key 10008147/p367/abs1/s1/satz2 -/
def gesonderteEntscheidung (antragMinderungArbeitsfaehigkeit wartezeitErfuellt : Bool) : Bool :=
  antragMinderungArbeitsfaehigkeit && wartezeitErfuellt

/-- § 367 Abs 2: Entziehung, Versagung, Neufeststellung, Widerruf, Abfindung, Abfertigung, Ruhen, Rückersatz, Aufrechnung und
    Zurückhaltung der Ausgleichszulage folgen Abs 1 entsprechend. Lesart: Die Entscheidung tritt an die Stelle der Ablehnung; bei der
    Krankenversicherung braucht es daher das Verlangen (`verlangt`).
    @key 10008147/p367/abs2 -/
def bescheidBeiFolge (s : Sache) (verlangt : Bool) : Wertung := bescheid s ⟨false, true, verlangt⟩

/-- § 367 Abs 3: Über Anpassungen und Vervielfachungen nur auf Verlangen bis zum Ablauf des Kalenderjahres.
    @key 10008147/p367/abs3 -/
def bescheidUeberAnpassung (verlangtImJahr anpassungsJahr : Option Nat) : Bool :=
  match verlangtImJahr, anpassungsJahr with
  | some v, some a => decide (v ≤ a)
  | _, _ => false

/-- § 367 Abs 4: Wird eine Leistung wegen geminderter Arbeitsfähigkeit abgelehnt, weil die Invalidität nicht dauerhaft ist, stellt der
    Träger von Amts wegen die Punkte der Z 1, 2 und 4 fest. Wird nach § 255a (§§ 273a, 280a) festgestellt, dass die Invalidität
    voraussichtlich nicht dauerhaft vorliegt, sind es die der Z 1 und 2.
    @key 10008147/p367/abs4/satz1
    @key 10008147/p367/abs4/z1
    @key 10008147/p367/abs4/z2
    @key 10008147/p367/abs4/z4
    @key 10008147/p367/abs4/s1/satz1 -/
def amtswegigeFeststellungen (abgelehntWeilNichtDauerhaft festgestelltNach255a : Bool) : List String :=
  let z1 := ["ob und seit wann", "Anspruch auf berufliche Rehabilitation", "Berufsfeld"]
  let z2 := ["voraussichtlich sechs Monate"]
  if abgelehntWeilNichtDauerhaft then z1 ++ z2 ++ ["Rehabilitationsgeld"]
  else if festgestelltNach255a then z1 ++ z2
  else []

/-- Befund: Über eine abgelehnte Leistung der Krankenversicherung gibt es den Bescheid nur, wenn er ausdrücklich verlangt wird; bei
    einer Pensionsleistung immer. -/
theorem asvg_bescheid_kasse :
    bescheid (.krankenversicherung false) ⟨false, true, false⟩ = nein ∧
    bescheid (.krankenversicherung false) ⟨false, true, true⟩ = ja ∧
    bescheid (.krankenversicherung false) ⟨false, false, true⟩ = nein ∧
    bescheid (.krankenversicherung false) ⟨true, false, false⟩ = ja ∧
    bescheid (.krankenversicherung true) ⟨false, false, false⟩ = ja ∧
    bescheid .pension ⟨false, false, false⟩ = ja ∧ bescheid .unfallSonstige ⟨false, false, false⟩ = ja ∧
    bescheid .unfallKleinleistung ⟨false, true, false⟩ = nein ∧ bescheid .unfallKleinleistung ⟨false, true, true⟩ = ja ∧
    bescheid .uebergangsgeldPv ⟨false, true, true⟩ = ja ∧ bescheid .uebergangsgeldPv ⟨false, true, false⟩ = nein := by decide

/-- Befund: Medizinische Rehabilitation aus der Pensionsversicherung: außerhalb eines Pensionsverfahrens offen. -/
theorem asvg_bescheid_medrehab :
    bescheid (.medizinischeRehaPv false) ⟨false, true, true⟩ = offen ∧
    bescheid (.medizinischeRehaPv true) ⟨false, true, true⟩ = ja ∧
    bescheid (.medizinischeRehaPv true) ⟨false, true, false⟩ = nein := by decide

theorem asvg_bescheid_weitere :
    bescheidBeiFolge .pension false = ja ∧ bescheidBeiFolge (.krankenversicherung false) true = ja ∧
    bescheidBeiFolge (.krankenversicherung false) false = nein ∧ bescheidBeiFolge (.medizinischeRehaPv false) true = offen ∧
    gesonderteEntscheidung true true = true ∧ gesonderteEntscheidung true false = false ∧
    gesonderteEntscheidung false true = false ∧
    bescheidUeberAnpassung (some 2027) (some 2027) = true ∧ bescheidUeberAnpassung (some 2028) (some 2027) = false ∧
    bescheidUeberAnpassung none (some 2027) = false ∧ bescheidUeberAnpassung (some 2027) none = false ∧
    (amtswegigeFeststellungen true false).length = 5 ∧ (amtswegigeFeststellungen false true).length = 4 ∧
    amtswegigeFeststellungen false false = [] := by decide

end AustrianLawLean.ASVG.Bescheid367
