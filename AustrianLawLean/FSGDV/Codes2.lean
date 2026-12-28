import AustrianLawLean.FSG.Anhaenger2
import AustrianLawLean.FSG.Gueltigkeit17a
import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Moped18
import AustrianLawLean.FSG.Stichtag

/-!
# Die Zahlencodes im Führerschein (§§ 1 bis 5 FSG-DV)

Was die Codes bedeuten, ob ein Code einer Fahrt entgegensteht, was eingetragen wird und was die Verlängerung kostet. Ob ein Verstoß strafbar ist, richtet sich nach dem FSG (§ 8 Abs 4, § 37), nicht nach diesem Modul.

**Befund:** Der Code 96 erweitert die Klasse B: Mit ihm darf ein Gespann bis 4 250 kg gezogen werden, genau so weit wie nach dem Führerscheingesetz mit sieben Ausbildungseinheiten (`fsgdv_code96_wie_fsg`).

**Befund:** § 3 Abs 3 schreibt bei der Klasse C das Datum des 21. und bei D das des 24. Geburtstags vor; § 6 FSG kennt aber niedrigere Mindestalter mit Grundqualifikation (`fsgdv_spalte10_ausnahme_offen`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 1 (`NOR40274490`), § 2 (`NOR40264487`), § 3 (`NOR40191224`), § 4 (`NOR40264488`), § 5 (`NOR40146655`), § 16 (`NOR40274495`), Anlagen 1 bis 3 (`NOR40156576`,
`NOR40264495`, `NOR40264496`) FSG-DV, Gesetzesnummer `10012724`. Frühere Fassungen: § 4 (`NOR40223502`, 1. 7. 2020 bis 31. 7. 2024), § 3 (`NOR40146653`, gelesen mit Stand 1. 1. 2014). Die Codes und ihre Wirkung rechnet das Modell ab dem 1. August 2024, davor `offen`.
§ 3 Abs 2 Satz 2 und 3 lauten in der früheren Fassung gleich (`mitEinzutragen` rechnet ab dem 1. Jänner 2014); in Satz 1 standen dort noch die Codes 117 und 118.

§ 2 Abs 5: „Wird die Lenkberechtigung unter einer Auflage, Befristung oder Beschränkung erteilt, sind die Zahlencodes 01 bis 69 sowie 73 bis 79 zu verwenden.“

§ 2 Abs 6: „Wird einer Person ein Führerschein ausgehändigt, in dem ein oder mehrere der in Abs. 3 oder 4 genannten Zahlencodes vermerkt sind, so ist ihr deren Bedeutung in einem Merkblatt zur Kenntnis zu bringen.“

§ 3 Abs 2 (Satz 2): „Bei der Erteilung der Klasse A1, A2 oder A sind jeweils auch die Klasse AM sowie die Motorradklassen mit dem geringeren Berechtigungsumfang einzutragen.“

§ 41a Abs 3 FSG (Schlussteil, Satz 1): „Im Fall einer Wiedererteilung der Lenkberechtigung gehen die vor dem 19. Jänner 2013 bestehenden Berechtigungen, die nach diesen Datum nicht mehr existieren, verloren.“ Das betrifft die Codes für alte Rechte (114, 115, 79.05, 79.06).

§ 4: „Im Fall der Verlängerung der Lenkberechtigung hat der Führerscheinbesitzer einen Kostenbeitrag in der Höhe von 16 Euro an die Behörde zu leisten.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH und LVwG zur Norm „FSG-DV 1997 §2“ (7 und 9 Treffer), OGH „FSG-DV §2“ (0).

* LVwG Steiermark 9. 6. 2025, ECLI:AT:LVWGST:2025:LVwG.20.33.158.2025, zum Code 01.01: »Allein aus der Tatsache, dass beim Lenken eines KFZ entgegen dem eingetragenen Code 01.01. (vgl § 2 Abs 3 FSG-DV) statt einer Brille (nachweislich) Kontaktlinsen getragen werden, kann noch nicht der Schluss einer Gefährdung der Verkehrssicherheit bei Anwendung des § 38 Abs 1 Z 6 FSG zur Untersagung der Weiterfahrt gezogen werden.«
* LVwG Wien 14. 1. 2019, ECLI:AT:LVWGWI:2019:VGW.131.036.9981.2018, zum Lichtbild: »§ 2 Abs. 1 lit. h FSG-DV bietet keine Grundlage dafür, dem Beschwerdeführer die Genehmigung zu erteilen, mit einem Lichtbild auf seinem Führerschein abgebildet zu sein, auf welchem er ein Nudelsieb am Kopf trägt.«
* VwGH 26. 9. 2013, ECLI:AT:VWGH:2013:2011110084.X01: Die Vorschriften über den Inhalt des Führerscheins sehen die Eintragung eines Berufstitels »nicht (explizit)« vor. »Dennoch wäre der Berufstitel in den Führerschein einzutragen, wenn die Behörde dazu durch eine andere Norm verpflichtet wäre.«
* LVwG Vorarlberg 13. 3. 2017, ECLI:AT:LVWGVO:2017:LVwG.1.290.2016.R9, zum Code 104 (Kontrolluntersuchungen nicht vorgelegt, Strafe nach § 8 Abs 4 und § 37 Abs 1 FSG, von 300 auf 200 Euro herabgesetzt): »Sobald die Beschwerdeführerin nach Ablauf der sechsmonatigen Frist (Fristende: 27.09.2007) ein Kraftfahrzeug gelenkt hat, hat sie sich strafbar gemacht.«
  Die weiteren Treffer zu § 2 (VwGH 2001/11/0311 und 2008/11/0046, LVwG Tirol LVwG-2015/37/3054-1) sind nicht gelesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 3 nennt für C das 21. und für D das 24. Geburtsdatum, ohne die Ausnahmen des § 6 Abs 1 FSG zu erwähnen.

**Code 79.05 und 79.06** (zwei Lesarten, gerechnet ist die erste):

* Gerechnet: Die Codes wahren alte Rechte und sperren nichts. § 41a Abs 3 FSG nennt als gewahrtes Recht das Ziehen von Anhängern über 3 500 kg mit BE; Artikel 13 Abs 2 der Richtlinie 2006/126/EG sagt: „Eine vor dem 19. Januar 2013 erteilte Fahrerlaubnis darf aufgrund der Bestimmungen dieser Richtlinie weder entzogen noch in irgendeiner Weise eingeschränkt werden.“
  Anders als bei 79.01 bis 79.04 heißt es bei 79.05 und 79.06 nicht ‚Beschränkung auf‘.
* Gegenlesart: Z 79 sagt vor allen Untercodes „nur Fahrzeuge, die den in Klammern angegebenen Spezifikationen entsprechen“; danach dürfte etwa mit 79.06 kein leichterer Anhänger mit BE gezogen werden.

## Befunde

* Die Codes 112, 113 und 120 sind aufgehoben (Aufhebungsvermerke in § 2 Abs 4); wie ältere Eintragungen weiterwirken, sagt § 16 nicht. Das Modell führt nur die Codes des geltenden Textes.

## Annahmen

* `codeStehtEntgegen` beantwortet nur, ob der Code selbst der Fahrt entgegensteht (`nein`: er tut es nicht). Andere Voraussetzungen (Klasse, Gültigkeit, Verkehrsrecht) sind nicht geprüft.
* Ein Code in der Zeile einer Klasse wirkt nur auf Fahrten in dieser Klasse (`eintrag`); ein Code, der für alle Klassen gilt (er darf unter der Zeile der Klasse F stehen, § 2 Abs 1 Z 2 lit d), hat keine Klasse.
* Codes 80 und 81: Der Text nennt die Inhaber, nicht, was genau beschränkt ist. Bis zum 24. (80) bzw. 21. Geburtstag (81) sperrt der Code das drei- bzw. zweirädrige Fahrzeug nicht, für anderes ist die Antwort `offen`, danach wirkt er nicht mehr.
* Die Zusatzangaben eines Codes (Umkreis, Geschwindigkeit) stehen so im Führerschein, wie sie eingegeben werden.

## Nicht modelliert

* @nicht-modelliert 10012724/p1/abs1/satz1: Material und Muster der Karte (Anlage 1), reine Formvorschrift.
* @nicht-modelliert 10012724/p1/abs1/satz2: ISO-Normen des Trägermaterials, technische Merkmale.
* @nicht-modelliert 10012724/p1/abs2: Fälschungssicherheitsmerkmale und Hersteller, technische Merkmale (Rahmen, keine Rechenregel).
* @nicht-modelliert 10012724/p2/abs1/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10012724/p2/abs1/z1: Vordruck Seite 1; die Maße des Lichtbilds rechnet `lichtbildMasse`.
* @nicht-modelliert 10012724/p2/abs1/z2: Vordruck Seite 2 (Spalten); was in Spalte 10 und 11 steht, regelt § 3.
* @nicht-modelliert 10012724/p2/abs1/z3: Aufschriften und Raum für einen Mikroprozessor.
* @nicht-modelliert 10012724/p2/abs3/z01: Sehvermögen; die Bedeutung steht als Text in `Code.bedeutung`, keine Rechenregel für die Fahrt.
* @nicht-modelliert 10012724/p2/abs3/z02: Hörprothese, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z03: Prothese, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z10: angepasste Schaltung, ebenso (ob das Fahrzeug passt, ist Technik).
* @nicht-modelliert 10012724/p2/abs3/z15: angepasste Kupplung, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z20: angepasste Bremse, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z25: angepasstes Gas, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z31: Pedale, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z32: kombiniertes Gas und Bremse, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z33: kombinierte Lenkung, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z35: Bedienvorrichtungen, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z40: angepasste Lenkung, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z42: Sicht nach hinten, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z43: Sitzposition, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z44: Anpassungen an Krafträdern, ebenso (die Pflicht zum Untercode rechnet `untercodeNoetig`).
* @nicht-modelliert 10012724/p2/abs3/z70: Vermerk eines Umtauschs, Angabe für die Behörde.
* @nicht-modelliert 10012724/p2/abs3/z71: Vermerk eines Duplikats, ebenso.
* @nicht-modelliert 10012724/p2/abs3/z95: Befähigungsnachweis bis zu einem Datum, Verweis auf die Richtlinie 2003/59/EG.
* @nicht-modelliert 10012724/p2/abs4/satz1: Einleitung der Codes für Österreich; die Bedeutungen stehen in `Code.bedeutung`.
* @nicht-modelliert 10012724/p16/abs6/s1: alte Muster bleiben gültig; keine Rechenregel (Ausgabe und Umtausch siehe `altesMusterAusgebbar`).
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

-- Modultabelle: §§ 1 bis 5 FSG-DV (Zahlencodes, was sie hindern und erweitern, Eintragung, Kostenbeitrag, Formblatt) | `fsgdv_codes_grenzen`, `fsgdv_code96_wie_fsg`, `fsgdv_fahrtcodes`, `fsgdv_codes_oesterreich`, `fsgdv_kostenbeitrag`, `fsgdv_spalte10_ausnahme_offen`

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

/-- § 2 Abs 3 und 4: die Bedeutung des Codes in einer Zeile (Text; was davon gerechnet wird, steht bei den Funktionen). -/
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

/-- § 2 Abs 5: Diese Codes stehen für eine Auflage, Befristung oder Beschränkung. Vor dem 1. August 2024 `offen`.

* @key 10012724/p2/abs5 -/
def codeFuerAuflage (tag : Datum) (c : Code) : Wertung := FSG.Stichtag.seit stand2024 tag (ofBool ((1 ≤ c.nummer && c.nummer ≤ 69) || (73 ≤ c.nummer && c.nummer ≤ 79)))

/-- § 2 Abs 3 Schlussteil: Bei 01 und 44 ist ein Untercode zu verwenden. Vor dem 1. August 2024 `offen`.

* @key 10012724/p2/abs3/s1 -/
def untercodeNoetig (tag : Datum) (c : Code) : Wertung := FSG.Stichtag.seit stand2024 tag (ofBool (c = .z01 || c = .z44))

/-- § 2 Abs 6: Ein Merkblatt ist zu geben, wenn der ausgehändigte Führerschein mindestens einen Code enthält. Vor dem 1. August 2024 `offen`.

* @key 10012724/p2/abs6 -/
def merkblattNoetig (tag : Datum) (ausgehaendigt : Bool) (codes : List Code) : Wertung := FSG.Stichtag.seit stand2024 tag (ofBool (ausgehaendigt && !codes.isEmpty))

/-- § 2 Abs 1 Z 1 lit h: Lichtbild 36 bis 45 mm hoch und 28 bis 35 mm breit (Kopf erkennbar und vollständig). -/
def lichtbildMasse (hoeheMm breiteMm : Nat) (kopfVollstaendig : Bool) : Bool :=
  36 ≤ hoeheMm && hoeheMm ≤ 45 && 28 ≤ breiteMm && breiteMm ≤ 35 && kopfVollstaendig

/-- Eine geplante Fahrt, soweit die Codes 45 bis 50, 61 bis 69, 73, 78 bis 81 und 97 davon abhängen. Jedes Feld beschreibt die Fahrt; die Grenze aus dem Führerschein steht in `Beschraenkung`.
`klasse`: die Klasse, auf die sich die Fahrt stützt. -/
structure Fahrt where
  klasse : Klasse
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
  anhaengerKg : Nat
  kraftrad : Bool
  seitenwagen : Bool
  raeder : Nat
  mussBalanciertWerden : Bool
  fahrgestellnummer : String
  kontrollgeraetPflicht : Bool

/-- Eine Beschränkung mit den Zahlen aus dem Führerschein. Die Codes 79.05, 79.06 und 96 sind keine Beschränkungen, sondern Berechtigungen (`code7905Deckt`, `code7906Deckt`, `code96Deckt`). -/
inductive Beschraenkung where
  | nurSeitenwagen | nurMehrspurigOhneBalancieren | nurFahrzeug (fahrgestellnummer : String) | dreiradUnter24 (geburt : Datum) | zweiradUnter21 (geburt : Datum)
  | nurTag | umkreis (km : Nat) | ohneBeifahrer | hoechstens (kmh : Nat) | nurMitBeifahrer | ohneAnhaenger | keineAutobahn | keinAlkohol
  | wegfahrsperre | nurVierraedrigB1 | nurAutomatik | nurZweiraedrig | nurDreiraedrig | dreiraedrigMitAnhaenger750 | keinKontrollgeraetC1

/-- Die Wirkung einer Beschränkung auf eine Fahrt, ohne Prüfung von Klasse und Stichtag. -/
def Beschraenkung.sperrt (tag : Datum) (f : Fahrt) : Beschraenkung → Wertung
  | .nurSeitenwagen => ofBool (f.kraftrad && !f.seitenwagen)
  | .nurMehrspurigOhneBalancieren => ofBool (!(decide (3 ≤ f.raeder) && !f.mussBalanciertWerden))
  | .nurFahrzeug nr => ofBool (f.fahrgestellnummer != nr)
  | .dreiradUnter24 geburt => if Datum.vollendetAmAnfang geburt tag 24 then .nein else if f.dreiraedrig then .nein else .offen
  | .zweiradUnter21 geburt => if Datum.vollendetAmAnfang geburt tag 21 then .nein else if f.zweiraedrig then .nein else .offen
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
  | .keinKontrollgeraetC1 => ofBool f.kontrollgeraetPflicht

/-- § 2 Abs 3: Steht der Code der Fahrt entgegen? `ja`: die Fahrt ist von der Beschränkung nicht gedeckt. `nein`: dieser Code hindert sie nicht. `eintrag` ist die Klasse, in deren Zeile der Code steht (`none`: er gilt für alle Klassen).
Eine Fahrt in einer anderen Klasse hindert er nicht. Vor dem 1. August 2024 `offen`.
Beim Code 61 nennt das Gesetz die Stunde nach Sonnenaufgang und vor Sonnenuntergang nur als Beispiel; ob eine Zeit ‚bei Tag‘ ist, ist eine Eingabe.

* @key 10012724/p2/abs3/z45
* @key 10012724/p2/abs3/z46
* @key 10012724/p2/abs3/z47
* @key 10012724/p2/abs3/z50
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
* @key 10012724/p2/abs3/z80
* @key 10012724/p2/abs3/z81
* @key 10012724/p2/abs3/z97 -/
def codeStehtEntgegen (tag : Datum) (eintrag : Option Klasse) (b : Beschraenkung) (f : Fahrt) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (if eintrag.any (· != f.klasse) then .nein else b.sperrt tag f)

/-- § 2 Abs 3 Z 96: Deckt der Code mit Klasse B eine Fahrzeugkombination mit Anhänger über 750 kg? `ja` bei Gesamtmasse der Kombination über 3 500 kg bis 4 250 kg. Leichtere Fahrten deckt die Klasse B ohne den Code.

* @key 10012724/p2/abs3/z96 -/
def code96Deckt (tag : Datum) (klasseB code : Bool) (anhaengerKg kombinationKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseB && code && decide (750 < anhaengerKg) && decide (3500 < kombinationKg) && decide (kombinationKg ≤ 4250)))

/-- § 2 Abs 3 Z 79.05 mit § 41a Abs 3 FSG: A1-Kraftrad mit mehr als 0,1 kW/kg (höchstens 11 kW; den Hubraum prüft die Funktion nicht). Bei Wiedererteilung geht das Recht verloren. -/
def code7905Deckt (tag : Datum) (klasseA1 code wiedererteilt : Bool) (watt leergewichtKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseA1 && code && !wiedererteilt && decide (watt ≤ 11000) && decide (100 * leergewichtKg < watt)))

/-- § 2 Abs 3 Z 79.06 mit § 41a Abs 3 Z 3 FSG: Anhänger über 3 500 kg mit Klasse BE. Bei Wiedererteilung geht das Recht verloren. -/
def code7906Deckt (tag : Datum) (klasseBE code wiedererteilt : Bool) (anhaengerKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseBE && code && !wiedererteilt && decide (3500 < anhaengerKg)))

/-- § 2 Abs 4 Z 114: dreirädrige Kraftfahrzeuge mit Klasse B vor dem 21. Geburtstag. `ja`, wenn B besteht, der Code eingetragen ist, nicht wiedererteilt wurde (§ 41a Abs 3 FSG) und der 21. Geburtstag noch nicht vollendet ist.
Nach dem 21. Geburtstag ist die Antwort `nein`, weil der Code dann nichts mehr beiträgt: B umfasst dreirädrige Fahrzeuge ohnehin (`FSG.Anhaenger2.dreirad_mit_b_ab_21`).

* @key 10012724/p2/abs4/z114 -/
def code114Deckt (tag geburt : Datum) (klasseB code wiedererteilt : Bool) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseB && code && !wiedererteilt && !Datum.vollendetAmAnfang geburt tag 21))

/-- § 2 Abs 4 Z 115: Motorrad mit A2, bis 25 kW und bis 0,16 kW/kg Leergewicht (in Watt je kg: höchstens 160). Bei Wiedererteilung geht das Recht verloren (§ 41a Abs 3 FSG).

* @key 10012724/p2/abs4/z115 -/
def code115Deckt (tag : Datum) (klasseA2 code wiedererteilt : Bool) (watt leergewichtKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseA2 && code && !wiedererteilt && decide (watt ≤ 25000) && decide (watt ≤ 160 * leergewichtKg)))

/-- § 2 Abs 4 Z 116: vierrädriges Kraftfahrzeug bis 400 kg Eigenmasse mit Klasse A.

* @key 10012724/p2/abs4/z116 -/
def code116Deckt (tag : Datum) (klasseA code vierraedrig : Bool) (eigenmasseKg : Nat) : Wertung :=
  FSG.Stichtag.seit stand2024 tag (ofBool (klasseA && code && vierraedrig && decide (eigenmasseKg ≤ 400)))

/-- § 3 Abs 2 Satz 2 und 3: die Klassen, die neben der erteilten Klasse mit einzutragen sind. `none` vor dem 1. Jänner 2014 (früheste gelesene Fassung mit diesen Sätzen).

* @key 10012724/p3/abs2/satz2
* @key 10012724/p3/abs2/satz3 -/
def mitEinzutragen (tag : Datum) (k : Klasse) : Option (List Klasse) :=
  if Datum.lt tag ⟨2014, 1, 1⟩ then none else some (match k with
  | .A1 => [.AM]
  | .A2 => [.AM, .A1]
  | .A => [.AM, .A1, .A2]
  | .B => [.AM]
  | .F => [.AM]
  | _ => [])

/-- § 3 Abs 2 Satz 1: Bei AM ist der Umfang mit 79.01 oder 79.02 einzuschränken, wenn nur eine der beiden Fahrzeugarten geschult ist. Ergebnis: die Liste der Untercodes (leer: keiner), `none` vor dem 1. August 2024.

* @key 10012724/p3/abs2/satz1 -/
def codeBeiAM (tag : Datum) (motorfahrrad vierraedrig : Bool) : Option (List Nat) :=
  if Datum.lt tag stand2024 then none else some (if motorfahrrad && !vierraedrig then [7901] else if vierraedrig && !motorfahrrad then [7902] else [])

/-- § 3 Abs 1 Satz 1 und 2: Welches Datum kommt in Spalte 10? Bei Wiedererteilung deren Datum, bei Duplikat oder Umtausch (§ 40 Abs 2 oder 4 FSG) das Datum der Ersterteilung; sonst sagt Abs 1 nichts (`none`).

* @key 10012724/p3/abs1/satz1
* @key 10012724/p3/abs1/satz2 -/
def spalte10 (ersterteilung : Datum) (wiedererteilt : Option Datum) (duplikatOderUmtausch : Bool) : Option Datum :=
  match wiedererteilt with
  | some d => some d
  | none => if duplikatOderUmtausch then some ersterteilung else none

/-- § 3 Abs 1 Satz 3: Code 70 und Staatszeichen bei Erteilung nach § 23 Abs 3 FSG.

* @key 10012724/p3/abs1/satz3 -/
def code70Staat (nachAbs3 : Bool) (staatszeichen : String) : Option (Nat × String) :=
  if nachAbs3 then some (70, staatszeichen) else none

/-- § 3 Abs 3 Satz 1: praktische Prüfung für C oder D vor dem Mindestalter (C: 21, D: 24). Spalte 10 bei C1 oder D1 das Erteilungsdatum, bei C das des 21., bei D das des 24. Geburtstags.
`pruefung`: Tag der praktischen Prüfung; ist das Alter dann erreicht, sagt Satz 1 nichts (`none`). Wer nach § 6 Abs 1 FSG mit Grundqualifikation früher fahren darf, ist in § 3 Abs 3 nicht erwähnt: dann ebenfalls `none`.

* @key 10012724/p3/abs3/satz1 -/
def spalte10VorMindestalter (klasse : Klasse) (geburt pruefung erteilt : Datum) (mitAusnahmeNachFsg : Bool) : Option Datum :=
  if mitAusnahmeNachFsg then none else match klasse with
    | .C1 | .C1E => if Datum.vollendetAmAnfang geburt pruefung 21 then none else some erteilt
    | .D1 | .D1E => if Datum.vollendetAmAnfang geburt pruefung 24 then none else some erteilt
    | .C | .CE => if Datum.vollendetAmAnfang geburt pruefung 21 then none else some (geburt.plusJahre 21)
    | .D | .DE => if Datum.vollendetAmAnfang geburt pruefung 24 then none else some (geburt.plusJahre 24)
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

* @key 10012724/p16/abs10/satz2 -/
def altesMusterAusgebbar (ausgabe : Datum) : Bool := Datum.le ausgabe ⟨2014, 3, 1⟩

/-- Die Codes an den Grenzen. -/
theorem fsgdv_codes_grenzen :
    codeFuerAuflage ⟨2026, 12, 28⟩ .z01 = .ja ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z69 = .ja ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z70 = .nein ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z71 = .nein ∧
    codeFuerAuflage ⟨2024, 8, 1⟩ .z73 = .ja ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z79 = .ja ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z80 = .nein ∧ codeFuerAuflage ⟨2026, 12, 28⟩ .z104 = .nein ∧
    codeFuerAuflage ⟨2024, 7, 31⟩ .z01 = .offen ∧
    untercodeNoetig ⟨2026, 12, 28⟩ .z01 = .ja ∧ untercodeNoetig ⟨2026, 12, 28⟩ .z44 = .ja ∧ untercodeNoetig ⟨2026, 12, 28⟩ .z78 = .nein ∧ untercodeNoetig ⟨2024, 7, 31⟩ .z01 = .offen ∧
    lichtbildMasse 36 28 true = true ∧ lichtbildMasse 45 35 true = true ∧ lichtbildMasse 35 30 true = false ∧ lichtbildMasse 46 30 true = false ∧
    lichtbildMasse 40 27 true = false ∧ lichtbildMasse 40 36 true = false ∧ lichtbildMasse 40 30 false = false ∧
    merkblattNoetig ⟨2026, 12, 28⟩ true [.z78] = .ja ∧ merkblattNoetig ⟨2026, 12, 28⟩ true [] = .nein ∧ merkblattNoetig ⟨2026, 12, 28⟩ false [.z78] = .nein ∧ merkblattNoetig ⟨2024, 7, 31⟩ true [.z78] = .offen ∧
    anlageFuerAntrag .erteilung = 2 ∧ anlageFuerAntrag .ausdehnung = 2 ∧ anlageFuerAntrag .umschreibung = 3 ∧ anlageFuerAntrag .code111 = 3 ∧
    altesMusterAusgebbar ⟨2014, 3, 1⟩ = true ∧ altesMusterAusgebbar ⟨2014, 3, 2⟩ = false := by
  decide

/-- Eine Fahrt in Klasse B, die keinem der Codes widerspricht außer dem, um den es geht. -/
def fahrtMuster : Fahrt :=
  { klasse := .B, beiTag := .ja, kmVomWohnsitz := 10, beifahrer := false, beifahrerGleichwertig := false, kmh := 50, anhaenger := false, autobahn := false, alkohol := false,
    wegfahrsperre := true, vierraedrig := true, automatik := true, zweiraedrig := false, dreiraedrig := false, anhaengerKg := 0, kraftrad := false, seitenwagen := false, raeder := 4,
    mussBalanciertWerden := false, fahrgestellnummer := "A1", kontrollgeraetPflicht := false }

/-- Die Fahrcodes an ihren Grenzen; vor dem 1. August 2024 `offen`. -/
theorem fsgdv_fahrtcodes :
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.umkreis 10) fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none (.umkreis 9) fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.hoechstens 50) fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none (.hoechstens 49) fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMitBeifahrer fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMitBeifahrer { fahrtMuster with beifahrer := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMitBeifahrer { fahrtMuster with beifahrer := true, beifahrerGleichwertig := true } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurAutomatik fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurAutomatik { fahrtMuster with automatik := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .keinAlkohol { fahrtMuster with alkohol := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurTag { fahrtMuster with beiTag := .offen } = .offen ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurTag fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none .ohneBeifahrer fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .ohneAnhaenger { fahrtMuster with anhaenger := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .keineAutobahn { fahrtMuster with autobahn := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .wegfahrsperre { fahrtMuster with wegfahrsperre := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .wegfahrsperre fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurVierraedrigB1 fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurZweiraedrig fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurDreiraedrig fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .dreiraedrigMitAnhaenger750 { fahrtMuster with dreiraedrig := true, anhaengerKg := 750 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .dreiraedrigMitAnhaenger750 { fahrtMuster with dreiraedrig := true, anhaengerKg := 751 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .keinKontrollgeraetC1 { fahrtMuster with kontrollgeraetPflicht := true } = .ja ∧
    codeStehtEntgegen ⟨2024, 8, 1⟩ none .nurAutomatik fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2024, 7, 31⟩ none .nurAutomatik fahrtMuster = .offen := by
  decide

/-- Der Code gilt nur für die Klasse seiner Zeile: Code 79.01 bei AM hindert die Autofahrt mit B nicht, in der Fahrt mit AM aber sehr wohl; ein Code ohne Klasse gilt überall. -/
theorem fsgdv_code_klasse :
    codeStehtEntgegen ⟨2026, 12, 28⟩ (some .AM) .nurZweiraedrig fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ (some .AM) .nurZweiraedrig { fahrtMuster with klasse := .AM } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ (some .B) .nurZweiraedrig fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurZweiraedrig fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2024, 7, 31⟩ (some .AM) .nurZweiraedrig fahrtMuster = .offen := by
  decide

/-- Die Codes 45, 47, 50, 80 und 81 an ihren Grenzen. -/
theorem fsgdv_codes_weitere :
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurSeitenwagen { fahrtMuster with kraftrad := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurSeitenwagen { fahrtMuster with kraftrad := true, seitenwagen := true } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurSeitenwagen fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMehrspurigOhneBalancieren fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMehrspurigOhneBalancieren { fahrtMuster with raeder := 3 } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMehrspurigOhneBalancieren { fahrtMuster with raeder := 2 } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurMehrspurigOhneBalancieren { fahrtMuster with raeder := 3, mussBalanciertWerden := true } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.nurFahrzeug "A1") fahrtMuster = .nein ∧ codeStehtEntgegen ⟨2026, 12, 28⟩ none (.nurFahrzeug "B2") fahrtMuster = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.dreiradUnter24 ⟨2003, 1, 1⟩) { fahrtMuster with dreiraedrig := true } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.dreiradUnter24 ⟨2003, 1, 1⟩) fahrtMuster = .offen ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.dreiradUnter24 ⟨2002, 12, 28⟩) fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.zweiradUnter21 ⟨2007, 1, 1⟩) { fahrtMuster with zweiraedrig := true } = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.zweiradUnter21 ⟨2007, 1, 1⟩) fahrtMuster = .offen ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.zweiradUnter21 ⟨2005, 12, 28⟩) fahrtMuster = .nein ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none (.zweiradUnter21 ⟨2006, 1, 1⟩) fahrtMuster = .offen := by
  decide +kernel

/-- Code 96 und das Führerscheingesetz: Ab dem 1. August 2024 gilt für jede Anhängermasse und jede Kombination: Mit sieben Ausbildungseinheiten deckt die Klasse B (`FSG.Anhaenger2.mitKlasseB`, ohne abweichende Genehmigung) genau, was der leichte Anhänger,
die 3 500 kg Kombination und der Code 96 zusammen decken. -/
theorem fsgdv_code96_wie_fsg (anhaengerKg kombinationKg : Nat) :
    FSG.Anhaenger2.mitKlasseB anhaengerKg kombinationKg 7 false =
      (FSG.Anhaenger2.leichterAnhaenger anhaengerKg || decide (kombinationKg ≤ 3500) || decide (code96Deckt ⟨2026, 12, 28⟩ true true anhaengerKg kombinationKg = .ja)) := by
  have h : code96Deckt ⟨2026, 12, 28⟩ true true anhaengerKg kombinationKg =
      ofBool (decide (750 < anhaengerKg) && decide (3500 < kombinationKg) && decide (kombinationKg ≤ 4250)) := by
    unfold code96Deckt FSG.Stichtag.seit
    rw [show Datum.lt ⟨2026, 12, 28⟩ stand2024 = false by decide]
    simp
  rw [h]
  unfold FSG.Anhaenger2.mitKlasseB FSG.Anhaenger2.leichterAnhaenger FSG.Klassen.abs2Z2Gedeckt
  by_cases ha : anhaengerKg ≤ 750 <;> by_cases h1 : kombinationKg ≤ 3500 <;> by_cases h2 : kombinationKg ≤ 4250 <;>
    simp [ha, h1, h2, ofBool, show (750 < anhaengerKg ↔ ¬ anhaengerKg ≤ 750) by omega, show (3500 < kombinationKg ↔ ¬ kombinationKg ≤ 3500) by omega]

/-- Die Berechtigungen 79.05, 79.06, 96 und 114 bis 116 an den Grenzen. -/
theorem fsgdv_codes_oesterreich :
    code114Deckt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ true true false = .ja ∧ code114Deckt ⟨2026, 12, 28⟩ ⟨2005, 1, 1⟩ true true false = .nein ∧
    code114Deckt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ false true false = .nein ∧ code114Deckt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ true false false = .nein ∧
    code114Deckt ⟨2026, 12, 28⟩ ⟨2007, 1, 1⟩ true true true = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ true true false 25000 157 = .ja ∧ code115Deckt ⟨2026, 12, 28⟩ true true false 25001 200 = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ true true false 16000 100 = .ja ∧ code115Deckt ⟨2026, 12, 28⟩ true true false 16001 100 = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ false true false 15000 100 = .nein ∧ code115Deckt ⟨2026, 12, 28⟩ true false false 15000 100 = .nein ∧
    code115Deckt ⟨2026, 12, 28⟩ true true true 15000 100 = .nein ∧
    code116Deckt ⟨2026, 12, 28⟩ true true true 400 = .ja ∧ code116Deckt ⟨2026, 12, 28⟩ true true true 401 = .nein ∧
    code116Deckt ⟨2026, 12, 28⟩ true true false 300 = .nein ∧ code116Deckt ⟨2026, 12, 28⟩ false true true 300 = .nein ∧
    code116Deckt ⟨2024, 7, 31⟩ true true true 300 = .offen ∧
    code96Deckt ⟨2026, 12, 28⟩ true true 751 3501 = .ja ∧ code96Deckt ⟨2026, 12, 28⟩ true true 751 4250 = .ja ∧ code96Deckt ⟨2026, 12, 28⟩ true true 751 4251 = .nein ∧
    code96Deckt ⟨2026, 12, 28⟩ true true 750 4000 = .nein ∧ code96Deckt ⟨2026, 12, 28⟩ true true 751 3500 = .nein ∧ code96Deckt ⟨2026, 12, 28⟩ false true 751 4000 = .nein ∧
    code96Deckt ⟨2026, 12, 28⟩ true false 751 4000 = .nein ∧ code96Deckt ⟨2024, 7, 31⟩ true true 751 4000 = .offen ∧
    code7906Deckt ⟨2026, 12, 28⟩ true true false 3501 = .ja ∧ code7906Deckt ⟨2026, 12, 28⟩ true true false 3500 = .nein ∧ code7906Deckt ⟨2026, 12, 28⟩ true true true 3501 = .nein ∧
    code7906Deckt ⟨2026, 12, 28⟩ false true false 3501 = .nein ∧ code7906Deckt ⟨2026, 12, 28⟩ true false false 3501 = .nein ∧ code7906Deckt ⟨2024, 7, 31⟩ true true false 3501 = .offen ∧
    code7905Deckt ⟨2026, 12, 28⟩ true true false 11000 100 = .ja ∧ code7905Deckt ⟨2026, 12, 28⟩ true true false 11001 100 = .nein ∧
    code7905Deckt ⟨2026, 12, 28⟩ true true false 10000 100 = .nein ∧ code7905Deckt ⟨2026, 12, 28⟩ true true false 10001 100 = .ja ∧
    code7905Deckt ⟨2026, 12, 28⟩ true true true 11000 100 = .nein ∧ code7905Deckt ⟨2026, 12, 28⟩ false true false 11000 100 = .nein ∧
    code7905Deckt ⟨2026, 12, 28⟩ true false false 11000 100 = .nein ∧ code7905Deckt ⟨2024, 7, 31⟩ true true false 11000 100 = .offen := by
  decide

/-- § 4: 16 Euro ab 1. August 2024, davor 12,40 Euro nur bei C und D. -/
theorem fsgdv_kostenbeitrag :
    kostenbeitragCent ⟨2024, 8, 1⟩ true false = some 1600 ∧ kostenbeitragCent ⟨2024, 7, 31⟩ true false = none ∧
    kostenbeitragCent ⟨2024, 7, 31⟩ true true = some 1240 ∧ kostenbeitragCent ⟨2020, 7, 1⟩ true true = some 1240 ∧
    kostenbeitragCent ⟨2020, 6, 30⟩ true true = none ∧ kostenbeitragCent ⟨2026, 12, 28⟩ false true = none := by
  decide

/-- § 3 Abs 1, 2 und 5: was eingetragen wird. -/
theorem fsgdv_klassen_mit_eingetragen :
    mitEinzutragen ⟨2026, 12, 28⟩ .A1 = some [.AM] ∧ mitEinzutragen ⟨2026, 12, 28⟩ .A2 = some [.AM, .A1] ∧ mitEinzutragen ⟨2026, 12, 28⟩ .A = some [.AM, .A1, .A2] ∧
    mitEinzutragen ⟨2014, 1, 1⟩ .B = some [.AM] ∧ mitEinzutragen ⟨2026, 12, 28⟩ .F = some [.AM] ∧ mitEinzutragen ⟨2026, 12, 28⟩ .C = some [] ∧ mitEinzutragen ⟨2013, 12, 31⟩ .A = none ∧
    codeBeiAM ⟨2026, 12, 28⟩ true false = some [7901] ∧ codeBeiAM ⟨2024, 8, 1⟩ false true = some [7902] ∧ codeBeiAM ⟨2026, 12, 28⟩ true true = some [] ∧
    codeBeiAM ⟨2026, 12, 28⟩ false false = some [] ∧ codeBeiAM ⟨2024, 7, 31⟩ true false = none ∧
    spalte10 ⟨2000, 1, 1⟩ none true = some ⟨2000, 1, 1⟩ ∧ spalte10 ⟨2000, 1, 1⟩ (some ⟨2020, 1, 1⟩) true = some ⟨2020, 1, 1⟩ ∧
    spalte10 ⟨2000, 1, 1⟩ (some ⟨2020, 1, 1⟩) false = some ⟨2020, 1, 1⟩ ∧ spalte10 ⟨2000, 1, 1⟩ none false = none ∧
    code70Staat true "CH" = some (70, "CH") ∧ code70Staat false "CH" = none ∧
    code111Einzutragen true true 60 false true = true ∧ code111Einzutragen true true 59 false true = false ∧ code111Einzutragen true true 60 true true = false ∧
    code111Einzutragen true true 60 false false = false ∧ code111Einzutragen true false 60 false true = false ∧ code111Einzutragen false true 60 false true = false := by
  decide

/-- § 3 Abs 3: Spalte 10 und 11; mit Ausnahme nach § 6 Abs 1 FSG oder nach erreichtem Alter sagt § 3 Abs 3 Satz 1 nichts. -/
theorem fsgdv_spalte10_ausnahme_offen :
    spalte10VorMindestalter .C1 ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = some ⟨2026, 9, 1⟩ ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = some ⟨2028, 5, 10⟩ ∧
    spalte10VorMindestalter .D ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = some ⟨2031, 5, 10⟩ ∧
    spalte10VorMindestalter .D1 ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = some ⟨2026, 9, 1⟩ ∧
    spalte10VorMindestalter .B ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = none ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ true = none ∧
    spalte10VorMindestalter .C ⟨1980, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = none ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2028, 5, 9⟩ ⟨2028, 6, 1⟩ false = some ⟨2028, 5, 10⟩ ∧
    spalte10VorMindestalter .C ⟨2007, 5, 10⟩ ⟨2028, 5, 10⟩ ⟨2028, 6, 1⟩ false = none ∧
    spalte10VorMindestalter .D1 ⟨2003, 5, 10⟩ ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ false = none ∧
    spalte10VorMindestalter .C1 ⟨2000, 5, 10⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false = none ∧
    spalte10VorMindestalter .C1 ⟨2007, 5, 10⟩ ⟨2028, 5, 9⟩ ⟨2028, 6, 1⟩ false = some ⟨2028, 6, 1⟩ ∧
    spalte10VorMindestalter .C1 ⟨2007, 5, 10⟩ ⟨2028, 5, 10⟩ ⟨2028, 6, 1⟩ false = none ∧
    spalte10VorMindestalter .D1 ⟨2003, 5, 10⟩ ⟨2027, 5, 9⟩ ⟨2027, 6, 1⟩ false = some ⟨2027, 6, 1⟩ ∧
    spalte10VorMindestalter .D ⟨2003, 5, 10⟩ ⟨2027, 5, 9⟩ ⟨2027, 6, 1⟩ false = some ⟨2027, 5, 10⟩ ∧
    spalte10VorMindestalter .D ⟨2003, 5, 10⟩ ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ false = none ∧
    spalte11 ⟨2007, 5, 10⟩ ⟨2026, 9, 1⟩ = some ⟨2031, 9, 1⟩ := by
  decide +kernel

/-- Die Nummern aller Codes und die Grenzen der Ausnahme vor dem 21. Geburtstag. -/
theorem fsgdv_codenummern :
    [Code.z01, .z02, .z03, .z10, .z15, .z20, .z25, .z31, .z32, .z33, .z35, .z40, .z42, .z43, .z44, .z45, .z46, .z47, .z50, .z61, .z62, .z63, .z64, .z65, .z66, .z67, .z68, .z69,
      .z70, .z71, .z73, .z78, .z79, .z80, .z81, .z95, .z96, .z97, .z104, .z110, .z111, .z114, .z115, .z116].map Code.nummer =
    [1, 2, 3, 10, 15, 20, 25, 31, 32, 33, 35, 40, 42, 43, 44, 45, 46, 47, 50, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 73, 78, 79, 80, 81, 95, 96, 97, 104, 110, 111, 114, 115, 116] ∧
    code114Deckt ⟨2026, 12, 28⟩ ⟨2005, 12, 29⟩ true true false = .ja ∧ code114Deckt ⟨2026, 12, 28⟩ ⟨2005, 12, 28⟩ true true false = .nein := by
  decide +kernel

end AustrianLawLean.FSGDV.Codes2
