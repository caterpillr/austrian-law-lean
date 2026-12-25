import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Baumeister99
import AustrianLawLean.GewO.Kreditvermittlung136e
import AustrianLawLean.GewO.Rauchfangkehrer120
import AustrianLawLean.GewO.Reisebuero126
import AustrianLawLean.GewO.VersicherungsvermittlerPflichten137b
import AustrianLawLean.GewO.Wertpapiervermittler136b
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Gewerbeordnung: Ein Gewerbe anmelden, und wann man anfangen darf (§§ 339 bis 341 GewO 1994)

Wer ein Gewerbe ausüben will, meldet es bei der Bezirkshauptmannschaft oder dem Magistrat an. Im Regelfall darf man schon mit der Anmeldung anfangen, wenn alle Voraussetzungen erfüllt und alle Unterlagen
eingelangt sind. Bei einigen Gewerben (§ 95, etwa Baumeister) erst, wenn der Bescheid der Behörde unanfechtbar (‚rechtskräftig‘) ist, bei anderen (etwa Versicherungsvermittlung) erst mit der Eintragung im Register. ‚Belege‘ sind die Urkunden, die man beilegt; das ‚GISA‘ ist das Gewerberegister.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 339 (`NOR40263417`) seit 23. Juli 2024, § 340 (`NOR40272180`) seit 1. November 2025,
§ 341 (`NOR40032675`) seit 1. August 2002. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 339 GewO 1994:**
  * § 339 Abs 1: „Wer ein Gewerbe ausüben will, hat die Gewerbeanmeldung bei der Bezirksverwaltungsbehörde des Standortes zu erstatten.“
  * § 339 Abs 2 Satz 1: „Die Anmeldung hat die genaue Bezeichnung des Gewerbes und des für die Ausübung in Aussicht genommenen Standortes zu enthalten.“
  * § 339 Abs 2 Satz 2: „Bei der Anmeldung des freien Gewerbes der Marktfahrer oder des freien Gewerbes des Feilbietens gemäß § 53 Abs. 1 Z 1 hat der Anmelder an Stelle der Bezeichnung eines Standortes die genaue Anschrift seiner Wohnung anzugeben; diese Wohnung gilt als Standort.“
  * § 339 Abs 2 Satz 3: „Wenn es sich um Gewerbe handelt, die auf einem öffentlichen Verkehrsmittel, dessen Fahrt durch zwei oder mehrere Verwaltungsbezirke eines Bundeslandes oder durch zwei oder mehrere Bundesländer führt, oder in Verbindung mit Wanderveranstaltungen ausgeübt werden, hat der Anmelder als Standort die genaue Anschrift des Bürobetriebes anzugeben.“
  * § 339 Abs 3 Satz 1: „Der Anmeldung sind folgende Belege anzuschließen:“
  * § 339 Abs 3 Z 1: „Urkunden, die dem Nachweis über Vor- und Familiennamen der Person, ihre Wohnung, ihr Alter und ihre Staatsangehörigkeit dienen und“
  * § 339 Abs 3 Z 2 Satz 1: „falls ein Befähigungsnachweis für das betreffende Gewerbe vorgeschrieben ist, die entsprechenden Belege, im Fall des § 16 Abs. 1 zweiter Satz die Anzeige der erfolgten Bestellung eines Geschäftsführers.“
  * § 339 Abs 3 Z 2 Satz 2: „(Anm.: Z 3 aufgehoben durch Art. 2 Z 1, BGBl. I Nr. 56/2024)“
  * § 339 Abs 4 Satz 1: „Die Anmeldung und die der Anmeldung anzuschließenden Belege können mit Telefax, im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise, wie im Wege der Landeskammern der gewerblichen Wirtschaft, eingebracht werden.“
  * § 339 Abs 4 Satz 2: „Hat die Behörde Zweifel an der Echtheit der angeschlossenen Belege, kann sie den Einschreiter auffordern, die Urkunden im Original vorzulegen.“
  * § 339 Abs 4 Satz 3: „Eine solche Urkunde gilt erst als eingelangt, wenn sie im Original vorliegt.“
  * § 339 Abs 4 Satz 4: „Der Anmelder ist von der Beibringung der Belege entbunden, wenn“
  * § 339 Abs 4 Z 1: „die betreffenden Daten bereits im GISA eingetragen sind oder“
  * § 339 Abs 4 Z 2 Satz 1: „sich die Gewerbebehörde über die betreffenden Daten durch automationsunterstützte Abfrage Kenntnis verschaffen kann oder die betreffenden Daten im Sinne des § 342 Abs. 1 Z 4 durch das GISA automatisiert validiert werden können.“
  * § 339 Abs 4 Z 2 Satz 2: „Es dürfen ausschließlich Daten abgefragt oder automationsunterstützt validiert werden, die zur Vollziehung der gewerberechtlichen Vorschriften erforderlich sind und für deren Abfrage eine gesetzliche Ermächtigung besteht.“
* **§ 340 GewO 1994:**
  * § 340 Abs 1 Satz 1: „Auf Grund der Anmeldung des Gewerbes (§ 339 Abs. 1) hat die Behörde zu prüfen, ob die gesetzlichen Voraussetzungen für die Ausübung des angemeldeten Gewerbes durch den Anmelder in dem betreffenden Standort vorliegen.“
  * § 340 Abs 1 Satz 2: „Liegen die Voraussetzungen für die Ausübung des Gewerbes vor und hat die Anmeldung nicht ein in Abs. 2 genanntes Gewerbe zum Gegenstand, so hat die Behörde den Anmelder längstens binnen drei Monaten in das GISA einzutragen und durch Übermittlung eines Auszugs aus dem GISA von der Eintragung zu verständigen.“
  * § 340 Abs 1 Satz 3: „Ist im Zeitpunkt der Gewerbeanmeldung ein Verfahren über eine erforderliche Nachsicht, eine Anerkennung gemäß § 373c oder eine Gleichhaltung gemäß § 373d oder § 373e anhängig, so hat die Behörde die innerhalb der im zweiten Satz festgelegten dreimonatigen Frist rechtskräftig erteilte Nachsicht, Anerkennung oder Gleichhaltung zu berücksichtigen.“
  * § 340 Abs 1 Satz 4: „Als Tag der Gewerbeanmeldung gilt jener Tag, an welchem alle erforderlichen Nachweise (§ 339 Abs. 3) bei der Behörde eingelangt sind und die allenfalls erforderliche Feststellung der individuellen Befähigung gemäß § 19, eine erforderliche Nachsicht, eine Anerkennung gemäß § 373c oder eine Gleichhaltung gemäß § 373d oder § 373e rechtswirksam erfolgt ist.“
  * § 340 Abs 1 Satz 5: „Als Mangel der gesetzlichen Voraussetzungen gilt auch, wenn der Firmenwortlaut im Hinblick auf den Inhalt des Gewerbes eine erhebliche Irreführung bedeuten würde.“
  * § 340 Abs 2 Satz 1: „Hat die Anmeldung ein im § 95 genanntes Gewerbe zum Gegenstand, so hat die Behörde über das Ergebnis ihrer Feststellungen längstens binnen drei Monaten einen Bescheid zu erlassen.“
  * § 340 Abs 2 Satz 2: „Erwächst der Bescheid, mit dem festgestellt wurde, dass die Voraussetzungen gemäß Abs. 1 vorliegen, in Rechtskraft, so hat die Behörde den Anmelder umgehend in das GISA einzutragen.“
  * § 340 Abs 2a Satz 1: „Hat die Anmeldung die im Rahmen des Rauchfangkehrergewerbes (§ 94 Z 55) ausgeübten sicherheitsrelevanten Tätigkeiten im Sinne des § 120 Abs. 1 zweiter Satz zum Gegenstand, so hat die Behörde über das Ergebnis ihrer Feststellungen über die Voraussetzungen gemäß § 120 Abs. 1 zweiter Satz und § 121 Abs. 1a längstens binnen drei Monaten einen Bescheid zu erlassen, sofern betreffend die Anmeldung nicht ein rechtkräftiger Bescheid gemäß Abs. 3 erlassen worden ist.“
  * § 340 Abs 2a Satz 2: „Erwächst der Bescheid, mit dem festgestellt wurde, dass die Voraussetzungen gemäß § 120 Abs. 1 zweiter Satz und § 121 Abs. 1a vorliegen, in Rechtskraft, so hat die Behörde die Berechtigung, dass dem Gewerbetreibenden die Ausübung der sicherheitsrelevanten Tätigkeiten gemäß § 120 Abs. 1 zweiter Satz zusteht, und das für diese Berechtigung geltende Kehrgebiet unverzüglich im GISA einzutragen; § 365e Abs. 1 erster Satz und Abs. 2 bis 4 sind auf diese Daten sinngemäß anzuwenden.“
  * § 340 Abs 3: „Liegen die im Abs. 1 genannten Voraussetzungen nicht vor, so hat die Behörde - unbeschadet eines Verfahrens nach § 366 Abs. 1 Z 1 - dies mit Bescheid festzustellen und die Ausübung des Gewerbes zu untersagen.“
  * § 340 Abs 4: „Die Behörde hat die Eintragung eines Versicherungsvermittlers (§ 94 Z 76) zu verweigern, wenn entweder die Rechts- und Verwaltungsvorschriften eines Drittlandes, denen eine oder mehrere natürliche oder juristische Personen unterliegen, mit denen der Vermittler enge Verbindungen hat, oder aber Schwierigkeiten bei der Durchsetzung dieser Rechts- und Verwaltungsvorschriften die ordnungsgemäße Wahrnehmung ihrer Aufsichtsfunktion behindern.“
* **§ 341 GewO 1994:**
  * § 341 Satz 1: „Dem Ansuchen um Genehmigung der Bestellung eines Geschäftsführers oder eines Filialgeschäftsführers für die Ausübung eines im § 95 genannten Gewerbes sind die im § 339 Abs. 3 Z 1 und 2 angeführten Belege betreffend die Person des Geschäftsführers oder des Filialgeschäftsführers anzuschließen.“
  * § 341 Satz 2: „Das Ansuchen um Genehmigung der Bestellung eines Filialgeschäftsführers für die Ausübung eines im § 95 genannten Gewerbes in einer weiteren Betriebsstätte ist bei der für die weitere Betriebsstätte zuständigen Behörde einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Ohne alle Nachweise gibt es keine wirksame Anmeldung.** VwGH Ra 2024/04/0305 (ECLI:AT:VWGH:2025:RA2024040305.L05): Fehlende Unterlagen nach § 339 Abs 3 sind kein nach § 13 Abs 3 AVG verbesserungsfähiger Mangel;
  nachgereichte Unterlagen wirken erst ab ihrem Einlangen.
* **Die Anmeldung wirkt selbst, außer bei § 95.** VwGH Ra 2023/04/0003 (ECLI:AT:VWGH:2026:RA2023040003.L01) und Ra 2026/04/0045 (ECLI:AT:VWGH:2026:RA2026040045.L05): Im Regelfall begründet die Anmeldung das Recht;
  beim Baumeister beginnt man erst mit der Rechtskraft des Bescheides, und auch die Anmeldung der Versicherungsvermittlung wirkt nach Ra 2026/04/0045 nicht rechtsbegründend.
* **Bei einem Ausschlussgrund wird untersagt, ohne Prognose.** VwGH Ra 2026/04/0064 (ECLI:AT:VWGH:2026:RA2026040064.L03).
* **Die Eintragung im GISA ist schlichtes Handeln der Behörde.** VwGH Ra 2024/04/0305 (ECLI:AT:VWGH:2025:RA2024040305.L02); das Verwaltungsgericht trägt nicht selbst ein (ECLI:AT:VWGH:2025:RA2024040305.L01).

## Spannungen

Keine belegte.

## Befunde

* **Nicht jedes Gewerbe darf man schon mit der Anmeldung ausüben.** Versicherungs- und Wertpapiervermittler warten auf die Eintragung im Register, Baumeister auf den rechtskräftigen Bescheid (`beginn_erst_mit_eintragung_oder_bescheid`).
* **Bei manchen Berufen wartet nur eine Tätigkeit**, etwa die Kreditvermittlung oder die Reiseleistung mit Sicherheit; das übrige Gewerbe darf schon vorher ausgeübt werden.

## Annahmen

* Der Fristbeginn der drei Monate nach § 340 Abs 1 Satz 2 und Abs 2 ist der Tag der Gewerbeanmeldung (Satz 4); für die Berücksichtigung einer anhängigen Nachsicht nach Satz 3 zählt dagegen das Einlangen der
  Anmeldung, sonst wäre jede später wirksame Nachsicht innerhalb der Frist.
* Das Fristende an einem arbeitsfreien Tag bleibt offen (`Grundlagen.Fristende`); das Gesetz kennt keine Genehmigungsfiktion bei Untätigkeit.
* Im Fall des § 16 Abs 1 Satz 2 tritt die Anzeige der Geschäftsführerbestellung an die Stelle des Befähigungsbelegs.
* Ob die Voraussetzungen vorliegen, ist eine Wertung des Aufrufers; die Voraussetzungen selbst stehen in den Modulen der §§ 5 bis 16 und der einzelnen Gewerbe.
* Die Entbindung nach Abs 4 Satz 4 braucht einen der drei Wege: Eintrag im GISA, automationsunterstützte Abfrage oder Validierung.

## Nicht modelliert

@nicht-modelliert 10007517/p339/abs3/z2/satz2: Nur der Hinweis auf die Aufhebung der Z 3, kein Rechtssatz.
@nicht-modelliert 10007517/p339/abs4/satz1: Erlaubt jeden technisch möglichen Weg der Einbringung, ohne Unterscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 339 bis 341 GewO 1994 | `anmeldestelle`, `tagDerAnmeldung`, `erledigung`, `darfBeginnen`

namespace AustrianLawLean.GewO.Anmeldung339

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 339. -/
def fassung339 : Datum := ⟨2024, 7, 23⟩
/-- Beginn der gelesenen Fassung des § 340. -/
def fassung340 : Datum := ⟨2025, 11, 1⟩
/-- Beginn der gelesenen Fassung des § 341. -/
def fassung341 : Datum := ⟨2002, 8, 1⟩

/-! ## § 339: Was in die Anmeldung gehört -/

/-- Die Art der Tätigkeit, nach der sich die Standortangabe richtet. -/
inductive Taetigkeit where
  | gewoehnlich
  /-- Freies Gewerbe der Marktfahrer. -/
  | marktfahrer
  /-- Freies Gewerbe des Feilbietens nach § 53 Abs 1 Z 1. -/
  | feilbieten
  /-- Auf einem öffentlichen Verkehrsmittel durch zwei oder mehrere Bezirke oder Bundesländer. -/
  | verkehrsmittelUeberGrenzen
  /-- In Verbindung mit Wanderveranstaltungen. -/
  | wanderveranstaltung
  deriving DecidableEq, Repr

/-- Was an der Stelle des Standortes anzugeben ist. -/
inductive Standortangabe where
  | standort | wohnanschrift | anschriftDesBuerobetriebs
  deriving DecidableEq, Repr

/-- Wo die Anmeldung zu erstatten ist: bei der Bezirksverwaltungsbehörde des Standortes; welche Anschrift als Standort gilt, richtet sich nach `standortangabe`. -/
inductive Anmeldestelle where
  | bezirksverwaltungsbehoerdeAm (ort : Standortangabe)
  deriving DecidableEq, Repr

/-- Die Angabe, die als Standort verlangt ist.
    @key 10007517/p339/abs2/satz2
    @key 10007517/p339/abs2/satz3 -/
def standortangabe (tag : Datum) (t : Taetigkeit) : Option Standortangabe :=
  seit fassung339 tag <|
    match t with
    | .gewoehnlich => .standort
    | .marktfahrer | .feilbieten => .wohnanschrift
    | .verkehrsmittelUeberGrenzen | .wanderveranstaltung => .anschriftDesBuerobetriebs

/-- Bei welcher Behörde ist anzumelden? Die Pflicht trifft, wer ein Gewerbe ausüben will.
    @key 10007517/p339/abs1 -/
def anmeldestelle (tag : Datum) (willGewerbeAusueben : Bool) (t : Taetigkeit) : Option (Aussage Anmeldestelle) :=
  (standortangabe tag t).map fun ort => if willGewerbeAusueben then .gilt (.bezirksverwaltungsbehoerdeAm ort) else .nichtGeregelt

/-- Was eine Anmeldung enthalten muss. -/
inductive Angabe where
  | genaueBezeichnungDesGewerbes | genaueAnschriftDesStandortes
  deriving DecidableEq, Repr

/-- Die fehlenden Angaben nach Abs 2 Satz 1 (die Anschrift ist die nach `standortangabe` verlangte).
    @key 10007517/p339/abs2/satz1 -/
def fehlendeAngaben (tag : Datum) (bezeichnung anschrift : Bool) : Option (List Angabe) :=
  seit fassung339 tag <|
    (if bezeichnung then [] else [.genaueBezeichnungDesGewerbes]) ++ (if anschrift then [] else [.genaueAnschriftDesStandortes])

/-- Ein anzuschließender Beleg. -/
inductive Beleg where
  /-- Urkunden über Vor- und Familienname, Wohnung, Alter und Staatsangehörigkeit. -/
  | identitaetsurkunden
  | befaehigungsbelege
  | anzeigeDerGeschaeftsfuehrerbestellung
  deriving DecidableEq, Repr

/-- Welche Belege anzuschließen sind.
    @key 10007517/p339/abs3/satz1
    @key 10007517/p339/abs3/z1
    @key 10007517/p339/abs3/z2/satz1 -/
def belege (tag : Datum) (befaehigungVorgeschrieben falldesParagraf16Abs1Satz2 : Bool) : Option (List Beleg) :=
  seit fassung339 tag <|
    Beleg.identitaetsurkunden ::
      (if befaehigungVorgeschrieben then
        [if falldesParagraf16Abs1Satz2 then Beleg.anzeigeDerGeschaeftsfuehrerbestellung else .befaehigungsbelege]
      else [])

/-- Der Tag, an dem ein Beleg eingelangt ist. Verlangt die Behörde das Original, was sie nur bei Zweifeln an der Echtheit darf, zählt erst das Original; ob eine Aufforderung ohne solche Zweifel wirkt, regelt der Satz nicht.
    @key 10007517/p339/abs4/satz2
    @key 10007517/p339/abs4/satz3 -/
def belegEingelangtAm (tag : Datum) (originalVerlangt : Bool) (zweifelAnEchtheit : Wertung) (kopieAm originalAm : Option Datum) : Option (Aussage (Option Datum)) :=
  seit fassung339 tag <|
    if !originalVerlangt then .gilt kopieAm else
    match zweifelAnEchtheit with
    | .ja => .gilt originalAm
    | _ => .nichtGeregelt

/-- Die Wege, auf denen die Behörde die Daten eines Belegs schon hat. -/
structure Datenweg where
  imGisaEingetragen : Bool
  behoerdeKannAbfragen : Bool
  durchGisaValidierbar : Bool

/-- Ist der Anmelder vom Beibringen des Belegs entbunden?
    @key 10007517/p339/abs4/satz4
    @key 10007517/p339/abs4/z1
    @key 10007517/p339/abs4/z2/satz1 -/
def belegEntbehrlich (tag : Datum) (d : Datenweg) : Option Bool :=
  seit fassung339 tag (d.imGisaEingetragen || d.behoerdeKannAbfragen || d.durchGisaValidierbar)

/-- Dürfen diese Daten abgefragt oder validiert werden? Nur erforderliche und gesetzlich gedeckte.
    @key 10007517/p339/abs4/z2/satz2 -/
def abfrageZulaessig (tag : Datum) (erforderlichZurVollziehung gesetzlicheErmaechtigung : Bool) : Option Bool :=
  seit fassung339 tag (erforderlichZurVollziehung && gesetzlicheErmaechtigung)

/-! ## § 340 Abs 1: Der Tag der Anmeldung und die Prüfung -/

/-- Der spätere zweier Tage. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Der Tag der Gewerbeanmeldung: der späteste aus dem Einlangen der Anmeldung, dem Einlangen aller Nachweise und dem Wirksamwerden der erforderlichen Befähigungsfeststellung, Nachsicht, Anerkennung oder
    Gleichhaltung. Fehlt noch eines (`none` in der Liste), gibt es ihn nicht. Nur die erforderlichen Stücke stehen in der Liste.
    @key 10007517/p340/abs1/satz4 -/
def tagDerAnmeldung (tag anmeldungEingelangt : Datum) (nachweise wirksamkeiten : List (Option Datum)) : Option (Option Datum) :=
  seit fassung340 tag <|
    (nachweise ++ wirksamkeiten).foldl (fun acc n => match acc, n with
      | some a, some b => some (spaeter a b)
      | _, _ => none) (some anmeldungEingelangt)

/-- Liegen die Voraussetzungen vor? Sie fehlen auch, wenn der Firmenwortlaut im Hinblick auf das Gewerbe erheblich irreführen würde.
    @key 10007517/p340/abs1/satz1
    @key 10007517/p340/abs1/satz5 -/
def voraussetzungen (tag : Datum) (allgemeineUndBesondere firmenwortlautErheblichIrrefuehrend : Wertung) : Option Wertung :=
  seit fassung340 tag (allgemeineUndBesondere.und firmenwortlautErheblichIrrefuehrend.nicht)

/-- Was die Behörde mit dem Ergebnis der Prüfung tun muss. -/
inductive Erledigung where
  /-- Eintragung binnen längstens drei Monaten und Verständigung mit GISA-Auszug. -/
  | eintragen
  /-- § 95: Bescheid über das Ergebnis binnen längstens drei Monaten. -/
  | feststellungsbescheid
  /-- Bescheid und Untersagung der Ausübung. -/
  | untersagen
  | offen
  deriving DecidableEq, Repr

/-- Die Erledigung der Anmeldung. Die Ziffern des § 95 erledigt ein Bescheid; fehlen Voraussetzungen, wird in jedem Fall untersagt.
    @key 10007517/p340/abs1/satz2
    @key 10007517/p340/abs2/satz1
    @key 10007517/p340/abs3 -/
def erledigung (tag : Datum) (ziffer : Nat) (vor : Wertung) : Option Erledigung :=
  seit fassung340 tag <|
    match vor with
    | .nein => .untersagen
    | .offen => .offen
    | .ja => if Baumeister99.paragraf95Ziffern.contains ziffer then .feststellungsbescheid else .eintragen

/-- Muss nach Rechtskraft eines bejahenden Bescheides umgehend eingetragen werden (§ 95-Gewerbe)?
    @key 10007517/p340/abs2/satz2 -/
def umgehendEinzutragen (tag : Datum) (bescheidBejahend rechtskraeftig : Bool) : Option (Aussage Bool) :=
  seit fassung340 tag <| if bescheidBejahend && rechtskraeftig then .gilt true else .nichtGeregelt

/-- Rechnerisches Ende der drei Monate ab dem Tag der Gewerbeanmeldung. -/
def dreiMonateEnde (tagAnmeldung : Datum) : Datum := tagAnmeldung.plusMonate 3

/-- Erledigt die Behörde innerhalb der Höchstfrist von drei Monaten? Am arbeitsfreien Fristende offen. -/
def innerhalbDreiMonate (tag tagAnmeldung erledigtAm : Datum) : Option Wertung :=
  seit fassung340 tag (rechtzeitigMitOderOhneVerschiebung (dreiMonateEnde tagAnmeldung) erledigtAm)

/-- Muss eine bei Anmeldung anhängige Nachsicht, Anerkennung oder Gleichhaltung berücksichtigt werden? Wenn sie innerhalb der drei Monate rechtskräftig erteilt wird.
    @key 10007517/p340/abs1/satz3 -/
def anhaengigesBeruecksichtigen (tag : Datum) (beiAnmeldungAnhaengig : Bool) (anmeldungEingelangt rechtskraeftigAm : Datum) : Option (Aussage Wertung) :=
  seit fassung340 tag <|
    if beiAnmeldungAnhaengig then .gilt (rechtzeitigMitOderOhneVerschiebung (dreiMonateEnde anmeldungEingelangt) rechtskraeftigAm) else .nichtGeregelt

/-! ## Ab wann darf man anfangen? -/

/-- Gewerbe und Tätigkeiten, für die über die Anmeldung hinaus noch etwas verlangt ist. Die Eintragung oder der Bescheid ist `none`, solange es sie nicht gibt. -/
inductive Beginnfall where
  /-- Nichts Zusätzliches. -/
  | gewoehnlich
  /-- § 137c Abs 3 Satz 3: die ganze Gewerbeausübung des Versicherungsvermittlers erst ab der Eintragung im GISA. -/
  | versicherungsvermittlung (eintragung : Option Datum)
  /-- § 136b Abs 2 Satz 2: die ganze Gewerbeausübung des Wertpapiervermittlers erst ab der Eintragung im GISA. -/
  | wertpapiervermittler (eintragung : Option Datum)
  /-- § 136a Abs 4 Satz 2 und Abs 9 Satz 2: beim Vermögensberater nur die Wertpapiervermittlung und die Tätigkeit als gebundener Vermittler erst ab der Eintragung. -/
  | vermittlertaetigkeitDesVermoegensberaters (eintragung : Option Datum)
  /-- § 136e Abs 2 Schlussteil Satz 2: nur die Kreditvermittlung erst ab der Eintragung im Register. -/
  | kreditvermittlung (eintragung : Option Datum)
  /-- § 127 Abs 2 Satz 2: nur die Reiseleistung, für die Sicherheit zu leisten ist, erst ab der Eintragung im Verzeichnis. -/
  | reiseleistungMitSicherheit (eingetragen inP127aBis127cGenannt vermittlerNachP127b : Bool)
  /-- § 125 Abs 3 Satz 1: nur die sicherheitsrelevanten Rauchfangkehrertätigkeiten erst mit der Rechtskraft des Bescheides nach § 340 Abs 2a. -/
  | sicherheitsrelevanteRauchfangkehrertaetigkeit (rechtskraftDesBescheids : Option Datum)
  deriving DecidableEq, Repr

/-- Ist das Zusätzliche des Falles am Tag erfüllt (`none`: vor dem Beginn der betreffenden Fassung)? -/
def zusatzErfuellt (tag : Datum) : Beginnfall → Option Bool
  | .gewoehnlich => some true
  | .versicherungsvermittlung e => VersicherungsvermittlerPflichten137b.beginnVermittlung tag e
  | .wertpapiervermittler e => Wertpapiervermittler136b.beginnWertpapiervermittler tag e
  | .vermittlertaetigkeitDesVermoegensberaters e => Vermoegensberatung136.vermittlerBeginn tag e
  | .kreditvermittlung e => Kreditvermittlung136e.beginnKreditvermittler tag e
  | .reiseleistungMitSicherheit e g v => Reisebuero126.beginnReiseleistung tag e g v
  | .sicherheitsrelevanteRauchfangkehrertaetigkeit r =>
    Rauchfangkehrer120.beginnSicherheitsrelevant tag .sicherheitsrelevant ((r.map (Datum.le · tag)).getD false)

/-- Darf das Gewerbe oder die Tätigkeit des Falles am Tag ausgeübt werden? Bei § 95-Gewerben erst mit der Rechtskraft des bejahenden Bescheides (wie `Baumeister99.beginnErlaubt`), sonst aufgrund der Anmeldung, wenn die
    Voraussetzungen vorliegen und der Tag der Gewerbeanmeldung erreicht ist. In den Fällen des `Beginnfall` muss zusätzlich das dort Verlangte erfüllt sein.
    @key 10007517/p340/abs1/satz1 -/
def darfBeginnen (tag : Datum) (ziffer : Nat) (vor : Wertung) (tagAnmeldung : Option Datum) (rechtskraftBejahenderBescheid : Option Datum) (fall : Beginnfall) : Option (Aussage Wertung) :=
  let grund : Option (Aussage Wertung) :=
    if Baumeister99.paragraf95Ziffern.contains ziffer then
      Baumeister99.beginnErlaubt tag ziffer rechtskraftBejahenderBescheid
    else
      seit fassung340 tag (.gilt (vor.und (Wertung.ofBool ((tagAnmeldung.map (Datum.le · tag)).getD false))))
  match grund, zusatzErfuellt tag fall with
  | some (.gilt w), some z => some (.gilt (w.und (Wertung.ofBool z)))
  | some .nichtGeregelt, some _ => some .nichtGeregelt
  | _, _ => none

/-! ## § 340 Abs 2a und 4 -/

/-- Muss die Behörde über die sicherheitsrelevanten Rauchfangkehrertätigkeiten binnen längstens drei Monaten einen Bescheid erlassen? Nicht, wenn zur Anmeldung schon ein rechtskräftiger Untersagungsbescheid vorliegt.
    @key 10007517/p340/abs2a/satz1 -/
def rauchfangkehrerBescheidNoetig (tag : Datum) (sicherheitsrelevanteTaetigkeiten rechtskraeftigerAbs3Bescheid : Bool) : Option (Aussage Bool) :=
  seit fassung340 tag <|
    if sicherheitsrelevanteTaetigkeiten then .gilt (!rechtskraeftigerAbs3Bescheid) else .nichtGeregelt

/-- Was nach Rechtskraft des bejahenden Rauchfangkehrer-Bescheides unverzüglich ins GISA kommt. -/
inductive Eintrag where
  | berechtigung | kehrgebiet
  deriving DecidableEq, Repr

/-- @key 10007517/p340/abs2a/satz2 -/
def rauchfangkehrerEintrag (tag : Datum) (bescheidBejahend rechtskraeftig : Bool) : Option (Aussage (List Eintrag)) :=
  seit fassung340 tag <| if bescheidBejahend && rechtskraeftig then .gilt [.berechtigung, .kehrgebiet] else .nichtGeregelt

/-- Muss die Eintragung eines Versicherungsvermittlers (§ 94 Z 76) verweigert werden, weil Recht eines Drittlandes oder Vollzugsschwierigkeiten die Aufsicht über Personen mit engen Verbindungen behindern?
    @key 10007517/p340/abs4 -/
def eintragungVerweigern (tag : Datum) (ziffer : Nat) (drittlandRechtBehindert durchsetzungBehindert : Wertung) : Option (Aussage Wertung) :=
  seit fassung340 tag <| if ziffer == 76 then .gilt (drittlandRechtBehindert.oder durchsetzungBehindert) else .nichtGeregelt

/-! ## Untätigkeit -/

/-- Kann gegen die untätige Behörde Säumnisbeschwerde erhoben werden? Bei Bescheidpflicht (§ 95, § 340 Abs 2a) nach drei Monaten (§ 8 VwGVG mit der Frist des § 340); eine bloße Eintragung ist kein Bescheid,
    dafür bleibt die Antwort offen. Eine Genehmigung durch Schweigen gibt es nicht. -/
def saeumnisbeschwerde (tag : Datum) (k : AustrianLawLean.AVG.Fristen.Kalender) (bescheidPflicht : Bool) (tagAnmeldung : Datum) (entschieden : Bool)
    (heute : AustrianLawLean.AVG.Fristen.Tag) : Option Wertung :=
  seit fassung340 tag <|
    if bescheidPflicht then
      Wertung.ofBool (AustrianLawLean.VwGVG.Beschwerde.saeumnisErhebbar k tagAnmeldung (AustrianLawLean.VwGVG.Beschwerde.entscheidungsfristMonate (some 3)) 0 entschieden heute)
    else .offen

/-! ## § 341: Ansuchen um Genehmigung eines Geschäftsführers -/

/-- Welche Belege zur Person anzuschließen sind (nur § 95-Gewerbe).
    @key 10007517/p341/t1/satz1 -/
def geschaeftsfuehrerBelege (tag : Datum) (ziffer : Nat) : Option (Aussage (List Beleg)) :=
  seit fassung341 tag <|
    if Baumeister99.paragraf95Ziffern.contains ziffer then .gilt [.identitaetsurkunden, .befaehigungsbelege] else .nichtGeregelt

/-- Die Behörde, bei der das Ansuchen um einen Filialgeschäftsführer für eine weitere Betriebsstätte einzubringen ist. -/
inductive Ansuchenstelle where
  | behoerdeDerWeiterenBetriebsstaette
  deriving DecidableEq, Repr

/-- @key 10007517/p341/t1/satz2 -/
def filialAnsuchenstelle (tag : Datum) (ziffer : Nat) (filialgeschaeftsfuehrer weitereBetriebsstaette : Bool) : Option (Aussage Ansuchenstelle) :=
  seit fassung341 tag <|
    if Baumeister99.paragraf95Ziffern.contains ziffer && filialgeschaeftsfuehrer && weitereBetriebsstaette then .gilt .behoerdeDerWeiterenBetriebsstaette
    else .nichtGeregelt

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩
private def t0 : Datum := ⟨2026, 3, 2⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem anmeldung_vor_fassung_ohne_antwort :
    standortangabe ⟨2024, 7, 22⟩ .gewoehnlich = none ∧ erledigung ⟨2025, 10, 31⟩ 1 .ja = none ∧
    darfBeginnen ⟨2025, 10, 31⟩ 1 .ja (some t0) none .gewoehnlich = none ∧ geschaeftsfuehrerBelege ⟨2002, 7, 31⟩ 5 = none := by decide

/-- **Satz (Standort, Angaben, Belege):** Marktfahrer geben die Wohnung an, Wanderveranstalter das Büro; mit vorgeschriebenem Befähigungsnachweis die Belege, im Fall des § 16 die Anzeige. -/
theorem anmeldung_inhalt :
    standortangabe heute .gewoehnlich = some .standort ∧ standortangabe heute .feilbieten = some .wohnanschrift ∧
    standortangabe heute .marktfahrer = some .wohnanschrift ∧ standortangabe heute .verkehrsmittelUeberGrenzen = some .anschriftDesBuerobetriebs ∧
    standortangabe heute .wanderveranstaltung = some .anschriftDesBuerobetriebs ∧
    fehlendeAngaben heute true false = some [.genaueAnschriftDesStandortes] ∧
    belege heute false false = some [.identitaetsurkunden] ∧ belege heute true false = some [.identitaetsurkunden, .befaehigungsbelege] ∧
    belege heute true true = some [.identitaetsurkunden, .anzeigeDerGeschaeftsfuehrerbestellung] := by decide

/-- **Satz (Stelle, Original, Entbindung, Abfrage):** Anmeldung bei der Bezirksverwaltungsbehörde des Standortes; ein bei Zweifeln verlangtes Original zählt erst mit dem Original; ein Weg der Behörde genügt. -/
theorem belege_einlangen :
    belegEingelangtAm heute true .ja (some t0) none = some (.gilt none) ∧ belegEingelangtAm heute false .nein (some t0) none = some (.gilt (some t0)) ∧
    belegEingelangtAm heute true .ja (some t0) (some ⟨2026, 3, 9⟩) = some (.gilt (some ⟨2026, 3, 9⟩)) ∧
    belegEingelangtAm heute true .nein (some t0) none = some .nichtGeregelt ∧ belegEingelangtAm heute true .offen (some t0) none = some .nichtGeregelt ∧
    anmeldestelle heute true .gewoehnlich = some (.gilt (.bezirksverwaltungsbehoerdeAm .standort)) ∧
    anmeldestelle heute true .marktfahrer = some (.gilt (.bezirksverwaltungsbehoerdeAm .wohnanschrift)) ∧
    anmeldestelle heute false .gewoehnlich = some .nichtGeregelt ∧
    belegEntbehrlich heute ⟨false, true, false⟩ = some true ∧ belegEntbehrlich heute ⟨false, false, false⟩ = some false ∧
    abfrageZulaessig heute true false = some false := by decide

/-- **Satz (Tag der Anmeldung):** Der späteste Eingang zählt; fehlt ein Nachweis, gibt es keinen Tag. -/
theorem tag_der_anmeldung_faelle :
    tagDerAnmeldung heute t0 [some ⟨2026, 3, 9⟩] [] = some (some ⟨2026, 3, 9⟩) ∧
    tagDerAnmeldung heute t0 [some ⟨2026, 3, 1⟩] [] = some (some t0) ∧
    tagDerAnmeldung heute t0 [some ⟨2026, 3, 9⟩, none] [] = some none ∧
    tagDerAnmeldung heute t0 [] [some ⟨2026, 4, 1⟩] = some (some ⟨2026, 4, 1⟩) := by decide

/-- **Satz (Prüfung und Erledigung):** Irreführender Firmenwortlaut führt zur Untersagung; Ziffer 5 (Baumeister) braucht den Bescheid. -/
theorem pruefung_faelle :
    voraussetzungen heute .ja .ja = some .nein ∧ voraussetzungen heute .ja .nein = some .ja ∧ voraussetzungen heute .ja .offen = some .offen ∧
    erledigung heute 1 .ja = some .eintragen ∧ erledigung heute 5 .ja = some .feststellungsbescheid ∧
    erledigung heute 5 .nein = some .untersagen ∧ erledigung heute 1 .nein = some .untersagen ∧ erledigung heute 1 .offen = some .offen ∧
    umgehendEinzutragen heute true true = some (.gilt true) ∧ umgehendEinzutragen heute false true = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Fristen):** Drei Monate ab 2. März enden am 2. Juni; ein Tag danach ist zu spät. -/
theorem drei_monate_faelle :
    dreiMonateEnde t0 = ⟨2026, 6, 2⟩ ∧ innerhalbDreiMonate heute t0 ⟨2026, 6, 2⟩ = some .ja ∧
    innerhalbDreiMonate heute t0 ⟨2026, 6, 3⟩ = some .nein ∧
    anhaengigesBeruecksichtigen heute true t0 ⟨2026, 6, 2⟩ = some (.gilt .ja) ∧
    anhaengigesBeruecksichtigen heute false t0 ⟨2026, 6, 2⟩ = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Fristende am arbeitsfreien Tag):** Drei Monate ab 27. März 2026 enden am Samstag, dem 27. Juni; dort bleibt die Antwort für den Montag offen. -/
theorem drei_monate_wochenende :
    innerhalbDreiMonate heute ⟨2026, 3, 27⟩ ⟨2026, 6, 27⟩ = some .ja ∧ innerhalbDreiMonate heute ⟨2026, 3, 27⟩ ⟨2026, 6, 29⟩ = some .offen ∧
    innerhalbDreiMonate heute ⟨2026, 3, 27⟩ ⟨2026, 6, 30⟩ = some .nein := by decide

/-- **Satz (Beginn):** Beim freien Gewerbe schon ab dem Tag der Anmeldung; beim Baumeister erst ab Rechtskraft. -/
theorem beginn_faelle :
    darfBeginnen heute 1 .ja (some heute) none .gewoehnlich = some (.gilt .ja) ∧
    darfBeginnen heute 1 .ja none none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen heute 1 .ja (some ⟨2026, 12, 26⟩) none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen heute 1 .nein (some t0) none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen heute 5 .ja (some t0) none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen heute 5 .ja (some t0) (some t0) .gewoehnlich = some (.gilt .ja) := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Eintragung oder Bescheid):** Versicherungsvermittlung (Ziffer 76) und Wertpapiervermittlung erst ab der Eintragung; beim Vermögensberater (§ 95) braucht die Vermittlertätigkeit Bescheid und Eintragung; Reiseleistung und
    Rauchfangkehrer ebenso ihre Voraussetzung. -/
theorem beginn_erst_mit_eintragung_oder_bescheid :
    darfBeginnen heute 76 .ja (some t0) none (.versicherungsvermittlung none) = some (.gilt .nein) ∧
    darfBeginnen heute 76 .ja (some t0) none (.versicherungsvermittlung (some t0)) = some (.gilt .ja) ∧
    darfBeginnen heute 76 .ja (some t0) none (.versicherungsvermittlung (some ⟨2026, 12, 26⟩)) = some (.gilt .nein) ∧
    darfBeginnen heute 76 .nein (some t0) none (.versicherungsvermittlung (some t0)) = some (.gilt .nein) ∧
    darfBeginnen heute 62 .ja (some t0) none (.wertpapiervermittler none) = some (.gilt .nein) ∧
    darfBeginnen heute 75 .ja (some t0) (some t0) (.vermittlertaetigkeitDesVermoegensberaters none) = some (.gilt .nein) ∧
    darfBeginnen heute 75 .ja (some t0) (some t0) (.vermittlertaetigkeitDesVermoegensberaters (some t0)) = some (.gilt .ja) ∧
    darfBeginnen heute 75 .ja (some t0) none (.vermittlertaetigkeitDesVermoegensberaters (some t0)) = some (.gilt .nein) ∧
    darfBeginnen heute 1 .ja (some t0) none (.kreditvermittlung none) = some (.gilt .nein) ∧
    darfBeginnen heute 1 .ja (some t0) none (.kreditvermittlung (some t0)) = some (.gilt .ja) ∧
    darfBeginnen heute 1 .ja (some t0) none (.reiseleistungMitSicherheit false false false) = some (.gilt .nein) ∧
    darfBeginnen heute 1 .ja (some t0) none (.reiseleistungMitSicherheit false true false) = some (.gilt .ja) ∧
    darfBeginnen heute 55 .ja (some t0) none (.sicherheitsrelevanteRauchfangkehrertaetigkeit none) = some (.gilt .nein) ∧
    darfBeginnen heute 55 .ja (some t0) none (.sicherheitsrelevanteRauchfangkehrertaetigkeit (some t0)) = some (.gilt .ja) ∧
    darfBeginnen heute 55 .ja (some t0) none (.sicherheitsrelevanteRauchfangkehrertaetigkeit (some heute)) = some (.gilt .ja) := by decide

/-- **Satz (Rauchfangkehrer, Versicherungsvermittler, Geschäftsführer):** Je ein Fall. -/
theorem sonderfaelle :
    rauchfangkehrerBescheidNoetig heute true false = some (.gilt true) ∧ rauchfangkehrerBescheidNoetig heute true true = some (.gilt false) ∧
    rauchfangkehrerBescheidNoetig heute false false = some .nichtGeregelt ∧
    rauchfangkehrerEintrag heute true true = some (.gilt [.berechtigung, .kehrgebiet]) ∧
    eintragungVerweigern heute 76 .nein .ja = some (.gilt .ja) ∧ eintragungVerweigern heute 76 .nein .nein = some (.gilt .nein) ∧
    eintragungVerweigern heute 1 .ja .ja = some .nichtGeregelt ∧
    geschaeftsfuehrerBelege heute 5 = some (.gilt [.identitaetsurkunden, .befaehigungsbelege]) ∧ geschaeftsfuehrerBelege heute 1 = some .nichtGeregelt ∧
    filialAnsuchenstelle heute 5 true true = some (.gilt .behoerdeDerWeiterenBetriebsstaette) ∧
    filialAnsuchenstelle heute 5 false true = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Säumnis):** Vor Ablauf der drei Monate keine Säumnisbeschwerde, nach Ablauf schon; ohne Bescheidpflicht offen. -/
theorem saeumnis_faelle :
    saeumnisbeschwerde heute AustrianLawLean.AVG.Fristen.kalender2026 true t0 false (AustrianLawLean.AVG.Fristen.tagNr 2026 6 1) = some .nein ∧
    saeumnisbeschwerde heute AustrianLawLean.AVG.Fristen.kalender2026 true t0 false (AustrianLawLean.AVG.Fristen.tagNr 2026 7 1) = some .ja ∧
    saeumnisbeschwerde heute AustrianLawLean.AVG.Fristen.kalender2026 false t0 false (AustrianLawLean.AVG.Fristen.tagNr 2026 7 1) = some .offen := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Randfälle):** Rechtskraft zählt gegen die Anmeldung, nicht umgekehrt; die Säumnis beginnt ohne Zuschlag; vor der Fassung des § 136a Abs 4 gibt es keine Antwort. -/
theorem anmeldung_frist_und_fassung_randfaelle :
    anhaengigesBeruecksichtigen ⟨2026, 12, 25⟩ true ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some (.gilt .ja) ∧
    anhaengigesBeruecksichtigen ⟨2026, 12, 25⟩ true ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ = some (.gilt .nein) ∧
    saeumnisbeschwerde ⟨2026, 12, 25⟩ AustrianLawLean.AVG.Fristen.kalender2026 true ⟨2026, 3, 2⟩ false (AustrianLawLean.AVG.Fristen.tagNr 2026 6 8) = some .ja ∧
    darfBeginnen ⟨2019, 1, 27⟩ 75 .ja (some ⟨2019, 1, 2⟩) (some ⟨2019, 1, 2⟩) (.vermittlertaetigkeitDesVermoegensberaters (some ⟨2019, 1, 2⟩)) = none := by decide

set_option maxRecDepth 20000 in
/-- **Satz (beide Voraussetzungen):** Abfrage und Eintrag brauchen beide; die Säumnis beginnt am Tag nach den drei Monaten. -/
theorem beide_faelle :
    abfrageZulaessig ⟨2026, 12, 25⟩ true true = some true ∧ abfrageZulaessig ⟨2026, 12, 25⟩ false true = some false ∧
    rauchfangkehrerEintrag ⟨2026, 12, 25⟩ true false = some .nichtGeregelt ∧
    saeumnisbeschwerde ⟨2026, 12, 25⟩ AustrianLawLean.AVG.Fristen.kalender2026 true ⟨2026, 3, 2⟩ false (AustrianLawLean.AVG.Fristen.tagNr 2026 6 3) = some .ja := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem anmeldung_beginn_je_funktion :
    (∀ (t : Taetigkeit), (standortangabe ⟨2024, 7, 23⟩ t).isSome = true ∧ standortangabe ⟨2024, 7, 22⟩ t = none) ∧
    (∀ (bezeichnung anschrift : Bool), (fehlendeAngaben ⟨2024, 7, 23⟩ bezeichnung anschrift).isSome = true ∧ fehlendeAngaben ⟨2024, 7, 22⟩ bezeichnung anschrift = none) ∧
    (∀ (befaehigungVorgeschrieben falldesParagraf16Abs1Satz2 : Bool), (belege ⟨2024, 7, 23⟩ befaehigungVorgeschrieben falldesParagraf16Abs1Satz2).isSome = true ∧ belege ⟨2024, 7, 22⟩ befaehigungVorgeschrieben falldesParagraf16Abs1Satz2 = none) ∧
    (∀ (willGewerbeAusueben : Bool) (t : Taetigkeit), (anmeldestelle ⟨2024, 7, 23⟩ willGewerbeAusueben t).isSome = true ∧ anmeldestelle ⟨2024, 7, 22⟩ willGewerbeAusueben t = none) ∧
    (∀ (originalVerlangt : Bool) (zweifel : Wertung) (kopieAm originalAm : Option Datum), (belegEingelangtAm ⟨2024, 7, 23⟩ originalVerlangt zweifel kopieAm originalAm).isSome = true ∧ belegEingelangtAm ⟨2024, 7, 22⟩ originalVerlangt zweifel kopieAm originalAm = none) ∧
    (∀ (d : Datenweg), (belegEntbehrlich ⟨2024, 7, 23⟩ d).isSome = true ∧ belegEntbehrlich ⟨2024, 7, 22⟩ d = none) ∧
    (∀ (erforderlichZurVollziehung gesetzlicheErmaechtigung : Bool), (abfrageZulaessig ⟨2024, 7, 23⟩ erforderlichZurVollziehung gesetzlicheErmaechtigung).isSome = true ∧ abfrageZulaessig ⟨2024, 7, 22⟩ erforderlichZurVollziehung gesetzlicheErmaechtigung = none) ∧
    (∀ (anmeldungEingelangt : Datum) (nachweise wirksamkeiten : List (Option Datum)), (tagDerAnmeldung ⟨2025, 11, 1⟩ anmeldungEingelangt nachweise wirksamkeiten).isSome = true ∧ tagDerAnmeldung ⟨2025, 10, 31⟩ anmeldungEingelangt nachweise wirksamkeiten = none) ∧
    (∀ (allgemeineUndBesondere firmenwortlautErheblichIrrefuehrend : Wertung), (voraussetzungen ⟨2025, 11, 1⟩ allgemeineUndBesondere firmenwortlautErheblichIrrefuehrend).isSome = true ∧ voraussetzungen ⟨2025, 10, 31⟩ allgemeineUndBesondere firmenwortlautErheblichIrrefuehrend = none) ∧
    (∀ (ziffer : Nat) (vor : Wertung), (erledigung ⟨2025, 11, 1⟩ ziffer vor).isSome = true ∧ erledigung ⟨2025, 10, 31⟩ ziffer vor = none) ∧
    (∀ (bescheidBejahend rechtskraeftig : Bool), (umgehendEinzutragen ⟨2025, 11, 1⟩ bescheidBejahend rechtskraeftig).isSome = true ∧ umgehendEinzutragen ⟨2025, 10, 31⟩ bescheidBejahend rechtskraeftig = none) ∧
    (∀ (tagAnmeldung erledigtAm : Datum), (innerhalbDreiMonate ⟨2025, 11, 1⟩ tagAnmeldung erledigtAm).isSome = true ∧ innerhalbDreiMonate ⟨2025, 10, 31⟩ tagAnmeldung erledigtAm = none) ∧
    (∀ (beiAnmeldungAnhaengig : Bool) (anmeldungEingelangt rechtskraeftigAm : Datum), (anhaengigesBeruecksichtigen ⟨2025, 11, 1⟩ beiAnmeldungAnhaengig anmeldungEingelangt rechtskraeftigAm).isSome = true ∧ anhaengigesBeruecksichtigen ⟨2025, 10, 31⟩ beiAnmeldungAnhaengig anmeldungEingelangt rechtskraeftigAm = none) ∧
    (∀ (sicherheitsrelevanteTaetigkeiten rechtskraeftigerAbs3Bescheid : Bool), (rauchfangkehrerBescheidNoetig ⟨2025, 11, 1⟩ sicherheitsrelevanteTaetigkeiten rechtskraeftigerAbs3Bescheid).isSome = true ∧ rauchfangkehrerBescheidNoetig ⟨2025, 10, 31⟩ sicherheitsrelevanteTaetigkeiten rechtskraeftigerAbs3Bescheid = none) ∧
    (∀ (bescheidBejahend rechtskraeftig : Bool), (rauchfangkehrerEintrag ⟨2025, 11, 1⟩ bescheidBejahend rechtskraeftig).isSome = true ∧ rauchfangkehrerEintrag ⟨2025, 10, 31⟩ bescheidBejahend rechtskraeftig = none) ∧
    (∀ (ziffer : Nat) (drittlandRechtBehindert durchsetzungBehindert : Wertung), (eintragungVerweigern ⟨2025, 11, 1⟩ ziffer drittlandRechtBehindert durchsetzungBehindert).isSome = true ∧ eintragungVerweigern ⟨2025, 10, 31⟩ ziffer drittlandRechtBehindert durchsetzungBehindert = none) ∧
    (∀ (k : AustrianLawLean.AVG.Fristen.Kalender) (bescheidPflicht : Bool) (tagAnmeldung : Datum) (entschieden : Bool) (heute : AustrianLawLean.AVG.Fristen.Tag), (saeumnisbeschwerde ⟨2025, 11, 1⟩ k bescheidPflicht tagAnmeldung entschieden heute).isSome = true ∧ saeumnisbeschwerde ⟨2025, 10, 31⟩ k bescheidPflicht tagAnmeldung entschieden heute = none) ∧
    (∀ (ziffer : Nat), (geschaeftsfuehrerBelege ⟨2002, 8, 1⟩ ziffer).isSome = true ∧ geschaeftsfuehrerBelege ⟨2002, 7, 31⟩ ziffer = none) ∧
    (∀ (ziffer : Nat) (filialgeschaeftsfuehrer weitereBetriebsstaette : Bool), (filialAnsuchenstelle ⟨2002, 8, 1⟩ ziffer filialgeschaeftsfuehrer weitereBetriebsstaette).isSome = true ∧ filialAnsuchenstelle ⟨2002, 7, 31⟩ ziffer filialgeschaeftsfuehrer weitereBetriebsstaette = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Anmeldung339
