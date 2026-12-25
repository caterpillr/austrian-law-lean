import AustrianLawLean.GewO.Handwerk100
import AustrianLawLean.Grundlagen.Fristende

/-!
# Drogisten, Feuerwerk, Medizinprodukte, Arzneimittel und Gifte (§§ 104, 107, 115, 116 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 104 (`NOR40032611`), § 107 (`NOR40138974`), § 115 (`NOR40096331`), § 116 (`NOR40138976`).

Zitate:
* **§ 104 GewO 1994:**
  * § 104 Abs 1: „Einer Gewerbeberechtigung für das Drogistengewerbe (§ 94 Z 14) bedarf es für den Kleinhandel mit Giften, mit Präparaten, die zur diagnostischen Verwendung ohne Berührung mit dem menschlichen oder tierischen Körper bestimmt sind, mit sterilisiertem Verbandmaterial ausgenommen mit Verbandzeug in Behältern im Sinne des § 102 Abs. 10 des Kraftfahrgesetzes 1967, BGBl. Nr. 267, in der Fassung des Bundesgesetzes BGBl. Nr. 615/1977, und mit Arzneimitteln, sofern deren Abgabe an Letztverbraucher auch außerhalb von Apotheken durch bundesrechtliche Vorschriften gestattet ist.“
  * § 104 Abs 2: „Der Handel mit Futtermitteln, die gemäß den Bestimmungen des Futtermittelgesetzes, BGBl. Nr. 905/1993, in den inländischen Verkehr gebracht werden, ist kein reglementiertes Gewerbe gemäß § 94 Z 14.“
  * § 104 Abs 3 Satz 1: „Gewerbetreibende, die das Gewerbe der Drogisten ausüben, sind berechtigt, die im Abs. 1 genannten Präparate und Arzneimittel, mit denen sie den Kleinhandel betreiben dürfen, abzufüllen und abzupacken.“
  * § 104 Abs 3 Satz 2: „Dies gilt allerdings nur insoweit, als dieses Abfüllen und Abpacken für die Kleinhandelstätigkeit erfolgt.“
  * § 104 Abs 4 Satz 1: „Gewerbetreibende, die das Gewerbe der Drogisten gemäß Abs. 1 ausüben, sind auch zu folgenden Tätigkeiten berechtigt:“
  * § 104 Abs 4 Z 1: „zur Zubereitung und zum Ausschank von Frucht- und Gemüsesäften;“
  * § 104 Abs 4 Z 2: „zur Herstellung von Teemischungen und Hautsalben, denen keine Heilwirkung zukommt und zum Verkauf dieser Produkte ohne Heilanpreisung;“
  * § 104 Abs 4 Z 3: „zu Schminktätigkeiten.“
  * § 104 Abs 5 Satz 1: „Gewerbetreibende, die zur Ausübung des Drogistengewerbes berechtigt sind, dürfen sich bei der Ausübung der ihnen vorbehaltenen Tätigkeiten nur hauptberuflich beschäftigter Personen bedienen, die die persönliche und fachliche Eignung zur Erfüllung ihrer jeweiligen Tätigkeiten besitzen; als persönlich und fachlich geeignet zur Erfüllung ihrer Tätigkeiten sind bei der Ausübung der im Abs. 1 genannten Tätigkeiten nur solche Personen anzusehen, die die Lehrabschlussprüfung im Lehrberuf Drogist erfolgreich abgelegt oder die Studienrichtung Pharmazie an einer inländischen Universität oder eine Schule erfolgreich abgeschlossen haben, in der eine mit der Ausbildung im Lehrberuf Drogist gleichwertige Vermittlung einschlägiger Fertigkeiten und Kenntnisse erfolgt.“
  * § 104 Abs 5 Satz 2: „Wird das Drogistengewerbe in eingeschränktem Umfang ausgeübt, besitzen auch Personen die persönliche und fachliche Eignung zur Erfüllung der Tätigkeiten, die der eingeschränkten Ausübung des Drogistengewerbes entsprechen, die eine Schule erfolgreich abgeschlossen haben, in der eine für die Ausführung dieser Tätigkeiten ausreichende Ausbildung vermittelt wird.“
  * § 104 Abs 5 Satz 3: „Der Ausbildung von Lehrlingen im Rahmen der Bestimmungen des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969, steht dieses Gebot nicht entgegen.“
* **§ 107 GewO 1994:**
  * § 107 Abs 1: „Einer Gewerbeberechtigung für das Gewerbe der Pyrotechnikunternehmen (§ 94 Z 18) bedarf es für die Erzeugung von pyrotechnischen Artikeln und den Handel mit pyrotechnischen Artikeln.“
  * § 107 Abs 2: „Keiner Gewerbeberechtigung für das Gewerbe der Pyrotechnikunternehmen bedarf es für den Handel mit pyrotechnischen Scherzartikeln, die bei widmungsgemäßer Verwendung keinen Schaden anzurichten geeignet sind (harmlose pyrotechnische Scherzartikel).“
  * § 107 Abs 3 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit hat im Einvernehmen mit dem Bundesminister für Inneres durch Verordnung jene pyrotechnischen Scherzartikel zu bezeichnen, auf die wegen ihrer Beschaffenheit insbesondere im Hinblick auf die in ihren Sätzen enthaltene Energie die im Abs. 2 angeführten Umstände zutreffen.“
  * § 107 Abs 5 Satz 1: „Die Erteilung einer Gewerbeberechtigung für das Gewerbe der Pyrotechnikunternehmen erfordert zusätzlich zur Überprüfung der Zuverlässigkeit (§ 95), dass die Gewerbeausübung vom Standpunkt der Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit keinen Bedenken begegnet.“
  * § 107 Abs 5 Satz 2: „Im Anmeldungsverfahren (§ 339) ist die örtlich zuständige Landespolizeidirektion zur Frage des Vorliegens der im ersten Satz genannten Voraussetzungen zu hören.“
  * § 107 Abs 6 Satz 1: „Hat der Inhaber einer Gewerbeberechtigung für das Gewerbe der Pyrotechnikunternehmen Anzeigen über die Ausübung des Gewerbes in einer weiteren Betriebsstätte oder die Verlegung des Betriebes in einen anderen Standort oder die Verlegung des Betriebes einer weiteren Betriebsstätte in einen anderen Standort erstattet, so hat die Behörde dies mit Bescheid zur Kenntnis zu nehmen oder bei Nichtzutreffen der Voraussetzungen gemäß Abs. 5 die Gewerbeausübung im neuen Standort zu untersagen.“
  * § 107 Abs 6 Satz 2: „Der Gewerbetreibende darf mit der Ausübung des Gewerbes im neuen Standort mit Rechtskraft des Bescheides, der die Anzeige zur Kenntnis nimmt, beginnen.“
  * § 107 Abs 6 Satz 3: „Im Anzeigeverfahren ist Abs. 5 anzuwenden.“
* **§ 115 GewO 1994:**
  * § 115 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit kann durch Verordnung im Einvernehmen mit dem Bundesminister für Gesundheit, Familie und Jugend festlegen, dass der Handel mit und die Vermietung von Medizinprodukten nicht dem reglementierten Gewerbe gemäß § 94 Z 33 vorbehalten ist, wenn nach der Eigenart der betreffenden Medizinprodukte zu erwarten ist, dass sie bei ihrer bestimmungsgemäßen Verwendung keine Auswirkungen auf die Gesundheit des Verwenders haben.“
  * § 115 Satz 2: „Ebenso kann der Bundesminister für Wirtschaft und Arbeit durch Verordnung im Einvernehmen mit dem Bundesminister für Gesundheit, Familie und Jugend bestimmte Medizinprodukte bezeichnen, deren Verkauf dem Handel mit und der Vermietung von Medizinprodukten und den Drogisten vorbehalten ist.“
* **§ 116 GewO 1994:**
  * § 116 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Herstellung von Arzneimitteln und Giften und Großhandel mit Arzneimitteln und Giften (§ 94 Z 32) bedarf es für“
  * § 116 Abs 1 Z 1: „die Herstellung, Abfüllung oder Abpackung von Arzneimitteln;“
  * § 116 Abs 1 Z 2: „die Herstellung, Abfüllung oder Abpackung von Präparaten, die zur diagnostischen Verwendung ohne Berührung mit dem menschlichen oder tierischen Körper bestimmt sind;“
  * § 116 Abs 1 Z 3: „die Sterilisierung von Verbandmaterial und die Imprägnierung von Verbandmaterial mit Arzneimitteln;“
  * § 116 Abs 1 Z 4: „die Herstellung, Abfüllung oder Abpackung von Blutkonserven und Blutderivaten;“
  * § 116 Abs 1 Z 5: „den Großhandel mit Arzneimitteln, mit Präparaten, die zur diagnostischen Verwendung ohne Berührung mit dem menschlichen oder tierischen Körper bestimmt sind und mit sterilisiertem Verbandmaterial;“
  * § 116 Abs 1 Z 6: „die Herstellung von Giften;“
  * § 116 Abs 1 Z 7: „den Großhandel mit Giften.“
  * § 116 Abs 2: „Die Herstellung, Abfüllung oder Abpackung von Futtermitteln, die gemäß den Bestimmungen des Futtermittelgesetzes, BGBl. Nr. 905/1993, in den inländischen Verkehr gebracht werden, ist kein reglementiertes Gewerbe gemäß § 94 Abs. 1 Z 32.“
  * § 116 Abs 3: „Gewerbetreibende, die zur Herstellung von Arzneimitteln oder von Blutkonserven und Blutderivaten berechtigt sind (Abs. 1 Z 1 und 4), sind auch berechtigt, medizinische Injektionsspritzen und Infusionsgeräte zu sterilisieren.“
  * § 116 Abs 4: „Gewerbetreibende, die zur Ausübung des Großhandels gemäß Abs. 1 Z 5 berechtigt sind, sind auch zum Abfüllen und Abpacken von Arzneimitteln, zum Abfüllen und Abpacken von im Abs. 1 Z 2 genannten Präparaten sowie zum Großhandel mit Giften berechtigt.“
  * § 116 Abs 5: „Gewerbetreibende, die zur Herstellung von Arzneimitteln oder zur Herstellung von Präparaten gemäß Abs. 1 Z 2 oder zum Großhandel gemäß Abs. 1 Z 5 berechtigt sind, dürfen zur Ausübung von Tätigkeiten, für die eine besondere Bewilligung nach den suchtgiftrechtlichen Vorschriften erforderlich ist, nur Arbeitnehmer verwenden, die eigenberechtigt sind und die für diese Verwendung erforderliche Zuverlässigkeit und Eignung besitzen.“
  * § 116 Abs 6 Satz 1: „Die im Abs. 5 genannten Gewerbetreibenden sind verpflichtet, der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, der Landespolizeidirektion, als Sicherheitsbehörde ein Verzeichnis aller Personen, deren Verwendung für die im Abs. 5 genannten Tätigkeiten in Aussicht genommen ist, spätestens zwei Wochen vor dem Beginn ihrer Verwendung vorzulegen; jede beabsichtigte Änderung hinsichtlich der für die im Abs. 5 genannten Tätigkeiten verwendeten Personen ist ebenfalls dieser Behörde spätestens zwei Wochen vor dem Beginn ihrer Verwendung anzuzeigen.“
  * § 116 Abs 6 Satz 2: „Das Verzeichnis oder die Anzeigen von Änderungen dieses Verzeichnisses haben neben dem Vor- und Familiennamen der betreffenden Person auch deren Geburtsdatum, Geburtsort, Staatsangehörigkeit und Unterkunft (Wohnung) zu enthalten.“
  * § 116 Abs 7: „Ist auf Grund bestimmter Tatsachen die Zuverlässigkeit einer gemäß Abs. 6 bekannt gegebenen Person nicht gegeben, so hat die Sicherheitsbehörde dem Gewerbetreibenden ohne unnötigen Aufschub schriftlich mitzuteilen, dass der Betroffene die erforderliche Zuverlässigkeit nicht besitzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die §§ 104, 107, 115 und 116 wurden nicht in der Rechtsprechung abgefragt.

## Befunde

* **Harmlose Feuerwerksscherzartikel darf man ohne Pyrotechnikgewerbe verkaufen (`pyrotechnik_und_scherzartikel`).** Eine Gewerbeberechtigung für Pyrotechnik gibt es nur, wenn der Bewerber zuverlässig ist und nichts aus Sicht von Ruhe, Ordnung und Sicherheit dagegen spricht; die Behörde hört dazu die Landespolizeidirektion.
* **Arzneimittel, Diagnostika, Blut und Gifte herzustellen oder damit im Großhandel zu handeln ist vorbehalten (`arznei_vorbehalt_und_zusatzrechte`).**
* **Suchtgiftpersonal muss zwei Wochen vor dem ersten Einsatz gemeldet sein (`suchtgift_verzeichnis_zwei_wochen_vorher`).**
* **Drogisten dürfen Säfte ausschenken, Tees ohne Heilwirkung mischen und schminken (`drogist_nebenrechte`).**

## Annahmen

* Die Verordnung nach § 107 Abs 3 (welche Scherzartikel harmlos sind) ist eine Wertung.
* § 116 Abs 5 und 6: Für die übrigen Berechtigungen und Tätigkeiten sagen die Sätze nichts; die Funktion antwortet dort `none`.
* Die Frist des § 116 Abs 6 ist eine zurückberechnete Verfahrensfrist an eine Behörde; ob ein freier Tag sie vorverlegt, ist offen.

## Nicht modelliert

* @nicht-modelliert 10007517/p107/abs3/satz1: Verordnungsermächtigung (harmlose pyrotechnische Scherzartikel) samt Anmerkung zum aufgehobenen Abs 4.
* @nicht-modelliert 10007517/p107/abs3/satz2: Verordnungsermächtigung (harmlose pyrotechnische Scherzartikel) samt Anmerkung zum aufgehobenen Abs 4.
* @nicht-modelliert 10007517/p115/t1/satz1: Verordnungsermächtigung zu Medizinprodukten.
* @nicht-modelliert 10007517/p115/t1/satz2: Verordnungsermächtigung zu Medizinprodukten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104, 107, 115, 116 GewO | `pyrotechnik_und_scherzartikel`, `arznei_vorbehalt_und_zusatzrechte`, `drogist_nebenrechte`, `suchtgift_verzeichnis_zwei_wochen_vorher`

namespace AustrianLawLean.GewO.GesundheitGift104

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Handwerk100 (Berechtigung Personenangaben angabenVollstaendig)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def fassung104 : Datum := ⟨2002, 8, 1⟩
def fassung107 : Datum := ⟨2012, 9, 1⟩
def fassung116 : Datum := ⟨2012, 9, 1⟩

/-! ## § 104: Drogisten -/

inductive Drogistenware where
  /-- Gifte, diagnostische Präparate ohne Körperberührung, sterilisiertes Verbandmaterial (ohne Verbandzeug nach KFG). -/
  | giftDiagnostikumVerbandmaterial
  | verbandzeugImKfzBehaelter
  /-- Arzneimittel, deren Abgabe außerhalb von Apotheken bundesrechtlich gestattet ist (sonst nicht). -/
  | arzneimittel (abgabeAusserhalbApothekenGestattet : Wertung)
  /-- Futtermittel nach dem Futtermittelgesetz. -/
  | futtermittel
  | andereWare
  deriving Repr

/-- **§ 104 Abs 1 und 2:** Braucht der Kleinhandel das Drogistengewerbe? Die Stelle erfasst den Kleinhandel.

    @key 10007517/p104/abs1
    @key 10007517/p104/abs2 -/
def drogistenKleinhandel (tag : Datum) (w : Drogistenware) : Option Berechtigung :=
  seit fassung104 tag (match w with
    | .giftDiagnostikumVerbandmaterial => .brauchtGewerbe
    | .verbandzeugImKfzBehaelter => .ausDieserStelleNicht
    | .arzneimittel g => .aus g .brauchtGewerbe .ausDieserStelleNicht
    | .futtermittel => .keinReglementiertesGewerbe
    | .andereWare => .ausDieserStelleNicht)

inductive Drogistenrecht where
  /-- Abfüllen und Abpacken der Abs-1-Präparate und -Arzneimittel; `fuerKleinhandel`: für die eigene Kleinhandelstätigkeit. -/
  | abfuellen (fuerKleinhandel : Bool)
  | saftZubereitenAusschenken
  /-- Teemischungen und Hautsalben herstellen und verkaufen; ohne Heilwirkung, ohne Heilanpreisung. -/
  | teeSalbe (keineHeilwirkung ohneHeilanpreisung : Bool)
  | schminken
  deriving DecidableEq, Repr

/-- **§ 104 Abs 3 und 4:** Nebenrechte der Drogisten.

    @key 10007517/p104/abs3/satz1
    @key 10007517/p104/abs3/satz2
    @key 10007517/p104/abs4/satz1
    @key 10007517/p104/abs4/z1
    @key 10007517/p104/abs4/z2
    @key 10007517/p104/abs4/z3 -/
def drogistNebenrecht (tag : Datum) (r : Drogistenrecht) : Option Berechtigung :=
  seit fassung104 tag (match r with
    | .abfuellen f => if f then .nebenrecht else .ausDieserStelleNicht
    | .saftZubereitenAusschenken => .nebenrecht
    | .teeSalbe k o => if k && o then .nebenrecht else .ausDieserStelleNicht
    | .schminken => .nebenrecht)

/-- Ausbildung der Person, deren sich der Drogist bedient. -/
structure Drogistenperson where
  hauptberuflich : Bool
  persoenlichGeeignet : Wertung
  lehrabschlussDrogist : Bool
  pharmazieInland : Bool
  /-- Schule, die Lehrberuf-gleichwertige Kenntnisse vermittelt. -/
  gleichwertigeSchule : Bool
  /-- Schule mit für die eingeschränkte Ausübung ausreichender Ausbildung. -/
  schuleReichtFuerEingeschraenkte : Bool
  /-- Lehrling im Rahmen des Berufsausbildungsgesetzes. -/
  lehrling : Bool
  deriving Repr

/-- **§ 104 Abs 5:** Darf sich der Drogist der Person bei den vorbehaltenen Tätigkeiten bedienen? Lehrlinge: Die Ausbildung steht nicht entgegen.
    Für die Tätigkeiten des Abs 1 zählen nur Lehrabschlussprüfung, Pharmaziestudium oder gleichwertige Schule; bei eingeschränkter Ausübung auch
    die ausreichende Schule.

    @key 10007517/p104/abs5/satz1
    @key 10007517/p104/abs5/satz2
    @key 10007517/p104/abs5/satz3 -/
def drogistenpersonZulaessig (tag : Datum) (eingeschraenkteAusuebung : Bool) (p : Drogistenperson) : Option Wertung :=
  seit fassung104 tag (
    if p.lehrling then .ja
    else
      let fachlich : Bool := p.lehrabschlussDrogist || p.pharmazieInland || p.gleichwertigeSchule ||
        (eingeschraenkteAusuebung && p.schuleReichtFuerEingeschraenkte)
      Wertung.und (Wertung.ofBool (p.hauptberuflich && fachlich)) p.persoenlichGeeignet)

/-! ## § 107: Pyrotechnik -/

inductive Pyrotechnik where
  | erzeugung
  | handel
  /-- Handel mit Scherzartikeln; `harmlos`: bei widmungsgemäßer Verwendung nicht geeignet, Schaden anzurichten. -/
  | handelScherzartikel (harmlos : Wertung)
  deriving Repr

/-- **§ 107 Abs 1 und 2:** Braucht es das Gewerbe der Pyrotechnikunternehmen? Harmlose Scherzartikel nicht. Die Verordnung nach Abs 3 bezeichnet die
    harmlosen Artikel; sie ist hier eine Wertung.

    @key 10007517/p107/abs1
    @key 10007517/p107/abs2 -/
def pyrotechnikgewerbe (tag : Datum) (p : Pyrotechnik) : Option Berechtigung :=
  seit fassung107 tag (match p with
    | .erzeugung => .brauchtGewerbe
    | .handel => .brauchtGewerbe
    | .handelScherzartikel h => .aus h .keinReglementiertesGewerbe .brauchtGewerbe)

/-- **§ 107 Abs 5 Satz 1:** Darf die Gewerbeberechtigung erteilt werden? Zur Zuverlässigkeit (§ 95) kommt: keine Bedenken für öffentliche Ruhe,
    Ordnung und Sicherheit.

    @key 10007517/p107/abs5/satz1 -/
def pyrotechnikBerechtigungErteilbar (tag : Datum) (zuverlaessig : Wertung) (bedenkenRuheOrdnungSicherheit : Wertung) : Option Wertung :=
  seit fassung107 tag (Wertung.und zuverlaessig (Wertung.nicht bedenkenRuheOrdnungSicherheit))

/-- **§ 107 Abs 5 Satz 2 und Abs 6 Satz 3:** Verletzt die Behörde die Pflicht, die Landespolizeidirektion zu hören? Im Anmeldungsverfahren (§ 339)
    und im Anzeigeverfahren zum neuen Standort. Die Stelle ordnet nur die Anhörung an; eine Rechtsfolge für die Berechtigung nennt sie nicht.

    @key 10007517/p107/abs5/satz2 -/
def pyrotechnikAnhoerungFehlt (tag : Datum) (anmeldeOderAnzeigeverfahren landespolizeidirektionGehoert : Bool) : Option Bool :=
  seit fassung107 tag (anmeldeOderAnzeigeverfahren && !landespolizeidirektionGehoert)

/-- Was die Behörde bei einer Anzeige zum neuen Standort tut (§ 107 Abs 6). -/
inductive Standortbescheid where
  | zurKenntnis
  | untersagen
  | offen
  deriving DecidableEq, Repr

/-- **§ 107 Abs 6 Satz 1 und 3:** Bescheid über die Anzeige weiterer Betriebsstätte oder Verlegung: Kenntnisnahme, sonst Untersagung; maßgeblich die
    Voraussetzungen des Abs 5.

    @key 10007517/p107/abs6/satz1
    @key 10007517/p107/abs6/satz3 -/
def standortBescheid (tag : Datum) (voraussetzungenAbs5 : Wertung) : Option Standortbescheid :=
  seit fassung107 tag (match voraussetzungenAbs5 with | .ja => .zurKenntnis | .nein => .untersagen | .offen => .offen)

/-- **§ 107 Abs 6 Satz 2:** Darf am neuen Standort begonnen werden? Erst mit Rechtskraft des Kenntnisnahme-Bescheids.

    @key 10007517/p107/abs6/satz2 -/
def neuerStandortBeginnErlaubt (tag : Datum) (bescheidZurKenntnis : Bool) (rechtskraeftig : Bool) : Option Bool :=
  seit fassung107 tag (bescheidZurKenntnis && rechtskraeftig)

/-! ## § 116: Arzneimittel und Gifte -/

inductive Arzneitaetigkeit where
  | herstellungAbfuellungArzneimittel
  | herstellungAbfuellungDiagnostikum
  | sterilisierungImpraegnierungVerbandmaterial
  | herstellungAbfuellungBlut
  | grosshandelArzneiDiagnostikumVerband
  | herstellungGifte
  | grosshandelGifte
  /-- Herstellung, Abfüllung oder Abpackung von Futtermitteln nach dem Futtermittelgesetz. -/
  | futtermittel
  | andere
  deriving DecidableEq, Repr

/-- **§ 116 Abs 1 und 2:** Braucht es das Gewerbe der Herstellung und des Großhandels von Arzneimitteln und Giften?

    @key 10007517/p116/abs1/satz1
    @key 10007517/p116/abs1/z1
    @key 10007517/p116/abs1/z2
    @key 10007517/p116/abs1/z3
    @key 10007517/p116/abs1/z4
    @key 10007517/p116/abs1/z5
    @key 10007517/p116/abs1/z6
    @key 10007517/p116/abs1/z7
    @key 10007517/p116/abs2 -/
def arzneiGewerbe (tag : Datum) (a : Arzneitaetigkeit) : Option Berechtigung :=
  seit fassung116 tag (match a with
    | .futtermittel => .keinReglementiertesGewerbe
    | .andere => .ausDieserStelleNicht
    | _ => .brauchtGewerbe)

/-- Wofür die Berechtigung nach § 116 Abs 1 besteht. -/
inductive Arzneiberechtigung where
  | z1Arzneimittel
  | z4Blut
  | z2Diagnostikum
  | z5Grosshandel
  | andere
  deriving DecidableEq, Repr

inductive Arzneinebentaetigkeit where
  | injektionsgeraeteSterilisieren
  | abfuellenArzneimittel
  | abfuellenDiagnostikum
  | grosshandelGifte
  deriving DecidableEq, Repr

/-- **§ 116 Abs 3 und 4:** Zusatzrechte der Berechtigten nach Abs 1 Z 1, 4 und 5.

    @key 10007517/p116/abs3
    @key 10007517/p116/abs4 -/
def arzneiNebenrecht (tag : Datum) (b : Arzneiberechtigung) (t : Arzneinebentaetigkeit) : Option Berechtigung :=
  seit fassung116 tag (match b, t with
    | .z1Arzneimittel, .injektionsgeraeteSterilisieren => .nebenrecht
    | .z4Blut, .injektionsgeraeteSterilisieren => .nebenrecht
    | .z5Grosshandel, .abfuellenArzneimittel => .nebenrecht
    | .z5Grosshandel, .abfuellenDiagnostikum => .nebenrecht
    | .z5Grosshandel, .grosshandelGifte => .nebenrecht
    | _, _ => .ausDieserStelleNicht)

/-- Der Gewerbetreibende ist in § 116 Abs 5 genannt: Hersteller von Arzneimitteln oder Präparaten nach Z 2 oder Großhändler nach Z 5. -/
def inAbs5Genannt : Arzneiberechtigung → Bool
  | .z1Arzneimittel => true
  | .z2Diagnostikum => true
  | .z5Grosshandel => true
  | _ => false

/-- **§ 116 Abs 5:** Darf der Arbeitnehmer für suchtgiftbewilligungspflichtige Tätigkeiten verwendet werden? Eigenberechtigt, zuverlässig, geeignet.
    Für andere Berechtigungen und andere Tätigkeiten sagt der Satz nichts (`none`).

    @key 10007517/p116/abs5 -/
def suchtgiftPersonZulaessig (tag : Datum) (b : Arzneiberechtigung) (bewilligungspflichtigeTaetigkeit eigenberechtigt : Bool)
    (zuverlaessig geeignet : Wertung) : Option Wertung :=
  if inAbs5Genannt b && bewilligungspflichtigeTaetigkeit then
    seit fassung116 tag (Wertung.und (Wertung.ofBool eigenberechtigt) (Wertung.und zuverlaessig geeignet))
  else none

/-- **§ 116 Abs 6 Satz 1:** Vorlage des Verzeichnisses (und jede Änderung) spätestens zwei Wochen vor Beginn der Verwendung an die
    Bezirksverwaltungsbehörde oder Landespolizeidirektion. Zurückberechnete Frist an eine Verwaltungsbehörde: offen, ob ein freier Tag vorverlegt.

    @key 10007517/p116/abs6/satz1 -/
def suchtgiftVerzeichnisRechtzeitig (tag beginnVerwendung vorlage : Datum) : Option Wertung :=
  seit fassung116 tag (
    (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginnVerwendung.toTag - 14)).rechtzeitig vorlage.toTag)

/-- **§ 116 Abs 6 Satz 2:** Sind die Angaben je Person vollständig (dieselben wie in § 106 Abs 5 Satz 2)?

    @key 10007517/p116/abs6/satz2 -/
def suchtgiftAngabenVollstaendig (tag : Datum) (a : Personenangaben) : Option Bool :=
  seit fassung116 tag (angabenVollstaendig a)

/-- **§ 116 Abs 7:** Schriftliche Mitteilung ohne unnötigen Aufschub, wenn die Zuverlässigkeit einer nach Abs 6 bekannt gegebenen Person auf Grund
    bestimmter Tatsachen fehlt.

    @key 10007517/p116/abs7 -/
def sicherheitsbehoerdeMussMitteilen (tag : Datum) (nachAbs6BekanntGegeben : Bool) (tatsachenGegenZuverlaessigkeit : Wertung) : Option Wertung :=
  seit fassung116 tag (Wertung.und (Wertung.ofBool nachAbs6BekanntGegeben) tatsachenGegenZuverlaessigkeit)

/-! ## Sätze -/

theorem drogist_vorbehalt :
    drogistenKleinhandel ⟨2026, 12, 25⟩ .giftDiagnostikumVerbandmaterial = some .brauchtGewerbe ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ .verbandzeugImKfzBehaelter = some .ausDieserStelleNicht ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ (.arzneimittel .ja) = some .brauchtGewerbe ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ (.arzneimittel .nein) = some .ausDieserStelleNicht ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ (.arzneimittel .offen) = some .offen ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ .andereWare = some .ausDieserStelleNicht ∧
    drogistenKleinhandel ⟨2026, 12, 25⟩ .futtermittel = some .keinReglementiertesGewerbe := by decide

theorem drogist_nebenrechte :
    drogistNebenrecht ⟨2026, 12, 25⟩ (.abfuellen true) = some .nebenrecht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ (.abfuellen false) = some .ausDieserStelleNicht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ .saftZubereitenAusschenken = some .nebenrecht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ (.teeSalbe true true) = some .nebenrecht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ (.teeSalbe false true) = some .ausDieserStelleNicht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ (.teeSalbe true false) = some .ausDieserStelleNicht ∧
    drogistNebenrecht ⟨2026, 12, 25⟩ .schminken = some .nebenrecht := by decide

theorem drogist_personal :
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨true, .ja, true, false, false, false, false⟩ = some .ja ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨true, .ja, false, true, false, false, false⟩ = some .ja ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨true, .ja, false, false, true, false, false⟩ = some .ja ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨true, .ja, false, false, false, true, false⟩ = some .nein ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ true ⟨true, .ja, false, false, false, true, false⟩ = some .ja ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨false, .ja, true, false, false, false, false⟩ = some .nein ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨true, .nein, true, false, false, false, false⟩ = some .nein ∧
    drogistenpersonZulaessig ⟨2026, 12, 25⟩ false ⟨false, .nein, false, false, false, false, true⟩ = some .ja := by decide

theorem pyrotechnik_und_scherzartikel :
    pyrotechnikgewerbe ⟨2026, 12, 25⟩ .erzeugung = some .brauchtGewerbe ∧ pyrotechnikgewerbe ⟨2026, 12, 25⟩ .handel = some .brauchtGewerbe ∧
    pyrotechnikgewerbe ⟨2026, 12, 25⟩ (.handelScherzartikel .ja) = some .keinReglementiertesGewerbe ∧
    pyrotechnikgewerbe ⟨2026, 12, 25⟩ (.handelScherzartikel .nein) = some .brauchtGewerbe ∧
    pyrotechnikgewerbe ⟨2026, 12, 25⟩ (.handelScherzartikel .offen) = some .offen ∧
    pyrotechnikBerechtigungErteilbar ⟨2026, 12, 25⟩ .ja .nein = some .ja ∧
    pyrotechnikBerechtigungErteilbar ⟨2026, 12, 25⟩ .ja .ja = some .nein ∧
    pyrotechnikBerechtigungErteilbar ⟨2026, 12, 25⟩ .nein .nein = some .nein ∧
    pyrotechnikAnhoerungFehlt ⟨2026, 12, 25⟩ true false = some true ∧ pyrotechnikAnhoerungFehlt ⟨2026, 12, 25⟩ true true = some false ∧
    pyrotechnikAnhoerungFehlt ⟨2026, 12, 25⟩ false false = some false := by decide

theorem pyrotechnik_neuer_standort :
    standortBescheid ⟨2026, 12, 25⟩ .ja = some .zurKenntnis ∧ standortBescheid ⟨2026, 12, 25⟩ .nein = some .untersagen ∧
    standortBescheid ⟨2026, 12, 25⟩ .offen = some .offen ∧
    neuerStandortBeginnErlaubt ⟨2026, 12, 25⟩ true true = some true ∧ neuerStandortBeginnErlaubt ⟨2026, 12, 25⟩ true false = some false ∧
    neuerStandortBeginnErlaubt ⟨2026, 12, 25⟩ false true = some false := by decide

theorem arznei_vorbehalt_und_zusatzrechte :
    arzneiGewerbe ⟨2026, 12, 25⟩ .herstellungGifte = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .herstellungAbfuellungArzneimittel = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .herstellungAbfuellungDiagnostikum = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .sterilisierungImpraegnierungVerbandmaterial = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .herstellungAbfuellungBlut = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .grosshandelArzneiDiagnostikumVerband = some .brauchtGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .grosshandelGifte = some .brauchtGewerbe ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z1Arzneimittel .abfuellenArzneimittel = some .ausDieserStelleNicht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z5Grosshandel .injektionsgeraeteSterilisieren = some .ausDieserStelleNicht ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .futtermittel = some .keinReglementiertesGewerbe ∧
    arzneiGewerbe ⟨2026, 12, 25⟩ .andere = some .ausDieserStelleNicht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z1Arzneimittel .injektionsgeraeteSterilisieren = some .nebenrecht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z4Blut .injektionsgeraeteSterilisieren = some .nebenrecht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z5Grosshandel .abfuellenArzneimittel = some .nebenrecht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z5Grosshandel .abfuellenDiagnostikum = some .nebenrecht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z5Grosshandel .grosshandelGifte = some .nebenrecht ∧
    arzneiNebenrecht ⟨2026, 12, 25⟩ .z2Diagnostikum .injektionsgeraeteSterilisieren = some .ausDieserStelleNicht := by decide

theorem suchtgift_personal :
    suchtgiftPersonZulaessig ⟨2026, 12, 25⟩ .z1Arzneimittel true true .ja .ja = some .ja ∧
    suchtgiftPersonZulaessig ⟨2026, 12, 25⟩ .z2Diagnostikum true true .ja .nein = some .nein ∧
    suchtgiftPersonZulaessig ⟨2026, 12, 25⟩ .z5Grosshandel true false .ja .ja = some .nein ∧
    suchtgiftPersonZulaessig ⟨2026, 12, 25⟩ .z4Blut true true .ja .ja = none ∧
    suchtgiftPersonZulaessig ⟨2026, 12, 25⟩ .z1Arzneimittel false true .ja .ja = none ∧
    suchtgiftAngabenVollstaendig ⟨2026, 12, 25⟩ ⟨true, true, true, true, false⟩ = some false ∧
    sicherheitsbehoerdeMussMitteilen ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    sicherheitsbehoerdeMussMitteilen ⟨2026, 12, 25⟩ false .ja = some .nein := by decide

/-- Zwei Wochen vor dem 18. Jänner 2027 ist der 4. Jänner 2027 (Montag): rechtzeitig; der 5. Jänner zu spät. -/
theorem suchtgift_verzeichnis_zwei_wochen_vorher :
    suchtgiftVerzeichnisRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    suchtgiftVerzeichnisRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 5⟩ = some .nein := by decide +kernel

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem gesundheit_gift_fassungsgrenzen_gewo5 :
    (drogistenKleinhandel ⟨2002, 7, 31⟩ .giftDiagnostikumVerbandmaterial).isSome = false ∧ (drogistenKleinhandel ⟨2002, 8, 1⟩ .giftDiagnostikumVerbandmaterial).isSome = true ∧
    (drogistNebenrecht ⟨2002, 7, 31⟩ (.abfuellen true)).isSome = false ∧ (drogistNebenrecht ⟨2002, 8, 1⟩ (.abfuellen true)).isSome = true ∧
    (drogistenpersonZulaessig ⟨2002, 7, 31⟩ false ⟨true, .ja, true, false, false, false, false⟩).isSome = false ∧ (drogistenpersonZulaessig ⟨2002, 8, 1⟩ false ⟨true, .ja, true, false, false, false, false⟩).isSome = true ∧
    (pyrotechnikgewerbe ⟨2012, 8, 31⟩ .erzeugung).isSome = false ∧ (pyrotechnikgewerbe ⟨2012, 9, 1⟩ .erzeugung).isSome = true ∧
    (pyrotechnikBerechtigungErteilbar ⟨2012, 8, 31⟩ .ja .nein).isSome = false ∧ (pyrotechnikBerechtigungErteilbar ⟨2012, 9, 1⟩ .ja .nein).isSome = true ∧
    (pyrotechnikAnhoerungFehlt ⟨2012, 8, 31⟩ true false).isSome = false ∧ (pyrotechnikAnhoerungFehlt ⟨2012, 9, 1⟩ true false).isSome = true ∧
    (standortBescheid ⟨2012, 8, 31⟩ .ja).isSome = false ∧ (standortBescheid ⟨2012, 9, 1⟩ .ja).isSome = true ∧
    (neuerStandortBeginnErlaubt ⟨2012, 8, 31⟩ true true).isSome = false ∧ (neuerStandortBeginnErlaubt ⟨2012, 9, 1⟩ true true).isSome = true ∧
    (arzneiGewerbe ⟨2012, 8, 31⟩ .herstellungGifte).isSome = false ∧ (arzneiGewerbe ⟨2012, 9, 1⟩ .herstellungGifte).isSome = true ∧
    (arzneiNebenrecht ⟨2012, 8, 31⟩ .z1Arzneimittel .injektionsgeraeteSterilisieren).isSome = false ∧ (arzneiNebenrecht ⟨2012, 9, 1⟩ .z1Arzneimittel .injektionsgeraeteSterilisieren).isSome = true ∧
    (suchtgiftPersonZulaessig ⟨2012, 8, 31⟩ .z1Arzneimittel true true .ja .ja).isSome = false ∧ (suchtgiftPersonZulaessig ⟨2012, 9, 1⟩ .z1Arzneimittel true true .ja .ja).isSome = true ∧
    (suchtgiftVerzeichnisRechtzeitig ⟨2012, 8, 31⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 4⟩).isSome = false ∧ (suchtgiftVerzeichnisRechtzeitig ⟨2012, 9, 1⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 4⟩).isSome = true ∧
    (suchtgiftAngabenVollstaendig ⟨2012, 8, 31⟩ ⟨true, true, true, true, false⟩).isSome = false ∧ (suchtgiftAngabenVollstaendig ⟨2012, 9, 1⟩ ⟨true, true, true, true, false⟩).isSome = true ∧
    (sicherheitsbehoerdeMussMitteilen ⟨2012, 8, 31⟩ true .ja).isSome = false ∧ (sicherheitsbehoerdeMussMitteilen ⟨2012, 9, 1⟩ true .ja).isSome = true := by decide +kernel

end AustrianLawLean.GewO.GesundheitGift104
