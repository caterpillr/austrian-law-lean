import AustrianLawLean.GewO.Genehmigungspflicht74

/-!
# Gewerbeordnung: wann die Betriebsanlage genehmigt wird und wann man schon beginnen darf (§§ 77 und 78 GewO 1994)

Die Behörde muss genehmigen, wenn Gefährdungen vermieden und Belästigungen auf ein zumutbares Maß begrenzt werden, gegebenenfalls mit ‚Auflagen‘ (Bedingungen im Bescheid). Dieses Modul rechnet
die beiden Maßstäbe, die Luftschadstoffregel, die Abfälle, das Recht, vor Rechtskraft zu bauen und zu betreiben, und die Haftpflichtversicherung für Rohrleitungen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 77 (`NOR40124685`) seit 1. Jänner 2011, § 78 (`NOR40150218`) seit 1. Jänner 2014.
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

**Hinweis (Dezember 2026):** Das hier genannte Immissionsschutzgesetz – Luft ist seit 29. Dezember 2026 durch das IG-L 2027 (BGBl. I Nr. 125/2026) ersetzt. Nach dessen § 50 Abs 2 sind Verweisungen auf ersetzte Bestimmungen *auf die entsprechenden neuen Bestimmungen zu beziehen*. Der Wortlaut der GewO ist unverändert zitiert. Das Modell rechnet ihn bis 28. Dezember 2026 mit den bisherigen Werten; ab dem 29. Dezember 2026 gibt `immissionsschranke` `offen`, soweit es auf diese Werte ankommt. Die Entsprechung ist offen: Statt § 10 ordnet `IGL2027.Massnahmen` Verordnungen nach § 25; statt der Anlagen 1a, 1b und 5b hat das neue Gesetz die Anlage 1 mit zwei Tabellen (`IGL2027.Grenzwerte`); Halbstundenmittelwerte gibt es dort nicht mehr (Einstundenmittelwerte). Die neuen Voraussetzungen des § 32 IG-L 2027 gelten nach dessen Abs 4 nicht für Anlagen nach der GewO.

Zitate:
* **§ 77 GewO** (`NOR40124685`):
  * § 77 Abs 1 Satz 1: „Die Betriebsanlage ist zu genehmigen, wenn nach dem Stand der Technik (§ 71a) und dem Stand der medizinischen und der sonst in Betracht kommenden Wissenschaften zu erwarten ist, daß überhaupt oder bei Einhaltung der erforderlichenfalls vorzuschreibenden bestimmten geeigneten Auflagen die nach den Umständen des Einzelfalles voraussehbaren Gefährdungen im Sinne des § 74 Abs. 2 Z 1 vermieden und Belästigungen, Beeinträchtigungen oder nachteilige Einwirkungen im Sinne des § 74 Abs. 2 Z 2 bis 5 auf ein zumutbares Maß beschränkt werden.“
  * § 77 Abs 1 Satz 2: „Die nach dem ersten Satz vorzuschreibenden Auflagen haben erforderlichenfalls auch Maßnahmen für den Fall der Unterbrechung des Betriebes und der Auflassung der Anlage zu umfassen; die Behörde kann weiters zulassen, daß bestimmte Auflagen erst ab einem dem Zeitaufwand der hiefür erforderlichen Maßnahmen entsprechend festzulegenden Zeitpunkt nach Inbetriebnahme der Anlage oder von Teilen der Anlage eingehalten werden müssen, wenn dagegen keine Bedenken vom Standpunkt des Schutzes der im § 74 Abs. 2 umschriebenen Interessen bestehen.“
  * § 77 Abs 2: „Ob Belästigungen der Nachbarn im Sinne des § 74 Abs. 2 Z 2 zumutbar sind, ist danach zu beurteilen, wie sich die durch die Betriebsanlage verursachten Änderungen der tatsächlichen örtlichen Verhältnisse auf ein gesundes, normal empfindendes Kind und auf einen gesunden, normal empfindenden Erwachsenen auswirken.“
  * § 77 Abs 3 Satz 1: „Die Behörde hat Emissionen von Luftschadstoffen jedenfalls nach dem Stand der Technik (§ 71a) zu begrenzen.“
  * § 77 Abs 3 Satz 2: „Die für die zu genehmigende Anlage in Betracht kommenden Bestimmungen einer Verordnung gemäß § 10 des Immissionsschutzgesetzes-Luft (IG-L), BGBl. I Nr. 115/1997, in der jeweils geltenden Fassung, sind anzuwenden.“
  * § 77 Abs 3 Satz 3: „Sofern in dem Gebiet, in dem eine neue Anlage oder eine emissionserhöhende Anlagenerweiterung genehmigt werden soll, bereits mehr als 35 Überschreitungen des Tagesmittelwertes für PM 10 gemäß Anlage 1a zum IG-L oder eine Überschreitung“
  * § 77 Abs 3 Strich 1: „des um 10 µg/m 3 erhöhten Jahresmittelwertes für Stickstoffdioxid gemäß Anlage 1a zum IG-L,“
  * § 77 Abs 3 Strich 2: „des Jahresmittelwertes für PM 10 gemäß Anlage 1a zum IG-L,“
  * § 77 Abs 3 Strich 3: „des Jahresmittelwertes für PM 2,5 gemäß Anlage 1b zum IG-L,“
  * § 77 Abs 3 Strich 4: „eines in einer Verordnung gemäß § 3 Abs. 5 IG-L festgelegten Immissionsgrenzwertes,“
  * § 77 Abs 3 Strich 5: „des Halbstundenmittelwertes für Schwefeldioxid gemäß Anlage 1a zum IG-L,“
  * § 77 Abs 3 Strich 6: „des Tagesmittelwertes für Schwefeldioxid gemäß Anlage 1a zum IG-L,“
  * § 77 Abs 3 Strich 7: „des Halbstundenmittelwertes für Stickstoffdioxid gemäß Anlage 1a zum IG-L,“
  * § 77 Abs 3 Strich 8: „des Grenzwertes für Blei in PM 10 gemäß Anlage 1a zum IG-L oder“
  * § 77 Abs 3 Strich 9: „eines Grenzwertes gemäß Anlage 5b zum IG-L“
  * § 77 Abs 3 Schlussteil: „vorliegt oder durch die Genehmigung zu erwarten ist, ist die Genehmigung nur dann zu erteilen, wenn“
  * § 77 Abs 3 Z 1: „die Emissionen der Anlage keinen relevanten Beitrag zur Immissionsbelastung leisten oder“
  * § 77 Abs 3 Z 2: „der zusätzliche Beitrag durch emissionsbegrenzende Auflagen im technisch möglichen und wirtschaftlich zumutbaren Ausmaß beschränkt wird und die zusätzlichen Emissionen erforderlichenfalls durch Maßnahmen zur Senkung der Immissionsbelastung, insbesondere auf Grund eines Programms gemäß § 9a IG-L oder eines Maßnahmenkatalogs gemäß § 10 des Immissionsschutzgesetzes-Luft in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2003, ausreichend kompensiert werden, so dass in einem realistischen Szenario langfristig keine weiteren Überschreitungen der in diesem Absatz angeführten Werte anzunehmen sind, sobald diese Maßnahmen wirksam geworden sind.“
  * § 77 Abs 4 Satz 1: „Die Betriebsanlage ist erforderlichenfalls unter Vorschreibung bestimmter geeigneter Auflagen zu genehmigen, wenn die Abfälle (§ 2 Abfallwirtschaftsgesetz) nach dem Stand der Technik (§ 71a) vermieden oder verwertet oder, soweit dies wirtschaftlich nicht vertretbar ist, ordnungsgemäß entsorgt werden.“
  * § 77 Abs 4 Satz 2: „Ausgenommen davon sind Betriebsanlagen, soweit deren Abfälle nach Art und Menge mit denen der privaten Haushalte vergleichbar sind.“
* **§ 78 GewO** (`NOR40150218`):
  * § 78 Abs 1 Satz 1: „Anlagen oder Teile von Anlagen dürfen vor Eintritt der Rechtskraft des Genehmigungsbescheides errichtet und betrieben werden, wenn dessen Auflagen bei der Errichtung und beim Betrieb der Anlage eingehalten werden.“
  * § 78 Abs 1 Satz 2: „Dieses Recht endet mit der Erlassung des Erkenntnisses über die Beschwerde gegen den Genehmigungsbescheid, spätestens jedoch drei Jahre nach der Zustellung des Genehmigungsbescheides an den Genehmigungswerber.“
  * § 78 Abs 1 Satz 3: „Die zur Entscheidung berufene Behörde hat die Inanspruchnahme dieses Rechtes auszuschließen, wenn der Begründung der Beschwerde zu entnehmen ist, daß auf Grund der besonderen Situation des Einzelfalles trotz Einhaltung der Auflagen des angefochtenen Bescheides eine Gefährdung des Lebens oder der Gesundheit zu erwarten ist.“
  * § 78 Abs 3 Satz 1: „Die Behörde kann bei der Genehmigung von Rohrleitungsanlagen, mit denen brennbare Gase mit einem den atmosphärischen Druck um mehr als 1 bar übersteigenden Betriebsdruck oder Erdöl oder flüssige Erdölprodukte befördert werden, im Genehmigungsbescheid auch den Abschluß und den Fortbestand einer Haftpflichtversicherung vorschreiben, wenn der Ersatz für Schädigungen, die im Hinblick auf die besondere Gefährlichkeit des Betriebes solcher Anlagen möglich sind, in anderer Weise nicht gesichert ist.“
  * § 78 Abs 3 Satz 2: „Diese Bestimmung gilt nicht für Rohrleitungsanlagen, die der Verteilung von brennbaren Gasen, Erdöl oder Erdölprodukten innerhalb von Gebäuden oder abgegrenzten Grundstücken dienen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen.

VwGH, § 77 mit Suchwort ‚Kind‘ (4 Treffer, alle gelesen):
* 2008/05/0009, ECLI:AT:VWGH:2008:2008050009.X02: »auf ein gesundes normal empfindendes Kind und auf einen gesunden normal empfindenden Erwachsenen auswirken« – Maßstab des § 77 Abs 2 (hier im UVP-Verfahren angewendet).
* 2004/05/0248, ECLI:AT:VWGH:2007:2004050248.X08: »auf jenen der Lärmquelle am nächsten liegenden Teil des Nachbargrundstückes«

VfGH, § 77 (10 Treffer; nur die Rechtssätze bzw. Leitsätze gelesen):
* E2666/2025, ECLI:AT:VFGH:2025:E2666.2025: »dass konsenslos betriebene Anlagen bei der Genehmigung von neuen Anlagen miteinberechnet werden, ist nicht unsachlich« – die tatsächlichen Gegebenheiten sind maßgeblich.

VwGH, § 78 (35 Treffer, 10 gelesen):
* 2011/17/0132, ECLI:AT:VWGH:2013:2011170132.X02: »entfällt damit grundsätzlich die aufschiebende Wirkung des § 64 Abs. 1 AVG« (zur alten Berufung).
* Ro 2017/04/0006, ECLI:AT:VWGH:2017:RO2017040006.J02: »einen Antrag des Beschwerdeführers auf Zuerkennung der aufschiebenden Wirkung nicht vor« – die Ausschließung des Errichtungsrechts entscheidet das Gericht von Amts wegen.
* Ra 2018/07/0421, ECLI:AT:VWGH:2018:RA2018070421.L06: »es kommt dadurch nicht zu einer Verringerung des Schutzes« (zu § 78 Abs 2).

## Spannungen

**Wortlautfragen:**

* § 77 Abs 1 verlangt, Gefährdungen zu ‚vermeiden‘, Belästigungen und Beeinträchtigungen nur auf ein ‚zumutbares Maß‘ zu beschränken. Das sind zwei Maßstäbe.
* § 77 Abs 3 nennt für das Gebiet mehr als 35 Tagesüberschreitungen bei PM10 oder ‚eine Überschreitung‘ eines anderen Werts; der Schwellenwert gilt nur für die Tageswerte.

**Verhältnis zum Verfahrensrecht:** § 78 lässt den Betrieb vor Rechtskraft zu und verdrängt damit die aufschiebende Wirkung der Beschwerde (§ 13 VwGVG); der VwGH zur alten Lage mit Berufung (§ 64 Abs 1 AVG) sagt das so.

## Befunde

* **Ein Gewerbetreibender darf schon bauen und betreiben, bevor der Bescheid rechtskräftig ist, aber längstens drei Jahre ab Zustellung (`drei_jahre_ab_zustellung`).**
* **35 Überschreitungstage bei Feinstaub sind noch kein Problemgebiet, 36 schon (`feinstaub_35_36`).**
* **Zwei verschiedene Maßstäbe (`gefaehrdung_und_belaestigung`).**
* **Wer die Luftschadstoffregel, die Abfallregel oder (bei Industrieanlagen) § 77a nicht erfüllt, bekommt keine Genehmigung (`ohne_abs3_keine_genehmigung`).**

## Annahmen

* ‚Vermieden‘, ‚zumutbar‘, ‚relevanter Beitrag‘, ‚technisch möglich und wirtschaftlich zumutbar‘ sind Wertungen.
* Das Ende nach drei Jahren wird ohne Verschiebung am freien Tag gerechnet (bloßer Zeitablauf, Lesart); ‚mit der Erlassung‘ lässt den Tag der Erlassung offen.

## Nicht modelliert

* Welche Immissionsgrenzwerte die Verordnung nach § 10 IG-L festlegt (Eingabe).
* @nicht-modelliert 10007517/p77/abs4/satz3: Redaktioneller Hinweis des RIS auf die Aufhebung der Abs 5 bis 9, kein Gesetzestext.
* @nicht-modelliert 10007517/p78/abs1/satz4: Redaktioneller Hinweis des RIS auf die Aufhebung des Abs 2, kein Gesetzestext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 78 GewO | `drei_jahre_ab_zustellung`, `feinstaub_35_36`, `gefaehrdung_und_belaestigung`, `ohne_abs3_keine_genehmigung`

namespace AustrianLawLean.GewO.Genehmigung77

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 77. -/
def fassung77 : Datum := ⟨2011, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 78. -/
def fassung78 : Datum := ⟨2014, 1, 1⟩

/-! ## § 77 Abs 1 und 2: Gefährdungen vermeiden, Belästigungen auf ein zumutbares Maß -/

/-- Wie die beiden Ziele erreicht werden, ohne oder mit Auflagen. -/
structure Ziele where
  /-- Gefährdungen nach § 74 Abs 2 Z 1 sind vermieden. -/
  gefaehrdungenVermieden : Wertung
  /-- Belästigungen, Beeinträchtigungen, Einwirkungen nach Z 2 bis 5 sind auf ein zumutbares Maß beschränkt. -/
  uebrigesZumutbar : Wertung

/-- Die Antwort über die Genehmigung. -/
inductive Genehmigung where
  | ohneAuflagen
  | mitAuflagen
  | versagen
  | offen
  deriving DecidableEq, Repr

/-- Sind beide Ziele erreicht? -/
def Ziele.erreicht (z : Ziele) : Wertung := Wertung.und z.gefaehrdungenVermieden z.uebrigesZumutbar

/-- **§ 77 Abs 1 Satz 1, 3 und 4, § 77a:** Zu genehmigen, wenn überhaupt oder bei Einhaltung geeigneter Auflagen die Gefährdungen vermieden und das Übrige auf ein zumutbares Maß beschränkt wird. Außerdem
    müssen erfüllt sein: die Luftschadstoffregel (Abs 3, Ergebnis von `emissionenNachStandDerTechnik` und `immissionsschranke`), die Abfallvoraussetzung (Abs 4, `abfallVoraussetzung`) und bei
    IPPC-Anlagen die Anforderungen des § 77a (Modul `IppcAnlage77a`; sonst `.ja`). Ist davon etwas nicht erfüllt, ist zu versagen.
    * @key 10007517/p77/abs1/satz1 -/
def genehmigen (tag : Datum) (ohne mitAuflagen : Ziele) (luftschadstoffeAbs3 abfaelleAbs4 ippcAnforderungen77a : Wertung) : Option Genehmigung :=
  seit fassung77 tag
    (let nachAbs1 : Genehmigung := match ohne.erreicht, mitAuflagen.erreicht with
       | .ja, _ => .ohneAuflagen
       | .nein, .ja => .mitAuflagen
       | .nein, .nein => .versagen
       | _, _ => .offen
     match Wertung.und luftschadstoffeAbs3 (Wertung.und abfaelleAbs4 ippcAnforderungen77a) with
     | .ja => nachAbs1
     | .nein => .versagen
     | .offen => if nachAbs1 == .versagen then .versagen else .offen)

/-- **§ 77 Abs 1 Satz 2:** Auflagen umfassen erforderlichenfalls Maßnahmen für Unterbrechung und Auflassung.
    * @key 10007517/p77/abs1/satz2 -/
def auflagenFuerUnterbrechung (tag : Datum) (auflagenVorgeschrieben : Bool) (erforderlichFuerUnterbrechungOderAuflassung : Wertung) : Option Wertung :=
  seit fassung77 tag (Wertung.und (Wertung.ofBool auflagenVorgeschrieben) erforderlichFuerUnterbrechungOderAuflassung)

/-- **§ 77 Abs 1 Satz 2:** Die Behörde kann zulassen, Auflagen erst ab einem dem Zeitaufwand der Maßnahmen entsprechend festgelegten Zeitpunkt nach Inbetriebnahme einzuhalten, wenn keine Bedenken für die
    Interessen des § 74 Abs 2 bestehen. -/
def spaetereEinhaltungZulaessig (tag : Datum) (bedenken zeitpunktEntsprichtZeitaufwand : Wertung) : Option Wertung :=
  seit fassung77 tag (Wertung.und (Wertung.nicht bedenken) zeitpunktEntsprichtZeitaufwand)

/-- **§ 77 Abs 2:** Zumutbarkeit nach Z 2: Die Änderung der örtlichen Verhältnisse muss sich auf ein gesundes, normal empfindendes Kind und auf einen solchen Erwachsenen zumutbar auswirken.
    * @key 10007517/p77/abs2 -/
def belaestigungZumutbar (tag : Datum) (fuerKindZumutbar fuerErwachsenenZumutbar : Wertung) : Option Wertung :=
  seit fassung77 tag (Wertung.und fuerKindZumutbar fuerErwachsenenZumutbar)

/-! ## § 77 Abs 3: Luftschadstoffe -/

/-- Die Werte, deren Überschreitung nach den Strichen des Abs 3 zählt. -/
inductive Grenzwert where
  | stickstoffdioxidJahresmittelErhoeht
  | pm10Jahresmittel
  | pm25Jahresmittel
  /-- Grenzwert einer Verordnung nach § 3 Abs 5 IG-L. -/
  | verordnungIGL
  | so2Halbstundenmittel
  | so2Tagesmittel
  | no2Halbstundenmittel
  | bleiInPm10
  | anlage5b
  deriving DecidableEq, Repr

/-- **§ 77 Abs 3 Satz 3, Striche und Schlussteil:** Liegt im Gebiet die Überschreitung vor (oder wird sie durch die Genehmigung erwartet): mehr als 35 Tagesüberschreitungen bei PM10 oder die Überschreitung
    eines der genannten Werte.
    * @key 10007517/p77/abs3/satz3
    * @key 10007517/p77/abs3/strich1
    * @key 10007517/p77/abs3/strich2
    * @key 10007517/p77/abs3/strich3
    * @key 10007517/p77/abs3/strich4
    * @key 10007517/p77/abs3/strich5
    * @key 10007517/p77/abs3/strich6
    * @key 10007517/p77/abs3/strich7
    * @key 10007517/p77/abs3/strich8
    * @key 10007517/p77/abs3/strich9
    * @key 10007517/p77/abs3/s1 -/
def belastetesGebiet (tagesueberschreitungenPm10 : Nat) (ueberschritten : List Grenzwert) : Bool :=
  decide (35 < tagesueberschreitungenPm10) || !ueberschritten.isEmpty

/-- **§ 77 Abs 3 Satz 1:** Emissionen von Luftschadstoffen sind jedenfalls nach dem Stand der Technik zu begrenzen.
    * @key 10007517/p77/abs3/satz1 -/
def emissionenNachStandDerTechnik (tag : Datum) (stoesstLuftschadstoffeAus : Bool) (nachStandDerTechnikBegrenzt : Wertung) : Option Wertung :=
  seit fassung77 tag (if stoesstLuftschadstoffeAus then nachStandDerTechnikBegrenzt else .ja)

/-- **§ 77 Abs 3 Satz 2:** Die Bestimmungen einer Verordnung nach § 10 IG-L, die für die Anlage in Betracht kommen, sind anzuwenden.
    * @key 10007517/p77/abs3/satz2 -/
def iglVerordnungAnzuwenden (tag : Datum) (verordnungNachParagraph10Erlassen bestimmungenBetreffenDieAnlage : Bool) : Option Bool :=
  seit fassung77 tag (verordnungNachParagraph10Erlassen && bestimmungenBetreffenDieAnlage)

/-- **§ 77 Abs 3 Satz 3 mit Z 1 und Z 2:** Im belasteten Gebiet ist eine neue Anlage oder emissionserhöhende Erweiterung nur zu genehmigen, wenn die Emissionen keinen relevanten Beitrag leisten
    (Z 1) oder (Z 2) der zusätzliche Beitrag begrenzt und erforderlichenfalls so kompensiert wird, dass langfristig keine weiteren Überschreitungen anzunehmen sind. Sonst rechnet der Absatz nichts.

    **Ab 29. Dezember 2026** ist das IG-L, auf dessen Werte Satz 3 verweist, ersetzt; welche neuen Werte entsprechen, ist offen (§ 50 Abs 2 IG-L 2027). Das Ergebnis ist dann nur `ja`, wenn es von den Werten nicht abhängt (keine neue oder emissionserhöhende Anlage, oder Z 1 oder Z 2 erfüllt), sonst `offen`; `tagesueberschreitungenPm10` und `ueberschritten` zählen nicht.
    * @key 10007517/p77/abs3/z1
    * @key 10007517/p77/abs3/z2 -/
def immissionsschranke (tag : Datum) (neuOderEmissionserhoehend : Bool) (tagesueberschreitungenPm10 : Nat) (ueberschritten : List Grenzwert)
    (keinRelevanterBeitrag begrenzt kompensiert : Wertung) : Option Wertung :=
  seit fassung77 tag
    (let beitrag := Wertung.oder keinRelevanterBeitrag (Wertung.und begrenzt kompensiert)
     if Datum.le ⟨2026, 12, 29⟩ tag then
       (if neuOderEmissionserhoehend && beitrag != .ja then .offen else .ja)
     else if neuOderEmissionserhoehend && belastetesGebiet tagesueberschreitungenPm10 ueberschritten then beitrag
     else .ja)

/-! ## § 77 Abs 4: Abfälle -/

/-- **§ 77 Abs 4 Satz 1 und 2:** Die Abfälle sind nach dem Stand der Technik vermieden oder verwertet oder, soweit das wirtschaftlich nicht vertretbar ist, ordnungsgemäß entsorgt; ausgenommen sind Abfälle,
    die nach Art und Menge denen privater Haushalte vergleichbar sind.
    * @key 10007517/p77/abs4/satz1
    * @key 10007517/p77/abs4/satz2 -/
def abfallVoraussetzung (tag : Datum) (wieHaushaltsabfall vermiedenOderVerwertet vermeidenNichtVertretbar ordnungsgemaessEntsorgt : Wertung) : Option Wertung :=
  seit fassung77 tag
    (Wertung.oder wieHaushaltsabfall
      (Wertung.oder vermiedenOderVerwertet (Wertung.und vermeidenNichtVertretbar ordnungsgemaessEntsorgt)))

/-! ## § 78 Abs 1: Betrieb vor Rechtskraft -/

/-- Der letzte Tag, an dem das Recht besteht, soweit nur die Höchstdauer von drei Jahren zählt. -/
def dreiJahresEnde (zustellung : Datum) : Datum := Datum.plusJahre zustellung 3

/-- **§ 78 Abs 1 Satz 1 und 2:** Darf vor Rechtskraft am Tag `tag` errichtet und betrieben werden? Die Auflagen werden eingehalten; das Recht endet mit Erlassung des Erkenntnisses, spätestens drei Jahre nach Zustellung
    (der frühere Tag). Ist die Inanspruchnahme ausgeschlossen (Satz 3), besteht es nicht.
    * @key 10007517/p78/abs1/satz1
    * @key 10007517/p78/abs1/satz2 -/
def darfVorRechtskraft (tag zustellung : Datum) (auflagenEingehalten ausgeschlossen : Bool) (erkenntnisErlassen : Option Datum) : Option Wertung :=
  seit fassung78 tag
    (if !auflagenEingehalten || ausgeschlossen || Datum.lt tag zustellung || Datum.lt (dreiJahresEnde zustellung) tag then .nein
     else match erkenntnisErlassen with
       | none => .ja
       | some e => if Datum.lt tag e then .ja else if tag == e then .offen else .nein)

/-- **§ 78 Abs 1 Satz 3:** Die Behörde hat das Recht auszuschließen, wenn die Begründung der Beschwerde zeigt, dass trotz Einhaltung der Auflagen eine Gefährdung von Leben oder Gesundheit zu erwarten ist.
    * @key 10007517/p78/abs1/satz3 -/
def ausschlussPflicht (tag : Datum) (beschwerdeErhoben : Bool) (ausBegruendungGefahrZuErwarten : Wertung) : Option Wertung :=
  seit fassung78 tag (Wertung.und (Wertung.ofBool beschwerdeErhoben) ausBegruendungGefahrZuErwarten)

/-! ## § 78 Abs 3: Haftpflichtversicherung für Rohrleitungen -/

/-- Das Fördergut der Rohrleitung. -/
inductive Foerdergut where
  /-- Brennbares Gas mit dem Betriebsdruck über dem atmosphärischen Druck in Millibar. -/
  | brennbaresGas (ueberdruckMillibar : Nat)
  | erdoelOderProdukte
  | anderes
  deriving DecidableEq, Repr

/-- **§ 78 Abs 3 Satz 1 und 2:** Die Behörde kann eine Haftpflichtversicherung vorschreiben: bei brennbarem Gas mit mehr als 1 bar Überdruck oder bei Erdöl, wenn der Ersatz sonst nicht gesichert ist; nicht für die Verteilung
    in Gebäuden oder abgegrenzten Grundstücken.
    * @key 10007517/p78/abs3/satz1
    * @key 10007517/p78/abs3/satz2 -/
def versicherungVorschreibbar (tag : Datum) (gut : Foerdergut) (nurVerteilungInGebaeudenOderGrundstuecken : Bool) (ersatzSonstNichtGesichert : Wertung) : Option Wertung :=
  seit fassung78 tag
    (let erfasst := match gut with
       | .brennbaresGas d => decide (1000 < d)
       | .erdoelOderProdukte => true
       | .anderes => false
     if erfasst && !nurVerteilungInGebaeudenOderGrundstuecken then ersatzSonstNichtGesichert else .nein)

/-! ## Sätze -/

/-- Am Tag drei Jahre nach Zustellung noch, am Tag danach nicht mehr. -/
theorem drei_jahre_ab_zustellung :
    darfVorRechtskraft ⟨2027, 3, 10⟩ ⟨2024, 3, 10⟩ true false none = some .ja ∧
    darfVorRechtskraft ⟨2027, 3, 11⟩ ⟨2024, 3, 10⟩ true false none = some .nein := by decide

/-- Ein früheres Erkenntnis beendet das Recht; sein Tag selbst bleibt offen. -/
theorem erkenntnis_beendet :
    darfVorRechtskraft ⟨2026, 5, 4⟩ ⟨2025, 3, 10⟩ true false (some ⟨2026, 5, 5⟩) = some .ja ∧
    darfVorRechtskraft ⟨2026, 5, 5⟩ ⟨2025, 3, 10⟩ true false (some ⟨2026, 5, 5⟩) = some .offen ∧
    darfVorRechtskraft ⟨2026, 5, 6⟩ ⟨2025, 3, 10⟩ true false (some ⟨2026, 5, 5⟩) = some .nein := by decide

/-- 35 Überschreitungstage bei PM10 lösen die Schranke nicht aus, 36 schon. -/
theorem feinstaub_35_36 : belastetesGebiet 35 [] = false ∧ belastetesGebiet 36 [] = true := by decide

/-- Sind Gefährdungen nicht vermieden, hilft die zumutbare Belästigung nicht, und umgekehrt. -/
theorem gefaehrdung_und_belaestigung :
    genehmigen ⟨2026, 1, 1⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ .ja .ja .ja = some .versagen ∧
    genehmigen ⟨2026, 1, 1⟩ ⟨.ja, .nein⟩ ⟨.ja, .nein⟩ .ja .ja .ja = some .versagen ∧
    genehmigen ⟨2026, 1, 1⟩ ⟨.nein, .ja⟩ ⟨.ja, .ja⟩ .ja .ja .ja = some .mitAuflagen := by decide

/-- Gefährdungen vermieden, aber im belasteten Gebiet ohne Ausgleich: keine Genehmigung. -/
theorem ohne_abs3_keine_genehmigung :
    genehmigen ⟨2026, 1, 1⟩ ⟨.ja, .ja⟩ ⟨.ja, .ja⟩ .nein .ja .ja = some .versagen := by decide

/-- Haftpflicht nur bei mehr als 1 bar Überdruck. -/
theorem ein_bar_grenze :
    versicherungVorschreibbar ⟨2026, 1, 1⟩ (.brennbaresGas 1000) false .ja = some .nein ∧
    versicherungVorschreibbar ⟨2026, 1, 1⟩ (.brennbaresGas 1001) false .ja = some .ja := by decide

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

set_option maxRecDepth 4000 in
theorem grenze_genehmigen :
    let t : Datum := ⟨2011, 1, 1⟩
    let v : Datum := ⟨2010, 12, 31⟩
    let gut : Ziele := ⟨.ja, .ja⟩
    let schlecht : Ziele := ⟨.nein, .ja⟩
    let unklar : Ziele := ⟨.offen, .ja⟩
    genehmigen t gut schlecht .ja .ja .ja = some .ohneAuflagen ∧
    genehmigen t schlecht gut .ja .ja .ja = some .mitAuflagen ∧
    genehmigen t schlecht ⟨.ja, .nein⟩ .ja .ja .ja = some .versagen ∧
    genehmigen t unklar gut .ja .ja .ja = some .offen ∧
    genehmigen v gut gut .ja .ja .ja = none ∧
    auflagenFuerUnterbrechung t true .ja = some .ja ∧
    auflagenFuerUnterbrechung t false .ja = some .nein ∧
    auflagenFuerUnterbrechung t true .nein = some .nein ∧
    auflagenFuerUnterbrechung v true .ja = none ∧
    spaetereEinhaltungZulaessig t .nein .ja = some .ja ∧
    spaetereEinhaltungZulaessig t .ja .ja = some .nein ∧
    spaetereEinhaltungZulaessig t .nein .nein = some .nein ∧
    spaetereEinhaltungZulaessig v .nein .ja = none ∧
    genehmigen t gut gut .nein .ja .ja = some .versagen ∧
    genehmigen t gut gut .ja .nein .ja = some .versagen ∧
    genehmigen t gut gut .ja .ja .nein = some .versagen ∧
    genehmigen t gut gut .offen .ja .ja = some .offen ∧
    genehmigen t schlecht ⟨.ja, .nein⟩ .offen .ja .ja = some .versagen ∧
    belaestigungZumutbar t .ja .ja = some .ja ∧
    belaestigungZumutbar t .nein .ja = some .nein ∧
    belaestigungZumutbar t .ja .nein = some .nein ∧
    belaestigungZumutbar v .ja .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_luft :
    let t : Datum := ⟨2011, 1, 1⟩
    let v : Datum := ⟨2010, 12, 31⟩
    emissionenNachStandDerTechnik t true .nein = some .nein ∧
    emissionenNachStandDerTechnik t false .nein = some .ja ∧
    emissionenNachStandDerTechnik v true .ja = none ∧
    iglVerordnungAnzuwenden t true true = some true ∧
    iglVerordnungAnzuwenden t false true = some false ∧
    iglVerordnungAnzuwenden t true false = some false ∧
    iglVerordnungAnzuwenden v true true = none ∧
    immissionsschranke t true 36 [] .nein .nein .nein = some .nein ∧
    immissionsschranke t false 36 [] .nein .nein .nein = some .ja ∧
    immissionsschranke t true 35 [] .nein .nein .nein = some .ja ∧
    immissionsschranke t true 0 [.pm10Jahresmittel] .nein .nein .nein = some .nein ∧
    immissionsschranke t true 36 [] .ja .nein .nein = some .ja ∧
    immissionsschranke t true 36 [] .nein .ja .ja = some .ja ∧
    immissionsschranke t true 36 [] .nein .ja .nein = some .nein ∧
    immissionsschranke t true 36 [] .nein .nein .ja = some .nein ∧
    immissionsschranke v true 36 [] .ja .ja .ja = none ∧
    abfallVoraussetzung t .ja .nein .nein .nein = some .ja ∧
    abfallVoraussetzung t .nein .ja .nein .nein = some .ja ∧
    abfallVoraussetzung t .nein .nein .ja .ja = some .ja ∧
    abfallVoraussetzung t .nein .nein .ja .nein = some .nein ∧
    abfallVoraussetzung t .nein .nein .nein .ja = some .nein ∧
    abfallVoraussetzung v .ja .ja .ja .ja = none := by decide

/-- Seit dem IG-L 2027 (29. Dezember 2026) ist die Schranke im Zweifel offen, außer es kommt auf die Werte nicht an. -/
theorem immissionsschranke_neues_igl :
    immissionsschranke ⟨2026, 12, 28⟩ true 36 [] .nein .nein .nein = some .nein ∧
    immissionsschranke ⟨2026, 12, 29⟩ true 36 [] .nein .nein .nein = some .offen ∧
    immissionsschranke ⟨2027, 3, 1⟩ true 0 [] .nein .nein .nein = some .offen ∧
    immissionsschranke ⟨2027, 3, 1⟩ false 36 [] .nein .nein .nein = some .ja ∧
    immissionsschranke ⟨2027, 3, 1⟩ true 36 [] .ja .nein .nein = some .ja ∧
    immissionsschranke ⟨2027, 3, 1⟩ true 36 [] .nein .ja .ja = some .ja ∧
    immissionsschranke ⟨2027, 3, 1⟩ true 36 [] .offen .nein .nein = some .offen := by decide

set_option maxRecDepth 4000 in
theorem grenze_vor_rechtskraft :
    let z : Datum := ⟨2026, 3, 2⟩
    let t : Datum := ⟨2026, 4, 1⟩
    darfVorRechtskraft t z true false none = some .ja ∧
    darfVorRechtskraft t z false false none = some .nein ∧
    darfVorRechtskraft t z true true none = some .nein ∧
    darfVorRechtskraft ⟨2026, 3, 1⟩ z true false none = some .nein ∧
    darfVorRechtskraft t z true false (some ⟨2026, 4, 2⟩) = some .ja ∧
    darfVorRechtskraft t z true false (some t) = some .offen ∧
    darfVorRechtskraft t z true false (some ⟨2026, 3, 31⟩) = some .nein ∧
    darfVorRechtskraft ⟨2013, 12, 31⟩ ⟨2013, 3, 2⟩ true false none = none ∧
    ausschlussPflicht t true .ja = some .ja ∧
    ausschlussPflicht t false .ja = some .nein ∧
    ausschlussPflicht t true .nein = some .nein ∧
    ausschlussPflicht ⟨2013, 12, 31⟩ true .ja = none ∧
    versicherungVorschreibbar t (.brennbaresGas 1001) false .ja = some .ja ∧
    versicherungVorschreibbar t (.brennbaresGas 1000) false .ja = some .nein ∧
    versicherungVorschreibbar t .erdoelOderProdukte false .ja = some .ja ∧
    versicherungVorschreibbar t .erdoelOderProdukte true .ja = some .nein ∧
    versicherungVorschreibbar t .anderes false .ja = some .nein ∧
    versicherungVorschreibbar t .erdoelOderProdukte false .nein = some .nein ∧
    versicherungVorschreibbar ⟨2013, 12, 31⟩ .anderes false .ja = none := by decide

theorem grenze_tage78 :
    ausschlussPflicht ⟨2014, 1, 1⟩ true .ja = some .ja ∧
    darfVorRechtskraft ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true false none = some .ja := by decide

end AustrianLawLean.GewO.Genehmigung77
