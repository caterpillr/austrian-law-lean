import AustrianLawLean.APG.Pension
import AustrianLawLean.ASVG.Langzeitversicherte617
import AustrianLawLean.ASVG.Verlustdeckel607
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Übergangsbestimmungen zur Alterspension (§§ 259, 281, 286, 298, 306 Abs 9 und 10)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 259 (`NOR40027141`),
§ 281 (`NOR40034704`), § 286 (`NOR40043362`), § 298 (`NOR40196050`), § 306 (`NOR40251090`). BGBl. I Nr. 147/2026 ändert
diese Paragraphen nicht.

Ergänzend gelesen: GSVG § 131 in der Fassung vom 31. Dezember 2003 (historisch), § 298 in der Fassung vom 31. Dezember 2010
(`NOR40125251`, historisch, für `langzeit298` nach § 339 Abs 7: ‚ist die zitierte Bestimmung in der am 31. Dezember 2010
geltenden Fassung weiterhin anzuwenden‘; sie nennt „bis zu 30 Ersatzmonate für Zeiten eines Präsenz- oder Zivildienstes“ und die
Ersatzmonate nach § 116 Abs 1 Z 1 ohne Beitrag).

Gerechnet ist, was für heute lebende Versicherte noch einen Unterschied macht: das steigende Anfallsalter der Frauen der
Jahrgänge 1964 bis Mitte 1968, die vorzeitige Alterspension bei langer Versicherungsdauer (‚Hacklerregelung‘) mit dem
Sonderweg bei Schwerarbeit, das Wahlrecht auf das Recht von 2003, der Verlustdeckel, die gewahrten Steigerungspunkte und das
alte Recht von 1993 für Bezieher früher Erwerbsunfähigkeitspensionen. Die Regeln sind in den Tabellen und Sätzen wortgleich
mit §§ 607 und 617 ASVG; diese werden importiert. Abweichend verlangt § 298 Abs 13a, dass die persönliche Arbeitsleistung zur
Aufrechterhaltung des Betriebes notwendig war.

Personenkreis: Versicherte der Pensionsversicherung nach dem GSVG. Jede Funktion nennt Jahrgang oder Stichtag.

Zitate:
* **§ 306 Abs 9 GSVG:** „bestimmt sich das Anfallsalter für weibliche Versicherte, die das 60. Lebensjahr am oder nach dem
  1. Jänner 2024 vollenden, nach § 3 des Bundesverfassungsgesetzes über unterschiedliche Altersgrenzen“
* **§ 306 Abs 10 Z 1 GSVG:** „bei männlichen Versicherten an die Stelle des 738. Lebensmonates nicht das 60. Lebensjahr, sondern das
  62. Lebensjahr tritt“
* **§ 298 Abs 13a GSVG:** „wenn die persönliche Arbeitsleistung des (der) Versicherten zur Aufrechterhaltung des Betriebes
  notwendig war“
* **§ 298 Abs 12 GSVG:** „an die Stelle des 738. Lebensmonates das 60. Lebensjahr tritt, wenn und sobald der Versicherte 540
  Beitragsmonate erworben hat“
* **§ 298 Abs 18 GSVG:** „Die Vergleichspension ist der Neupension gegenüberzustellen.“
* **§ 298 Abs 7 GSVG:** „sofern es für diese Personen günstiger ist.“
* **§ 259 Abs 9 GSVG:** „das am 30. Juni 1993 geltende Recht weiter anzuwenden“
* **§ 281 Abs 5 Z 5 GSVG:** „ist nach oben hin mit 80% der zur Anwendung kommenden Bemessungsgrundlage begrenzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze: `GSVG §259` Justiz 1 und VwGH 1 Treffer (der VwGH-Satz betrifft die Hinzurechnung der
Beiträge zur Beitragsgrundlage, § 259 Abs 1 Z 6), `GSVG §298` und `GSVG §306` bei Justiz und VwGH je 0. VfGH und BVwG nicht
abgefragt, Entscheidungstexte nicht durchsucht.

* **RS0089482** (`ECLI:AT:OGH0002:1995:RS0089482`, 10 ObS 255/95): Die Wortfolge zum Versicherungsfall in § 259 Abs 9 GSVG
  ist »ausdehnend als "Versicherungsfall der geminderten Arbeitsfähigkeit im weiteren Sinne" zu interpretieren, der sowohl
  die Versicherungsfälle der dauernden Erwerbsunfähigkeit nach dem GSVG und dem BSVG als auch die Versicherungsfälle der
  geminderten Arbeitsfähigkeit nach dem ASVG umfaßt.« Die Eingabe der früheren Pension ist so zu verstehen.

## Spannungen

### Wer am 1. Jänner 1964 geboren ist
* **Art:** Ergänzung
* **Wortlaut:** § 306 Abs 9 erfasst Frauen, die das 60. Lebensjahr ab dem 1. Jänner 2024 vollenden; nach der Zählung mit Ablauf
  des Vortags vollendet eine am 1. Jänner 1964 Geborene es am 31. Dezember 2023. Die Tabelle derselben Bestimmung beginnt aber
  mit dem 1. Jänner 1964.
* **Rechtsprechung:** nicht gefunden.
* **Modell:** `regelalterFrau306` folgt der Tabelle (Lesart); nach der Gegenlesart bliebe es für diesen Geburtstag bei 60.

**Wortlautfragen ohne eigenen Rechtssatz**
* Ob § 259 Abs 9 auch Personen ab Jahrgang 1955 erfasst, für die das APG die Alterspension regelt, sagt der Text nicht:
  `altesRecht1993` ist dann offen.
* § 298 Abs 10 und 10a, die für vor 1954 (Männer) oder 1959 (Frauen) Geborene galten, sind nicht gerechnet.

## Befunde

* **Schwerarbeit hilft nur mit Betriebsnotwendigkeit (`schwerarbeit_braucht_betrieb`):** Ein 1956 geborener selbständiger
  Schwerarbeiter kommt nur dann auf den Weg mit 60 Jahren, wenn seine Arbeit für den Betrieb notwendig war.
* **Tabelle gleich wie im APG (`regelalterFrau306_apg`):** Die Stufen des § 306 Abs 9 stimmen mit dem Regelpensionsalter des APG
  überein.

## Annahmen

* Die Zählweise der Beitragsmonate (`beitragsmonate12`, `beitragsmonate13`) und die Grenze des Erwerbseinkommens sind die des
  ASVG-Moduls; § 131 Abs 1 Z 4 und Abs 5 GSVG in der Fassung 2003 sind gleich gebaut wie § 253b ASVG. Die Ausnahmen für
  Hausbesorger und kleine Landwirtschaft sind in der Eingabe zur Pflichtversicherung bereits abgezogen.
* Die Notwendigkeit der Arbeitsleistung ist eine `Wertung`.
* Die Vergleichspension, die Hundertsätze und die Bemessungsgrundlagen sind Eingaben.
* Mutationsprüfung: Eine Null statt Eins bei den Monaten der Schwerarbeit in `langzeit298` ist gleichwertig (beides unter 120);
  `punkte298`, `altesRecht298`, `vergleich298` und `deckel298` reichen Importe weiter und haben kaum eigene Mutanten.

## Nicht modelliert

@nicht-modelliert p259/abs1: Inkrafttreten der 19. Novelle; alle Daten liegen 1992 bis 1995
@nicht-modelliert p259/abs2: Zuschläge bei Stichtagen vor Juli 1993, Pensionen längst bemessen
@nicht-modelliert p259/abs3: Leistung nach § 136 Abs 4 lit d mit Antrag bis Juni 1994 (sonst ab dem folgenden Monatsersten); betrifft Hinterbliebenenpensionen aus Anträgen von damals
@nicht-modelliert p259/abs4: Anwendung der Neuregelungen nur auf Stichtage nach Juni 1993
@nicht-modelliert p259/abs5-8: Neubemessung und Weitergeltung alten Bemessungsrechts für Stichtage 1993 bis 1996; Pensionen längst bemessen, spätere Stichtage sind nicht erfasst
@nicht-modelliert p259/abs9/satz2: Unzulässigkeit der vorzeitigen Alterspensionen nach §§ 131b und 131c, die es nicht mehr gibt
@nicht-modelliert p259/abs9/satz4: Weitergeltung für laufende Leistungen ohne Antrag beim Alter 65 oder 60; setzt Stichtage vor Juli 1993 voraus, die Höhe steht seither
@nicht-modelliert p259/abs10-13: Besitzstand für Höherversicherung, Kinderzuschuss und Hinterbliebene aus 1993; Abs 11 rechnet `GSVG.UebergangLeistung`, die übrigen Altfassungen sind nicht gelesen
@nicht-modelliert p259/abs15: Aufwandsgrenze für das Geschäftsjahr 1993
@nicht-modelliert p259/abs16: Wohnsitz bei Geburt für Kinderzeiten vor 1956; dieselbe Voraussetzung prüft `GSVG.PvZeiten` für § 116b Abs 1
@nicht-modelliert p281/abs1: Inkrafttreten der 24. Novelle
@nicht-modelliert p281/abs2: Krankenversicherung der Freiberufler-Pensionisten mit Stichtag vor 2000 auf Antrag bis Ende 2000; Frist abgelaufen
@nicht-modelliert p281/abs3: Prüfung der Voraussetzungen des § 4 Abs 2 Z 6 lit a erst ab 2000; Rückwirkung auf damalige Stichtage
@nicht-modelliert p281/abs4: Gleichstellung der Ausgenommenen am 31. Dezember 1999 mit § 5
@nicht-modelliert p281/abs4a: befristete Pflichtversicherung bildender Künstler bis Ende 2000
@nicht-modelliert p281/abs5/z6: Anwendung der Z 3 bis 5 auf die vorzeitigen Alterspensionen der §§ 131 und 131a, die es nicht mehr gibt
@nicht-modelliert p281/abs5/z4/satz1: Ermittlung der Bemessungsgrundlage aus dem früheren Steigerungsbetrag mit § 50 Abs 4; hier Eingabe
@nicht-modelliert p281/abs5/z1: Weitergeltung des § 130 Abs 3 in der Fassung 1993 ohne späteren Beitragsmonat; Altfassung nicht gelesen
@nicht-modelliert p281/abs5/z3/satz2: Zählung der Versicherungsmonate der neuen Leistung nach dem Recht am neuen Stichtag; Monate sind Eingabe
@nicht-modelliert p281/abs6: besonderer Steigerungsbetrag zu Zuschüssen des Pensionsinstituts für Verkehr mit Stand Ende 1999; Bescheide von damals
@nicht-modelliert p286: Inkrafttreten, das alte Anfallsalter des § 131 samt den Übergängen für Stichtage 2000 bis 2002, Unterstützung 2001 bis 2003 und Mindestsätze für Stichtage 2001 bis 2004; § 131 ist mit 30. Juni 2004 außer Kraft (§ 298 Abs 2 Z 2)
@nicht-modelliert p298/abs1-2: Inkrafttreten und Außerkrafttreten; § 131 lebt nur über die Abs 9 bis 13a weiter
@nicht-modelliert p298/abs4: Zahl der Gesamtbeitragsgrundlagen, gerechnet in `GSVG.PvBemessung`
@nicht-modelliert p298/abs6: Kinderzuschlag, gerechnet in `GSVG.PvBemessung`
@nicht-modelliert p298/abs3: Beitragserstattung nach § 33a, gerechnet in `GSVG.UebergangLeistung`
@nicht-modelliert p298/abs7/satz2: erstreckt das Wahlrecht auf Personen, die statt der vorzeitigen die Alterspension nehmen; in `altesRecht298` als erfüllte Voraussetzung; für Stichtage 2004 bis Juni 2007 rechnet ihn `GSVG.UebergangSpaet.wahlrecht318`
@nicht-modelliert p298/abs8: Weitergeltung der Rechtslage 2003 für Stichtage vor 2004
@nicht-modelliert p298/abs8a: Weitergeltung für vorzeitige Alterspensionen mit Stichtag bis Anfang Juni 2004
@nicht-modelliert p298/abs9/satz2: § 286 Abs 5 nur mit den Beitragsmonaten bis Ende 2003
@nicht-modelliert p298/abs9a: Wartezeit für Personen nach Abs 9 bis 13a nach § 132 in der Fassung 2003, die nicht gelesen ist
@nicht-modelliert p298/abs10: vorzeitige Alterspension mit steigendem Anfallsalter für Stichtage ab Juli 2004 samt Mindestmonaten ab 2013; erfasst vor 1954 (Männer) und 1959 (Frauen) Geborene, die das Regelalter erreicht haben
@nicht-modelliert p298/abs10a: Wahrung eines früher erfüllten Anspruchs nach Abs 10
@nicht-modelliert p298/abs11: Erhöhung um 0,55 vH je weggefallenem Monat ab dem Regelpensionsalter; die Jahrgänge des Abs 10 haben es erreicht
@nicht-modelliert p298/abs12/s2/satz1-4: Steigerungspunkte bis 2010 und Abschlag nach § 139 Abs 4 (Höhe); nur für Anfallsalter des Abs 12 für Jahrgänge, die ihr Regelalter erreicht haben
@nicht-modelliert p298/abs13: Wahrung der Steigerungspunkte aus früheren Jahren bis 2010
@nicht-modelliert p298/abs13a/satz2: Abschlag 1,8 statt 4,2 vH je Jahr (§ 139 Abs 4 in der Fassung 2003, nicht gelesen), Höhe für Jahrgänge bis 1963
@nicht-modelliert p298/abs13b: Wahrung eines früher erfüllten Anspruchs nach Abs 13a
@nicht-modelliert p298/abs14/satz1: Anwendung des § 139 Abs 2 nur auf Stichtage ab 2004; die Zahlen der Ziffern rechnet `punkte298`
@nicht-modelliert p298/abs14b: § 139 Abs 3 mit Lebensmonaten statt 60 für Stichtage 2004 bis 2008
@nicht-modelliert p298/abs15: § 145 Abs 1 Z 1 und 2 in der Fassung 2003 mit Lebensmonaten des Abs 10 für Todesfälle; die Altfassung ist nicht gelesen, § 145 Abs 1 Z 1 und 2 wurde 2004 neu gefasst (§ 305)
@nicht-modelliert p298/abs16: Anrechnung eines Anteils am Richtsatz für die Ausgleichszulage in den Jahren 2004 bis 2008
@nicht-modelliert p298/abs17: Unterstützungen aus dem Unterstützungsfonds 2004 bis 2006
@nicht-modelliert p298/abs18/satz5: Rechtskraft früherer Entscheidungen steht nicht entgegen
@nicht-modelliert p306/abs1: Inkrafttreten der 29. Novelle
@nicht-modelliert p306/abs2: Außerkrafttreten
@nicht-modelliert p306/abs2a: Außerkrafttreten
@nicht-modelliert p306/abs10/s2/satz2-3: Abschlag nach § 15 Abs 4 Z 1 APG (Höhe); `ASVG.Langzeitversicherte617.abschlag` rechnet ihn nach § 5 Abs 2 APG, der Verweis auf die ältere Fassung bleibt ungeprüft
@nicht-modelliert p306/abs10/s2/satz1: die 60 Monate Höchstgrenze sind in der Zählung `beitragsmonate13` des ASVG-Moduls

Die Höhe der Pension, die Wartezeit (Eingabe), der Wegfall bei Erwerbstätigkeit, die Berechnung des Vergleichs nach dem Recht
von 2003 und die Schwerarbeitspension ab 60 (§ 4 Abs 3 APG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 259, 281, 286, 298, 306 GSVG, OGH RS0089482 | `schwerarbeit_braucht_betrieb`, `regelalterFrau306_apg`, `altes_recht_1993_beispiele`

namespace AustrianLawLean.GSVG.UebergangAlter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.APG.Pension (Geschlecht Geburt datum regelalter)
open AustrianLawLean.ASVG

/-- § 306 Abs 9: Anfallsalter der Frau in Monaten nach der Tabelle, für Frauen ab dem 1. Jänner 1964 geboren; `none` für
    früher Geborene (die Bestimmung regelt sie nicht).
    @key p306/abs9 -/
def regelalterFrau306 (geburt : Datum) : Option Nat :=
  if geburt.lt ⟨1964, 1, 1⟩ then none
  else some (
    if geburt.lt ⟨1964, 7, 1⟩ then 726
    else if geburt.lt ⟨1965, 1, 1⟩ then 732
    else if geburt.lt ⟨1965, 7, 1⟩ then 738
    else if geburt.lt ⟨1966, 1, 1⟩ then 744
    else if geburt.lt ⟨1966, 7, 1⟩ then 750
    else if geburt.lt ⟨1967, 1, 1⟩ then 756
    else if geburt.lt ⟨1967, 7, 1⟩ then 762
    else if geburt.lt ⟨1968, 1, 1⟩ then 768
    else if geburt.lt ⟨1968, 7, 1⟩ then 774
    else 780)

/-- § 298 Abs 13a mit Abs 12 und § 306 Abs 10: die vorzeitige Alterspension bei langer Versicherungsdauer. Die Voraussetzungen
    rechnet `ASVG.Langzeitversicherte617.anspruch`; die Monate der Schwerarbeit zählen nur, wenn die persönliche Arbeitsleistung
    zur Aufrechterhaltung des Betriebes notwendig war. Ist das offen und macht es einen Unterschied, ist das Ergebnis offen.
    Die Rahmenfrist der Schwerarbeit verlängert sich nach § 378 Abs 6 um COVID-19-Kurzarbeit ohne Schwerarbeit; so sind die
    Schwerarbeitsmonate zu zählen (GSVG.UebergangSchluss.schwerarbeit298).
    `bis2010` (§ 339 Abs 7): `some n`, wenn die Voraussetzungen schon bis Ende 2010 erfüllt waren; dann gilt Abs 12 in der
    Fassung vom 31. Dezember 2010: höchstens 30 Ersatzmonate für Präsenz- oder Zivildienst, und `n` Ersatzmonate nach § 116 Abs 1
    Z 1 (auch BSVG), für die kein Beitrag gezahlt wurde, zählen mit.
    @key p298/abs12/satz1
    @key p298/abs12/z1
    @key p298/abs12/z2
    @key p298/abs12/s1
    @key p298/abs12/strich1
    @key p298/abs12/strich2
    @key p298/abs12/strich3
    @key p298/abs12/strich4
    @key p298/abs12/strich5
    @key p298/abs13a/satz1
    @key p306/abs10/satz1
    @key p306/abs10/z1
    @key p306/abs10/z2
    @key p306/abs10/z3
    @key p306/abs10/z4
    @key p306/abs10/s1
    @key p306/abs10/strich1
    @key p306/abs10/strich2
    @key p306/abs10/strich3 -/
def langzeit298 (g : Geschlecht) (b : Geburt) (l₀ : Langzeitversicherte617.Lage) (betriebNotwendig : Wertung)
    (bis2010 : Option Nat) : Wertung :=
  let l := match bis2010 with
    | none => l₀
    | some n => { l₀ with monate := { l₀.monate with
        dienstErsatz := min 30 l₀.monate.dienstErsatz, nachgekauft := l₀.monate.nachgekauft + n } }
  let mit := Langzeitversicherte617.anspruch g b l
  let ohne := Langzeitversicherte617.anspruch g b { l with schwerarbeitsMonate := 0 }
  match betriebNotwendig with
  | ja => mit
  | nein => ohne
  | offen => if mit = ohne then mit else offen

/-- § 298 Abs 7 Satz 1 und Abs 9: das Recht vom 31. Dezember 2003, wenn die Voraussetzungen bis Ende 2003 erfüllt waren und
    es günstiger ist; `none`, wenn die Voraussetzungen fehlen.
    @key p298/abs7/satz1
    @key p298/abs9/satz1 -/
def altesRecht298 (erfuelltBis2003 : Bool) (guenstiger : Wertung) : Option Wertung :=
  Verlustdeckel607.altesRecht7 erfuelltBis2003 guenstiger

/-- § 298 Abs 18: die gebührende Pension in Zehntausendstel Cent nach der Vergleichsberechnung; `none` für ab 1955 Geborene
    (APG) und Stichtage vor 2004.
    @key p298/abs18/satz1
    @key p298/abs18/satz2
    @key p298/abs18/satz3
    @key p298/abs18/satz4
    @key p298/abs18/satz6 -/
def vergleich298 (geburtsjahr stichtagsjahr : Nat) (erfuellungsjahr : Option Nat) (neuCent vergleichCent : Nat) : Option Nat :=
  Verlustdeckel607.gebuehrend geburtsjahr stichtagsjahr erfuellungsjahr neuCent vergleichCent

/-- § 298 Abs 14 Z 1 bis 5 und Abs 14a: Steigerungspunkte je zwölf Monate in Tausendstel, mit der Wahrung der Werte eines
    Jahres, in dem die Voraussetzungen erfüllt waren.
    @key p298/abs14/z1
    @key p298/abs14/z2
    @key p298/abs14/z3
    @key p298/abs14/z4
    @key p298/abs14/z5/satz1
    @key p298/abs14a -/
def punkte298 (stichtagsjahr : Nat) (erfuellungsjahr : Option Nat) : Option Nat :=
  Verlustdeckel607.punkte15a stichtagsjahr erfuellungsjahr

/-- § 298 Abs 14 Z 5: höchstens 80 vH der höchsten Bemessungsgrundlage bei Stichtagen 2004 bis 2008, über 45 Versicherungsjahre
    das Ausmaß nach § 139 Abs 2; Beträge in Cent mal 100 000.
    @key p298/abs14/z5/satz2 -/
def deckel298 (stichtagsjahr versicherungsmonate leistungCent100000 bemessungsgrundlage : Nat) : Nat :=
  Witwenpension258.deckel607 stichtagsjahr versicherungsmonate leistungCent100000 bemessungsgrundlage

/-- Die frühere Leistung für § 259 Abs 9. -/
inductive Fruehere where
  /-- Rechtskräftig zuerkannte Pension wegen Erwerbsunfähigkeit, Invalidität oder Berufsunfähigkeit (auch BSVG und ASVG),
      nicht entzogen, mit diesem Stichtag. -/
  | erwerbsunfaehigkeit (stichtag : Datum)
  /-- Rechtskräftig zuerkannte vorzeitige Alterspension bei langer Versicherungsdauer oder Arbeitslosigkeit mit diesem
      Stichtag. -/
  | vorzeitige (stichtag : Datum)
  /-- Keine solche Leistung. -/
  | keine
  deriving DecidableEq, Repr

/-- § 259 Abs 9 Satz 1 und 3: Gilt für den Antrag auf Alterspension nach § 130 das Recht vom 30. Juni 1993? Nur mit einer
    früheren Leistung mit Stichtag vor dem 1. Juli 1993; ab 2000 mit den Maßgaben des § 281 Abs 5. Ab Jahrgang 1955 (APG) ist es offen.
    @key p259/abs9/satz1
    @key p259/abs9/satz3 -/
def altesRecht1993 (geburtsjahr : Nat) : Fruehere → Wertung
  | .erwerbsunfaehigkeit s => if s.lt ⟨1993, 7, 1⟩ then (if geburtsjahr < 1955 then ja else offen) else nein
  | .vorzeitige s => if s.lt ⟨1993, 7, 1⟩ then (if geburtsjahr < 1955 then ja else offen) else nein
  | .keine => nein

/-- § 281 Abs 5 Z 2 bis 5: der Steigerungsbetrag der neuen Leistung, wenn nach dem Stichtag der weggefallenen Leistung
    mindestens ein Beitragsmonat erworben wurde. Hundertsätze in Hundertstel Prozent, Beträge in Cent; das Ergebnis ist in
    Cent mal `10000 * monateAlt`. `none` ohne Beitragsmonat (dann § 130 Abs 3 alt) oder ohne Monate der alten Leistung.
    @key p281/abs5/satz1
    @key p281/abs5/z2
    @key p281/abs5/z3/satz1
    @key p281/abs5/z4/satz2
    @key p281/abs5/z5 -/
def steigerung281 (beitragsmonatDanach : Bool) (hundertsaetzeAlt monateNeu monateAlt bgAlt bg122 : Nat) : Option Nat :=
  if !beitragsmonatDanach || monateAlt = 0 then none
  else
    let bg := max bgAlt bg122
    some (min (hundertsaetzeAlt * monateNeu * bg) (8000 * monateAlt * bg))

/-! ## Sätze -/

/-- Die Stufen des § 306 Abs 9 für einen Geburtsmonat ab 1964 sind die des APG. -/
theorem regelalterFrau306_apg (j m : Nat) (hj : 1964 ≤ j) (hm : 1 ≤ m) (hm' : m ≤ 12) :
    regelalterFrau306 ⟨j, m, 1⟩ = some (regelalter .weiblich ⟨j, m⟩) := by
  have h1 : ∀ a b : Nat, (⟨j, m, 1⟩ : Datum).lt ⟨a, b, 1⟩ = decide (j < a ∨ j = a ∧ m < b) := by
    intro a b
    by_cases h : j = a <;> simp [Datum.lt, h]
  simp only [regelalterFrau306, h1, regelalter]
  repeat' split
  all_goals simp_all
  all_goals omega

theorem regelalterFrau306_grenzen :
    regelalterFrau306 ⟨1963, 12, 31⟩ = none ∧ regelalterFrau306 ⟨1964, 1, 1⟩ = some 726 ∧
    regelalterFrau306 ⟨1964, 6, 30⟩ = some 726 ∧ regelalterFrau306 ⟨1964, 7, 1⟩ = some 732 ∧
    regelalterFrau306 ⟨1964, 12, 31⟩ = some 732 ∧ regelalterFrau306 ⟨1965, 1, 1⟩ = some 738 ∧
    regelalterFrau306 ⟨1965, 6, 30⟩ = some 738 ∧ regelalterFrau306 ⟨1965, 7, 1⟩ = some 744 ∧
    regelalterFrau306 ⟨1965, 12, 31⟩ = some 744 ∧ regelalterFrau306 ⟨1966, 1, 1⟩ = some 750 ∧
    regelalterFrau306 ⟨1966, 6, 30⟩ = some 750 ∧ regelalterFrau306 ⟨1966, 7, 1⟩ = some 756 ∧
    regelalterFrau306 ⟨1966, 12, 31⟩ = some 756 ∧ regelalterFrau306 ⟨1967, 1, 1⟩ = some 762 ∧
    regelalterFrau306 ⟨1967, 6, 30⟩ = some 762 ∧ regelalterFrau306 ⟨1967, 7, 1⟩ = some 768 ∧
    regelalterFrau306 ⟨1967, 12, 31⟩ = some 768 ∧ regelalterFrau306 ⟨1968, 1, 1⟩ = some 774 ∧
    regelalterFrau306 ⟨1968, 6, 30⟩ = some 774 ∧ regelalterFrau306 ⟨1968, 7, 1⟩ = some 780 := by decide

/-- Muster: 1956 geborener Mann mit 540 Beitragsmonaten aus Arbeit und 130 Monaten Schwerarbeit, Stichtag März 2016. -/
def musterSchwer : Langzeitversicherte617.Lage :=
  { Langzeitversicherte617.musterLage with stichtag := datum 2016 4, schwerarbeitsMonate := 130 }

/-- Ein 1956 geborener Schwerarbeiter mit 540 Beitragsmonaten: mit Betriebsnotwendigkeit `ja`, ohne sie `nein`, offen bleibt
    offen. -/
theorem schwerarbeit_braucht_betrieb :
    langzeit298 .maennlich ⟨1956, 3⟩ musterSchwer ja none = ja ∧
    langzeit298 .maennlich ⟨1956, 3⟩ musterSchwer nein none = nein ∧
    langzeit298 .maennlich ⟨1956, 3⟩ musterSchwer offen none = offen := by decide

/-- Ohne Schwerarbeit macht die offene Betriebsnotwendigkeit keinen Unterschied; März 1965 geborener Mann ab April 2027. -/
theorem langzeit_ohne_schwerarbeit :
    langzeit298 .maennlich ⟨1965, 3⟩ { Langzeitversicherte617.musterLage with stichtag := datum 2027 4 } offen none = ja ∧
    langzeit298 .maennlich ⟨1965, 3⟩ { Langzeitversicherte617.musterLage with stichtag := datum 2027 2 } offen none = nein := by
  decide

theorem altes_recht_298 :
    altesRecht298 true ja = some ja ∧ altesRecht298 true offen = some offen ∧ altesRecht298 false ja = none := by decide

/-- Verlustdeckel 2024: höchstens 10 vH unter der Vergleichspension; ab Jahrgang 1955 nichts. -/
theorem vergleich_298_beispiele :
    vergleich298 1954 2024 none 100000 120000 = some (120000 * 9000) ∧
    vergleich298 1954 2024 none 119000 120000 = some (119000 * 10000) ∧
    vergleich298 1955 2024 none 100000 120000 = none ∧ vergleich298 1940 2003 none 1 1 = none ∧
    vergleich298 1940 2004 none 0 10000 = some (10000 * 9500) := by decide

theorem punkte_298_beispiele :
    punkte298 2004 none = some 1960 ∧ punkte298 2008 none = some 1800 ∧ punkte298 2009 none = some 1780 ∧
    punkte298 2003 none = none ∧ punkte298 2020 (some 2005) = some 1920 := by decide

theorem deckel_298_beispiele :
    deckel298 2006 540 9000000 100 = 8000000 ∧ deckel298 2006 541 9000000 100 = 100 * 80248 ∧
    deckel298 2009 480 9000000 100 = 9000000 := by decide

theorem altes_recht_1993_beispiele :
    altesRecht1993 1940 (.erwerbsunfaehigkeit ⟨1993, 6, 30⟩) = ja ∧
    altesRecht1993 1940 (.erwerbsunfaehigkeit ⟨1993, 7, 1⟩) = nein ∧
    altesRecht1993 1962 (.erwerbsunfaehigkeit ⟨1990, 1, 1⟩) = offen ∧
    altesRecht1993 1954 (.erwerbsunfaehigkeit ⟨1990, 1, 1⟩) = ja ∧
    altesRecht1993 1955 (.erwerbsunfaehigkeit ⟨1990, 1, 1⟩) = offen ∧
    altesRecht1993 1954 (.vorzeitige ⟨1993, 6, 30⟩) = ja ∧ altesRecht1993 1955 (.vorzeitige ⟨1993, 6, 30⟩) = offen ∧
    altesRecht1993 1954 (.vorzeitige ⟨1993, 7, 1⟩) = nein ∧ altesRecht1993 1940 .keine = nein := by decide

/-- § 281 Abs 5: 40 vH Hundertsätze bei 400 alten und 440 neuen Monaten; die höhere Grundlage nach § 122 gilt, und über 80 vH
    hinaus gibt es nichts. -/
theorem steigerung_281_beispiele :
    steigerung281 true 4000 440 400 100000 90000 = some (4000 * 440 * 100000) ∧
    steigerung281 true 4000 440 400 90000 100000 = some (4000 * 440 * 100000) ∧
    steigerung281 true 8000 440 400 100000 0 = some (8000 * 400 * 100000) ∧
    steigerung281 false 4000 440 400 100000 90000 = none ∧ steigerung281 true 4000 440 0 100000 90000 = none := by decide

def muster2010 : Langzeitversicherte617.Lage :=
  { musterSchwer with
    schwerarbeitsMonate := 0
    stichtag := datum 2014 4
    monate := ⟨500, 0, 0, 0, 0, 0, 36, 0, 0, 0, 0⟩ }

/-- § 339 Abs 7: Für die bis Ende 2010 Berechtigten zählen die unbezahlten Ersatzmonate mit, Dienstzeiten aber höchstens 30. -/
theorem langzeit298_fassung2010 :
    langzeit298 .maennlich ⟨1953, 3⟩ muster2010 ja none = nein ∧ langzeit298 .maennlich ⟨1953, 3⟩ muster2010 ja (some 9) = nein ∧
    langzeit298 .maennlich ⟨1953, 3⟩ muster2010 ja (some 10) = ja := by decide +kernel

end AustrianLawLean.GSVG.UebergangAlter
