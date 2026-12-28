import AustrianLawLean.FSG.Anhaenger2
import AustrianLawLean.FSG.Gueltigkeit17a
import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Moped18
import AustrianLawLean.FSG.Stichtag

/-!
# Die Zahlencodes im Führerschein (§§ 1 bis 5 FSG-DV)

Was die Codes bedeuten, ob ein Code einer Fahrt entgegensteht, was eingetragen wird und was die Verlängerung kostet. Ob ein Verstoß strafbar ist, richtet sich nach dem FSG (§ 8 Abs 4, § 37), nicht nach diesem Modul.

**Befund:** § 3 Abs 3 schreibt bei der Klasse C das Datum des 21. und bei D das des 24. Geburtstags vor; § 6 FSG kennt aber niedrigere Mindestalter mit Grundqualifikation (`fsgdv_spalte10_ausnahme_offen`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 1 (`NOR40274490`), § 2 (`NOR40264487`), § 3 (`NOR40191224`), § 4 (`NOR40264488`), § 5 (`NOR40146655`), § 16 (`NOR40274495`), Anlagen 1 bis 3 (`NOR40156576`,
`NOR40264495`, `NOR40264496`) FSG-DV, Gesetzesnummer `10012724`. Frühere Fassung: § 4 (`NOR40223502`, 1. 7. 2020 bis 31. 7. 2024). Die Codes und ihre Wirkung rechnet das Modell ab dem 1. August 2024, davor `offen`.

§ 2 Abs 5: „Wird die Lenkberechtigung unter einer Auflage, Befristung oder Beschränkung erteilt, sind die Zahlencodes 01 bis 69 sowie 73 bis 79 zu verwenden.“

§ 2 Abs 6: „Wird einer Person ein Führerschein ausgehändigt, in dem ein oder mehrere der in Abs. 3 oder 4 genannten Zahlencodes vermerkt sind, so ist ihr deren Bedeutung in einem Merkblatt zur Kenntnis zu bringen.“

§ 3 Abs 2 (Satz 2): „Bei der Erteilung der Klasse A1, A2 oder A sind jeweils auch die Klasse AM sowie die Motorradklassen mit dem geringeren Berechtigungsumfang einzutragen.“

§ 4: „Im Fall der Verlängerung der Lenkberechtigung hat der Führerscheinbesitzer einen Kostenbeitrag in der Höhe von 16 Euro an die Behörde zu leisten.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH und LVwG zur Norm „FSG-DV 1997 §2“ (7 und 9 Treffer), OGH „FSG-DV §2“ (0).

* LVwG Steiermark 9. 6. 2025, ECLI:AT:LVWGST:2025:LVwG.20.33.158.2025, zum Code 01.01: »Allein aus der Tatsache, dass beim Lenken eines KFZ entgegen dem eingetragenen Code 01.01. (vgl § 2 Abs 3 FSG-DV) statt einer Brille (nachweislich) Kontaktlinsen getragen werden, kann noch nicht der Schluss einer Gefährdung der Verkehrssicherheit bei Anwendung des § 38 Abs 1 Z 6 FSG zur Untersagung der Weiterfahrt gezogen werden.«
* LVwG Wien 14. 1. 2019, ECLI:AT:LVWGWI:2019:VGW.131.036.9981.2018, zum Lichtbild: »§ 2 Abs. 1 lit. h FSG-DV bietet keine Grundlage dafür, dem Beschwerdeführer die Genehmigung zu erteilen, mit einem Lichtbild auf seinem Führerschein abgebildet zu sein, auf welchem er ein Nudelsieb am Kopf trägt.«
* VwGH 26. 9. 2013, ECLI:AT:VWGH:2013:2011110084.X01: Für Berufstitel sieht § 2 Abs 1 FSG-DV keine Eintragung vor.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 3 nennt für C das 21. und für D das 24. Geburtsdatum, ohne die Ausnahmen des § 6 Abs 1 FSG zu erwähnen.
* Code 73 heißt „Nur für vierrädrige Kraftfahrzeuge der Klasse B (B1)“; die Richtlinie 2006/126/EG führt unter diesem Code auch dreirädrige.

## Befunde

* Die Codes 104, 105, 112, 113 und 120 sind aufgehoben; wie ältere Eintragungen weiterwirken, sagt § 16 nicht. Das Modell führt nur die geltenden Codes (und 104, der noch in § 2 Abs 4 steht).

## Annahmen

* `codeStehtEntgegen` beantwortet nur, ob der Code selbst der Fahrt entgegensteht (`nein`: er tut es nicht). Andere Voraussetzungen (Klasse, Gültigkeit, Verkehrsrecht) sind nicht geprüft.
* Die Zusatzangaben eines Codes (Umkreis, Geschwindigkeit) stehen so im Führerschein, wie sie eingegeben werden.

## Nicht modelliert

* @nicht-modelliert 10012724/p1/abs1/satz1: Material und Muster der Karte (Anlage 1), reine Formvorschrift.
* @nicht-modelliert 10012724/p1/abs1/satz2: ISO-Normen des Trägermaterials, technische Merkmale.
* @nicht-modelliert 10012724/p1/abs2: Fälschungssicherheitsmerkmale und Hersteller, technische Merkmale (Rahmen, keine Rechenregel).
* @nicht-modelliert 10012724/p2/abs1/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10012724/p2/abs1/z1: Vordruck Seite 1; die Maße des Lichtbilds rechnet `lichtbildMasse`.
* @nicht-modelliert 10012724/p2/abs1/z2: Vordruck Seite 2 (Spalten); was in Spalte 10 und 11 steht, regelt § 3.
* @nicht-modelliert 10012724/p2/abs1/z3: Aufschriften und Raum für einen Mikroprozessor.
* @nicht-modelliert 10012724/p2/abs2/satz1: die Behörde verwendet die Codes.
* @nicht-modelliert 10012724/p2/abs2/satz2: ergänzende Angaben in Klammern.
* @nicht-modelliert 10012724/p2/abs3/satz1: Buchstaben zur Präzisierung der Codes 01 bis 44 (links, rechts, Hand, Fuß, Mitte, Arm, Daumen).
* @nicht-modelliert 10012724/p3/abs2/satz4: Eintragung der Frist des § 17a Abs 1 FSG; gerechnet in `AustrianLawLean.FSG.Gueltigkeit17a.fuehrerscheinEnde`.
* @nicht-modelliert 10012724/p3/abs2/satz5: Neuberechnung bei Neuausstellung, ebenso.
* @nicht-modelliert 10012724/p3/abs3/satz3: Gleichschaltung bei der ersten Wiederholungsuntersuchung; das Datum dieser Untersuchung liegt außerhalb.
* @nicht-modelliert 10012724/p3/abs3/satz4: aufgehoben.
* @nicht-modelliert 10012724/p5/t1/satz2: Pflicht, die Rubriken wahr und vollständig auszufüllen.
* @nicht-modelliert 10012724/p5/t1/satz3: keine Anfrage an den Zentralnachweis, Verfahren der Behörde.
* @nicht-modelliert 10012724/p16/abs1: Inkrafttreten 1997.
* @nicht-modelliert 10012724/p16/abs2: Außerkrafttreten alter Bestimmungen der KDV.
* @nicht-modelliert 10012724/p16/abs3: Weiterverwendung alter Formblätter bis 30. 6. 2000, abgelaufen.
* @nicht-modelliert 10012724/p16/abs4: Inkrafttreten der §§ 13a bis 13d (anderes Modul).
* @nicht-modelliert 10012724/p16/abs5: Inkrafttreten 2004.
* @nicht-modelliert 10012724/p16/abs6/satz1: Inkrafttreten 2006.
* @nicht-modelliert 10012724/p16/abs6/z1: Inkrafttreten 2006.
* @nicht-modelliert 10012724/p16/abs6/z2: Inkrafttreten 2006.
* @nicht-modelliert 10012724/p16/abs7: Inkrafttreten 2008.
* @nicht-modelliert 10012724/p16/abs8: Inkrafttreten 2009; der Stichtag steht in den Modulen.
* @nicht-modelliert 10012724/p16/abs9: Inkrafttreten 2013.
* @nicht-modelliert 10012724/p16/abs10/satz1: Inkrafttreten 2013.
* @nicht-modelliert 10012724/p16/abs11: Inkrafttreten und Übergang zu §§ 13b (anderes Modul).
* @nicht-modelliert 10012724/p16/abs12: Inkrafttreten 2017.
* @nicht-modelliert 10012724/p16/abs13: Inkrafttreten 2017, 2019 und 2022.
* @nicht-modelliert 10012724/p16/abs14: Inkrafttreten 2018.
* @nicht-modelliert 10012724/p16/abs15/satz1: Inkrafttreten 2019.
* @nicht-modelliert 10012724/p16/abs16: nur für den Austritt ohne Abkommen, die Bedingung ist nicht eingetreten.
* @nicht-modelliert 10012724/p16/abs17: Inkrafttreten 2020.
* @nicht-modelliert 10012724/p16/abs18: Inkrafttreten 2021.
* @nicht-modelliert 10012724/p16/abs19: Inkrafttreten 2024; die Stichtage stehen in den Modulen.
* @nicht-modelliert 10012724/p16/abs20: Inkrafttreten 2025.
* @nicht-modelliert 10012724/p16/abs21: Inkrafttreten 2026 und Übergang zu §§ 13b (anderes Modul).
* @nicht-modelliert 10012724/anl1/t1: Muster der Karte.
* @nicht-modelliert 10012724/anl2/t1: Formblatt Antrag Erteilung, nur als PDF.
* @nicht-modelliert 10012724/anl3/t1: Formblatt Antrag Umschreibung und Verlängerung, nur als PDF.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 FSG-DV (Zahlencodes und was sie hindern, Eintragung, Kostenbeitrag, Formblatt) | `fsgdv_codes_grenzen`, `fsgdv_kostenbeitrag`, `fsgdv_klassen_mit_eingetragen`, `fsgdv_spalte10_ausnahme_offen`, `fsgdv_codenummern`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.Codes2

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- Stichtag der Fassung von § 2. -/
def stand2024 : Datum := ⟨2024, 8, 1⟩

/-- Die Codes des § 2 Abs 3 und 4 (Untercodes zusammengefasst). -/
inductive Code where
  | z01 | z02 | z03 | z10 | z15 | z20 | z25 | z31 | z32 | z33 | z35 | z40 | z42 | z43 | z44 | z45 | z46 | z47 | z50
  | z61 | z62 | z63 | z64 | z65 | z66 | z67 | z68 | z69 | z70 | z71 | z73 | z78 | z79 | z80 | z81 | z95 | z96 | z97
  | z104 | z110 | z111 | z114 | z115 | z116
  deriving DecidableEq, Repr

/-- Die Nummer des Codes. -/
def Code.nummer : Code → Nat
  | .z01 => 1 | .z02 => 2 | .z03 => 3 | .z10 => 10 | .z15 => 15 | .z20 => 20 | .z25 => 25 | .z31 => 31 | .z32 => 32 | .z33 => 33 | .z35 => 35 | .z40 => 40
  | .z42 => 42 | .z43 => 43 | .z44 => 44 | .z45 => 45 | .z46 => 46 | .z47 => 47 | .z50 => 50 | .z61 => 61 | .z62 => 62 | .z63 => 63 | .z64 => 64
  | .z65 => 65 | .z66 => 66 | .z67 => 67 | .z68 => 68 | .z69 => 69 | .z70 => 70 | .z71 => 71 | .z73 => 73 | .z78 => 78 | .z79 => 79 | .z80 => 80
  | .z81 => 81 | .z95 => 95 | .z96 => 96 | .z97 => 97 | .z104 => 104 | .z110 => 110 | .z111 => 111 | .z114 => 114 | .z115 => 115 | .z116 => 116

/-- § 2 Abs 3 und 4: die Bedeutung des Codes in einer Zeile.

* @key 10012724/p2/abs3/z01
* @key 10012724/p2/abs3/z02
* @key 10012724/p2/abs3/z03
* @key 10012724/p2/abs3/z10
* @key 10012724/p2/abs3/z15
* @key 10012724/p2/abs3/z20
* @key 10012724/p2/abs3/z25
* @key 10012724/p2/abs3/z31
* @key 10012724/p2/abs3/z32
* @key 10012724/p2/abs3/z33
* @key 10012724/p2/abs3/z35
* @key 10012724/p2/abs3/z40
* @key 10012724/p2/abs3/z42
* @key 10012724/p2/abs3/z43
* @key 10012724/p2/abs3/z44
* @key 10012724/p2/abs3/z45
* @key 10012724/p2/abs3/z46
* @key 10012724/p2/abs3/z47
* @key 10012724/p2/abs3/z50
* @key 10012724/p2/abs3/z70
* @key 10012724/p2/abs3/z71
* @key 10012724/p2/abs3/z80
* @key 10012724/p2/abs3/z81
* @key 10012724/p2/abs3/z95
* @key 10012724/p2/abs4/satz1 -/
def Code.bedeutung : Code → String
  | .z01 => "Korrektur des Sehvermögens und/oder Augenschutz (01.01 Brille, 01.02 Kontaktlinsen, 01.05 Augenschutz, 01.06 Brille oder Kontaktlinsen, 01.07 besondere optische Hilfe)"
  | .z02 => "Hörprothese oder Kommunikationshilfe"
  | .z03 => "Prothese oder Orthese der Gliedmaßen"
  | .z10 => "angepasste Schaltung"
  | .z15 => "angepasste Kupplung"
  | .z20 => "angepasste Bremsvorrichtungen"
  | .z25 => "angepasste Beschleunigungsvorrichtung"
  | .z31 => "Anpassungen und Sicherungen der Pedale"
  | .z32 => "kombinierte Gas- und Bremsvorrichtung"
  | .z33 => "kombinierte Brems-, Gas- und Lenkvorrichtung"
  | .z35 => "angepasste Bedienvorrichtungen"
  | .z40 => "angepasste Lenkung"
  | .z42 => "angepasste Einrichtung für die Sicht nach hinten oder zur Seite"
  | .z43 => "Sitzposition des Lenkers"
  | .z44 => "Anpassungen an Krafträdern"
  | .z45 => "Kraftrad nur mit Seitenwagen"
  | .z46 => "nur dreirädrige Kraftfahrzeuge"
  | .z47 => "nur Fahrzeuge mit mehr als zwei Rädern, die nicht ausbalanciert werden müssen"
  | .z50 => "nur ein bestimmtes Fahrzeug (Fahrgestellnummer)"
  | .z61 => "nur Fahrten bei Tag"
  | .z62 => "nur im Umkreis um den Wohnsitz, innerorts oder in einer Region"
  | .z63 => "ohne Beifahrer"
  | .z64 => "höchstens eine bestimmte Geschwindigkeit"
  | .z65 => "nur mit Beifahrer mit Führerschein mindestens der gleichwertigen Klasse"
  | .z66 => "ohne Anhänger"
  | .z67 => "keine Autobahn"
  | .z68 => "kein Alkohol"
  | .z69 => "nur Fahrzeuge mit alkoholempfindlicher Wegfahrsperre nach EN 50436"
  | .z70 => "Umtausch eines Führerscheins"
  | .z71 => "Duplikat eines Führerscheins"
  | .z73 => "nur vierrädrige Kraftfahrzeuge der Klasse B (B1)"
  | .z78 => "nur Fahrzeuge mit Automatikgetriebe"
  | .z79 => "nur Fahrzeuge der in Klammern genannten Art (79.01 zweirädrige, 79.02 drei- oder vierrädrige AM, 79.03 und 79.04 dreirädrige, 79.05 A1 mit mehr als 0,1 kW/kg, 79.06 BE mit Anhänger über 3 500 kg)"
  | .z80 => "dreirädrige Klasse A, Inhaber unter 24"
  | .z81 => "zweirädrige Klasse A, Inhaber unter 21"
  | .z95 => "Befähigungsnachweis für Berufskraftfahrer bis zum angegebenen Datum"
  | .z96 => "Klasse B mit Anhänger über 750 kg, Kombination über 3 500 kg bis 4 250 kg"
  | .z97 => "nicht für C1-Fahrzeuge mit Kontrollgerätpflicht"
  | .z104 => "Verlängerung auf Grund ärztlicher Kontrolluntersuchungen"
  | .z110 => "Verlängerung der Probezeit"
  | .z111 => "Krafträder nach § 2 Abs 1 Z 5 lit c FSG (mit B)"
  | .z114 => "dreirädrige Kraftfahrzeuge mit B vor dem 21. Geburtstag"
  | .z115 => "Motorräder bis 25 kW und 0,16 kW/kg mit A2"
  | .z116 => "vierrädrige Kraftfahrzeuge bis 400 kg Eigenmasse mit A"

/-- § 2 Abs 5: Diese Codes stehen für eine Auflage, Befristung oder Beschränkung.

* @key 10012724/p2/abs5 -/
def codeFuerAuflage (c : Code) : Bool := (1 ≤ c.nummer && c.nummer ≤ 69) || (73 ≤ c.nummer && c.nummer ≤ 79)

/-- § 2 Abs 3 Schlussteil: Bei 01 und 44 ist ein Untercode zu verwenden.

* @key 10012724/p2/abs3/s1 -/
def untercodeNoetig (c : Code) : Bool := c = .z01 || c = .z44

/-- § 2 Abs 6: Ein Merkblatt ist zu geben, wenn der ausgehändigte Führerschein mindestens einen Code enthält.

* @key 10012724/p2/abs6 -/
def merkblattNoetig (ausgehaendigt : Bool) (codes : List Code) : Bool := ausgehaendigt && !codes.isEmpty

/-- § 2 Abs 1 Z 1 lit h: Lichtbild 36 bis 45 mm hoch und 28 bis 35 mm breit (Kopf erkennbar und vollständig). -/
def lichtbildMasse (hoeheMm breiteMm : Nat) (kopfVollstaendig : Bool) : Bool :=
  36 ≤ hoeheMm && hoeheMm ≤ 45 && 28 ≤ breiteMm && breiteMm ≤ 35 && kopfVollstaendig

/-- Eine geplante Fahrt, soweit die Codes 61 bis 69, 73, 78, 79, 96 und 97 davon abhängen. Jedes Feld beschreibt die Fahrt; die Grenze aus dem Führerschein steht in `Beschraenkung`. -/
structure Fahrt where
  beiTag : Wertung
  kmVomWohnsitz : Nat
  beifahrer : Bool
  beifahrerGleichwertig : Bool
  kmh : Nat
  anhaenger : Bool
  autobahn : Bool
  alkohol : Bool
  wegfahrsperre : Bool
  vierraedrig : Bool
  automatik : Bool
  zweiraedrig : Bool
  dreiraedrig : Bool
  leistungsgewichtUeber01 : Bool
  anhaengerKg : Nat
  kombinationKg : Nat
  kontrollgeraetPflicht : Bool

/-- Eine Beschränkung mit den Zahlen aus dem Führerschein. -/
inductive Beschraenkung where
  | nurTag | umkreis (km : Nat) | ohneBeifahrer | hoechstens (kmh : Nat) | nurMitBeifahrer | ohneAnhaenger | keineAutobahn | keinAlkohol
  | wegfahrsperre | nurVierraedrigB1 | nurAutomatik | nurZweiraedrig | nurDreiraedrig | dreiraedrigMitAnhaenger750 | a1Ueber01 | beSchwererAnhaenger
  | kombination96 | keinKontrollgeraetC1
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Steht der Code der Fahrt entgegen? `ja`: die Fahrt ist von der Beschränkung nicht gedeckt. `nein`: dieser Code hindert sie nicht. Vor dem 1. August 2024 `offen`.
Beim Code 61 nennt das Gesetz die Stunde nach Sonnenaufgang und vor Sonnenuntergang nur als Beispiel; ob eine Zeit ‚bei Tag‘ ist, ist eine Eingabe.

* @key 10012724/p2/abs3/z61
* @key 10012724/p2/abs3/z62
* @key 10012724/p2/abs3/z63
* @key 10012724/p2/abs3/z64
* @key 10012724/p2/abs3/z65
* @key 10012724/p2/abs3/z66
* @key 10012724/p2/abs3/z67
* @key 10012724/p2/abs3/z68
* @key 10012724/p2/abs3/z69
* @key 10012724/p2/abs3/z73
* @key 10012724/p2/abs3/z78
* @key 10012724/p2/abs3/z79/satz1
* @key 10012724/p2/abs3/z79/satz2
* @key 10012724/p2/abs3/z96
* @key 10012724/p2/abs3/z97 -/
def codeStehtEntgegen (tag : Datum) (b : Beschraenkung) (f : Fahrt) : Wertung :=
  FSG.Stichtag.seit stand2024 tag <| match b with
    | .nurTag => f.beiTag.nicht
    | .umkreis km => ofBool (decide (km < f.kmVomWohnsitz))
    | .ohneBeifahrer => ofBool f.beifahrer
    | .hoechstens kmh => ofBool (decide (kmh < f.kmh))
    | .nurMitBeifahrer => ofBool (!(f.beifahrer && f.beifahrerGleichwertig))
    | .ohneAnhaenger => ofBool f.anhaenger
    | .keineAutobahn => ofBool f.autobahn
    | .keinAlkohol => ofBool f.alkohol
    | .wegfahrsperre => ofBool (!f.wegfahrsperre)
    | .nurVierraedrigB1 => ofBool (!f.vierraedrig)
    | .nurAutomatik => ofBool (!f.automatik)
    | .nurZweiraedrig => ofBool (!f.zweiraedrig)
    | .nurDreiraedrig => ofBool (!f.dreiraedrig)
    | .dreiraedrigMitAnhaenger750 => ofBool (!(f.dreiraedrig && decide (f.anhaengerKg ≤ 750)))
    | .a1Ueber01 => ofBool (!f.leistungsgewichtUeber01)
    | .beSchwererAnhaenger => ofBool (decide (f.anhaengerKg ≤ 3500))
    | .kombination96 => ofBool (!(decide (750 < f.anhaengerKg) && decide (3500 < f.kombinationKg) && decide (f.kombinationKg ≤ 4250)))
    | .keinKontrollgeraetC1 => ofBool f.kontrollgeraetPflicht

/-- § 2 Abs 4 Z 114: dreirädrige Kraftfahrzeuge mit Klasse B vor dem 21. Geburtstag. `ja`, wenn B besteht, der Code eingetragen ist und der 21. Geburtstag noch nicht vollendet ist.

* @key 10012724/p2/abs4/z114 -/
def code114Gilt (tag geburt : Datum) (klasseB code : Bool) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseB && code && !Datum.vollendetAmAnfang geburt tag 21))

/-- § 2 Abs 4 Z 115: Motorrad mit A2, bis 25 kW und bis 0,16 kW/kg Leergewicht (in Watt je kg: höchstens 160).

* @key 10012724/p2/abs4/z115 -/
def code115Deckt (tag : Datum) (klasseA2 code : Bool) (watt leergewichtKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseA2 && code && decide (watt ≤ 25000) && decide (watt ≤ 160 * leergewichtKg)))

/-- § 2 Abs 4 Z 116: vierrädriges Kraftfahrzeug bis 400 kg Eigenmasse mit Klasse A.

* @key 10012724/p2/abs4/z116 -/
def code116Deckt (tag : Datum) (klasseA code vierraedrig : Bool) (eigenmasseKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseA && code && vierraedrig && decide (eigenmasseKg ≤ 400)))

/-- § 3 Abs 2 Satz 2 und 3: die Klassen, die neben der erteilten Klasse mit einzutragen sind. -/
def mitEinzutragen : Klasse → List Klasse
  | .A1 => [.AM]
  | .A2 => [.AM, .A1]
  | .A => [.AM, .A1, .A2]
  | .B => [.AM]
  | .F => [.AM]
  | _ => []

/-- § 3 Abs 2 Satz 1: Bei AM ist der Umfang mit 79.01 oder 79.02 einzuschränken, wenn nur eine der beiden Fahrzeugarten geschult ist. Ergebnis: der Untercode, sonst keiner.

* @key 10012724/p3/abs2/satz1
* @key 10012724/p3/abs2/satz2
* @key 10012724/p3/abs2/satz3 -/
def codeBeiAM (motorfahrrad vierraedrig : Bool) : Option Nat :=
  if motorfahrrad && !vierraedrig then some 7901 else if vierraedrig && !motorfahrrad then some 7902 else none

/-- Welches Datum in Spalte 10 kommt. -/
inductive Ereignis where
  | duplikatOderUmtausch (ersterteilung : Datum) | wiedererteilung (wiedererteilt : Datum)

/-- § 3 Abs 1 Satz 1 und 2: Spalte 10. Bei Duplikat oder Umtausch (§ 40 Abs 2 oder 4 FSG) das Datum der Ersterteilung, bei Wiedererteilung deren Datum.

* @key 10012724/p3/abs1/satz1
* @key 10012724/p3/abs1/satz2 -/
def spalte10 : Ereignis → Datum
  | .duplikatOderUmtausch d => d
  | .wiedererteilung d => d

/-- § 3 Abs 1 Satz 3: Code 70 und Staatszeichen bei Erteilung nach § 23 Abs 3 FSG.

* @key 10012724/p3/abs1/satz3 -/
def code70Staat (nachAbs3 : Bool) (staatszeichen : String) : Option (Nat × String) :=
  if nachAbs3 then some (70, staatszeichen) else none

/-- § 3 Abs 3 Satz 1: praktische Prüfung für C oder D vor dem Mindestalter. Spalte 10 bei C1 oder D1 das Erteilungsdatum, bei C das des 21., bei D das des 24. Geburtstags.
Wer nach § 6 Abs 1 FSG mit Grundqualifikation früher fahren darf, ist in § 3 Abs 3 nicht erwähnt: dann `none` (offen).

* @key 10012724/p3/abs3/satz1 -/
def spalte10VorMindestalter (klasse : Klasse) (geburt erteilt : Datum) (mitAusnahmeNachFsg : Bool) : Option Datum :=
  if mitAusnahmeNachFsg then none else match klasse with
    | .C1 | .C1E | .D1 | .D1E => some erteilt
    | .C | .CE => some (geburt.plusJahre 21)
    | .D | .DE => some (geburt.plusJahre 24)
    | _ => none

/-- § 3 Abs 3 Satz 2: Spalte 11 bei C1, D1, C, D: das Ende, gerechnet ab der Erteilung der C1- oder D1-Berechtigung (Dauer nach § 17a Abs 2 FSG).

* @key 10012724/p3/abs3/satz2 -/
def spalte11 (geburt erteiltC1 : Datum) : Option Datum := FSG.Gueltigkeit17a.berechtigungEndeCD geburt erteiltC1

/-- § 3 Abs 5: Der Code 111 wird auf Antrag eingetragen, wenn jemand Klasse B hat, § 2 Abs 1 Z 5 lit c FSG (60 Monate B, keine Probezeit) und § 7 erfüllt.

* @key 10012724/p3/abs5 -/
def code111Einzutragen (antrag klasseB : Bool) (monateBesitzB : Nat) (inProbezeit ausbildungNach7 : Bool) : Bool :=
  antrag && klasseB && FSG.Klassen.a1MitB monateBesitzB inProbezeit ausbildungNach7 true

/-- Kostenbeitrag in Cent, `none`, wenn die gelesene Fassung dafür keinen Beitrag vorsieht oder das Modell vor dem 1. Juli 2020 rechnet.
Ab 1. August 2024 16 Euro bei jeder Verlängerung; davor 12,40 Euro nur bei den Klassen C, CE, D, DE (auch C1, D1) nach § 17a Abs 2 FSG.

* @key 10012724/p4/t1 -/
def kostenbeitragCent (tag : Datum) (verlaengerung klasseCD : Bool) : Option Nat :=
  if Datum.lt tag ⟨2020, 7, 1⟩ then none
  else if !verlaengerung then none
  else if Datum.lt tag stand2024 then (if klasseCD then some 1240 else none)
  else some 1600

/-- Welches Formblatt. -/
inductive Antragsart where
  | erteilung | ausdehnung | umschreibung | verlaengerung | neuerFuehrerschein | code111
  deriving DecidableEq, Repr

/-- § 5 Satz 1: Anlage 2 bei Erteilung und Ausdehnung, sonst Anlage 3 (Fassung ab 22. Dezember 2012).

* @key 10012724/p5/t1/satz1 -/
def anlageFuerAntrag : Antragsart → Nat
  | .erteilung | .ausdehnung => 2
  | _ => 3

/-- § 16 Abs 6 Schlussteil und Abs 10 Satz 2: Alte Muster bleiben gültig, bis 1. März 2014 durften sie noch ausgegeben werden. Der Umtausch bis 2033 steht in `FSG.Gueltigkeit17a.umtauschBis`.

* @key 10012724/p16/abs6/s1
* @key 10012724/p16/abs10/satz2 -/
def altesMusterAusgebbar (ausgabe : Datum) : Bool := Datum.le ausgabe ⟨2014, 3, 1⟩

/-- Die Codes an den Grenzen. -/
theorem fsgdv_codes_grenzen :
    codeFuerAuflage .z01 = true ∧ codeFuerAuflage .z69 = true ∧ codeFuerAuflage .z70 = false ∧ codeFuerAuflage .z71 = false ∧ codeFuerAuflage .z73 = true ∧
    codeFuerAuflage .z79 = true ∧ codeFuerAuflage .z80 = false ∧ codeFuerAuflage .z104 = false ∧
    untercodeNoetig .z01 = true ∧ untercodeNoetig .z44 = true ∧ untercodeNoetig .z78 = false ∧
    lichtbildMasse 36 28 true = true ∧ lichtbildMasse 45 35 true = true ∧ lichtbildMasse 35 30 true = false ∧ lichtbildMasse 46 30 true = false ∧
    lichtbildMasse 40 27 true = false ∧ lichtbildMasse 40 36 true = false ∧ lichtbildMasse 40 30 false = false ∧
    merkblattNoetig true [.z78] = true ∧ merkblattNoetig true [] = false ∧ merkblattNoetig false [.z78] = false ∧
    anlageFuerAntrag .erteilung = 2 ∧ anlageFuerAntrag .ausdehnung = 2 ∧ anlageFuerAntrag .umschreibung = 3 ∧ anlageFuerAntrag .code111 = 3 ∧
    altesMusterAusgebbar ⟨2014, 3, 1⟩ = true ∧ altesMusterAusgebbar ⟨2014, 3, 2⟩ = false := by
  decide

/-- Eine Fahrt, die keinem der Codes widerspricht außer dem, um den es geht. -/
def fahrtMuster : Fahrt :=
  { beiTag := .ja, kmVomWohnsitz := 10, beifahrer := false, beifahrerGleichwertig := false, kmh := 50, anhaenger := false, autobahn := false, alkohol := false,
    wegfahrsperre := true, vierraedrig := true, automatik := true, zweiraedrig := false, dreiraedrig := false, leistungsgewichtUeber01 := false, anhaengerKg := 0,
    kombinationKg := 2000, kontrollgeraetPflicht := false }

/-- Die Fahrcodes an ihren Grenzen; vor dem 1. August 2024 `offen`. -/
theorem fsgdv_fahrtcodes :
    codeStehtEntgegen ⟨2026, 12, 28⟩ (.umkreis 10) fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ (.umkreis 9) fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ (.hoechstens 50) fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ (.hoechstens 49) fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurMitBeifahrer fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurMitBeifahrer { fahrtMuster with beifahrer := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurMitBeifahrer { fahrtMuster with beifahrer := true, beifahrerGleichwertig := true } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurAutomatik fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ .nurAutomatik { fahrtMuster with automatik := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .keinAlkohol { fahrtMuster with alkohol := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurTag { fahrtMuster with beiTag := .offen } = .offen ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurTag fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ .ohneBeifahrer fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .ohneAnhaenger { fahrtMuster with anhaenger := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .keineAutobahn { fahrtMuster with autobahn := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .wegfahrsperre { fahrtMuster with wegfahrsperre := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .wegfahrsperre fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurVierraedrigB1 fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ .nurZweiraedrig fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurDreiraedrig fahrtMuster = .ja ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ .a1Ueber01 fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .dreiraedrigMitAnhaenger750 { fahrtMuster with dreiraedrig := true, anhaengerKg := 750 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .dreiraedrigMitAnhaenger750 { fahrtMuster with dreiraedrig := true, anhaengerKg := 751 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .beSchwererAnhaenger { fahrtMuster with anhaengerKg := 3500 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .beSchwererAnhaenger { fahrtMuster with anhaengerKg := 3501 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .kombination96 { fahrtMuster with anhaengerKg := 751, kombinationKg := 3501 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .kombination96 { fahrtMuster with anhaengerKg := 751, kombinationKg := 4250 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .kombination96 { fahrtMuster with anhaengerKg := 751, kombinationKg := 4251 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .kombination96 { fahrtMuster with anhaengerKg := 751, kombinationKg := 3500 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .kombination96 { fahrtMuster with anhaengerKg := 750, kombinationKg := 4000 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .keinKontrollgeraetC1 { fahrtMuster with kontrollgeraetPflicht := true } = .ja ∧
    codeStehtEntgegen ⟨2024, 8, 1⟩ .nurAutomatik fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2024, 7, 31⟩ .nurAutomatik fahrtMuster = .offen := by
  decide

/-- Die Berechtigungen 114 bis 116 an den Grenzen. -/
theorem fsgdv_codes_oesterreich :
    code114Gilt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ true true = .ja ∧ code114Gilt ⟨2026, 12, 28⟩ ⟨2005, 1, 1⟩ true true = .nein ∧
    code114Gilt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ false true = .nein ∧ code114Gilt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ true false = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ true true 25000 157 = .ja ∧ code115Deckt ⟨2026, 12, 28⟩ true true 25001 200 = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ true true 16000 100 = .ja ∧ code115Deckt ⟨2026, 12, 28⟩ true true 16001 100 = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ false true 15000 100 = .nein ∧ code115Deckt ⟨2026, 12, 28⟩ true false 15000 100 = .nein ∧
    code116Deckt ⟨2026, 12, 28⟩ true true true 400 = .ja ∧ code116Deckt ⟨2026, 12, 28⟩ true true true 401 = .nein ∧
    code116Deckt ⟨2026, 12, 28⟩ true true false 300 = .nein ∧ code116Deckt ⟨2026, 12, 28⟩ false true true 300 = .nein ∧
    code116Deckt ⟨2024, 7, 31⟩ true true true 300 = .offen := by
  decide

/-- § 4: 16 Euro ab 1. August 2024, davor 12,40 Euro nur bei C und D. -/
theorem fsgdv_kostenbeitrag :
    kostenbeitragCent ⟨2024, 8, 1⟩ true false = some 1600 ∧ kostenbeitragCent ⟨2024, 7, 31⟩ true false = none ∧
    kostenbeitragCent ⟨2024, 7, 31⟩ true true = some 1240 ∧ kostenbeitragCent ⟨2020, 7, 1⟩ true true = some 1240 ∧
    kostenbeitragCent ⟨2020, 6, 30⟩ true true = none ∧ kostenbeitragCent ⟨2026, 12, 28⟩ false true = none := by
  decide

/-- § 3 Abs 1, 2 und 5: was eingetragen wird. -/
theorem fsgdv_klassen_mit_eingetragen :
    mitEinzutragen .A1 = [.AM] ∧ mitEinzutragen .A2 = [.AM, .A1] ∧ mitEinzutragen .A = [.AM, .A1, .A2] ∧ mitEinzutragen .B = [.AM] ∧
    mitEinzutragen .F = [.AM] ∧ mitEinzutragen .C = [] ∧
    codeBeiAM true false = some 7901 ∧ codeBeiAM false true = some 7902 ∧ codeBeiAM true true = none ∧ codeBeiAM false false = none ∧
    spalte10 (.duplikatOderUmtausch ⟨2000, 1, 1⟩) = ⟨2000, 1, 1⟩ ∧ spalte10 (.wiedererteilung ⟨2020, 1, 1⟩) = ⟨2020, 1, 1⟩ ∧
    code70Staat true "CH" = some (70, "CH") ∧ code70Staat false "CH" = none ∧
    code111Einzutragen true true 60 false true = true ∧ code111Einzutragen true true 59 false true = false ∧ code111Einzutragen true true 60 true true = false ∧
    code111Einzutragen true true 60 false false = false ∧ code111Einzutragen true false 60 false true = false ∧ code111Einzutragen false true 60 false true = false := by
  decide

/-- § 3 Abs 3: Spalte 10 und 11; mit Ausnahme nach § 6 Abs 1 FSG sagt § 3 Abs 3 nichts. -/
theorem fsgdv_spalte10_ausnahme_offen :
    spalte10VorMindestalter .C1 ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ false = some ⟨2026, 9, 1⟩ ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ false = some ⟨2028, 5, 10⟩ ∧
    spalte10VorMindestalter .D ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ false = some ⟨2031, 5, 10⟩ ∧
    spalte10VorMindestalter .D1 ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ false = some ⟨2026, 9, 1⟩ ∧
    spalte10VorMindestalter .B ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ false = none ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ true = none ∧
    spalte11 ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ = some ⟨2031, 9, 1⟩ := by
  decide +kernel

/-- Die Nummern aller Codes und die Grenzen der Ausnahme vor dem 21. Geburtstag. -/
theorem fsgdv_codenummern :
    [Code.z01, .z02, .z03, .z10, .z15, .z20, .z25, .z31, .z32, .z33, .z35, .z40, .z42, .z43, .z44, .z45, .z46, .z47, .z50, .z61, .z62, .z63, .z64, .z65, .z66, .z67, .z68, .z69,
      .z70, .z71, .z73, .z78, .z79, .z80, .z81, .z95, .z96, .z97, .z104, .z110, .z111, .z114, .z115, .z116].map Code.nummer =
    [1, 2, 3, 10, 15, 20, 25, 31, 32, 33, 35, 40, 42, 43, 44, 45, 46, 47, 50, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 73, 78, 79, 80, 81, 95, 96, 97, 104, 110, 111, 114, 115, 116] ∧
    code114Gilt ⟨2026, 12, 28⟩ ⟨2005, 12, 29⟩ true true = .ja ∧ code114Gilt ⟨2026, 12, 28⟩ ⟨2005, 12, 28⟩ true true = .nein := by
  decide +kernel

end AustrianLawLean.FSGDV.Codes2
