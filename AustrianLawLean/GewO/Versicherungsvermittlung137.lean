import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130

/-!
# Gewerbeordnung: Versicherungsvermittlung, Begriff und Ausnahmen (§§ 137, 137a GewO 1994)

Wann jemand Versicherungen vermittelt, ob als Agent oder als Makler, und wann der kleine Verkauf zum Handy oder zur Reise ausgenommen ist.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 137 (`NOR40212625`) und § 137a (`NOR40212626`) seit 28. Jänner 2019. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 137 GewO 1994:**
  * § 137 Abs 1 Satz 1: „Versicherungsvermittlung sind“
  * § 137 Abs 1 Z 1: „die Beratung, das Vorschlagen oder Durchführen anderer Vorbereitungsarbeiten zum Abschließen von Versicherungsverträgen,“
  * § 137 Abs 1 Z 2: „das Abschließen von Versicherungsverträgen oder das Mitwirken bei deren Verwaltung und Erfüllung, insbesondere im Schadensfall,“
  * § 137 Abs 1 Z 3: „das Bereitstellen von Informationen über einen oder mehrere Versicherungsverträge aufgrund von Kriterien, die ein Kunde über eine Website oder andere Medien wählt, sowie die Erstellung einer Rangliste von Versicherungsprodukten, einschließlich eines Preis- und Produktvergleichs, oder ein Rabatt auf den Preis eines Versicherungsvertrags, wenn der Kunde einen Versicherungsvertrag direkt oder indirekt über eine Website oder ein anderes Medium abschließen kann, oder“
  * § 137 Abs 1 Z 4: „die in Z 1 bis 3 genannten Tätigkeiten in Bezug auf Rückversicherungsverträge.“
  * § 137 Abs 2 Satz 1: „Versicherungsvermittler ist jede natürliche oder juristische Person oder eingetragene Personengesellschaft, die die Tätigkeit der Versicherungsvermittlung gegen Vergütung aufnimmt oder ausübt.“
  * § 137 Abs 2 Satz 2: „Die Tätigkeit der Versicherungsvermittlung im Umfang einer Gewerbeberechtigung nach § 94 Z 75 oder Z 76, als Nebengewerbe oder als Nebentätigkeit (Abs. 3) darf entsprechend der tatsächlichen Beziehung zu Versicherungsunternehmen entweder in der Form … Versicherungsagent … oder in der Form … Versicherungsmakler und Berater in Versicherungsangelegenheiten … ausgeübt werden.“
  * § 137 Abs 2a Satz 1: „Eine bei Neuanmeldung bestehende oder neu angemeldete weitere Gewerbeberechtigung der jeweils anderen in Abs. 2 zweiter Satz genannten Form wird zu einer ruhenden Berechtigung.“
  * § 137 Abs 2a Satz 2: „§ 93 Abs. 2 ist sinngemäß mit der zusätzlichen Maßgabe anzuwenden, dass die Anzeige der Wiederaufnahme der Gewerbeausübung eines gemäß dem ersten Satz ruhenden Gewerbes nur unter der Voraussetzung zulässig und wirksam ist, dass betreffend die jeweils andere in Abs. 2 zweiter Satz genannte Form der Gewerbeberechtigung zum Zeitpunkt der Wiederaufnahmeanzeige entweder das Ruhen der Gewerbeausübung angezeigt worden oder die Endigung der Gewerbeberechtigung eingetreten ist.“
  * § 137 Abs 3 Satz 1: „Versicherungsvermittler in Nebentätigkeit … ist jede natürliche oder juristische Person, die kein Kreditinstitut und keine Wertpapierfirma im Sinne des Art. 4 Abs. 1 Z 1 und Z 2 der Verordnung (EU) Nr. 575/2013 über Aufsichtsanforderungen an Kreditinstitute und Wertpapierfirmen und zur Änderung der Verordnung (EU) Nr. 646/2012, ABl. Nr. L 176 vom 27.06.2013 S. 1, zuletzt berichtigt durch ABl. Nr. L 208 vom 02.08.2013 S. 68, und zuletzt geändert durch die Delegierte Verordnung (EU) 2015/62 zur Änderung der Verordnung (EU) Nr. 575/2013 des Europäischen Parlaments und des Rates im Hinblick auf die Verschuldungsquote, ABl. Nr. L 11 vom 17.01.2015 S. 37, ist und die die Versicherungsvermittlungstätigkeit als Nebentätigkeit gegen Vergütung aufnimmt oder ausübt, wenn sämtliche nachstehenden Bedingungen erfüllt sind:“
  * § 137 Abs 3 Z 1: „Der Gewerbetreibende betreibt die Versicherungsvermittlung nicht hauptberuflich bzw. als Hauptgeschäftszweck;“
  * § 137 Abs 3 Z 2: „der Gewerbetreibende vertreibt lediglich bestimmte Versicherungsprodukte, die eine Ergänzung zur Lieferung einer Ware bzw. zur Erbringung einer Dienstleistung darstellen und“
  * § 137 Abs 3 Z 3: „die betreffenden Versicherungsprodukte decken keine Lebensversicherungs- oder Haftpflichtrisiken ab, es sei denn, diese Abdeckung ergänzt die Ware oder die Dienstleistung, die der Vermittler hauptberuflich bzw. als Hauptgeschäftszweck anbietet.“
  * § 137 Abs 3 Schlussteil: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, gelten die Bestimmungen über Versicherungsvermittlung auch für Versicherungsvermittler in Nebentätigkeit.“
  * § 137 Abs 4: „Sonstige Ausübende selbstständiger, nicht gewerblicher Berufe dürfen ohne eine entsprechende Gewerbeberechtigung zu begründen, Tätigkeiten der Versicherungsvermittlung nicht vornehmen.“
  * § 137 Abs 5 Satz 1: „Weiters gelten für die Versicherungsvermittlung die folgenden Begriffsbestimmungen:“
  * § 137 Abs 5 Z 1: „Vergütung … ist alle Arten von Provisionen, Gebühren, Entgelten oder sonstigen Zahlungen, einschließlich wirtschaftlicher Vorteile jeglicher Art, oder finanzielle oder nichtfinanzielle Vorteile oder Anreize, die in Bezug auf Versicherungsvertriebstätigkeiten angeboten oder gewährt werden;“
  * § 137 Abs 5 Z 2 Satz 1: „Herkunftsmitgliedstaat … ist“
  * § 137 Abs 5 Z 2 lit a: „wenn der Vermittler eine natürliche Person ist: der Mitgliedstaat, in dem diese Person ihren Wohnsitz hat;“
  * § 137 Abs 5 Z 2 lit b: „wenn der Vermittler eine juristische Person ist: der Mitgliedstaat, in dem diese Person ihren satzungsmäßigen Sitz hat, oder, wenn sie gemäß dem für sie geltenden nationalen Recht keinen satzungsmäßigen Sitz hat, der Mitgliedstaat, in dem ihr Hauptverwaltungssitz liegt;“
  * § 137 Abs 5 Z 3: „Aufnahmemitgliedstaat … ist der Mitgliedstaat, in dem ein Versicherungs- oder Rückversicherungsvermittler eine ständige Präsenz oder Niederlassung hat oder Dienstleistungen erbringt und der nicht sein Herkunftsmitgliedstaat ist;“
  * § 137 Abs 5 Z 4: „Zweigniederlassung … ist eine Agentur oder Zweigniederlassung eines Vermittlers, die im Hoheitsgebiet eines Mitgliedstaats liegt, bei dem es sich nicht um den Herkunftsmitgliedstaat handelt;“
  * § 137 Abs 5 Z 5: „enge Verbindungen … sind enge Verbindungen im Sinne von Art. 13 Z 17 der Richtlinie 2009/138/EG betreffend die Aufnahme und Ausübung der Versicherungs- und der Rückversicherungstätigkeit (Solvabilität II), ABl. Nr. L 351 vom 17.12.2009 S. 1;“
  * § 137 Abs 5 Z 6: „Beratung … ist die Abgabe einer persönlichen Empfehlung an einen Kunden, entweder auf dessen Wunsch oder auf Initiative des Versicherungsvermittlers oder Versicherungsvermittlers in Nebentätigkeit hinsichtlich eines oder mehrerer Versicherungsverträge;“
  * § 137 Abs 5 Z 7: „Großrisiken … sind Großrisiken im Sinne von Art. 13 Z 27 der Richtlinie 2009/138/EG;“
  * § 137 Abs 5 Z 8 Satz 1: „Versicherungsanlageprodukt … ist ein Versicherungsprodukt, das einen Fälligkeitswert oder einen Rückkaufwert bietet, der vollständig oder teilweise direkt oder indirekt Marktschwankungen ausgesetzt ist, mit Ausnahme von“
  * § 137 Abs 5 Z 8 lit a: „in Anhang I der Richtlinie 2009/138/EG genannten Nichtlebensversicherungsprodukten (Versicherungszweige der Nichtlebensversicherung);“
  * § 137 Abs 5 Z 8 lit b: „Lebensversicherungsverträgen, deren vertragliche Leistungen nur im Todesfall oder bei Arbeitsunfähigkeit infolge von Körperverletzung, Krankheit oder Gebrechen zahlbar sind;“
  * § 137 Abs 5 Z 8 lit c: „Altersvorsorgeprodukten, die in einem Bundesgesetz als Produkte anerkannt sind, deren Zweck in erster Linie darin besteht, dem Anleger im Ruhestand ein Einkommen zu gewähren, und die dem Anleger einen Anspruch auf bestimmte Leistungen einräumen;“
  * § 137 Abs 5 Z 8 lit d: „amtlich anerkannten betrieblichen Altersversorgungssystemen, die in den Anwendungsbereich der Richtlinie 2003/41/EG über die Tätigkeiten und die Beaufsichtigung von Einrichtungen der betrieblichen Altersversorgung, ABl. Nr. L 235 vom 23.09.2003 S. 10 oder der Richtlinie 2009/138/EG fallen;“
  * § 137 Abs 5 Z 8 lit e: „individuellen Altersvorsorgeprodukten, für die nach nationalem Recht ein finanzieller Beitrag des Arbeitgebers vorgeschrieben ist und die bzw. deren Anbieter weder der Arbeitgeber noch der Beschäftigte selbst wählen kann;“
  * § 137 Abs 5 Z 9 Satz 1: „dauerhafter Datenträger … ist jedes Medium, das“
  * § 137 Abs 5 Z 9 lit a: „es einem Kunden ermöglicht, persönlich an diesen Kunden gerichtete Informationen so zu speichern, dass diese während eines für den Informationszweck angemessenen Zeitraums abgerufen werden können, und“
  * § 137 Abs 5 Z 9 lit b: „die unveränderte Wiedergabe der gespeicherten Daten ermöglicht.“
  * § 137 Abs 6 Satz 1: „Die Bestimmungen der Abs. 1 bis 4 und der §§ 137a bis 138 und die sonstigen Bestimmungen über Versicherungsvermittlung finden weiters keine Anwendung, wenn“
  * § 137 Abs 6 Z 1: „beiläufig Auskünfte erteilt werden, die im Zusammenhang mit einer anderen beruflichen Tätigkeit stehen, die nicht zum Ziel hat, den Kunden beim Abschluss oder der Handhabung eines Versicherungsvertrages zu unterstützen,“
  * § 137 Abs 6 Z 2: „die berufsmäßige Verwaltung der Schadensfälle eines Versicherungsunternehmens oder die Schadensregulierung und Sachverständigenarbeit im Zusammenhang mit Schadensfällen erfolgt.“
* **§ 137a GewO 1994:**
  * § 137a Abs 1 Satz 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind die Bestimmungen über Versicherungsvermittlung auf Personen, die Vermittlungsdienste für Versicherungsverträge in Nebentätigkeit anbieten, nicht anzuwenden, wenn sämtliche nachstehenden Bedingungen erfüllt sind:“
  * § 137a Abs 1 Z 1 Satz 1: „Die Versicherung stellt eine ergänzende Leistung zur Lieferung einer Ware bzw. zur Erbringung einer Dienstleistung durch einen beliebigen Anbieter dar, und mit der Versicherung wird Folgendes abgedeckt:“
  * § 137a Abs 1 Z 1 lit a: „Das Risiko eines Defekts, eines Verlusts oder einer Beschädigung der Ware oder der Nichtinanspruchnahme der Dienstleistung, die von dem betreffenden Anbieter geliefert bzw. erbracht werden, oder“
  * § 137a Abs 1 Z 1 lit b: „Beschädigung oder Verlust von Gepäck und andere Risiken im Zusammenhang mit einer bei dem betreffenden Anbieter gebuchten Reise.“
  * § 137a Abs 1 Z 2: „Die Prämie für das Versicherungsprodukt übersteigt bei zeitanteiliger Berechnung auf Jahresbasis nicht 600 Euro.“
  * § 137a Abs 1 Z 3: „Die Prämie pro Person übersteigt abweichend von Z 2 nicht 200 Euro, wenn die Versicherung eine ergänzende Leistung zu einer der in Z 1 genannten Dienstleistungen darstellt und die Dauer dieser Dienstleistung nicht mehr als drei Monate beträgt.“
  * § 137a Abs 2 Satz 1: „Die Bestimmungen über Versicherungsvermittlung sind weiters nicht anzuwenden auf“
  * § 137a Abs 2 Z 1 Satz 1: „die beiläufige Erteilung von Auskünften im Zusammenhang mit einer anderen beruflichen Tätigkeit, sofern“
  * § 137a Abs 2 Z 1 lit a: „der Anbieter keine weiteren Schritte unternimmt, um den Kunden beim Abschluss oder der Durchführung eines Versicherungsvertrags zu unterstützen, oder“
  * § 137a Abs 2 Z 1 lit b: „die Tätigkeit nicht darauf abzielt, den Kunden beim Abschluss oder der Durchführung eines Rückversicherungsvertrags zu unterstützen;“
  * § 137a Abs 2 Z 2: „die berufsmäßige Verwaltung der Ansprüche eines Versicherungs- oder Rückversicherungsunternehmens, die Schadensregulierung und die Sachverständigenbegutachtung von Schäden;“
  * § 137a Abs 2 Z 3: „die reine Weitergabe von Daten und Informationen über potenzielle Versicherungsnehmer an Versicherungsvermittler, Rückversicherungsvermittler, Versicherungsunternehmen und Rückversicherungsunternehmen, wenn der Anbieter keine weiteren Schritte unternimmt, eine Unterstützung beim Abschluss eines Versicherungs- oder Rückversicherungsvertrags zu leisten;“
  * § 137a Abs 2 Z 4: „die reine Weitergabe von Informationen über Versicherungs- oder Rückversicherungsprodukte, einen Versicherungsvermittler, einen Rückversicherungsvermittler oder ein Versicherungsunternehmen oder ein Rückversicherungsunternehmen an potenzielle Versicherungsnehmer, wenn der Anbieter keine weiteren Schritte unternimmt, eine Unterstützung beim Abschluss eines Versicherungs- oder Rückversicherungsvertrags zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 137‘ 16 Treffer; Justiz zu § 137 und § 30 MaklerG nicht abgefragt.

* **VwGH Ro 2025/15/0017** (2. September 2026, § 137 Abs 2): ECLI:AT:VWGH:2026:RO2025150017.J04 »nur entweder in der Form des Versicherungsagenten (Versicherungsvertreters) oder in der Form "Versicherungsmakler und Berater in Versicherungsangelegenheiten" ausgeübt werden darf«.

## Spannungen

### § 137a Abs 2 Z 1: oder

**Art:** Unionsrecht

Die Ausnahme der Z 1 nennt zwei Buchstaben mit ‚oder‘; die Richtlinie (EU) 2016/97 (Art 2 Abs 2 lit a) verlangt sie dem Wortlaut nach gemeinsam. `nichtAnzuwenden` gibt ein Ergebnis nur, wenn beide Lesarten übereinstimmen.

## Befunde

* **Eine Handyversicherung beim Elektrohändler ist ausgenommen, wenn die Prämie höchstens 600 Euro im Jahr beträgt (`handy_und_reise`).** Dann braucht er dafür keine Berechtigung zur Versicherungsvermittlung.
* **Bei Reisen bis drei Monate gilt stattdessen: höchstens 200 Euro je Person.** Die 600-Euro-Grenze zählt dann nicht.
* **Versicherungsagent und Versicherungsmakler zugleich geht nicht: die andere Berechtigung ruht (`formen_und_berufe`).** Ein Agent steht einem Versicherer nahe, ein Makler dem Kunden.

## Annahmen

* Bei Z 3 (Vergleichsportale) ist die Bedingung ‚wenn der Kunde abschließen kann‘ für die ganze Ziffer gelesen.
* Die Drei-Monats-Grenze ist am Monatstag selbst `offen`.

## Nicht modelliert

* @nicht-modelliert 10007517/p137/abs5/z7: Großrisiken, Verweis in das Versicherungsaufsichtsrecht.
* @nicht-modelliert 10007517/p137/abs5/z5: enge Verbindungen, Verweis in das Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 137 und 137a GewO | `handy_und_reise`, `begriff_vermittlung`, `formen_und_berufe`, `nebentaetigkeit_bedingungen`, `definitionen_137`, `praemienraender`

namespace AustrianLawLean.GewO.Versicherungsvermittlung137

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)

/-- Beginn der gelesenen Fassung der §§ 137 und 137a. -/
def fassung137 : Datum := ⟨2019, 1, 28⟩

/-! ## § 137 Abs 6 und § 137a: was gar nicht darunter fällt -/

/-- Wer handelt und was er tut, soweit es die Ausnahmen betrifft. -/
inductive Randtaetigkeit where
  /-- Beiläufige Auskünfte im Zusammenhang mit einem anderen Beruf. -/
  | beilaeufigeAuskunft (keineWeiterenSchritte keinZielRueckversicherung : Bool) (zielUnterstuetzungBeimVertrag : Bool)
  /-- Berufsmäßige Verwaltung der Schadensfälle oder Ansprüche eines Versicherungsunternehmens, Schadensregulierung, Sachverständige. -/
  | schadensbearbeitung
  /-- Reine Weitergabe von Daten potenzieller Kunden an Vermittler oder Versicherer. -/
  | datenweitergabe (keineWeiterenSchritte : Bool)
  /-- Reine Weitergabe von Informationen über Produkte, Vermittler oder Versicherer an Kunden. -/
  | informationsweitergabe (keineWeiterenSchritte : Bool)
  | keine
  deriving DecidableEq, Repr

/-- **§ 137 Abs 6 und § 137a Abs 2:** Ist die Versicherungsvermittlung hier nicht anzuwenden (`ja`)? Bei der beiläufigen Auskunft gibt es zwei Lesarten: § 137 Abs 6 Z 1 verlangt, dass
    sie nicht dazu dient, beim Vertrag zu helfen; § 137a Abs 2 Z 1 nennt ‚lit a oder lit b‘ (keine weiteren Schritte, oder kein Ziel der Rückversicherungsunterstützung). Ist das Ziel die
    Hilfe beim Versicherungsvertrag, greift § 137 Abs 6 Z 1 nicht; ob § 137a Abs 2 dann greift, hängt an der Lesart (‚oder‘ gegen kumulativ wie in der Richtlinie): einig: ja oder nein,
    sonst `offen`.
    * @key 10007517/p137/abs6/satz1
    * @key 10007517/p137/abs6/z1
    * @key 10007517/p137/abs6/z2
    * @key 10007517/p137a/abs2/satz1
    * @key 10007517/p137a/abs2/z1/satz1
    * @key 10007517/p137a/abs2/z1/lita
    * @key 10007517/p137a/abs2/z1/litb
    * @key 10007517/p137a/abs2/z2
    * @key 10007517/p137a/abs2/z3
    * @key 10007517/p137a/abs2/z4 -/
def nichtAnzuwenden (tag : Datum) (r : Randtaetigkeit) : Option Wertung :=
  seit fassung137 tag (
    match r with
    | .beilaeufigeAuskunft keineSchritte keinZielRueck zielHilfe =>
      if !zielHilfe then .ja
      else
        let oder := keineSchritte || keinZielRueck
        let und := keineSchritte && keinZielRueck
        if oder == und then .ofBool oder else .offen
    | .schadensbearbeitung => .ja
    | .datenweitergabe w => .ofBool w
    | .informationsweitergabe w => .ofBool w
    | .keine => .nein)

/-- **§ 137a Abs 1 Z 1:** Was die Versicherung deckt. -/
inductive Ergaenzung137a where
  /-- Lit a: Defekt, Verlust, Beschädigung der Ware oder Nichtinanspruchnahme der Dienstleistung des Anbieters. -/
  | wareOderDienstleistung
  /-- Lit b: Gepäck und andere Risiken einer bei dem Anbieter gebuchten Reise. -/
  | reise
  | anderes
  deriving DecidableEq, Repr

/-- Die Zahlen zu § 137a Abs 1. Beträge in Cent. -/
structure Kleinvermittlung where
  /-- Ergänzt die Versicherung die Lieferung einer Ware oder eine Dienstleistung eines beliebigen Anbieters? -/
  ergaenzendeLeistung : Bool
  deckung : Ergaenzung137a
  /-- Z 3: Ist die ergänzte Leistung eine Dienstleistung (nicht eine Ware)? -/
  ergaenztEineDienstleistung : Bool
  /-- Beginn und Ende der Dienstleistung. -/
  dienstleistungVon : Datum
  dienstleistungBis : Datum
  praemieCent : Nat
  /-- Laufzeit in Monaten, auf die sich die Prämie bezieht. -/
  praemienMonate : Nat
  praemieJePersonCent : Nat
  deriving DecidableEq, Repr

/-- **§ 137a Abs 1 Z 3:** Dauert die Dienstleistung nicht mehr als drei Monate? Der letzte Tag des dritten Monats ist der Vortag des Monatstags; am Monatstag selbst offen. -/
def hoechstensDreiMonate (von bis : Datum) : Wertung :=
  if Datum.lt bis (von.plusMonate 3) then .ja else if bis = von.plusMonate 3 then .offen else .nein

/-- **§ 137a Abs 1 Z 2:** Die zeitanteilig auf ein Jahr gerechnete Prämie ist nicht höher als 600 Euro. Ohne Laufzeit nicht berechenbar (`offen`). -/
def jahrespraemieBis600 (k : Kleinvermittlung) : Wertung :=
  if k.praemienMonate = 0 then .offen else .ofBool (decide (k.praemieCent * 12 ≤ 60000 * k.praemienMonate))

/-- **§ 137a Abs 1:** Gilt das Versicherungsvermittlungsrecht für diese Nebentätigkeit nicht (`ja`)? Die Versicherung muss die Ware oder Dienstleistung ergänzen und deren Defekt,
    Verlust oder Beschädigung oder ein Reiserisiko decken; die Prämie darf 600 Euro im Jahr nicht übersteigen, ‚abweichend‘ davon bei einer Dienstleistung bis drei Monate höchstens 200
    Euro je Person (Z 3 ersetzt Z 2, statt dazuzukommen).
    * @key 10007517/p137a/abs1/satz1
    * @key 10007517/p137a/abs1/z1/satz1
    * @key 10007517/p137a/abs1/z1/lita
    * @key 10007517/p137a/abs1/z1/litb
    * @key 10007517/p137a/abs1/z2
    * @key 10007517/p137a/abs1/z3 -/
def kleinvermittlungAusgenommen (tag : Datum) (k : Kleinvermittlung) : Option Wertung :=
  seit fassung137 tag (
    if !k.ergaenzendeLeistung || decide (k.deckung = .anderes) then .nein
    else
      let z3 : Wertung := .ofBool (decide (k.praemieJePersonCent ≤ 20000))
      let z2 := jahrespraemieBis600 k
      if !k.ergaenztEineDienstleistung then z2
      else match hoechstensDreiMonate k.dienstleistungVon k.dienstleistungBis with
        | .ja => z3
        | .nein => z2
        | .offen => if z2 = z3 then z2 else .offen)

/-! ## § 137 Abs 1 bis 5 -/

/-- Die Tätigkeit nach § 137 Abs 1. -/
inductive Vermittlungstaetigkeit where
  /-- Z 1: Beraten, Vorschlagen oder sonstige Vorbereitung des Abschlusses. -/
  | beratungVorbereitung
  /-- Z 2: Abschließen oder Mitwirken an Verwaltung und Erfüllung. -/
  | abschlussVerwaltung
  /-- Z 3: Informationen nach Kundenkriterien über Website oder Medien, Rangliste, Preisvergleich, Rabatt. -/
  | vergleichsportal (abschlussUeberDasMediumMoeglich : Bool)
  /-- Z 4: dasselbe für Rückversicherungsverträge. -/
  | rueckversicherung
  | andere
  deriving DecidableEq, Repr

/-- **§ 137 Abs 1 Z 1 bis 4:** Ist die Tätigkeit ihrer Art nach Versicherungsvermittlung? Bei Vergleichsportalen ist die Bedingung ‚wenn der Kunde … abschließen kann‘ gelesen für die
    ganze Z 3; ohne Abschlussmöglichkeit ist offen, ob die Information allein genügt.
    * @key 10007517/p137/abs1/satz1
    * @key 10007517/p137/abs1/z1
    * @key 10007517/p137/abs1/z2
    * @key 10007517/p137/abs1/z3
    * @key 10007517/p137/abs1/z4 -/
def vermittlungsArt (tag : Datum) (t : Vermittlungstaetigkeit) : Option Wertung :=
  seit fassung137 tag (
    match t with
    | .beratungVorbereitung | .abschlussVerwaltung | .rueckversicherung => .ja
    | .vergleichsportal m => if m then .ja else .offen
    | .andere => .offen)

/-- Die Lage einer Vermittlung. -/
structure Vermittlungsfall where
  taetigkeit : Vermittlungstaetigkeit
  randtaetigkeit : Randtaetigkeit
  /-- § 137a Abs 1, `none`: keine Nebentätigkeit mit ergänzender Versicherung. -/
  kleinvermittlung : Option Kleinvermittlung
  deriving DecidableEq, Repr

/-- **§§ 137 Abs 1 und 6, 137a:** Gilt das Recht der Versicherungsvermittlung? Jede Ausnahme wird zuerst angewandt, vorher eine offene Lesart.
    * @key 10007517/p137/abs1/satz1 -/
def istVersicherungsvermittlung (tag : Datum) (f : Vermittlungsfall) : Option Wertung := do
  let a ← nichtAnzuwenden tag f.randtaetigkeit
  let k ← match f.kleinvermittlung with | some k => kleinvermittlungAusgenommen tag k | none => some .nein
  let v ← vermittlungsArt tag f.taetigkeit
  some (Wertung.und v (Wertung.und (Wertung.nicht a) (Wertung.nicht k)))

/-- **§ 137 Abs 2 Satz 1 und Abs 5 Z 1:** Versicherungsvermittler ist, wer die Vermittlung gegen Vergütung aufnimmt oder ausübt. Vergütung ist jede Provision, Gebühr, Zahlung oder jeder
    finanzielle oder nichtfinanzielle Vorteil.
    * @key 10007517/p137/abs2/satz1
    * @key 10007517/p137/abs5/satz1
    * @key 10007517/p137/abs5/z1 -/
def istVersicherungsvermittler (tag : Datum) (vermittlung : Wertung) (entgeltOderVorteil : Bool) : Option Wertung :=
  seit fassung137 tag (Wertung.und vermittlung (.ofBool entgeltOderVorteil))

/-- In welcher Beziehung jemand zu Versicherungsunternehmen steht. -/
inductive Beziehung where
  | agentenverhaeltnis
  | maklerUndBerater
  deriving DecidableEq, Repr

/-- Die Form, in der das Gewerbe ausgeübt wird. -/
inductive Vermittlerform where
  | agent
  | maklerUndBeraterInVersicherungsangelegenheiten
  deriving DecidableEq, Repr

/-- **§ 137 Abs 2 Satz 2:** Die Form richtet sich nach der tatsächlichen Beziehung zu den Versicherern: entweder Agent oder Makler und Berater.
    * @key 10007517/p137/abs2/satz2 -/
def form (tag : Datum) (b : Beziehung) : Option Vermittlerform :=
  seit fassung137 tag (match b with | .agentenverhaeltnis => .agent | .maklerUndBerater => .maklerUndBeraterInVersicherungsangelegenheiten)

/-- **§ 137 Abs 2a Satz 1:** Wird bei Neuanmeldung eine Berechtigung der anderen Form geführt oder neu angemeldet, ruht die weitere.
    * @key 10007517/p137/abs2a/satz1 -/
def andereFormRuht (tag : Datum) (neuAngemeldet : Vermittlerform) (andereBerechtigung : Option Vermittlerform) : Option Bool :=
  seit fassung137 tag (match andereBerechtigung with | some a => decide (a ≠ neuAngemeldet) | none => false)

/-- **§ 137 Abs 2a Satz 2:** Die Wiederaufnahme einer ruhenden Form ist nur wirksam, wenn für die andere Form das Ruhen angezeigt oder ihre Berechtigung geendet hat. `nein` ist
    ausgeschlossen; `offen`: die übrigen Voraussetzungen des § 93 Abs 2 (Paket 4) bleiben.
    * @key 10007517/p137/abs2a/satz2 -/
def wiederaufnahmeWirksam (tag : Datum) (andereRuhenAngezeigt andereGeendet : Bool) : Option Wertung :=
  seit fassung137 tag (if andereRuhenAngezeigt || andereGeendet then .offen else .nein)

/-- Die Angaben zu einer Nebentätigkeit. -/
structure Nebentaetigkeit where
  kreditinstitutOderWertpapierfirma : Bool
  gegenVerguetung : Bool
  nichtHauptberuflich : Wertung
  /-- Nur bestimmte Produkte, die eine Ware oder Dienstleistung ergänzen. -/
  nurErgaenzendeProdukte : Wertung
  deckenLebenOderHaftpflicht : Bool
  /-- Die Deckung ergänzt Ware oder Dienstleistung des Hauptberufs. -/
  ergaenztHauptleistung : Wertung
  deriving DecidableEq, Repr

/-- **§ 137 Abs 3 und Schlussteil:** ‚Versicherungsvermittler in Nebentätigkeit‘: kein Kreditinstitut und keine Wertpapierfirma, gegen Vergütung und alle drei Bedingungen. Soweit nichts
    anderes bestimmt ist, gelten die Regeln der Vermittlung auch für ihn.
    * @key 10007517/p137/abs3/satz1
    * @key 10007517/p137/abs3/z1
    * @key 10007517/p137/abs3/z2
    * @key 10007517/p137/abs3/z3
    * @key 10007517/p137/abs3/s1 -/
def inNebentaetigkeit (tag : Datum) (n : Nebentaetigkeit) : Option Wertung :=
  seit fassung137 tag (
    let z3 : Wertung := if n.deckenLebenOderHaftpflicht then n.ergaenztHauptleistung else .ja
    Wertung.und (.ofBool (!n.kreditinstitutOderWertpapierfirma && n.gegenVerguetung))
      (Wertung.und n.nichtHauptberuflich (Wertung.und n.nurErgaenzendeProdukte z3)))

/-- **§ 137 Abs 4:** Sonstige Angehörige selbständiger, nicht gewerblicher Berufe dürfen ohne Gewerbeberechtigung nicht vermitteln.
    * @key 10007517/p137/abs4 -/
def nichtGewerblicheBerufe (tag : Datum) (andererFreierBeruf hatGewerbeberechtigung : Bool) : Option Erlaubnis :=
  seit fassung137 tag (if andererFreierBeruf && !hatGewerbeberechtigung then .verboten else .nichtGeregelt)

/-- Ein Staat des Unionsraums. Die Staaten sind durchnummeriert. -/
structure Vermittlersitz where
  natuerlichePerson : Bool
  wohnsitz : Nat
  satzungssitz : Option Nat
  hauptverwaltung : Nat
  deriving DecidableEq, Repr

/-- **§ 137 Abs 5 Z 2:** Herkunftsmitgliedstaat: bei Menschen der Wohnsitzstaat, bei juristischen Personen der satzungsmäßige Sitz, ohne einen solchen die Hauptverwaltung.
    * @key 10007517/p137/abs5/z2/satz1
    * @key 10007517/p137/abs5/z2/lita
    * @key 10007517/p137/abs5/z2/litb -/
def herkunftsstaat (tag : Datum) (s : Vermittlersitz) : Option Nat :=
  seit fassung137 tag (if s.natuerlichePerson then s.wohnsitz else s.satzungssitz.getD s.hauptverwaltung)

/-- **§ 137 Abs 5 Z 3:** Aufnahmemitgliedstaat: ein anderer Staat als der Herkunftsstaat, in dem der Vermittler niedergelassen ist oder Dienstleistungen erbringt.
    * @key 10007517/p137/abs5/z3 -/
def istAufnahmestaat (tag : Datum) (herkunft staat : Nat) (praesenzOderDienstleistung : Bool) : Option Bool :=
  seit fassung137 tag (praesenzOderDienstleistung && decide (staat ≠ herkunft))

/-- **§ 137 Abs 5 Z 4:** Zweigniederlassung: eine Agentur oder Niederlassung in einem anderen als dem Herkunftsstaat.
    * @key 10007517/p137/abs5/z4 -/
def istZweigniederlassung (tag : Datum) (herkunft staat : Nat) (agenturOderZweig : Bool) : Option Bool :=
  seit fassung137 tag (agenturOderZweig && decide (staat ≠ herkunft))

/-- **§ 137 Abs 5 Z 6:** Beratung: die Abgabe einer persönlichen Empfehlung an einen Kunden, auf dessen Wunsch oder auf Initiative des Vermittlers, hinsichtlich eines
    oder mehrerer Versicherungsverträge. Alle vier Merkmale müssen vorliegen.
    * @key 10007517/p137/abs5/z6 -/
def istBeratung (tag : Datum) (persoenlicheEmpfehlung anEinenKunden aufWunschDesKundenOderInitiativeDesVermittlers zuVersicherungsvertraegen : Bool) : Option Bool :=
  seit fassung137 tag (persoenlicheEmpfehlung && anEinenKunden && aufWunschDesKundenOderInitiativeDesVermittlers && zuVersicherungsvertraegen)

/-- Die Produkte, die kein Versicherungsanlageprodukt sind (lit a bis e). -/
inductive Anlageausnahme where
  | nichtleben
  | todesfallOderArbeitsunfaehigkeit
  | anerkannteAltersvorsorge
  | betrieblicheAltersversorgung
  | pflichtbeitragDesArbeitgebers
  | keine
  deriving DecidableEq, Repr

/-- **§ 137 Abs 5 Z 8:** Versicherungsanlageprodukt: Fälligkeits- oder Rückkaufswert, der ganz oder teilweise Marktschwankungen ausgesetzt ist, ohne die Ausnahmen lit a bis e. Die
    in lit d genannte Richtlinie 2003/41/EG ist durch die Richtlinie (EU) 2016/2341 ersetzt.
    * @key 10007517/p137/abs5/z8/satz1
    * @key 10007517/p137/abs5/z8/lita
    * @key 10007517/p137/abs5/z8/litb
    * @key 10007517/p137/abs5/z8/litc
    * @key 10007517/p137/abs5/z8/litd
    * @key 10007517/p137/abs5/z8/lite -/
def versicherungsanlageprodukt (tag : Datum) (faelligkeitsOderRueckkaufswert marktschwankungen : Bool) (a : Anlageausnahme) : Option Bool :=
  seit fassung137 tag (faelligkeitsOderRueckkaufswert && marktschwankungen && decide (a = .keine))

/-- **§ 137 Abs 5 Z 9:** Dauerhafter Datenträger: erlaubt das Speichern persönlich gerichteter Informationen für eine angemessene Zeit und die unveränderte Wiedergabe.
    * @key 10007517/p137/abs5/z9/satz1
    * @key 10007517/p137/abs5/z9/lita
    * @key 10007517/p137/abs5/z9/litb -/
def dauerhafterDatentraeger (tag : Datum) (speichernAngemessenLang : Wertung) (unveraenderteWiedergabe : Bool) : Option Wertung :=
  seit fassung137 tag (Wertung.und speichernAngemessenLang (.ofBool unveraenderteWiedergabe))

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

/-- Eine Handyversicherung beim Elektrohändler: 12 Euro im Monat. -/
def handy : Kleinvermittlung := ⟨true, .wareOderDienstleistung, false, ⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩, 1200, 1, 0⟩

/-- Eine Reiseversicherung zu einer zweiwöchigen Reise: 180 Euro je Person. -/
def reise : Kleinvermittlung := ⟨true, .reise, true, ⟨2027, 7, 1⟩, ⟨2027, 7, 14⟩, 18000, 1, 18000⟩

theorem handy_und_reise :
    kleinvermittlungAusgenommen tag0 handy = some .ja ∧
    kleinvermittlungAusgenommen tag0 { handy with praemieCent := 5000 } = some .ja ∧
    kleinvermittlungAusgenommen tag0 { handy with praemieCent := 5001 } = some .nein ∧
    kleinvermittlungAusgenommen tag0 { handy with ergaenzendeLeistung := false } = some .nein ∧
    kleinvermittlungAusgenommen tag0 { handy with deckung := .anderes } = some .nein ∧
    kleinvermittlungAusgenommen tag0 { handy with praemienMonate := 0 } = some .offen ∧
    kleinvermittlungAusgenommen tag0 reise = some .ja ∧
    kleinvermittlungAusgenommen tag0 { reise with praemieJePersonCent := 20000 } = some .ja ∧
    kleinvermittlungAusgenommen tag0 { reise with praemieJePersonCent := 20001 } = some .nein ∧
    kleinvermittlungAusgenommen tag0 { reise with dienstleistungBis := ⟨2027, 10, 2⟩ } = some .nein ∧
    hoechstensDreiMonate ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ = .ja ∧ hoechstensDreiMonate ⟨2027, 7, 1⟩ ⟨2027, 10, 1⟩ = .offen ∧
    hoechstensDreiMonate ⟨2027, 7, 1⟩ ⟨2027, 10, 2⟩ = .nein := by decide +kernel

/-- Versicherungsvergleich im Netz und die beiläufige Auskunft. -/
theorem begriff_vermittlung :
    istVersicherungsvermittlung tag0 ⟨.vergleichsportal true, .keine, none⟩ = some .ja ∧
    istVersicherungsvermittlung tag0 ⟨.vergleichsportal false, .keine, none⟩ = some .offen ∧
    istVersicherungsvermittlung tag0 ⟨.beratungVorbereitung, .beilaeufigeAuskunft true true false, none⟩ = some .nein ∧
    istVersicherungsvermittlung tag0 ⟨.beratungVorbereitung, .beilaeufigeAuskunft true true true, none⟩ = some .nein ∧
    istVersicherungsvermittlung tag0 ⟨.beratungVorbereitung, .beilaeufigeAuskunft false false true, none⟩ = some .ja ∧
    istVersicherungsvermittlung tag0 ⟨.beratungVorbereitung, .beilaeufigeAuskunft true false true, none⟩ = some .offen ∧
    istVersicherungsvermittlung tag0 ⟨.abschlussVerwaltung, .schadensbearbeitung, none⟩ = some .nein ∧
    istVersicherungsvermittlung tag0 ⟨.abschlussVerwaltung, .keine, some handy⟩ = some .nein ∧
    istVersicherungsvermittlung tag0 ⟨.rueckversicherung, .datenweitergabe true, none⟩ = some .nein ∧
    istVersicherungsvermittlung tag0 ⟨.rueckversicherung, .informationsweitergabe false, none⟩ = some .ja ∧
    istVersicherungsvermittlung tag0 ⟨.andere, .keine, none⟩ = some .offen ∧
    istVersicherungsvermittler tag0 .ja false = some .nein ∧ istVersicherungsvermittler tag0 .ja true = some .ja := by decide

theorem formen_und_berufe :
    form tag0 .agentenverhaeltnis = some .agent ∧ form tag0 .maklerUndBerater = some .maklerUndBeraterInVersicherungsangelegenheiten ∧
    andereFormRuht tag0 .agent (some .maklerUndBeraterInVersicherungsangelegenheiten) = some true ∧ andereFormRuht tag0 .agent (some .agent) = some false ∧
    andereFormRuht tag0 .agent none = some false ∧ wiederaufnahmeWirksam tag0 false false = some .nein ∧
    wiederaufnahmeWirksam tag0 true false = some .offen ∧ wiederaufnahmeWirksam tag0 false true = some .offen ∧
    nichtGewerblicheBerufe tag0 true false = some .verboten ∧ nichtGewerblicheBerufe tag0 true true = some .nichtGeregelt ∧
    nichtGewerblicheBerufe tag0 false false = some .nichtGeregelt := by decide

theorem nebentaetigkeit_bedingungen :
    inNebentaetigkeit tag0 ⟨false, true, .ja, .ja, false, .nein⟩ = some .ja ∧
    inNebentaetigkeit tag0 ⟨true, true, .ja, .ja, false, .ja⟩ = some .nein ∧
    inNebentaetigkeit tag0 ⟨false, false, .ja, .ja, false, .ja⟩ = some .nein ∧
    inNebentaetigkeit tag0 ⟨false, true, .nein, .ja, false, .ja⟩ = some .nein ∧
    inNebentaetigkeit tag0 ⟨false, true, .ja, .nein, false, .ja⟩ = some .nein ∧
    inNebentaetigkeit tag0 ⟨false, true, .ja, .ja, true, .nein⟩ = some .nein ∧
    inNebentaetigkeit tag0 ⟨false, true, .ja, .ja, true, .ja⟩ = some .ja ∧
    inNebentaetigkeit tag0 ⟨false, true, .offen, .ja, false, .ja⟩ = some .offen := by decide

theorem definitionen_137 :
    herkunftsstaat tag0 ⟨true, 1, some 2, 3⟩ = some 1 ∧ herkunftsstaat tag0 ⟨false, 1, some 2, 3⟩ = some 2 ∧
    herkunftsstaat tag0 ⟨false, 1, none, 3⟩ = some 3 ∧ istAufnahmestaat tag0 1 2 true = some true ∧ istAufnahmestaat tag0 1 1 true = some false ∧
    istAufnahmestaat tag0 1 2 false = some false ∧ istZweigniederlassung tag0 1 2 true = some true ∧ istZweigniederlassung tag0 1 1 true = some false ∧
    istZweigniederlassung tag0 1 2 false = some false ∧ istBeratung tag0 true true true true = some true ∧ istBeratung tag0 false true true true = some false ∧ istBeratung tag0 true false true true = some false ∧
    istBeratung tag0 true true false true = some false ∧ istBeratung tag0 true true true false = some false ∧
    versicherungsanlageprodukt tag0 true true .keine = some true ∧ versicherungsanlageprodukt tag0 true true .nichtleben = some false ∧
    versicherungsanlageprodukt tag0 false true .keine = some false ∧ versicherungsanlageprodukt tag0 true false .keine = some false ∧
    dauerhafterDatentraeger tag0 .ja true = some .ja ∧ dauerhafterDatentraeger tag0 .ja false = some .nein ∧
    dauerhafterDatentraeger tag0 .offen true = some .offen := by decide

theorem fassungsgrenzen_137 :
    form ⟨2019, 1, 27⟩ .agentenverhaeltnis = none ∧ (form ⟨2019, 1, 28⟩ .agentenverhaeltnis).isSome = true := by decide

/-- Jahresprämie bei mehrmonatiger Laufzeit; offene Drei-Monats-Grenze bei verschiedenen Antworten. -/
theorem praemienraender :
    kleinvermittlungAusgenommen tag0 { handy with praemieCent := 60000, praemienMonate := 12 } = some .ja ∧
    kleinvermittlungAusgenommen tag0 { handy with praemieCent := 60001, praemienMonate := 12 } = some .nein ∧
    kleinvermittlungAusgenommen tag0 { reise with dienstleistungBis := ⟨2027, 10, 1⟩ } = some .offen := by decide +kernel

end AustrianLawLean.GewO.Versicherungsvermittlung137
