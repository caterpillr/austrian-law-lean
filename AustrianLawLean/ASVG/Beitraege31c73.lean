import AustrianLawLean.ASVG.RezeptgebuehrAufwertung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.KAKuG.Kostenbeitrag

/-!
# Beiträge und Entgelte der Versicherten: e-card, Pensionsbeitrag, Spitalsbeitrag für Angehörige (§§ 31c, 73, 74, 447f ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 31c (`NOR40279628`, ab
30. Juli 2026), § 73 (`NOR40269463`), § 74 (`NOR40264339`), § 447f (`NOR40269465`). Beträge 2027: BGBl. II Nr. 386/2026.

Zitate:
* **§ 31c Abs 2 ASVG:** „ein Service-Entgelt von 25 Euro (Anm. 1) pro Kalenderjahr für Rechnung des Versicherungsträgers zu zahlen.“
* **§ 31c Abs 3 ASVG:** „ist jeweils am 15. November des vorangegangenen Jahres“ „fällig“
* **§ 73 Abs 1 ASVG:** „wenn und solange sich der in Betracht kommende Pensionist (Übergangsgeldbezieher) ständig im Inland aufhält, ein
  Betrag einzubehalten“ „bei Personen nach den §§ 8 Abs. 1 Z 1 lit. a, 572 Abs. 4 oder 600 Abs. 5 in der Höhe von 6%,“
* **§ 447f Abs 7 ASVG:** „hat der (die) Versicherte bei Anstaltspflege eines Angehörigen nach diesem Bundesgesetz und nach dem BSVG und
  bei Anstaltspflege eines Versicherten nach dem BSVG an den Landesgesundheitsfonds einen Kostenbeitrag zu leisten.“ „sobald die Zeiten
  der Anstaltspflege in einem Kalenderjahr die Dauer von vier Wochen übersteigen,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Zum Kostenbeitrag nach § 447f Abs 7 (VwGH 20. 2. 2008, 2007/08/0308, gelesen für `KAKuG/Kostenbeitrag`): Die Befreiung wegen
  sozialer Schutzbedürftigkeit gilt für ihn nicht.
* Zu §§ 31c und 73 sind die Höchstgerichte nicht abgefragt.

## Spannungen

Keine abgefragt.

## Befunde

* **e-card-Entgelt auch in der Pension (`asvg_ecard_pension`):** Seit der Aufhebung der Befreiung zahlen Pensionsbezieher das
  Service-Entgelt; befreit sind unter anderem Waisenpensionen.
* **Pensionsbeitrag nur bei Aufenthalt im Inland oder Abkommen (`asvg_pension_ohne_abkommen`):** Lebt eine Person ständig in einem Staat
  ohne Übereinkommen mit Sachleistungsanspruch, wird von ihrer Pension kein Beitrag zur Krankenversicherung einbehalten.

## Annahmen und Lesarten

* Das Modell rechnet das Service-Entgelt nur für Kalenderjahre ab 2027, deren Fälligkeit (15. November 2026) in die gelesene Fassung
  fällt; für frühere Jahre `none`.
* § 73: Die Rundung des Einbehalts ist nicht geregelt; das Ergebnis ist in Tausendsteln eines Cents. Maßgebend ist der Hundertsatz am
  Auszahlungstag.
* § 31c Abs 2: Das Entgelt ist ‚vom Versicherten‘ zu zahlen; `serviceEntgelt` gilt nicht für Angehörige. § 810 Abs 4 (2026 kein Entgelt
  für Pensionsbeziehende) liegt vor dem gerechneten Zeitraum.
* § 447f Abs 7: Der Betrag je Tag (10 vH der Pflegegebührenersätze von 1996, jährlich angepasst) steht nicht im Gesetz und ist Eingabe.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p31c/abs1/satz1: Die e-card ersetzt die Krankenscheine; Ausgestaltung der Karte.
* @nicht-modelliert 10008147/p31c/abs1/satz2: Pflicht, die Karte bei Vertragspartnern vorzulegen; ohne eigene Rechtsfolge im Gesetz.
* @nicht-modelliert 10008147/p31c/abs1/satz3: Verordnungsermächtigung für die Einführungszeit.
* @nicht-modelliert 10008147/p31c/abs2/satz2: Jährliche Vervielfachung; die Beträge stehen in `ASVG/RezeptgebuehrAufwertung`.
* @nicht-modelliert 10008147/p31c/abs4/satz1: Die Vorschriften über die allgemeinen Beiträge gelten entsprechend; dort gerechnet.
* @nicht-modelliert 10008147/p31c/abs4/satz2: Abweichende Richtlinien des Dachverbands.
* @nicht-modelliert 10008147/p31c/abs5/z4/satz2: Anmerkung mit den Beträgen.
* @nicht-modelliert 10008147/p73/abs2/satz1: Überweisung der Pensionsversicherungsanstalt an den Dachverband, ohne Folge für die
  pensionsbeziehende Person.
* @nicht-modelliert 10008147/p73/abs2/satz2: Überweisung an die Versicherungsanstalt öffentlich Bediensteter, ohne Folge für die
  Person.
* @nicht-modelliert 10008147/p73/abs2/satz3: Überweisung innerhalb der Versicherungsanstalt.
* @nicht-modelliert 10008147/p73/abs2a/satz1: Überweisung an die Krankenfürsorgeeinrichtung.
* @nicht-modelliert 10008147/p73/abs2a/satz2: Grenze dieser Überweisung, Verrechnung zwischen den Stellen.
* @nicht-modelliert 10008147/p73/abs4: Überweisung der zusätzlichen Pensionsversicherung.
* @nicht-modelliert 10008147/p73/abs5: Vorschüsse und Schlüssel zwischen den Trägern (Verordnung).
* @nicht-modelliert 10008147/p74/abs1/satz1: Feste Monatsbeiträge; in `ASVG/Unfallversicherungsbeitrag`.
* @nicht-modelliert 10008147/p74/abs1/s1: Vervielfachung dieser Beträge; in `ASVG/Unfallversicherungsbeitrag`.
* @nicht-modelliert 10008147/p74/abs4: §§ 55, 59, 62, 64 bis 69 gelten entsprechend; dort gerechnet.
* @nicht-modelliert 10008147/p74/abs5: Beitrag der Unfallversicherungsanstalt, Finanzierung.
* @nicht-modelliert 10008147/p74/abs6/satz1: Pauschbetrag des Bundes, Finanzierung.
* @nicht-modelliert 10008147/p74/abs6/satz2: Jährliche Vervielfachung des Pauschbetrags.
* @nicht-modelliert 10008147/p74/abs6/satz3: Anmerkung mit den Beträgen.
* @nicht-modelliert 10008147/p31c/abs2/satz3: Rundung der Vervielfachung auf fünf Cent; der gerundete Betrag ist kundgemacht.
* @nicht-modelliert 10008147/p74/abs1/z1: Fester Monatsbeitrag; in `ASVG/Unfallversicherungsbeitrag`.
* @nicht-modelliert 10008147/p74/abs1/z2: Fester Monatsbeitrag; in `ASVG/Unfallversicherungsbeitrag`.
* @nicht-modelliert 10008147/p74/abs2/satz2: Beitragssatz durch die Satzung.
* @nicht-modelliert 10008147/p74/abs2a/satz2: Beitragssatz durch die Satzung.
* @nicht-modelliert 10008147/p447f/abs7/satz2: Höhe und jährliche Anpassung des Betrags je Verpflegstag; der Betrag ist Eingabe.
* @nicht-modelliert 10008147/p447f/abs7/satz3: Höhe und jährliche Anpassung des Betrags je Verpflegstag; der Betrag ist Eingabe.
* @nicht-modelliert 10008147/p447f/abs7/satz4: Höhe und jährliche Anpassung des Betrags je Verpflegstag; der Betrag ist Eingabe.
* @nicht-modelliert 10008147/p447f/abs7/satz5: Höhe und jährliche Anpassung des Betrags je Verpflegstag; der Betrag ist Eingabe.
* @nicht-modelliert 10008147/p447f/abs1/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/strich1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/strich2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/strich3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/strich4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs1/s1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs2/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs2/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs2/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z3/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z3/lita: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z3/litb: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z3/s1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs3/z4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs4a/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs4a/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs5/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs5/z1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs5/z2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs5/s1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs6/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs6/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs6a: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs7a/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs7a/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs7a/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs7a/satz4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs7a/satz5: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs8: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs9/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs9/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs9/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs9/satz4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs9/satz5: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs10/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs10/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/z1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/z2/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/z2/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/z2/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs11/z2/satz4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs12/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs12/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs12/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs13: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs14/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs14/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs14/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs15/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs15/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs15/satz3: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs15/satz4: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs16: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs17/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs17/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs18/satz1: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.
* @nicht-modelliert 10008147/p447f/abs18/satz2: Verrechnung zwischen Trägern, Fonds und Ländern, keine Folge für Versicherte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31c, 73, 74, 447f ASVG | `asvg_ecard_pension`, `asvg_pension_ohne_abkommen`, `asvg_spitalsbeitrag_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Beitraege31c73

open AustrianLawLean.ASVG

/-! ## § 31c: Service-Entgelt für die e-card -/

/-- Die Befreiungen des § 31c Abs 2 Z 1 bis 8. -/
inductive Befreiung where
  /-- Z 1: Waisenpension nach ASVG oder GSVG. -/
  | waisenpension
  /-- Z 3: Sonderunterstützung. -/
  | sonderunterstuetzung
  /-- Z 4: einkommensabhängige Rentenleistung nach KOVG, HVG oder Opferfürsorgegesetz. -/
  | kriegsOderHeeresrente
  /-- Z 5: Krankenversicherung der Kriegs- oder Heeresversorgungs-Hinterbliebenen. -/
  | hinterbliebeneKv
  /-- Z 6: Befreiung nach den Richtlinien nach § 30a Abs 1 Z 15. -/
  | richtlinien
  /-- Z 7: Versicherte nach § 8 Abs 1 Z 4. -/
  | versichert8Z4
  /-- Z 8: Versicherte nach § 8 Abs 1 Z 1 lit c. -/
  | versichert8Z1c
  deriving DecidableEq, Repr

/-- § 31c Abs 2: Service-Entgelt der versicherten Person in Cent für das Kalenderjahr; befreit (`befreiung` gesetzt) zahlt nichts.
    `none`, wenn für das Jahr kein Betrag belegt ist (vor 2027 und nach 2027). Für 2026 sagt § 810 Abs 4: Pensionsbeziehende zahlen keines.
    @key 10008147/p31c/abs2/satz1
    @key 10008147/p31c/abs2/satz4
    @key 10008147/p31c/abs2/z1
    @key 10008147/p31c/abs2/z3
    @key 10008147/p31c/abs2/z4
    @key 10008147/p31c/abs2/z5
    @key 10008147/p31c/abs2/z6
    @key 10008147/p31c/abs2/z7
    @key 10008147/p31c/abs2/z8 -/
def serviceEntgelt (jahr : Nat) (befreiung : Option Befreiung) : Option Nat :=
  if jahr < 2027 then none
  else (RezeptgebuehrAufwertung.serviceEntgeltCent jahr).map (fun b => if befreiung.isSome then 0 else b)

/-- Versicherungsstatus für die Einhebung (§ 31c Abs 3). -/
inductive Status where
  /-- Z 1: Dienst-, Lehr- oder Ausbildungsverhältnis. -/
  | beschaeftigt
  /-- Z 2: Leistungsbezug nach dem AlVG. -/
  | arbeitslos
  /-- Z 2a: Pflegekarenzgeld bei Vollzeitkarenz. -/
  | pflegekarenz
  /-- Z 3: selbstversichert (§§ 16, 19a), geringfügig, Kinderbetreuungsgeld, Krankengeld, Wochengeld, Rehabilitationsgeld,
      Familienzeitbonus. -/
  | beimKrankenversicherungstraeger
  /-- Z 3a: Pensionsbezug nach ASVG oder GSVG. -/
  | pension
  /-- Z 4: sonst. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wer das Entgelt einhebt. -/
inductive Einheber where
  | dienstgeber
  | arbeitsmarktservice
  | sozialministeriumservice
  | krankenversicherungstraeger
  | pensionsversicherungstraeger
  | krankenscheinStelle
  deriving DecidableEq, Repr

/-- § 31c Abs 3: Wer für welche Gruppe einhebt. Krankengeld, das zur Gänze oder Hälfte nach § 143 Abs 1 Z 3 ruht, und
    Rehabilitationsgeld in diesem Ruhen ordnet der Aufrufer unter `sonst` ein.
    @key 10008147/p31c/abs3/satz1
    @key 10008147/p31c/abs3/z1
    @key 10008147/p31c/abs3/z2
    @key 10008147/p31c/abs3/z2a
    @key 10008147/p31c/abs3/z3/satz1
    @key 10008147/p31c/abs3/z3/lita
    @key 10008147/p31c/abs3/z3/litb
    @key 10008147/p31c/abs3/z3/litc
    @key 10008147/p31c/abs3/z3/litd
    @key 10008147/p31c/abs3/z3/lite
    @key 10008147/p31c/abs3/z3/litf
    @key 10008147/p31c/abs3/z3/litg
    @key 10008147/p31c/abs3/z3a
    @key 10008147/p31c/abs3/z4 -/
def einheber : Status → Einheber
  | .beschaeftigt => .dienstgeber
  | .arbeitslos => .arbeitsmarktservice
  | .pflegekarenz => .sozialministeriumservice
  | .beimKrankenversicherungstraeger => .krankenversicherungstraeger
  | .pension => .pensionsversicherungstraeger
  | .sonst => .krankenscheinStelle

/-- § 31c Abs 3 Satz 1: Fällig am 15. November des vorangegangenen Jahres (Jahreszahl). -/
def faelligkeitsJahr (jahr : Nat) : Nat := jahr - 1

/-- § 31c Abs 5: Rückerstattung auf Antrag: bei Befreiten (Z 1) und bei sonst nicht Verpflichteten (Z 3) alles, bei mehrfacher
    Einhebung der über einen Betrag hinausgehende Teil (Z 4). `eingehoben` ist die Zahl der Einhebungen für das Jahr.
    @key 10008147/p31c/abs5/satz1
    @key 10008147/p31c/abs5/z1
    @key 10008147/p31c/abs5/z3
    @key 10008147/p31c/abs5/z4/satz1 -/
def rueckerstattung (betrag eingehoben : Nat) (befreit nichtVerpflichtet antrag : Bool) : Nat :=
  if !antrag then 0
  else if befreit || nichtVerpflichtet then betrag * eingehoben
  else betrag * eingehoben - betrag

theorem asvg_ecard_pension :
    serviceEntgelt 2027 none = some 2810 ∧ serviceEntgelt 2027 (some .waisenpension) = some 0 ∧
    serviceEntgelt 2026 none = none ∧ serviceEntgelt 2028 none = none ∧
    einheber .pension = .pensionsversicherungstraeger ∧ faelligkeitsJahr 2027 = 2026 := by decide

theorem asvg_ecard_faelle :
    einheber .beschaeftigt = .dienstgeber ∧ einheber .arbeitslos = .arbeitsmarktservice ∧
    einheber .pflegekarenz = .sozialministeriumservice ∧ einheber .beimKrankenversicherungstraeger = .krankenversicherungstraeger ∧
    einheber .sonst = .krankenscheinStelle ∧ rueckerstattung 2810 2 false false true = 2810 ∧
    rueckerstattung 2810 1 false false true = 0 ∧ rueckerstattung 2810 2 true false true = 5620 ∧
    rueckerstattung 2810 1 false true true = 2810 ∧ rueckerstattung 2810 2 true false false = 0 := by decide

/-! ## § 73: Krankenversicherungsbeitrag von der Pension -/

/-- Art der Leistung. -/
inductive Leistung where
  /-- Pension, Pensionssonderzahlung oder Übergangsgeld. -/
  | pensionOderUebergangsgeld
  /-- Waisenpension (ausgenommen). -/
  | waisenpension
  deriving DecidableEq, Repr

/-- Wo sich die Person ständig aufhält. -/
inductive Aufenthalt where
  | inland
  /-- Staat mit Übereinkommen, das Anspruch auf Sachleistungen zulasten der österreichischen Sozialversicherung gibt;
      `gegenteilBestimmt`: das Übereinkommen bestimmt anderes. -/
  | abkommensstaat (gegenteilBestimmt : Bool)
  | sonstwo
  deriving DecidableEq, Repr

/-- § 73 Abs 1 Schlussteil Satz 2: Zu den Pensionen zählen Kinderzuschüsse, Boni und Ausgleichszulagen (Cent).
    @key 10008147/p73/abs1/s1/satz2 -/
def bemessung (pension kinderzuschuss bonus ausgleichszulage : Nat) : Nat := pension + kinderzuschuss + bonus + ausgleichszulage

/-- § 73 Abs 1: Der Personenkreis. -/
inductive Personenkreis where
  /-- Z 1: §§ 8 Abs 1 Z 1 lit a, 572 Abs 4 oder 600 Abs 5 ASVG. -/
  | asvg
  /-- Z 2: § 1 Abs 1 Z 18 oder § 19 Abs 2 Z 2 B-KUVG; `krankenfuersorge`: nach § 2 Abs 1 Z 2 B-KUVG ausgenommen. -/
  | bkuvg (krankenfuersorge : Bool)
  /-- Keiner der beiden. -/
  | anderer
  deriving DecidableEq, Repr

/-- Der Hundertsatz in Promille am Auszahlungstag: 5,1 % vom 1. Jänner 2020 bis 31. Mai 2025 (RIS `NOR40216116`), 6 % seit
    1. Juni 2025 (`NOR40269463`); davor `none`. -/
def einbehaltPromille (tag : Grundlagen.Datum) : Option Nat :=
  if Grundlagen.Datum.lt tag ⟨2020, 1, 1⟩ then none
  else if Grundlagen.Datum.lt tag ⟨2025, 6, 1⟩ then some 51
  else some 60

/-- § 73 Abs 1 und 3: Einbehalt in Tausendsteln eines Cents von der Leistung samt Zuschüssen am Auszahlungstag `tag`; nichts bei
    Waisenpensionen und ohne Aufenthalt im Inland oder in einem Abkommensstaat. `none`: vor 2020, außerhalb des Personenkreises oder
    für die vom Landesrecht bestimmte Höhe der Krankenfürsorge.
    @key 10008147/p73/abs1/satz1
    @key 10008147/p73/abs1/z1
    @key 10008147/p73/abs1/z2
    @key 10008147/p73/abs1/s1/satz1
    @key 10008147/p73/abs1/s1/satz3
    @key 10008147/p73/abs3 -/
def einbehalt (l : Leistung) (bemessungCent : Nat) (a : Aufenthalt) (kreis : Personenkreis) (tag : Grundlagen.Datum) : Option Nat :=
  match einbehaltPromille tag with
  | none => none
  | some p =>
    if l = .waisenpension then some 0
    else
      match a with
      | .sonstwo => some 0
      | .abkommensstaat true => some 0
      | _ =>
        match kreis with
        | .asvg => some (bemessungCent * p)
        | .bkuvg false => some (bemessungCent * p)
        | _ => none

theorem asvg_pension_beitrag :
    einbehalt .pensionOderUebergangsgeld (bemessung 100000 2907 3000 20000) .inland .asvg ⟨2027, 1, 1⟩ = some 7554420 ∧
    einbehalt .pensionOderUebergangsgeld 100000 (.abkommensstaat false) (.bkuvg false) ⟨2025, 6, 1⟩ = some 6000000 ∧
    einbehalt .pensionOderUebergangsgeld 100000 .inland .asvg ⟨2025, 5, 31⟩ = some 5100000 ∧
    einbehalt .pensionOderUebergangsgeld 100000 .inland .asvg ⟨2020, 1, 1⟩ = some 5100000 ∧
    einbehalt .pensionOderUebergangsgeld 100000 .inland .asvg ⟨2019, 12, 31⟩ = none ∧
    einbehalt .waisenpension 100000 .inland .asvg ⟨2027, 1, 1⟩ = some 0 ∧
    einbehalt .pensionOderUebergangsgeld 100000 (.abkommensstaat true) .asvg ⟨2027, 1, 1⟩ = some 0 ∧
    einbehalt .pensionOderUebergangsgeld 100000 .inland (.bkuvg true) ⟨2027, 1, 1⟩ = none ∧
    einbehalt .pensionOderUebergangsgeld 100000 .inland .anderer ⟨2027, 1, 1⟩ = none := by decide

/-- Befund: Ohne ständigen Aufenthalt im Inland und ohne Übereinkommen wird nichts einbehalten. -/
theorem asvg_pension_ohne_abkommen (l : Leistung) (b : Nat) (k : Personenkreis) :
    einbehalt l b .sonstwo k ⟨2027, 1, 1⟩ = some 0 := by
  cases l <;> rfl

/-! ## § 74: Beiträge mit Satzung in der Unfallversicherung -/

/-- § 74 Abs 2 und 2a: Die feste kalendertägliche Beitragsgrundlage der nach § 8 Abs 1 Z 3 lit c, f und m Teilversicherten
    liegt zwischen 2,18 Euro und der Höchstbeitragsgrundlage (je Tag in Cent).
    @key 10008147/p74/abs2/satz1
    @key 10008147/p74/abs2a/satz1 -/
def grundlageZulaessig (grundlage hbgTag : Nat) : Bool := decide (218 ≤ grundlage) && decide (grundlage ≤ hbgTag)

theorem asvg_grundlage_74 :
    grundlageZulaessig 218 24700 = true ∧ grundlageZulaessig 217 24700 = false ∧ grundlageZulaessig 24700 24700 = true ∧
    grundlageZulaessig 24701 24700 = false := by decide

/-- § 74 Abs 3: Die Beiträge trägt je nach Gruppe eine andere Stelle zur Gänze. -/
inductive Teilversicherte where
  /-- Z 1: selbständig erwerbstätig nach lit a. -/
  | selbstaendig
  /-- Z 2: Teilnehmer und Lehrende beruflicher Ausbildungslehrgänge (lit c). -/
  | lehrgang
  /-- Z 2: Volontäre (lit c). -/
  | volontaer
  /-- Z 2: in einer Einrichtung der medizinischen Rehabilitation oder Gesundheitsvorsorge Untergebrachte (lit c). -/
  | rehaEinrichtung
  /-- Z 3: Versicherungsvertreter, Senioren- und Behindertenvertreter (lit e). -/
  | versicherungsvertreter
  /-- Z 4: Organe der beruflichen Vertretungen (lit g). -/
  | organeInteressenvertretung
  /-- Z 5: lit j. -/
  | litJ
  /-- Z 6: Beschäftigungstherapie (lit m). -/
  | beschaeftigungstherapie
  deriving DecidableEq, Repr

/-- Wer den Beitrag zur Gänze trägt. -/
inductive Traeger where
  | versicherter
  | lehrgangsveranstalter
  | betriebsinhaber
  | versicherungstraeger
  | interessenvertretung
  | bund
  | einrichtungstraeger
  deriving DecidableEq, Repr

/-- @key 10008147/p74/abs3/satz1
    @key 10008147/p74/abs3/z1
    @key 10008147/p74/abs3/z2
    @key 10008147/p74/abs3/z3
    @key 10008147/p74/abs3/z4
    @key 10008147/p74/abs3/z5
    @key 10008147/p74/abs3/z6 -/
def beitragstraeger : Teilversicherte → Traeger
  | .selbstaendig => .versicherter
  | .lehrgang => .lehrgangsveranstalter
  | .volontaer => .betriebsinhaber
  | .rehaEinrichtung => .einrichtungstraeger
  | .versicherungsvertreter => .versicherungstraeger
  | .organeInteressenvertretung => .interessenvertretung
  | .litJ => .bund
  | .beschaeftigungstherapie => .einrichtungstraeger

theorem asvg_beitragstraeger_74 :
    beitragstraeger .selbstaendig = .versicherter ∧ beitragstraeger .lehrgang = .lehrgangsveranstalter ∧
    beitragstraeger .volontaer = .betriebsinhaber ∧ beitragstraeger .rehaEinrichtung = .einrichtungstraeger ∧
    beitragstraeger .versicherungsvertreter = .versicherungstraeger ∧
    beitragstraeger .organeInteressenvertretung = .interessenvertretung ∧ beitragstraeger .litJ = .bund ∧
    beitragstraeger .beschaeftigungstherapie = .einrichtungstraeger := by decide

/-! ## § 447f Abs 7: Kostenbeitrag bei Anstaltspflege Angehöriger -/

/-- Wer im Spital liegt und warum (§ 447f Abs 7). -/
structure Aufnahme where
  /-- Angehörige einer versicherten Person (nach dem ASVG) oder Versicherte nach dem BSVG. -/
  angehoerigerOderBsvg : Bool
  ambulant : Bool
  /-- Anstaltspflege aus dem Versicherungsfall der Mutterschaft. -/
  mutterschaft : Bool
  /-- Organspende (§ 120a ASVG, § 76a, § 80 Abs 3 lit b, d und g BSVG). -/
  organspende : Bool
  alter : Nat
  deriving DecidableEq, Repr

/-- Die Zahl der Tage, für die noch ein Beitrag fällig ist: höchstens vier Wochen (28 Tage) je Kalenderjahr, unter 18, bei
    Mutterschaft, Organspende und ambulant nichts. Der eigene Aufenthalt der versicherten Person fällt nicht darunter.
    @key 10008147/p447f/abs7/satz1
    @key 10008147/p447f/abs7/satz6
    @key 10008147/p447f/abs7/z1
    @key 10008147/p447f/abs7/z2
    @key 10008147/p447f/abs7/z3
    @key 10008147/p447f/abs7/z4 -/
def beitragstage (a : Aufnahme) (schonTage tage : Nat) : Nat :=
  if a.angehoerigerOderBsvg && !a.ambulant && !a.mutterschaft && !a.organspende && decide (18 ≤ a.alter) then
    KAKuG.Kostenbeitrag.einhebbareTage tage schonTage
  else 0

/-- § 447f Abs 7: Beitrag in Cent: beitragspflichtige Tage mal Tagessatz (Eingabe, auf volle 10 Cent gerundet). -/
def spitalsbeitrag (a : Aufnahme) (schonTage tage tagessatz : Nat) : Nat := beitragstage a schonTage tage * tagessatz

theorem asvg_spitalsbeitrag_vier_wochen :
    beitragstage ⟨true, false, false, false, 30⟩ 0 40 = 28 ∧ beitragstage ⟨true, false, false, false, 30⟩ 27 10 = 1 ∧
    beitragstage ⟨true, false, false, false, 30⟩ 28 10 = 0 ∧ beitragstage ⟨true, false, false, false, 18⟩ 0 5 = 5 ∧
    beitragstage ⟨true, false, false, false, 17⟩ 0 5 = 0 ∧ beitragstage ⟨false, false, false, false, 30⟩ 0 5 = 0 ∧
    beitragstage ⟨true, true, false, false, 30⟩ 0 5 = 0 ∧ beitragstage ⟨true, false, true, false, 30⟩ 0 5 = 0 ∧
    beitragstage ⟨true, false, false, true, 30⟩ 0 5 = 0 ∧
    spitalsbeitrag ⟨true, false, false, false, 30⟩ 0 5 1000 = 5000 := by decide

end AustrianLawLean.ASVG.Beitraege31c73
