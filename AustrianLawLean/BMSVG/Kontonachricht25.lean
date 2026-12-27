import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.AuszahlungFaellig15
import AustrianLawLean.BMSVG.KassenAuswahl9
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Konto, Kontonachricht, Abfuhr der Beiträge und Ergebniszuweisung (§§ 25, 27, 33 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 25 (`NOR40263087`), § 27 (`NOR40210213`), § 33 (`NOR40227696`).

Zitate:
* **§ 25 BMSVG:**
  * § 25 Abs 1 Satz 1: „Die BV-Kasse hat für jeden Anwartschaftsberechtigten ein Konto zu führen.“
  * § 25 Abs 1 Satz 2: „Dieses Konto muss alle wesentlichen Daten enthalten und dient der Berechnung des Abfertigungsanspruches.“
  * § 25 Abs 2 Satz 1: „Die Anwartschaftsberechtigten sind jährlich spätestens bis zum 31. Juli zum Stand 31. Dezember des vorangegangenen Geschäftsjahres über“
  * § 25 Abs 2 Z 1: „die zum letzten Bilanzstichtag erworbene Abfertigungsanwartschaft,“
  * § 25 Abs 2 Z 2: „die im Geschäftsjahr auf Grund der bis zum Bilanzstichtag bei der BV-Kasse eingelangten monatlichen Beitragsgrundlagenmeldungen für den Zeitraum 1. November des vorangegangenen Geschäftsjahres bis 31. Oktober des Geschäftsjahres verbuchten Beiträge sowie gegen welchen/welche Arbeitgeber/in Anspruch auf Zahlung dieser Beiträge bestanden hat,“
  * § 25 Abs 2 Z 3: „die von den Anwartschaftsberechtigten zu tragenden Barauslagen und Verwaltungskosten,“
  * § 25 Abs 2 Z 4: „die zugewiesenen Veranlagungsergebnisse,“
  * § 25 Abs 2 Z 5: „den Zinsertrag auf Basis der gewährten Zinsgarantie für das vorangegangene Geschäftsjahr sowie“
  * § 25 Abs 2 Z 6: „die insgesamt erworbene Abfertigungsanwartschaft“
  * § 25 Abs 2 Schlussteil Satz 1: „zu informieren.“
  * § 25 Abs 2 Schlussteil Satz 2: „Wesentliche Daten sind neben den Namen der Anwartschaftsberechtigten die für die Erfüllung der in den Z 1 bis 6 angeführten Verpflichtungen erforderlichen Daten.“
  * § 25 Abs 2 Schlussteil Satz 3: „Weiters hat die Information die Grundzüge der Veranlagungspolitik sowie die zum Abschlussstichtag gehaltenen Veranlagungen zu enthalten.“
  * § 25 Abs 2 Schlussteil Satz 4: „Sofern der Zinsertrag (Z 5) nicht effektiv der Abfertigungsanwartschaft (Z 6) gutgeschrieben wurde, ist ein Hinweis auf diesen Umstand und darauf, dass dieser Zinsertrag nur im Falle einer entsprechenden Verfügung gemäß § 17 im Einklang mit den Zinsgarantiebedingungen zur Auszahlung gelangt, aufzunehmen.“
  * § 25 Abs 3 Satz 1: „Der/Die Anwartschaftsberechtigte ist nach Beendigung eines Arbeitsverhältnisses, die eine Verfügung nach § 17 Abs. 1 begründet, binnen eines Monats nach der Verständigung über die Beendigungsart des Arbeitsverhältnisses durch den Dachverband der Sozialversicherungsträger von der BV-Kasse schriftlich über die Verfügungsmöglichkeiten gemäß den §§ 14 Abs. 6 und 17 Abs. 1 zu informieren.“
  * § 25 Abs 3 Satz 2: „Die Information hat auch einen Hinweis darauf zu enthalten, dass die Höhe der Abfertigung erst nach Vorliegen sämtlicher Bemessungsgrundlagen bei der BV-Kasse und nach der Gewinnzuweisung ermittelt werden kann.“
  * § 25 Abs 3 Satz 3: „Bei Verfügungen gemäß § 17 Abs. 1 Z 1, 3 und 4 oder Auszahlungen gemäß § 17 Abs. 3 ist dem/der Anwartschaftsberechtigten zeitgleich mit der Auszahlung der Abfertigung eine schriftliche Information mit den Angaben gemäß Abs. 2 Z 1 bis 5 zu übermitteln.“
  * § 25 Abs 4 Satz 1: „Die Kontoinformationen gemäß Abs. 2 müssen den Anwartschaftsberechtigten“
  * § 25 Abs 4 Z 1: „kostenlos auf einem dauerhaften Datenträger oder einer Website zugänglich gemacht werden oder“
  * § 25 Abs 4 Z 2: „auf Verlangen des Anwartschaftsberechtigten einmal jährlich kostenlos auf Papier mitgeteilt werden.“
  * § 25 Abs 4 Schlussteil: „Nach Zustimmung des Anwartschaftsberechtigten können die Informationen gemäß Abs. 3 ebenfalls anstelle der schriftlichen Information kostenlos auf einem dauerhaften Datenträger oder einer Website zugänglich gemacht werden.“
  * § 25 Abs 5: „Die BV-Kasse haftet für die Richtigkeit der Kontonachrichten auf der Grundlage der von den Sozialversicherungsträgern im Wege des Dachverbandes zu Verfügung gestellten Beitragsgrundlagenmeldungen im Ausmaß der gemäß § 27 Abs. 8 vom jeweils zuständigen Sozialversicherungsträger überwiesenen Beiträge.“
  * § 25 Abs 6 Satz 1: „Werden für eine Abfertigungsanwartschaft nach Beendigung des Arbeitsverhältnisses für einen ununterbrochenen Zeitraum von mindestens zwölf Monaten ab dem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde, keine Beiträge geleistet, ist dem Anwartschaftsberechtigten abweichend von Abs. 2 jeweils nach jedem dritten Bilanzstichtag, gerechnet ab jenem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde, eine Kontonachricht zu übermitteln.“
  * § 25 Abs 6 Satz 2: „Verändert sich die Abfertigungsanwartschaft seit jenem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde, um mehr als 30 €, ist dem Anwartschaftsberechtigten zu diesem Bilanzstichtag eine Kontonachricht zu übermitteln.“
  * § 25 Abs 6 Satz 3: „Im Falle der gesicherten elektronischen Zugriffsmöglichkeit durch den Anwartschaftsberechtigten (Abs. 4) ist jährlich ein Kontoauszug zu erstellen.“
  * § 25 Abs 7: „Uneinbringliche Forderungen aus unterdeckten Konten in der BV-Kasse sind den Veranlagungserträgen gegenzurechnen.“
* **§ 27 BMSVG:**
  * § 27 Abs 1 Satz 1: „Die BV-Kasse ist verpflichtet, mit zumindest einem Versicherungsunternehmen, das zum Betrieb der Lebensversicherung berechtigt ist, einen Dienstleistungsvertrag abzuschließen.“
  * § 27 Abs 1 Satz 2: „Zweck dieses Dienstleistungsvertrages ist es, die Anwartschaftsberechtigten im Wege der BV-Kasse über die Möglichkeit der Überweisung der Abfertigung an ein Versicherungsunternehmen gemäß § 17 Abs. 1 Z 4 oder gleichartigen österreichischen Rechtsvorschriften zu informieren.“
  * § 27 Abs 1 Satz 3: „Weiters sind die BV-Kassen verpflichtet, auf die Möglichkeit der Überweisung der Abfertigung auf eine Pensionskasse in den Fällen einer bestehenden Anwartschaft im Rahmen eines Pensionskassenvertrages hinzuweisen.“
  * § 27 Abs 2 Satz 1: „Wenn ein Leistungsfall gemäß § 17 Abs. 1 Z 4 zu erwarten ist, ist die BV-Kasse berechtigt, dem Versicherungsunternehmen gemäß Abs. 1 jene Daten in indirekt personenbezogener Form zur Verfügung zu stellen, die für eine ausreichend konkrete Information erforderlich sind.“
  * § 27 Abs 2 Satz 2: „Die vom Versicherungsunternehmen gemäß Abs. 1 erstellte Information ist von der BV-Kasse an den Anwartschaftsberechtigten rechtzeitig vor Auszahlung der Abfertigung zu übermitteln, wobei auch das die Information erstellende Unternehmen zu bezeichnen ist.“
  * § 27 Abs 3: „Der Anwartschaftsberechtigte ist hinsichtlich der Verwendung der Information gemäß Abs. 2 völlig frei.“
  * § 27 Abs 4: „Die Sozialversicherungsträger sind verpflichtet, die Fälle der Inanspruchnahme einer Pension aus der gesetzlichen Pensionsversicherung durch Anwartschaftsberechtigte sowie die Todesmeldungen, Stammdaten der Anwartschaftsberechtigten (Sozialversicherungsnummer, Name, Anschrift, Geburtsdatum, Geschlecht), Stammdaten des Arbeitgebers (DGNR, Firma, Anschrift), Beginn, Ende und Beendigungsgrund jedes Arbeitsverhältnisses eines Anwartschaftsberechtigten, MVK-Leitzahl pro Arbeitgeber (DGNR) in automationsunterstützter Form im Wege des Dachverbandes gegen Ersatz der Kosten den jeweils betroffenen BV-Kassen zur Verfügung zu stellen.“
  * § 27 Abs 5: „Die Sozialversicherungsträger sind verpflichtet, die monatlichen Bemessungsgrundlagen gemäß § 34 Abs. 2 ASVG in automationsunterstützter Form im Wege des Dachverbandes gegen Ersatz der Kosten den jeweils betroffenen BV-Kassen zur Verfügung zu stellen.“
  * § 27 Abs 6 Satz 1: „BV-Kassen dürfen die in Abs. 4 und 5 genannten Daten auch aus eigenem ausschließlich für Zwecke der Verwaltung der Anwartschaften sowie der Klärung und Abwicklung von Auszahlungstatbeständen von den Sozialversicherungsträgern im Wege des Dachverbandes ermitteln.“
  * § 27 Abs 6 Satz 2: „Für diese Zwecke darf von den Sozialversicherungsträgern ein Online-Zugriff eingeräumt werden.“
  * § 27 Abs 6a: „Die Sozialversicherungsträger sind verpflichtet, die BV-Kasse des Präsenzdienstleistenden, für den der Bund Beiträge nach § 7 Abs. 1 leistet, im Wege des Dachverbandes dem Bundesministerium für Landesverteidigung in automationsunterstützter Form samt den Angaben, die zur Übermittlung der Beiträge an die BV-Kasse des bisherigen Arbeitgebers notwendig sind, mitzuteilen.“
  * § 27 Abs 7: „Die BV-Kassen sind verpflichtet, dem Dachverband auf automationsunterstütztem Wege unverzüglich den beitretenden Arbeitgeber und seine dazugehörenden Dienstgeberkontonummern sowie die Übertragung oder Auszahlung der Abfertigung für einen Arbeitnehmer zu melden.“
  * § 27 Abs 8: „Die jeweils zuständigen Träger der Krankenversicherung sind verpflichtet, die Beiträge nach den §§ 6 und 7 jeweils am Zehnten des zweitfolgenden Kalendermonats nach deren Fälligkeit (§ 6 Abs. 1 und 2) an die BV-Kasse unabhängig davon, ob der/die Arbeitgeber/in die Beiträge ordnungsgemäß geleistet hat, zur Gänze entsprechend den monatlichen Beitragsgrundlagen gemäß § 34 Abs. 2 ASVG abzuführen.“
* **§ 33 BMSVG:**
  * § 33 Abs 1 Satz 1: „Die Zuweisung der Veranlagungsergebnisse auf die Konten der Anwartschaftsberechtigten hat mindestens einmal jährlich zum Bilanzstichtag zu erfolgen.“
  * § 33 Abs 1 Satz 2: „Bei Auszahlung auf Grund einer Verfügung nach § 17 Abs. 1 Z 1, 3 und 4, Abs. 2a oder bei einer Auszahlung nach § 17 Abs. 3 hat eine gesonderte Zuweisung der Veranlagungsergebnisse zum Ende jenes Monats zu erfolgen, zu dem ein Anspruch nach den §§ 14 Abs. 5, 16 oder 17 Abs. 3 oder gleichartiger österreichischer Rechtsvorschriften fällig geworden ist.“
  * § 33 Abs 2 Satz 1: „Die Veranlagungsergebnisse sind auf die Anwartschaftsberechtigten in jenem Ausmaß zuzuteilen, das sich aus dem Verhältnis der Abfertigungsanwartschaft zum Jahresanfang zuzüglich der Abfertigungsbeiträge bis zum Stichtag der Ergebniszuweisung jedes Anwartschaftsberechtigten zur Gesamtsumme der so ermittelten Abfertigungsanwartschaften aller Anwartschaftsberechtigten ergibt.“
  * § 33 Abs 2 Satz 2: „Die BV-Kasse kann Bedingungen für eine genauere Zuweisung der Erträgnisse, insbesondere für eine monatliche Zuweisung, in den Veranlagungsbestimmungen (§ 29 Abs. 3) festlegen.“
  * § 33 Abs 2 Satz 3: „Dabei ist insbesondere auf den Zeitpunkt des Zahlungseinganges sowie auf die Höhe der Abfertigungsbeiträge, der übertragenen Abfertigungsanwartschaften und der übertragenen Altabfertigungsanwartschaften abzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln

* § 73 Abs 26 und 32: § 25 Abs 2, 3 und 5 und § 27 Abs 8 in der Fassung BGBl. I Nr. 79/2015 bzw. 107/2017
  ab 1. Jänner 2019 für Beitragszeiträume nach dem 31. Dezember 2018. Vorher sagt das Modell nichts.
  Bis Ende 2018 (`NOR40094108`) war die Nachricht binnen drei Monaten nach den Lohnzetteldaten fällig.
  Die Frist 31. Juli rechnet das Modell ab dem Geschäftsjahr 2019 (Lesart: in die Nachricht für 2019
  fließen auch Meldungen für November und Dezember 2018 ein).
* § 73 Abs 7: § 25 Abs 6 (ruhende Konten) gilt seit 1. Jänner 2008 (`NOR40094108`); davor ging die
  Information jährlich (`NOR40036159`).
* § 73 Abs 39: § 25 Abs 2 und 4 in der Fassung BGBl. I Nr. 119/2024 ab 1. Oktober 2024. Inhalt der
  Nachricht, Auszahlungsinformation und Weg der Information werden erst ab diesem Tag gerechnet.
* Gelesen ist im Übrigen die am 27. Dezember 2026 geltende Fassung; für andere Zeiten sagt das Modell
  nichts.
* § 33 nennt § 73 nicht als jüngere Änderung.
* BGBl. I Nr. 88/2026 (ab 1. Jänner 2028) fügt § 27b und § 27c sowie § 33a ein; §§ 25, 27 und 33
  selbst ändert die Inkrafttretensbestimmung (§ 73 Abs 43) nicht. §§ 27b, 27c und 33a sind nicht Teil
  dieses Moduls.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Rechtssätze: Normsuchen `BMSVG §25` 1, `BMSVG §27` 1,
`BMVG §25` 0, `BMVG §27` 1 Treffer (RS0120791, siehe `BMSVG.Kassenkosten26`); Suchworte
`Kontonachricht Vorsorgekasse` 0 Treffer. Entscheidungstexte: `Vorsorgekasse Haftung
Beitragsgrundlagen` 0 Treffer. § 33: nicht abgefragt. VwGH: `BMSVG §27` 0 Treffer (Normsuche). VfGH: Normsuche
`BMSVG` 0 Treffer; die Langform wurde für diese Paragraphen nicht gesucht.

* OGH 8ObA96/21g (Zurückweisungsbeschluss vom 22. Februar 2022, `ECLI:AT:OGH0002:2022:008OBA00096.21G.0222.000`): »§ 27 Abs 8 BMSVG normiert eine Vorleistungspflicht zu Lasten der KV-Träger« und keine Haftung der Kasse für Beiträge, die ihr nicht überwiesen wurden. Darauf stützt sich die Eingabe von `haftungCent`.
* OGH 8ObS1/18g (26. Februar 2019, `ECLI:AT:OGH0002:2019:008OBS00001.18G.0226.000`): Der Träger überweist unabhängig von der Zahlung des Arbeitgebers; bei Insolvenz des Arbeitgebers leistet der Insolvenz-Entgelt-Fonds dem Träger die offenen Beiträge der letzten zwei Jahre (§ 13d IESG). »Der Oberste Gerichtshof geht davon aus, dass diese Beiträge – auch wenn keine entsprechende Meldung vorgelegen ist – an die Kasse zu leisten sind«. Das IESG ist hier nicht modelliert.
* OGH **RS0134053** (`ECLI:AT:OGH0002:2022:RS0134053`, 8ObA96/21g; 2022-02-22): »Da sowohl bei der Abfertigungsanwartschaft als auch der Garantieleistung das Zuflussprinzip gilt, sind für die Höhe der Abfertigung die der BV-Kasse zugeflossenen Beiträge maßgeblich; die Haftung der BV-Kasse ist auf das Ausmaß der tatsächlich vom zuständigen Sozialversicherungsträger überwiesenen Beiträge beschränkt.« Darauf stützt sich `haftungCent`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 25 Abs 4 verbindet Datenträger oder Website (Z 1) und Papier auf Verlangen (Z 2) mit „oder“. Ob die
  Kasse bei einem Verlangen nach Papier bei der elektronischen Form bleiben darf, ist offen (`kontoWegErfuellt`).
* § 25 Abs 6 Satz 3: ob der Kontoauszug bei elektronischem Zugriff nur für ruhende Konten gilt, liest
  das Modell aus der Stellung im Absatz (ja).
* § 33 Abs 1 Satz 2 nennt § 14 Abs 5 (Tod) als Anspruchsgrund, aber die Aufzählung der Verfügungen und
  Auszahlungen davor kennt den Tod nicht: `sonderzuweisungAm` gibt dafür nichts.
* § 25 Abs 5 schreibt „zu Verfügung“ (statt „zur Verfügung“); ein Schreibfehler ohne Folge für die
  Rechnung.

## Befunde

* **Ruhende Konten (`bmsvg_ruhend_drei_faelle`, `bmsvg_ruhend_ab_stichtag`):** Ohne Beiträge seit
  zwölf Monaten ab dem Stichtag der letzten Nachricht kommt die Nachricht nur jedes dritte Jahr, außer
  der Stand hat sich um mehr als 30 Euro geändert.
* **Die Krankenkasse zahlt auch, wenn der Arbeitgeber nicht zahlt (`bmsvg_abfuhr_aus_meldung`)**,
  aber nur auf Grund der gemeldeten Beitragsgrundlagen.

**Annahmen:** Beträge in Cent. Der Bilanzstichtag ist der 31. Dezember (§ 40 Abs 1). Fristen, die die
Kasse wahren muss, rücken am freien Tag wie zivilrechtliche Fristen (`inFrist`). Für freie
Dienstverhältnisse ist keine Stelle dieses Moduls ausgenommen (§ 1 Abs 1a Z 2). Die Ergebniszuweisung
wird auf Cent gegen null gerundet (§ 33 regelt die Rundung nicht).

## Nicht modelliert

* @nicht-modelliert p25/abs1/satz1: Pflicht der Kasse, ein Konto zu führen; keine Voraussetzung, Zahl oder Frist.
* @nicht-modelliert p25/abs1/satz2: Zweck und Inhalt des Kontos („alle wesentlichen Daten“), ohne prüfbare Schwelle.
* @nicht-modelliert p25/abs2/s1/satz2: Begriff der wesentlichen Daten (Name und die für Z 1 bis 6 nötigen Daten).
* @nicht-modelliert p27/abs1/satz2: Zweck des Dienstleistungsvertrags mit dem Versicherer (Information über
  die Überweisung), ohne Bedingung oder Schwelle.
* @nicht-modelliert p27/abs4: Datenlieferung der Sozialversicherungsträger an die Kassen.
* @nicht-modelliert p27/abs5: Datenlieferung der Bemessungsgrundlagen (§ 34 Abs 2 ASVG).
* @nicht-modelliert p27/abs6/satz1: Eigene Datenermittlung der Kassen zu Verwaltungszwecken.
* @nicht-modelliert p27/abs6/satz2: Einräumung eines Online-Zugriffs, Ermessen ohne Bedingung.
* @nicht-modelliert p27/abs6a: Mitteilung für Präsenzdienstleistende an das Verteidigungsministerium.
* @nicht-modelliert p27/abs7: Meldungen der Kassen an den Dachverband.
* @nicht-modelliert p27/abs3: Der Anwartschaftsberechtigte ist „völlig frei“; keine Bedingung und
  keine Folge, die zu rechnen wäre.
* @nicht-modelliert p33/abs2/satz3: Leitlinie, worauf genauere Zuweisungsbedingungen abstellen sollen
  („insbesondere“), ohne Schwelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 27, 33 BMSVG | `bmsvg_ruhend_drei_faelle`, `bmsvg_ruhend_ab_stichtag`, `bmsvg_abfuhr_aus_meldung`, `bmsvg_anteile_summe`

namespace AustrianLawLean.BMSVG.Kontonachricht25

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)
open AustrianLawLean.BMSVG.AuszahlungFaellig15 (Anlass)
open AustrianLawLean.BMSVG.KassenAuswahl9 (monatsEndeNach)

/-- Ab diesem Tag gelten § 25 Abs 2, 3, 5 und § 27 Abs 8 in der Fassung von 2015/2017 (§ 73 Abs 26, 32). -/
def fassung2019 : Datum := ⟨2019, 1, 1⟩

/-- Ab diesem Tag gilt § 25 Abs 2 und 4 in der Fassung BGBl. I Nr. 119/2024 (§ 73 Abs 39). -/
def fassung2024 : Datum := ⟨2024, 10, 1⟩

/-- § 25 Abs 2 Satz 1: Kontonachricht „spätestens bis zum 31. Juli“ für den Stand 31. Dezember des
    Geschäftsjahres `geschaeftsjahr`. Vor dem Geschäftsjahr 2019: `offen` (die Vorfassung knüpfte an die
    Lohnzetteldaten an, § 73 Abs 26 und 32).
    @key p25/abs2/satz1 -/
def nachrichtRechtzeitig (k : Fristkalender) (geschaeftsjahr : Nat) (informiert : Datum) : Wertung :=
  seit fassung2019 ⟨geschaeftsjahr, 12, 31⟩ (inFrist k ⟨geschaeftsjahr + 1, 7, 31⟩ informiert)

/-- Die Angaben der Kontonachricht. -/
inductive Angabe where
  | anwartschaftLetzterStichtag
  | verbuchteBeitraegeUndArbeitgeber
  | barauslagenUndVerwaltungskosten
  | veranlagungsergebnisse
  | zinsertrag
  | gesamtanwartschaft
  | veranlagungspolitikUndVeranlagungen
  | hinweisZinsertragNichtGutgeschrieben
  deriving DecidableEq, Repr

/-- Zinsgarantie und was mit ihrem Ertrag geschehen ist. -/
inductive Zinsstand where
  | keineGarantie
  | gutgeschrieben
  | nichtGutgeschrieben
  deriving DecidableEq, Repr

/-- § 25 Abs 2 Z 1 bis 6 samt Schlussteil: Inhalt der Nachricht, die am Tag `versandt` geht. Z 5
    (Zinsertrag) nur mit Zinsgarantie, der Hinweis nur, wenn der Ertrag nicht gutgeschrieben wurde.
    Vor dem 1. Oktober 2024: `none` (Vorfassung nicht gelesen).
    @key p25/abs2/z1
    @key p25/abs2/z2
    @key p25/abs2/z3
    @key p25/abs2/z4
    @key p25/abs2/z5
    @key p25/abs2/z6
    @key p25/abs2/s1/satz1
    @key p25/abs2/s1/satz3
    @key p25/abs2/s1/satz4 -/
def pflichtinhalt (versandt : Datum) (z : Zinsstand) : Option (List Angabe) :=
  abStichtag fassung2024 versandt
    ([.anwartschaftLetzterStichtag, .verbuchteBeitraegeUndArbeitgeber, .barauslagenUndVerwaltungskosten,
      .veranlagungsergebnisse] ++ (if z = .keineGarantie then [] else [.zinsertrag]) ++
     [.gesamtanwartschaft, .veranlagungspolitikUndVeranlagungen] ++
     (if z = .nichtGutgeschrieben then [.hinweisZinsertragNichtGutgeschrieben] else []))

/-- Verständigung über die Verfügungsmöglichkeiten. -/
inductive Info3 where
  | verfuegungsmoeglichkeiten
  | hinweisHoeheErstSpaeter
  deriving DecidableEq, Repr

/-- § 25 Abs 3 Satz 1: Binnen eines Monats nach der VERSTÄNDIGUNG über die Beendigungsart durch den
    Dachverband (nicht nach dem Ende des Arbeitsverhältnisses) schriftlich informieren; nur wenn das
    Ende eine Verfügung nach § 17 Abs 1 begründet. Ohne das sagt der Satz nichts (`offen`). Vor 2019:
    `offen`.
    @key p25/abs3/satz1 -/
def verfuegungsInfoRechtzeitig (k : Fristkalender) (begruendetVerfuegung : Bool)
    (verstaendigt informiert : Datum) : Wertung :=
  if !begruendetVerfuegung || verstaendigt.lt fassung2019 then .offen
  else inFrist k (verstaendigt.plusMonate 1) informiert

/-- § 25 Abs 3 Satz 1 und 2: Was die Information enthält.
    @key p25/abs3/satz2 -/
def verfuegungsInfoInhalt : List Info3 := [.verfuegungsmoeglichkeiten, .hinweisHoeheErstSpaeter]

/-- § 25 Abs 3 Satz 3: Bei Auszahlung, Übertragung oder Überweisung nach § 17 Abs 1 Z 1, 3, 4 und bei
    der Pensionsauszahlung nach Abs 3 kommt gleichzeitig eine Information mit den Angaben Z 1 bis 5 (Z 5
    nur mit Zinsgarantie). Für andere Anlässe sagt der Satz nichts (`none`). `am`: Tag der Auszahlung;
    vor dem 1. Oktober 2024 `none` (Abs 2 Z 5 war damals die insgesamt erworbene Anwartschaft).
    @key p25/abs3/satz3 -/
def auszahlungsInfo (am : Datum) (a : Anlass) (z : Zinsstand) : Option (List Angabe) :=
  match a with
  | .auszahlung | .uebertragung | .ueberweisung | .pension =>
    abStichtag fassung2024 am ([.anwartschaftLetzterStichtag, .verbuchteBeitraegeUndArbeitgeber,
      .barauslagenUndVerwaltungskosten, .veranlagungsergebnisse] ++
      (if z = .keineGarantie then [] else [.zinsertrag]))
  | .weiterveranlagung | .nachDreiJahren | .tod => none

/-- Wie die Kontoinformation kommt. -/
inductive Weg where
  | dauerhafterDatentraeger
  | website
  | papier
  deriving DecidableEq, Repr

/-- § 25 Abs 4: kostenlos; Datenträger oder Website (Z 1) oder, auf Verlangen, einmal jährlich Papier
    (Z 2). Papier ist auch ein dauerhafter Datenträger. Wer Papier verlangt und elektronisch bekommt:
    `offen` (das „oder“ lässt beides zu lesen). `am`: Tag der Information; vor dem 1. Oktober 2024
    `offen` (damals war die schriftliche Information die Regel).
    @key p25/abs4/satz1
    @key p25/abs4/z1
    @key p25/abs4/z2 -/
def kontoWegErfuellt (am : Datum) (w : Weg) (kostenlos papierVerlangt : Bool) : Wertung :=
  seit fassung2024 am (if !kostenlos then .nein
    else if papierVerlangt && w != .papier then .offen else .ja)

/-- § 25 Abs 4 Schlussteil: Die Information nach Abs 3 darf statt schriftlich nur mit Zustimmung und
    kostenlos auf Datenträger oder Website kommen. `am`: Tag der Information; vor dem 1. Oktober 2024
    `offen`.
    @key p25/abs4/s1 -/
def abs3ElektronischZulaessig (am : Datum) (zustimmung kostenlos : Bool) : Wertung :=
  seit fassung2024 am (Wertung.ofBool (zustimmung && kostenlos))

/-- § 25 Abs 5: Die Kasse haftet für die Richtigkeit nur im Ausmaß der ihr überwiesenen Beiträge
    (RS0134053). `ausUeberwiesenenCent` ist der Teil des Fehlbetrags, der auf Beiträge entfällt, die der
    Träger ihr überwiesen hat; für nicht überwiesene Beiträge haftet sie nicht (8ObA96/21g). `none`: der
    Teil ist größer als der Fehlbetrag (unmögliche Eingabe) oder der Beitragszeitraum liegt vor 2019.
    @key p25/abs5 -/
def haftungCent (beitragszeitraum : Datum) (fehlbetragCent ausUeberwiesenenCent : Nat) : Option Nat :=
  if fehlbetragCent < ausUeberwiesenenCent then none
  else abStichtag fassung2019 beitragszeitraum ausUeberwiesenenCent

/-- Was ein ruhendes Konto in einem Jahr bekommt. -/
inductive Leistung where
  | kontonachricht
  | kontoauszug
  | nichts
  deriving DecidableEq, Repr

/-- Ab diesem Tag gilt § 25 Abs 6 (§ 73 Abs 7). -/
def ruhendRegelAb : Datum := ⟨2008, 1, 1⟩

/-- Daten zum Konto an einem Bilanzstichtag `stichtag`: `monateOhneBeitragSeitStichtag` zählt ab dem
    Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde (nicht ab dem Ende des
    Arbeitsverhältnisses), `bilanzstichtageSeitLetzterNachricht` (1: der erste danach), `aenderungCent` die
    Änderung der Anwartschaft seit dem Stichtag der letzten Nachricht. -/
structure Konto where
  stichtag : Datum
  beendet : Bool
  monateOhneBeitragSeitStichtag : Nat
  bilanzstichtageSeitLetzterNachricht : Nat
  aenderungCent : Int
  elektronischerZugriff : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 6: ohne Beiträge durch mindestens zwölf Monate ab dem Bilanzstichtag der letzten
    Kontonachricht (nach Ende des Arbeitsverhältnisses) nur jeden dritten Bilanzstichtag eine Nachricht; bei einer Änderung um mehr als 30 Euro zu diesem Stichtag; bei
    gesichertem elektronischem Zugriff jährlich ein Kontoauszug. Sonst gilt die jährliche Nachricht
    nach Abs 2. `none`: unmögliche Eingabe (null Stichtage) oder ein Stichtag vor 2008.
    @key p25/abs6/satz1
    @key p25/abs6/satz2
    @key p25/abs6/satz3 -/
def leistungAmStichtag (k : Konto) : Option Leistung :=
  if k.bilanzstichtageSeitLetzterNachricht = 0 then none
  else abStichtag ruhendRegelAb k.stichtag
    (if !(k.beendet && decide (12 ≤ k.monateOhneBeitragSeitStichtag)) then .kontonachricht
     else if 3000 < k.aenderungCent.natAbs then .kontonachricht
     else if k.bilanzstichtageSeitLetzterNachricht % 3 = 0 then .kontonachricht
     else if k.elektronischerZugriff then .kontoauszug
     else .nichts)

/-- § 25 Abs 7: Uneinbringliche Forderungen aus unterdeckten Konten werden den Veranlagungserträgen
    gegengerechnet. Vor 2019: `none`.
    @key p25/abs7 -/
def ertraegeNachAusfallCent (jahresende : Datum) (ertraegeCent uneinbringlichCent : Int) : Option Int :=
  abStichtag fassung2019 jahresende (ertraegeCent - uneinbringlichCent)

/-- § 27 Abs 1 Satz 1: Die Kasse braucht mindestens einen Vertrag mit einem zur Lebensversicherung
    berechtigten Versicherer.
    @key p27/abs1/satz1 -/
def versicherungsvertragGenuegt (vertraegeMitLebensversicherern : Nat) : Bool :=
  decide (1 ≤ vertraegeMitLebensversicherern)

/-- § 27 Abs 1 Satz 3: Auf die Überweisung an eine Pensionskasse ist hinzuweisen, wenn eine
    Anwartschaft aus einem Pensionskassenvertrag besteht.
    @key p27/abs1/satz3 -/
def pensionskassenHinweisPflicht (anwartschaftPensionskasse : Bool) : Wertung :=
  if anwartschaftPensionskasse then .ja else .offen

/-- § 27 Abs 2 Satz 1: Daten an den Versicherer nur, wenn ein Leistungsfall nach § 17 Abs 1 Z 4 zu
    erwarten ist, indirekt personenbezogen und soweit für die Information erforderlich.
    @key p27/abs2/satz1 -/
def datenAnVersichererErlaubt (leistungsfallErwartet indirektPersonenbezogen erforderlich : Bool) : Wertung :=
  if leistungsfallErwartet && indirektPersonenbezogen && erforderlich then .ja
  else if leistungsfallErwartet && !indirektPersonenbezogen then .nein else .offen

/-- § 27 Abs 2 Satz 2: Die Information des Versicherers „rechtzeitig vor Auszahlung“. Nach der
    Auszahlung `nein`; davor hängt es am unbestimmten „rechtzeitig“.
    @key p27/abs2/satz2 -/
def versichererInfoRechtzeitig (zugegangen auszahlung : Datum) : Wertung :=
  if Datum.le auszahlung zugegangen then .nein else .offen

/-- § 27 Abs 8: Tag der Abfuhr durch den Krankenversicherungsträger: der Zehnte des zweitfolgenden
    Kalendermonats nach Fälligkeit.
    @key p27/abs8 -/
def abfuhrTag (faellig : Datum) : Datum :=
  ({ faellig with tag := 10 } : Datum).plusMonate 2

/-- § 27 Abs 8: Was der Träger an die Kasse abführt: den Beitrag aus der GEMELDETEN monatlichen
    Beitragsgrundlage (§ 34 Abs 2 ASVG) „zur Gänze“, gleich ob der Arbeitgeber gezahlt hat. Ohne
    Meldung `none` (nicht gemeldete Arbeit deckt der Satz nicht; andere Wege sind damit nicht
    ausgeschlossen); für Beitragszeiträume vor 2019 `none`.
    @key p27/abs8 -/
def abfuhrCent (beitragszeitraum : Datum) (gemeldeteGrundlageCent : Option Nat) : Option Nat :=
  gemeldeteGrundlageCent.bind fun g => abStichtag fassung2019 beitragszeitraum (Abfertigung.laufenderBeitrag g)

/-- § 33 Abs 1 Satz 1: Zuweisung „mindestens einmal jährlich“ und „zum Bilanzstichtag“.
    @key p33/abs1/satz1 -/
def zuweisungGenuegt (zuweisungenImJahr : Nat) (darunterZumBilanzstichtag : Bool) : Bool :=
  decide (1 ≤ zuweisungenImJahr) && darunterZumBilanzstichtag

/-- § 33 Abs 1 Satz 2: Bei Verfügung nach § 17 Abs 1 Z 1, 3, 4 oder Abs 2a und bei Auszahlung nach
    § 17 Abs 3 eine gesonderte Zuweisung zum Ende des Monats der Fälligkeit. Weiterveranlagung: keine;
    Tod: der Satz nennt ihn nicht (`none`).
    @key p33/abs1/satz2 -/
def sonderzuweisungAm (a : Anlass) (faellig : Datum) : Option Datum :=
  match a with
  | .auszahlung | .uebertragung | .ueberweisung | .nachDreiJahren | .pension => some (monatsEndeNach faellig 0)
  | .weiterveranlagung | .tod => none

/-- § 33 Abs 2 Satz 1: Anteil am Ergebnis (auch negativ) nach dem Verhältnis der Anwartschaft zum
    Jahresanfang „zuzüglich der Abfertigungsbeiträge bis zum Stichtag“ zur Summe aller. `none`: Summe null oder
    Anteil größer als die Summe.
    @key p33/abs2/satz1 -/
def anteilCent (ergebnisCent : Int) (anwartschaftJahresanfang beitraege summeAller : Nat) : Option Int :=
  let eigen := anwartschaftJahresanfang + beitraege
  if summeAller = 0 ∨ summeAller < eigen then none
  else some (Int.tdiv (ergebnisCent * eigen) summeAller)

/-- § 33 Abs 2 Satz 2: Genauere, etwa monatliche Zuweisung nur, wenn die Bedingungen in den
    Veranlagungsbestimmungen stehen.
    @key p33/abs2/satz2 -/
def genauereZuweisungZulaessig (inVeranlagungsbestimmungen : Bool) : Wertung :=
  if inVeranlagungsbestimmungen then .ja else .nein

/-! ## Sätze und Beispiele -/

/-- Die drei Fälle des § 25 Abs 6 an der Grenze: nach dem dritten Stichtag, bei 30,01 Euro Änderung
    und bei elektronischem Zugriff. -/
theorem bmsvg_ruhend_drei_faelle :
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 1, 3000, false⟩ = some .nichts ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 1, 3001, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 1, -3001, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 3, 0, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 6, 0, true⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 2, 0, true⟩ = some .kontoauszug ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 11, 1, 0, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, false, 40, 1, 0, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 12, 0, 0, false⟩ = none := by decide

/-- Gezählt wird ab dem Stichtag der letzten Nachricht: 30 Monate nach dem Ende des
    Arbeitsverhältnisses, aber erst sieben seit diesem Stichtag, bleibt es bei der jährlichen
    Nachricht; ab zwölf Monaten seit dem Stichtag nicht mehr. Die Regel gibt es erst seit 2008. -/
theorem bmsvg_ruhend_ab_stichtag :
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 7, 1, 0, false⟩ = some .kontonachricht ∧
    leistungAmStichtag ⟨⟨2026, 12, 31⟩, true, 30, 1, 0, false⟩ = some .nichts ∧
    leistungAmStichtag ⟨⟨2007, 12, 31⟩, true, 30, 1, 0, false⟩ = none ∧
    leistungAmStichtag ⟨⟨2008, 12, 31⟩, true, 30, 1, 0, false⟩ = some .nichts := by decide

/-- Für gemeldete Grundlagen wird der volle laufende Beitrag abgeführt, eine Zahlung des
    Arbeitgebers setzt die Funktion nicht voraus; für Zeiträume vor 2019 gibt sie keine Antwort. -/
theorem bmsvg_abfuhr_aus_meldung (g : Nat) :
    abfuhrCent ⟨2026, 6, 30⟩ (some g) = some (Abfertigung.laufenderBeitrag g) ∧
    abfuhrCent ⟨2018, 12, 31⟩ (some g) = none := by
  exact ⟨rfl, rfl⟩

/-- Die Anteile zweier Berechtigter, die zusammen die Summe ausmachen, ergeben ein gerades Ergebnis
    ganz, auch ein negatives. -/
theorem bmsvg_anteile_summe :
    anteilCent 1000 600 0 1000 = some 600 ∧ anteilCent 1000 300 100 1000 = some 400 ∧
    anteilCent (-1000) 300 100 1000 = some (-400) ∧ anteilCent 100 1 0 3 = some 33 ∧
    anteilCent (-100) 1 0 3 = some (-33) ∧ anteilCent 100 5 0 4 = none ∧
    anteilCent 100 0 0 0 = none ∧ anteilCent 100 4 0 4 = some 100 := by decide

example :
    nachrichtRechtzeitig argKalender 2026 ⟨2027, 8, 2⟩ = .ja ∧
    nachrichtRechtzeitig argKalender 2026 ⟨2027, 8, 3⟩ = .nein ∧
    nachrichtRechtzeitig argKalender 2025 ⟨2026, 7, 31⟩ = .ja ∧
    nachrichtRechtzeitig argKalender 2025 ⟨2026, 8, 3⟩ = .nein ∧
    nachrichtRechtzeitig argKalender 2010 ⟨2011, 8, 15⟩ = .offen ∧
    nachrichtRechtzeitig argKalender 2018 ⟨2019, 7, 31⟩ = .offen ∧
    nachrichtRechtzeitig argKalender 2019 ⟨2020, 7, 31⟩ = .ja ∧
    pflichtinhalt ⟨2024, 9, 30⟩ .gutgeschrieben = none ∧
    (pflichtinhalt ⟨2024, 10, 1⟩ .keineGarantie).map List.length = some 6 ∧
    (pflichtinhalt ⟨2027, 7, 1⟩ .gutgeschrieben).map List.length = some 7 ∧
    (pflichtinhalt ⟨2027, 7, 1⟩ .nichtGutgeschrieben).map List.length = some 8 ∧
    (pflichtinhalt ⟨2027, 7, 1⟩ .nichtGutgeschrieben).map (·.contains .hinweisZinsertragNichtGutgeschrieben) = some true ∧
    verfuegungsInfoInhalt.length = 2 := by decide +kernel

example :
    verfuegungsInfoRechtzeitig argKalender true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧
    verfuegungsInfoRechtzeitig argKalender true ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ = .nein ∧
    verfuegungsInfoRechtzeitig argKalender false ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = .offen ∧
    verfuegungsInfoRechtzeitig argKalender true ⟨2018, 12, 1⟩ ⟨2018, 12, 3⟩ = .offen ∧
    (auszahlungsInfo ⟨2026, 1, 1⟩ .auszahlung .keineGarantie).map List.length = some 4 ∧
    (auszahlungsInfo ⟨2026, 1, 1⟩ .pension .gutgeschrieben).map List.length = some 5 ∧
    (auszahlungsInfo ⟨2026, 1, 1⟩ .uebertragung .keineGarantie).isSome = true ∧
    (auszahlungsInfo ⟨2026, 1, 1⟩ .ueberweisung .keineGarantie).isSome = true ∧
    auszahlungsInfo ⟨2024, 9, 30⟩ .auszahlung .keineGarantie = none ∧
    (auszahlungsInfo ⟨2024, 10, 1⟩ .auszahlung .keineGarantie).isSome = true ∧
    auszahlungsInfo ⟨2026, 1, 1⟩ .weiterveranlagung .keineGarantie = none ∧
    auszahlungsInfo ⟨2026, 1, 1⟩ .tod .keineGarantie = none ∧
    auszahlungsInfo ⟨2026, 1, 1⟩ .nachDreiJahren .keineGarantie = none := by decide +kernel

example :
    kontoWegErfuellt ⟨2026, 1, 1⟩ .website true false = .ja ∧
    kontoWegErfuellt ⟨2026, 1, 1⟩ .papier true true = .ja ∧
    kontoWegErfuellt ⟨2026, 1, 1⟩ .dauerhafterDatentraeger true true = .offen ∧
    kontoWegErfuellt ⟨2026, 1, 1⟩ .papier true false = .ja ∧
    kontoWegErfuellt ⟨2026, 1, 1⟩ .website false false = .nein ∧
    kontoWegErfuellt ⟨2024, 9, 30⟩ .website true false = .offen ∧
    kontoWegErfuellt ⟨2024, 10, 1⟩ .website true false = .ja ∧
    abs3ElektronischZulaessig ⟨2026, 1, 1⟩ true true = .ja ∧
    abs3ElektronischZulaessig ⟨2026, 1, 1⟩ false true = .nein ∧
    abs3ElektronischZulaessig ⟨2026, 1, 1⟩ true false = .nein ∧
    abs3ElektronischZulaessig ⟨2024, 9, 30⟩ true true = .offen ∧
    haftungCent ⟨2019, 1, 1⟩ 500 300 = some 300 ∧ haftungCent ⟨2019, 1, 1⟩ 200 200 = some 200 ∧
    haftungCent ⟨2019, 1, 1⟩ 200 300 = none ∧ haftungCent ⟨2019, 1, 1⟩ 200 0 = some 0 ∧
    haftungCent ⟨2018, 12, 31⟩ 200 100 = none ∧
    ertraegeNachAusfallCent ⟨2026, 12, 31⟩ 1000 1500 = some (-500) ∧
    ertraegeNachAusfallCent ⟨2018, 12, 31⟩ 1000 100 = none := by decide +kernel

example :
    versicherungsvertragGenuegt 1 = true ∧ versicherungsvertragGenuegt 0 = false ∧
    pensionskassenHinweisPflicht true = .ja ∧ pensionskassenHinweisPflicht false = .offen ∧
    datenAnVersichererErlaubt true true true = .ja ∧ datenAnVersichererErlaubt true false true = .nein ∧
    datenAnVersichererErlaubt false true true = .offen ∧ datenAnVersichererErlaubt true true false = .offen ∧
    versichererInfoRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 2⟩ = .nein ∧
    versichererInfoRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ = .offen := by decide +kernel

example :
    abfuhrTag ⟨2026, 6, 15⟩ = ⟨2026, 8, 10⟩ ∧ abfuhrTag ⟨2026, 11, 30⟩ = ⟨2027, 1, 10⟩ ∧
    abfuhrCent ⟨2026, 6, 30⟩ (some 300000) = some 4590 ∧ abfuhrCent ⟨2026, 6, 30⟩ none = none ∧
    abfuhrCent ⟨2018, 12, 31⟩ (some 300000) = none ∧
    abfuhrCent ⟨2019, 1, 1⟩ (some 100000) = some 1530 ∧
    zuweisungGenuegt 1 true = true ∧ zuweisungGenuegt 0 true = false ∧ zuweisungGenuegt 12 false = false ∧
    sonderzuweisungAm .auszahlung ⟨2026, 8, 31⟩ = some ⟨2026, 8, 31⟩ ∧
    sonderzuweisungAm .pension ⟨2026, 2, 10⟩ = some ⟨2026, 2, 28⟩ ∧
    sonderzuweisungAm .uebertragung ⟨2026, 2, 10⟩ = some ⟨2026, 2, 28⟩ ∧
    sonderzuweisungAm .ueberweisung ⟨2026, 2, 10⟩ = some ⟨2026, 2, 28⟩ ∧
    sonderzuweisungAm .nachDreiJahren ⟨2026, 2, 10⟩ = some ⟨2026, 2, 28⟩ ∧
    sonderzuweisungAm .weiterveranlagung ⟨2026, 2, 10⟩ = none ∧ sonderzuweisungAm .tod ⟨2026, 2, 10⟩ = none ∧
    genauereZuweisungZulaessig true = .ja ∧ genauereZuweisungZulaessig false = .nein := by decide +kernel

/-- Die Angaben vollständig und in der Reihenfolge des Gesetzes; dazu die Fassungsgrenze 2019. -/
example :
    pflichtinhalt ⟨2026, 1, 1⟩ .nichtGutgeschrieben = some [.anwartschaftLetzterStichtag,
      .verbuchteBeitraegeUndArbeitgeber, .barauslagenUndVerwaltungskosten, .veranlagungsergebnisse,
      .zinsertrag, .gesamtanwartschaft, .veranlagungspolitikUndVeranlagungen,
      .hinweisZinsertragNichtGutgeschrieben] ∧
    auszahlungsInfo ⟨2026, 1, 1⟩ .auszahlung .gutgeschrieben = some [.anwartschaftLetzterStichtag,
      .verbuchteBeitraegeUndArbeitgeber, .barauslagenUndVerwaltungskosten, .veranlagungsergebnisse,
      .zinsertrag] ∧
    verfuegungsInfoInhalt = [.verfuegungsmoeglichkeiten, .hinweisHoeheErstSpaeter] ∧
    verfuegungsInfoRechtzeitig argKalender true ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .ja ∧
    ertraegeNachAusfallCent ⟨2019, 12, 31⟩ 1000 100 = some 900 := by decide +kernel

end AustrianLawLean.BMSVG.Kontonachricht25
