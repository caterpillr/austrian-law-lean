import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Handwerk mit Vorbehalt: Brunnenmeister, Labor, Druck, Elektro, Schönheit, Gas, Schädlinge (§§ 100, 103, 105, 106, 109, 110, 128 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 100 (`NOR40263416`), § 103 (`NOR40096325`), § 105 (`NOR40032612`), § 106 (`NOR40138973`), § 109 (`NOR40247751`), § 110 (`NOR40032617`), § 128 (`NOR40140953`).

Zitate:
* **§ 100 GewO 1994:**
  * § 100 Abs 1 Satz 1: „Der Brunnenmeister (§ 94 Z 5) ist berechtigt, die zur Herstellung eines Brunnens für Trink- und Nutzwasser und die für Quellfassungen erforderlichen Arbeiten zu planen, zu berechnen sowie auszuführen; hiezu gehören das Bohren und Schlagen von Brunnen, das Ausschachten, Ausmauern oder Betonieren des Brunnenschachtes, das Einsetzen der Pumpenrohre und Saugvorrichtungen und das Decken des Schachtes, das Führen des Schlages und Einsetzen der Schlagrohre.“
  * § 100 Abs 1 Satz 2: „Weiters ist der Brunnenmeister zur Aufstellung von Gerüsten, für die statische Kenntnisse erforderlich sind sowie unbeschadet der Rechte der Baumeister zur Durchführung von Tiefbohrungen aller Art berechtigt.“
  * § 100 Abs 1 Satz 3: „In politischen Bezirken, in denen kein Brunnenmeister seien Standort hat, stehen die angeführten Berechtigungen auch den Baumeistern zu.“
  * § 100 Abs 2: „Der Brunnenmeister ist auch zur Herstellung des Brunnenhäuschens, der Wasseraufsaugmulde und der Wasserableitungen im erforderlichen Ausmaß sowie zur Herstellung von Abwasserreinigungs- und -beseitigungsanlagen in brunnenmäßiger Ausführung und von nicht freitragenden Silos bis ein Meter über dem Erdboden in brunnenmäßiger Ausführung und von nicht freitragenden Silos bis ein Meter über dem Erdboden in brunnenmäßiger Ausführung berechtigt.“
  * § 100 Abs 3: „Unternehmen, die zur Ausübung des Brunnenmeistergewerbes berechtigt sind, dürfen bei der Namensführung und bei der Bezeichnung der Betriebsstätte die Worte … Brunnenmeister … , … Brunnenmeisterbetrieb … oder sonstige auf die Befähigungsprüfung hinweisende Begriffe verwenden, wenn der Inhaber oder der gewerberechtliche Geschäftsführer die Befähigungsprüfung positiv absolviert hat.“
* **§ 103 GewO 1994:**
  * § 103 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Chemischen Laboratorien (§ 94 Z 10) bedarf es für“
  * § 103 Z 1: „die Herstellung von Chemikalien und Reagenzien, insoweit diese Tätigkeit nicht unter § 116 fällt,“
  * § 103 Z 2: „die Durchführung chemischer Analysen, chemischer Untersuchungen, die Überwachung und Messung sowie die Interpretation der Ergebnisse auf einschlägigen Fachgebieten gemäß der nachgewiesenen Ausbildung.“
* **§ 105 GewO 1994:**
  * § 105 Abs 1: „Einer Gewerbeberechtigung für das Gewerbe der Drucker und Druckformenherstellung (§ 94 Z 15) bedarf es für die Satzherstellung nach allen Verfahren, die Vervielfältigung von Schriften und unbeschadet der Rechte der Fotografen für die Vervielfältigung von bildlichen Darstellungen in einem zur Massenherstellung geeigneten Verfahren.“
  * § 105 Abs 2 Satz 1: „Kein reglementiertes Gewerbe gemäß § 94 Z 15 ist unbeschadet der Rechte der Drucker und Druckformenhersteller“
  * § 105 Abs 2 Z 1: „die Spielkartenerzeugung;“
  * § 105 Abs 2 Z 2: „das Bedrucken von Webwaren, Strick- und Wirkwaren, Tapeten, Holzwaren, Glaswaren, Metallwaren (ausgenommen Folien), Gummiwaren und Kunststoffwaren (ausgenommen Folien);“
  * § 105 Abs 2 Z 3: „die Erzeugung von Trockenbügelstempeln und Trockenbügeletiketten sowie die Erzeugung von Druckformen für das Bedrucken der in Z 2 genannten Erzeugnisse.“
  * § 105 Abs 3: „Drucker und Druckformenhersteller sind auch zum Verlag von Schriften und bildlichen Darstellungen berechtigt, die sie mit eigenen Betriebsmitteln und auf eigene Rechnung herstellen.“
* **§ 106 GewO 1994:**
  * § 106 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Elektrotechnik (§ 94 Z 16) bedarf es für“
  * § 106 Abs 1 Z 1: „die Installation elektrischer Starkstromanlagen und -einrichtungen ohne Einschränkung hinsichtlich der Leistung oder der Spannung,“
  * § 106 Abs 1 Z 2: „die Errichtung von Blitzschutzanlagen,“
  * § 106 Abs 1 Z 3: „die Errichtung von Alarmanlagen für Betriebe, Gebäude oder Grundstücke und“
  * § 106 Abs 1 Z 4: „die Errichtung von Brandmeldeanlagen.“
  * § 106 Abs 2 Satz 1: „Als elektrische Starkstromanlagen und -einrichtungen im Sinne des Abs. 1 gelten“
  * § 106 Abs 2 Z 1: „Anlagen und Einrichtungen für Spannungen über 42 Volt oder Leistungen über 100 Watt;“
  * § 106 Abs 2 Z 2: „Anlagen und Einrichtungen für geringere Spannungen oder Leistungen, wenn die Stromquelle Starkstrom führt.“
  * § 106 Abs 3: „Gewerbetreibende, die zur Ausübung des Gewerbes der Elektrotechnik berechtigt sind, sind unbeschadet der Rechte anderer Gewerbetreibender auch zur Instandhaltung und Instandsetzung von elektrischen Betriebsmitteln berechtigt.“
  * § 106 Abs 4: „Gewerbetreibende, die zu Tätigkeiten gemäß Abs. 1 Z 3 berechtigt sind, dürfen bei der Errichtung von Alarmanlagen für Betriebe, Gebäude oder Grundstücke nur Arbeitnehmer verwenden, die die für diese Verwendung erforderliche Zuverlässigkeit und Eignung besitzen.“
  * § 106 Abs 5 Satz 1: „Die im Abs. 4 genannten Gewerbetreibenden sind verpflichtet, der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, der Landespolizeidirektion, als Sicherheitsbehörde ein Verzeichnis aller Personen, deren Verwendung für die im Abs. 1 Z 3 genannten Tätigkeiten in Aussicht genommen ist, binnen einer Woche vorzulegen; jede beabsichtigte Änderung hinsichtlich der für die im Abs. 1 Z 3 genannten Tätigkeiten verwendeten Personen ist ebenfalls dieser Behörde binnen einer Woche anzuzeigen.“
  * § 106 Abs 5 Satz 2: „Das Verzeichnis oder die Anzeigen von Änderungen dieses Verzeichnisses haben neben dem Vor- und Familiennamen der betreffenden Person auch deren Geburtsdatum, Geburtsort, Staatsangehörigkeit und Unterkunft (Wohnung) zu enthalten.“
  * § 106 Abs 6: „Ist auf Grund bestimmter Tatsachen die Zuverlässigkeit einer gemäß Abs. 5 bekannt gegebenen Person nicht gegeben, so hat die Sicherheitsbehörde dem Gewerbetreibenden ohne unnötigen Aufschub schriftlich mitzuteilen, dass der Betroffene die erforderliche Zuverlässigkeit nicht besitzt.“
* **§ 109 GewO 1994:**
  * § 109 Abs 1 Satz 1: „Friseure und Perückenmacher (§ 94 Z 22) sind unbeschadet der Rechte der Fußpfleger und Kosmetiker (Schönheitspfleger) auch berechtigt, dekorative Kosmetik (Schminken) und Nagelpflege einschließlich des Nageldesigns auszuführen.“
  * § 109 Abs 1 Satz 2: „Sie sind weiters zum Stechen von Ohrläppchen unter Verwendung von sterilen Einweg-Ohrlochknöpfen nach vorheriger Hautdesinfektion sowie zur Anbringung eines künstlichen Zahn- oder Hautschmucks (Kristall) mittels Klebstoff berechtigt.“
  * § 109 Abs 2 Satz 1: „Gewerbetreibende, die am 1. Juli 1993 auf Grund einer entsprechenden Gewerbeberechtigung das Gewerbe der Friseure und Perückenmacher ausgeübt haben und im Rahmen der Ausübung dieses Gewerbes auch die Tätigkeiten der Fußpfleger ausgeübt haben, dürfen letztere Tätigkeiten im Rahmen der Ausübung des Gewerbes der Friseure und Perückenmacher nur dann weiter ausüben, wenn sie“
  * § 109 Abs 2 Z 1: „nachweisen, dass sie die Tätigkeiten der Fußpfleger in der Zeit vom 1. Juli 1992 bis 30. Juni 1993 im Rahmen einer befugten Ausübung des Gewerbes der Friseure und Perückenmacher tatsächlich regelmäßig ausgeübt haben und“
  * § 109 Abs 2 Z 2: „die weitere Ausübung der Bezirksverwaltungsbehörde spätestens am 30. November 1993 angezeigt haben.“
  * § 109 Abs 2 Schlussteil Satz 1: „§ 345 Abs. 7, Abs. 8 Z 1 und Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 111/2002 gilt sinngemäß.“
  * § 109 Abs 2 Schlussteil Satz 2: „Andere Gewerbetreibende, die das Gewerbe der Friseure und Perückenmacher ausüben, dürfen ab 1. Dezember 1993 nicht mehr Tätigkeiten der Fußpfleger auf Grund einer Gewerbeberechtigung für das Gewerbe der Friseure und Perückenmacher ausüben.“
  * § 109 Abs 3: „Piercen und Tätowieren sind dem Gewerbe der Kosmetik (Schönheitspflege) (§ 94 Z 42) vorbehalten.“
  * § 109 Abs 4: „Piercen im Sinne des Abs. 3 ist das Durchstechen der Haut zwecks Anbringung von Schmuck an Hautfalten, verknorpelten Stellen des Ohres oder des Nasenflügels oder an der Zunge vor dem Zungenbändchen, sofern dazu ein Gerät verwendet wird, das höchstens zwei Millimeter durchmessend in die Haut eindringt und keine strich- oder flächenförmigen Verletzungen oder Vernarbungen verursacht.“
  * § 109 Abs 5 Satz 1: „Tätowieren im Sinne des Abs. 3 ist das Einfügen von Farbstoffen in die menschliche Haut oder Schleimhaut zu dekorativen Zwecken.“
  * § 109 Abs 5 Satz 2: „Zum Tätowieren zählt auch das Anbringen von Permanent-Make-Up.“
  * § 109 Abs 6: „Personen, die das Gewerbe der Kosmetik (Schönheitspflege) ausüben, sind auch zum Stechen von Ohrläppchen unter Verwendung von sterilen Einweg-Ohrlochknöpfen nach vorheriger Hautdesinfektion, zur Anbringung eines künstlichen Zahn- oder Hautschmuckes (Kristall) mittels Klebstoff sowie zur Haarentfernung mittels Laser berechtigt.“
* **§ 110 GewO 1994:**
  * § 110 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Gas- und Sanitärtechnik (§ 94 Z 25) bedarf es für“
  * § 110 Abs 1 Z 1: „die Ausführung von Gasrohrleitungen und deren technischen Einrichtungen sowie den Anschluss von Gasverbrauchsgeräten aller Art an solche Leitungen,“
  * § 110 Abs 1 Z 2: „die Ausführung von Rohrleitungen und deren technischen Einrichtungen für Trink- und Nutzwasser,“
  * § 110 Abs 1 Z 3: „die Ausführung von Wasserleitungen und den dazugehörigen Ablaufleitungen in Gebäuden sowie die Montage und den Anschluss von sanitärtechnischen Einrichtungen aller Art.“
  * § 110 Abs 2: „Gewerbetreibende, die zur Ausübung des Gewerbes der Gas- und Sanitärtechnik gemäß Abs. 1 Z 1 berechtigt sind, sind unbeschadet der Rechte anderer Gewerbetreibender auch berechtigt, im Zusammenhang mit der Instandsetzung oder Instandhaltung von Geräten im Sinne des Abs. 1 Z 1 Reinigungsarbeiten an den rauchgasseitigen Flächen dieser Geräte und Abgasmessungen in Rauch- und Abgasfängen sowie in Rauch- und Abgasleitungen durchzuführen.“
* **§ 128 GewO 1994:**
  * § 128 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Schädlingsbekämpfung (§ 94 Z 58) bedarf es für“
  * § 128 Abs 1 Z 1: „die Bekämpfung von tierischen und pflanzlichen Schädlingen mit sehr giftigen und giftigen Gasen,“
  * § 128 Abs 1 Z 2: „die Bekämpfung von tierischen und pflanzlichen Schädlingen ohne Verwendung sehr giftiger und giftiger Gase.“
  * § 128 Abs 2 Satz 1: „Kein reglementiertes Gewerbe gemäß § 94 Z 58 ist unbeschadet der Rechte der Schädlingsbekämpfer die Bekämpfung von tierischen und pflanzlichen Schädlingen ohne Verwendung sehr giftiger Gase“
  * § 128 Abs 2 Z 1: „durch Holzbau-Meister bei Bauten, die ihrem Wesen nach Holzkonstruktionen sind, beispielsweise bei Holzhäusern, Holzdachstühlen und Holzbrücken und“
  * § 128 Abs 2 Z 2: „durch Bildhauer, Drechsler, Orgelbauer und Tischler im Zuge von Reparaturarbeiten oder Restaurierungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 109‘ keine Treffer. Die §§ 100, 103, 105, 106, 110 und 128 wurden nicht abgefragt.

## Spannungen

### Die Silos stehen zweimal im Satz
**Art:** Novelle

**Wortlaut:** § 100 Abs 2 (`NOR40263416`) nennt ‚von nicht freitragenden Silos bis ein Meter über dem Erdboden in brunnenmäßiger Ausführung‘ zweimal hintereinander. So steht es auch im Bundesgesetzblatt (BGBl I Nr. 111/2002).

**Modell:** `brunnenmeisterDarf` rechnet die Silos einmal; die Wiederholung ändert nichts.

## Befunde

* **Piercen und Tätowieren dürfen nur Kosmetiker (`piercen_nur_kosmetik`).** Friseure und Fußpfleger brauchen dafür das Kosmetikgewerbe. Piercen ist nur, was ein Gerät mit höchstens zwei Millimeter Durchmesser ohne strich- oder flächenförmige Verletzung macht (`piercing_zwei_millimeter`).
* **Holzbau-Meister und Tischler dürfen Schädlinge ohne sehr giftige Gase bekämpfen (`holzschutz_ausnahme_endet_bei_sehr_giftig`).** Mit sehr giftigen Gasen braucht es das Schädlingsbekämpfergewerbe.
* **Alarmanlagen für Betriebe, Gebäude oder Grundstücke sind Sache der Elektrotechnik (`elektroarbeiten`).** Ab mehr als 42 Volt oder 100 Watt, oder mit Starkstromquelle, ist auch die Installation Sache dieses Gewerbes (`starkstrom_grenzen`).
* **Brunnenmeister dürfen Silos in brunnenmäßiger Ausführung bis ein Meter über dem Erdboden bauen (`silo_grenze_ein_meter`).**
* **Die Fußpflege durften Friseure nach 1993 nur mit altem Nachweis und Anzeige bis 30. November 1993 behalten; sonst ist sie ihnen im Friseurgewerbe verboten (`fusspflege_altfall_anzeige_bis_30_november_1993`).**

## Annahmen

* Die Woche des § 106 Abs 5 beginnt an einem Tag, den der Satz nicht nennt; er ist Eingabe. Ob ein freier letzter Tag die Frist verlängert (§ 33 Abs 2 AVG) oder Art 5 EuFrÜb gilt, lässt das Modell offen.
* Höhenangaben in Zentimetern, Spannung in Zehntelvolt, Leistung in Zehntelwatt, Durchmesser in Zehntelmillimetern.
* ‚Im erforderlichen Ausmaß‘ (§ 100 Abs 2), die Zuverlässigkeit und Eignung (§ 106 Abs 4) und das Massenverfahren (§ 105 Abs 1) sind Wertungen.
* Der Altfall des § 109 Abs 2 liegt vor dem Jahr 2000; verglichen werden nur Kalenderdaten.

## Nicht modelliert

* @nicht-modelliert 10007517/p109/abs2/s1/satz1: Verweis auf § 345 Abs 7 bis 9 (sinngemäße Anwendung beim Anzeigeverfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 100, 103, 105, 106, 109, 110, 128 GewO | `piercen_nur_kosmetik`, `holzschutz_ausnahme_endet_bei_sehr_giftig`, `starkstrom_grenzen`, `silo_grenze_ein_meter`

namespace AustrianLawLean.GewO.Handwerk100

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der gelesenen Fassung des § 100 (Abs 3 seit 22. August 2024). -/
def fassung100 : Datum := ⟨2024, 8, 22⟩
def fassung103 : Datum := ⟨2008, 2, 27⟩
def fassung105 : Datum := ⟨2002, 8, 1⟩
def fassung106 : Datum := ⟨2012, 9, 1⟩
def fassung109 : Datum := ⟨2022, 11, 1⟩
def fassung110 : Datum := ⟨2002, 8, 1⟩
def fassung128 : Datum := ⟨2012, 9, 14⟩

/-- Antwort auf die Frage, ob eine Tätigkeit nach der gelesenen Stelle dieses Gewerbe braucht. -/
inductive Berechtigung where
  /-- Die Stelle verlangt für die Tätigkeit eine Gewerbeberechtigung für das Gewerbe. -/
  | brauchtGewerbe
  /-- Die Stelle sagt: Das ist kein reglementiertes Gewerbe (eine andere Berechtigung kann nötig sein). -/
  | keinReglementiertesGewerbe
  /-- Wer das Gewerbe ausübt, darf die Tätigkeit zusätzlich ausüben. -/
  | nebenrecht
  /-- Die Stelle zählt die Tätigkeit zum Bereich dieses Gewerbes; ob nur seine Inhaber sie ausüben dürfen, sagt der Satz nicht. -/
  | gehoertZumGewerbe
  /-- Die Tätigkeit braucht dieses Gewerbe nicht; die Rechte anderer bleiben unberührt. -/
  | rechteUnberuehrt
  /-- Die Stelle verbietet die Tätigkeit so (‚darf nur‘, ‚dürfen nicht mehr‘). -/
  | verboten
  /-- Die Stelle gibt den Gewerbetreibenden das Recht nur dort, wo sie es nennt. -/
  | ausDieserStelleNicht
  /-- Die Frage lässt sich nur mit einer offenen Wertung beantworten. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus einer Wertung: `ja` führt zum ersten, `nein` zum zweiten Ausgang. -/
def Berechtigung.aus (w : Wertung) (ja nein : Berechtigung) : Berechtigung :=
  match w with | .ja => ja | .nein => nein | .offen => .offen

/-! ## § 100: Brunnenmeister -/

/-- Die Arbeiten des § 100 Abs 1 und 2. -/
inductive Brunnenarbeit where
  /-- Herstellung eines Brunnens für Trink- und Nutzwasser und Quellfassungen. -/
  | brunnenUndQuellfassung
  /-- Gerüste, für die statische Kenntnisse erforderlich sind. -/
  | geruestMitStatik
  | tiefbohrung
  /-- Brunnenhäuschen, Wasseraufsaugmulde, Wasserableitungen; `imAusmass`: im erforderlichen Ausmaß. -/
  | nebenbauwerk (imAusmass : Wertung)
  /-- Abwasserreinigungs- und -beseitigungsanlagen in brunnenmäßiger Ausführung. -/
  | abwasseranlage (brunnenmaessig : Bool)
  /-- Nicht freitragende Silos in brunnenmäßiger Ausführung; `zentimeterUeberErde`: Höhe über dem Erdboden. -/
  | silo (brunnenmaessig nichtFreitragend : Bool) (zentimeterUeberErde : Nat)
  deriving Repr

/-- **§ 100 Abs 1 und 2:** Was der Brunnenmeister darf. Ob eine Arbeit nur er darf, sagen die Sätze nicht; für Tiefbohrungen bleiben die Rechte der
    Baumeister unberührt.

    @key 10007517/p100/abs1/satz1
    @key 10007517/p100/abs1/satz2
    @key 10007517/p100/abs2 -/
def brunnenmeisterDarf (tag : Datum) (a : Brunnenarbeit) : Option Berechtigung :=
  seit fassung100 tag (match a with
    | .brunnenUndQuellfassung => .gehoertZumGewerbe
    | .geruestMitStatik => .nebenrecht
    | .tiefbohrung => .nebenrecht
    | .nebenbauwerk w => .aus w .nebenrecht .ausDieserStelleNicht
    | .abwasseranlage b => if b then .nebenrecht else .ausDieserStelleNicht
    | .silo b nf cm => if b && nf && cm ≤ 100 then .nebenrecht else .ausDieserStelleNicht)

/-- **§ 100 Abs 1 Satz 3:** In Bezirken ohne Standort eines Brunnenmeisters stehen die Berechtigungen auch den Baumeistern zu. Gibt es dort einen,
    sagt der Satz nichts über die Baumeister.

    @key 10007517/p100/abs1/satz3 -/
def baumeisterStattBrunnenmeister (tag : Datum) (brunnenmeisterMitStandortImBezirk : Bool) : Option Berechtigung :=
  seit fassung100 tag (if brunnenmeisterMitStandortImBezirk then .ausDieserStelleNicht else .nebenrecht)

/-- **§ 100 Abs 3:** Die auf die Befähigungsprüfung hinweisenden Worte (etwa ‚Brunnenmeisterbetrieb‘) im Namen oder an der Betriebsstätte: nur
    Berechtigte, deren Inhaber oder gewerberechtlicher Geschäftsführer die Befähigungsprüfung bestanden hat. Die Stelle erlaubt; sie sagt nicht, dass
    andere die Worte sonst nicht führen dürfen.

    @key 10007517/p100/abs3 -/
def brunnenmeisterBezeichnung (tag : Datum) (berechtigtesUnternehmen pruefungInhaber pruefungGeschaeftsfuehrer : Bool) : Option Berechtigung :=
  seit fassung100 tag (if berechtigtesUnternehmen && (pruefungInhaber || pruefungGeschaeftsfuehrer) then .nebenrecht else .ausDieserStelleNicht)

/-! ## § 103: Chemische Laboratorien -/

inductive Labortaetigkeit where
  /-- Herstellung von Chemikalien und Reagenzien; `unterP116`: die Tätigkeit fällt unter § 116. -/
  | herstellungChemikalien (unterP116 : Wertung)
  /-- Analysen, Untersuchungen, Überwachung, Messung und Interpretation; `gemaessAusbildung`: auf einschlägigen Fachgebieten gemäß der nachgewiesenen Ausbildung. -/
  | analyse (gemaessAusbildung : Wertung)
  | andere
  deriving Repr

/-- **§ 103 Z 1 und 2:** Braucht es das Gewerbe der Chemischen Laboratorien? Z 1 ausgenommen, soweit die Tätigkeit unter § 116 fällt.

    @key 10007517/p103/t1/satz1
    @key 10007517/p103/z1
    @key 10007517/p103/z2 -/
def chemielabor (tag : Datum) (a : Labortaetigkeit) : Option Berechtigung :=
  seit fassung103 tag (match a with
    | .herstellungChemikalien w => .aus w .ausDieserStelleNicht .brauchtGewerbe
    | .analyse w => .aus w .brauchtGewerbe .ausDieserStelleNicht
    | .andere => .ausDieserStelleNicht)

/-! ## § 105: Drucker und Druckformenherstellung -/

/-- Die Waren beim Bedrucken (§ 105 Abs 2 Z 2 und andere). -/
inductive Druckware where
  | webStrickWirkwaren
  | tapeten
  | holzwaren
  | glaswaren
  | metallwaren (folie : Bool)
  | gummiwaren
  | kunststoffwaren (folie : Bool)
  | andereWare
  deriving DecidableEq, Repr

/-- Die Ware gehört zu den in Z 2 genannten (Metall- und Kunststoffwaren ohne Folien). -/
def Druckware.z2 : Druckware → Bool
  | .metallwaren f => !f
  | .kunststoffwaren f => !f
  | .andereWare => false
  | _ => true

inductive Druckarbeit where
  | satzherstellung
  | vervielfaeltigungSchriften
  /-- Vervielfältigung bildlicher Darstellungen in einem zur Massenherstellung geeigneten Verfahren. -/
  | vervielfaeltigungBilder (massenverfahren : Wertung)
  | spielkartenerzeugung
  /-- Bedrucken der genannten Waren (Z 2); Metall-, Kunststoff- und Folienwaren ausgenommen Folien. -/
  | bedrucken (ware : Druckware)
  /-- Trockenbügelstempel, Trockenbügeletiketten oder Druckformen für die Waren der Z 2. -/
  | trockenbuegelOderDruckformFuerZ2
  | andere
  deriving Repr

/-- **§ 105 Abs 1 und 2:** Braucht es das Druckergewerbe? Die Ausnahmen des Abs 2 gehen vor; die Rechte der Fotografen und der Drucker bleiben unberührt.

    @key 10007517/p105/abs1
    @key 10007517/p105/abs2/satz1
    @key 10007517/p105/abs2/z1
    @key 10007517/p105/abs2/z2
    @key 10007517/p105/abs2/z3 -/
def druckgewerbe (tag : Datum) (a : Druckarbeit) : Option Berechtigung :=
  seit fassung105 tag (match a with
    | .satzherstellung => .brauchtGewerbe
    | .vervielfaeltigungSchriften => .brauchtGewerbe
    | .vervielfaeltigungBilder w => .aus w .brauchtGewerbe .ausDieserStelleNicht
    | .spielkartenerzeugung => .keinReglementiertesGewerbe
    | .bedrucken w => if w.z2 then .keinReglementiertesGewerbe else .ausDieserStelleNicht
    | .trockenbuegelOderDruckformFuerZ2 => .keinReglementiertesGewerbe
    | .andere => .ausDieserStelleNicht)

/-- **§ 105 Abs 3:** Verlag eigener Erzeugnisse: nur Schriften und Bilder, die mit eigenen Betriebsmitteln und auf eigene Rechnung hergestellt werden.

    @key 10007517/p105/abs3 -/
def druckerVerlag (tag : Datum) (eigeneBetriebsmittel eigeneRechnung : Bool) : Option Berechtigung :=
  seit fassung105 tag (if eigeneBetriebsmittel && eigeneRechnung then .nebenrecht else .ausDieserStelleNicht)

/-! ## § 106: Elektrotechnik -/

/-- Spannung und Leistung einer Anlage und ob die Stromquelle Starkstrom führt. -/
structure Anlage where
  voltZehntel : Nat
  wattZehntel : Nat
  quelleFuehrtStarkstrom : Bool
  deriving DecidableEq, Repr

/-- **§ 106 Abs 2:** Starkstromanlage: über 42 Volt oder über 100 Watt, oder darunter, wenn die Stromquelle Starkstrom führt.

    @key 10007517/p106/abs2/satz1
    @key 10007517/p106/abs2/z1
    @key 10007517/p106/abs2/z2 -/
def starkstrom (a : Anlage) : Bool :=
  decide (420 < a.voltZehntel) || decide (1000 < a.wattZehntel) || a.quelleFuehrtStarkstrom

inductive Elektroarbeit where
  /-- Installation einer elektrischen Anlage (Starkstrom ergibt sich aus der Anlage). -/
  | installation (anlage : Anlage)
  | blitzschutz
  /-- Alarmanlagen für Betriebe, Gebäude oder Grundstücke. -/
  | alarmanlage (fuerBetriebGebaeudeGrundstueck : Bool)
  | brandmeldeanlage
  | instandhaltungBetriebsmittel
  deriving Repr

/-- **§ 106 Abs 1 und 3:** Braucht es das Gewerbe der Elektrotechnik? Die Instandhaltung elektrischer Betriebsmittel ist ein Recht neben den Rechten
    anderer, kein Vorbehalt.

    @key 10007517/p106/abs1/satz1
    @key 10007517/p106/abs1/z1
    @key 10007517/p106/abs1/z2
    @key 10007517/p106/abs1/z3
    @key 10007517/p106/abs1/z4
    @key 10007517/p106/abs3 -/
def elektrogewerbe (tag : Datum) (a : Elektroarbeit) : Option Berechtigung :=
  seit fassung106 tag (match a with
    | .installation x => if starkstrom x then .brauchtGewerbe else .ausDieserStelleNicht
    | .blitzschutz => .brauchtGewerbe
    | .alarmanlage b => if b then .brauchtGewerbe else .ausDieserStelleNicht
    | .brandmeldeanlage => .brauchtGewerbe
    | .instandhaltungBetriebsmittel => .nebenrecht)

/-- **§ 106 Abs 4:** Alarmanlagenerrichter dürfen nur Arbeitnehmer mit der erforderlichen Zuverlässigkeit und Eignung verwenden.

    @key 10007517/p106/abs4 -/
def alarmArbeitnehmerZulaessig (tag : Datum) (zuverlaessig geeignet : Wertung) : Option Wertung :=
  seit fassung106 tag (Wertung.und zuverlaessig geeignet)

/-- Angaben je Person nach § 106 Abs 5 Satz 2 und § 116 Abs 6 Satz 2. -/
structure Personenangaben where
  vorUndFamilienname : Bool
  geburtsdatum : Bool
  geburtsort : Bool
  staatsangehoerigkeit : Bool
  unterkunft : Bool
  deriving DecidableEq, Repr

/-- **§ 106 Abs 5 Satz 2:** Sind die Angaben je Person vollständig?

    @key 10007517/p106/abs5/satz2 -/
def angabenVollstaendig (a : Personenangaben) : Bool :=
  a.vorUndFamilienname && a.geburtsdatum && a.geburtsort && a.staatsangehoerigkeit && a.unterkunft

/-- **§ 106 Abs 5 Satz 1:** Binnen einer Woche. Der Satz nennt keinen Beginn; `beginn` ist der Tag, von dem an die Woche läuft (Lesart, Eingabe).
    Die Behörde ist die Bezirksverwaltungsbehörde, in Gebieten mit Landespolizeidirektion als Sicherheitsbehörde erster Instanz diese. Ob § 33 Abs 2 AVG
    oder Art 5 EuFrÜb den freien Endtag verschiebt, entscheidet die Stelle nicht (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`).

    @key 10007517/p106/abs5/satz1 -/
def verzeichnisRechtzeitig (tag beginn vorlage : Datum) : Option Wertung :=
  seit fassung106 tag (rechtzeitigAvgOderArt5 (Datum.plusTage beginn 7) vorlage)

/-- **§ 106 Abs 6:** Schriftliche Mitteilung der Behörde ohne unnötigen Aufschub, wenn aufgrund bestimmter Tatsachen die Zuverlässigkeit einer nach Abs 5
    bekannt gegebenen Person fehlt.

    @key 10007517/p106/abs6 -/
def behoerdeMussMitteilen (tag : Datum) (nachAbs5BekanntGegeben : Bool) (tatsachenGegenZuverlaessigkeit : Wertung) : Option Wertung :=
  seit fassung106 tag (Wertung.und (Wertung.ofBool nachAbs5BekanntGegeben) tatsachenGegenZuverlaessigkeit)

/-! ## § 109: Friseur, Fußpflege, Kosmetik -/

inductive Schoenheitstaetigkeit where
  /-- Schminken und Nagelpflege mit Nageldesign. -/
  | dekorativeKosmetikNagelpflege
  | ohrlaeppchenStechen (sterileEinwegknoepfeNachDesinfektion : Bool)
  | zahnOderHautschmuckKleben
  | laserHaarentfernung
  | piercenOderTaetowieren
  | andere
  deriving Repr

/-- Wer handelt. -/
inductive Betrieb109 where
  | friseur
  | kosmetik
  | fusspflege
  | anderer
  deriving DecidableEq, Repr

/-- **§ 109 Abs 1, 3 und 6:** Piercen und Tätowieren sind der Kosmetik vorbehalten (Verbot für andere). Die übrigen Sätze geben Rechte, ohne andere
    auszuschließen.

    @key 10007517/p109/abs1/satz1
    @key 10007517/p109/abs1/satz2
    @key 10007517/p109/abs3
    @key 10007517/p109/abs6 -/
def schoenheit (tag : Datum) (b : Betrieb109) (t : Schoenheitstaetigkeit) : Option Berechtigung :=
  seit fassung109 tag (match t, b with
    | .piercenOderTaetowieren, .kosmetik => .gehoertZumGewerbe
    | .piercenOderTaetowieren, _ => .brauchtGewerbe
    | .dekorativeKosmetikNagelpflege, .friseur => .nebenrecht
    | .ohrlaeppchenStechen s, .friseur => if s then .nebenrecht else .ausDieserStelleNicht
    | .ohrlaeppchenStechen s, .kosmetik => if s then .nebenrecht else .ausDieserStelleNicht
    | .zahnOderHautschmuckKleben, .friseur => .nebenrecht
    | .zahnOderHautschmuckKleben, .kosmetik => .nebenrecht
    | .laserHaarentfernung, .kosmetik => .nebenrecht
    | _, _ => .ausDieserStelleNicht)

/-- Merkmale eines Eingriffs für die Begriffe der Abs 4 und 5. -/
structure Eingriff where
  durchstechenZurSchmuckanbringung : Bool
  /-- Hautfalte, verknorpelte Stelle des Ohres oder Nasenflügels oder Zunge vor dem Zungenbändchen. -/
  genannteStelle : Bool
  /-- Durchmesser des eindringenden Geräts in Zehntelmillimetern (ohne Gerät nicht erfasst). -/
  geraetZehntelMm : Option Nat
  flaechigeVerletzungOderNarbe : Bool
  farbstoffInHautOderSchleimhaut : Bool
  dekorativ : Bool
  permanentMakeup : Bool
  deriving Repr

/-- **§ 109 Abs 4:** Ist der Eingriff Piercen im Sinne des Abs 3? Das Gerät darf höchstens zwei Millimeter durchmessen und keine strich- oder
    flächenförmigen Verletzungen oder Narben verursachen.

    @key 10007517/p109/abs4 -/
def istPiercen (e : Eingriff) : Bool :=
  e.durchstechenZurSchmuckanbringung && e.genannteStelle && !e.flaechigeVerletzungOderNarbe &&
    (match e.geraetZehntelMm with | some d => decide (d ≤ 20) | none => false)

/-- **§ 109 Abs 5:** Ist der Eingriff Tätowieren? Farbstoffe in die menschliche Haut oder Schleimhaut zu dekorativen Zwecken; Permanent-Make-up zählt dazu.

    @key 10007517/p109/abs5/satz1
    @key 10007517/p109/abs5/satz2 -/
def istTaetowieren (e : Eingriff) : Bool :=
  (e.farbstoffInHautOderSchleimhaut && e.dekorativ) || e.permanentMakeup

/-- Der Sachverhalt des Altfalls von 1993 (§ 109 Abs 2). -/
structure Altfall1993 where
  /-- Friseurgewerbe am 1. Juli 1993 auf Grund einer Gewerbeberechtigung ausgeübt. -/
  friseurAm1Juli1993 : Bool
  /-- Dabei auch die Tätigkeiten der Fußpfleger ausgeübt. -/
  fusspflegeDabeiAusgeuebt : Bool
  /-- Regelmäßig ausgeübt im Zeitraum 1. Juli 1992 bis 30. Juni 1993 bei befugter Ausübung und nachgewiesen. -/
  nachweisRegelmaessig : Bool
  /-- Tag der Anzeige der weiteren Ausübung bei der Bezirksverwaltungsbehörde. -/
  anzeige : Option Datum
  deriving Repr

/-- Letzter Tag der Anzeige. -/
def anzeigeEnde1993 : Datum := ⟨1993, 11, 30⟩

/-- **§ 109 Abs 2:** Darf ein Friseur die Fußpflege ab dem 1. Dezember 1993 weiter ausüben? Altberechtigte nur mit Nachweis (Z 1) und Anzeige bis
    30. November 1993 (Z 2); sonst ‚darf nur‘ und ‚dürfen nicht mehr‘: auf Grund des Friseurgewerbes verboten (ein Fußpflegegewerbe bleibt davon
    unberührt; § 345 Abs 7 bis 9 sinngemäß: nicht modelliert). Die Antwort gilt für die Stichtage des Gesetzes (vor 2000 nur Datumsvergleiche).

    @key 10007517/p109/abs2/satz1
    @key 10007517/p109/abs2/z1
    @key 10007517/p109/abs2/z2
    @key 10007517/p109/abs2/s1/satz2 -/
def fusspflegeWeiter (tag : Datum) (a : Altfall1993) : Option Berechtigung :=
  seit fassung109 tag (
    if a.friseurAm1Juli1993 && a.fusspflegeDabeiAusgeuebt && a.nachweisRegelmaessig &&
        (a.anzeige.map fun d => Datum.le d anzeigeEnde1993).getD false
    then .nebenrecht else .verboten)

/-! ## § 110: Gas- und Sanitärtechnik -/

inductive Gasarbeit where
  /-- Gasrohrleitungen samt Einrichtungen und Anschluss von Gasgeräten. -/
  | gasleitungOderGeraeteanschluss
  | trinkNutzwasserleitung
  /-- Wasser- und Ablaufleitungen in Gebäuden. -/
  | wasserAblaufImGebaeude
  | sanitaereinrichtung
  /-- Reinigung rauchgasseitiger Flächen oder Abgasmessung bei Instandsetzung oder -haltung von Gasgeräten. -/
  | reinigungOderMessungBeiGasgeraet (imZusammenhang : Bool)
  | andere
  deriving Repr

/-- **§ 110 Abs 1 und 2:** Braucht es das Gewerbe der Gas- und Sanitärtechnik? Abs 2 gibt den Berechtigten nach Abs 1 Z 1 zusätzlich Reinigung und
    Messung, unbeschadet der Rechte anderer.

    @key 10007517/p110/abs1/satz1
    @key 10007517/p110/abs1/z1
    @key 10007517/p110/abs1/z2
    @key 10007517/p110/abs1/z3
    @key 10007517/p110/abs2 -/
def gasSanitaer (tag : Datum) (a : Gasarbeit) : Option Berechtigung :=
  seit fassung110 tag (match a with
    | .gasleitungOderGeraeteanschluss => .brauchtGewerbe
    | .trinkNutzwasserleitung => .brauchtGewerbe
    | .wasserAblaufImGebaeude => .brauchtGewerbe
    | .sanitaereinrichtung => .brauchtGewerbe
    | .reinigungOderMessungBeiGasgeraet b => if b then .nebenrecht else .ausDieserStelleNicht
    | .andere => .ausDieserStelleNicht)

/-! ## § 128: Schädlingsbekämpfung -/

/-- Wer bekämpft. -/
inductive Bekaempfer where
  | holzbaumeister (holzkonstruktion : Bool)
  | bildhauerDrechslerOrgelbauerTischler (reparaturOderRestaurierung : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- Die Gase, mit denen bekämpft wird. -/
inductive Gaseinsatz where
  /-- Mit sehr giftigen Gasen. -/
  | sehrGiftig
  /-- Mit giftigen, aber nicht sehr giftigen Gasen. -/
  | giftig
  /-- Ohne sehr giftige und giftige Gase. -/
  | ohneGiftgas
  deriving DecidableEq, Repr

/-- **§ 128:** Braucht die Bekämpfung tierischer oder pflanzlicher Schädlinge das Gewerbe? Abs 1: immer (mit und ohne Giftgas). Abs 2: Holzbau-Meister bei
    Holzkonstruktionen und Bildhauer, Drechsler, Orgelbauer und Tischler bei Reparatur oder Restaurierung brauchen es nicht, aber nur ohne sehr giftige Gase.

    @key 10007517/p128/abs1/satz1
    @key 10007517/p128/abs1/z1
    @key 10007517/p128/abs1/z2
    @key 10007517/p128/abs2/satz1
    @key 10007517/p128/abs2/z1
    @key 10007517/p128/abs2/z2 -/
def schaedlingsbekaempfung (tag : Datum) (w : Bekaempfer) (g : Gaseinsatz) : Option Berechtigung :=
  seit fassung128 tag (
    let ausgenommen : Bool := match w with
      | .holzbaumeister h => h
      | .bildhauerDrechslerOrgelbauerTischler r => r
      | .anderer => false
    if ausgenommen && g != .sehrGiftig then .keinReglementiertesGewerbe else .brauchtGewerbe)

/-! ## Sätze -/

theorem silo_grenze_ein_meter :
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.silo true true 100) = some .nebenrecht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.silo true true 101) = some .ausDieserStelleNicht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.silo false true 50) = some .ausDieserStelleNicht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.silo true false 50) = some .ausDieserStelleNicht ∧
    brunnenmeisterDarf ⟨2024, 8, 21⟩ (.silo true true 50) = none := by decide

theorem brunnenmeister_uebrige_arbeiten :
    brunnenmeisterDarf ⟨2026, 12, 25⟩ .brunnenUndQuellfassung = some .gehoertZumGewerbe ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ .geruestMitStatik = some .nebenrecht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ .tiefbohrung = some .nebenrecht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.nebenbauwerk .nein) = some .ausDieserStelleNicht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.nebenbauwerk .offen) = some .offen ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.abwasseranlage true) = some .nebenrecht ∧
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.abwasseranlage false) = some .ausDieserStelleNicht := by decide

theorem baumeister_nur_ohne_brunnenmeister_im_bezirk :
    baumeisterStattBrunnenmeister ⟨2026, 12, 25⟩ false = some .nebenrecht ∧
    baumeisterStattBrunnenmeister ⟨2026, 12, 25⟩ true = some .ausDieserStelleNicht := by decide

theorem brunnenmeister_worte_brauchen_pruefung :
    brunnenmeisterBezeichnung ⟨2026, 12, 25⟩ true false true = some .nebenrecht ∧
    brunnenmeisterBezeichnung ⟨2026, 12, 25⟩ true true false = some .nebenrecht ∧
    brunnenmeisterBezeichnung ⟨2026, 12, 25⟩ true false false = some .ausDieserStelleNicht ∧
    brunnenmeisterBezeichnung ⟨2026, 12, 25⟩ false true true = some .ausDieserStelleNicht := by decide

theorem chemikalien_ausser_paragraf_116 :
    chemielabor ⟨2026, 12, 25⟩ (.herstellungChemikalien .nein) = some .brauchtGewerbe ∧
    chemielabor ⟨2026, 12, 25⟩ (.herstellungChemikalien .ja) = some .ausDieserStelleNicht ∧
    chemielabor ⟨2026, 12, 25⟩ (.analyse .ja) = some .brauchtGewerbe ∧
    chemielabor ⟨2026, 12, 25⟩ (.analyse .nein) = some .ausDieserStelleNicht ∧
    chemielabor ⟨2026, 12, 25⟩ .andere = some .ausDieserStelleNicht := by decide

theorem druckerei_und_ausnahmen :
    druckgewerbe ⟨2026, 12, 25⟩ .satzherstellung = some .brauchtGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ .vervielfaeltigungSchriften = some .brauchtGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.vervielfaeltigungBilder .offen) = some .offen ∧
    druckgewerbe ⟨2026, 12, 25⟩ .spielkartenerzeugung = some .keinReglementiertesGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.bedrucken .tapeten) = some .keinReglementiertesGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.bedrucken (.metallwaren true)) = some .ausDieserStelleNicht ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.bedrucken (.metallwaren false)) = some .keinReglementiertesGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.bedrucken (.kunststoffwaren true)) = some .ausDieserStelleNicht ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.bedrucken .andereWare) = some .ausDieserStelleNicht ∧
    druckgewerbe ⟨2026, 12, 25⟩ .trockenbuegelOderDruckformFuerZ2 = some .keinReglementiertesGewerbe := by decide

theorem drucker_verlag_eigene_mittel :
    druckerVerlag ⟨2026, 12, 25⟩ true true = some .nebenrecht ∧
    druckerVerlag ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    druckerVerlag ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht := by decide

theorem starkstrom_grenzen :
    starkstrom ⟨420, 1000, false⟩ = false ∧ starkstrom ⟨421, 1000, false⟩ = true ∧ starkstrom ⟨420, 1001, false⟩ = true ∧
    starkstrom ⟨120, 50, true⟩ = true := by decide

theorem elektroarbeiten :
    elektrogewerbe ⟨2026, 12, 25⟩ (.installation ⟨2300, 20000, false⟩) = some .brauchtGewerbe ∧
    elektrogewerbe ⟨2026, 12, 25⟩ (.installation ⟨120, 50, false⟩) = some .ausDieserStelleNicht ∧
    elektrogewerbe ⟨2026, 12, 25⟩ (.alarmanlage true) = some .brauchtGewerbe ∧
    elektrogewerbe ⟨2026, 12, 25⟩ .blitzschutz = some .brauchtGewerbe ∧
    elektrogewerbe ⟨2026, 12, 25⟩ .brandmeldeanlage = some .brauchtGewerbe ∧
    elektrogewerbe ⟨2026, 12, 25⟩ .instandhaltungBetriebsmittel = some .nebenrecht := by decide

theorem alarmanlagen_personal :
    alarmArbeitnehmerZulaessig ⟨2026, 12, 25⟩ .ja .ja = some .ja ∧ alarmArbeitnehmerZulaessig ⟨2026, 12, 25⟩ .ja .nein = some .nein ∧
    angabenVollstaendig ⟨true, true, true, true, true⟩ = true ∧ angabenVollstaendig ⟨true, true, false, true, true⟩ = false ∧
    behoerdeMussMitteilen ⟨2026, 12, 25⟩ true .ja = some .ja ∧ behoerdeMussMitteilen ⟨2026, 12, 25⟩ false .ja = some .nein := by decide

/-- Eine Woche nach dem 4. Jänner 2027 (Montag) endet am 11. Jänner 2027. -/
theorem verzeichnis_eine_woche :
    verzeichnisRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    verzeichnisRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein := by decide +kernel

theorem piercen_nur_kosmetik :
    schoenheit ⟨2026, 12, 25⟩ .friseur .piercenOderTaetowieren = some .brauchtGewerbe ∧
    schoenheit ⟨2026, 12, 25⟩ .fusspflege .piercenOderTaetowieren = some .brauchtGewerbe ∧
    schoenheit ⟨2026, 12, 25⟩ .kosmetik .piercenOderTaetowieren = some .gehoertZumGewerbe ∧
    schoenheit ⟨2026, 12, 25⟩ .friseur .dekorativeKosmetikNagelpflege = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .friseur (.ohrlaeppchenStechen false) = some .ausDieserStelleNicht ∧
    schoenheit ⟨2026, 12, 25⟩ .kosmetik (.ohrlaeppchenStechen true) = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .friseur (.ohrlaeppchenStechen true) = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .friseur .zahnOderHautschmuckKleben = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .kosmetik .zahnOderHautschmuckKleben = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .kosmetik .laserHaarentfernung = some .nebenrecht ∧
    schoenheit ⟨2026, 12, 25⟩ .friseur .laserHaarentfernung = some .ausDieserStelleNicht := by decide

theorem piercing_zwei_millimeter :
    istPiercen ⟨true, true, some 20, false, false, false, false⟩ = true ∧
    istPiercen ⟨true, true, some 21, false, false, false, false⟩ = false ∧
    istPiercen ⟨true, true, some 16, true, false, false, false⟩ = false ∧
    istPiercen ⟨true, false, some 16, false, false, false, false⟩ = false ∧
    istPiercen ⟨false, true, some 16, false, false, false, false⟩ = false ∧
    istPiercen ⟨true, true, none, false, false, false, false⟩ = false ∧
    istTaetowieren ⟨false, false, none, false, true, true, false⟩ = true ∧
    istTaetowieren ⟨false, false, none, false, true, false, false⟩ = false ∧
    istTaetowieren ⟨false, false, none, false, false, true, false⟩ = false ∧
    istTaetowieren ⟨false, false, none, false, false, false, true⟩ = true := by decide

/-- Der Altfall von 1993: Nachweis und Anzeige bis 30. November 1993, sonst nicht mehr auf Grund des Friseurgewerbes. -/
theorem fusspflege_altfall_anzeige_bis_30_november_1993 :
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨true, true, true, some ⟨1993, 11, 30⟩⟩ = some .nebenrecht ∧
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨true, true, true, some ⟨1993, 12, 1⟩⟩ = some .verboten ∧
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨true, true, true, none⟩ = some .verboten ∧
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨false, true, true, some ⟨1993, 11, 1⟩⟩ = some .verboten ∧
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨true, false, true, some ⟨1993, 11, 1⟩⟩ = some .verboten ∧
    fusspflegeWeiter ⟨2026, 12, 25⟩ ⟨true, true, false, some ⟨1993, 11, 1⟩⟩ = some .verboten := by decide

theorem gas_und_sanitaer :
    gasSanitaer ⟨2026, 12, 25⟩ .gasleitungOderGeraeteanschluss = some .brauchtGewerbe ∧
    gasSanitaer ⟨2026, 12, 25⟩ .trinkNutzwasserleitung = some .brauchtGewerbe ∧
    gasSanitaer ⟨2026, 12, 25⟩ .wasserAblaufImGebaeude = some .brauchtGewerbe ∧
    gasSanitaer ⟨2026, 12, 25⟩ .sanitaereinrichtung = some .brauchtGewerbe ∧
    gasSanitaer ⟨2026, 12, 25⟩ (.reinigungOderMessungBeiGasgeraet true) = some .nebenrecht ∧
    gasSanitaer ⟨2026, 12, 25⟩ (.reinigungOderMessungBeiGasgeraet false) = some .ausDieserStelleNicht ∧
    gasSanitaer ⟨2026, 12, 25⟩ .andere = some .ausDieserStelleNicht := by decide

/-- Holzbau-Meister und Tischler dürfen ohne sehr giftige Gase bekämpfen, mit sehr giftigen nicht. -/
theorem holzschutz_ausnahme_endet_bei_sehr_giftig :
    schaedlingsbekaempfung ⟨2026, 12, 25⟩ (.holzbaumeister true) .giftig = some .keinReglementiertesGewerbe ∧
    schaedlingsbekaempfung ⟨2026, 12, 25⟩ (.holzbaumeister true) .sehrGiftig = some .brauchtGewerbe ∧
    schaedlingsbekaempfung ⟨2026, 12, 25⟩ (.holzbaumeister false) .ohneGiftgas = some .brauchtGewerbe ∧
    schaedlingsbekaempfung ⟨2026, 12, 25⟩ (.bildhauerDrechslerOrgelbauerTischler true) .ohneGiftgas = some .keinReglementiertesGewerbe ∧
    schaedlingsbekaempfung ⟨2026, 12, 25⟩ .anderer .ohneGiftgas = some .brauchtGewerbe := by decide

theorem handwerk_randfaelle :
    brunnenmeisterDarf ⟨2026, 12, 25⟩ (.nebenbauwerk .ja) = some .nebenrecht ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.vervielfaeltigungBilder .ja) = some .brauchtGewerbe ∧
    druckgewerbe ⟨2026, 12, 25⟩ (.vervielfaeltigungBilder .nein) = some .ausDieserStelleNicht ∧
    druckgewerbe ⟨2026, 12, 25⟩ .andere = some .ausDieserStelleNicht ∧
    elektrogewerbe ⟨2026, 12, 25⟩ (.alarmanlage false) = some .ausDieserStelleNicht ∧
    schoenheit ⟨2026, 12, 25⟩ .kosmetik (.ohrlaeppchenStechen false) = some .ausDieserStelleNicht := by decide

/-- Eine Woche ab Dienstag, 5. Jänner 2027, endet am 12. Jänner. -/
theorem verzeichnis_siebenter_tag :
    verzeichnisRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 1, 5⟩ ⟨2027, 1, 12⟩ = some .ja ∧
    verzeichnisRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 1, 5⟩ ⟨2027, 1, 13⟩ = some .nein := by decide +kernel

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem handwerk_fassungsgrenzen_gewo5 :
    (brunnenmeisterDarf ⟨2024, 8, 21⟩ (.silo true true 100)).isSome = false ∧ (brunnenmeisterDarf ⟨2024, 8, 22⟩ (.silo true true 100)).isSome = true ∧
    (baumeisterStattBrunnenmeister ⟨2024, 8, 21⟩ false).isSome = false ∧ (baumeisterStattBrunnenmeister ⟨2024, 8, 22⟩ false).isSome = true ∧
    (brunnenmeisterBezeichnung ⟨2024, 8, 21⟩ true false true).isSome = false ∧ (brunnenmeisterBezeichnung ⟨2024, 8, 22⟩ true false true).isSome = true ∧
    (chemielabor ⟨2008, 2, 26⟩ (.herstellungChemikalien .nein)).isSome = false ∧ (chemielabor ⟨2008, 2, 27⟩ (.herstellungChemikalien .nein)).isSome = true ∧
    (druckgewerbe ⟨2002, 7, 31⟩ .satzherstellung).isSome = false ∧ (druckgewerbe ⟨2002, 8, 1⟩ .satzherstellung).isSome = true ∧
    (druckerVerlag ⟨2002, 7, 31⟩ true true).isSome = false ∧ (druckerVerlag ⟨2002, 8, 1⟩ true true).isSome = true ∧
    (elektrogewerbe ⟨2012, 8, 31⟩ (.installation ⟨2300, 20000, false⟩)).isSome = false ∧ (elektrogewerbe ⟨2012, 9, 1⟩ (.installation ⟨2300, 20000, false⟩)).isSome = true ∧
    (alarmArbeitnehmerZulaessig ⟨2012, 8, 31⟩ .ja .ja).isSome = false ∧ (alarmArbeitnehmerZulaessig ⟨2012, 9, 1⟩ .ja .ja).isSome = true ∧
    (verzeichnisRechtzeitig ⟨2012, 8, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩).isSome = false ∧ (verzeichnisRechtzeitig ⟨2012, 9, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩).isSome = true ∧
    (behoerdeMussMitteilen ⟨2012, 8, 31⟩ true .ja).isSome = false ∧ (behoerdeMussMitteilen ⟨2012, 9, 1⟩ true .ja).isSome = true ∧
    (schoenheit ⟨2022, 10, 31⟩ .friseur .piercenOderTaetowieren).isSome = false ∧ (schoenheit ⟨2022, 11, 1⟩ .friseur .piercenOderTaetowieren).isSome = true ∧
    (fusspflegeWeiter ⟨2022, 10, 31⟩ ⟨true, true, true, some ⟨1993, 11, 30⟩⟩).isSome = false ∧ (fusspflegeWeiter ⟨2022, 11, 1⟩ ⟨true, true, true, some ⟨1993, 11, 30⟩⟩).isSome = true ∧
    (gasSanitaer ⟨2002, 7, 31⟩ .gasleitungOderGeraeteanschluss).isSome = false ∧ (gasSanitaer ⟨2002, 8, 1⟩ .gasleitungOderGeraeteanschluss).isSome = true ∧
    (schaedlingsbekaempfung ⟨2012, 9, 13⟩ (.holzbaumeister true) .giftig).isSome = false ∧ (schaedlingsbekaempfung ⟨2012, 9, 14⟩ (.holzbaumeister true) .giftig).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Handwerk100
