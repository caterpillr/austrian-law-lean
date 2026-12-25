import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Entziehung87
import AustrianLawLean.GewO.EntzugNachWegfall
import AustrianLawLean.GewO.Uebergang11
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.GewO.Aussage

/-!
# Gewerbeordnung: Zuverlässigkeitsgewerbe, Augenoptik und Baumeister (§§ 95, 98, 99 GewO 1994)

Bei bestimmten Gewerben prüft die Behörde zuerst, ob die Person zuverlässig ist; erst danach darf sie beginnen. Für Brillen und Kontaktlinsen ist festgelegt, wer was darf. Der Baumeister darf Bauten planen,
leiten und ausführen, manche Arbeiten anderer Gewerbe selbst erledigen und muss eine Haftpflichtversicherung haben, deren Höhe vom Umsatz abhängt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 95 (`NOR40084840`), § 98 (`NOR40032605`), § 99 (`NOR40194283`). § 95 seit 1. Jänner 2007, § 98 seit 1. August 2002, § 99 seit 18. Juli
2017. Die Umsatzschwelle des § 221 Abs 2 Z 2 UGB ist aus dem Modul zur Rechnungslegung übernommen (50 Millionen Euro für Geschäftsjahre ab 1. Jänner 2024); für frühere Jahre gibt das Modul keine Antwort.

Zitate:
* **§ 95 GewO 1994:**
  * § 95 Abs 1 Satz 1: „Bei den im § 94 Z 5, 10, 16, 18, 25, 32, 36, 56, 62, 65, 75, 80 und 82 angeführten Gewerben ist von der Behörde zu überprüfen, ob der Bewerber oder, falls sich eine juristische Person oder eingetragene Personengesellschaft um die Gewerbeberechtigung bewirbt, die im § 13 Abs. 7 genannten Personen die für die Ausübung des Gewerbes erforderliche Zuverlässigkeit (§ 87 Abs. 1 Z 3) besitzen.“
  * § 95 Abs 1 Satz 2: „Mit der Gewerbeausübung darf der Anmelder erst mit der Rechtskraft des Bescheides gemäß § 340 beginnen.“
  * § 95 Abs 2 Satz 1: „Bei den im Abs. 1 angeführten Gewerben ist die Bestellung eines Geschäftsführers oder eines Filialgeschäftsführers für die Ausübung des Gewerbes genehmigungspflichtig.“
  * § 95 Abs 2 Satz 2: „Die Genehmigung ist auf Ansuchen des Gewerbeinhabers zu erteilen, wenn die im § 39 Abs. 2 bzw. § 47 Abs. 2 angeführten Voraussetzungen erfüllt sind.“
* **§ 98 GewO 1994:**
  * § 98 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Augenoptik (§ 94 Z 2) bedarf es für die Anpassung und Abgabe von Korrektionsbrillen einschließlich der Brillenglasbestimmung.“
  * § 98 Abs 1 Satz 2: „Die Augenoptiker haben die genannten Arbeiten durch hiefür ausgebildete Fachkräfte ausführen zu lassen.“
  * § 98 Abs 2: „Einer Gewerbeberechtigung für das Gewerbe der Kontaktlinsenoptik (§ 94 Z 41) bedarf es für den Kleinhandel mit Kontaktlinsen und das Anpassen von Kontaktlinsen.“
  * § 98 Abs 3: „Gewerbetreibende, die sowohl den Befähigungsnachweis für das Gewerbe der Augenoptik als auch für das Gewerbe der Kontaktlinsenoptik erbringen, dürfen die Bezeichnung … Optometrist … führen.“
* **§ 99 GewO 1994:**
  * § 99 Abs 1 Satz 1: „Der Baumeister (§ 94 Z 5) ist berechtigt,“
  * § 99 Abs 1 Z 1: „Hochbauten, Tiefbauten und andere verwandte Bauten zu planen und zu berechnen,“
  * § 99 Abs 1 Z 2: „Hochbauten, Tiefbauten und andere verwandte Bauten zu leiten und die Bauaufsicht durchzuführen,“
  * § 99 Abs 1 Z 3: „Hochbauten, Tiefbauten und andere verwandte Bauten nach Maßgabe des Abs. 2 auch auszuführen und Hochbauten, Tiefbauten und andere verwandte Bauten abzubrechen,“
  * § 99 Abs 1 Z 4: „Gerüste aufzustellen, für die statische Kenntnisse erforderlich sind,“
  * § 99 Abs 1 Z 5: „zur Projektentwicklung, -leitung und -steuerung, zum Projektmanagement sowie zur Übernahme der Bauführung,“
  * § 99 Abs 1 Z 6: „im Rahmen seiner Gewerbeberechtigung zur Vertretung seines Auftraggebers vor Behörden und Körperschaften öffentlichen Rechts.“
  * § 99 Abs 2 Satz 1: „Der Baumeister ist weiters berechtigt, auch die Arbeiten anderer Gewerbe im Rahmen seiner Bauführung zu übernehmen, zu planen und zu berechnen und zu leiten.“
  * § 99 Abs 2 Satz 2: „Er ist auch berechtigt, diese Arbeiten im Rahmen seiner Bauführung selbst auszuführen, soweit es sich um Tätigkeiten der Betonwarenerzeuger, Kunststeinerzeuger, Terrazzomacher, Schwarzdecker, Estrichhersteller, Steinholzleger, Gärtner, Stuckateure und Trockenausbauer, Wärme-, Kälte-, Schall- und Branddämmer und der Abdichter gegen Feuchtigkeit und Druckwasser handelt.“
  * § 99 Abs 2 Satz 3: „Die Herstellung von Estrich und Trockenausbauertätigkeiten darf der Baumeister unabhängig von einer Bauführung übernehmen und ausführen.“
  * § 99 Abs 2 Satz 4: „Soweit es sich um Arbeiten von nicht in diesem Absatz genannten Gewerben handelt, hat er sich zur Ausführung dieser Arbeiten der hiezu befugten Gewerbetreibenden zu bedienen.“
  * § 99 Abs 2 Satz 5: „Weiters ist er unbeschadet der Rechte der Brunnenmeister zur Durchführung von Tiefbohrungen aller Art berechtigt.“
  * § 99 Abs 3: „Die Befähigung für Tätigkeiten gemäß Abs. 1 Z 1 und 2 kann nur im Wege eines Befähigungsnachweises gemäß § 18 Abs. 1 erbracht werden.“
  * § 99 Abs 4: „Die Berechtigung anderer Gewerbetreibender, die im Zusammenhang mit der Planung technischer Anlagen und Einrichtungen erforderlichen Vorentwürfe auf dem Gebiet des Hoch- und Tiefbaues zu verfassen, bleibt unberührt.“
  * § 99 Abs 5 Satz 1: „Wird das Gewerbe der Baumeister in einem Umfang angemeldet, der nicht das Recht zur umfassenden Planung gemäß Abs. 1 Z 1 beinhaltet, hat der Gewerbeanmelder die Bezeichnung … Baugewerbetreibender … unter Beifügung der entsprechenden Einschränkung zu verwenden.“
  * § 99 Abs 5 Satz 2: „Nur Gewerbetreibende, deren Gewerbeberechtigung das Recht zur umfassenden Planung gemäß Abs. 1 Z 1 beinhaltet, dürfen die Bezeichnung … Baumeister … verwenden.“
  * § 99 Abs 5 Satz 3: „Gewerbetreibende, die zur Ausübung des Baumeistergewerbes eingeschränkt auf die Ausführung von Bauten berechtigt sind, dürfen keine Bezeichnung verwenden, die den Eindruck erwecken könnte, dass sie zur Planung von Bauten berechtigt sind.“
  * § 99 Abs 6 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit hat auf Antrag des Gewerbetreibenden innerhalb von drei Monaten durch Bescheid festzustellen, dass der Gewerbetreibende, dessen Gewerbeberechtigung das Recht zur umfassenden Planung gemäß § 99 Abs. 1 Z 1 beinhaltet, neben der Bezeichnung … Baumeister … auch die Bezeichnung … Gewerblicher Architekt … verwenden darf, wenn er“
  * § 99 Abs 6 Z 1 Satz 1: „einen Ausbildungsnachweis entsprechend Art. 49 der Richtlinie 2005/36/EG“
  * § 99 Abs 6 Z 1 lit a: „entweder auf Grund der erfolgreichen Ablegung der Reifeprüfung an einer einschlägigen inländischen höheren technischen Lehranstalt (Hochbau) erworben hat und mindestens zehn Jahre als Baugewerbetreibender oder in einer dem gleichzuhaltenden Funktion tätig war“
  * § 99 Abs 6 Z 1 lit b: „oder auf Grund eines inländischen einschlägigen Hochschul(Universitäts)studiums erworben hat und“
  * § 99 Abs 6 Z 2: „in einem anderen Mitgliedstaat des Europäischen Wirtschaftsraumes oder der Europäischen Union auf Grund der dort geltenden Vorschriften und Normen oder auch nur tatsächlich von der Übernahme von öffentlichen Aufträgen auf dem Fachgebiet seiner Gewerbeberechtigung oder von der Beteiligung an öffentlichen Ausschreibungen oder auf Grund der dort geltenden Vorschriften und Normen von der Übernahme von privaten Aufträgen oder von der Beteiligung an privaten Ausschreibungen nur deshalb ausgeschlossen wurde, weil er diese Bezeichnung nicht führen darf, sofern dieser Ausschluss nicht nur gegenüber einem inländischen Wettbewerbsteilnehmer wirksam wird.“
  * § 99 Abs 7 Satz 1: „Die zur Ausübung des Baumeistergewerbes (§ 94 Z 5) oder der dem Baumeistergewerbe entstammenden Teilgewerbe berechtigten Gewerbetreibenden haben für ihre Berufstätigkeit eine Haftpflichtversicherung für Personen-, Sach- und Vermögensschäden abzuschließen.“
  * § 99 Abs 7 Satz 2: „Die Haftpflichtversicherung muss bei einem Unternehmen erfolgen, das zum Geschäftsbetrieb in Österreich befugt ist.“
  * § 99 Abs 7 Satz 3: „Die Versicherungssumme hat zu betragen:“
  * § 99 Abs 7 Z 1: „Für einen zur Ausübung des Baumeistergewerbes (§ 94 Z 5) oder der dem Baumeistergewerbe entstammenden Teilgewerbe berechtigten Gewerbetreibenden mit höchstens einem jährlichen Umsatz gemäß § 221 Abs. 2 Z 2 in Verbindung mit § 221 Abs. 4 Unternehmensgesetzbuch: mindestens 1 000 000 Euro pro Schadensfall, wobei es zulässig ist, die Versicherungsleistung pro jährlicher Versicherungsperiode auf 3 000 000 Euro zu beschränken.“
  * § 99 Abs 7 Z 2: „Für einen zur Ausübung des Baumeistergewerbes (§ 94 Z 5) oder der dem Baumeistergewerbe entstammenden Teilgewerbe berechtigten Gewerbetreibenden mit mehr als einem jährlichen Umsatz gemäß § 221 Abs. 2 Z 2 in Verbindung mit § 221 Abs. 4 Unternehmensgesetzbuch: mindestens 5 000 000 Euro pro Schadensfall, wobei es zulässig ist, die Versicherungsleistung pro jährlicher Versicherungsperiode auf 15 000 000 Euro zu beschränken.“
  * § 99 Abs 7 Schlussteil: „Für diese Pflichtversicherungssummen darf ein Selbstbehalt von höchstens fünf vH dieser Summen pro Schadensfall vereinbart werden.“
  * § 99 Abs 8: „Bei der Anmeldung des Baumeistergewerbes (§ 94 Z 5) oder eines dem Baumeistergewerbe entstammenden Teilgewerbes ist zusätzlich zu den Erfordernissen gemäß § 339 Abs. 3 der Nachweis der Haftpflichtversicherung für Personen-, Sach- und Vermögensschäden gemäß Abs. 7 zu erbringen.“
  * § 99 Abs 9 Satz 1: „Bei Leistungsfreiheit des Versicherers gegenüber dem Versicherungsnehmer aus der Haftpflichtversicherung für Personen-, Sach- und Vermögensschäden gelten betreffend die Meldung des Versicherers an die für den das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausübenden Gewerbetreibenden örtlich zuständige Behörde und betreffend die Haftung des Versicherers in Ansehung eines Dritten die Bestimmungen des § 92 GewO 1994 und die Bestimmungen der §§ 158b bis 158i des VersVG, BGBl. Nr. 2/1959, in der geltenden Fassung.“
  * § 99 Abs 9 Satz 2: „§ 158c Abs. 2 VersVG gilt mit der Maßgabe, dass der Umstand, der das Nichtbestehen oder die Beendigung des Versicherungsverhältnisses zur Folge hat, gegenüber dem Dritten erst nach Ablauf von zwei Monaten wirksam wird, nachdem der Versicherer diesen Umstand der Behörde angezeigt hat.“
  * § 99 Abs 10 Satz 1: „Bei Wegfall der Haftpflichtversicherung für Personen-, Sach- und Vermögensschäden im Sinne von Abs. 7 hat die Behörde unverzüglich ein Gewerbeentziehungsverfahren einzuleiten und, wenn eine neuerliche Haftpflichtversicherung für Personen-, Sach- und Vermögensschäden nicht unverzüglich nachgewiesen wird, die Gewerbeberechtigung längstens binnen zwei Monaten zu entziehen.“
  * § 99 Abs 10 Satz 2: „§ 361 Abs. 2 ist in diesem Fall nicht anzuwenden.“
  * § 99 Abs 10 Satz 3: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 99 Abs 10 Satz 4: „Die Einleitung des Gewerbeentziehungsverfahrens ist im GISA zu vermerken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Die Nebenrechte bleiben dem Baumeister.** VwGH 2006/04/0148 (ECLI:AT:VWGH:2010:2006040148.X01): § 99 Abs 2 sagt ‚weiters‘; § 32 gilt daneben.
* **Die Bezeichnungsregel des § 99 Abs 5 gilt nur für Anmeldungen nach der Novelle BGBl. I Nr. 85/2012.** VwGH Ro 2017/04/0016 (ECLI:AT:VWGH:2018:RO2017040016.J07).
* **Die individuelle Befähigung nach § 19 genügt auch bei der Genehmigung des Geschäftsführers nach § 95 Abs 2.** VwGH Ro 2015/04/0007 (ECLI:AT:VWGH:2017:RO2015040007.J01).

* **Der Verkauf von Korrektionsbrillen war nach früherer Rechtslage nicht zwingend vorbehalten.** VwGH 97/04/0120 (ECLI:AT:VWGH:1997:1997040120.X02) zum damaligen § 96; der heutige § 98 nennt die Abgabe
  ausdrücklich.

## Befunde

* **‚Baugewerbetreibender‘ muss sich nur nennen, wer sein Gewerbe ab 14. September 2012 ohne umfassende Planung angemeldet hat (`bezeichnungspflicht_ab_anmeldung`).**
* **Alle Gewerbe des § 95 sind reglementierte Gewerbe (`paragraf95_alle_reglementiert`).**
* **Bei diesen Gewerben darf erst nach rechtskräftigem Bescheid begonnen werden (`beginn_erst_mit_rechtskraft`).**
* **Estrich und Trockenausbau darf der Baumeister auch ohne eigene Bauführung ausführen; andere Arbeiten wie Elektroinstallationen muss er befugten Gewerbetreibenden überlassen (`ausfuehren_oder_befugte`).**
* **Über 50 Millionen Euro Umsatz sind die Mindestsummen fünfmal so hoch (`versicherung_nach_umsatz`).**
* **Ein einzelnes Jahr über der Schwelle ändert die Stufe nicht (`ein_jahr_aendert_nichts`).**
* **Die Bezeichnung ‚Gewerblicher Architekt‘ braucht Ausbildung und einen Ausschluss im Ausland nur wegen der fehlenden Bezeichnung (`gewerblicher_architekt`).**

## Annahmen

* Zum Wegfall der Versicherung mit sofort nachgewiesener neuer Versicherung steht die Spannung zwischen § 99 Abs 10 und § 87 Abs 1 Z 4d im Modul zur Entziehung; `entzugInDerFrist` antwortet in diesem Fall `offen`.
* Die zwei Monate des § 99 Abs 10 zählen ab dem Wegfall oder ab der Einleitung des Verfahrens; zwischen beiden Rechnungen ist offen.
* Die zwei Monate gegenüber Dritten (§ 99 Abs 9) laufen ohne Verschiebung; am Tag des Ablaufs selbst wirkt der Umstand noch nicht.
* Der Selbstbehalt von fünf vH bezieht sich auf die vorgeschriebene Mindestsumme je Schadensfall.
* ‚Höchstens … Umsatz‘ wird wie in § 221 Abs 4 UGB nach zwei aufeinanderfolgenden Stichtagen beurteilt; nach Neugründung oder Umgründung schon nach dem ersten.

## Nicht modelliert

* @nicht-modelliert 10007517/p99/abs4: Vorbehalt zugunsten anderer Gewerbetreibender ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p99/abs2/satz5: Tiefbohrungen aller Art darf der Baumeister immer; der Satz hat keine Eingabe.
* @nicht-modelliert 10007517/p99/abs10/satz3: Beschwerden gegen den Entziehungsbescheid haben nie aufschiebende Wirkung; der Satz hat keine Eingabe.
* @nicht-modelliert 10007517/p99/abs10/satz2: Ausschluss des § 361 Abs 2 (Verweis auf das Verfahren).
* @nicht-modelliert 10007517/p99/abs10/satz4: Vermerk im Gewerbeinformationssystem (GISA).

Aus § 221 Abs 4 UGB sind die Ausnahme für rechtsformwechselnde Umwandlungen und der Fall der Betriebsaufgabe nicht gerechnet; für die erste zählt man als `laufend`.

Die §§ 13 Abs 7, 32, 39, 47, 158b bis 158i VersVG und 340 (Paket 8) sind hier Eingabe oder nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95, 98, 99 GewO 1994, § 221 UGB | `paragraf95_alle_reglementiert`, `beginn_erst_mit_rechtskraft`, `ausfuehren_oder_befugte`, `versicherung_nach_umsatz`, `ein_jahr_aendert_nichts`, `gewerblicher_architekt`, `bezeichnungspflicht_ab_anmeldung`

namespace AustrianLawLean.GewO.Baumeister99

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.EntzugNachWegfall (entzugBinnenZweiMonaten)

/-- Beginn der gelesenen Fassung des § 95. -/
def fassung95 : Datum := ⟨2007, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 98. -/
def fassung98 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 99. -/
def fassung99 : Datum := ⟨2017, 7, 18⟩
/-- Beginn der Geschäftsjahre mit den Schwellen der UGB-Schwellenwerte-Verordnung 2024. -/
def schwellenAb : Datum := ⟨2024, 1, 1⟩

/-! ## § 95: Prüfung der Zuverlässigkeit -/

/-- Die Ziffern des § 94, die § 95 Abs 1 nennt. -/
def paragraf95Ziffern : List Nat := [5, 10, 16, 18, 25, 32, 36, 56, 62, 65, 75, 80, 82]

/-- **§ 95 Abs 1 Satz 1:** Ob die Behörde die Zuverlässigkeit zu überprüfen hat (bei juristischen Personen und eingetragenen Personengesellschaften an den Personen des § 13 Abs 7).
    * @key 10007517/p95/abs1/satz1 -/
def zuverlaessigkeitZuPruefen (tag : Datum) (ziffer : Nat) : Option Bool :=
  seit fassung95 tag (paragraf95Ziffern.contains ziffer)

/-- **§ 95 Abs 1 Satz 2:** Bei diesen Gewerben darf erst mit der Rechtskraft des Bescheides nach § 340 begonnen werden (`none` bei `rechtskraft`: noch nicht rechtskräftig). Für andere Gewerbe sagt der Satz
    nichts (`nichtGeregelt`).
    * @key 10007517/p95/abs1/satz2 -/
def beginnErlaubt (tag : Datum) (ziffer : Nat) (rechtskraft : Option Datum) : Option (Aussage Wertung) :=
  seit fassung95 tag (
    if paragraf95Ziffern.contains ziffer then
      .gilt (Wertung.ofBool ((rechtskraft.map (Datum.le · tag)).getD false))
    else .nichtGeregelt)

/-- **§ 95 Abs 2 Satz 1:** Bei diesen Gewerben ist die Bestellung eines (Filial-)Geschäftsführers genehmigungspflichtig.
    * @key 10007517/p95/abs2/satz1 -/
def bestellungGenehmigungspflichtig (tag : Datum) (ziffer : Nat) : Option (Aussage Wertung) :=
  seit fassung95 tag (if paragraf95Ziffern.contains ziffer then .gilt .ja else .nichtGeregelt)

/-- **§ 95 Abs 2 Satz 2:** Die Genehmigung ist auf Ansuchen des Gewerbeinhabers zu erteilen, wenn § 39 Abs 2 oder § 47 Abs 2 erfüllt ist.
    * @key 10007517/p95/abs2/satz2 -/
def genehmigungZuErteilen (tag : Datum) (ansuchenDesInhabers voraussetzungenErfuellt : Bool) : Option Bool :=
  seit fassung95 tag (ansuchenDesInhabers && voraussetzungenErfuellt)

/-! ## § 98: Brillen und Kontaktlinsen -/

/-- Leistungen rund um Brille und Kontaktlinse. -/
inductive Leistung98 where
  | korrektionsbrillenAnpassenOderAbgeben
  | brillenglasbestimmung
  | kontaktlinsenKleinhandel
  | kontaktlinsenAnpassen
  | fertiglesebrillen
  deriving DecidableEq, Repr

/-- Welches Gewerbe die Leistung verlangt. -/
inductive Vorbehalt98 where
  | augenoptik
  | kontaktlinsenoptik
  | offen
  deriving DecidableEq, Repr

/-- **§ 98 Abs 1 Satz 1 und Abs 2:** Korrektionsbrillen samt Brillenglasbestimmung verlangen die Augenoptik (§ 94 Z 2), Kontaktlinsen (Kleinhandel und Anpassen) die Kontaktlinsenoptik (Z 41). Zu
    Fertiglesebrillen sagt das Gesetz nichts: offen.
    * @key 10007517/p98/abs1/satz1
    * @key 10007517/p98/abs2 -/
def vorbehalten (tag : Datum) (l : Leistung98) : Option Vorbehalt98 :=
  seit fassung98 tag (match l with
    | .korrektionsbrillenAnpassenOderAbgeben | .brillenglasbestimmung => .augenoptik
    | .kontaktlinsenKleinhandel | .kontaktlinsenAnpassen => .kontaktlinsenoptik
    | .fertiglesebrillen => .offen)

/-- **§ 98 Abs 1 Satz 2:** Augenoptiker haben die Arbeiten durch ausgebildete Fachkräfte ausführen zu lassen.
    * @key 10007517/p98/abs1/satz2 -/
def ausfuehrungOhneFachkraft (tag : Datum) (ausgebildeteFachkraft : Bool) : Option (Aussage Wertung) :=
  seit fassung98 tag (if ausgebildeteFachkraft then .nichtGeregelt else .gilt .nein)

/-- **§ 98 Abs 3:** Wer beide Befähigungsnachweise erbringt, darf sich ‚Optometrist‘ nennen. Zu anderen sagt der Absatz nichts.
    * @key 10007517/p98/abs3 -/
def optometrist (tag : Datum) (befaehigungAugenoptik befaehigungKontaktlinsen : Bool) : Option (Aussage Bool) :=
  seit fassung98 tag (if befaehigungAugenoptik && befaehigungKontaktlinsen then .gilt true else .nichtGeregelt)

/-! ## § 99 Abs 1 und 3: die Rechte des Baumeisters -/

/-- Die Tätigkeiten des § 99 Abs 1 und andere. -/
inductive Taetigkeit99 where
  /-- Z 1: planen und berechnen. -/
  | planenBerechnen
  /-- Z 2: leiten und Bauaufsicht. -/
  | leitenBauaufsicht
  /-- Z 3: ausführen nach Abs 2 und abbrechen. -/
  | ausfuehrenAbbrechen
  /-- Z 4: Gerüste, die statische Kenntnisse erfordern. -/
  | gerueste
  /-- Z 5: Projektentwicklung, -leitung, -steuerung, -management, Bauführung. -/
  | projektmanagement
  /-- Z 6: Vertretung des Auftraggebers vor Behörden im Rahmen der Berechtigung. -/
  | vertretungVorBehoerden
  | andere
  deriving DecidableEq, Repr

/-- **§ 99 Abs 1:** Die aufgezählten Rechte; zu anderem sagt der Absatz nichts.
    * @key 10007517/p99/abs1/satz1
    * @key 10007517/p99/abs1/z1
    * @key 10007517/p99/abs1/z2
    * @key 10007517/p99/abs1/z3
    * @key 10007517/p99/abs1/z4
    * @key 10007517/p99/abs1/z5
    * @key 10007517/p99/abs1/z6 -/
def berechtigtNachAbs1 (tag : Datum) (t : Taetigkeit99) : Option (Aussage Bool) :=
  seit fassung99 tag (match t with
    | .andere => .nichtGeregelt
    | _ => .gilt true)

/-- **§ 99 Abs 3:** Für Planen, Berechnen, Leiten und Bauaufsicht kann die Befähigung nur über § 18 Abs 1 erbracht werden, nicht individuell. Sonst sagt der Absatz nichts.
    * @key 10007517/p99/abs3 -/
def nurBefaehigungsnachweis18 (tag : Datum) (t : Taetigkeit99) : Option (Aussage Bool) :=
  seit fassung99 tag (match t with
    | .planenBerechnen | .leitenBauaufsicht => .gilt true
    | _ => .nichtGeregelt)

/-! ## § 99 Abs 2: Arbeiten anderer Gewerbe -/

/-- Die Gewerke des § 99 Abs 2. -/
inductive Gewerk99 where
  | betonwarenerzeuger
  | kunststeinerzeuger
  | terrazzomacher
  | schwarzdecker
  | estrichhersteller
  | steinholzleger
  | gaertner
  | stukkateureTrockenausbauer
  | daemmer
  | abdichter
  /-- Ein nicht genanntes Gewerbe, etwa Elektrotechnik. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie die Arbeit ausgeführt werden darf. -/
inductive Ausfuehrung99 where
  | selbst
  /-- Durch befugte Gewerbetreibende. -/
  | ueberBefugte
  | nichtAusDiesemAbsatz
  deriving DecidableEq, Repr

/-- **§ 99 Abs 2 Satz 2 bis 4:** Innerhalb der Bauführung darf er die genannten Arbeiten selbst ausführen; Estrich und Trockenausbau auch ohne sie. Für nicht genannte Gewerke hat er befugte
    Gewerbetreibende heranzuziehen (die Nebenrechte nach § 32 bleiben davon unberührt).
    * @key 10007517/p99/abs2/satz2
    * @key 10007517/p99/abs2/satz3
    * @key 10007517/p99/abs2/satz4 -/
def ausfuehrungsrecht (tag : Datum) (g : Gewerk99) (imRahmenDerBaufuehrung : Bool) : Option Ausfuehrung99 :=
  seit fassung99 tag (match g with
    | .estrichhersteller | .stukkateureTrockenausbauer => .selbst
    | .anderes => if imRahmenDerBaufuehrung then .ueberBefugte else .nichtAusDiesemAbsatz
    | _ => if imRahmenDerBaufuehrung then .selbst else .nichtAusDiesemAbsatz)

/-- **§ 99 Abs 2 Satz 1:** Im Rahmen der Bauführung darf er Arbeiten anderer Gewerbe übernehmen, planen, berechnen und leiten.
    * @key 10007517/p99/abs2/satz1 -/
def uebernehmenPlanenLeiten (tag : Datum) (imRahmenDerBaufuehrung : Bool) : Option (Aussage Bool) :=
  seit fassung99 tag (if imRahmenDerBaufuehrung then .gilt true else .nichtGeregelt)

/-! ## § 99 Abs 5 und 6: die Bezeichnungen -/

/-- Was mit der Bezeichnung gilt. -/
structure Bezeichnung99 where
  /-- ‚Baumeister‘ zulässig. -/
  baumeister : Wertung
  /-- ‚Baugewerbetreibender‘ samt Einschränkung zu verwenden. -/
  baugewerbetreibenderPflicht : Bool
  /-- Keine Bezeichnung, die den Eindruck einer Planungsbefugnis erweckt. -/
  planungseindruckVerboten : Bool
  deriving DecidableEq, Repr

/-- Inkrafttreten der Novelle BGBl. I Nr. 85/2012, mit der Abs 5 Satz 1 eingefügt wurde. -/
def bezeichnungspflichtAb : Datum := ⟨2012, 9, 14⟩

/-- **§ 99 Abs 5:** ‚Baumeister‘ nur mit dem Recht zur umfassenden Planung; ohne dieses Recht ‚Baugewerbetreibender‘ mit Einschränkung; wer auf die Ausführung eingeschränkt ist, darf keinen Planungseindruck
    erwecken. Das Modul stellt auf den Anmeldeumfang ab. Die Pflicht zur Bezeichnung
    ‚Baugewerbetreibender‘ trifft nur Anmeldungen ab dem Inkrafttreten der Novelle BGBl. I Nr. 85/2012; für ältere folgt aus Satz 1 keine Pflicht.
    * @key 10007517/p99/abs5/satz1
    * @key 10007517/p99/abs5/satz2
    * @key 10007517/p99/abs5/satz3 -/
def bezeichnung (tag anmeldung : Datum) (umfassendePlanung nurAusfuehrung : Bool) : Option Bezeichnung99 :=
  seit fassung99 tag ⟨Wertung.ofBool umfassendePlanung, !umfassendePlanung && !Datum.lt anmeldung bezeichnungspflichtAb, nurAusfuehrung⟩

/-- Die Ausbildung für die Bezeichnung ‚Gewerblicher Architekt‘. -/
inductive Ausbildung99 where
  /-- Reifeprüfung an einer HTL (Hochbau) und Jahre als Baugewerbetreibender oder Gleichzuhaltendes. -/
  | htlHochbau (jahreTaetig : Nat)
  | inlaendischesStudium
  | andere
  deriving DecidableEq, Repr

/-- **§ 99 Abs 6:** Recht zur umfassenden Planung, Ausbildungsnachweis (HTL mit mindestens zehn Jahren oder Studium) **und** Ausschluss im EWR nur wegen der fehlenden Bezeichnung, nicht bloß gegenüber einem
    inländischen Mitbewerber.
    * @key 10007517/p99/abs6/satz1
    * @key 10007517/p99/abs6/z1/satz1
    * @key 10007517/p99/abs6/z1/lita
    * @key 10007517/p99/abs6/z1/litb
    * @key 10007517/p99/abs6/z2 -/
def gewerblicherArchitektZulaessig (tag : Datum) (umfassendePlanung : Bool) (a : Ausbildung99) (nurDeshalbAusgeschlossen nurGegenInlaender : Bool) : Option Bool :=
  seit fassung99 tag (
    umfassendePlanung &&
    (match a with
      | .htlHochbau j => decide (10 ≤ j)
      | .inlaendischesStudium => true
      | .andere => false) &&
    nurDeshalbAusgeschlossen && !nurGegenInlaender)

/-- **§ 99 Abs 6 Satz 1:** Der Bundesminister hat binnen drei Monaten durch Bescheid festzustellen.
    * @key 10007517/p99/abs6/satz1 -/
def feststellungRechtzeitig (tag antrag bescheid : Datum) : Option Wertung :=
  seit fassung99 tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate antrag 3) bescheid)

/-! ## § 99 Abs 7 bis 10: die Haftpflichtversicherung -/

/-- Die zwei Stufen nach Umsatz. -/
inductive Stufe99 where
  | bisSchwelle
  | ueberSchwelle
  deriving DecidableEq, Repr

/-- Liegt der Umsatz über der Schwelle des § 221 Abs 2 Z 2 UGB? Aus dem Modul zur Rechnungslegung. -/
def ueberSchwelle (umsatz : Nat) : Bool :=
  decide (AustrianLawLean.UGB.Rechnungslegung.zaehlMittel ⟨0, umsatz, 0, false, false⟩ = 1)

/-- Die Umsatzlage an den Abschlussstichtagen. -/
inductive Umsatzlage99 where
  /-- Neu gegründet oder umgegründet (§ 221 Abs 4 UGB): Umsatz am ersten Stichtag. -/
  | neugruendungOderUmgruendung (erstes : Nat)
  /-- Die bisherige Stufe und die Umsätze der letzten zwei Stichtage. -/
  | laufend (bisher : Stufe99) (vorletzter letzter : Nat)
  deriving DecidableEq, Repr

/-- **§ 99 Abs 7 Z 1 und 2:** Die Stufe: zwei aufeinanderfolgende Stichtage über beziehungsweise nicht über der Schwelle (§ 221 Abs 4 UGB); `none` vor 2024.
    * @key 10007517/p99/abs7/z1
    * @key 10007517/p99/abs7/z2 -/
def stufe (tag : Datum) (l : Umsatzlage99) : Option Stufe99 :=
  seit schwellenAb tag (match l with
    | .neugruendungOderUmgruendung u => if ueberSchwelle u then .ueberSchwelle else .bisSchwelle
    | .laufend bisher u1 u2 =>
      if ueberSchwelle u1 && ueberSchwelle u2 then .ueberSchwelle
      else if !ueberSchwelle u1 && !ueberSchwelle u2 then .bisSchwelle
      else bisher)

/-- Mindestsumme je Schadensfall in Euro. -/
def mindestsumme : Stufe99 → Nat
  | .bisSchwelle => 1000000
  | .ueberSchwelle => 5000000

/-- Mindestens zulässige Obergrenze je Versicherungsjahr in Euro, wenn eine vereinbart wird. -/
def mindestJahresgrenze : Stufe99 → Nat
  | .bisSchwelle => 3000000
  | .ueberSchwelle => 15000000

/-- Der angebotene Vertrag. -/
structure Vertrag99 where
  summeJeFall : Nat
  /-- Obergrenze je Versicherungsjahr (`none`: unbeschränkt). -/
  jahresgrenze : Option Nat
  selbstbehalt : Nat
  /-- Der Versicherer ist zum Geschäftsbetrieb in Österreich befugt. -/
  versichererBefugt : Bool
  deriving DecidableEq, Repr

/-- **§ 99 Abs 7 Satz 1 bis 3 und Schlussteil:** Ob der Vertrag genügt: befugter Versicherer, Summe, zulässige Jahresgrenze und Selbstbehalt höchstens fünf vH der Pflichtsumme.
    * @key 10007517/p99/abs7/satz1
    * @key 10007517/p99/abs7/satz2
    * @key 10007517/p99/abs7/satz3
    * @key 10007517/p99/abs7/s1 -/
def vertragGenuegt (tag : Datum) (s : Stufe99) (v : Vertrag99) : Option Bool :=
  seit fassung99 tag (
    v.versichererBefugt && decide (mindestsumme s ≤ v.summeJeFall) &&
    (v.jahresgrenze.map (fun g => decide (mindestJahresgrenze s ≤ g))).getD true &&
    decide (v.selbstbehalt * 20 ≤ mindestsumme s))

/-- **§ 99 Abs 8:** Bei der Anmeldung ist der Nachweis der Versicherung zu erbringen.
    * @key 10007517/p99/abs8 -/
def anmeldungOhneNachweis (tag : Datum) (nachweisErbracht : Bool) : Option (Aussage Wertung) :=
  seit fassung99 tag (if nachweisErbracht then .nichtGeregelt else .gilt .nein)

/-- **§ 99 Abs 9:** Gegenüber Dritten wirkt das Nichtbestehen oder die Beendigung erst nach Ablauf von zwei Monaten nach der Anzeige des Versicherers bei der Behörde.
    * @key 10007517/p99/abs9/satz1
    * @key 10007517/p99/abs9/satz2 -/
def wirktGegenDritte (tag anzeigeDesVersicherers : Datum) : Option Bool :=
  seit fassung99 tag (Datum.lt (Datum.plusMonate anzeigeDesVersicherers 2) tag)

/-- **§ 99 Abs 10 Satz 1:** Wird keine neue Versicherung unverzüglich nachgewiesen, ist längstens binnen zwei Monaten zu entziehen (ab Wegfall gerechnet: ja; nur ab Einleitung gerechnet: offen). Mit sofort
    nachgewiesener neuer Versicherung ist offen, ob zu entziehen ist: Abs 10 verlangt die Entziehung nur ohne neuen Nachweis, § 87 Abs 1 Z 4d schon beim Wegfall. Der Baustein steht
    in `GewO/EntzugNachWegfall`.
    * @key 10007517/p99/abs10/satz1 -/
def entzugInDerFrist (tag wegfall einleitung bescheid : Datum) (neueUnverzueglichNachgewiesen : Bool) : Option (Aussage Wertung) :=
  seit fassung99 tag (
    match entzugBinnenZweiMonaten wegfall einleitung bescheid neueUnverzueglichNachgewiesen with
    | .offen => .gilt .offen
    | .entzugInDerFrist w => .gilt w)

/-! ## Sätze -/

/-- Alle in § 95 genannten Ziffern sind Ziffern der reglementierten Gewerbe (§ 94). -/
theorem paragraf95_alle_reglementiert :
    paragraf95Ziffern.all (fun z => AustrianLawLean.GewO.Gewerbe.reglementiertZiffern.contains z) = true ∧ paragraf95Ziffern.length = 13 := by decide

theorem beginn_erst_mit_rechtskraft :
    beginnErlaubt ⟨2026, 3, 2⟩ 5 none = some (.gilt .nein) ∧ beginnErlaubt ⟨2026, 3, 2⟩ 5 (some ⟨2026, 3, 2⟩) = some (.gilt .ja) ∧
    beginnErlaubt ⟨2026, 3, 1⟩ 5 (some ⟨2026, 3, 2⟩) = some (.gilt .nein) ∧ beginnErlaubt ⟨2026, 3, 2⟩ 2 none = some .nichtGeregelt ∧
    zuverlaessigkeitZuPruefen ⟨2026, 3, 2⟩ 75 = some true ∧ zuverlaessigkeitZuPruefen ⟨2026, 3, 2⟩ 2 = some false ∧
    bestellungGenehmigungspflichtig ⟨2026, 3, 2⟩ 75 = some (.gilt .ja) ∧
    bestellungGenehmigungspflichtig ⟨2026, 3, 2⟩ 2 = some .nichtGeregelt ∧
    genehmigungZuErteilen ⟨2026, 3, 2⟩ true true = some true ∧ genehmigungZuErteilen ⟨2026, 3, 2⟩ true false = some false := by decide

/-- § 11: Ob ein Gewerbe des § 95 vorliegt, ist dort Eingabe; die Liste hier liefert sie. -/
theorem uebergang_braucht_dieselbe_liste :
    paragraf95Ziffern.contains 5 = true ∧
    AustrianLawLean.GewO.Uebergang11.letzterGesellschafter ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ⟨.ja, some ⟨⟨2026, 4, 1⟩, true⟩, true, none, paragraf95Ziffern.contains 5, none, false⟩
      = some .beendet := by decide +kernel

theorem brillen_und_kontaktlinsen :
    vorbehalten ⟨2026, 1, 1⟩ .brillenglasbestimmung = some .augenoptik ∧ vorbehalten ⟨2026, 1, 1⟩ .kontaktlinsenKleinhandel = some .kontaktlinsenoptik ∧
    vorbehalten ⟨2026, 1, 1⟩ .fertiglesebrillen = some .offen ∧ ausfuehrungOhneFachkraft ⟨2026, 1, 1⟩ false = some (.gilt .nein) ∧
    ausfuehrungOhneFachkraft ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧
    optometrist ⟨2026, 1, 1⟩ true true = some (.gilt true) ∧ optometrist ⟨2026, 1, 1⟩ true false = some .nichtGeregelt := by decide

theorem rechte_nach_absatz1 :
    berechtigtNachAbs1 ⟨2026, 1, 1⟩ .planenBerechnen = some (.gilt true) ∧ berechtigtNachAbs1 ⟨2026, 1, 1⟩ .andere = some .nichtGeregelt ∧
    nurBefaehigungsnachweis18 ⟨2026, 1, 1⟩ .leitenBauaufsicht = some (.gilt true) ∧ nurBefaehigungsnachweis18 ⟨2026, 1, 1⟩ .gerueste = some .nichtGeregelt := by decide

theorem ausfuehren_oder_befugte :
    ausfuehrungsrecht ⟨2026, 1, 1⟩ .anderes true = some .ueberBefugte ∧ ausfuehrungsrecht ⟨2026, 1, 1⟩ .anderes false = some .nichtAusDiesemAbsatz ∧
    ausfuehrungsrecht ⟨2026, 1, 1⟩ .estrichhersteller false = some .selbst ∧ ausfuehrungsrecht ⟨2026, 1, 1⟩ .schwarzdecker false = some .nichtAusDiesemAbsatz ∧
    ausfuehrungsrecht ⟨2026, 1, 1⟩ .schwarzdecker true = some .selbst ∧ uebernehmenPlanenLeiten ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    uebernehmenPlanenLeiten ⟨2026, 1, 1⟩ true = some (.gilt true) := by decide

theorem bezeichnungen :
    bezeichnung ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false true = some ⟨.nein, true, true⟩ ∧ bezeichnung ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true false = some ⟨.ja, false, false⟩ := by decide

/-- § 99 Abs 5 Satz 1: die Pflicht zur Bezeichnung ‚Baugewerbetreibender‘ trifft Anmeldungen ab 14. September 2012. -/
theorem bezeichnungspflicht_ab_anmeldung :
    bezeichnung ⟨2026, 1, 1⟩ ⟨2012, 9, 13⟩ false false = some ⟨.nein, false, false⟩ ∧
    bezeichnung ⟨2026, 1, 1⟩ ⟨2012, 9, 14⟩ false false = some ⟨.nein, true, false⟩ := by decide

theorem gewerblicher_architekt :
    gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true (.htlHochbau 10) true false = some true ∧
    gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true (.htlHochbau 9) true false = some false ∧
    gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true .inlaendischesStudium false false = some false ∧
    gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true .inlaendischesStudium true true = some false ∧
    gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ false .inlaendischesStudium true false = some false ∧
    feststellungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 8⟩ ⟨2026, 4, 8⟩ = some .ja ∧
    feststellungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 8⟩ ⟨2026, 4, 9⟩ = some .nein := by decide +kernel

/-- § 99 Abs 7: die Stufe wechselt erst nach zwei Stichtagen; die Schwelle selbst zählt noch zur unteren. -/
theorem ein_jahr_aendert_nichts :
    stufe ⟨2026, 1, 1⟩ (.laufend .bisSchwelle 60000000 40000000) = some .bisSchwelle ∧
    stufe ⟨2026, 1, 1⟩ (.laufend .bisSchwelle 60000000 60000000) = some .ueberSchwelle ∧
    stufe ⟨2026, 1, 1⟩ (.laufend .ueberSchwelle 40000000 60000000) = some .ueberSchwelle ∧
    stufe ⟨2026, 1, 1⟩ (.laufend .ueberSchwelle 50000000 50000000) = some .bisSchwelle ∧
    stufe ⟨2026, 1, 1⟩ (.neugruendungOderUmgruendung 50000001) = some .ueberSchwelle ∧
    stufe ⟨2023, 12, 31⟩ (.neugruendungOderUmgruendung 50000001) = none := by decide

theorem versicherung_nach_umsatz :
    vertragGenuegt ⟨2026, 1, 1⟩ .bisSchwelle ⟨1000000, some 3000000, 50000, true⟩ = some true ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .bisSchwelle ⟨999999, none, 0, true⟩ = some false ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .bisSchwelle ⟨1000000, some 2999999, 0, true⟩ = some false ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .bisSchwelle ⟨1000000, none, 50001, true⟩ = some false ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .ueberSchwelle ⟨5000000, some 15000000, 250000, true⟩ = some true ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .ueberSchwelle ⟨1000000, none, 0, true⟩ = some false ∧
    vertragGenuegt ⟨2026, 1, 1⟩ .ueberSchwelle ⟨5000000, none, 0, false⟩ = some false ∧
    anmeldungOhneNachweis ⟨2026, 1, 1⟩ false = some (.gilt .nein) ∧ anmeldungOhneNachweis ⟨2026, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- § 99 Abs 9 und 10: Dritte sind noch zwei Monate geschützt; ohne neue Versicherung ist binnen zwei Monaten zu entziehen. -/
theorem wegfall_der_versicherung :
    wirktGegenDritte ⟨2026, 5, 4⟩ ⟨2026, 3, 4⟩ = some false ∧ wirktGegenDritte ⟨2026, 5, 5⟩ ⟨2026, 3, 4⟩ = some true ∧
    entzugInDerFrist ⟨2026, 1, 1⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ ⟨2026, 5, 4⟩ false = some (.gilt .ja) ∧
    entzugInDerFrist ⟨2026, 1, 1⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ ⟨2026, 5, 8⟩ false = some (.gilt .offen) ∧
    entzugInDerFrist ⟨2026, 1, 1⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ ⟨2026, 5, 13⟩ false = some (.gilt .nein) ∧
    entzugInDerFrist ⟨2026, 1, 1⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ ⟨2026, 5, 4⟩ true = some (.gilt .offen) ∧
    AustrianLawLean.GewO.Entziehung87.grundZ4d ⟨2026, 1, 1⟩ true false true = some .offen := by decide +kernel

theorem stichtage_baumeister :
    zuverlaessigkeitZuPruefen ⟨2006, 12, 31⟩ 5 = none ∧ vorbehalten ⟨2002, 7, 31⟩ .fertiglesebrillen = none ∧
    ausfuehrungsrecht ⟨2017, 7, 17⟩ .anderes true = none := by decide

/-- **Genau diese Ziffern verlangen die Prüfung.** -/
theorem die_liste_des_paragraf95 :
    (decide ((List.range 90).filter (fun z => zuverlaessigkeitZuPruefen ⟨2026, 1, 1⟩ z = some true) = [5, 10, 16, 18, 25, 32, 36, 56, 62, 65, 75, 80, 82])) = true := by decide +kernel

/-- **Jede Funktion antwortet ab ihrer Fassung; die Umsatzstufe ab 2024.** -/
theorem beginn_je_funktion_99 :
    ((beginnErlaubt ⟨2007, 1, 1⟩ 5 none).isSome &&
    (bestellungGenehmigungspflichtig ⟨2007, 1, 1⟩ 5).isSome &&
    (genehmigungZuErteilen ⟨2007, 1, 1⟩ true true).isSome &&
    (vorbehalten ⟨2002, 8, 1⟩ .brillenglasbestimmung).isSome &&
    (ausfuehrungOhneFachkraft ⟨2002, 8, 1⟩ false).isSome &&
    (optometrist ⟨2002, 8, 1⟩ true true).isSome &&
    (berechtigtNachAbs1 ⟨2017, 7, 18⟩ .gerueste).isSome &&
    (nurBefaehigungsnachweis18 ⟨2017, 7, 18⟩ .planenBerechnen).isSome &&
    (ausfuehrungsrecht ⟨2017, 7, 18⟩ .gaertner true).isSome &&
    (uebernehmenPlanenLeiten ⟨2017, 7, 18⟩ true).isSome &&
    (bezeichnung ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩ true false).isSome &&
    (gewerblicherArchitektZulaessig ⟨2017, 7, 18⟩ true .andere true false).isSome &&
    (feststellungRechtzeitig ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩).isSome &&
    (vertragGenuegt ⟨2017, 7, 18⟩ .bisSchwelle ⟨1000000, none, 0, true⟩).isSome &&
    (anmeldungOhneNachweis ⟨2017, 7, 18⟩ false).isSome &&
    (wirktGegenDritte ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩).isSome &&
    (entzugInDerFrist ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩ ⟨2017, 7, 18⟩ false).isSome &&
    (stufe ⟨2024, 1, 1⟩ (.neugruendungOderUmgruendung 1)).isSome) = true := by decide +kernel

/-- **Studium genügt, andere Ausbildung nicht; die unbegrenzte Jahressumme genügt; die Jahresgrenze über der Schwelle.** -/
theorem grenzfaelle_99 :
    (decide (gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true .inlaendischesStudium true false = some true) &&
    decide (gewerblicherArchitektZulaessig ⟨2026, 1, 1⟩ true .andere true false = some false) &&
    decide (vertragGenuegt ⟨2026, 1, 1⟩ .bisSchwelle ⟨1000000, none, 0, true⟩ = some true) &&
    decide (vertragGenuegt ⟨2026, 1, 1⟩ .ueberSchwelle ⟨5000000, some 14999999, 0, true⟩ = some false) &&
    decide (stufe ⟨2026, 1, 1⟩ (.neugruendungOderUmgruendung 40000000) = some .bisSchwelle)) = true := by decide +kernel

/-- **Am Tag vor der Fassung des § 95 gibt es keine Antwort.** -/
theorem vorher_keine_antwort_95 :
    ((beginnErlaubt ⟨2006, 12, 31⟩ 5 none).isNone &&
    (bestellungGenehmigungspflichtig ⟨2006, 12, 31⟩ 5).isNone &&
    (genehmigungZuErteilen ⟨2006, 12, 31⟩ true true).isNone) = true := by decide +kernel

end AustrianLawLean.GewO.Baumeister99
