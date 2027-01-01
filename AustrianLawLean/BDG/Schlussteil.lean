import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Übergangs- und Schlussbestimmungen (§§ 232 bis 286 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. BDG 1979, Gesetzesnummer `10008470`: § 232 (`NOR40093621`),
§ 233 (`NOR40133748`), § 233a (`NOR40274195`), § 233b (`NOR40133776`), § 234 (`NOR40265565`), § 235 (`NOR40060980`),
§ 236 (`NOR12107915`), § 237 (`NOR40212025`), § 240a (`NOR40047460`), § 241 (`NOR12112548`), § 241a (`NOR40145357`),
§ 241b (`NOR12114499`), § 242 (`NOR40125346`), § 243 (`NOR40230043`), § 244 (`NOR12111010`), § 244a (`NOR40230044`),
§ 245 (`NOR40230045`), § 246 (`NOR12107920`), § 247 (`NOR40206371`), § 247b (`NOR40034506`), § 247d (`NOR12112551`),
§ 247e (`NOR40047467`), § 247f (`NOR40034481`), § 248 (`NOR40206372`), § 248a (`NOR40139773`), § 248b (`NOR40072457`),
§ 248c (`NOR40139794`), § 248d (`NOR40250382`), § 249a (`NOR40230047`), § 249b (`NOR40274196`), § 249c (`NOR40230049`),
§ 249d (`NOR12116441`), § 249e (`NOR40230050`), § 251 (`NOR12114507`), § 252 (`NOR12111017`), § 253a (`NOR40230065`),
§ 255 (`NOR40139288`), § 256 (`NOR40230074`), § 257 (`NOR40047469`), § 258 (`NOR40230067`), § 259 (`NOR40171916`),
§ 260 (`NOR40010573`), § 261 (`NOR40034485`), § 263 (`NOR12107944`), § 264 (`NOR40047471`), § 265 (`NOR12107946`),
§ 267 (`NOR12111019`), § 270 (`NOR12107951`), § 271 (`NOR12116574`), § 272 (`NOR40171917`), § 273 (`NOR40274194`),
§ 274 (`NOR40212030`), § 278 (`NOR12117346`), § 279 (`NOR40274158`), § 281 (`NOR40185519`), § 283 (`NOR40133752`),
§ 284 (`NOR40277171`), § 285 (`NOR40031144`), § 286 (`NOR12117354`).
Personenkreis: Beamtinnen und Beamte des Bundes, soweit die Funktion nichts anderes nennt. Nicht modellierte Regeln stehen
unten; die Ruhestandsregeln stehen in `BDG.Langzeitruhestand`, die Optionen in `BDG.Optionen`.

Zitate:
* **§ 241 Abs 1 Satz 1 BDG:** „Zeiten einer Herabsetzung der regelmäßigen Wochendienstzeit, die nach § 50a in einer vor dem 1. Juli 1997
  geltenden Fassung gewährt worden sind, sind auf die Obergrenze nach § 50a Abs. 3 anzurechnen.“
* **§ 243 Abs 7 Satz 1 BDG:** „Die Aufzeichnungen über Belehrungen oder Ermahnungen, die vor dem 1. Juli 2015 erteilt wurden, sind nur auf
  Antrag der Beamtin oder des Beamten zu vernichten oder zu löschen.“ (gerechnet in `BDG.DisziplinarVerfahren`)
* **§ 259 BDG:** „Die §§ 91 bis 135 sind auf die dem Anwendungsbereich des HDG 2014, unterliegenden Beamten, die nach § 61 Abs. 15 WG 2001
  zur Ausübung einer Unteroffiziersfunktion herangezogen sind, nicht anzuwenden.“
* **§ 272 BDG:** „Die §§ 91 bis 135 sind auf die dem Anwendungsbereich des HDG 2014 unterliegenden Berufsoffiziere nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Bestimmungen wurde keine Rechtsprechung abgefragt.

## Befunde

* **Soldatische Disziplinarsachen (`bdg_disziplinarrecht_bei_hdg`):** Für die nach § 61 Abs 15 WG 2001 zu Unteroffiziersaufgaben herangezogenen
  Beamten und für Berufsoffiziere, die dem Heeresdisziplinargesetz unterliegen, gelten die §§ 91 bis 135 BDG nicht.

**Annahmen:** Zeiten sind ganze Monate und Tage.

**Mutation:** Alle gültigen Mutanten sind getötet.

## Nicht modelliert

@nicht-modelliert p232: Außerkrafttreten alter Gesetze, ohne Anwendungsfall
@nicht-modelliert p233: Geltung des § 75a Abs 2 Z 2 lit e für nach 2004 angetretene Karenzurlaube: die alten Fälle sind beendet
@nicht-modelliert p233a: Fristen der Dienstausweise (Ende 2006 und 2008) und des Antrags nach Abs 2 (Ende 2006) sind abgelaufen
@nicht-modelliert p233b: Verfahren, die vor 2012 eingeleitet wurden, nach dem damaligen Recht: Folge nur für alte anhängige Verfahren
@nicht-modelliert p234/abs1: Fortgeltung der Prüfungsvorschriften der Anlage 2 bis zu neuen Verordnungen; Inhalt nicht gelesen
@nicht-modelliert p234/abs2: Gleichsetzung alter und neuer Dienstprüfung bei § 33 Abs 8, Verweis
@nicht-modelliert p234/abs3: Ersatzerfordernisse bis zu neuen Verordnungen nach § 24 Abs 5, Ausbildungsrecht (Paket 8)
@nicht-modelliert p234/abs4/satz2: Aufhebungsvermerk
@nicht-modelliert p234/abs6: Fortgeltung der Grundausbildungsverordnungen, Ausbildungsrecht
@nicht-modelliert p235: Nachweis alter Hochschulabschlüsse für die Anlage 1 (Paket 8)
@nicht-modelliert p236: Alte Anstellungserfordernisse gelten weiter; die Fristen bis Ende 1980 sind abgelaufen
@nicht-modelliert p237: Arbeitsplätze von Fachexperten nach Anlage 1: Organisation, kein Anspruch
@nicht-modelliert p240a: Universitätstätigkeiten als Nebentätigkeit, Verweis auf § 37
@nicht-modelliert p241/abs2: Fortgeltung alten Rechts für Herabsetzungen, die vor Mitte 1997 gewährt wurden; abgeschlossen
@nicht-modelliert p241a/abs1: Karenzurlaube nach der Fassung vor Juli 1997: fast ausnahmslos beendet; alte Fassung nicht gelesen
@nicht-modelliert p241a/abs2: Fassung 2001 des § 75a Abs 2 Z 2 für damals beendete Karenzurlaube, verbraucht
@nicht-modelliert p241a/abs3: Antragsfrist bis 30. Juni 2002, abgelaufen
@nicht-modelliert p241a/abs4/satz2: Nichtanwendung des § 22b Abs 5 GehG auf alte Karenzurlaube, Gehaltsrecht
@nicht-modelliert p241b: Umwandlung eines Karenzurlaubs in eine Außerdienststellung ab Juli 1997, verbraucht
@nicht-modelliert p242/abs1: Anwendung der Fassung 2007 der §§ 65 Abs 7 und 67 auf neue Dienstverhältnisse; spätere Fassungen folgen
@nicht-modelliert p242/abs2: Wahrung des Urlaubsausmaßes von 240 Stunden: nach der Fassung bis Ende 2010 setzte es 25 Jahre Dienstalter voraus; wer das bis 2010 erreicht hat, ist heute über 43 und hat nach § 65 Abs 1 ohnehin 240 Stunden
@nicht-modelliert p242/abs3: Wie Abs 2 für die Jahre 2011 bis 2013; die Fassung von lit b bis Ende 2009 wurde nicht gelesen
@nicht-modelliert p243/abs1: Anhängige Disziplinarverfahren von 2020, Übergang der Zuständigkeit; abgeschlossener Übergang
@nicht-modelliert p243/abs2: Senatsbildung für das Jahr 2020
@nicht-modelliert p243/abs3: Rechtskunde der Disziplinaranwältin oder des Disziplinaranwalts des BMI, Organisation
@nicht-modelliert p243/abs4: Bewerbungen aus Disziplinarkommissionen bis 2020, verbraucht
@nicht-modelliert p243/abs5: Ablehnung solcher Bewerbungen, verbraucht
@nicht-modelliert p243/abs6: Kenntnisse der Senatsvorsitzenden für BMI und BMF, Bestellungsvoraussetzung
@nicht-modelliert p243/abs7/satz2: Vernichtung der Schriftstücke zum Antrag, Folge des Antrags
@nicht-modelliert p243/abs8: Ende der Amtszeit nebenberuflicher Mitglieder am 31. Dezember 2025, abgelaufen
@nicht-modelliert p244: Stichtage für Ernennungen 1995 bis 1998 verbraucht; Amtstitel-Wahrung und Richtverwendungs-Stichtag ohne Rechtsfolge für neue Fälle
@nicht-modelliert p244a: Grundausbildung der Fernmeldebehörde bis zu eigenen Vorschriften
@nicht-modelliert p245: wie § 244 für den Exekutivdienst; Fortgeltung der §§ 145a und 264 bis zu Verordnungen
@nicht-modelliert p246: Erfordernis für W 2 des Jahres 1978, Personen heute nicht mehr im Dienst
@nicht-modelliert p247: Überleitungen 1995 bis 2017 erfolgt; Titelrechte und Verwendungsbezeichnungen
@nicht-modelliert p247b: Universitäts- und Hochschulpersonal nach altem Recht
@nicht-modelliert p247d: § 160 Abs 2 bei Freistellungen ab Juli 1997, Verweis (Paket 5)
@nicht-modelliert p247e: Überleitungen an Universitäten 1997 und 1998
@nicht-modelliert p247f: Überleitung an Universitäten der Künste
@nicht-modelliert p248: Lehrerverwendungsgruppen 2002, Ersatzerfordernisse und Verfahren alter Ausschreibungen; Abs 5 bis 8 betreffen alte Rahmenzeiten und schulfeste Stellen
@nicht-modelliert p248a: Ernennungserfordernisse der Anlage 1 und Fristen bis 2017, abgelaufen
@nicht-modelliert p248b/abs2/satz2: Dienstzuteilung zur Fachhochschule: für deren Bedienstete geltende Bestimmungen, Verweis ohne Inhalt
@nicht-modelliert p248b/abs3: Umrechnung der Unterrichtseinheiten und Abgeltung durch den Rechtsträger
@nicht-modelliert p248b/abs4/satz4: Anpassung des Deckungsbeitrags an künftige Pensionsbeitragssätze
@nicht-modelliert p248c: Zuordnung der Lehrpersonen an Pädagogischen Hochschulen zum 1. Oktober 2013, erfolgt
@nicht-modelliert p248d: Alte Fassungen der §§ 207e, 207h und 207f für alte Bewerbungen und Ernennungen; im Lehrerpaket behandelt (Paket 6)
@nicht-modelliert p249a: Besoldungsgruppe der Fernmeldebehörde und Bezeichnungen; Option nach Abs 3 verweist auf § 254
@nicht-modelliert p249b: Ernennungserfordernisse und Verwendungszeiten der Fernmeldebehörde (Anlage 1)
@nicht-modelliert p249c: Amtstiteltabelle, Titelrechte ohne Rechtsfolge
@nicht-modelliert p249d: Befristete Ernennungen auf Planstellen der Funktionsgruppe S der Fernmeldebehörde, wie die Regeln des Paket 5
@nicht-modelliert p249e: Nominierungsrechte der Personalvertretung in der Fernmeldebehörde
@nicht-modelliert p251: Krankenpflege: Einreihung 1991 und Sonderausbildungen bis 1995, abgelaufen
@nicht-modelliert p252: Verwendungsgruppen der alten Schemata, Begriff
@nicht-modelliert p253a: Gleichstellung von Post- und Telegraphenzeiten, Begriff
@nicht-modelliert p255: Amtstiteltabellen, ohne Rechtsfolge
@nicht-modelliert p256: Verwendungsbezeichnungen, ohne Rechtsfolge; die Anmerkung zum RIS-Text betrifft eine nicht durchgeführte Ersetzung
@nicht-modelliert p257: Sinngemäße Anwendung der Hochschullehrerbestimmungen auf wissenschaftliches Personal (Paket 5)
@nicht-modelliert p258: Nominierungsrechte der Personalvertretung im PTA-Bereich
@nicht-modelliert p260: Verwendungsgruppen der Wachebeamten, Begriff
@nicht-modelliert p261/abs1: Aufhebungsvermerk
@nicht-modelliert p261/abs2: Erfordernis für W 2 des Jahres 1978, Personen heute nicht mehr im Dienst
@nicht-modelliert p261/abs4: Verweis auf § 144 mit Gleichsetzung der Verwendungsgruppen (Paket 5)
@nicht-modelliert p263: Verweis auf § 145 für Wachebeamte (Paket 5)
@nicht-modelliert p264: Amtstitel der Wachebeamten und Verweis auf § 145a
@nicht-modelliert p267: Verwendungsgruppen der Berufsoffiziere, Begriff
@nicht-modelliert p270: Definitivstellung der Berufsoffiziere (Präsenzdienst, drei statt zwei Jahre): Ernennungen gibt es seit 1998 nur mehr für Angehörige, die längst definitiv sind
@nicht-modelliert p271: Amtstitel und Verweis auf § 152
@nicht-modelliert p273: Besoldungsgruppe der Schul- und Fachinspektoren: Ernennungen nur mehr mit Vorschlägen bis Ende 2018; Aufgaben und Organisation (Paket 6)
@nicht-modelliert p274: Amtstitel, ohne Rechtsfolge
@nicht-modelliert p278: Begriffe Dienststelle, Zentralstelle, Ressort
@nicht-modelliert p279: Mitwirkung der Bundesregierung gilt nicht für oberste Organe, Organisation
@nicht-modelliert p281/abs4: Verordnungsermächtigung
@nicht-modelliert p283: Lehrer der Heereslogistikschule und forstliche Ausbildungsstätten, Verweis auf Lehrerrecht
@nicht-modelliert p284: Inkrafttreten; die Übergangsregeln mit eigener Rechtsfolge stehen in den jeweiligen Modulen
@nicht-modelliert p285: Verweise auf andere Gesetze in der jeweils geltenden Fassung; UniStG und AStG in bestimmten Fassungen
@nicht-modelliert p286: Vollziehung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232 bis 286 BDG (Nachsicht, Herabsetzungszeiten, Disziplinarrecht bei Soldaten, Leistungsfeststellung, Ausbildung, Fachhochschulzuweisung) | `bdg_disziplinarrecht_bei_hdg`, `bdg_alte_herabsetzungen_zaehlen`, `bdg_dienstpruefung_zulassung`

namespace AustrianLawLean.BDG.Schlussteil

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum

/-- § 234 Abs 4 Satz 1: Gilt eine Nachsicht von Ernennungs- oder Definitivstellungserfordernissen auch für spätere Ernennungen und eine
    spätere Definitivstellung? Ja, wenn sie bis zum 31. August 2002 erteilt wurde (§ 4 Abs 4 oder 5, § 12 Abs 6 der alten
    Fassung); sonst sagt der Satz nichts.
    @key p234/abs4/satz1 -/
def nachsichtGiltWeiter (altesRecht : Bool) (erteilt : Datum) : Wertung :=
  if altesRecht && le erteilt ⟨2002, 8, 31⟩ then .ja else .offen

/-- Eine Herabsetzung nach § 50a alter Fassung (gewährt vor dem 1. Juli 1997). -/
structure Herabsetzung where
  /-- Monate. -/
  monate : Nat
  /-- Tag der Gewährung. -/
  gewaehrtAm : Datum
  /-- Zur Betreuung eines eigenen, Wahl-, Pflege- oder unterhaltenen Kindes im Haushalt. -/
  zurKindbetreuung : Bool
  deriving DecidableEq, Repr

/-- § 241 Abs 1: Die auf die Obergrenze des § 50a Abs 3 anzurechnenden Monate: alle alten Herabsetzungen, außer die zur
    Kindbetreuung, die vor Ablauf des 30. Juni 1991 gewährt wurden.
    @key p241/abs1/satz1, p241/abs1/satz2 -/
def anzurechnendeMonate (alte : List Herabsetzung) : Nat :=
  ((alte.filter fun h => !(h.zurKindbetreuung && le h.gewaehrtAm ⟨1991, 6, 30⟩)).map (·.monate)).sum

/-- Wer dem Heeresdisziplinargesetz unterliegt. -/
inductive Gruppe where
  /-- Beamte, die nach § 61 Abs 15 WG 2001 zur Unteroffiziersfunktion herangezogen sind. -/
  | unteroffizier
  /-- Berufsoffiziere. -/
  | berufsoffizier
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- §§ 259 und 272: Gelten die §§ 91 bis 135 BDG? Nicht, wenn die Person dem HDG 2014 unterliegt und Unteroffiziersfunktion ausübt
    oder Berufsoffizier ist. Unterliegt sie dem HDG nicht, steht die Bestimmung nicht entgegen; bei anderen, die dem HDG
    unterliegen, sagen die beiden Paragrafen nichts.
    @key p259/t1, p272/t1 -/
def bdgDisziplinarrecht (unterliegtHdg : Bool) (g : Gruppe) : Wertung :=
  if !unterliegtHdg then .ja
  else match g with
    | .andere => .offen
    | _ => .nein

/-- § 265: Ist eine Leistungsfeststellung nach § 81 Abs 1 Z 1 oder 2 abweichend von § 83 Abs 1 in jedem Kalenderjahr zulässig?
    Für Wachebeamte W 2 der Dienststufe 1 (mit dem Personenkreis des § 140 Abs 4 GehG), der Dienststufe 2 und der Dienststufe 3
    ohne Dienstklasse V; sonst regelt der Paragraf nichts.
    @key p265/t1/satz1, p265/z1, p265/z2, p265/z3 -/
def jaehrlicheFeststellung (wacheW2 : Bool) (dienststufe : Nat) (personenkreis140 dienstklasseV : Bool) : Wertung :=
  if wacheW2 && ((dienststufe == 1 && personenkreis140) || dienststufe == 2 || (dienststufe == 3 && !dienstklasseV)) then .ja
  else .offen

/-- Wer die Ausbildungsvorschriften in Anspruch nimmt. -/
inductive Anwaerter where
  /-- Bundesbedienstete, die nicht Beamte sind, mit angestrebter Planstelle eines Bundesbeamten. -/
  | bundesbedienstet (strebtPlanstelleAn : Bool)
  /-- Zeitsoldaten und Personen im Ausbildungsdienst, die eine der Ausbildungen des Abs 2 anstreben. -/
  | zeitsoldat (strebtAusbildungNachAbs2An : Bool)
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 281 Abs 1 und 2: Gelten die Bestimmungen über die dienstliche Ausbildung auch für diese Person? Für andere sagt der Paragraf
    nichts.
    @key p281/abs1, p281/abs2/satz1, p281/abs2/z1/satz1, p281/abs2/z1/litb, p281/abs2/z1/litc, p281/abs2/z2 -/
def ausbildungsregelnGelten : Anwaerter → Wertung
  | .bundesbedienstet true => .ja
  | .zeitsoldat true => .ja
  | _ => .offen

/-- § 281 Abs 3: Sind Landes- oder Gemeindebedienstete zu einer Dienstprüfung zuzulassen?
    @key p281/abs3/satz1, p281/abs3/z1, p281/abs3/z2, p281/abs3/z3 -/
def dienstpruefungZulassen (erfuelltLandesVoraussetzungen fuerVerwendungVorgeschrieben zwingendAndereKommission : Bool) : Bool :=
  erfuelltLandesVoraussetzungen && fuerVerwendungVorgeschrieben && !zwingendAndereKommission

/-- § 248b Abs 1: Darf die Zentralstelle die Lehrperson einem Fachhochschul-Studiengang zuweisen? Nur aus organisatorischen Gründen,
    wenn kein Beschäftigungsverhältnis zum Rechtsträger eingegangen wird und Lehrperson und Rechtsträger zustimmen.
    @key p248b/abs1/satz1, p248b/abs1/satz2 -/
def fachhochschulZuweisung (verwendungsgruppeL2L1LPA organisatorischNotwendig keinBeschaeftigungsverhaeltnis zustimmungLehrer
    zustimmungTraeger : Bool) : Bool :=
  verwendungsgruppeL2L1LPA && organisatorischNotwendig && keinBeschaeftigungsverhaeltnis && zustimmungLehrer && zustimmungTraeger

/-- Die Form der Verwendung an der Fachhochschule. -/
inductive Verwendungsform where
  /-- Bei ausschließlicher Beschäftigung am Studiengang. -/
  | dienstzuteilung
  /-- Sonst. -/
  | mitverwendung
  deriving DecidableEq, Repr

/-- § 248b Abs 2 Satz 1: Bei ausschließlicher Beschäftigung am Studiengang Dienstzuteilung, sonst Mitverwendung.
    @key p248b/abs2/satz1 -/
def verwendungsform (ausschliesslich : Bool) : Verwendungsform := if ausschliesslich then .dienstzuteilung else .mitverwendung

/-- § 248b Abs 4 Satz 2 und 3: Der Beitrag zur Deckung des Pensionsaufwandes: 31,8 % des zu ersetzenden Aufwandes an Aktivbezügen,
    abzüglich der einbehaltenen Pensionsbeiträge. Satz 1: Der Rechtsträger ersetzt den Aktivitätsaufwand samt Nebenkosten.
    @key p248b/abs4/satz1, p248b/abs4/satz2, p248b/abs4/satz3 -/
def pensionsbeitragFachhochschule (aktivbezuegeCent einbehaltenCent : Nat) : Rat :=
  (aktivbezuegeCent : Rat) * 318 / 1000 - einbehaltenCent

/-- Beispiele zur Nachsicht. -/
example : nachsichtGiltWeiter true ⟨2002, 8, 31⟩ = .ja ∧ nachsichtGiltWeiter true ⟨2002, 9, 1⟩ = .offen ∧
    nachsichtGiltWeiter false ⟨2000, 1, 1⟩ = .offen := by decide

/-- Beispiele: Kindbetreuung bis 30. Juni 1991 zählt nicht, ab 1. Juli 1991 zählt sie; ohne Kindbetreuung zählt auch die alte. -/
theorem bdg_alte_herabsetzungen_zaehlen :
    anzurechnendeMonate [⟨12, ⟨1991, 6, 30⟩, true⟩] = 0 ∧ anzurechnendeMonate [⟨12, ⟨1991, 7, 1⟩, true⟩] = 12 ∧
    anzurechnendeMonate [⟨12, ⟨1990, 1, 1⟩, false⟩] = 12 ∧
    anzurechnendeMonate [⟨5, ⟨1990, 1, 1⟩, true⟩, ⟨7, ⟨1992, 1, 1⟩, true⟩, ⟨11, ⟨1996, 1, 1⟩, false⟩] = 18 := by decide

/-- § 259 und § 272 an den Fällen. -/
theorem bdg_disziplinarrecht_bei_hdg :
    bdgDisziplinarrecht true .unteroffizier = .nein ∧ bdgDisziplinarrecht true .berufsoffizier = .nein ∧
    bdgDisziplinarrecht true .andere = .offen ∧ bdgDisziplinarrecht false .berufsoffizier = .ja := by decide

/-- Jährliche Leistungsfeststellung der Wachebeamten. -/
example : jaehrlicheFeststellung true 1 true false = .ja ∧ jaehrlicheFeststellung true 1 false false = .offen ∧
    jaehrlicheFeststellung true 2 false true = .ja ∧ jaehrlicheFeststellung true 3 false false = .ja ∧
    jaehrlicheFeststellung true 3 false true = .offen ∧ jaehrlicheFeststellung true 4 true false = .offen ∧
    jaehrlicheFeststellung false 2 true false = .offen := by decide

/-- Ausbildung und Dienstprüfung. -/
theorem bdg_dienstpruefung_zulassung :
    ausbildungsregelnGelten (.bundesbedienstet true) = .ja ∧ ausbildungsregelnGelten (.bundesbedienstet false) = .offen ∧
    ausbildungsregelnGelten (.zeitsoldat true) = .ja ∧ ausbildungsregelnGelten (.zeitsoldat false) = .offen ∧
    ausbildungsregelnGelten .andere = .offen ∧
    dienstpruefungZulassen true true false = true ∧ dienstpruefungZulassen false true false = false ∧
    dienstpruefungZulassen true false false = false ∧ dienstpruefungZulassen true true true = false := by decide

/-- Fachhochschule. -/
example : fachhochschulZuweisung true true true true true = true ∧ fachhochschulZuweisung false true true true true = false ∧
    fachhochschulZuweisung true false true true true = false ∧ fachhochschulZuweisung true true false true true = false ∧
    fachhochschulZuweisung true true true false true = false ∧ fachhochschulZuweisung true true true true false = false ∧
    verwendungsform true = .dienstzuteilung ∧ verwendungsform false = .mitverwendung := by decide

/-- 31,8 % von 100 000 Cent abzüglich 12 000: 19 800. -/
example : pensionsbeitragFachhochschule 100000 12000 = 19800 := by decide +kernel

end AustrianLawLean.BDG.Schlussteil
