import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Schutzbestimmungen (§§ 69 bis 71b GewO 1994)

Schutzregeln für die Gewerbeausübung: wann eine fachkundige Person beschäftigt sein muss, wann die Bezirksverwaltungsbehörde Maßnahmen vorschreiben darf, gefährliche Arbeiten, Maschinen mit Gefahren und
die Begriffe zum Stand der Technik und zum Umweltschutz.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 69 (`NOR40172604`) seit 10. Juli 2015, § 69a (`NOR12082325`) seit 19. März 1994,
§ 70 (`NOR40032593`) seit 1. August 2002, § 71 (`NOR40248266`) seit 28. April 2023, § 71a (`NOR40152929`) seit 12. Juli 2013, § 71b (`NOR40194276`) seit 18. Juli 2017. Vor dem Beginn der jeweiligen
Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 69 GewO** (`NOR40172604`):
  * § 69 Abs 1 Satz 3: „Gewerbetreibende haben in jenen Betriebsstätten, in denen das Gewerbe der Augenoptiker, Hörgeräteakustiker, Bandagisten, Orthopädietechniker, Orthopädieschuhmacher, Zahntechniker, Friseure und Perückenmacher, Masseure, Kosmetiker (Schönheitspfleger) oder Fußpfleger ausgeübt wird und in denen sie nicht selbst überwiegend tätig sind, einen fachkundigen Arbeitnehmer, der nach den Bestimmungen des Sozialversicherungsrechtes voll versicherungspflichtig ist, hauptberuflich zu beschäftigen.“
  * § 69 Abs 1 Satz 4: „Soweit durch Verordnung nicht anderes festgelegt ist, ist eine Person jedenfalls dann als fachkundig anzusehen, wenn sie die Lehrabschlußprüfung in dem Lehrberuf erfolgreich abgelegt hat, der dem in der Betriebsstätte ausgeübten Gewerbe entspricht.“
  * § 69 Abs 1 Satz 6: „Die Verpflichtung zur Beschäftigung eines fachkundigen Arbeitnehmers besteht ab 1. Jänner 1996.“
  * § 69 Abs 3: „Die Bestimmungen der Abs. 1 und 2 gelten nicht auf den Gebieten des Gesundheitswesens, der Nahrungsmittelkontrolle, der Arzneimittelkontrolle, des Giftwesens sowie des Arbeitnehmerschutzes.“
  * § 69 Abs 4: „Die Bezirksverwaltungsbehörde kann erforderlichenfalls einem Gewerbetreibenden Maßnahmen im Sinne des Abs. 1 mit Bescheid auftragen, wenn diesbezüglich keine Regelung in einer Verordnung gemäß Abs. 1 erlassen worden ist.“
  * § 69 Abs 5: „Die Bezirksverwaltungsbehörde kann auf Antrag von den Bestimmungen einer Verordnung gemäß Abs. 1 abweichende Maßnahmen im Sinne des Abs. 1 mit Bescheid zulassen, wenn hiedurch der gleiche Schutz erreicht wird.“
  * § 69 Abs 6: „Beziehen sich die Maßnahmen, die gemäß Abs. 4 mit Bescheid aufgetragen oder gemäß Abs. 5 mit Bescheid zugelassen werden sollen, nur auf die Gewerbeausübung in einer weiteren Betriebsstätte, so ist zur Erlassung der Bescheide gemäß Abs. 4 oder 5 die für die weitere Betriebsstätte zuständige Bezirksverwaltungsbehörde berufen.“
* **§ 69a GewO** (`NOR12082325`):
  * § 69a: „Belastungen der Umwelt, die durch Verordnungen gemäß § 69 Abs. 1, § 76 Abs. 1 und § 82 Abs. 1 zu vermeiden sind, sind jedenfalls solche nachteiligen Einwirkungen, die geeignet sind, insbesondere den Boden, den Pflanzenbestand oder den Tierbestand bleibend zu schädigen.“
* **§ 70 GewO** (`NOR40032593`):
  * § 70 Abs 1 Satz 3: „Die durch eine solche Verordnung bezeichneten Arbeiten haben die Gewerbetreibenden von Personen ausführen zu lassen, die zur Ausführung dieser Arbeiten fachlich befähigt sind.“
  * § 70 Abs 1 Satz 4: „Diese Personen haben ihre Befähigung durch Belege im Sinne des § 18 Abs. 2 nachzuweisen.“
  * § 70 Abs 2: „Der Ausbildung von Lehrlingen im Rahmen der Bestimmungen des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969, stehen Abs. 1 und die Bestimmungen der auf Grund des Abs. 1 erlassenen Verordnungen nicht entgegen.“
  * § 70 Abs 3: „Eine Verordnung gemäß Abs. 1 darf nicht erlassen werden, wenn der mit einer solchen Verordnung verfolgte Zweck durch eine Regelung über die Befähigung der Arbeitnehmer auf Grund der Vorschriften zum Schutze der Arbeitnehmer erreicht wird.“
* **§ 71 GewO** (`NOR40248266`):
  * § 71 Abs 1: „Gewerbetreibende dürfen Maschinen, Geräte, Ausrüstungen oder deren Teile oder Zubehör, wenn wegen der Bauart oder Wirkungsweise Gefahren für das Leben oder die Gesundheit von Personen herbeigeführt werden können, nur dann in den inländischen Verkehr bringen oder im Inland ausstellen, wenn eine Übereinstimmungserklärung (Abs. 3) vorliegt.“
  * § 71 Abs 2 Satz 1: „Als Inverkehrbringen gilt nicht:“
  * § 71 Abs 2 lit a: „das Überlassen von Maschinen, Geräten, Ausrüstungen oder deren Teilen oder Zubehör zum Zwecke der Lagerung, Verschrottung, Abänderung oder Instandsetzung,“
  * § 71 Abs 2 lit b: „das Rückliefern von zur Lagerung, Abänderung oder Instandsetzung übernommenen Maschinen, Geräten, Ausrüstungen oder deren Teilen oder Zubehör an den Auftraggeber,“
  * § 71 Abs 2 lit c: „das Überlassen oder Verwenden von Maschinen, Geräten, Ausrüstungen oder deren Teilen oder Zubehör zum Zusammenbau, wenn nach dem Zusammenbau die Voraussetzungen des Abs. 1 erfüllt sind.“
  * § 71 Abs 6 Satz 1: „Das Vorliegen einer Übereinstimmungserklärung (EU-Konformitätserklärung) oder einer Genehmigung ist durch den Gewerbetreibenden bzw. Wirtschaftsakteur vor dem Inverkehrbringen oder Ausstellen durch Anbringen eines Zeichens oder einer Plakette an der Maschine, dem Gerät, der Ausrüstung oder deren Teilen oder Zubehör nachzuweisen.“
  * § 71 Abs 7 Satz 1: „Gewerbetreibende, die den Kauf von gebrauchten Maschinen, Geräten, Ausrüstungen oder deren Teilen oder Zubehör vermitteln oder diese abändern oder instand setzen, haben, wenn diese den auf sie zutreffenden Bestimmungen einer Verordnung gemäß Abs. 4 oder den in der Übereinstimmungserklärung angeführten Bestimmungen einschlägiger Normen nicht oder nicht mehr entsprechen, den Erwerber oder Auftraggeber nachweislich darauf aufmerksam zu machen.“
* **§ 71a GewO** (`NOR40152929`):
  * § 71a Abs 2: „Für Wasserbenutzungen, Maßnahmen, Einwirkungen und Anlagen, für die der Stand der Technik nach dem WRG 1959 festgelegt ist oder wird, ist dieser maßgebend.“
  * § 71a Abs 3: „Für Anlagen, in denen Abfälle behandelt werden, für die der Stand der Technik nach dem AWG festgelegt ist oder wird, ist dieser maßgebend.“
* **§ 71b GewO** (`NOR40194276`):
  * § 71b Z 1: „„IPPC-Anlage“ eine in der Anlage 3 zu diesem Bundesgesetz angeführte Betriebsanlage oder jene Teile einer Betriebsanlage, in denen eine oder mehrere der in der Anlage 3 zu diesem Bundesgesetz angeführten Tätigkeiten sowie andere unmittelbar damit verbundene, in einem technischen Zusammenhang stehende Tätigkeiten, die Auswirkungen auf die Emissionen und die Umweltverschmutzung haben können, durchgeführt werden;“
  * § 71b Z 10: „„Umweltverschmutzung“ die durch menschliche Tätigkeiten direkt oder indirekt bewirkte Freisetzung von Stoffen, Erschütterungen, Wärme oder Lärm in Luft, Wasser oder Boden, die der menschlichen Gesundheit oder der Umweltqualität schaden oder zu einer Schädigung von Sachwerten oder zu einer unzumutbaren Beeinträchtigung oder Störung des durch die Umwelt bedingten Wohlbefindens eines gesunden, normal empfindenden Menschen oder von anderen zulässigen Nutzungen der Umwelt führen können;“
  * § 71b Z 11 Satz 1: „„CO2-Strom“ ein Stofffluss, der sich aus den Verfahren der CO2-Abscheidung ergibt.“
  * § 71b Z 11 Satz 2: „besteht ganz überwiegend aus Kohlenstoffdioxid; es dürfen keine Abfälle oder anderen Stoffe zum Zweck der Entsorgung hinzugefügt werden.“
  * § 71b Z 11 Satz 3: „darf jedoch zufällig anfallende Stoffe aus der Quelle oder aus dem Abscheidungs- oder Injektionsverfahren enthalten,“ und ‚es dürfen Spurenstoffe zur Überwachung der CO2-Migration hinzugefügt werden‘.
  * § 71b Z 11 Satz 4: „Die Konzentrationen aller zufällig vorhandenen oder hinzugefügten Stoffe dürfen ein Niveau nicht überschreiten, das die Integrität der Speicherstätte oder der einschlägigen Transportinfrastruktur nachteilig beeinflusst oder ein erhebliches Risiko für die Umwelt oder die menschliche Gesundheit darstellen oder gegen geltendes Unionsrecht verstoßen würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (nur Rechtssätze des VwGH): ‚GewO 1994 § 69‘ 10 Treffer, ‚§ 70‘ und ‚§ 71‘ keine. Die Volltexte sind nicht gelesen; Aussagen daraus verwendet das Modul nicht.

## Befunde

* **In bestimmten Betriebsstätten muss eine fachkundige Person angestellt sein, wenn der Gewerbetreibende nicht selbst überwiegend dort arbeitet (`fachkraft_pflicht`).**
* **Maschinen mit Gefahren darf man nur mit Übereinstimmungserklärung auf den Markt bringen oder ausstellen (`maschine_ohne_erklaerung`).** Die Ausnahmen für Lagerung, Reparatur und Zusammenbau betreffen
  nach ihrem Wortlaut nur das Inverkehrbringen, nicht das Ausstellen.
* **Ein Lehrling darf eine gefährliche Arbeit in der Lehrausbildung auch ohne den Befähigungsnachweis machen, soweit es um § 70 Abs 1 geht (`gefaehrliche_arbeiten`).**

## Annahmen

* Ob eine Gefahr durch Bauart oder Wirkungsweise droht, eine Ware dem Verordnungsinhalt entspricht oder ein Stand der Technik nach WRG oder AWG festgelegt ist, ist Eingabe.
* Treffen Stand der Technik nach WRG 1959 und nach AWG zugleich zu, sagt § 71a nicht, welcher vorgeht; das Modell gibt `offen`.

## Nicht modelliert

* @nicht-modelliert 10007517/p69/abs1/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p69/abs1/satz2: Verordnungsermächtigung (Nachweis).
* @nicht-modelliert 10007517/p69/abs1/satz5: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p69/abs1/satz6: Beginn der Pflicht am 1. Jänner 1996; durch Zeitablauf erledigt, das Modul antwortet erst ab 2015.
* @nicht-modelliert 10007517/p69/abs2/satz1: Verordnungsauftrag (Ausübungsregeln).
* @nicht-modelliert 10007517/p69/abs2/satz2: Ermessensleitlinie für die Verordnung.
* @nicht-modelliert 10007517/p69/abs2/satz3: Verordnungsermächtigung (Standesregeln).
* @nicht-modelliert 10007517/p69/abs2/satz4: beispielhafte Verordnungsinhalte.
* @nicht-modelliert 10007517/p69/abs2/z1: beispielhafter Verordnungsinhalt.
* @nicht-modelliert 10007517/p69/abs2/z2: beispielhafter Verordnungsinhalt.
* @nicht-modelliert 10007517/p69/abs2/z3: beispielhafter Verordnungsinhalt.
* @nicht-modelliert 10007517/p69/abs2/z4: beispielhafter Verordnungsinhalt.
* @nicht-modelliert 10007517/p69/abs2/z5: beispielhafter Verordnungsinhalt (Höchstbeträge).
* @nicht-modelliert 10007517/p70/abs1/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p70/abs1/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p70/abs1/satz5: Verordnungsermächtigung (Prüfung).
* @nicht-modelliert 10007517/p70/abs1/satz6: Verfahren der Prüfung (§§ 350 bis 352a).
* @nicht-modelliert 10007517/p71/abs3/satz1: Inhalt der Übereinstimmungserklärung (Verordnung nach Abs 4).
* @nicht-modelliert 10007517/p71/abs3/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p71/abs4/satz1: Verordnungsauftrag.
* @nicht-modelliert 10007517/p71/abs4/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p71/abs4/satz3: Verordnungsermächtigung (Marktüberwachung).
* @nicht-modelliert 10007517/p71/abs5/satz1: Akkreditierungsstellen für Prüfungen.
* @nicht-modelliert 10007517/p71/abs5/satz2: Notifizierungsbehörde und Verordnungsinhalte.
* @nicht-modelliert 10007517/p71/abs6/satz1: Nachweis durch Zeichen oder Plakette; ob eine Erklärung oder Genehmigung nötig ist, beantworten `darfMaschine` und die Verordnung. An das fehlende Zeichen knüpft die Stelle keine Folge.
* @nicht-modelliert 10007517/p71/abs6/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p71/abs7/satz2: Anmerkung der Redaktion, kein Gesetzestext.
* @nicht-modelliert 10007517/p71a/abs1/satz1: Begriffsbestimmung Stand der Technik; Paket 3 (Betriebsanlagen).
* @nicht-modelliert 10007517/p71a/abs1/satz2: Kriterien nach Anlage 6; Paket 3.
* @nicht-modelliert 10007517/p71b/t1/satz1: Einleitungssatz.
* @nicht-modelliert 10007517/p71b/z2: Begriff BVT-Merkblatt (Unionsdokument).
* @nicht-modelliert 10007517/p71b/z3: Begriff BVT-Schlussfolgerungen (Unionsdokument).
* @nicht-modelliert 10007517/p71b/z4: Begriff der mit den besten Techniken assoziierten Emissionswerte.
* @nicht-modelliert 10007517/p71b/z5: Begriff Zukunftstechnik.
* @nicht-modelliert 10007517/p71b/z6: Begriff gefährliche Stoffe (CLP, Art 3 der Verordnung (EG) Nr 1272/2008).
* @nicht-modelliert 10007517/p71b/z7: Begriff Bericht über den Ausgangszustand.
* @nicht-modelliert 10007517/p71b/z8: Begriff Boden.
* @nicht-modelliert 10007517/p71b/z9: Begriff Umweltinspektionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69 bis 71b GewO | `fachkraft_pflicht`, `maschine_ohne_erklaerung`, `behoerde_nur_ohne_verordnung`

namespace AustrianLawLean.GewO.Schutz69

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung69 : Datum := ⟨2015, 7, 10⟩
def fassung69a : Datum := ⟨1994, 3, 19⟩
def fassung70 : Datum := ⟨2002, 8, 1⟩
def fassung71 : Datum := ⟨2023, 4, 28⟩
def fassung71a : Datum := ⟨2013, 7, 12⟩
def fassung71b : Datum := ⟨2017, 7, 18⟩

/-! ## § 69: Fachkraft, Behörde, Gebiete -/

/-- Die Gewerbe des § 69 Abs 1 Satz 3. -/
inductive Fachgewerbe where
  | augenoptiker | hoergeraeteakustiker | bandagisten | orthopaedietechniker | orthopaedieschuhmacher | zahntechniker
  | friseure | masseure | kosmetiker | fusspfleger
  /-- Ein anderes Gewerbe. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1 Satz 3:** Muss hier eine fachkundige Person hauptberuflich und voll versicherungspflichtig beschäftigt sein?

    @key 10007517/p69/abs1/satz3 -/
def fachkraftPflicht (tag : Datum) (g : Fachgewerbe) (selbstUeberwiegendTaetig : Bool) : Option Bool :=
  seit fassung69 tag (decide (g ≠ .anderes) && !selbstUeberwiegendTaetig)

/-- Die Merkmale der beschäftigten Person. -/
structure Fachkraft where
  lehrabschlussImEntsprechendenBeruf : Bool
  /-- Eine Verordnung legt für die Fachkundigkeit anderes fest. -/
  verordnungLegtAnderesFest : Wertung
  hauptberuflich : Bool
  vollVersicherungspflichtig : Bool
  deriving Repr

/-- **§ 69 Abs 1 Satz 4:** Ist die Person jedenfalls fachkundig? Mit der einschlägigen Lehrabschlussprüfung, soweit die Verordnung nichts anderes
    festlegt; ohne sie ist nichts gesagt.

    @key 10007517/p69/abs1/satz4 -/
def fachkundig (tag : Datum) (k : Fachkraft) : Option Wertung :=
  seit fassung69 tag (if k.lehrabschlussImEntsprechendenBeruf then
    (match Wertung.nicht k.verordnungLegtAnderesFest with | .ja => .ja | _ => .offen) else .offen)

/-- **§ 69 Abs 1 Satz 3 und 4:** Erfüllt die Anstellung die Pflicht? -/
def anstellungGenuegt (tag : Datum) (k : Fachkraft) : Option Wertung :=
  seit fassung69 tag (Wertung.und (Wertung.ofBool (k.hauptberuflich && k.vollVersicherungspflichtig))
    (if k.lehrabschlussImEntsprechendenBeruf then (match Wertung.nicht k.verordnungLegtAnderesFest with | .ja => .ja | _ => .offen) else .offen))

/-- Die Sachgebiete. -/
inductive Gebiet where
  | gesundheitswesen | nahrungsmittelkontrolle | arzneimittelkontrolle | giftwesen | arbeitnehmerschutz | sonstiges
  deriving DecidableEq, Repr

/-- **§ 69 Abs 3:** Gelten Abs 1 und 2 auf diesem Gebiet?

    @key 10007517/p69/abs3 -/
def abs1und2Gelten (tag : Datum) (g : Gebiet) : Option Bool :=
  seit fassung69 tag (decide (g = .sonstiges))

/-- **§ 69 Abs 4:** Darf die Bezirksverwaltungsbehörde Maßnahmen mit Bescheid auftragen? Erforderlichenfalls und nur ohne Verordnung.

    @key 10007517/p69/abs4 -/
def darfAuftragen (tag : Datum) (erforderlich : Wertung) (verordnungRegeltDas : Bool) : Option Wertung :=
  seit fassung69 tag (Wertung.und erforderlich (Wertung.ofBool (!verordnungRegeltDas)))

/-- **§ 69 Abs 5:** Darf sie auf Antrag abweichende Maßnahmen zulassen? Nur bei gleichem Schutz.

    @key 10007517/p69/abs5 -/
def darfAbweichungZulassen (tag : Datum) (antrag : Bool) (gleicherSchutz : Wertung) : Option Wertung :=
  seit fassung69 tag (Wertung.und (Wertung.ofBool antrag) gleicherSchutz)

/-- Welche Bezirksverwaltungsbehörde. -/
inductive Zustaendig where
  | derWeiterenBetriebsstaette
  /-- § 69 Abs 6 sagt dazu nichts. -/
  | nachDenAllgemeinenRegeln
  deriving DecidableEq, Repr

/-- **§ 69 Abs 6:** Betreffen die Maßnahmen nur eine weitere Betriebsstätte, ist deren Behörde zuständig.

    @key 10007517/p69/abs6 -/
def zustaendig (tag : Datum) (nurWeitereBetriebsstaette : Bool) : Option Zustaendig :=
  seit fassung69 tag (if nurWeitereBetriebsstaette then .derWeiterenBetriebsstaette else .nachDenAllgemeinenRegeln)

/-! ## § 69a: Belastungen der Umwelt -/

/-- **§ 69a:** Ist die Einwirkung jedenfalls eine zu vermeidende Umweltbelastung? Ja, wenn sie geeignet ist, Boden, Pflanzen oder Tiere (insbesondere)
    bleibend zu schädigen; sonst ist nichts gesagt (`offen`).

    @key 10007517/p69a/t1 -/
def jedenfallsUmweltbelastung (tag : Datum) (nachteilig geeignetBleibendZuSchaedigen : Wertung) : Option Wertung :=
  seit fassung69a tag (match Wertung.und nachteilig geeignetBleibendZuSchaedigen with | .ja => .ja | _ => .offen)

/-! ## § 70: gefährliche Arbeiten -/

/-- Ob ein Verbot greift; `nichtNachDiesemAbsatzVerboten` sagt nichts über andere Vorschriften. -/
inductive Verbotsstand where
  | verboten
  | nichtNachDiesemAbsatzVerboten
  | offen
  deriving DecidableEq, Repr

/-- Ob § 70 Abs 1 der Ausführung der Arbeit durch diese Person entgegensteht. -/
inductive Arbeit70 where
  | abs1StehtNichtEntgegen
  | abs1Entgegen
  | offen
  /-- Die Arbeit ist in keiner Verordnung bezeichnet. -/
  | nichtBezeichnet
  deriving DecidableEq, Repr

/-- **§ 70 Abs 1 Satz 3 und 4 und Abs 2:** Bezeichnete Arbeiten nur durch fachlich Befähigte mit Belegen im Sinne des § 18 Abs 2; der
    Lehrlingsausbildung im Rahmen des Berufsausbildungsgesetzes steht das nicht entgegen.

    @key 10007517/p70/abs1/satz3
    @key 10007517/p70/abs1/satz4
    @key 10007517/p70/abs2 -/
def darfArbeitAusfuehren (tag : Datum) (durchVerordnungBezeichnet : Bool) (fachlichBefaehigt : Wertung) (befaehigungBelegt
    lehrlingImRahmenDesBerufsausbildungsgesetzes : Bool) : Option Arbeit70 :=
  seit fassung70 tag (
    if durchVerordnungBezeichnet = false then .nichtBezeichnet
    else if lehrlingImRahmenDesBerufsausbildungsgesetzes then .abs1StehtNichtEntgegen
    else match Wertung.und fachlichBefaehigt (Wertung.ofBool befaehigungBelegt) with
      | .ja => .abs1StehtNichtEntgegen
      | .nein => .abs1Entgegen
      | .offen => .offen)

/-- **§ 70 Abs 3:** Ist die Verordnung verboten? Wenn der Zweck durch eine Befähigungsregel des Arbeitnehmerschutzes erreicht wird.

    @key 10007517/p70/abs3 -/
def verordnungZulaessig (tag : Datum) (zweckDurchArbeitnehmerschutzErreicht : Wertung) : Option Verbotsstand :=
  seit fassung70 tag (match zweckDurchArbeitnehmerschutzErreicht with
    | .ja => .verboten
    | .nein => .nichtNachDiesemAbsatzVerboten
    | .offen => .offen)

/-! ## § 71: Maschinen und Geräte -/

/-- Was mit der Maschine geschieht. -/
inductive Vorgang where
  | inverkehrbringen
  | ausstellen
  /-- Überlassen zur Lagerung, Verschrottung, Abänderung oder Instandsetzung (lit a). -/
  | ueberlassenZurBehandlung
  /-- Rückliefern an den Auftraggeber (lit b). -/
  | rueckliefern
  /-- Überlassen oder Verwenden zum Zusammenbau (lit c). -/
  | zusammenbau (danachErfuellt : Wertung)
  deriving Repr

/-- **§ 71 Abs 2:** Gilt der Vorgang als Inverkehrbringen?

    @key 10007517/p71/abs2/satz1
    @key 10007517/p71/abs2/lita
    @key 10007517/p71/abs2/litb
    @key 10007517/p71/abs2/litc -/
def giltAlsInverkehrbringen (tag : Datum) (v : Vorgang) : Option Wertung :=
  seit fassung71 tag (match v with
    | .inverkehrbringen => .ja
    | .ausstellen => .nein
    | .ueberlassenZurBehandlung => .nein
    | .rueckliefern => .nein
    | .zusammenbau w => Wertung.nicht w)

/-- **§ 71 Abs 1:** Ist es verboten, die Maschine in Verkehr zu bringen oder auszustellen? Bei Gefahr, ohne Übereinstimmungserklärung.

    @key 10007517/p71/abs1 -/
def darfMaschine (tag : Datum) (gefahrDurchBauartOderWirkung : Wertung) (v : Vorgang) (erklaerungLiegtVor : Bool) : Option Verbotsstand :=
  seit fassung71 tag (
    -- Die Ausnahmen des Abs 2 betreffen nur das Inverkehrbringen, nicht das Ausstellen.
    let erfasst : Wertung := match v with
      | .ausstellen | .inverkehrbringen => .ja
      | .ueberlassenZurBehandlung | .rueckliefern => .nein
      | .zusammenbau w => Wertung.nicht w
    match Wertung.und gefahrDurchBauartOderWirkung erfasst with
    | .nein => .nichtNachDiesemAbsatzVerboten
    | .ja => if erklaerungLiegtVor then .nichtNachDiesemAbsatzVerboten else .verboten
    | .offen => if erklaerungLiegtVor then .nichtNachDiesemAbsatzVerboten else .offen)

/-- **§ 71 Abs 7 Satz 1:** Muss man Erwerber oder Auftraggeber nachweislich aufmerksam machen?

    @key 10007517/p71/abs7/satz1 -/
def hinweispflichtGebraucht (tag : Datum) (vermitteltGebrauchteOderAendertOderRepariert : Bool) (entsprichtNichtOderNichtMehr : Wertung) : Option Wertung :=
  seit fassung71 tag (Wertung.und (Wertung.ofBool vermitteltGebrauchteOderAendertOderRepariert) entsprichtNichtOderNichtMehr)

/-! ## § 71a: welcher Stand der Technik -/

/-- Der maßgebende Stand der Technik. -/
inductive Massstab where
  | wrg1959
  | awg
  /-- § 71a Abs 1 (GewO). -/
  | gewo
  | offen
  deriving DecidableEq, Repr

/-- **§ 71a Abs 2 und 3:** Für Wasserbenutzungen und -anlagen gilt der Stand der Technik des WRG 1959, für Abfallbehandlungsanlagen der des AWG,
    soweit er dort festgelegt ist.

    @key 10007517/p71a/abs2
    @key 10007517/p71a/abs3 -/
def standDerTechnik (tag : Datum) (nachWrgFestgelegt abfallanlageMitStandNachAwg : Bool) : Option Massstab :=
  seit fassung71a tag (match nachWrgFestgelegt, abfallanlageMitStandNachAwg with
    | true, true => .offen
    | true, false => .wrg1959
    | false, true => .awg
    | false, false => .gewo)

/-! ## § 71b: Begriffe -/

/-- **§ 71b Z 1:** Ist die Anlage (oder ihr Teil) eine IPPC-Anlage?

    @key 10007517/p71b/z1 -/
def istIppcAnlage (tag : Datum) (inAnlage3Angefuehrt teilMitAnlage3TaetigkeitOderUnmittelbarVerbunden : Wertung) : Option Wertung :=
  seit fassung71b tag (Wertung.oder inAnlage3Angefuehrt teilMitAnlage3TaetigkeitOderUnmittelbarVerbunden)

/-- Die Merkmale der Umweltverschmutzung. -/
structure Freisetzung where
  durchMenschlicheTaetigkeit : Bool
  /-- Stoffe, Erschütterungen, Wärme oder Lärm in Luft, Wasser oder Boden. -/
  freisetzung : Bool
  schadetGesundheitOderUmweltqualitaet : Wertung
  schaedigtSachwerte : Wertung
  beeintraechtigtWohlbefindenOderAndereNutzungen : Wertung
  deriving Repr

/-- **§ 71b Z 10:** Ist es eine Umweltverschmutzung?

    @key 10007517/p71b/z10 -/
def istUmweltverschmutzung (tag : Datum) (f : Freisetzung) : Option Wertung :=
  seit fassung71b tag (Wertung.und (Wertung.ofBool (f.durchMenschlicheTaetigkeit && f.freisetzung))
    (Wertung.oder f.schadetGesundheitOderUmweltqualitaet (Wertung.oder f.schaedigtSachwerte f.beeintraechtigtWohlbefindenOderAndereNutzungen)))

/-- Die Merkmale eines CO2-Stroms. -/
structure Strom where
  ausCo2Abscheidung : Bool
  ganzUeberwiegendCo2 : Wertung
  abfallZurEntsorgungZugefuegt : Bool
  konzentrationenSchaden : Wertung
  deriving Repr

/-- **§ 71b Z 11:** Ist es ein CO2-Strom? Zufällige Stoffe und Spurenstoffe zur Überwachung sind erlaubt, soweit ihre Konzentration nicht schadet.

    @key 10007517/p71b/z11/satz1
    @key 10007517/p71b/z11/satz2
    @key 10007517/p71b/z11/satz3
    @key 10007517/p71b/z11/satz4 -/
def istCo2Strom (tag : Datum) (s : Strom) : Option Wertung :=
  seit fassung71b tag (Wertung.und (Wertung.ofBool (s.ausCo2Abscheidung && !s.abfallZurEntsorgungZugefuegt))
    (Wertung.und s.ganzUeberwiegendCo2 (Wertung.nicht s.konzentrationenSchaden)))

/-! ## Sätze und Beispiele -/

def tag0 : Datum := ⟨2026, 3, 1⟩

theorem fachkraft_pflicht :
    fachkraftPflicht tag0 .augenoptiker false = some true ∧ fachkraftPflicht tag0 .hoergeraeteakustiker false = some true ∧
    fachkraftPflicht tag0 .bandagisten false = some true ∧ fachkraftPflicht tag0 .orthopaedietechniker false = some true ∧
    fachkraftPflicht tag0 .orthopaedieschuhmacher false = some true ∧ fachkraftPflicht tag0 .zahntechniker false = some true ∧
    fachkraftPflicht tag0 .friseure false = some true ∧ fachkraftPflicht tag0 .masseure false = some true ∧
    fachkraftPflicht tag0 .kosmetiker false = some true ∧ fachkraftPflicht tag0 .fusspfleger false = some true ∧
    fachkraftPflicht tag0 .anderes false = some false ∧ fachkraftPflicht tag0 .friseure true = some false ∧
    fachkraftPflicht ⟨2015, 7, 9⟩ .friseure false = none := by decide +kernel

def beispielKraft : Fachkraft :=
  { lehrabschlussImEntsprechendenBeruf := true, verordnungLegtAnderesFest := .nein, hauptberuflich := true, vollVersicherungspflichtig := true }

theorem fachkundigkeit :
    fachkundig tag0 beispielKraft = some .ja ∧ fachkundig tag0 { beispielKraft with verordnungLegtAnderesFest := .ja } = some .offen ∧
    fachkundig tag0 { beispielKraft with verordnungLegtAnderesFest := .offen } = some .offen ∧
    fachkundig tag0 { beispielKraft with lehrabschlussImEntsprechendenBeruf := false } = some .offen ∧
    anstellungGenuegt tag0 beispielKraft = some .ja ∧ anstellungGenuegt tag0 { beispielKraft with hauptberuflich := false } = some .nein ∧
    anstellungGenuegt tag0 { beispielKraft with vollVersicherungspflichtig := false } = some .nein ∧
    anstellungGenuegt tag0 { beispielKraft with lehrabschlussImEntsprechendenBeruf := false } = some .offen ∧
    anstellungGenuegt tag0 { beispielKraft with verordnungLegtAnderesFest := .ja } = some .offen := by decide +kernel

theorem behoerde_nur_ohne_verordnung :
    darfAuftragen tag0 .ja true = some .nein ∧ darfAuftragen tag0 .ja false = some .ja ∧ darfAuftragen tag0 .nein false = some .nein ∧
    darfAbweichungZulassen tag0 true .ja = some .ja ∧ darfAbweichungZulassen tag0 false .ja = some .nein ∧
    darfAbweichungZulassen tag0 true .nein = some .nein ∧
    abs1und2Gelten tag0 .gesundheitswesen = some false ∧ abs1und2Gelten tag0 .nahrungsmittelkontrolle = some false ∧
    abs1und2Gelten tag0 .arzneimittelkontrolle = some false ∧ abs1und2Gelten tag0 .giftwesen = some false ∧
    abs1und2Gelten tag0 .arbeitnehmerschutz = some false ∧ abs1und2Gelten tag0 .sonstiges = some true ∧
    zustaendig tag0 true = some .derWeiterenBetriebsstaette ∧ zustaendig tag0 false = some .nachDenAllgemeinenRegeln ∧
    jedenfallsUmweltbelastung tag0 .ja .ja = some .ja ∧ jedenfallsUmweltbelastung tag0 .ja .nein = some .offen ∧
    jedenfallsUmweltbelastung tag0 .nein .ja = some .offen := by decide +kernel

theorem gefaehrliche_arbeiten :
    darfArbeitAusfuehren tag0 true .ja true false = some .abs1StehtNichtEntgegen ∧
    darfArbeitAusfuehren tag0 true .nein true false = some .abs1Entgegen ∧
    darfArbeitAusfuehren tag0 true .ja false false = some .abs1Entgegen ∧
    darfArbeitAusfuehren tag0 true .offen true false = some .offen ∧
    darfArbeitAusfuehren tag0 true .nein false true = some .abs1StehtNichtEntgegen ∧
    darfArbeitAusfuehren tag0 false .nein false false = some .nichtBezeichnet ∧
    darfArbeitAusfuehren tag0 false .nein false true = some .nichtBezeichnet ∧
    verordnungZulaessig tag0 .ja = some .verboten ∧ verordnungZulaessig tag0 .nein = some .nichtNachDiesemAbsatzVerboten ∧
    verordnungZulaessig tag0 .offen = some .offen := by decide +kernel

theorem maschine_ohne_erklaerung :
    darfMaschine tag0 .ja .inverkehrbringen false = some .verboten ∧ darfMaschine tag0 .ja .ausstellen false = some .verboten ∧
    darfMaschine tag0 .ja .inverkehrbringen true = some .nichtNachDiesemAbsatzVerboten ∧
    darfMaschine tag0 .nein .inverkehrbringen false = some .nichtNachDiesemAbsatzVerboten ∧
    darfMaschine tag0 .ja .ueberlassenZurBehandlung false = some .nichtNachDiesemAbsatzVerboten ∧
    darfMaschine tag0 .ja .rueckliefern false = some .nichtNachDiesemAbsatzVerboten ∧
    darfMaschine tag0 .ja (.zusammenbau .ja) false = some .nichtNachDiesemAbsatzVerboten ∧
    darfMaschine tag0 .ja (.zusammenbau .nein) false = some .verboten ∧
    darfMaschine tag0 .offen .ausstellen false = some .offen ∧
    darfMaschine tag0 .offen .ausstellen true = some .nichtNachDiesemAbsatzVerboten ∧
    giltAlsInverkehrbringen tag0 .ueberlassenZurBehandlung = some .nein ∧ giltAlsInverkehrbringen tag0 .rueckliefern = some .nein ∧
    giltAlsInverkehrbringen tag0 (.zusammenbau .ja) = some .nein ∧ giltAlsInverkehrbringen tag0 (.zusammenbau .nein) = some .ja ∧
    giltAlsInverkehrbringen tag0 .inverkehrbringen = some .ja ∧ giltAlsInverkehrbringen tag0 .ausstellen = some .nein ∧
    hinweispflichtGebraucht tag0 true .ja = some .ja ∧ hinweispflichtGebraucht tag0 false .ja = some .nein ∧
    hinweispflichtGebraucht tag0 true .nein = some .nein ∧ darfMaschine ⟨2023, 4, 27⟩ .ja .ausstellen false = none := by decide +kernel

def beispielStrom : Strom :=
  { ausCo2Abscheidung := true, ganzUeberwiegendCo2 := .ja, abfallZurEntsorgungZugefuegt := false, konzentrationenSchaden := .nein }

def beispielFreisetzung : Freisetzung :=
  { durchMenschlicheTaetigkeit := true, freisetzung := true, schadetGesundheitOderUmweltqualitaet := .ja,
    schaedigtSachwerte := .nein, beeintraechtigtWohlbefindenOderAndereNutzungen := .nein }

theorem begriffe :
    istCo2Strom tag0 beispielStrom = some .ja ∧ istCo2Strom tag0 { beispielStrom with ausCo2Abscheidung := false } = some .nein ∧
    istCo2Strom tag0 { beispielStrom with abfallZurEntsorgungZugefuegt := true } = some .nein ∧
    istCo2Strom tag0 { beispielStrom with konzentrationenSchaden := .ja } = some .nein ∧
    istCo2Strom tag0 { beispielStrom with ganzUeberwiegendCo2 := .offen } = some .offen ∧
    istUmweltverschmutzung tag0 beispielFreisetzung = some .ja ∧
    istUmweltverschmutzung tag0 { beispielFreisetzung with freisetzung := false } = some .nein ∧
    istUmweltverschmutzung tag0 { beispielFreisetzung with durchMenschlicheTaetigkeit := false } = some .nein ∧
    istUmweltverschmutzung tag0 { beispielFreisetzung with schadetGesundheitOderUmweltqualitaet := .nein } = some .nein ∧
    istUmweltverschmutzung tag0 { beispielFreisetzung with schadetGesundheitOderUmweltqualitaet := .nein, schaedigtSachwerte := .ja } = some .ja ∧
    istUmweltverschmutzung tag0 { beispielFreisetzung with schadetGesundheitOderUmweltqualitaet := .nein, beeintraechtigtWohlbefindenOderAndereNutzungen := .ja } = some .ja ∧
    istIppcAnlage tag0 .ja .nein = some .ja ∧ istIppcAnlage tag0 .nein .ja = some .ja ∧ istIppcAnlage tag0 .nein .nein = some .nein ∧
    standDerTechnik tag0 true true = some .offen ∧ standDerTechnik tag0 true false = some .wrg1959 ∧
    standDerTechnik tag0 false true = some .awg ∧ standDerTechnik tag0 false false = some .gewo := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen69 :
    (fachkraftPflicht ⟨2015, 7, 10⟩ .friseure false).isSome = true ∧
    (fachkraftPflicht ⟨2015, 7, 9⟩ .friseure false).isSome = false ∧
    (fachkundig ⟨2015, 7, 10⟩ beispielKraft).isSome = true ∧
    (fachkundig ⟨2015, 7, 9⟩ beispielKraft).isSome = false ∧
    (anstellungGenuegt ⟨2015, 7, 10⟩ beispielKraft).isSome = true ∧
    (anstellungGenuegt ⟨2015, 7, 9⟩ beispielKraft).isSome = false ∧
    (abs1und2Gelten ⟨2015, 7, 10⟩ .sonstiges).isSome = true ∧
    (abs1und2Gelten ⟨2015, 7, 9⟩ .sonstiges).isSome = false ∧
    (darfAuftragen ⟨2015, 7, 10⟩ .ja false).isSome = true ∧
    (darfAuftragen ⟨2015, 7, 9⟩ .ja false).isSome = false ∧
    (darfAbweichungZulassen ⟨2015, 7, 10⟩ true .ja).isSome = true ∧
    (darfAbweichungZulassen ⟨2015, 7, 9⟩ true .ja).isSome = false ∧
    (zustaendig ⟨2015, 7, 10⟩ true).isSome = true ∧
    (zustaendig ⟨2015, 7, 9⟩ true).isSome = false ∧
    (jedenfallsUmweltbelastung ⟨1994, 3, 19⟩ .ja .ja).isSome = true ∧
    (jedenfallsUmweltbelastung ⟨1994, 3, 18⟩ .ja .ja).isSome = false ∧
    (darfArbeitAusfuehren ⟨2002, 8, 1⟩ true .ja true false).isSome = true ∧
    (darfArbeitAusfuehren ⟨2002, 7, 31⟩ true .ja true false).isSome = false ∧
    (verordnungZulaessig ⟨2002, 8, 1⟩ .ja).isSome = true ∧
    (verordnungZulaessig ⟨2002, 7, 31⟩ .ja).isSome = false ∧
    (giltAlsInverkehrbringen ⟨2023, 4, 28⟩ .ausstellen).isSome = true ∧
    (giltAlsInverkehrbringen ⟨2023, 4, 27⟩ .ausstellen).isSome = false ∧
    (darfMaschine ⟨2023, 4, 28⟩ .ja .ausstellen true).isSome = true ∧
    (darfMaschine ⟨2023, 4, 27⟩ .ja .ausstellen true).isSome = false ∧
    (hinweispflichtGebraucht ⟨2023, 4, 28⟩ true .ja).isSome = true ∧
    (hinweispflichtGebraucht ⟨2023, 4, 27⟩ true .ja).isSome = false ∧
    (standDerTechnik ⟨2013, 7, 12⟩ true true).isSome = true ∧
    (standDerTechnik ⟨2013, 7, 11⟩ true true).isSome = false ∧
    (istIppcAnlage ⟨2017, 7, 18⟩ .ja .ja).isSome = true ∧
    (istIppcAnlage ⟨2017, 7, 17⟩ .ja .ja).isSome = false ∧
    (istUmweltverschmutzung ⟨2017, 7, 18⟩ beispielFreisetzung).isSome = true ∧
    (istUmweltverschmutzung ⟨2017, 7, 17⟩ beispielFreisetzung).isSome = false ∧
    (istCo2Strom ⟨2017, 7, 18⟩ beispielStrom).isSome = true ∧
    (istCo2Strom ⟨2017, 7, 17⟩ beispielStrom).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Schutz69
