import AustrianLawLean.GSVG.UebergangAlter
import AustrianLawLean.GSVG.UebergangSchluss
import AustrianLawLean.GSVG.UebergangSpaet
import AustrianLawLean.GSVG.UebergangBeitrag

/-!
# BSVG: Übergangsbestimmungen zur Alterspension (§§ 247, 270, 287, 295, 308, 329, 372, 377, 401)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 247 (`NOR40027162`),
§ 270 (`NOR40027166`), § 287 (`NOR40196073`), § 295 (`NOR40251095`), § 308 (`NOR40088331`), § 329 (`NOR40137716`),
§ 372 (`NOR40253557`), § 377 (`NOR40228049`), § 401 (`NOR40251096`). BGBl. I Nr. 146/2026 und 147/2026 ändern keine
dieser Bestimmungen (§§ 424, 425).

Ergänzend gelesen: BSVG § 111 Abs 8 in der Fassung vom 31. Dezember 2021 (historisch; nicht im Stand geführt, über
`GSVG.UebergangSchluss.bonus383`, weil § 377 Abs 4 auf die ‚Anspruchsvoraussetzungen‘ dieses Absatzes verweist).

Die Regeln entsprechen Wort für Wort (bis auf Verweise) den §§ 259, 281, 298, 306, 318, 339, 378, 383 und 406 GSVG; sie werden
aus den Modulen zum GSVG importiert. Der Wortvergleich ergab bei § 287 gegen § 298 GSVG und § 295 gegen § 306 GSVG nur andere
Paragrafennummern, bei § 377 gegen § 383 und § 401 gegen § 406 nur die Absatzzählung.

Personenkreis: Versicherte der Pensionsversicherung nach dem BSVG. Jede Funktion nennt Jahrgang oder Stichtag.

Zitate:
* **§ 295 Abs 9 BSVG:** „bestimmt sich das Anfallsalter für weibliche Versicherte, die das 60. Lebensjahr am oder nach dem
  1. Jänner 2024 vollenden, nach § 3 des Bundesverfassungsgesetzes über unterschiedliche Altersgrenzen“
* **§ 295 Abs 11 Z 1 BSVG:** „bei männlichen Versicherten an die Stelle des 738. Lebensmonates nicht das 60. Lebensjahr, sondern
  das 62. Lebensjahr tritt“
* **§ 287 Abs 13a BSVG:** „wenn die persönliche Arbeitsleistung des (der) Versicherten zur Aufrechterhaltung des Betriebes
  notwendig war“
* **§ 287 Abs 12 BSVG:** „an die Stelle des 738. Lebensmonates das 60. Lebensjahr tritt, wenn und sobald der Versicherte 540
  Beitragsmonate erworben hat“
* **§ 308 Abs 4 BSVG:** „auch auf Alterspensionen mit Stichtag nach dem 31. Dezember 2003 und vor dem 1. Juli 2007 anzuwenden“
* **§ 329 Abs 7 BSVG:** „ist die zitierte Bestimmung in der am 31. Dezember 2010 geltenden Fassung weiterhin anzuwenden“
* **§ 377 Abs 4 BSVG:** „Auf Personen, die die Anspruchsvoraussetzungen nach § 111 Abs. 8 in der am 31. Dezember 2021
  geltenden Fassung spätestens am 31. Dezember 2021 erfüllen, ist die genannte Bestimmung weiterhin anzuwenden“
* **§ 401 Abs 2 BSVG:** „wenn bei dieser Leistung eine Verminderung nach § 130 Abs. 4 dieses Bundesgesetzes bzw. nach den
  §§ 5 Abs. 2 und 25 Abs. 5 APG festgestellt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage der Rechtssätze zu §§ 247, 287 und 295 BSVG (OGH, 1. Jänner 2027):

* **RS0129520** (OGH 10 ObS 15/14z) zu § 287 Abs 10a und 13b: Die Wahrungsbestimmungen erhalten den Anspruch, »Nicht gewahrt bleiben
  aber durch diese Bestimmungen die Parameter für die Ermittlung der Höhe des Leistungsanspruchs«. Die Wahrung ist hier nicht
  modelliert; wer sie anwendet, darf die Höhe nicht mitgewahrt rechnen.
* **RS0089482** (OGH 10 ObS 255/95) nennt § 247 Abs 9 BSVG zusammen mit § 259 Abs 9 GSVG; Wortlaut hier nicht nachgeprüft.
* Zu § 295 BSVG kein Rechtssatz in dieser Abfrage.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 295 Abs 9 erfasst Frauen, die das 60. Lebensjahr ab dem 1. Jänner 2024 vollenden; wer am 1. Jänner 1964 geboren ist, vollendet
  es nach der Zählung mit Ablauf des Vortags am 31. Dezember 2023. Die Tabelle beginnt mit dem 1. Jänner 1964; das Modell folgt
  der Tabelle (wie beim GSVG).
* Ob § 247 Abs 9 auch Personen ab Jahrgang 1955 erfasst, für die das APG die Alterspension regelt, sagt der Text nicht:
  `altesRecht247` ist dann offen.

## Befunde

* **Schwerarbeit hilft nur mit Betriebsnotwendigkeit (`bsvg_schwerarbeit_braucht_betrieb`):** Ein 1956 geborener Bauer kommt nur
  dann auf den Weg mit 60 Jahren, wenn seine Arbeit für den Betrieb notwendig war.
* **Frühstarterbonus erst ohne die alte Regel (`bsvg_377_bonus`):** Wer bis Ende 2021 540 Beitragsmonate aus Erwerbstätigkeit
  hatte, bekommt statt des Bonus die alte Regel.

## Annahmen

* Die Zählung der Beitragsmonate und die Erwerbsgrenze sind die des ASVG-Moduls.
* Die Notwendigkeit der Arbeitsleistung ist eine Wertung.
* Für § 377 Abs 4 zählen wie beim GSVG die Beitragsmonate aus Erwerbstätigkeit und höchstens 60 Monate Kindererziehung.
* Mutationsprüfung: Die Funktionen reichen Importe weiter und haben kaum eigene Mutanten; die Fallunterscheidungen sind durch
  die Beispiele dieser Datei und der GSVG-Module belegt. Der eine Überlebende tauscht die beiden Bemessungsgrundlagen von
  `steigerung270`; er ist gleichwertig, weil nur deren Maximum zählt (§ 270 Abs 5 Z 4 und 5).

## Nicht modelliert

@nicht-modelliert p247/abs1-8: Inkrafttreten der 18. Novelle, Zuschläge bei Stichtagen vor Juli 1993, Anträge bis Juni 1994 und Neubemessungen 1993 bis 1996; Pensionen längst bemessen
@nicht-modelliert p247/abs9/satz2: Unzulässigkeit der vorzeitigen Alterspensionen nach den §§ 122b und 122c, die es nicht mehr gibt
@nicht-modelliert p247/abs9/satz4: Weitergeltung für laufende Leistungen ohne Antrag beim Alter 65 oder 60; setzt Stichtage vor Juli 1993 voraus, die Höhe steht seither
@nicht-modelliert p247/abs12: Anwendung des Kinderzuschusses nur auf Anfälle nach Juni 1993
@nicht-modelliert p247/abs13: § 136 neu für Todesfälle mit Stichtag nach Juni 1993, alte Fassung bei früherem Pensionsstichtag; Witwenpensionen seither bemessen
@nicht-modelliert p247/abs19: Aufwandsgrenze für das Geschäftsjahr 1993
@nicht-modelliert p247/abs20: Wohnsitz bei Geburt für Kinderzeiten vor 1956; dieselbe Voraussetzung prüft `BSVG.PvZeiten`
@nicht-modelliert p270/abs1-4: Inkrafttreten, Rücklagen und Deckelung des Bundesbeitrags 2000 und 2001; betrifft die Finanzierung, keine Versicherten
@nicht-modelliert p270/abs5/z1: Weitergeltung des § 121 Abs 3 in der Fassung 1993 ohne späteren Beitragsmonat; Altfassung nicht gelesen
@nicht-modelliert p270/abs5/z3/satz2: Zählung der Versicherungsmonate der neuen Leistung nach dem Recht am neuen Stichtag; Monate sind Eingabe
@nicht-modelliert p270/abs5/z4/satz1: Ermittlung der Bemessungsgrundlage aus dem früheren Steigerungsbetrag mit § 46 Abs 4; hier Eingabe
@nicht-modelliert p270/abs5/z6: Anwendung der Z 3 bis 5 auf die vorzeitigen Alterspensionen der §§ 122 und 122a, die es nicht mehr gibt
@nicht-modelliert p270/abs6: besonderer Steigerungsbetrag zu Zuschüssen des Pensionsinstituts für Verkehr mit Stand Ende 1999; Bescheide von damals
@nicht-modelliert p287/abs1-3: Inkrafttreten und Außerkrafttreten; die §§ 122 und 130 in der alten Fassung leben über die Abs 9 bis 13a weiter
@nicht-modelliert p287/abs4: Zahl der Gesamtbeitragsgrundlagen, gerechnet in `BSVG.PvBemessung`
@nicht-modelliert p287/abs6: Kindererziehungszuschlag, gerechnet in `BSVG.PvBemessung`
@nicht-modelliert p287/abs7/satz2: erstreckt das Wahlrecht auf Personen, die statt der vorzeitigen die Alterspension nehmen; in `altesRecht287` als erfüllte Voraussetzung, für Stichtage 2004 bis Juni 2007 `wahlrecht308`
@nicht-modelliert p287/abs8: Weitergeltung der Rechtslage 2003 für Stichtage vor 2004
@nicht-modelliert p287/abs8a: Weitergeltung für vorzeitige Alterspensionen mit Stichtag bis Anfang Juni 2004
@nicht-modelliert p287/abs9/satz2: § 276 Abs 5 nur mit den Beitragsmonaten bis Ende 2003
@nicht-modelliert p287/abs9a: Wartezeit für Personen nach Abs 9 bis 13a nach § 123 in der Fassung 2003, die nicht gelesen ist
@nicht-modelliert p287/abs10: vorzeitige Alterspension mit steigendem Anfallsalter für Stichtage ab Juli 2004 samt Mindestmonaten ab 2013; erfasst vor 1954 (Männer) und 1959 (Frauen) Geborene, die das Regelalter erreicht haben
@nicht-modelliert p287/abs10a: Wahrung eines früher erfüllten Anspruchs nach Abs 10
@nicht-modelliert p287/abs11: Erhöhung um 0,55 vH je weggefallenem Monat ab dem Regelpensionsalter; die Jahrgänge des Abs 10 haben es erreicht
@nicht-modelliert p287/abs12/s2: Steigerungspunkte bis 2010 und Abschlag nach § 130 Abs 4 (Höhe) für Jahrgänge, die ihr Regelalter erreicht haben
@nicht-modelliert p287/abs13: Wahrung der Steigerungspunkte aus früheren Jahren bis 2010
@nicht-modelliert p287/abs13a/satz2: Abschlag 1,8 statt 4,2 vH je Jahr, Höhe für Jahrgänge bis 1963
@nicht-modelliert p287/abs13b: Wahrung eines früher erfüllten Anspruchs nach Abs 13a
@nicht-modelliert p287/abs14/satz1: Anwendung des § 130 Abs 2 nur auf Stichtage ab 2004; die Zahlen der Ziffern rechnet `punkte287`
@nicht-modelliert p287/abs14b: § 130 Abs 3 mit Lebensmonaten statt 60 für Stichtage 2004 bis 2008
@nicht-modelliert p287/abs15: § 136 Abs 1 Z 1 und 2 in der Fassung 2003 mit Lebensmonaten des Abs 10 für Todesfälle; Altfassung nicht gelesen
@nicht-modelliert p287/abs16: Anrechnung eines Anteils am Richtsatz für die Ausgleichszulage in den Jahren 2004 bis 2008
@nicht-modelliert p287/abs17: Unterstützungen aus dem Unterstützungsfonds 2004 bis 2006
@nicht-modelliert p287/abs18/satz5: Rechtskraft früherer Entscheidungen steht nicht entgegen
@nicht-modelliert p295/abs11/s2: Höchstgrenze von 60 Monaten und Abschlag nach § 15 Abs 4 Z 1 APG (Höhe); die Grenze ist in der Zählung `ASVG.Langzeitversicherte617.beitragsmonate13`
@nicht-modelliert p308/abs1-3: Inkrafttreten, Außerkrafttreten und Rechtskraft zu § 23a
@nicht-modelliert p308/abs4/satz2: Rechtskraft früherer Entscheidungen steht dem Antrag nicht entgegen
@nicht-modelliert p329/abs1-2: Inkrafttreten und Außerkrafttreten des Budgetbegleitgesetzes 2011
@nicht-modelliert p329/abs3-4: Sätze der §§ 24e und 26 für die Jahre 2011 bis 2015; abgelaufen
@nicht-modelliert p329/abs5: alte §§ 27a und 107 Abs 9 für Anträge vor der Kundmachung von 2010; abgeschlossen
@nicht-modelliert p329/abs6: Pensionsanpassung 2011, abgelaufen
@nicht-modelliert p329/abs6a: Pensionsanpassung 2011 und Anrechnung für die Ausgleichszulage 2011 bis 2013; abgelaufen
@nicht-modelliert p329/abs8/satz3: Aufwertung der erstatteten Beiträge mit den Aufwertungsfaktoren; der Betrag ist nicht gerechnet
@nicht-modelliert p372/t1: Anmerkung: Abs 1 bis 4 aufgehoben durch BGBl. I Nr. 69/2023
@nicht-modelliert p377/abs1-2: Inkrafttreten und Außerkrafttreten des § 111 Abs 8 mit Ende 2021
@nicht-modelliert p401/abs1: Inkrafttreten mit 1. Juli 2023

Die Höhe der Pension, die Wartezeit (Eingabe), der Wegfall bei Erwerbstätigkeit und die Schwerarbeitspension ab 60
(§ 4 Abs 3 APG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 247, 270, 287, 295, 308, 329, 372, 377, 401 BSVG | `bsvg_schwerarbeit_braucht_betrieb`, `bsvg_377_bonus`, `bsvg_wahlrecht_stichtag`

namespace AustrianLawLean.BSVG.UebergangAlterspension

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.APG.Pension (Geschlecht Geburt datum)
open AustrianLawLean.ASVG
open AustrianLawLean.GSVG.UebergangAlter (Fruehere)
open AustrianLawLean.ASVG.Uebergang782bis828 (Pension782)
open AustrianLawLean.ASVG.PensionStichtag745 (Monat)

/-! ## § 295 Abs 9 und § 401: Frauenpensionsalter -/

/-- § 295 Abs 9: Anfallsalter der Frau in Monaten nach der Tabelle, für Frauen ab dem 1. Jänner 1964 geboren; `none` für früher
    Geborene. Wie § 306 Abs 9 GSVG.
    @key p295/abs9 -/
def regelalterFrau295 (geburt : Datum) : Option Nat := GSVG.UebergangAlter.regelalterFrau306 geburt

/-- § 401 Abs 2: Ist § 295 Abs 9 (Fassung 2023) auch auf eine Pension mit Stichtag vor dem 1. Juli 2023 anzuwenden? Gerechnet nur
    für Frauen ab Jahrgang 1964 (`geburtVersicherte`: die Person, aus deren Versicherung die Pension stammt), sonst offen.
    Maßgeblich ist, ob eine Verminderung festgestellt wurde; Hinterbliebenenpensionen daraus folgen.
    @key p401/abs2 -/
def abs9AufAltePension401 (g : Geschlecht) (geburtVersicherte : Datum) (p : Pension782) : Wertung :=
  GSVG.UebergangSchluss.abs9AufAltePension g geburtVersicherte p

/-! ## § 287 Abs 12 und 13a, § 295 Abs 11, § 372 Abs 5: die vorzeitige Alterspension bei langer Versicherungsdauer -/

/-- § 287 Abs 12 und 13a mit § 295 Abs 11 und § 329 Abs 7: Anspruch auf die vorzeitige Alterspension bei langer
    Versicherungsdauer (‚Hacklerregelung‘). Für Männer ab Jahrgang 1954 und Frauen ab Jahrgang 1959 nach § 295 Abs 11, für
    frühere nach § 287 Abs 12; Schwerarbeit (Abs 13a) zählt nur, wenn die eigene Arbeit für den Betrieb notwendig war.
    `bis2010` (§ 329 Abs 7): `some n` für bis Ende 2010 Berechtigte mit `n` unbezahlten Ersatzmonaten. Wie § 298 GSVG.
    @key p287/abs12/satz1
    @key p287/abs12/z1
    @key p287/abs12/z2/satz1
    @key p287/abs12/s1
    @key p287/abs12/z2/strich1
    @key p287/abs12/z2/strich2
    @key p287/abs12/z2/strich3
    @key p287/abs12/z2/strich4
    @key p287/abs12/z2/strich5
    @key p287/abs13a/satz1
    @key p295/abs11/satz1
    @key p295/abs11/z1
    @key p295/abs11/z2
    @key p295/abs11/z3
    @key p295/abs11/z4
    @key p295/abs11/s1
    @key p295/abs11/strich1
    @key p295/abs11/strich2
    @key p295/abs11/strich3
    @key p329/abs7 -/
def langzeit287 (g : Geschlecht) (b : Geburt) (l : Langzeitversicherte617.Lage) (betriebNotwendig : Wertung)
    (bis2010 : Option Nat) : Wertung :=
  GSVG.UebergangAlter.langzeit298 g b l betriebNotwendig bis2010

/-- § 372 Abs 5: Schwerarbeitsmonate in der um die COVID-19-Kurzarbeit verlängerten Rahmenfrist von 240 Monaten für § 287
    Abs 13a (Männer 1954 bis 1958, Frauen 1959 bis 1963 geboren); `none` für andere Jahrgänge. `monate` beginnt beim Monat vor
    dem Stichtag.
    @key p372/abs5 -/
def schwerarbeit287 (g : Geschlecht) (geburtsjahr : Nat) (monate : List Monat) : Option Nat :=
  GSVG.UebergangSchluss.schwerarbeit298 g geburtsjahr monate

/-! ## § 287 Abs 7, 9, 14 und 18, § 308 Abs 4: Recht von 2003, Verlustdeckel, Steigerungspunkte -/

/-- § 287 Abs 7 Satz 1 und Abs 9: das Recht vom 31. Dezember 2003, wenn die Voraussetzungen bis Ende 2003 erfüllt waren und es
    günstiger ist; `none`, wenn die Voraussetzungen fehlen.
    @key p287/abs7/satz1
    @key p287/abs9/satz1 -/
def altesRecht287 (erfuelltBis2003 : Bool) (guenstiger : Wertung) : Option Wertung :=
  GSVG.UebergangAlter.altesRecht298 erfuelltBis2003 guenstiger

/-- § 308 Abs 4 mit § 287 Abs 7: Wahlrecht auf das Recht von 2003 für Alterspensionen; Stichtage 2004 bis Juni 2007 nur auf
    Antrag, spätere ohne, frühere nicht (dort § 287 Abs 8).
    @key p308/abs4/satz1 -/
def wahlrecht308 (stichtag : Datum) (antrag erfuelltAlterspension2003 erfuelltAbs9 nimmtAlterspension : Bool)
    (guenstiger : Wertung) : Option Wertung :=
  GSVG.UebergangSpaet.wahlrecht318 stichtag antrag erfuelltAlterspension2003 erfuelltAbs9 nimmtAlterspension guenstiger

/-- § 287 Abs 18: gebührende Pension in Zehntausendstel Cent nach der Vergleichsberechnung; `none` für ab 1955 Geborene und
    Stichtage vor 2004.
    @key p287/abs18/satz1
    @key p287/abs18/satz2
    @key p287/abs18/satz3
    @key p287/abs18/satz4
    @key p287/abs18/satz6 -/
def vergleich287 (geburtsjahr stichtagsjahr : Nat) (erfuellungsjahr : Option Nat) (neuCent vergleichCent : Nat) : Option Nat :=
  GSVG.UebergangAlter.vergleich298 geburtsjahr stichtagsjahr erfuellungsjahr neuCent vergleichCent

/-- § 287 Abs 14 Z 1 bis 5 und Abs 14a: Steigerungspunkte je zwölf Monate in Tausendstel.
    @key p287/abs14/z1
    @key p287/abs14/z2
    @key p287/abs14/z3
    @key p287/abs14/z4
    @key p287/abs14/z5
    @key p287/abs14a -/
def punkte287 (stichtagsjahr : Nat) (erfuellungsjahr : Option Nat) : Option Nat :=
  GSVG.UebergangAlter.punkte298 stichtagsjahr erfuellungsjahr

/-- § 287 Abs 14 Z 5 Schlussteil: höchstens 80 vH der höchsten Bemessungsgrundlage bei Stichtagen 2004 bis 2008, über 45
    Versicherungsjahre das Ausmaß nach § 130 Abs 2; Beträge in Cent mal 100 000.
    @key p287/abs14/s1 -/
def deckel287 (stichtagsjahr versicherungsmonate leistungCent100000 bemessungsgrundlage : Nat) : Nat :=
  GSVG.UebergangAlter.deckel298 stichtagsjahr versicherungsmonate leistungCent100000 bemessungsgrundlage

/-! ## § 247 Abs 9 und § 270 Abs 5: das Recht von 1993 bei früheren Erwerbsunfähigkeitspensionen -/

/-- § 247 Abs 9 Satz 1 und 3: Gilt für den Antrag auf Alterspension nach § 121 das Recht vom 30. Juni 1993? Nur mit einer früheren
    Leistung mit Stichtag vor dem 1. Juli 1993; ab Jahrgang 1955 (APG) offen.
    @key p247/abs9/satz1
    @key p247/abs9/satz3 -/
def altesRecht247 (geburtsjahr : Nat) (f : Fruehere) : Wertung := GSVG.UebergangAlter.altesRecht1993 geburtsjahr f

/-- § 270 Abs 5 Z 2 bis 5: Steigerungsbetrag der neuen Leistung bei Anwendung des § 247 Abs 9, wenn nach dem Stichtag der
    weggefallenen Leistung mindestens ein Beitragsmonat erworben wurde; höchstens 80 vH. `none` sonst. Ergebnis in Cent mal
    `10000 * monateAlt`.
    @key p270/abs5/satz1
    @key p270/abs5/z2
    @key p270/abs5/z3/satz1
    @key p270/abs5/z4/satz2
    @key p270/abs5/z5 -/
def steigerung270 (beitragsmonatDanach : Bool) (hundertsaetzeAlt monateNeu monateAlt bgAlt bg113 : Nat) : Option Nat :=
  GSVG.UebergangAlter.steigerung281 beitragsmonatDanach hundertsaetzeAlt monateNeu monateAlt bgAlt bg113

/-! ## § 329 Abs 8: Erstattung der Beiträge für Ersatzzeiten -/

/-- § 329 Abs 8 Satz 1: Für wie viele nach § 287 Abs 12 fünfter Teilstrich bezahlte Monate sind die Beiträge zu erstatten? Für die
    Monate, die nicht als Beitragsmonate berücksichtigt werden.
    @key p329/abs8/satz1 -/
def erstattungsMonate329 (bezahlt beruecksichtigt : Nat) : Nat :=
  GSVG.UebergangBeitrag.erstattungsMonate339 bezahlt beruecksichtigt

/-- § 329 Abs 8 Satz 2: Von Amts wegen zu erstatten binnen einem Jahr ab Rechtskraft der Entscheidung über die Leistung.
    @key p329/abs8/satz2 -/
def erstattungBis329 (rechtskraft : Datum) : Datum := GSVG.UebergangBeitrag.erstattungBis339 rechtskraft

/-- § 329 Abs 8 Satz 4: Nach der Erstattung bestehen keine Ansprüche aus den Beiträgen; vorher sagt der Satz nichts.
    @key p329/abs8/satz4 -/
def ansprueche329 (erstattet : Bool) : Wertung := GSVG.UebergangBeitrag.ansprueche339 erstattet

/-! ## § 377 Abs 3 bis 5: erste Anpassung und Frühstarterbonus -/

/-- § 377 Abs 3: Gilt die gestaffelte erste Anpassung des § 46 Abs 1a? Nur bei Stichtag ab 2021.
    @key p377/abs3 -/
def ersteAnpassung377 (stichtag : Datum) : Bool := GSVG.UebergangSchluss.ersteAnpassungGestaffelt383 stichtag

/-- § 377 Abs 4 und 5 mit § 135a: Frühstarterbonus je Monat in Cent. Wer die Voraussetzungen des § 111 Abs 8 alt (540
    Beitragsmonate aus Erwerbstätigkeit mit höchstens 60 Monaten Kindererziehung) bis Ende 2021 erfüllt hat, bekommt ihn nicht;
    Stichtage vor 2022 auch nicht.
    @key p377/abs4
    @key p377/abs5 -/
def bonus377 (stichtag : Datum) (erwerb kindererziehung jahr beitragsmonate vorZwanzig : Nat) : Option Nat :=
  GSVG.UebergangSchluss.bonus383 stichtag erwerb kindererziehung jahr beitragsmonate vorZwanzig

/-! ## Sätze und Beispiele -/

/-- Muster: 1956 geborener Bauer mit 540 Beitragsmonaten aus Arbeit und 130 Monaten Schwerarbeit, Stichtag April 2016. -/
def musterBauer : Langzeitversicherte617.Lage :=
  { Langzeitversicherte617.musterLage with stichtag := datum 2016 4, schwerarbeitsMonate := 130 }

/-- Ein 1956 geborener Schwerarbeiter mit 540 Beitragsmonaten: mit Betriebsnotwendigkeit `ja`, ohne sie `nein`, offen bleibt
    offen. -/
theorem bsvg_schwerarbeit_braucht_betrieb :
    langzeit287 .maennlich ⟨1956, 3⟩ musterBauer ja none = ja ∧
    langzeit287 .maennlich ⟨1956, 3⟩ musterBauer nein none = nein ∧
    langzeit287 .maennlich ⟨1956, 3⟩ musterBauer offen none = offen := by decide +kernel

/-- Frauenpensionsalter: erste Stufe ab 1. Jänner 1964 (726 Monate), 780 Monate ab 1. Juli 1968, davor keine Aussage. -/
theorem bsvg_regelalter_295 :
    regelalterFrau295 ⟨1963, 12, 31⟩ = none ∧ regelalterFrau295 ⟨1964, 1, 1⟩ = some 726 ∧
    regelalterFrau295 ⟨1968, 6, 30⟩ = some 774 ∧ regelalterFrau295 ⟨1968, 7, 1⟩ = some 780 := by decide +kernel

/-- § 401 Abs 2 wirkt bei festgestellter Verminderung auf ältere Pensionen. -/
theorem bsvg_401_alte_pension :
    abs9AufAltePension401 .weiblich ⟨1964, 1, 1⟩ GSVG.UebergangSchluss.muster406 = ja ∧
    abs9AufAltePension401 .maennlich ⟨1964, 1, 1⟩ GSVG.UebergangSchluss.muster406 = offen ∧
    abs9AufAltePension401 .weiblich ⟨1963, 12, 31⟩ GSVG.UebergangSchluss.muster406 = offen := by decide +kernel

/-- Für Stichtage 2004 bis Juni 2007 entscheidet der Antrag, ab Juli 2007 gilt das Wahlrecht ohne ihn. -/
theorem bsvg_wahlrecht_stichtag :
    wahlrecht308 ⟨2005, 1, 1⟩ false false true true ja = none ∧ wahlrecht308 ⟨2005, 1, 1⟩ true false true true ja = some ja ∧
    wahlrecht308 ⟨2007, 6, 30⟩ false false true true ja = none ∧ wahlrecht308 ⟨2007, 7, 1⟩ false false true true ja = some ja ∧
    altesRecht287 true nein = some nein ∧ altesRecht287 false ja = none := by decide +kernel

theorem bsvg_uebergang_alt_beispiele :
    altesRecht247 1954 (.erwerbsunfaehigkeit ⟨1993, 6, 30⟩) = ja ∧ altesRecht247 1954 (.erwerbsunfaehigkeit ⟨1993, 7, 1⟩) = nein ∧
    altesRecht247 1955 (.vorzeitige ⟨1993, 6, 30⟩) = offen ∧ altesRecht247 1954 .keine = nein ∧
    steigerung270 true 4000 440 400 100000 90000 = some (4000 * 440 * 100000) ∧
    steigerung270 false 4000 440 400 100000 90000 = none ∧
    vergleich287 1954 2024 none 100000 120000 = some (120000 * 9000) ∧ punkte287 2006 none = some 1880 ∧
    punkte287 2003 none = none ∧ deckel287 2008 500 90000000 1000 = 80000000 ∧
    erstattungsMonate329 12 5 = 7 ∧ erstattungBis329 ⟨2027, 3, 10⟩ = ⟨2028, 3, 10⟩ ∧
    ansprueche329 true = nein ∧ ansprueche329 false = offen := by decide +kernel

/-- 540 Monate bis Ende 2021 (auch mit 60 Kindererziehungsmonaten): kein Frühstarterbonus; 539: Bonus; erste Anpassung
    gestaffelt ab Stichtag 2021. -/
theorem bsvg_377_bonus :
    bonus377 ⟨2027, 1, 1⟩ 540 0 2027 540 60 = some 0 ∧ bonus377 ⟨2027, 1, 1⟩ 480 60 2027 540 60 = some 0 ∧
    bonus377 ⟨2027, 1, 1⟩ 479 100 2027 540 60 = some 7680 ∧ bonus377 ⟨2027, 1, 1⟩ 539 0 2027 539 60 = some 7680 ∧
    bonus377 ⟨2021, 12, 1⟩ 300 0 2027 300 12 = some 0 ∧
    ersteAnpassung377 ⟨2020, 12, 31⟩ = false ∧ ersteAnpassung377 ⟨2021, 1, 1⟩ = true := by decide +kernel

/-- Drei Kurzarbeitsmonate ohne Schwerarbeit verlängern die Rahmenfrist; außerhalb der Jahrgänge keine Aussage. -/
theorem bsvg_372_rahmenfrist :
    schwerarbeit287 .maennlich 1953 [] = none ∧ schwerarbeit287 .maennlich 1954 [] = some 0 ∧
    schwerarbeit287 .weiblich 1963 [] = some 0 ∧ schwerarbeit287 .weiblich 1964 [] = none := by decide +kernel

end AustrianLawLean.BSVG.UebergangAlterspension
