import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.UrhG.Schutzdauer

/-!
# Übergangsrecht: Fristverlängerungen, alte Lizenzen, wiederaufgelebte Werke, Filme, Vermieten (§ 116 UrhG, Übergangsartikel 1953 bis 2009)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 115 (`NOR40241423`), § 116 (`NOR40258200`), Art 2 (`NOR12160366`), Art 2 (`NOR40041659`), Art 2 (`NOR40074751`),
Art 2 (`NOR40078178`), Art 2 (`NOR12160191`), Art 2 (`NOR12160193`), Art 2 (`NOR12160194`), Art 2 (`NOR12160286`), Art 3 (`NOR12160192`), Art 4 (`NOR12160367`), Art 4 (`NOR40041660`), Art 4 (`NOR40074752`),
Art 18 § 1 (`NOR40109645`), Art 18 § 4 (`NOR40109646`).

Nicht im RIS als Übergangsartikel geführt, aber im Bundesgesetzblatt gelesen (kein `@key`): UrhG-Nov 1953 (BGBl. Nr. 106/1953, ausgegeben 19. August 1953; in Kraft mit dem Beitritt zur Brüsseler Fassung der Berner Übereinkunft am 14. Oktober 1953,
BGBl. Nr. 183/1953), UrhGNov 1972 (BGBl. Nr. 492/1972), UrhG-Nov 1993 (BGBl. Nr. 93/1993) und UrhG-Nov 1996 (BGBl. Nr. 151/1996) Art VII, VIII und IX.

Zitate:
* **§ 116 Abs 3 UrhG:** „Hat der Urheber (§ 10 Abs. 2 UrhG) vor dem 1. November 2013 ein Werknutzungsrecht begründet, eine Werknutzungsbewilligung erteilt oder über einen gesetzlichen Vergütungsanspruch verfügt, so erstreckt sich diese Verfügung im Zweifel nicht auf den Zeitraum der durch dieses Bundesgesetz bewirkten Verlängerung der Schutzfristen; wer jedoch ein Werknutzungsrecht oder eine Werknutzungsbewilligung gegen Entgelt erworben hat, bleibt gegen Zahlung einer angemessenen Vergütung zur Werknutzung auch während dieser Verlängerung berechtigt.“
* **§ 116 Abs 4 UrhG:** Satz 1: Soweit der Schutz nach Abs 2 wiederauflebt, dürfen vor dem 1. November 2011 bereits begonnene Vervielfältigungen auch nach dem 31. Oktober 2013 vollendet und verbreitet werden, ebenso vorher vorhandene Stücke. Satz 2: „Ferner kann derjenige, der eine Werknutzungsbewilligung über die Benutzung eines mit einem gemeinfreien Werk verbundenen Werkes vor dem 1. November 2013 entgeltlich erworben hat, die Nutzung des vormals gemeinfreien Werkes, dessen Schutz wiederauflebt, nach dem 1. November 2013 zu angemessenen Bedingungen verlangen.“
* **§ 116 Abs 6 UrhG:** „Hat eine im § 66 Abs. 1 bezeichnete Person ihre ausschließlichen Rechte dem Hersteller vor dem 1. November 2013 eingeräumt, so erstreckt sich diese Verfügung im Zweifel auf den Zeitraum der durch das Bundesgesetz BGBl. I Nr. 150/2013 bewirkten Verlängerung der Schutzfrist.“ „Im Übrigen ist Abs. 3 sinngemäß anzuwenden.“
* **§ 116 Abs 10 Satz 2 UrhG:** „§ 60 Abs. 1 und § 61 in der Fassung des Bundesgesetzes BGBl. I Nr. 99/2015 gelten für alle Werke, deren Schutzdauer am Tag des Inkrafttretens dieses Bundesgesetzes noch nicht abgelaufen ist.“
* **Art 2 Abs 1 (BGBl. Nr. 106/1953):** „Werke, die zur Zeit des Inkrafttretens dieses Bundesgesetzes keinen urheberrechtlichen Schutz genießen, weil sie nach den bisher geltenden Vorschriften nicht als im Inland erschienen anzusehen sind, erlangen durch die Änderung des § 9 Abs. 2 Urheberrechtsgesetz keinen urheberrechtlichen Schutz.“
* **Art 2 Abs 2 (1953):** Eine frühere Verfügung erstreckt sich im Zweifel nicht auf neu eingeräumte Befugnisse. **Abs 3:** „Lichtbilder, deren Schutzfrist nach den bisher geltenden Vorschriften am Tage des Inkrafttretens dieses Bundesgesetzes abgelaufen ist, erlangen dadurch, daß sie als Lichtbildwerke … anzusehen sind, nicht von neuem Schutz; im übrigen gelten die Vorschriften dieses Bundesgesetzes für Lichtbildwerke, die vor dem Inkrafttreten dieses Bundesgesetzes aufgenommen worden sind, entsprechend.“
  **Abs 4:** wiederaufgelebte Werke, wobei am Kundmachungstag begonnene Vervielfältigungen vollendet und verbreitet werden dürfen. **Abs 5:** erschienene, nach dem alten § 7 ungeschützte Werke der im § 2 Z 3 genannten Art erlangen keinen Schutz.
* **Art 3 Abs 3 (1953) und Art 2 Abs 3 (1972):** dieselbe Regel wie § 116 Abs 3 (ohne Vergütungsansprüche) für die dort bewirkten Verlängerungen, mit der Ausdehnung auf Vorträge, Lichtbilder und Schallträger.
* **Art 2 Abs 1 und 2 (BGBl. Nr. 492/1972):** Schutzfristverlängerungen ab 31. Dezember 1972, sonst ab 1. Juni 1973; sie gelten auch für ältere Werke, „bei denen an diesem Tag die Schutzfrist nach den bisherigen Bestimmungen noch nicht abgelaufen ist“.
* **Art 2 Abs 3 (BGBl. Nr. 93/1993):** „§ 16a UrhG in der Fassung dieses Bundesgesetzes gilt auch für Werkstücke, an denen das Verbreitungsrecht nach § 16 Abs. 3 UrhG vor dem 1. Jänner 1994 erloschen ist.“ „Solche Werkstücke dürfen jedoch bis 31. Dezember 1994 vermietet werden; der Urheber hat hiefür einen Anspruch auf angemessene Vergütung.“
* **Art 4 Abs 4 (BGBl. I Nr. 22/2006):** „§ 38 Abs. 1 erster Satz UrhG und § 69 Abs. 1 erster Satz UrhG in der Fassung dieses Bundesgesetzes gelten auch für den Zeitraum der durch die Urheberrechtsgesetznovelle 1972, … und die Urheberrechtsgesetz-Novelle 1996, … bewirkte Verlängerung der Schutzfrist; dem Urheber und den in § 69 Abs. 1 UrhG genannten Personen steht hiefür kein Vergütungsanspruch im Sinn des Art. II Abs. 3 UrhGNov 1972 beziehungsweise Art. VIII Abs. 3 UrhG-Nov 1996 zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage „UrhG §116“ (Justiz, 29. Dezember 2026): 1 Treffer.
* **RS0130318** (4 Ob 50/15d): »Werknutzungsrechte an Textwerken sind grundsätzlich einer Verlängerung gemäß § 116 Abs 3 UrhG bis zum (für Musik und Text nunmehr gemeinsamen) Ablauf der verlängerten Schutzfrist zugänglich, auch wenn die Schutzfrist für die entsprechenden Textwerke vor dem 1. 11. 2013 bereits abgelaufen war.«

Art. 2 bis 4 und 18 nicht abgefragt. VwGH und VfGH nicht abgefragt.

## Spannungen

**Lesarten**

* § 116 Abs 3 Halbsatz 2 spricht nur von Werknutzungsrecht und Bewilligung „gegen Entgelt“, nicht vom Vergütungsanspruch: Für diesen gibt es die Fortnutzung nicht.
* § 116 Abs 6: Im Zweifel erfasst die ausschließliche Einräumung an den Hersteller die Verlängerung; umgekehrt Abs 3 für Urheber.
* Art 2 Abs 2 (1953) entspricht § 103 mit dem Stichtag 14. Oktober 1953 (`neueBefugnis1953`).
* Art 2 Abs 4 (1953): Art I Z 11 und 12 sind die neuen §§ 60 und 61 Abs 1 (fünfzig Jahre); der Schutz lebt für schon abgelaufene Werke wieder auf.
* Art III Abs 1 und 2 (1953) verlängerten die Fristen um sieben Jahre; die Novelle 1972 hat sie aufgehoben. Abs 3 (alte Verfügungen) ist in `verlaengerungsverfuegung` gerechnet.
* Vergütungsansprüche nennen nur § 116 Abs 3 und Art VIII Abs 3 (1996); für 1953 und 1972 steht `nichtAusDieser`.
* § 116 Abs 3 Halbsatz 2 nach ausdrücklichem Ausschluss der Verlängerung: ob die Fortnutzung gegen Entgelt abdingbar ist, sagt der Text nicht (`offen`). Dasselbe gilt über Abs 6 Satz 2 für ausübende Künstler.

## Befunde

* Wer vor November 2013 gegen Entgelt eine Bewilligung erworben hat, darf auch während der Verlängerung nutzen, muss aber dafür zahlen (`urhg_alte_lizenz_mit_entgelt`).

## Annahmen

(1) Schutzfristen enden mit Jahresende (§ 64); ‚am Tag noch nicht abgelaufen‘ heißt: das alte Endjahr ist nicht vor dem Jahr des Stichtags. (2) Stichtage der Verlängerungen: 14. Oktober 1953, 31. Dezember 1972, 1. April 1996, 1. November 2013.

## Nicht modelliert

* @nicht-modelliert 10001848/p115/abs1: Umsetzungshinweis Richtlinie 2011/77/EU; ohne eigene Rechtsfolge.
* @nicht-modelliert 10001848/p115/abs2: Umsetzungshinweis Richtlinie 2012/28/EU.
* @nicht-modelliert 10001848/p115/abs3/satz1: Zuordnung zum Anwendungsbereich von Richtlinien; Auslegungshinweis ohne Rechtsfolge.
* @nicht-modelliert 10001848/p115/abs3/z1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs3/z2: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs3/s1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs4: Zuordnung zur Richtlinie 2006/116/EG.
* @nicht-modelliert 10001848/p115/abs5/satz1: Zuordnung zu Richtlinien.
* @nicht-modelliert 10001848/p115/abs5/z1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs5/z2: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs5/z3: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs5/z4: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs5/s1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs6/satz1: Zuordnung zu Richtlinien.
* @nicht-modelliert 10001848/p115/abs6/z1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs6/z2: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs6/s1: Teil der Zuordnung.
* @nicht-modelliert 10001848/p115/abs7: Umsetzungshinweis Richtlinie (EU) 2017/1564.
* @nicht-modelliert 10001848/p115/abs8: Zuordnung zur Richtlinie 2001/29/EG.
* @nicht-modelliert 10001848/p115/abs9: Umsetzungshinweis Richtlinie (EU) 2019/789.
* @nicht-modelliert 10001848/p115/abs10: Umsetzungshinweis Richtlinie (EU) 2019/790.
* @nicht-modelliert 10001848/p116/abs7: Keine Tariferhöhung der Verwertungsgesellschaften durch die Verlängerung; Tarife werden nicht gerechnet.
* @nicht-modelliert 10001848/p116/abs8: Inkrafttreten der Regeln zu verwaisten Werken am 29. Oktober 2014; die Module rechnen die geltende Fassung.
* @nicht-modelliert 10001848/p116/abs9/satz1: Inkrafttreten der Fassung 2015 am 1. Oktober 2015; Stichtage stehen dort, wo sie etwas ändern (`UrhG.Filmwerke`, `UrhG.Auslegungsregeln`).
* @nicht-modelliert 10001848/p116/abs9/satz2: Außerkrafttreten der §§ 46, 52, 54 Abs 1 Z 3a und 4 und 61a bis 61c; die früheren Nutzungsfreiheiten werden nicht gerechnet.
* @nicht-modelliert 10001848/p116/abs10/satz1: Abschluss des Urheberregisters; die Folge für alte Eintragungen rechnet `UrhG.Schutzdauer.fristende61`.
* @nicht-modelliert 10001848/p116/abs11: Richtwert der Vergütungen 2016 bis 2019; abgelaufene Sollvorschrift.
* @nicht-modelliert 10001848/p116/abs12: Inkrafttreten der Novelle 2018; die Module rechnen die geltende Fassung.
* @nicht-modelliert 10001848/p116/abs13/satz4: Inkrafttreten des § 89b Abs 7 bis 9 und § 89c am 1. März 2022; `UrhG.Plattformen` rechnet die geltende Fassung.
* @nicht-modelliert 10001848/p116/abs19: Inkrafttreten des § 81 Abs 1a in der Fassung 2023; Abmahnung bleibt nach alter und neuer Fassung gleich (`UrhG.Unterlassung`).
* @nicht-modelliert 10001848/art2@NOR12160366/t1: Umsetzungshinweis Richtlinie 96/9/EG.
* @nicht-modelliert 10001848/art2@NOR40041659/t1: Umsetzungshinweis Richtlinie 2001/29/EG.
* @nicht-modelliert 10001848/art2@NOR40074751/t1: Umsetzungshinweis Richtlinie 2001/84/EG.
* @nicht-modelliert 10001848/art2@NOR40078178/t1: Umsetzungshinweis Richtlinie 2004/48/EG.
* @nicht-modelliert 10001848/art2@NOR12160193/abs4: Bei Vorträgen vor Inkrafttreten stehen die Rechte den im § 66 Abs 1 und 2 alter Fassung Genannten zu; die alte Fassung ist nicht gelesen.
* @nicht-modelliert 10001848/art2@NOR12160193/abs7: Aufhebung von Bestimmungen der Novelle 1953.
* @nicht-modelliert 10001848/art2@NOR12160194/abs1: Übergabe alter Urheberregister an das Justizministerium; Verwaltungsvorgang.
* @nicht-modelliert 10001848/art2@NOR12160194/abs2: Einsicht in alte Register; Verfahrensregel zu § 61c alter Fassung.
* @nicht-modelliert 10001848/art2@NOR12160286/abs1: Inkrafttreten 1. März 1993.
* @nicht-modelliert 10001848/art2@NOR12160286/abs3/satz3: sinngemäße Geltung des § 16a Abs 2, 4 und 5 für den Vergütungsanspruch bis Ende 1994; abgelaufen.
* @nicht-modelliert 10001848/art2@NOR12160286/abs7: Vollziehungsklausel.
* @nicht-modelliert 10001848/art3/t1/satz1: Anmerkung zur Aufhebung von Abs 1 und 2.
* @nicht-modelliert 10001848/art18p1/t1: Gleichbehandlungsklausel zur Sprache; ohne Rechtsfolge im Urheberrecht.
* @nicht-modelliert 10001848/art18p4/t1: Altfälle von Ehepakten (Novelle 2009 zum Familienrecht); nicht Urheberrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 116 Abs 3, 4, 6, 10 UrhG, Art 2 (1953, 1972, 1993), Art 3, Art 4 Abs 4 (2006), UrhG-Nov 1996 Art VII bis IX, OGH RS0130318 | `urhg_alte_lizenz_mit_entgelt`, `urhg_label_verlaengerung`, `urhg_wiederaufleben_beispiele`, `urhg_neuschutz_1953`, `urhg_vermietung_alter_stuecke`

namespace AustrianLawLean.UrhG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)
open AustrianLawLean.UrhG.Schutzdauer (Spanne endeAbSchaffung endeLichtbild lichtbildEndeMitUebergang)

/-! ## Gilt die längere Frist für alte Werke? -/

/-- Die Novellen mit Fristverlängerung für noch laufende Schutzrechte und ihr Stichtagsjahr. -/
inductive Verlaengerung | werke1972 | darbietungUndSchalltraeger2013 | berechnung2015
  deriving DecidableEq, Repr

/-- Stichtagsjahr der jeweiligen Regel (31. Dezember 1972, 1. November 2013, 1. Oktober 2015). -/
def stichjahr : Verlaengerung → Nat
  | .werke1972 => 1972
  | .darbietungUndSchalltraeger2013 => 2013
  | .berechnung2015 => 2015

/-- Art 2 Abs 2 der Novelle 1972, § 116 Abs 5 und Abs 10 Satz 2: Gilt die neue Frist für ein altes Werk oder eine alte Aufnahme? Nur wenn die alte Frist am Stichtag noch lief (sie endet mit Jahresende, § 64).
    * @key 10001848/art2@NOR12160193/abs2
    * @key 10001848/p116/abs5
    * @key 10001848/p116/abs10/satz2 -/
def neueFristGilt (v : Verlaengerung) (altesEndjahr : Nat) : Bool := decide (stichjahr v ≤ altesEndjahr)

/-! ## Alte Verfügungen und die Verlängerung -/

/-- Die Novellen, die Schutzfristen verlängert haben: 1953, 1972, 1996 und 2013 (BGBl. I Nr. 150/2013). -/
inductive Novelle | n1953 | n1972 | n1996 | n2013
  deriving DecidableEq, Repr

/-- Tag, vor dem eine Verfügung die Verlängerung im Zweifel nicht erfasst.
    * @key 10001848/art2@NOR12160193/abs1 -/
def stichtag : Novelle → Datum
  | .n1953 => ⟨1953, 10, 14⟩
  | .n1972 => ⟨1972, 12, 31⟩
  | .n1996 => ⟨1996, 4, 1⟩
  | .n2013 => ⟨2013, 11, 1⟩

/-- Wovon wurde vor der Verlängerung verfügt? -/
inductive Verfuegung | werknutzung (gegenEntgelt : Wertung) | verguetungsanspruch
  deriving DecidableEq, Repr

/-- Was haben die Parteien über die Verlängerung vereinbart? -/
inductive Abrede | mitvereinbart | ausgeschlossen | keine | unbekannt
  deriving DecidableEq, Repr

/-- Was gilt für die Nutzung während der Verlängerung? -/
inductive Verlaengerungsnutzung | erfasst | gegenVerguetung | nichtErfasst | beimFilmhersteller | nichtAusDieser | offen
  deriving DecidableEq, Repr

/-- Die Regel ohne Filmausnahme. -/
def verfuegungOhneFilm (n : Novelle) (v : Verfuegung) (abrede : Abrede) : Verlaengerungsnutzung :=
  match abrede, v with
  | .mitvereinbart, _ => .erfasst
  | .unbekannt, _ => .offen
  | _, .verguetungsanspruch => if n == .n1953 || n == .n1972 then .nichtAusDieser else .nichtErfasst
  | .keine, .werknutzung e => (match e with | .ja => .gegenVerguetung | .nein => .nichtErfasst | .offen => .offen)
  | .ausgeschlossen, .werknutzung e => (match e with | .nein => .nichtErfasst | _ => .offen)

/-- § 116 Abs 3 (2013), Art VIII Abs 3 (1996), Art 2 Abs 3 (1972) und Art 3 Abs 3 (1953): Erstreckt sich eine frühere Verfügung auf die Verlängerung? Im Zweifel nicht; wer ein Werknutzungsrecht oder eine Bewilligung gegen
    Entgelt erworben hat, darf gegen angemessene Vergütung weiternutzen. Bei gewerbsmäßigen Filmwerken gelten für die Verlängerungen 1972 und 1996 die §§ 38 und 69 in der Fassung 2006 (Art 4 Abs 4 der Novelle 2006): die Rechte liegen
    beim Filmhersteller (`beimFilmhersteller`).
    * @key 10001848/p116/abs3
    * @key 10001848/art2@NOR12160193/abs3/satz1
    * @key 10001848/art2@NOR12160193/abs3/satz2
    * @key 10001848/art3/abs3/satz1
    * @key 10001848/art3/abs3/satz2
    * @key 10001848/art4@NOR40074752/abs4 -/
def verlaengerungsverfuegung (n : Novelle) (verfuegtAm : Datum) (v : Verfuegung) (abrede : Abrede) (gewerbsmaessigesFilmwerk : Wertung) : Verlaengerungsnutzung :=
  if !verfuegtAm.lt (stichtag n) then .nichtAusDieser
  else if n == .n1972 || n == .n1996 then
    (match gewerbsmaessigesFilmwerk with | .ja => .beimFilmhersteller | .offen => .offen | .nein => verfuegungOhneFilm n v abrede)
  else verfuegungOhneFilm n v abrede

/-- § 116 Abs 6 (2013): Erstreckt sich die frühere Verfügung eines ausübenden Künstlers auf die Verlängerung für Tonträger? Wenn er seine ausschließlichen Rechte dem Hersteller eingeräumt hat, im Zweifel ja;
    sonst und bei ausdrücklichem Ausschluss gilt Abs 3 sinngemäß (Satz 2; gegen Entgelt dann `offen`).
    * @key 10001848/p116/abs6/satz1
    * @key 10001848/p116/abs6/satz2 -/
def darbietungsverfuegung (verfuegtAm : Datum) (ausschliesslichDemHersteller : Wertung) (v : Verfuegung) (abrede : Abrede) : Verlaengerungsnutzung :=
  if !verfuegtAm.lt (stichtag .n2013) then .nichtAusDieser
  else match ausschliesslichDemHersteller with
    | .ja => (match abrede with | .keine => .erfasst | _ => verfuegungOhneFilm .n2013 v abrede)
    | .nein => verfuegungOhneFilm .n2013 v abrede
    | .offen => .offen

/-- Art 4 Abs 4 zweiter Halbsatz der Novelle 2006: Beim gewerbsmäßigen Filmwerk gibt es für die Verlängerungen 1972 und 1996 keine Vergütung nach Art II Abs 3 (1972) oder Art VIII Abs 3 (1996) für Urheber und die in § 69 Abs 1 Genannten.
    `offen`: Über anderes sagt der Absatz nichts.
    * @key 10001848/art4@NOR40074752/abs4 -/
def filmVerlaengerungsverguetung (n : Novelle) (gewerbsmaessigesFilmwerk : Wertung) : Wertung :=
  match n, gewerbsmaessigesFilmwerk with
  | .n1972, .ja | .n1996, .ja => nein
  | _, _ => offen

/-! ## Wiederaufgelebter Schutz: begonnene und vorhandene Stücke -/

/-- Darf ein Stück eines wiederaufgelebten Werkes noch vollendet und verbreitet werden? § 116 Abs 4 Satz 1 (2013: begonnen oder vorhanden vor dem 1. November 2011), Art VIII Abs 4 der Novelle 1996 (vor dem 1. Juli 1995;
    gilt nach Art IX Abs 2 auch für nachgelassene Werke) und Art 2 Abs 4 der Novelle 1953 (am Tag der Kundmachung, dem 19. August 1953, begonnen oder vorhanden). Die Novelle 1972 hat keine solche Regel.
    * @key 10001848/p116/abs4/satz1
    * @key 10001848/art2@NOR12160191/abs4 -/
def wiederaufgelebtStueckFrei (n : Novelle) (wiederaufgelebt : Wertung) (begonnenOderVorhandenAm : Datum) : Anspruchsfolge :=
  match n, wiederaufgelebt with
  | .n1972, _ => .nichtAusDieser
  | _, .nein => .nichtAusDieser
  | _, .offen => .offen
  | .n1953, .ja => if begonnenOderVorhandenAm.le ⟨1953, 8, 19⟩ then .besteht else .nichtAusDieser
  | .n1996, .ja => if begonnenOderVorhandenAm.lt ⟨1995, 7, 1⟩ then .besteht else .nichtAusDieser
  | .n2013, .ja => if begonnenOderVorhandenAm.lt ⟨2011, 11, 1⟩ then .besteht else .nichtAusDieser

/-- § 116 Abs 4 Satz 2: Kann die Inhaberin einer vor November 2013 entgeltlich erworbenen Bewilligung für das verbundene Werk die Nutzung des wiederaufgelebten Werkes zu angemessenen Bedingungen verlangen?
    * @key 10001848/p116/abs4/satz2 -/
def verbundeneNutzungVerlangbar (entgeltlichErworben : Datum) (verbundenMitGemeinfreiem gegenEntgelt wiederaufgelebt : Wertung) : Anspruchsfolge :=
  if !entgeltlichErworben.lt (stichtag .n2013) then .nichtAusDieser
  else match und verbundenMitGemeinfreiem (und gegenEntgelt wiederaufgelebt) with | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

/-! ## UrhG-Novelle 1996: Schutzfristen und nachgelassene Werke (Art VIII und IX, BGBl. Nr. 151/1996) -/

/-- Art VIII Abs 1 und 2: Letztes Schutzjahr für Werke, Vorträge, Lichtbilder und Rundfunksendungen, die vor dem 1. April 1996 entstanden sind. Keine Verkürzung einer laufenden Frist (Abs 1); die längere gilt, wenn die alte am
    1. Juli 1995 noch lief (sie endet mit Jahresende) oder das Recht an diesem Tag in einem EWR-Staat geschützt war und dort noch lief (Abs 2 Z 1 und 2). Jüngere Gegenstände folgen dem neuen Recht. `entstandenAm`: Entstehung, Vortrag, Aufnahme oder Sendung.
    Ob der Gegenstand nach dem alten Recht überhaupt geschützt war, prüft die Funktion nicht. -/
def fristNach1996 (altesEndjahr neuesEndjahr : Nat) (entstandenAm : Datum) (imEwrGeschuetztAm1Juli1995 : Wertung) : Spanne :=
  let lang := max altesEndjahr neuesEndjahr
  if !entstandenAm.lt ⟨1996, 4, 1⟩ then ⟨neuesEndjahr, neuesEndjahr⟩
  else if 1995 ≤ altesEndjahr then ⟨lang, lang⟩
  else match imEwrGeschuetztAm1Juli1995 with
    | .ja => ⟨lang, lang⟩
    | .nein => ⟨altesEndjahr, altesEndjahr⟩
    | .offen => ⟨altesEndjahr, lang⟩

/-- Art IX Abs 1: Gilt das Gesetz für ein nachgelassenes Werk? Veröffentlicht nach dem 30. Juni 1995 im Sinn des § 76b oder am 1. Juli 1995 in einem EWR-Staat so geschützt. -/
def nachgelasseneErfasst1996 (veroeffentlichtAm : Datum) (imEwrGeschuetzt1995 : Wertung) : Wertung :=
  oder (Wertung.ofBool (Datum.lt ⟨1995, 6, 30⟩ veroeffentlichtAm)) imEwrGeschuetzt1995

/-- Art VII: Darf der Mithersteller die Satellitensendung eines Filmwerks nur mit Zustimmung des beeinträchtigten Mitherstellers gestatten? Alle fünf Voraussetzungen. `nichtAusDieser`: diese Regel verlangt keine Zustimmung. -/
def satellitenZustimmungNoetig (mehrereStaaten einMithersteller_Ewr vertragVor1April1996 senderechtNachGebietenOhneSatellitRegel beeintraechtigtAusschliesslichesRecht : Wertung) : Anspruchsfolge :=
  match und mehrereStaaten (und einMithersteller_Ewr (und vertragVor1April1996 (und senderechtNachGebietenOhneSatellitRegel beeintraechtigtAusschliesslichesRecht))) with
  | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

/-! ## Kein neuer Schutz durch die Novelle 1953 -/

/-- Fälle, in denen die Änderungen von 1953 keinen Schutz bringen. -/
inductive Fall1953
  /-- Abs 1: Werk ohne Schutz, weil nach altem Recht nicht im Inland erschienen. -/
  | inlandsbegriff (damalsUngeschuetzt : Wertung)
  /-- Abs 3: Lichtbild, dessen Schutzfrist nach altem Recht beim Inkrafttreten abgelaufen war. -/
  | lichtbildwerk (fristAbgelaufen : Wertung)
  /-- Abs 5: Werk der in § 2 Z 3 genannten Art, erschienen und nach altem § 7 ungeschützt. -/
  | werkDes2Z3 (erschienenUndUngeschuetzt : Wertung)
  deriving DecidableEq, Repr

/-- Art 2 Abs 1, 3 und 5 der Novelle 1953: Bleibt das Werk trotz der Änderungen ohne Schutz? `besteht`: die Ausnahme greift; `nichtAusDieser`: diese Regeln sperren nicht.
    * @key 10001848/art2@NOR12160191/abs1
    * @key 10001848/art2@NOR12160191/abs3
    * @key 10001848/art2@NOR12160191/abs5 -/
def bleibtUngeschuetzt1953 (f : Fall1953) : Anspruchsfolge :=
  let w := match f with | .inlandsbegriff w | .lichtbildwerk w | .werkDes2Z3 w => w
  match w with | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

/-- Art 2 Abs 2 der Novelle 1953: Erfasst eine vor dem 14. Oktober 1953 getroffene Verfügung neu eingeräumte Befugnisse? Im Zweifel nicht.
    * @key 10001848/art2@NOR12160191/abs2 -/
def neueBefugnis1953 (verfuegtAm : Datum) (ausdruecklichErfasst : Wertung) : Anspruchsfolge :=
  if !verfuegtAm.lt (stichtag .n1953) then .nichtAusDieser
  else match ausdruecklichErfasst with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-! ## Sendungen vor 1973, Vergütungen 1993, Vermieten -/

/-- Art 2 Abs 5 und 6 der Novelle 1972: Gelten der neue § 76 Abs 3 (Vergütung für Handelsschallträger, Art I Z 18) und die neuen §§ 76a (Rundfunksendungen, Art I Z 22) für eine Sendung oder Wiedergabe an diesem Tag? Nicht für frühere als 1. Juni 1973.
    * @key 10001848/art2@NOR12160193/abs5
    * @key 10001848/art2@NOR12160193/abs6 -/
def sendungsregelnNovelle1972Gelten (vorgangAm : Datum) : Bool := !vorgangAm.lt ⟨1973, 6, 1⟩

/-- Art 2 Abs 6 der Novelle 1993: Die neuen Vergütungsansprüche (§§ 45 Abs 3, 51 Abs 2, 54 Abs 2, Art I Z 5 bis 7) gelten nicht für vor dem 1. März 1993 erstmals verbreitete Werkstücke, auch nicht in der entsprechenden Geltung des § 54 Abs 2
    (Art I Z 9). `ausgeschlossen`: diese Ansprüche entstehen nicht; `nichtAusDieser`: diese Übergangsregel sperrt nicht.
    * @key 10001848/art2@NOR12160286/abs6/satz1
    * @key 10001848/art2@NOR12160286/abs6/satz2 -/
def verguetung1993Gesperrt (erstmalsVerbreitetAm : Datum) : Anspruchsfolge := if erstmalsVerbreitetAm.lt ⟨1993, 3, 1⟩ then .ausgeschlossen else .nichtAusDieser

/-- Art 2 Abs 2, 3 und 4 der Novelle 1993: Darf ein Werkstück (auch Darbietungen, Lichtbilder, Schallträger und Sendungen, Abs 4), dessen Verbreitungsrecht vor 1994 erloschen ist, ohne Zustimmung vermietet werden? Bis Ende 1994 ja, gegen Vergütung;
    ab 1995 gilt § 16a (vorbehalten). `nichtAusDieser`: Das Recht ist nicht vor 1994 erloschen oder die Vermietung lag vor dem 1. Jänner 1994 (§ 16a noch nicht in Kraft).
    * @key 10001848/art2@NOR12160286/abs2
    * @key 10001848/art2@NOR12160286/abs3/satz1
    * @key 10001848/art2@NOR12160286/abs3/satz2
    * @key 10001848/art2@NOR12160286/abs4 -/
def altesStueckVermietbar (erloschenAm vermietetAm : Datum) : Anspruchsfolge :=
  if !erloschenAm.lt ⟨1994, 1, 1⟩ || vermietetAm.lt ⟨1994, 1, 1⟩ then .nichtAusDieser
  else if vermietetAm.le ⟨1994, 12, 31⟩ then .besteht else .ausgeschlossen

/-! ## Beispiele -/

/-- **Lizenz von 2010, Verlängerung 2013:** Im Zweifel ist die Verlängerung nicht erfasst, aber gegen Vergütung nutzbar; unentgeltlich erworben endet die Nutzung mit der alten Frist. -/
theorem urhg_alte_lizenz_mit_entgelt :
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung nein) .keine nein = .nichtErfasst ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung offen) .keine nein = .offen ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung ja) .ausgeschlossen nein = .offen ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung nein) .ausgeschlossen nein = .nichtErfasst ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ .verguetungsanspruch .keine nein = .nichtErfasst ∧
    verlaengerungsverfuegung .n1996 ⟨1990, 1, 1⟩ .verguetungsanspruch .keine nein = .nichtErfasst ∧
    verlaengerungsverfuegung .n1972 ⟨1970, 1, 1⟩ .verguetungsanspruch .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n1953 ⟨1950, 1, 1⟩ .verguetungsanspruch .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung nein) .mitvereinbart nein = .erfasst ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung ja) .unbekannt nein = .offen ∧
    verlaengerungsverfuegung .n2013 ⟨2013, 10, 31⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n2013 ⟨2013, 11, 1⟩ (.werknutzung ja) .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n1996 ⟨1996, 3, 31⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n1996 ⟨1996, 4, 1⟩ (.werknutzung ja) .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n1972 ⟨1972, 12, 30⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n1972 ⟨1972, 12, 31⟩ (.werknutzung ja) .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n1953 ⟨1953, 10, 13⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n1953 ⟨1953, 10, 14⟩ (.werknutzung ja) .keine nein = .nichtAusDieser ∧
    verlaengerungsverfuegung .n1996 ⟨1990, 1, 1⟩ (.werknutzung ja) .keine ja = .beimFilmhersteller ∧
    verlaengerungsverfuegung .n1972 ⟨1970, 1, 1⟩ (.werknutzung ja) .keine offen = .offen ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung ja) .keine ja = .gegenVerguetung := by decide

/-- **Musikerin und Label:** Wer die ausschließlichen Rechte vor November 2013 dem Hersteller eingeräumt hat, hat im Zweifel auch die zwanzig Jahre Verlängerung eingeräumt. -/
theorem urhg_label_verlaengerung :
    darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .keine = .erfasst ∧ darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .mitvereinbart = .erfasst ∧
    darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .ausgeschlossen = .offen ∧ darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung nein) .ausgeschlossen = .nichtErfasst ∧ darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .unbekannt = .offen ∧
    darbietungsverfuegung ⟨2005, 1, 1⟩ offen (.werknutzung ja) .keine = .offen ∧ darbietungsverfuegung ⟨2005, 1, 1⟩ nein (.werknutzung ja) .keine = .gegenVerguetung ∧
    darbietungsverfuegung ⟨2005, 1, 1⟩ nein (.werknutzung nein) .keine = .nichtErfasst ∧ darbietungsverfuegung ⟨2013, 11, 1⟩ ja (.werknutzung ja) .keine = .nichtAusDieser := by decide

/-- **Novelle 1996:** Ein Lichtbild wie in `Schutzdauer` (alte Frist dreißig, neue fünfzig Jahre): lief die alte 1995 noch, gilt die neue; sonst nur mit Schutz im EWR. Eine längere laufende Frist wird nicht verkürzt. -/
theorem urhg_frist_1996 :
    fristNach1996 (endeAbSchaffung 30 1960 none) (endeLichtbild 1960 none) ⟨1960, 1, 1⟩ nein = lichtbildEndeMitUebergang 1960 none nein ∧
    fristNach1996 (endeAbSchaffung 30 1960 none) (endeLichtbild 1960 none) ⟨1960, 1, 1⟩ ja = lichtbildEndeMitUebergang 1960 none ja ∧
    fristNach1996 (endeAbSchaffung 30 1960 none) (endeLichtbild 1960 none) ⟨1960, 1, 1⟩ offen = lichtbildEndeMitUebergang 1960 none offen ∧
    fristNach1996 (endeAbSchaffung 30 1965 none) (endeLichtbild 1965 none) ⟨1965, 1, 1⟩ nein = lichtbildEndeMitUebergang 1965 none nein ∧
    fristNach1996 2010 2000 ⟨1990, 1, 1⟩ nein = ⟨2010, 2010⟩ ∧ fristNach1996 1994 2014 ⟨1964, 1, 1⟩ nein = ⟨1994, 1994⟩ ∧ fristNach1996 1995 2015 ⟨1965, 1, 1⟩ nein = ⟨2015, 2015⟩ ∧
    fristNach1996 1990 2010 ⟨1996, 4, 1⟩ nein = ⟨2010, 2010⟩ ∧ fristNach1996 1990 2010 ⟨1996, 3, 31⟩ nein = ⟨1990, 1990⟩ ∧ fristNach1996 2000 2000 ⟨1970, 1, 1⟩ nein = ⟨2000, 2000⟩ := by decide

/-- **Nachgelassene Werke und Satellit:** Veröffentlichung ab 1. Juli 1995 oder EWR-Schutz an diesem Tag; die Satellitenzustimmung braucht alle fünf Voraussetzungen. -/
theorem urhg_nachgelass_und_satellit :
    nachgelasseneErfasst1996 ⟨1995, 7, 1⟩ nein = ja ∧ nachgelasseneErfasst1996 ⟨1995, 6, 30⟩ nein = nein ∧ nachgelasseneErfasst1996 ⟨1990, 1, 1⟩ ja = ja ∧ nachgelasseneErfasst1996 ⟨1990, 1, 1⟩ offen = offen ∧
    satellitenZustimmungNoetig ja ja ja ja ja = .besteht ∧ satellitenZustimmungNoetig nein ja ja ja ja = .nichtAusDieser ∧ satellitenZustimmungNoetig ja nein ja ja ja = .nichtAusDieser ∧
    satellitenZustimmungNoetig ja ja nein ja ja = .nichtAusDieser ∧ satellitenZustimmungNoetig ja ja ja nein ja = .nichtAusDieser ∧ satellitenZustimmungNoetig ja ja ja ja nein = .nichtAusDieser ∧
    satellitenZustimmungNoetig ja ja ja ja offen = .offen := by decide

/-- **Sendungen vor Juni 1973 und Werkstücke vor März 1993:** Die neuen Regeln wirken nicht zurück. -/
theorem urhg_stichtage_1972_1993 :
    sendungsregelnNovelle1972Gelten ⟨1973, 5, 31⟩ = false ∧ sendungsregelnNovelle1972Gelten ⟨1973, 6, 1⟩ = true ∧
    verguetung1993Gesperrt ⟨1993, 2, 28⟩ = .ausgeschlossen ∧ verguetung1993Gesperrt ⟨1993, 3, 1⟩ = .nichtAusDieser := by decide

/-- **Fristen am Stichtag:** Maßgeblich ist, ob die alte Frist im Stichjahr noch lief. -/
theorem urhg_neue_frist_grenzen :
    neueFristGilt .werke1972 1972 = true ∧ neueFristGilt .werke1972 1971 = false ∧ neueFristGilt .darbietungUndSchalltraeger2013 2013 = true ∧
    neueFristGilt .darbietungUndSchalltraeger2013 2012 = false ∧ neueFristGilt .berechnung2015 2015 = true ∧ neueFristGilt .berechnung2015 2014 = false := by decide

/-- **Wiederaufgelebtes Werk:** Vor den Stichtagen begonnene Stücke bleiben frei, spätere nicht; die bezahlte Bewilligung für das verbundene Werk gibt ein Nutzungsverlangen. -/
theorem urhg_wiederaufleben_beispiele :
    wiederaufgelebtStueckFrei .n2013 ja ⟨2011, 10, 31⟩ = .besteht ∧ wiederaufgelebtStueckFrei .n2013 ja ⟨2011, 11, 1⟩ = .nichtAusDieser ∧
    wiederaufgelebtStueckFrei .n1996 ja ⟨1995, 6, 30⟩ = .besteht ∧ wiederaufgelebtStueckFrei .n1996 ja ⟨1995, 7, 1⟩ = .nichtAusDieser ∧
    wiederaufgelebtStueckFrei .n1953 ja ⟨1953, 8, 19⟩ = .besteht ∧ wiederaufgelebtStueckFrei .n1953 ja ⟨1953, 8, 20⟩ = .nichtAusDieser ∧
    wiederaufgelebtStueckFrei .n1972 ja ⟨1960, 1, 1⟩ = .nichtAusDieser ∧ wiederaufgelebtStueckFrei .n2013 nein ⟨2000, 1, 1⟩ = .nichtAusDieser ∧
    wiederaufgelebtStueckFrei .n2013 offen ⟨2000, 1, 1⟩ = .offen ∧
    verbundeneNutzungVerlangbar ⟨2013, 10, 31⟩ ja ja ja = .besteht ∧ verbundeneNutzungVerlangbar ⟨2013, 11, 1⟩ ja ja ja = .nichtAusDieser ∧
    verbundeneNutzungVerlangbar ⟨2010, 1, 1⟩ ja nein ja = .nichtAusDieser ∧ verbundeneNutzungVerlangbar ⟨2010, 1, 1⟩ offen ja ja = .offen := by decide

/-- **Novelle 1953:** Wo die Ausnahme greift, bleibt es ohne Schutz. -/
theorem urhg_neuschutz_1953 :
    bleibtUngeschuetzt1953 (.inlandsbegriff ja) = .besteht ∧ bleibtUngeschuetzt1953 (.lichtbildwerk nein) = .nichtAusDieser ∧ bleibtUngeschuetzt1953 (.werkDes2Z3 offen) = .offen ∧
    neueBefugnis1953 ⟨1950, 1, 1⟩ nein = .ausgeschlossen ∧ neueBefugnis1953 ⟨1950, 1, 1⟩ ja = .besteht ∧ neueBefugnis1953 ⟨1950, 1, 1⟩ offen = .offen ∧
    neueBefugnis1953 ⟨1953, 10, 13⟩ nein = .ausgeschlossen ∧ neueBefugnis1953 ⟨1953, 10, 14⟩ nein = .nichtAusDieser := by decide

/-- **Videothek von 1993:** Ein vor 1994 verkauftes Stück durfte bis Ende 1994 gegen Vergütung vermietet werden, danach nicht ohne Zustimmung; für Filme bleibt die Verlängerungsvergütung aus. -/
theorem urhg_vermietung_alter_stuecke :
    altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1994, 1, 1⟩ = .besteht ∧ altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1994, 12, 31⟩ = .besteht ∧ altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1995, 1, 1⟩ = .ausgeschlossen ∧
    altesStueckVermietbar ⟨1994, 1, 1⟩ ⟨1994, 6, 1⟩ = .nichtAusDieser ∧ altesStueckVermietbar ⟨1990, 1, 1⟩ ⟨1993, 12, 31⟩ = .nichtAusDieser ∧
    filmVerlaengerungsverguetung .n1972 ja = nein ∧ filmVerlaengerungsverguetung .n1996 ja = nein ∧ filmVerlaengerungsverguetung .n2013 ja = offen ∧
    filmVerlaengerungsverguetung .n1996 nein = offen ∧ filmVerlaengerungsverguetung .n1996 offen = offen := by decide

end AustrianLawLean.UrhG.Uebergang
