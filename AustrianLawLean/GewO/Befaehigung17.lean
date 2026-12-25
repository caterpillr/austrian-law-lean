import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Befähigungsnachweis, Industriebetrieb, Teilgewerbe (§§ 6, 7, 17 bis 19, 23, 30 und 31 GewO 1994)

Für die reglementierten Gewerbe (die in § 94 aufgezählten, etwa Baumeister oder Friseur) und die Teilgewerbe muss man zeigen, dass man das Handwerk kann
(‚Befähigungsnachweis‘). Industriebetriebe sind davon oft befreit. Wer die vorgeschriebenen Zeugnisse nicht hat, kann sich die ‚individuelle Befähigung‘ feststellen lassen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 6 (`NOR40032549`) seit 1. August 2002, § 7 (`NOR40140938`) seit 14. September 2012,
§ 17 (`NOR40124684`) seit 1. Jänner 2011, § 18 (`NOR40140940`) seit 14. September 2012, § 19 (`NOR40224716`) seit 22. Juli 2020, § 23 (`NOR40194270`) seit
1. Jänner 2018, § 30 (`NOR40032571`) seit 1. August 2002, § 31 (`NOR40032572`) seit 1. August 2002. Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 6 GewO** (`NOR40032549`):
  * § 6: „Verbundene Gewerbe sind Gewerbe, die sich aus zwei oder mehreren Gewerben zusammensetzen und die im § 94 ausdrücklich als solche bezeichnet sind.“
* **§ 7 GewO** (`NOR40140938`):
  * § 7 Abs 1 Satz 1: „Ein Gewerbe wird in der Form eines Industriebetriebes ausgeübt, wenn für den Betrieb im wesentlichen nachfolgende Merkmale bestimmend sind:“
  * § 7 Abs 1 Z 1: „hoher Einsatz von Anlage- und Betriebskapital;“
  * § 7 Abs 1 Z 2: „Verwendung andersartiger als der dem Handwerk und den gebundenen Gewerben gemäßen Maschinen und technischen Einrichtungen oder Verwendung einer Vielzahl von Maschinen und technischen Einrichtungen gleichen Verwendungszweckes;“
  * § 7 Abs 1 Z 3: „Einsatz von Maschinen und technischen Einrichtungen überwiegend in räumlich oder organisatorisch zusammenhängenden Betriebsstätten;“
  * § 7 Abs 1 Z 4: „serienmäßige Erzeugung, typisierte Verrichtungen;“
  * § 7 Abs 1 Z 5: „weitgehende Arbeitsteilung im Rahmen eines vorbestimmten Arbeitsablaufes;“
  * § 7 Abs 1 Z 6: „größere Zahl von ständig beschäftigten Arbeitnehmern und Überwiegen der nur mit bestimmten regelmäßig wiederkehrenden Teilverrichtungen beschäftigten Arbeitskräfte oder automatisierte Betriebsweise;“
  * § 7 Abs 1 Z 7: „organisatorische Trennung in eine technische und eine kaufmännische Führung, wobei sich die Mitarbeit des Gewerbetreibenden im wesentlichen auf leitende Tätigkeiten beschränkt.“
  * § 7 Abs 2: „Die Merkmale nach Abs. 1 müssen nur insoweit vorliegen, als sie für die Gestaltung des Arbeitsablaufes bedeutsam sind; sie müssen auch nicht alle vorliegen, doch müssen sie gegenüber den für eine andere Betriebsform sprechenden Merkmalen überwiegen.“
  * § 7 Abs 3: „Für die Ausübung in der Form eines Industriebetriebes sind Organisation und Einrichtung des Gesamtbetriebes maßgebend; es muß nicht jede Teilarbeit in der Form eines Industriebetriebes ausgeübt werden.“
  * § 7 Abs 4 Satz 1: „Das Gewerbe muß nicht in jeder Betriebsstätte in der Form eines Industriebetriebes ausgeübt werden.“
  * § 7 Abs 4 Satz 2: „Es muß sich aber um gewerbliche Tätigkeiten handeln, die mit dem industriellen Charakter des Gesamtbetriebes vereinbar sind.“
  * § 7 Abs 5: „Für Gewerbe, die in Form eines Industriebetriebes ausgeübt werden, ist – ausgenommen die im Folgenden aufgezählten Gewerbe – kein Befähigungsnachweis erforderlich: Baumeister; Herstellung von Arzneimitteln und Giften; Herstellung und Aufbereitung von Medizinprodukten, soweit diese Tätigkeiten nicht unter ein anderes reglementiertes Gewerbe fallen; Steinmetzmeister einschließlich Kunststeinerzeuger und Terrazzomacher; Waffengewerbe; Holzbau-Meister.“
  * § 7 Abs 6: „Die Abs. 1 bis 5 finden auf die Handelsgewerbe, Verkehrsgewerbe, Tourismusgewerbe, ferner auf Gewerbe, die überwiegend an die Einzelperson angepaßte Waren erzeugen, die persönliche oder überwiegend an die Einzelbedürfnisse angepaßte Dienstleistungen erbringen und schließlich auf Gewerbe, die Waren im Wege der Vergabe der Arbeiten an Unternehmer oder unselbständige Heimarbeiter herstellen, jedenfalls keine Anwendung.“
* **§ 17 GewO** (`NOR40124684`):
  * § 17 Abs 1: „Wer bei der Anmeldung eines Gewerbes oder bei der Bestellung als Geschäftsführer (§ 39), Pächter (§ 40 in der Fassung vor dem In-Kraft-Treten der Novelle BGBl. I Nr. 111/2002) oder Filialgeschäftsführer (§ 47) die Befähigung nachgewiesen hat oder keinen Befähigungsnachweis zu erbringen hatte, darf auch ohne Nachweis der Befähigung ein gleiches Gewerbe persönlich ausüben oder als Geschäftsführer oder Filialgeschäftsführer in einem gleichen Gewerbe tätig sein, auch wenn die Bestimmungen über den Befähigungsnachweis geändert worden sind, falls nicht ausdrücklich anderes bestimmt worden ist.“
  * § 17 Abs 2 Satz 1: „Bei jenen Gewerben, für die eine Vorschrift im Sinne des § 18 Abs. 4 gilt, ist die Befähigung auch dann nachzuweisen, wenn die Befähigung bereits früher anläßlich eines gewerberechtlich relevanten Vorganges im Sinne des Abs. 1 nachgewiesen worden ist.“
  * § 17 Abs 2 Satz 2: „Das gilt nicht, wenn das betreffende Gewerbe innerhalb der letzten fünf Jahre mindestens drei Jahre als Gewerbeinhaber ausgeübt wurde oder wenn innerhalb der letzten fünf Jahre drei Jahre eine Tätigkeit im betreffenden Gewerbe als Geschäftsführer oder Filialgeschäftsführer erfolgte.“
* **§ 18 GewO** (`NOR40140940`):
  * § 18 Abs 1 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit hat für jedes reglementierte Gewerbe, hinsichtlich der im § 94 Z 14, 32, 33, 41 und 46 genannten Gewerbe und hinsichtlich des im § 94 Z 42 genannten Gewerbes, soweit es sich um die Tätigkeiten des Piercens und Tätowierens handelt, im Einvernehmen mit dem Bundesminister für soziale Sicherheit und Generationen, durch Verordnung festzulegen, durch welche Belege – für sich allein oder in entsprechender Verbindung untereinander – die Zugangsvoraussetzungen zum betreffenden Gewerbe, gegebenenfalls für dessen eingeschränkte Ausübung, im Hinblick auf die hiefür erforderliche fachliche Befähigung jedenfalls als erfüllt anzusehen sind.“
  * § 18 Abs 1 Satz 2: „Dabei hat der Bundesminister für Wirtschaft und Arbeit zu berücksichtigen, dass bei reglementierten Gewerben, bei denen der Qualifikation auf Grund der Richtlinie 92/51/EWG über eine zweite allgemeine Regelung zur Anerkennung beruflicher Befähigungsnachweise in Ergänzung der Richtlinie 89/48/EWG oder der Richtlinie 89/48/EWG über eine allgemeine Regelung zur Anerkennung der Hochschuldiplome Diplomniveau zukommt, dieses Diplomniveau gewahrt bleibt.“
  * § 18 Abs 2 Satz 1: „Als Belege im Sinne des Abs. 1 kommen in Betracht“
  * § 18 Abs 2 Z 1: „Zeugnis über die erfolgreich abgelegte Meisterprüfung bei den im § 94 als Handwerke bezeichneten reglementierten Gewerben oder über eine sonstige Befähigungsprüfung;“
  * § 18 Abs 2 Z 2: „Zeugnis über die erfolgreich abgelegte Unternehmerprüfung;“
  * § 18 Abs 2 Z 3: „Zeugnis über den Abschluss einer Studienrichtung an einer Universität;“
  * § 18 Abs 2 Z 4: „Zeugnis über den erfolgreichen Besuch eines Fachhochschul-Studienganges;“
  * § 18 Abs 2 Z 5: „Zeugnis über den erfolgreichen Besuch einer Schule;“
  * § 18 Abs 2 Z 6: „Zeugnis über den erfolgreichen Besuch eines Lehrganges;“
  * § 18 Abs 2 Z 7: „Zeugnis über die erfolgreich abgelegte Lehrabschlussprüfung;“
  * § 18 Abs 2 Z 8: „Zeugnis über eine fachliche Tätigkeit;“
  * § 18 Abs 2 Z 9: „Zeugnis über eine Tätigkeit in leitender Stellung;“
  * § 18 Abs 2 Z 10: „Zeugnis über eine Tätigkeit als Betriebsleiter;“
  * § 18 Abs 2 Z 11: „Nachweise über eine Tätigkeit als Selbstständiger.“
  * § 18 Abs 3 Satz 1: „Unter fachlicher Tätigkeit (Abs. 2 Z 8) ist eine Tätigkeit zu verstehen, die geeignet ist, die Erfahrungen und Kenntnisse zu vermitteln, die zur selbstständigen Ausübung des betreffenden Gewerbes erforderlich sind.“
  * § 18 Abs 3 Satz 2: „Unter Tätigkeit in leitender Stellung (Abs. 2 Z 9) ist eine Tätigkeit zu verstehen, die überwiegend mit fachspezifischen Aufgaben und mit der Verantwortung für mindestens eine Abteilung des Unternehmens verbunden ist.“
  * § 18 Abs 3 Satz 3: „Unter Tätigkeit als Betriebsleiter (Abs. 2 Z 10) ist eine Tätigkeit zu verstehen, die in einer der folgenden Funktionen ausgeübt wurde“
  * § 18 Abs 3 Z 1: „als Leiter des Unternehmens oder einer Zweigniederlassung oder“
  * § 18 Abs 3 Z 2: „als Stellvertreter des Unternehmers oder des Leiters des Unternehmens, wenn mit dieser Stellung eine Verantwortung verbunden ist, die der des vertretenen Unternehmers oder Leiters entspricht oder“
  * § 18 Abs 3 Z 3: „in leitender Stellung je nach der Eigenart des betreffenden Gewerbes mit kaufmännischen oder mit kaufmännischen und technischen Aufgaben und mit der Verantwortung für mindestens eine Abteilung des Unternehmens.“
  * § 18 Abs 4: „Wenn es Gründe der Abwehr von besonderen Gefahren für das Leben oder die Gesundheit von Menschen erfordern, hat der Bundesminister für Wirtschaft und Arbeit durch Verordnung festzulegen, dass Zeugnisse im Sinne des Abs. 2 für ein Gewerbe nicht mehr zu berücksichtigen sind, wenn der Inhaber des Zeugnisses seit der Prüfung, dem Abschluss der Ausbildung oder seit der fachlichen Tätigkeit, die durch das betreffende Zeugnis bescheinigt wird, zehn Jahre nicht mehr die den Gegenstand des betreffenden Gewerbes bildenden Tätigkeiten ausgeübt hat.“
  * § 18 Abs 5 Satz 1: „Bei Schulen, bei denen eine Abschlussprüfung vorgesehen ist, ist der erfolgreiche Besuch (Abschluss) durch das Abschlussprüfungszeugnis (Reifeprüfungszeugnis), bei Schulen, bei denen keine Abschlussprüfung vorgesehen ist, durch das Abschlusszeugnis (Jahreszeugnis) nachzuweisen.“
  * § 18 Abs 5 Satz 2: „Als Abschluss eines Studiums gilt der Abschluss eines Diplom-, Bachelor-, Master- oder Doktoratsstudiums.“
  * § 18 Abs 5 Satz 3: „Als Abschluss eines Fachhochschul-Studienganges gilt der Abschluss eines Fachhochschul-Bachelorstudienganges, eines Fachhochschul-Masterstudienganges oder eines Fachhochschul-Diplomstudienganges.“
  * § 18 Abs 7: „Der Befähigungsnachweis für das Gewerbe der Gärtner (§ 94 Z 24) kann auch durch das Zeugnis über die erfolgreich abgelegte Gärtnermeisterprüfung gemäß den Vorschriften über die land- und forstwirtschaftliche Berufsausbildung erbracht werden.“
* **§ 19 GewO** (`NOR40224716`):
  * § 19 Satz 1: „Kann der nach § 18 Abs. 1 vorgeschriebene Befähigungsnachweis nicht erbracht werden, so hat die Behörde unter Bedachtnahme auf Vorschriften gemäß § 18 Abs. 4 das Vorliegen der individuellen Befähigung festzustellen, wenn durch die beigebrachten Beweismittel die für die jeweilige Gewerbeausübung erforderlichen Kenntnisse, Fähigkeiten und Erfahrungen nachgewiesen werden.“
  * § 19 Satz 2: „Die Behörde hat das Vorliegen der individuellen Befähigung mit der Beschränkung auf Teiltätigkeiten des betreffenden Gewerbes auszusprechen, wenn die Befähigung nur in diesem Umfang vorliegt.“
  * § 19 Satz 3: „§ 373d Abs. 4 ist sinngemäß anzuwenden.“
* **§ 23 GewO** (`NOR40194270`):
  * § 23 Satz 1: „Personen, die eine Meister- oder Befähigungsprüfung absolviert haben oder über einen positiven Bescheid über eine Anerkennung gemäß § 373c oder eine Gleichhaltung gemäß § 373d verfügen, können hinsichtlich einer fachlich nahestehenden Meister- oder Befähigungsprüfung eine Zusatzprüfung ablegen.“
  * § 23 Satz 2: „In dieser sind die zur Erlangung einer fachlich nahestehenden Meister- oder Befähigungsprüfung charakteristischen Kenntnisse, Fertigkeiten und Kompetenz zu überprüfen.“
* **§ 30 GewO** (`NOR40032571`):
  * § 30 Abs 1: „Wurde der Befähigungsnachweis für ein Gewerbe, das zu einem verbundenen Gewerbe gehört, im vollen Umfang erbracht, so sind die Gewerbetreibenden, die zur Ausübung des betreffenden Gewerbes berechtigt sind, auch berechtigt, die Leistungen der anderen Gewerbe zu erbringen, aus denen sich das verbundene Gewerbe zusammensetzt.“
  * § 30 Abs 2: „Die Berechtigung zu fachübergreifenden Leistungen gemäß Abs. 1 steht dem Gewerbetreibenden auch dann zu, wenn die Behörde das Vorliegen der individuellen Befähigung (§ 19) ohne Beschränkung auf Teiltätigkeiten des betreffenden Gewerbes ausgesprochen hat oder wenn ihm eine Anerkennung gemäß § 373c erteilt wurde oder eine Gleichhaltung gemäß § 373d vorliegt.“
* **§ 31 GewO** (`NOR40032572`):
  * § 31 Abs 1 Satz 1: „Einfache Tätigkeiten von reglementierten Gewerben, deren fachgemäße Ausübung den sonst vorgeschriebenen Befähigungsnachweis nicht erfordern, sind den betreffenden Gewerben nicht vorbehalten.“
  * § 31 Abs 1 Satz 2: „Als einfache Tätigkeiten gelten jedenfalls nicht die für ein Gewerbe typischen Kerntätigkeiten, welche die für die Gewerbeausübung erforderlichen Kenntnisse, Fähigkeiten und Erfahrungen voraussetzen.“
  * § 31 Abs 2 Satz 1: „Teilgewerbe sind Tätigkeiten eines reglementierten Gewerbes, deren selbstständige Ausführung auch von Personen erwartet werden kann, die die Befähigung hiefür auf vereinfachte Art nachweisen.“
  * § 31 Abs 2 Satz 2: „Die Befähigung für ein Teilgewerbe ist bei der Anmeldung durch Belege der folgenden Art nachzuweisen:“
  * § 31 Abs 2 Z 1: „Zeugnis über die erfolgreich abgelegte Lehrabschlussprüfung,“
  * § 31 Abs 2 Z 2: „Zeugnis über eine fachliche Tätigkeit,“
  * § 31 Abs 2 Z 3: „Zeugnis über den erfolgreichen Besuch einer Schule,“
  * § 31 Abs 2 Z 4: „Zeugnis über den erfolgreichen Besuch eines Lehrganges.“
  * § 31 Abs 3: „Der Bundesminister für Wirtschaft und Arbeit hat unter Bedachtnahme auf die technologische Entwicklung, die standardisierten Verfahrensweisen und die arbeitsteilige Organisation im Bereich eines reglementierten Gewerbes durch Verordnung festzulegen, welche Tätigkeiten eines reglementierten Gewerbes Teilgewerbe sind und durch welche Belege im Sinne des Abs. 2 - allein oder in entsprechender Verbindung untereinander - die Befähigung für ein Teilgewerbe nachzuweisen ist.“
  * § 31 Abs 4: „Ob und inwieweit durch ein Zeugnis einer ausländischen Schule oder eines ausländischen Lehrganges die für die Ausübung eines Teilgewerbes erforderlichen fachlichen Fähigkeiten und Fertigkeiten erworben wurden, hat der Bundesminister für Wirtschaft und Arbeit im Einzelfall zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026, `--gericht Vwgh`): ‚GewO 1994 §7‘ 3 Treffer, ‚§19‘ 46 (10 gezeigt); VfGH ‚§18‘ 4 (nicht verwendet); zu § 6 keine Treffer, zu §§ 17, 30 und 31 Treffer (Abfragen des Reviews), keiner ändert ein Ergebnis; zu § 23 nicht abgefragt.

* **VwGH 2002/04/0085** (`ECLI:AT:VWGH:2005:2002040085.X01`), zu § 7 Abs 6: Die genannten Gewerbe dürfen als Industriebetrieb betrieben werden, nur die privilegierenden
  Rechtswirkungen entfallen: »Der (tatsächlichen) Ausübung der hier genannten Gewerbe in Form eines Industriebetriebes steht diese Bestimmung jedoch keineswegs hindernd entgegen.«
  `industrieWirkung` rechnet darum die Rechtswirkung, nicht die Betriebsform.
* **VwGH Ra 2024/04/0393** (`ECLI:AT:VWGH:2024:RA2024040393.L01`), zu § 19: Die sonstigen Nachweise ersetzen den nach § 18 Abs 1 vorgeschriebenen; die Befähigung ist belegt nur insofern,
  »als die vom Antragsteller absolvierte Ausbildung (Bildungsgang, bisherige Tätigkeit) das Ausbildungsziel in gleicher Weise verwirklicht wie jene in den erwähnten Vorschriften.«
  Der Maßstab steckt in den Wertungen von `individuelleBefaehigung`.

## Befunde

* **Industriebetrieb heißt: die Merkmale überwiegen, nicht alle (`ein_merkmal_genuegt`).** Bei Handel, Verkehr, Tourismus und Einzelanfertigung hat die Industrieform keine Vorteile.
* **In der Industrie entfällt der Nachweis, außer bei Baumeister, Arzneimitteln, Medizinprodukten, Steinmetz, Waffen und Holzbau (`industrie_ausnahmen`).**
* **Einmal nachgewiesene Befähigung gilt weiter, außer für die gefährlichen Gewerbe; davon ausgenommen ist, wer drei Jahre lang selbst geführt hat (`drei_Jahre_zaehlen_nicht_zusammen`).**
* **Kerntätigkeiten sind nie einfache Tätigkeiten (`kern_geht_vor`).**

## Annahmen

* § 17 Abs 2: Die beiden Ausnahmen werden getrennt gezählt; 18 Monate als Inhaber und 18 als Geschäftsführer erfüllen keine.
* § 7 Abs 1 und 2: Die Merkmale sind als Liste der vorhandenen Ziffern erfasst, das Überwiegen ist eine Wertung.

## Nicht modelliert

* Die Verordnungen (§§ 18 Abs 1, 4, 31 Abs 3): welche Belege für welches Gewerbe genügen.
* Die Belege des § 18 Abs 2 als Liste; die Zustimmungen und Verweise auf §§ 373c und 373d (Paket 10).
* @nicht-modelliert 10007517/p7/abs3: Auslegungsregel zum Gesamtbetrieb; die Merkmale der Eingabe sind die des Gesamtbetriebs.
* @nicht-modelliert 10007517/p18/abs1/satz1: Verordnungsermächtigung, welche Belege für welches reglementierte Gewerbe genügen.
* @nicht-modelliert 10007517/p18/abs1/satz2: Vorgabe an den Verordnungsgeber (Diplomniveau).
* @nicht-modelliert 10007517/p18/abs2/satz1: Aufzählung der Beleg-Arten ohne eigene Rechtsfolge (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z1: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z2: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z3: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z4: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z5: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z6: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z7: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z8: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z9: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z10: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs2/z11: Beleg-Art (Katalog).
* @nicht-modelliert 10007517/p18/abs4: Verordnungsermächtigung mit dem Inhalt der Regel; ohne Verordnung keine Folge (Wirkung bei § 17 Abs 2 gerechnet).
* @nicht-modelliert 10007517/p18/abs5/satz4: Vermerk der RIS-Redaktion über einen aufgehobenen Absatz, kein Normtext.
* @nicht-modelliert 10007517/p19/t1/satz3: sinngemäße Anwendung des § 373d Abs 4 (Paket 10).
* @nicht-modelliert 10007517/p23/t1/satz2: Inhalt der Zusatzprüfung, keine Voraussetzung.
* @nicht-modelliert 10007517/p31/abs2/satz1: Begriffsbestimmung des Teilgewerbes; welche Tätigkeiten dazu gehören, legt die Verordnung fest.
* @nicht-modelliert 10007517/p31/abs3: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p31/abs4: Zuständigkeit des Bundesministers, im Einzelfall zu bestimmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 17–19, 23, 30, 31 GewO, VwGH 2002/04/0085, Ra 2024/04/0393 | `ein_merkmal_genuegt`, `industrie_ausnahmen`, `drei_Jahre_zaehlen_nicht_zusammen`, `kern_geht_vor`

namespace AustrianLawLean.GewO.Befaehigung17

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Gewerbe (Einordnung)

/-- Beginn der gelesenen Fassung des § 6. -/
def fassung6 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 7. -/
def fassung7 : Datum := ⟨2012, 9, 14⟩
/-- Beginn der gelesenen Fassung des § 17. -/
def fassung17 : Datum := ⟨2011, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 18. -/
def fassung18 : Datum := ⟨2012, 9, 14⟩
/-- Beginn der gelesenen Fassung des § 19. -/
def fassung19 : Datum := ⟨2020, 7, 22⟩
/-- Beginn der gelesenen Fassung des § 23. -/
def fassung23 : Datum := ⟨2018, 1, 1⟩
/-- Beginn der gelesenen Fassung der §§ 30 und 31. -/
def fassung30 : Datum := ⟨2002, 8, 1⟩

/-! ## § 6: verbundene Gewerbe -/

/-- **§ 6:** Verbunden ist ein Gewerbe aus zwei oder mehr Gewerben, das § 94 ausdrücklich so bezeichnet.
    * @key 10007517/p6/t1 -/
def verbundenesGewerbe (tag : Datum) (zahlDerTeile : Nat) (inP94AlsVerbundenBezeichnet : Bool) : Option Bool :=
  seit fassung6 tag (decide (2 ≤ zahlDerTeile) && inP94AlsVerbundenBezeichnet)

/-! ## § 7: Industriebetrieb -/

/-- Die Merkmale des § 7 Abs 1. -/
inductive Merkmal7 where
  /-- Z 1: hoher Einsatz von Anlage- und Betriebskapital. -/
  | kapital
  /-- Z 2: andersartige Maschinen oder eine Vielzahl gleichen Zweckes. -/
  | maschinen
  /-- Z 3: Maschinen überwiegend in zusammenhängenden Betriebsstätten. -/
  | zusammenhang
  /-- Z 4: serienmäßige Erzeugung, typisierte Verrichtungen. -/
  | serie
  /-- Z 5: weitgehende Arbeitsteilung. -/
  | arbeitsteilung
  /-- Z 6: größere Zahl von Arbeitnehmern mit Teilverrichtungen oder automatisierte Betriebsweise. -/
  | arbeitnehmer
  /-- Z 7: technische und kaufmännische Führung getrennt. -/
  | fuehrung
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1 und 2:** Die Merkmale müssen nur vorliegen, soweit sie für den Arbeitsablauf bedeutsam sind, nicht alle, sie müssen aber gegenüber den für eine andere Betriebsform
    sprechenden überwiegen (Wertung). Ohne ein einziges Merkmal kann nichts überwiegen.
    * @key 10007517/p7/abs1/satz1
    * @key 10007517/p7/abs1/z1
    * @key 10007517/p7/abs1/z2
    * @key 10007517/p7/abs1/z3
    * @key 10007517/p7/abs1/z4
    * @key 10007517/p7/abs1/z5
    * @key 10007517/p7/abs1/z6
    * @key 10007517/p7/abs1/z7
    * @key 10007517/p7/abs2 -/
def industrieForm (tag : Datum) (vorhandeneMerkmale : List Merkmal7) (ueberwiegen : Wertung) : Option Wertung :=
  seit fassung7 tag (if vorhandeneMerkmale.isEmpty then .nein else ueberwiegen)

/-- **§ 7 Abs 4 Satz 2:** Tätigkeiten in Betriebsstätten, die nicht industriell betrieben werden, müssen mit dem industriellen Charakter des Gesamtbetriebs vereinbar sein.
    * @key 10007517/p7/abs4/satz1
    * @key 10007517/p7/abs4/satz2 -/
def betriebsstaetteZulaessig (tag : Datum) (betriebsstaetteIndustriell : Wertung) (mitGesamtbetriebVereinbar : Wertung) : Option Wertung :=
  seit fassung7 tag (Wertung.oder betriebsstaetteIndustriell mitGesamtbetriebVereinbar)

/-- Die Gewerbezweige, auf die die §§ 7 Abs 1 bis 5 jedenfalls keine Anwendung finden, und alle übrigen. -/
inductive Zweig7 where
  | handel
  | verkehr
  | tourismus
  /-- Überwiegend an die Einzelperson angepaßte Waren. -/
  | einzelanfertigung
  /-- Persönliche oder überwiegend an die Einzelbedürfnisse angepaßte Dienstleistungen. -/
  | persoenlicheDienstleistung
  /-- Waren über die Vergabe an Unternehmer oder Heimarbeiter. -/
  | verlag
  | andere
  deriving DecidableEq, Repr

/-- **§ 7 Abs 6:** Ob Abs 1 bis 5 überhaupt anwendbar sind.
    * @key 10007517/p7/abs6 -/
def paragraf7Anwendbar : Zweig7 → Bool
  | .andere => true
  | _ => false

/-- Ob die Vorteile der Industrieform eintreten. -/
def industrieWirkung (zweig : Zweig7) (industrie : Wertung) : Wertung :=
  if paragraf7Anwendbar zweig then industrie else .nein

/-- Die in § 7 Abs 5 aufgezählten Gewerbe. -/
inductive Industrieausnahme where
  | baumeister
  | arzneimittelUndGifte
  /-- Medizinprodukte, soweit die Tätigkeit nicht unter ein anderes reglementiertes Gewerbe fällt. -/
  | medizinprodukte (unterAnderemReglementiertem : Bool)
  | steinmetz
  | waffen
  | holzbau
  | keine
  deriving DecidableEq, Repr

/-- Ob das Gewerbe zu den Ausnahmen des § 7 Abs 5 zählt. -/
def istAusnahme : Industrieausnahme → Bool
  | .keine => false
  | .medizinprodukte unterAnderem => !unterAnderem
  | _ => true

/-- **§ 7 Abs 5:** Ist ein Befähigungsnachweis nötig? Für Gewerbe in Industrieform keiner, außer bei den aufgezählten; `none`, wenn die Einordnung keine Aussage zum Nachweis zulässt
    (`Gewerbe.befaehigungsnachweis`).
    * @key 10007517/p7/abs5 -/
def nachweisNoetig (tag : Datum) (e : Einordnung) (zweig : Zweig7) (industrie : Wertung) (ausnahme : Industrieausnahme) : Option (Option Wertung) :=
  seit fassung7 tag (match AustrianLawLean.GewO.Gewerbe.befaehigungsnachweis e with
    | none => none
    | some false => some .nein
    | some true => some (if istAusnahme ausnahme then .ja else Wertung.nicht (industrieWirkung zweig industrie)))

/-! ## § 17: Weitergeltung des Nachweises -/

/-- Wie die Befähigung früher gezeigt wurde. -/
inductive Vorgang17 where
  /-- Nachgewiesen bei Anmeldung oder Bestellung als Geschäftsführer, Pächter oder Filialgeschäftsführer. -/
  | nachgewiesen
  /-- Ein Nachweis war nicht zu erbringen. -/
  | keinerZuErbringen
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Eingaben zur Weitergeltung. -/
structure Weitergeltung17 where
  vorgang : Vorgang17
  /-- Es geht um ein gleiches Gewerbe. -/
  gleichesGewerbe : Bool
  /-- Die Weitergeltung ist ausdrücklich anders bestimmt. -/
  andersBestimmt : Bool
  /-- Für das Gewerbe gilt eine Vorschrift nach § 18 Abs 4. -/
  vorschriftNachP18Abs4 : Bool
  /-- Monate der Ausübung als Gewerbeinhaber in den letzten fünf Jahren. -/
  monateInhaber : Nat
  /-- Monate der Tätigkeit als Geschäftsführer oder Filialgeschäftsführer in den letzten fünf Jahren. -/
  monateGeschaeftsfuehrer : Nat
  deriving DecidableEq, Repr

/-- Ob die Befähigung neu nachzuweisen ist. -/
inductive Nachweis17 where
  | nichtNoetig
  | noetig
  /-- Die Sätze regeln den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Ausnahme von der Rückausnahme: drei Jahre in den letzten fünf als Inhaber oder als Geschäftsführer, nicht zusammengezählt. -/
def dreiInFuenf (w : Weitergeltung17) : Bool := decide (36 ≤ w.monateInhaber) || decide (36 ≤ w.monateGeschaeftsfuehrer)

/-- **§ 17 Abs 1 und 2:** Einmal nachgewiesene Befähigung (oder keine Pflicht dazu) gilt für gleiche Gewerbe weiter, außer es ist ausdrücklich anderes bestimmt. Bei Gewerben mit Vorschrift nach § 18 Abs 4
    ist sie erneut nachzuweisen, außer drei Jahre in den letzten fünf. Wer keinen Nachweis erbringen musste, ist von Abs 2 Satz 1 nicht erfasst (er nennt nur die früher nachgewiesene Befähigung).
    * @key 10007517/p17/abs1
    * @key 10007517/p17/abs2/satz1
    * @key 10007517/p17/abs2/satz2 -/
def weitergeltung17 (tag : Datum) (w : Weitergeltung17) : Option Nachweis17 :=
  seit fassung17 tag (
    if !w.gleichesGewerbe then .nichtGeregelt
    else match w.vorgang with
      | .keiner => .nichtGeregelt
      | v =>
        if w.andersBestimmt then .nichtGeregelt
        else if w.vorschriftNachP18Abs4 && !dreiInFuenf w then
          (if v = .nachgewiesen then .noetig else .nichtGeregelt)
        else .nichtNoetig)

/-! ## § 18 Abs 3, 5 und 7: Begriffe und Sonderbelege -/

/-- **§ 18 Abs 3 Satz 1:** Fachliche Tätigkeit ist eine, die geeignet ist, die für die selbständige Ausübung erforderlichen Erfahrungen und Kenntnisse zu vermitteln (Wertung).
    * @key 10007517/p18/abs3/satz1 -/
def fachlicheTaetigkeit (tag : Datum) (geeignetErfahrungenUndKenntnisseZuVermitteln : Wertung) : Option Wertung :=
  seit fassung18 tag geeignetErfahrungenUndKenntnisseZuVermitteln

/-- **§ 18 Abs 3 Satz 2:** Tätigkeit in leitender Stellung: überwiegend fachspezifische Aufgaben und Verantwortung für mindestens eine Abteilung.
    * @key 10007517/p18/abs3/satz2 -/
def leitendeStellung (tag : Datum) (ueberwiegendFachspezifisch : Wertung) (verantwortungFuerAbteilung : Bool) : Option Wertung :=
  seit fassung18 tag (Wertung.und ueberwiegendFachspezifisch (Wertung.ofBool verantwortungFuerAbteilung))

/-- Die Funktion, in der jemand als Betriebsleiter tätig war. -/
inductive Funktion18 where
  /-- Z 1: Leiter des Unternehmens oder einer Zweigniederlassung. -/
  | leiter
  /-- Z 2: Stellvertreter des Unternehmers oder Leiters mit entsprechender Verantwortung. -/
  | stellvertreter (entsprechendeVerantwortung : Wertung)
  /-- Z 3: in leitender Stellung mit kaufmännischen oder kaufmännischen und technischen Aufgaben. -/
  | leitendeAufgaben (passendeAufgaben : Wertung) (verantwortungFuerAbteilung : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 18 Abs 3 Z 1 bis 3:** Ob die Tätigkeit als Betriebsleiter zählt.
    * @key 10007517/p18/abs3/satz3
    * @key 10007517/p18/abs3/z1
    * @key 10007517/p18/abs3/z2
    * @key 10007517/p18/abs3/z3 -/
def betriebsleiter (tag : Datum) (f : Funktion18) : Option Wertung :=
  seit fassung18 tag (match f with
    | .leiter => .ja
    | .stellvertreter v => v
    | .leitendeAufgaben a abt => Wertung.und a (Wertung.ofBool abt)
    | .andere => .nein)

/-- Die Zeugnisart für den Schulbesuch. -/
inductive Schulzeugnis18 where
  | abschlussOderReifepruefungszeugnis
  | abschlussJahreszeugnis
  deriving DecidableEq, Repr

/-- **§ 18 Abs 5 Satz 1:** Mit Abschlussprüfung deren Zeugnis, sonst das Abschlusszeugnis.
    * @key 10007517/p18/abs5/satz1 -/
def schulNachweis (tag : Datum) (schuleSiehtAbschlusspruefungVor : Bool) : Option Schulzeugnis18 :=
  seit fassung18 tag (if schuleSiehtAbschlusspruefungVor then .abschlussOderReifepruefungszeugnis else .abschlussJahreszeugnis)

/-- Die Stufe eines Studienabschlusses. -/
inductive Abschlussstufe18 where
  | diplom
  | bachelor
  | master
  | doktorat
  /-- Etwa ein Universitätslehrgang ohne akademischen Studienabschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ob ein Abschluss als Abschluss des Studiums oder Fachhochschul-Studienganges gilt. -/
inductive Abschluss18 where
  | gilt
  /-- Der Satz zählt diese Abschlüsse nicht auf. -/
  | ausDiesemSatzNicht
  deriving DecidableEq, Repr

/-- **§ 18 Abs 5 Satz 2 und 3:** Als Abschluss eines Studiums gelten Diplom, Bachelor, Master und Doktorat; bei Fachhochschul-Studiengängen Bachelor, Master und Diplom.
    * @key 10007517/p18/abs5/satz2
    * @key 10007517/p18/abs5/satz3 -/
def studienabschluss (tag : Datum) (fachhochschule : Bool) (stufe : Abschlussstufe18) : Option Abschluss18 :=
  seit fassung18 tag (match stufe with
    | .anderer => .ausDiesemSatzNicht
    | .doktorat => if fachhochschule then .ausDiesemSatzNicht else .gilt
    | _ => .gilt)

/-- Ergebnis zu § 18 Abs 7. -/
inductive Gaertner18 where
  | genuegt
  /-- Der Satz spricht nur vom Gärtnermeisterzeugnis für das Gewerbe der Gärtner. -/
  | ausDiesemSatzNicht
  deriving DecidableEq, Repr

/-- **§ 18 Abs 7:** Für das Gewerbe der Gärtner (§ 94 Z 24) reicht auch das Zeugnis der Gärtnermeisterprüfung nach der land- und forstwirtschaftlichen Berufsausbildung.
    * @key 10007517/p18/abs7 -/
def gaertnermeisterGenuegt (tag : Datum) (gewerbeZiffer : Nat) (zeugnisGaertnermeister : Bool) : Option Gaertner18 :=
  seit fassung18 tag (if decide (gewerbeZiffer = 24) && zeugnisGaertnermeister then .genuegt else .ausDiesemSatzNicht)

/-! ## § 19: individuelle Befähigung -/

/-- Ergebnis der Feststellung. -/
inductive Individuell19 where
  /-- Die Befähigung ist ohne Beschränkung festzustellen. -/
  | ganz
  /-- Nur für Teiltätigkeiten. -/
  | teiltaetigkeiten
  /-- Sie ist nicht nachgewiesen. -/
  | nichtNachgewiesen
  | offen
  /-- § 19 greift nur, wenn der Nachweis nach § 18 Abs 1 nicht erbracht werden kann. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 19 Sätze 1 und 2:** Kann der vorgeschriebene Nachweis nicht erbracht werden, hat die Behörde die individuelle Befähigung festzustellen, wenn die Beweismittel die erforderlichen Kenntnisse,
    Fähigkeiten und Erfahrungen nachweisen; nur für Teiltätigkeiten, wenn die Befähigung nur so weit reicht. Die Vorschriften nach § 18 Abs 4 sind in die Wertung einzubeziehen.
    * @key 10007517/p19/t1/satz1
    * @key 10007517/p19/t1/satz2 -/
def individuelleBefaehigung (tag : Datum) (nachweisNachP18Erbringbar : Bool) (ganzNachgewiesen teilNachgewiesen : Wertung) : Option Individuell19 :=
  seit fassung19 tag (
    if nachweisNachP18Erbringbar then .nichtErfasst
    else match ganzNachgewiesen with
      | .ja => .ganz
      | g => match teilNachgewiesen with
        | .ja => if g = .nein then .teiltaetigkeiten else .offen
        | .nein => if g = .nein then .nichtNachgewiesen else .offen
        | .offen => .offen)

/-! ## § 23: Zusatzprüfungen -/

/-- Womit jemand in die Zusatzprüfung kommt. -/
inductive Vorbildung23 where
  | meisterOderBefaehigungspruefung
  | anerkennung373c
  | gleichhaltung373d
  | keine
  deriving DecidableEq, Repr

/-- **§ 23 Satz 1:** Mit Prüfung, Anerkennung oder Gleichhaltung kann man für eine fachlich nahestehende Meister- oder Befähigungsprüfung eine Zusatzprüfung ablegen. Ohne eines davon regelt der Satz nichts.
    * @key 10007517/p23/t1/satz1 -/
def zusatzpruefungOffen (tag : Datum) (v : Vorbildung23) (fachlichNahestehend : Wertung) : Option Wertung :=
  seit fassung23 tag (match v with
    | .keine => .offen
    | _ => fachlichNahestehend)

/-! ## § 30: fachübergreifende Leistungen -/

/-- Wie die Befähigung für ein Gewerbe eines verbundenen Gewerbes erbracht ist. -/
inductive Befaehigung30 where
  | vollerNachweis
  /-- Individuelle Befähigung (§ 19), ob auf Teiltätigkeiten beschränkt. -/
  | individuell (beschraenkt : Bool)
  | anerkennung373c
  | gleichhaltung373d
  | keine
  deriving DecidableEq, Repr

/-- Ob die Berechtigung besteht. -/
inductive Fach30 where
  | berechtigt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 30 Abs 1 und 2:** Wer für ein Gewerbe eines verbundenen Gewerbes die Befähigung im vollen Umfang hat und zur Ausübung berechtigt ist, darf auch die Leistungen der anderen Gewerbe des verbundenen erbringen.
    * @key 10007517/p30/abs1
    * @key 10007517/p30/abs2 -/
def fachuebergreifend (tag : Datum) (gehoertZuVerbundenem berechtigtZurAusuebung : Bool) (b : Befaehigung30) : Option Fach30 :=
  seit fassung30 tag (
    let voll := match b with
      | .vollerNachweis | .anerkennung373c | .gleichhaltung373d => true
      | .individuell beschraenkt => !beschraenkt
      | .keine => false
    if gehoertZuVerbundenem && berechtigtZurAusuebung && voll then .berechtigt else .nichtGeregelt)

/-! ## § 31: einfache Tätigkeiten und Teilgewerbe -/

/-- Ob eine Tätigkeit dem reglementierten Gewerbe vorbehalten bleibt. -/
inductive Einfach31 where
  | nichtVorbehalten
  /-- Keine einfache Tätigkeit. -/
  | nichtEinfach
  | offen
  deriving DecidableEq, Repr

/-- **§ 31 Abs 1:** Einfache Tätigkeiten, die den Befähigungsnachweis nicht erfordern, sind dem Gewerbe nicht vorbehalten; die typischen Kerntätigkeiten sind jedenfalls keine einfachen.
    * @key 10007517/p31/abs1/satz1
    * @key 10007517/p31/abs1/satz2 -/
def einfacheTaetigkeit (tag : Datum) (kerntaetigkeit erfordertDenNachweisNicht : Wertung) : Option Einfach31 :=
  seit fassung30 tag (match kerntaetigkeit with
    | .ja => .nichtEinfach
    | k => match erfordertDenNachweisNicht with
      | .nein => .nichtEinfach
      | .ja => if k = .nein then .nichtVorbehalten else .offen
      | .offen => .offen)

/-- Die Beleg-Arten für ein Teilgewerbe (§ 31 Abs 2) und die übrigen. -/
inductive Beleg31 where
  | lehrabschlusspruefung
  | fachlicheTaetigkeit
  | schule
  | lehrgang
  /-- Meister-, Unternehmer-, Studien- und sonstige Zeugnisse. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 31 Abs 2 Satz 2:** Ob der Beleg zu den bei der Anmeldung eines Teilgewerbes vorgesehenen Arten gehört (welche davon reichen, sagt die Verordnung).
    * @key 10007517/p31/abs2/satz2
    * @key 10007517/p31/abs2/z1
    * @key 10007517/p31/abs2/z2
    * @key 10007517/p31/abs2/z3
    * @key 10007517/p31/abs2/z4 -/
def teilgewerbeBelegArt (tag : Datum) (b : Beleg31) : Option Bool :=
  seit fassung30 tag (match b with
    | .anderer => false
    | _ => true)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 6:** Zwei Teile und die Bezeichnung in § 94. -/
theorem verbunden_beispiele :
    verbundenesGewerbe heute 2 true = some true ∧ verbundenesGewerbe heute 1 true = some false ∧
    verbundenesGewerbe heute 3 false = some false ∧ verbundenesGewerbe ⟨2002, 7, 31⟩ 2 true = none := by decide

/-- **§ 7 Abs 1 und 2:** Ein Merkmal genügt, wenn es überwiegt; ohne Merkmal nie; das Überwiegen bleibt eine Wertung. -/
theorem ein_merkmal_genuegt :
    industrieForm heute [.serie] .ja = some .ja ∧ industrieForm heute [.serie] .nein = some .nein ∧
    industrieForm heute [.serie] .offen = some .offen ∧ industrieForm heute [] .ja = some .nein ∧
    betriebsstaetteZulaessig heute .nein .nein = some .nein ∧ betriebsstaetteZulaessig heute .nein .ja = some .ja ∧
    betriebsstaetteZulaessig heute .ja .nein = some .ja ∧ betriebsstaetteZulaessig heute .nein .offen = some .offen := by decide

private def regl : Einordnung := .reglementiertesGewerbe 7

/-- **§ 7 Abs 5 und 6:** Industrie befreit vom Nachweis, außer bei den aufgezählten Gewerben und außer bei Handel, Verkehr, Tourismus und Einzelanfertigung; bei Medizinprodukten unter anderem
    reglementierten Gewerbe gehört der Fall nicht zur Ausnahme. -/
theorem industrie_ausnahmen :
    nachweisNoetig heute regl .andere .ja .keine = some (some .nein) ∧ nachweisNoetig heute regl .andere .nein .keine = some (some .ja) ∧
    nachweisNoetig heute regl .andere .offen .keine = some (some .offen) ∧ nachweisNoetig heute regl .andere .ja .baumeister = some (some .ja) ∧
    nachweisNoetig heute regl .andere .ja .holzbau = some (some .ja) ∧ nachweisNoetig heute regl .andere .ja (.medizinprodukte false) = some (some .ja) ∧
    nachweisNoetig heute regl .andere .ja (.medizinprodukte true) = some (some .nein) ∧ nachweisNoetig heute regl .handel .ja .keine = some (some .ja) ∧
    nachweisNoetig heute regl .tourismus .ja .keine = some (some .ja) ∧ nachweisNoetig heute .freiesGewerbe .andere .nein .keine = some (some .nein) ∧
    nachweisNoetig heute .nichtGewerbsmaessig .andere .ja .keine = some none := by decide

private def alt (p18 : Bool) (inhaber gf : Nat) : Weitergeltung17 := ⟨.nachgewiesen, true, false, p18, inhaber, gf⟩

/-- **§ 17:** Ohne Gefahrenvorschrift reicht der alte Nachweis; mit ihr braucht es drei Jahre in einer der beiden Rollen. -/
theorem drei_Jahre_zaehlen_nicht_zusammen :
    weitergeltung17 heute (alt false 0 0) = some .nichtNoetig ∧ weitergeltung17 heute (alt true 0 0) = some .noetig ∧
    weitergeltung17 heute (alt true 36 0) = some .nichtNoetig ∧ weitergeltung17 heute (alt true 35 0) = some .noetig ∧
    weitergeltung17 heute (alt true 0 36) = some .nichtNoetig ∧ weitergeltung17 heute (alt true 18 18) = some .noetig ∧
    weitergeltung17 heute { alt false 0 0 with vorgang := .keinerZuErbringen } = some .nichtNoetig ∧
    weitergeltung17 heute { alt true 0 0 with vorgang := .keinerZuErbringen } = some .nichtGeregelt ∧
    weitergeltung17 heute { alt false 0 0 with vorgang := .keiner } = some .nichtGeregelt ∧
    weitergeltung17 heute { alt false 0 0 with gleichesGewerbe := false } = some .nichtGeregelt ∧
    weitergeltung17 heute { alt false 0 0 with andersBestimmt := true } = some .nichtGeregelt := by decide

/-- **§ 18 Abs 3, 5 und 7.** -/
theorem begriffe_p18 :
    leitendeStellung heute .ja true = some .ja ∧ leitendeStellung heute .ja false = some .nein ∧ leitendeStellung heute .offen true = some .offen ∧
    betriebsleiter heute .leiter = some .ja ∧ betriebsleiter heute (.stellvertreter .offen) = some .offen ∧
    betriebsleiter heute (.leitendeAufgaben .ja false) = some .nein ∧ betriebsleiter heute (.leitendeAufgaben .ja true) = some .ja ∧
    betriebsleiter heute .andere = some .nein ∧
    schulNachweis heute true = some .abschlussOderReifepruefungszeugnis ∧ schulNachweis heute false = some .abschlussJahreszeugnis ∧
    gaertnermeisterGenuegt heute 24 true = some .genuegt ∧ gaertnermeisterGenuegt heute 24 false = some .ausDiesemSatzNicht ∧ gaertnermeisterGenuegt heute 26 true = some .ausDiesemSatzNicht ∧
    fachlicheTaetigkeit heute .ja = some .ja ∧ fachlicheTaetigkeit heute .offen = some .offen ∧ fachlicheTaetigkeit heute .nein = some .nein ∧
    studienabschluss heute false .diplom = some .gilt ∧ studienabschluss heute false .bachelor = some .gilt ∧ studienabschluss heute false .master = some .gilt ∧
    studienabschluss heute false .doktorat = some .gilt ∧ studienabschluss heute true .bachelor = some .gilt ∧ studienabschluss heute true .master = some .gilt ∧
    studienabschluss heute true .diplom = some .gilt ∧ studienabschluss heute true .doktorat = some .ausDiesemSatzNicht ∧
    studienabschluss heute false .anderer = some .ausDiesemSatzNicht := by decide

/-- **§ 19:** Ganz, nur Teile, nichts oder offen; wer den Nachweis erbringen kann, braucht § 19 nicht. -/
theorem individuell_beispiele :
    individuelleBefaehigung heute false .ja .nein = some .ganz ∧ individuelleBefaehigung heute false .nein .ja = some .teiltaetigkeiten ∧
    individuelleBefaehigung heute false .nein .nein = some .nichtNachgewiesen ∧ individuelleBefaehigung heute false .offen .ja = some .offen ∧
    individuelleBefaehigung heute false .nein .offen = some .offen ∧ individuelleBefaehigung heute false .offen .nein = some .offen ∧
    individuelleBefaehigung heute true .ja .ja = some .nichtErfasst := by decide

/-- **§ 23 und § 30.** -/
theorem zusatz_und_fachuebergreifend :
    zusatzpruefungOffen heute .anerkennung373c .ja = some .ja ∧ zusatzpruefungOffen heute .meisterOderBefaehigungspruefung .nein = some .nein ∧
    zusatzpruefungOffen heute .keine .ja = some .offen ∧
    fachuebergreifend heute true true .vollerNachweis = some .berechtigt ∧ fachuebergreifend heute true true (.individuell false) = some .berechtigt ∧
    fachuebergreifend heute true true (.individuell true) = some .nichtGeregelt ∧ fachuebergreifend heute true false .vollerNachweis = some .nichtGeregelt ∧
    fachuebergreifend heute false true .vollerNachweis = some .nichtGeregelt ∧ fachuebergreifend heute true true .keine = some .nichtGeregelt := by decide

/-- **§ 31 Abs 1:** Die Kerntätigkeit geht vor, auch wenn die fachgemäße Ausübung den Nachweis nicht erforderte. -/
theorem kern_geht_vor :
    einfacheTaetigkeit heute .ja .ja = some .nichtEinfach ∧ einfacheTaetigkeit heute .nein .ja = some .nichtVorbehalten ∧
    einfacheTaetigkeit heute .nein .nein = some .nichtEinfach ∧ einfacheTaetigkeit heute .offen .ja = some .offen ∧
    einfacheTaetigkeit heute .offen .nein = some .nichtEinfach ∧ einfacheTaetigkeit heute .nein .offen = some .offen ∧
    teilgewerbeBelegArt heute .lehrabschlusspruefung = some true ∧ teilgewerbeBelegArt heute .anderer = some false := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_befaehigung17 :
    (((verbundenesGewerbe ⟨2002, 7, 31⟩ 2 true).isNone && (verbundenesGewerbe ⟨2002, 8, 1⟩ 2 true).isSome) &&
    ((industrieForm ⟨2012, 9, 13⟩ [] .ja).isNone && (industrieForm ⟨2012, 9, 14⟩ [] .ja).isSome) &&
    ((betriebsstaetteZulaessig ⟨2012, 9, 13⟩ .ja .ja).isNone && (betriebsstaetteZulaessig ⟨2012, 9, 14⟩ .ja .ja).isSome) &&
    ((nachweisNoetig ⟨2012, 9, 13⟩ .freiesGewerbe .andere .ja .keine).isNone && (nachweisNoetig ⟨2012, 9, 14⟩ .freiesGewerbe .andere .ja .keine).isSome) &&
    ((weitergeltung17 ⟨2010, 12, 31⟩ ⟨.nachgewiesen, true, false, false, 0, 0⟩).isNone && (weitergeltung17 ⟨2011, 1, 1⟩ ⟨.nachgewiesen, true, false, false, 0, 0⟩).isSome) &&
    ((leitendeStellung ⟨2012, 9, 13⟩ .ja true).isNone && (leitendeStellung ⟨2012, 9, 14⟩ .ja true).isSome) &&
    ((betriebsleiter ⟨2012, 9, 13⟩ .leiter).isNone && (betriebsleiter ⟨2012, 9, 14⟩ .leiter).isSome) &&
    ((schulNachweis ⟨2012, 9, 13⟩ true).isNone && (schulNachweis ⟨2012, 9, 14⟩ true).isSome) &&
    ((gaertnermeisterGenuegt ⟨2012, 9, 13⟩ 24 true).isNone && (gaertnermeisterGenuegt ⟨2012, 9, 14⟩ 24 true).isSome) &&
    ((fachlicheTaetigkeit ⟨2012, 9, 13⟩ .ja).isNone && (fachlicheTaetigkeit ⟨2012, 9, 14⟩ .ja).isSome) &&
    ((studienabschluss ⟨2012, 9, 13⟩ false .bachelor).isNone && (studienabschluss ⟨2012, 9, 14⟩ false .bachelor).isSome) &&
    ((individuelleBefaehigung ⟨2020, 7, 21⟩ false .ja .ja).isNone && (individuelleBefaehigung ⟨2020, 7, 22⟩ false .ja .ja).isSome) &&
    ((zusatzpruefungOffen ⟨2017, 12, 31⟩ .keine .ja).isNone && (zusatzpruefungOffen ⟨2018, 1, 1⟩ .keine .ja).isSome) &&
    ((fachuebergreifend ⟨2002, 7, 31⟩ true true .keine).isNone && (fachuebergreifend ⟨2002, 8, 1⟩ true true .keine).isSome) &&
    ((einfacheTaetigkeit ⟨2002, 7, 31⟩ .ja .ja).isNone && (einfacheTaetigkeit ⟨2002, 8, 1⟩ .ja .ja).isSome) &&
    ((teilgewerbeBelegArt ⟨2002, 7, 31⟩ .anderer).isNone && (teilgewerbeBelegArt ⟨2002, 8, 1⟩ .anderer).isSome)) = true := by decide

/-- **§ 17 Abs 2 Satz 2:** 35 Monate als Geschäftsführer genügen nicht. -/
theorem fuenfunddreissig_monate_genuegen_nicht :
    weitergeltung17 ⟨2026, 12, 25⟩ ⟨.nachgewiesen, true, false, true, 0, 35⟩ = some .noetig := by decide

end AustrianLawLean.GewO.Befaehigung17
