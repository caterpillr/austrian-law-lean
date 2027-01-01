import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Übergangsrecht: Fristverlängerungen, alte Lizenzen, wiederaufgelebte Werke, Filme, Vermieten (§ 116 UrhG, Übergangsartikel 1953 bis 2009)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 115 (`NOR40241423`), § 116 (`NOR40258200`), Art 2 (`NOR12160366`), Art 2 (`NOR40041659`), Art 2 (`NOR40074751`),
Art 2 (`NOR40078178`), Art 2 (`NOR12160191`), Art 2 (`NOR12160193`), Art 2 (`NOR12160194`), Art 2 (`NOR12160286`), Art 3 (`NOR12160192`), Art 4 (`NOR12160367`), Art 4 (`NOR40041660`), Art 4 (`NOR40074752`),
Art 18 § 1 (`NOR40109645`), Art 18 § 4 (`NOR40109646`).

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
* Art 2 Abs 2 (1953) deckt sich mit § 103 (`Altwerke.neueBefugnisErfasst` rechnet den Stichtag 1936; hier ist der Tag des Inkrafttretens 1953 als Eingabe `vorInkrafttretenVerfuegt`, weil der Tag nicht gelesen ist).
* Art 2 Abs 4 (1953): Was die dort genannten Art. I Z 11 und 12 betreffen, ist nicht gelesen.

## Befunde

* Wer vor November 2013 gegen Entgelt eine Bewilligung erworben hat, darf auch während der Verlängerung nutzen, muss aber dafür zahlen (`urhg_alte_lizenz_mit_entgelt`).

## Annahmen

(1) Schutzfristen enden mit Jahresende (§ 64); ‚am Tag noch nicht abgelaufen‘ heißt: das alte Endjahr ist nicht vor dem Jahr des Stichtags. (2) Stichtage 2013 und 1972 aus dem Text; 1953 ist Eingabe.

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
* @nicht-modelliert 10001848/art2@NOR12160193/abs5: Art. I Z 18 der Novelle 1972 nicht auf frühere Sendungen; Inhalt der Ziffer nicht gelesen.
* @nicht-modelliert 10001848/art2@NOR12160193/abs6: Art. I Z 22 nicht auf frühere Sendungen; Inhalt nicht gelesen.
* @nicht-modelliert 10001848/art2@NOR12160193/abs7: Aufhebung von Bestimmungen der Novelle 1953.
* @nicht-modelliert 10001848/art2@NOR12160194/abs1: Übergabe alter Urheberregister an das Justizministerium; Verwaltungsvorgang.
* @nicht-modelliert 10001848/art2@NOR12160194/abs2: Einsicht in alte Register; Verfahrensregel zu § 61c alter Fassung.
* @nicht-modelliert 10001848/art2@NOR12160286/abs1: Inkrafttreten 1. März 1993.
* @nicht-modelliert 10001848/art2@NOR12160286/abs3/satz3: sinngemäße Geltung des § 16a Abs 2, 4 und 5 für den Vergütungsanspruch bis Ende 1994; abgelaufen.
* @nicht-modelliert 10001848/art2@NOR12160286/abs4: Erstreckung auf entsprechende Geltungen nach Art. 1 Z 8 bis 11; Ziffern nicht gelesen.
* @nicht-modelliert 10001848/art2@NOR12160286/abs6/satz1: Art. 1 Z 5 bis 7 nicht für vor März 1993 verbreitete Stücke; Inhalt der Ziffern nicht gelesen.
* @nicht-modelliert 10001848/art2@NOR12160286/abs6/satz2: Gleiches für Art. 1 Z 9 zu § 54 Abs 2.
* @nicht-modelliert 10001848/art2@NOR12160286/abs7: Vollziehungsklausel.
* @nicht-modelliert 10001848/art3/t1/satz1: Anmerkung zur Aufhebung von Abs 1 und 2.
* @nicht-modelliert 10001848/art18p1/t1: Gleichbehandlungsklausel zur Sprache; ohne Rechtsfolge im Urheberrecht.
* @nicht-modelliert 10001848/art18p4/t1: Altfälle von Ehepakten (Novelle 2009 zum Familienrecht); nicht Urheberrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 116 Abs 3, 4, 6, 10 UrhG, Art 2 (1953, 1972, 1993), Art 3, Art 4 Abs 4 (2006), OGH RS0130318 | `urhg_alte_lizenz_mit_entgelt`, `urhg_label_verlaengerung`, `urhg_wiederaufleben_beispiele`, `urhg_neuschutz_1953`, `urhg_vermietung_alter_stuecke`

namespace AustrianLawLean.UrhG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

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

/-! ## Alte Lizenzen und die Verlängerung -/

/-- Wovon wurde vor der Verlängerung verfügt? -/
inductive Verfuegung | werknutzung (gegenEntgelt : Wertung) | verguetungsanspruch
  deriving DecidableEq, Repr

/-- Was gilt für die Nutzung während der Verlängerung? -/
inductive Verlaengerungsnutzung | erfasst | gegenVerguetung | nichtErfasst | nichtAusDieser | offen
  deriving DecidableEq, Repr

/-- Lag die Verfügung vor dem Stichtag der Verlängerung von 2013? -/
def vorVerlaengerung2013 (tag : Datum) : Bool := tag.lt ⟨2013, 11, 1⟩

/-- Lag die Verfügung vor dem Stichtag der Verlängerung von 1972 (Art 2 Abs 1: Schutzfristen ab 31. Dezember 1972, Übriges ab 1. Juni 1973)?
    * @key 10001848/art2@NOR12160193/abs1 -/
def vorVerlaengerung1972 (tag : Datum) : Bool := tag.lt ⟨1972, 12, 31⟩

/-- § 116 Abs 3 (auch Art 2 Abs 3 der Novelle 1972 und Art 3 Abs 3 der Novelle 1953): Erstreckt sich eine frühere Verfügung auf die Verlängerung? `vorStichtag`: Sie lag vor dem Inkrafttreten der Verlängerung
    (`vorVerlaengerung2013`, `vorVerlaengerung1972`). `verlaengerungVereinbart`: Die Parteien haben sie ausdrücklich erfasst. Im Zweifel nicht; wer ein Werknutzungsrecht oder eine Bewilligung gegen Entgelt erworben hat, darf gegen angemessene Vergütung weiternutzen.
    * @key 10001848/p116/abs3
    * @key 10001848/art2@NOR12160193/abs3/satz1
    * @key 10001848/art2@NOR12160193/abs3/satz2
    * @key 10001848/art3/abs3/satz1
    * @key 10001848/art3/abs3/satz2 -/
def verlaengerungsverfuegung (vorStichtag : Bool) (v : Verfuegung) (verlaengerungVereinbart : Wertung) : Verlaengerungsnutzung :=
  if !vorStichtag then .nichtAusDieser
  else match verlaengerungVereinbart with
    | .ja => .erfasst
    | .offen => .offen
    | .nein => match v with
      | .werknutzung .ja => .gegenVerguetung
      | .werknutzung .nein => .nichtErfasst
      | .werknutzung .offen => .offen
      | .verguetungsanspruch => .nichtErfasst

/-- § 116 Abs 6: Erstreckt sich die frühere Verfügung eines ausübenden Künstlers auf die Verlängerung für Tonträger? Wenn er seine ausschließlichen Rechte dem Hersteller eingeräumt hat, im Zweifel ja
    (`ausgeschlossenVereinbart`: anders vereinbart); sonst gilt Abs 3 sinngemäß.
    * @key 10001848/p116/abs6/satz1
    * @key 10001848/p116/abs6/satz2 -/
def darbietungsverfuegung (vorStichtag : Bool) (ausschliesslichDemHersteller : Wertung) (v : Verfuegung) (verlaengerungVereinbart ausgeschlossenVereinbart : Wertung) : Verlaengerungsnutzung :=
  if !vorStichtag then .nichtAusDieser
  else match ausschliesslichDemHersteller with
    | .ja => (match ausgeschlossenVereinbart with | .ja => .nichtErfasst | .nein => .erfasst | .offen => .offen)
    | .nein => verlaengerungsverfuegung vorStichtag v verlaengerungVereinbart
    | .offen => .offen

/-! ## Wiederaufgelebter Schutz: begonnene und vorhandene Stücke -/

/-- § 116 Abs 4 Satz 1: Dürfen Stücke eines wiederaufgelebten Werkes noch vollendet und verbreitet werden? Begonnen oder vorhanden vor dem 1. November 2011.
    * @key 10001848/p116/abs4/satz1 -/
def wiederaufgelebtStueckFrei (wiederaufgelebt : Wertung) (begonnenOderVorhandenAm : Datum) : Anspruchsfolge :=
  match wiederaufgelebt with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja => if begonnenOderVorhandenAm.lt ⟨2011, 11, 1⟩ then .besteht else .nichtAusDieser

/-- § 116 Abs 4 Satz 2: Kann die Inhaberin einer vor November 2013 entgeltlich erworbenen Bewilligung für das verbundene Werk die Nutzung des wiederaufgelebten Werkes zu angemessenen Bedingungen verlangen?
    * @key 10001848/p116/abs4/satz2 -/
def verbundeneNutzungVerlangbar (entgeltlichErworben : Datum) (verbundenMitGemeinfreiem gegenEntgelt wiederaufgelebt : Wertung) : Anspruchsfolge :=
  if !vorVerlaengerung2013 entgeltlichErworben then .nichtAusDieser
  else match und verbundenMitGemeinfreiem (und gegenEntgelt wiederaufgelebt) with | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

/-- Art 2 Abs 4 der Novelle 1953: Am Tag der Kundmachung begonnene Vervielfältigungen dürfen vollendet und vorhandene verbreitet werden.
    * @key 10001848/art2@NOR12160191/abs4 -/
def stueckFrei1953 (amKundmachungstagBegonnenOderVorhanden : Wertung) : Anspruchsfolge :=
  match amKundmachungstagBegonnenOderVorhanden with | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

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

/-- Art 2 Abs 2 der Novelle 1953: Erfasst eine frühere Verfügung neu eingeräumte Befugnisse? Im Zweifel nicht. `vorInkrafttretenVerfuegt`: vor dem Inkrafttreten der Novelle.
    * @key 10001848/art2@NOR12160191/abs2 -/
def neueBefugnis1953 (vorInkrafttretenVerfuegt ausdruecklichErfasst : Wertung) : Anspruchsfolge :=
  match vorInkrafttretenVerfuegt, ausdruecklichErfasst with
  | .nein, _ => .nichtAusDieser
  | _, .ja => .besteht
  | .ja, .nein => .ausgeschlossen
  | _, _ => .offen

/-! ## Filme, Vermieten -/

/-- Art 4 Abs 4 der Novelle 2006: Steht dem Urheber oder ausübenden Künstler für die Verlängerung von 1972 oder 1996 beim gewerbsmäßigen Filmwerk eine Vergütung nach Art II Abs 3 (1972) oder Art VIII Abs 3 (1996) zu?
    `nein`: kein Anspruch nach diesen Bestimmungen; für anderes sagt der Absatz nichts.
    * @key 10001848/art4@NOR40074752/abs4 -/
def filmVerlaengerungsverguetung (gewerbsmaessigesFilmwerk : Wertung) : Wertung :=
  match gewerbsmaessigesFilmwerk with | .ja => nein | _ => offen

/-- Art 2 Abs 2 und 3 der Novelle 1993: Darf ein Werkstück, dessen Verbreitungsrecht vor 1994 erloschen ist, ohne Zustimmung vermietet werden? Bis Ende 1994 ja, gegen Vergütung; ab 1995 gilt § 16a (vorbehalten).
    `nichtAusDieser`: Das Recht ist nicht vor 1994 erloschen oder die Vermietung lag vor dem 1. Jänner 1994 (§ 16a noch nicht in Kraft).
    * @key 10001848/art2@NOR12160286/abs2
    * @key 10001848/art2@NOR12160286/abs3/satz1
    * @key 10001848/art2@NOR12160286/abs3/satz2 -/
def altesStueckVermietbar (erloschenAm vermietetAm : Datum) : Anspruchsfolge :=
  if !erloschenAm.lt ⟨1994, 1, 1⟩ || vermietetAm.lt ⟨1994, 1, 1⟩ then .nichtAusDieser
  else if vermietetAm.le ⟨1994, 12, 31⟩ then .besteht else .ausgeschlossen

/-! ## Beispiele -/

/-- **Verlag mit bezahlter Lizenz von 2010:** Im Zweifel ist die Verlängerung nicht erfasst, aber gegen Vergütung nutzbar; unentgeltlich erworben endet die Nutzung mit der alten Frist. -/
theorem urhg_alte_lizenz_mit_entgelt :
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung ja) nein = .gegenVerguetung ∧
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung nein) nein = .nichtErfasst ∧
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung offen) nein = .offen ∧
    verlaengerungsverfuegung true .verguetungsanspruch nein = .nichtErfasst ∧ verlaengerungsverfuegung true (.werknutzung nein) ja = .erfasst ∧
    verlaengerungsverfuegung true (.werknutzung ja) offen = .offen ∧ verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2013, 10, 31⟩) (.werknutzung ja) nein = .gegenVerguetung ∧
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2013, 11, 1⟩) (.werknutzung ja) nein = .nichtAusDieser ∧
    vorVerlaengerung1972 ⟨1972, 12, 30⟩ = true ∧ vorVerlaengerung1972 ⟨1972, 12, 31⟩ = false := by decide

/-- **Musikerin und Label:** Wer die ausschließlichen Rechte vor November 2013 dem Hersteller eingeräumt hat, hat im Zweifel auch die zwanzig Jahre Verlängerung eingeräumt. -/
theorem urhg_label_verlaengerung :
    darbietungsverfuegung true ja (.werknutzung ja) nein nein = .erfasst ∧ darbietungsverfuegung true ja (.werknutzung ja) nein ja = .nichtErfasst ∧
    darbietungsverfuegung true ja (.werknutzung ja) nein offen = .offen ∧ darbietungsverfuegung true offen (.werknutzung ja) nein nein = .offen ∧
    darbietungsverfuegung true nein (.werknutzung ja) nein nein = .gegenVerguetung ∧ darbietungsverfuegung true nein (.werknutzung nein) nein nein = .nichtErfasst ∧
    darbietungsverfuegung false ja (.werknutzung ja) nein nein = .nichtAusDieser := by decide

/-- **Fristen am Stichtag:** Maßgeblich ist, ob die alte Frist im Stichjahr noch lief. -/
theorem urhg_neue_frist_grenzen :
    neueFristGilt .werke1972 1972 = true ∧ neueFristGilt .werke1972 1971 = false ∧ neueFristGilt .darbietungUndSchalltraeger2013 2013 = true ∧
    neueFristGilt .darbietungUndSchalltraeger2013 2012 = false ∧ neueFristGilt .berechnung2015 2015 = true ∧ neueFristGilt .berechnung2015 2014 = false := by decide

/-- **Wiederaufgelebtes Werk:** Vor November 2011 begonnene Stücke bleiben frei, spätere nicht; die bezahlte Bewilligung für das verbundene Werk gibt ein Nutzungsverlangen. -/
theorem urhg_wiederaufleben_beispiele :
    wiederaufgelebtStueckFrei ja ⟨2011, 10, 31⟩ = .besteht ∧ wiederaufgelebtStueckFrei ja ⟨2011, 11, 1⟩ = .nichtAusDieser ∧ wiederaufgelebtStueckFrei nein ⟨2000, 1, 1⟩ = .nichtAusDieser ∧
    wiederaufgelebtStueckFrei offen ⟨2000, 1, 1⟩ = .offen ∧
    verbundeneNutzungVerlangbar ⟨2013, 10, 31⟩ ja ja ja = .besteht ∧ verbundeneNutzungVerlangbar ⟨2013, 11, 1⟩ ja ja ja = .nichtAusDieser ∧
    verbundeneNutzungVerlangbar ⟨2010, 1, 1⟩ ja nein ja = .nichtAusDieser ∧ verbundeneNutzungVerlangbar ⟨2010, 1, 1⟩ offen ja ja = .offen ∧
    stueckFrei1953 ja = .besteht ∧ stueckFrei1953 nein = .nichtAusDieser ∧ stueckFrei1953 offen = .offen := by decide

/-- **Novelle 1953:** Wo die Ausnahme greift, bleibt es ohne Schutz. -/
theorem urhg_neuschutz_1953 :
    bleibtUngeschuetzt1953 (.inlandsbegriff ja) = .besteht ∧ bleibtUngeschuetzt1953 (.lichtbildwerk nein) = .nichtAusDieser ∧ bleibtUngeschuetzt1953 (.werkDes2Z3 offen) = .offen ∧
    neueBefugnis1953 ja nein = .ausgeschlossen ∧ neueBefugnis1953 ja ja = .besteht ∧ neueBefugnis1953 nein nein = .nichtAusDieser ∧
    neueBefugnis1953 offen nein = .offen ∧ neueBefugnis1953 ja offen = .offen ∧ neueBefugnis1953 offen ja = .besteht := by decide

/-- **Videothek von 1993:** Ein vor 1994 verkauftes Stück durfte bis Ende 1994 gegen Vergütung vermietet werden, danach nicht ohne Zustimmung; für Filme bleibt die Verlängerungsvergütung aus. -/
theorem urhg_vermietung_alter_stuecke :
    altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1994, 1, 1⟩ = .besteht ∧ altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1994, 12, 31⟩ = .besteht ∧ altesStueckVermietbar ⟨1993, 12, 31⟩ ⟨1995, 1, 1⟩ = .ausgeschlossen ∧
    altesStueckVermietbar ⟨1994, 1, 1⟩ ⟨1994, 6, 1⟩ = .nichtAusDieser ∧ altesStueckVermietbar ⟨1990, 1, 1⟩ ⟨1993, 12, 31⟩ = .nichtAusDieser ∧
    filmVerlaengerungsverguetung ja = nein ∧ filmVerlaengerungsverguetung nein = offen ∧ filmVerlaengerungsverguetung offen = offen := by decide

end AustrianLawLean.UrhG.Uebergang
