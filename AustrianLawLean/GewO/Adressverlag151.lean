import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Holzbau149
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Adressverlage und Direktmarketing (§ 151 GewO 1994)

Ein Adressverlag handelt mit Adressen für die Werbung anderer. Für ihn gilt das Datenschutzrecht (DSGVO und DSG), § 151 ordnet Besonderes an: Aus der Kundendatei eines anderen darf er ohne
Einwilligung nur acht Angaben holen (vom Namen bis zur Zugehörigkeit zu dieser Datei), und nur wenn der Inhaber schriftlich erklärt, dass die Betroffenen widersprechen konnten und nicht widersprochen
haben. Werbung muss erkennen lassen, aus welcher Datei die Adresse kommt. Wer nachfragt, wo die Adresse herstammt, hat drei Monate nach der Aussendung Zeit (die Rechte nach der DSGVO bleiben
daneben). Löschen muss der Verlag kostenlos und spätestens nach einem Monat, bei Bedarf nach drei. Wer auf der Liste des Fachverbands steht (‚Robinson-Liste‘), darf keine adressierte Werbung bekommen.

**Vorbehalt:** Die DSGVO gilt daneben (§ 151 Abs 1), und elektronische Werbung (E-Mail, SMS, Anrufe) unterliegt zusätzlich § 174 TKG 2021, den kein Modul rechnet. ‚Steht nicht entgegen‘ und ‚ja‘ heißen
nur, dass die genannte Stelle nicht hindert; eine Erlaubnis zur Werbung ist das nicht.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 151 (`NOR40202658`) seit 25. Mai 2018 (Geltung der DSGVO). Vor dem Beginn gibt das
Modul keine Antwort.

Zitate:
* **§ 151 GewO** (`NOR40202658`):
  * § 151 Abs 1: „Auf die Verwendung von personenbezogenen Daten für Marketingzwecke Dritter durch die zur Ausübung des Gewerbes der Adressverlage und Direktmarketingunternehmen berechtigten Gewerbetreibenden sind die Bestimmungen der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 199 vom 4.5.2016 S 1, (im Folgenden: DSGVO), sowie des Bundesgesetzes zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten (Datenschutzgesetz – DSG), BGBl. I. Nr. 165/1999, in der Fassung des Bundesgesetzes BGBl. I. Nr. 120/2017, anzuwenden, soweit im Folgenden nicht Besonderes angeordnet ist.“
  * § 151 Abs 2: „Die Tätigkeit als Mittler zwischen Inhabern und Nutzern von Kunden- und Interessentendateisystemen (Listbroking) ist den in Abs. 1 genannten Gewerbetreibenden vorbehalten.“
  * § 151 Abs 3 Satz 1: „Die in Abs. 1 genannten Gewerbetreibenden sind berechtigt, für ihre Tätigkeiten gemäß Abs. 1 und 2 personenbezogene Daten aus öffentlich zugänglichen Informationen, durch Befragung der betroffenen Personen, aus Kunden- und Interessentendateisystemen Dritter oder aus Marketingdateisystemen anderer Adressverlage und Direktmarketingunternehmen zu ermitteln, soweit dies unter Beachtung des Grundsatzes der Verhältnismäßigkeit für“
  * § 151 Abs 3 Z 1: „die Vorbereitung und Durchführung von Marketingaktionen Dritter einschließlich der Gestaltung und des Versands für Werbemitteln oder“
  * § 151 Abs 3 Z 2: „das Listbroking“
  * § 151 Abs 3 Schlussteil: „erforderlich und gemäß Abs. 4 und 5 zulässig ist.“
  * § 151 Abs 4 Satz 1: „Soweit besondere Kategorien personenbezogener Daten gemäß Art. 9 Abs. 1 DSGVO betroffen sind, dürfen diese von den in Abs. 1 genannten Gewerbetreibenden verarbeitet werden, sofern ein ausdrückliches Einverständnis der betroffenen Person zur Verarbeitung dieser Daten für Marketingzwecke Dritter vorliegt.“
  * § 151 Abs 4 Satz 2: „Die Ermittlung und Weiterverarbeitung besonderer Kategorien personenbezogener Daten aus Kunden- und Interessentendateisystemen Dritter auf Grund eines solchen Einverständnisses ist nur im Umfang des Abs. 5 und nur soweit zulässig, als der Inhaber des Dateisystems gegenüber dem Gewerbetreibenden nach Abs. 1 schriftlich unbedenklich erklärt hat, dass die betroffenen Personen mit der Verarbeitung ihrer Daten für Marketingzwecke Dritter ausdrücklich einverstanden waren.“
  * § 151 Abs 4 Satz 3: „Strafrechtlich relevante Daten im Sinne des Art. 10 DSGVO dürfen von Gewerbetreibenden nach Abs. 1 für Marketingzwecke nur gemäß § 4 Abs. 3 DSG oder bei Vorliegen einer ausdrücklichen Einwilligung verarbeitet werden.“
  * § 151 Abs 5 Satz 1: „Soweit keine Einwilligung der betroffenen Personen gemäß Art. 4 Z 11 DSGVO zur Übermittlung ihrer Daten für Marketingzwecke Dritter vorliegt, dürfen die in Abs. 1 genannten Gewerbetreibenden aus einem Kunden- und Interessentendateisystem eines Dritten nur die Daten“
  * § 151 Abs 5 Z 1: „Namen,“
  * § 151 Abs 5 Z 2: „Geschlecht,“
  * § 151 Abs 5 Z 3: „Titel,“
  * § 151 Abs 5 Z 4: „akademischer Grad,“
  * § 151 Abs 5 Z 5: „Anschrift,“
  * § 151 Abs 5 Z 6: „Geburtsdatum,“
  * § 151 Abs 5 Z 7: „Berufs-, Branchen- oder Geschäftsbezeichnung und“
  * § 151 Abs 5 Z 8: „Zugehörigkeit der betroffenen Person zu diesem Kunden- und Interessentendateisystem“
  * § 151 Abs 5 Schlussteil Satz 1: „ermitteln.“
  * § 151 Abs 5 Schlussteil Satz 2: „Voraussetzung hiefür ist – soweit nicht die strengeren Bestimmungen des Abs. 4 Anwendung finden –, dass der Inhaber des Dateisystems dem Gewerbetreibenden nach Abs. 1 gegenüber schriftlich unbedenklich erklärt hat, dass die betroffenen Personen in geeigneter Weise über die Möglichkeit informiert wurden, die Übermittlung ihrer Daten für Marketingzwecke Dritter zu untersagen, und dass keine Untersagung erfolgt ist.“
  * § 151 Abs 6: „Gewerbetreibende nach Abs. 1 dürfen für Marketingzwecke erhobene Marketinginformationen und -klassifikationen, die namentlich bestimmten Personen auf Grund von Marketinganalyseverfahren zugeschrieben werden, nur für Marketingzwecke verwenden und sie insbesondere an Dritte nur dann übermitteln, wenn diese unbedenklich erklären, dass sie diese Analyseergebnisse ausschließlich für Marketingzwecke verwenden werden.“
  * § 151 Abs 7 Satz 1: „Gewerbetreibende nach Abs. 1 haben Aussendungen im Zuge von Marketingaktionen, die sie mit von ihnen zur Verfügung gestellten oder von ihnen vermittelten personenbezogenen Daten durchführen, so zu gestalten, dass durch entsprechende Kennzeichnung des ausgesendeten Werbematerials die Identität der Verantwortlichen jener Dateisysteme, mit deren Daten die Werbeaussendung adressiert wurde (Ursprungsdateisysteme), nachvollziehbar ist; soweit Gewerbetreibende nach Abs. 1 an Werbeaussendungen nur durch Zurverfügungstellung oder Vermittlung von Daten mitwirken, haben sie durch entsprechenden Hinweis an die für die Werbeaussendung Verantwortlichen darauf hinzuwirken, dass die Identität der Verantwortlichen der benutzten Ursprungsdateisysteme nachvollziehbar ist.“
  * § 151 Abs 7 Satz 2: „Für Gewerbetreibende nach Abs. 1 gilt, wenn sie die Aussendung mit von ihnen zur Verfügung gestellten oder von ihnen vermittelten Daten selbst durchgeführt haben, – unbeschadet ihrer allfälligen Auskunftsverpflichtungen als Verantwortliche –, Art. 15 DSGVO mit der Maßgabe, dass sie auf Grund eines innerhalb von drei Monaten nach der Werbeaussendung gestellten Auskunftsbegehrens anhand der von der betroffenen Person zur Verfügung gestellten Informationen über die Werbeaussendung zur Auskunftserteilung nur über die Verantwortlichen der Ursprungsdateisysteme verpflichtet sind; haben sie an der Aussendung nur durch Zurverfügungstellung oder Vermittlung von Daten mitgewirkt, so haben sie nach Möglichkeit zur Auffindung der Verantwortlichen der Ursprungsdateisysteme beizutragen.“
  * § 151 Abs 7 Satz 3: „Bei nicht ordnungsgemäßer Erfüllung der Kennzeichnungspflicht durch Gewerbetreibende nach Abs. 1 genügt die Stellung eines fristgerechten Auskunftsbegehrens an den Werbenden zur Wahrung des Auskunftsrechts gegenüber dem Gewerbetreibenden nach Abs. 1.“
  * § 151 Abs 8 Satz 1: „Stellt die betroffene Person an einen Gewerbetreibenden nach Abs. 1 ein Begehren auf Löschung von Daten, die dieser für Zwecke von Marketingaktionen über sie gespeichert hat, so hat dieser dem Begehren der betroffenen Person unverzüglich, in jedem Fall innerhalb von einem Monat kostenlos zu entsprechen (Art. 12 Abs. 3 DSGVO).“
  * § 151 Abs 8 Satz 2: „Diese Frist kann um weitere zwei Monate verlängert werden, wenn dies unter Berücksichtigung der Komplexität und der Anzahl von Anträgen erforderlich ist.“
  * § 151 Abs 8 Satz 3: „Soweit die betroffene Person – nach entsprechender Information über die möglichen Folgen einer physischen Löschung ihrer Daten – auf der physischen Löschung ihrer Daten nicht besteht, hat die Löschung in Form einer Sperrung der Verwendung dieser Daten für Marketingaussendungen zu erfolgen.“
  * § 151 Abs 9 Satz 1: „Der Fachverband Werbung und Marktkommunikation der Wirtschaftskammer Österreich hat eine Liste zu führen, in welcher Personen kostenlos einzutragen sind, die die Zustellung von Werbematerial für sich ausschließen wollen.“
  * § 151 Abs 9 Satz 2: „Die Liste ist mindestens monatlich zu aktualisieren und den Gewerbetreibenden nach Abs. 1 zur Verfügung zu stellen.“
  * § 151 Abs 9 Satz 3: „Gewerbetreibende nach Abs. 1 dürfen an die in dieser Liste eingetragenen Personen keine adressierten Werbemittel versenden oder verteilen und deren Daten auch nicht vermitteln.“
  * § 151 Abs 9 Satz 4: „Die in der Liste enthaltenen Daten dürfen ausschließlich zum Zweck des Unterbindens der Zusendung von Werbemitteln verwendet werden.“
  * § 151 Abs 10 Satz 1: „Inhaber von Kunden- und Interessentendateisystemen dürfen personenbezogene Daten aus diesen Dateisystemen an Gewerbetreibende nach Abs. 1 für Marketingzwecke Dritter nur übermitteln und insbesondere auch für Listbroking nur zur Verfügung stellen, wenn sie die die betroffenen Personen in geeigneter Weise darüber informiert haben, dass sie die Verarbeitung dieser Daten für Marketingzwecke Dritter untersagen können, und wenn keine Untersagung erfolgt ist; besondere Kategorien personenbezogener Daten und strafrechtlich relevante Daten dürfen unter den in Abs. 4 genannten Voraussetzungen an Gewerbetreibende nach Abs. 1 übermittelt und für Listbroking zur Verfügung gestellt werden.“
  * § 151 Abs 10 Satz 2: „Auf die Möglichkeit der Untersagung ist ausdrücklich und schriftlich hinzuweisen, wenn Daten schriftlich von der betroffenen Person ermittelt werden.“
  * § 151 Abs 10 Satz 3: „Die Untersagung der Übermittlung hat auf ein Vertragsverhältnis zwischen der betroffenen Person und dem Inhaber des Kunden- und Interessentendateisystems keinen Einfluss.“
  * § 151 Abs 11: „Das Widerspruchsrecht nach Art. 21 Abs. 2 DSGVO kann gegenüber den in Abs. 1 genannten Gewerbetreibenden auch durch Eintragung in die im Abs. 9 bezeichnete Liste erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026: VwGH-Rechtssätze zu § 151 zwei Treffer, beide zu § 151 in der Fassung von 1994 (Alkoholausschank, ein anderer Gegenstand) und daher nicht verwendet; OGH-Rechtssätze mit
den Suchworten ‚Adressverlag Auskunft Ursprungsdatei‘ und ‚Robinson-Liste‘ kein Treffer. In den Entscheidungstexten:

* OGH 6 Ob 19/23x (ECLI:AT:OGH0002:2023:0060OB00019.23X.0324.000), Klage gegen ein Unternehmen mit Gewerbeberechtigung nach § 151, nach dem EuGH-Urteil C-154/21: Die Auskunft nach Art 15 Abs 1
  lit c DSGVO geht auf die konkreten Empfänger (außer wenn sie nicht identifiziert werden können oder der Antrag offenkundig unbegründet oder exzessiv ist); dass damit der Kundenstamm des
  Adresshändlers offengelegt würde, hat der OGH nicht als Ausschluss genügen lassen (Aufhebung zur Ergänzung). Die Entscheidung betrifft die Empfänger, nicht die Herkunft der Adresse.

## Spannungen

### Abs 7 begrenzt die Auskunft über die Herkunft, die DSGVO kennt keine Frist
**Art:** Unionsrecht

**Wortlaut:** § 151 Abs 7 Satz 2: ‚auf Grund eines innerhalb von drei Monaten nach der Werbeaussendung gestellten Auskunftsbegehrens … nur über die Verantwortlichen der Ursprungsdateisysteme
verpflichtet‘. Art 15 Abs 1 lit g DSGVO gibt ein Auskunftsrecht über die Herkunft ohne Frist. Der Satz sagt ‚unbeschadet ihrer allfälligen Auskunftsverpflichtungen als Verantwortliche‘.

**Modell:** `herkunftsauskunft` rechnet nur den Weg des Abs 7; dass die Frist abgelaufen ist, heißt nur ‚aus diesem Satz nicht‘. Ob Abs 7 die Rechte nach der DSGVO beschränken kann, entscheidet das
Modell nicht.

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* Abs 4 Satz 2 erlaubt besondere Daten aus fremden Dateien ‚nur im Umfang des Abs. 5‘; Abs 5 zählt acht Angaben auf, darunter keine besondere Kategorie, und gilt nach seinem Anfang nur ohne Einwilligung.
  Gelesen als: auch mit ausdrücklichem Einverständnis nur eine der acht Angaben, aus der sich die besondere Eigenschaft ergeben kann (etwa die Zugehörigkeit zur Datei).
* Abs 10 Satz 1 zweiter Halbsatz erlaubt die Übermittlung besonderer und strafrechtlicher Daten unter den Voraussetzungen des Abs 4 und nennt die Untersagung nicht. Ob eine Untersagung auch hier wirkt, sagt
  der Wortlaut nicht sicher; `inhaberUebermittelt` gibt dann ‚offen‘.
* Abs 8 Satz 1 verweist auf Art 12 Abs 3 DSGVO; dessen Pflicht, die Verlängerung mitzuteilen, wiederholt § 151 nicht.
* Abs 9 Satz 2 verlangt, die Liste ‚mindestens monatlich‘ zu aktualisieren; wann der Monat endet, wenn das Ende auf einen freien Tag fällt, ist offen.

## Befunde

* **Ohne Einwilligung bekommt der Adressverlag aus einer Kundendatei die Adresse, aber nicht die Telefonnummer (`telefonnummer_nicht`).**
* **Fragen Sie den Versender innerhalb von drei Monaten, woher er Ihre Adresse hat (`auskunft_drei_monate`).**
* **Wer auf der Liste steht, darf keine adressierte Werbung bekommen (`liste_sperrt`).**
* **Ein Löschbegehren muss spätestens nach drei Monaten erledigt sein, ohne Verlängerung nach einem (`loeschen_frist`).**

## Annahmen

* ‚Erforderlich‘, ‚unbedenklich erklärt‘ (als Tatsache: ob die Erklärung vorliegt) und ‚unverzüglich‘ (Wertung).
* Fristenden an Samstagen, Sonn- und Feiertagen sind offen (Art 5 EuFrÜb gegen den rechnerischen Tag).

## Nicht modelliert

* @nicht-modelliert 10007517/p151/abs1: Verweist für Marketingzwecke Dritter auf DSGVO und DSG; dieses Recht rechnet kein Ergebnis dieses Moduls (siehe Vorbehalt).
* § 174 TKG 2021 (unerbetene Nachrichten): kein Modul.
* Die DSGVO selbst (`AustrianLawLean.DSGVO.Betroffenenrechte` für Art 12, 15, 17) und § 4 Abs 3 DSG (nur als Eingabe).
* Der Widerspruch nach Art 21 Abs 2 DSGVO selbst; hier nur, dass auch die Listeneintragung genügt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 151 GewO, OGH 6 Ob 19/23x | `telefonnummer_nicht`, `auskunft_drei_monate`, `liste_sperrt`, `loeschen_frist`, `besondere_daten_untersagung_offen`

namespace AustrianLawLean.GewO.Adressverlag151

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis Schranke)
open AustrianLawLean.GewO (Aussage)

/-- Beginn der gelesenen Fassung des § 151. -/
def fassung151 : Datum := ⟨2018, 5, 25⟩

/-! ## § 151 Abs 2 und 3: wer vermittelt, woher die Daten -/

/-- **§ 151 Abs 2:** Das Listbroking (Mittler zwischen Inhabern und Nutzern von Kunden- und Interessentendateien) ist den Adressverlagen und Direktmarketingunternehmen vorbehalten: Anderen steht die Stelle
    entgegen. Vorbehalt: DSGVO und § 174 TKG 2021.
    * @key 10007517/p151/abs2 -/
def listbrokingErlaubt (tag : Datum) (adressverlag : Bool) : Option Schranke := seit fassung151 tag (.nur (.ofBool adressverlag))

/-- Die Quellen des Abs 3. -/
inductive Quelle where
  | oeffentlichZugaenglich | befragungBetroffener | dateiDritter | marketingdateiAndererVerlage | andere
  deriving DecidableEq, Repr

/-- Die Zwecke des Abs 3. -/
inductive Zweck where
  /-- Z 1: Vorbereitung und Durchführung von Marketingaktionen Dritter. -/
  | marketingaktionDritter
  /-- Z 2: Listbroking. -/
  | listbroking
  | andererZweck
  deriving DecidableEq, Repr

/-- **§ 151 Abs 3:** Darf ermittelt werden? Quelle, Zweck, Verhältnismäßigkeit (Erforderlichkeit) und Zulässigkeit nach Abs 4 und 5. ‚ja‘ ist das Recht aus dieser Stelle; die DSGVO und für elektronische Werbung
    § 174 TKG 2021 bleiben daneben.
    * @key 10007517/p151/abs3/satz1
    * @key 10007517/p151/abs3/z1
    * @key 10007517/p151/abs3/z2
    * @key 10007517/p151/abs3/s1 -/
def ermittelnErlaubt (tag : Datum) (quelle : Quelle) (zweck : Zweck) (erforderlich zulaessigNachAbs4und5 : Wertung) : Option Befugnis :=
  seit fassung151 tag (match quelle, zweck with
    | .andere, _ => .ausDieserStelleNicht
    | _, .andererZweck => .ausDieserStelleNicht
    | _, _ => .aus (Wertung.und erforderlich zulaessigNachAbs4und5))

/-! ## § 151 Abs 4 und 5: besondere Daten und die acht Angaben -/

/-- Die acht Angaben des Abs 5 und anderes. -/
inductive Angabe where
  | namen | geschlecht | titel | akademischerGrad | anschrift | geburtsdatum | berufsBezeichnung | zugehoerigkeitZurDatei
  | andereAngabe
  deriving DecidableEq, Repr

/-- Gehört die Angabe zur Liste des Abs 5? -/
def inAbs5 : Angabe → Bool
  | .andereAngabe => false
  | _ => true

/-- **§ 151 Abs 5:** Ermitteln aus der Datei eines Dritten ohne Einwilligung zur Übermittlung: nur die acht Angaben und nur mit der schriftlichen Erklärung des Inhabers (Information über die
    Untersagung, keine Untersagung). Die Stelle beschränkt nur: Mit Einwilligung steht Abs 5 nicht entgegen, erlaubt aber nichts; Abs 4, DSGVO und § 174 TKG 2021 bleiben daneben.
    * @key 10007517/p151/abs5/satz1
    * @key 10007517/p151/abs5/z1
    * @key 10007517/p151/abs5/z2
    * @key 10007517/p151/abs5/z3
    * @key 10007517/p151/abs5/z4
    * @key 10007517/p151/abs5/z5
    * @key 10007517/p151/abs5/z6
    * @key 10007517/p151/abs5/z7
    * @key 10007517/p151/abs5/z8
    * @key 10007517/p151/abs5/s1/satz1
    * @key 10007517/p151/abs5/s1/satz2 -/
def ausDateiErmitteln (tag : Datum) (angabe : Angabe) (einwilligung erklaerungSchriftlich : Bool) : Option Schranke :=
  seit fassung151 tag (.nur (.ofBool (einwilligung || (inAbs5 angabe && erklaerungSchriftlich))))

/-- **§ 151 Abs 4 Satz 1 und 2:** Besondere Kategorien (Art 9 DSGVO) verlangen das ausdrückliche Einverständnis (‚sofern‘, gelesen als notwendige Bedingung); aus der Datei eines Dritten dazu nur eine der
    Angaben des Abs 5 und die schriftliche Erklärung des Inhabers, dass die Betroffenen ausdrücklich einverstanden waren. ‚Steht nicht entgegen‘ ist keine Erlaubnis: DSGVO und § 174 TKG 2021 bleiben daneben.
    * @key 10007517/p151/abs4/satz1
    * @key 10007517/p151/abs4/satz2 -/
def besondereDaten (tag : Datum) (ausdruecklichesEinverstaendnis ausDateiDritter : Bool) (angabe : Angabe) (erklaerungSchriftlich : Bool) : Option Schranke :=
  seit fassung151 tag (.nur (.ofBool (ausdruecklichesEinverstaendnis && (!ausDateiDritter || (inAbs5 angabe && erklaerungSchriftlich)))))

/-- **§ 151 Abs 4 Satz 3:** Strafrechtlich relevante Daten (Art 10 DSGVO) nur nach § 4 Abs 3 DSG oder mit ausdrücklicher Einwilligung. Die Bedingung ist notwendig; ist sie erfüllt, steht dieser Satz nicht
    entgegen. Zweck, DSGVO und § 174 TKG 2021 bleiben daneben.
    * @key 10007517/p151/abs4/satz3 -/
def strafdaten (tag : Datum) (nachParagraf4Abs3Dsg : Wertung) (ausdrueckliche : Bool) : Option Schranke :=
  seit fassung151 tag (.nur (Wertung.oder nachParagraf4Abs3Dsg (.ofBool ausdrueckliche)))

/-! ## § 151 Abs 6: Analyseergebnisse -/

/-- **§ 151 Abs 6:** Zugeschriebene Analyseergebnisse nur für Marketingzwecke; an Dritte nur, wenn diese unbedenklich erklären, sie nur dafür zu verwenden. ‚Steht nicht entgegen‘ ist keine Erlaubnis
    (DSGVO, § 174 TKG 2021).
    * @key 10007517/p151/abs6 -/
def analyseergebnisse (tag : Datum) (marketingzweck uebermittlung erklaerungDesEmpfaengers : Bool) : Option Schranke :=
  seit fassung151 tag (.nur (.ofBool (marketingzweck && (!uebermittlung || erklaerungDesEmpfaengers))))

/-! ## § 151 Abs 7: Kennzeichnung und Auskunft über die Herkunft -/

/-- Ob der Verlag die Aussendung selbst durchgeführt oder nur mitgewirkt hat. -/
inductive Rolle where
  | selbstDurchgefuehrt | nurMitgewirkt
  deriving DecidableEq, Repr

/-- Was der Verlag zur Nachvollziehbarkeit der Ursprungsdatei tun muss. -/
inductive Kennzeichnung where
  /-- Selbst so gestalten, dass die Ursprungsdatei nachvollziehbar ist. -/
  | selbstKennzeichnen
  /-- Durch Hinweis an den Verantwortlichen darauf hinwirken. -/
  | daraufHinwirken
  deriving DecidableEq, Repr

/-- **§ 151 Abs 7 Satz 1:** Die Kennzeichnung.
    * @key 10007517/p151/abs7/satz1 -/
def kennzeichnung (tag : Datum) (rolle : Rolle) : Option Kennzeichnung :=
  seit fassung151 tag (match rolle with | .selbstDurchgefuehrt => .selbstKennzeichnen | .nurMitgewirkt => .daraufHinwirken)

/-- Was auf ein Auskunftsbegehren nach Abs 7 folgt. -/
inductive Auskunft where
  /-- Auskunft über die Verantwortlichen der Ursprungsdateien. -/
  | ursprungsVerantwortliche
  /-- Nach Möglichkeit zur Auffindung beitragen. -/
  | beitragen
  /-- Nicht aus diesem Satz (Frist vorbei oder an den Falschen gerichtet); die DSGVO bleibt unberührt. -/
  | nichtAusDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- Der rechnerisch letzte Tag der drei Monate nach der Aussendung. -/
def auskunftsfristEnde (aussendung : Datum) : Datum := Datum.plusMonate aussendung 3

/-- **§ 151 Abs 7 Satz 2 und 3:** Das Begehren innerhalb von drei Monaten nach der Aussendung. An den Verlag, oder, wenn er die Kennzeichnung nicht ordentlich erfüllt hat, an den Werbenden.
    * @key 10007517/p151/abs7/satz2
    * @key 10007517/p151/abs7/satz3 -/
def herkunftsauskunft (tag : Datum) (rolle : Rolle) (aussendung begehren : Datum) (anWerbenden kennzeichnungOrdnungsgemaess : Bool) : Option Auskunft :=
  seit fassung151 tag (
    if anWerbenden && kennzeichnungOrdnungsgemaess then .nichtAusDiesemSatz
    else match rechtzeitigMitOderOhneVerschiebung (auskunftsfristEnde aussendung) begehren with
      | .nein => .nichtAusDiesemSatz
      | .offen => .offen
      | .ja => (match rolle with | .selbstDurchgefuehrt => .ursprungsVerantwortliche | .nurMitgewirkt => .beitragen))

/-! ## § 151 Abs 8: Löschung -/

/-- **§ 151 Abs 8 Satz 1 und 2:** Löschung kostenlos und unverzüglich, in jedem Fall innerhalb eines Monats; verlängerbar um zwei Monate, wenn Komplexität und Zahl der Anträge es erfordern.
    * @key 10007517/p151/abs8/satz1
    * @key 10007517/p151/abs8/satz2 -/
def loeschungErfuellt (tag begehren erledigt : Datum) (kostenlos : Bool) (unverzueglich verlaengerungErforderlich : Wertung) : Option Wertung :=
  seit fassung151 tag (
    let regel := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate begehren 1) erledigt
    let lang := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate begehren 3) erledigt
    Wertung.und (.ofBool kostenlos) (Wertung.und unverzueglich (Wertung.oder regel (Wertung.und verlaengerungErforderlich lang))))

/-- Wie zu löschen ist. -/
inductive Loeschart where
  | sperren | physischLoeschen | offen
  deriving DecidableEq, Repr

/-- **§ 151 Abs 8 Satz 3:** Wer nach Information über die Folgen nicht auf der physischen Löschung besteht, wird durch Sperrung für Marketingaussendungen gelöscht. Ohne die Information offen.
    * @key 10007517/p151/abs8/satz3 -/
def loeschart (tag : Datum) (ueberFolgenInformiert bestehtAufPhysisch : Bool) : Option Loeschart :=
  seit fassung151 tag (
    if bestehtAufPhysisch then .physischLoeschen else if ueberFolgenInformiert then .sperren else .offen)

/-! ## § 151 Abs 9 bis 11: die Liste und der Widerspruch -/

/-- **§ 151 Abs 9 Satz 1:** Wer Werbematerial für sich ausschließen will, ist kostenlos in die Liste einzutragen; wird dafür ein Entgelt verlangt, ist das nicht ordnungsgemäß. Für andere sagt der Satz nichts.
    * @key 10007517/p151/abs9/satz1 -/
def eintragungOrdnungsgemaess (tag : Datum) (willWerbungAusschliessen entgeltVerlangt : Bool) : Option (Aussage Bool) :=
  seit fassung151 tag (if willWerbungAusschliessen then .gilt (!entgeltVerlangt) else .nichtGeregelt)

/-- **§ 151 Abs 9 Satz 2:** Die Liste ist mindestens monatlich zu aktualisieren und den Adressverlagen zur Verfügung zu stellen.
    * @key 10007517/p151/abs9/satz2 -/
def aktualisierungRechtzeitig (tag letzte naechste : Datum) (denVerlagenBereitgestellt : Bool) : Option Wertung :=
  seit fassung151 tag (Wertung.und (.ofBool denVerlagenBereitgestellt) (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate letzte 1) naechste))

/-- **§ 151 Abs 9 Satz 3:** An Eingetragene darf keine adressierte Werbung gehen und ihre Daten dürfen nicht vermittelt werden. Unadressierte Werbung regelt der Satz nicht.
    * @key 10007517/p151/abs9/satz3 -/
def werbungAnEingetragene (tag : Datum) (eingetragen adressiertOderDatenvermittlung : Bool) : Option Wertung :=
  seit fassung151 tag (if eingetragen && adressiertOderDatenvermittlung then .nein else .offen)

/-- **§ 151 Abs 9 Satz 4:** Daten, die in der Liste enthalten sind, dürfen ausschließlich zum Unterbinden der Zusendung verwendet werden. Zu anderen Daten sagt der Satz nichts.
    * @key 10007517/p151/abs9/satz4 -/
def listenDatenVerwenden (tag : Datum) (inDerListeEnthalten zumUnterbinden : Bool) : Option (Aussage Bool) :=
  seit fassung151 tag (if inDerListeEnthalten then .gilt zumUnterbinden else .nichtGeregelt)

/-- **§ 151 Abs 10 Satz 1 und 2:** Der Inhaber darf nur übermitteln, wenn er über die Untersagung informiert hat (bei schriftlicher Erhebung ausdrücklich und schriftlich) und keine Untersagung vorliegt.
    Besondere und strafrechtliche Daten nur unter den Voraussetzungen des Abs 4; ob eine Untersagung dort wirkt, sagt der Halbsatz nicht sicher (offen, wenn die Voraussetzungen nicht fehlen).
    ‚Steht nicht entgegen‘ ist keine Erlaubnis: DSGVO und § 174 TKG 2021 bleiben daneben.
    * @key 10007517/p151/abs10/satz1
    * @key 10007517/p151/abs10/satz2 -/
def inhaberUebermittelt (tag : Datum) (informiert : Wertung) (schriftlichErhoben schriftlichHingewiesen untersagt : Bool)
    (besondereOderStrafDaten : Bool) (voraussetzungenAbs4 : Wertung) : Option Schranke :=
  let grund := Wertung.und informiert (.ofBool (!untersagt && (!schriftlichErhoben || schriftlichHingewiesen)))
  seit fassung151 tag (
    if besondereOderStrafDaten then
      (if untersagt then (match voraussetzungenAbs4 with | .nein => .verletzt | _ => .offen) else .nur voraussetzungenAbs4)
    else .nur grund)

/-- **§ 151 Abs 10 Satz 3:** Die Untersagung der Übermittlung hat auf das Vertragsverhältnis zwischen Betroffenem und Inhaber keinen Einfluss; ohne Untersagung sagt der Satz nichts.
    * @key 10007517/p151/abs10/satz3 -/
def untersagungBeruehrtVertrag (tag : Datum) (untersagt : Bool) : Option (Aussage Bool) :=
  seit fassung151 tag (if untersagt then .gilt false else .nichtGeregelt)

/-- **§ 151 Abs 11:** Der Widerspruch gegen Direktwerbung (Art 21 Abs 2 DSGVO) kann dem Verlag auch durch Eintragung in die Liste erklärt werden.
    * @key 10007517/p151/abs11 -/
def widerspruchErklaert (tag : Datum) (direktErklaert inListeEingetragen : Bool) : Option Bool :=
  seit fassung151 tag (direktErklaert || inListeEingetragen)

/-! ## Sätze -/

/-- Ohne Einwilligung kommen Name und Anschrift mit schriftlicher Erklärung durch, eine andere Angabe wie die Telefonnummer nicht. -/
theorem telefonnummer_nicht :
    ausDateiErmitteln ⟨2026, 12, 25⟩ .anschrift false true = some .stehtNichtEntgegen ∧
    ausDateiErmitteln ⟨2026, 12, 25⟩ .andereAngabe false true = some .verletzt ∧
    ausDateiErmitteln ⟨2026, 12, 25⟩ .anschrift false false = some .verletzt := by
  decide

/-- Aussendung am 1. Juni 2026: Begehren am 1. September rechtzeitig, am 2. September nicht mehr aus diesem Satz. -/
theorem auskunft_drei_monate :
    herkunftsauskunft ⟨2026, 12, 25⟩ .selbstDurchgefuehrt ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false true = some .ursprungsVerantwortliche ∧
    herkunftsauskunft ⟨2026, 12, 25⟩ .selbstDurchgefuehrt ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ false true = some .nichtAusDiesemSatz ∧
    herkunftsauskunft ⟨2026, 12, 25⟩ .nurMitgewirkt ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false true = some .beitragen ∧
    herkunftsauskunft ⟨2026, 12, 25⟩ .selbstDurchgefuehrt ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true true = some .nichtAusDiesemSatz ∧
    herkunftsauskunft ⟨2026, 12, 25⟩ .selbstDurchgefuehrt ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true false = some .ursprungsVerantwortliche := by
  decide

/-- Fällt das Ende der drei Monate auf einen Samstag (5. September 2026), ist der Montag danach offen. -/
theorem auskunft_freier_tag :
    herkunftsauskunft ⟨2026, 12, 25⟩ .selbstDurchgefuehrt ⟨2026, 6, 5⟩ ⟨2026, 9, 7⟩ false true = some .offen := by
  decide

/-- Die Listeneintragung wirkt wie ein Widerspruch und sperrt adressierte Werbung. -/
theorem liste_sperrt :
    widerspruchErklaert ⟨2026, 12, 25⟩ false true = some true ∧ widerspruchErklaert ⟨2026, 12, 25⟩ false false = some false ∧
    werbungAnEingetragene ⟨2026, 12, 25⟩ true true = some .nein ∧ werbungAnEingetragene ⟨2026, 12, 25⟩ true false = some .offen ∧
    werbungAnEingetragene ⟨2026, 12, 25⟩ false true = some .offen := by
  decide

/-- Trotz Untersagung ist die Übermittlung besonderer Daten offen, ohne die Voraussetzungen des Abs 4 verletzt; die gewöhnliche Übermittlung ist dann verletzt. -/
theorem besondere_daten_untersagung_offen :
    inhaberUebermittelt ⟨2026, 12, 25⟩ .ja false false true true .ja = some .offen ∧
    inhaberUebermittelt ⟨2026, 12, 25⟩ .ja false false true true .nein = some .verletzt ∧
    inhaberUebermittelt ⟨2026, 12, 25⟩ .ja false false true false .ja = some .verletzt := by
  decide

/-- Löschen: ein Monat; mit Verlängerung bis zu drei, danach nie mehr. -/
theorem loeschen_frist :
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true .ja .nein = some .ja ∧
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ true .ja .nein = some .nein ∧
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true .ja .ja = some .ja ∧
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true .ja .ja = some .nein ∧
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ true .nein .nein = some .nein ∧
    loeschungErfuellt ⟨2026, 12, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ false .ja .nein = some .nein := by
  decide

/-! ## Grenzfälle -/

theorem grenze_adressverlag_daten :
    let t : Datum := ⟨2018, 5, 25⟩
    let v : Datum := ⟨2018, 5, 24⟩
    listbrokingErlaubt t true = some .stehtNichtEntgegen ∧ listbrokingErlaubt t false = some .verletzt ∧ listbrokingErlaubt v true = none ∧
    ermittelnErlaubt t .oeffentlichZugaenglich .marketingaktionDritter .ja .ja = some .ja ∧
    ermittelnErlaubt t .andere .listbroking .ja .ja = some .ausDieserStelleNicht ∧
    ermittelnErlaubt t .dateiDritter .andererZweck .ja .ja = some .ausDieserStelleNicht ∧
    ermittelnErlaubt t .befragungBetroffener .listbroking .nein .ja = some .ausDieserStelleNicht ∧
    ermittelnErlaubt t .marketingdateiAndererVerlage .listbroking .ja .offen = some .offen ∧ ermittelnErlaubt v .dateiDritter .listbroking .ja .ja = none ∧
    ausDateiErmitteln t .andereAngabe true false = some .stehtNichtEntgegen ∧ ausDateiErmitteln t .zugehoerigkeitZurDatei false true = some .stehtNichtEntgegen ∧
    ausDateiErmitteln v .namen true true = none ∧
    besondereDaten t true false .andereAngabe false = some .stehtNichtEntgegen ∧ besondereDaten t false false .namen true = some .verletzt ∧
    besondereDaten t true true .zugehoerigkeitZurDatei true = some .stehtNichtEntgegen ∧ besondereDaten t true true .andereAngabe true = some .verletzt ∧
    besondereDaten t true true .namen false = some .verletzt ∧ besondereDaten v true false .namen true = none ∧
    strafdaten t .ja false = some .stehtNichtEntgegen ∧ strafdaten t .nein true = some .stehtNichtEntgegen ∧ strafdaten t .nein false = some .verletzt ∧
    strafdaten t .offen false = some .offen ∧ strafdaten v .ja true = none := by decide

theorem grenze_adressverlag_abs6bis8 :
    let t : Datum := ⟨2018, 5, 25⟩
    let v : Datum := ⟨2018, 5, 24⟩
    analyseergebnisse t true false false = some .stehtNichtEntgegen ∧ analyseergebnisse t false false true = some .verletzt ∧
    analyseergebnisse t true true false = some .verletzt ∧ analyseergebnisse t true true true = some .stehtNichtEntgegen ∧ analyseergebnisse v true false true = none ∧
    kennzeichnung t .selbstDurchgefuehrt = some .selbstKennzeichnen ∧ kennzeichnung t .nurMitgewirkt = some .daraufHinwirken ∧
    kennzeichnung v .nurMitgewirkt = none ∧ auskunftsfristEnde ⟨2026, 6, 1⟩ = ⟨2026, 9, 1⟩ ∧
    herkunftsauskunft v .nurMitgewirkt ⟨2018, 3, 1⟩ ⟨2018, 4, 1⟩ false true = none ∧
    loeschart t true false = some .sperren ∧ loeschart t false false = some .offen ∧ loeschart t true true = some .physischLoeschen ∧
    loeschart t false true = some .physischLoeschen ∧ loeschart v true false = none ∧
    loeschungErfuellt v ⟨2018, 1, 2⟩ ⟨2018, 1, 9⟩ true .ja .nein = none ∧
    loeschungErfuellt t ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true .ja .offen = some .offen ∧
    loeschungErfuellt t ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true .offen .nein = some .offen := by decide

theorem grenze_adressverlag_liste :
    let t : Datum := ⟨2018, 5, 25⟩
    let v : Datum := ⟨2018, 5, 24⟩
    eintragungOrdnungsgemaess t true false = some (.gilt true) ∧ eintragungOrdnungsgemaess t true true = some (.gilt false) ∧
    eintragungOrdnungsgemaess t false true = some .nichtGeregelt ∧ eintragungOrdnungsgemaess v true false = none ∧
    aktualisierungRechtzeitig t ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true = some .ja ∧ aktualisierungRechtzeitig t ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ true = some .nein ∧
    aktualisierungRechtzeitig t ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ false = some .nein ∧ aktualisierungRechtzeitig v ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true = none ∧
    werbungAnEingetragene v true true = none ∧ listenDatenVerwenden t true true = some (.gilt true) ∧ listenDatenVerwenden t true false = some (.gilt false) ∧
    listenDatenVerwenden t false false = some .nichtGeregelt ∧ listenDatenVerwenden v true true = none ∧
    untersagungBeruehrtVertrag t true = some (.gilt false) ∧ untersagungBeruehrtVertrag t false = some .nichtGeregelt ∧ untersagungBeruehrtVertrag v true = none ∧
    inhaberUebermittelt t .ja false false false false .nein = some .stehtNichtEntgegen ∧ inhaberUebermittelt t .ja true false false false .nein = some .verletzt ∧
    inhaberUebermittelt t .ja true true false false .nein = some .stehtNichtEntgegen ∧ inhaberUebermittelt t .ja false false true false .nein = some .verletzt ∧
    inhaberUebermittelt t .nein false false false false .ja = some .verletzt ∧ inhaberUebermittelt t .ja false false false true .nein = some .verletzt ∧
    inhaberUebermittelt t .nein false false false true .ja = some .stehtNichtEntgegen ∧ inhaberUebermittelt t .ja false false false true .offen = some .offen ∧
    inhaberUebermittelt t .ja false false true true .offen = some .offen ∧ inhaberUebermittelt v .ja false false false false .ja = none ∧
    widerspruchErklaert t true false = some true ∧ widerspruchErklaert v true true = none := by decide

end AustrianLawLean.GewO.Adressverlag151
