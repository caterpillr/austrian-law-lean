import AustrianLawLean.APG.Pension
import AustrianLawLean.APG.Pensionskonto
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorzeitige Alterspension bei langer Versicherungsdauer (§ 607 Abs 12 und 14, § 617 Abs 13 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 607 (`NOR40196120`), § 617 (`NOR40251092`).

Ergänzend gelesen: § 253b in der Fassung vom 31. Dezember 2003 (`NOR40024481`, historisch), § 5 APG (`NOR40270638`) und § 16 APG (`NOR40274909`).

Die ‚Hacklerregelung‘ in der heutigen Form: Männer ab 62, Frauen je nach Geburtsdatum ab 57 bis 62, wenn genug Beitragsmonate vorliegen. Sie wirkt 2026 noch für Männer ab Jahrgang 1961, 2027 ab Jahrgang 1962 (Jüngere haben noch nicht das 65. Lebensjahr vollendet), und für Frauen, die nach dem Dezember 1965 geboren sind (früher bringt sie gegenüber der Alterspension nichts, `frauen_bis_1965_kein_frueherer_antritt`).

Zitate:
* **§ 607 Abs 12 ASVG:** „Auf männliche Versicherte, die vor dem 1. Jänner 1954 geboren sind, und auf weibliche Versicherte, die vor dem 1. Jänner 1959 geboren sind, sind die am 31. Dezember 2003 geltenden Bestimmungen über die vorzeitige Alterspension bei langer Versicherungsdauer (vorzeitige Knappschaftsalterspension bei langer Versicherungsdauer) – mit Ausnahme der §§ 108h Abs. 1, 238, 239, 261, 261b, 284 Z 3 und 284b (die in der jeweils geltenden Fassung anzuwenden sind) – so anzuwenden, dass abweichend von § 253b Abs. 1 1. an die Stelle des 738. Lebensmonates das 60. Lebensjahr tritt, wenn und sobald der Versicherte 540 Beitragsmonate erworben hat, 2. an die Stelle des 678. Lebensmonates das 55. Lebensjahr tritt, wenn und sobald die Versicherte 480 Beitragsmonate erworben hat;“
* **§ 607 Abs 14 Satz 1 ASVG:** „Abs. 12 ist auch auf männliche Versicherte, die nach dem 31. Dezember 1953 und vor dem 1. Jänner 1959 und auf weibliche Versicherte, die nach dem 31. Dezember 1958 und vor dem 1. Jänner 1964 geboren sind, anzuwenden, wenn der (die) Versicherte mindestens 120 Beitragsmonate innerhalb der letzten 240 Kalendermonate vor dem Stichtag (§ 223 Abs. 2) auf Grund von Tätigkeiten, die unter körperlich oder psychisch besonders belastenden Bedingungen erbracht wurden, erworben hat“
* **§ 617 Abs 13 ASVG:** „§ 607 Abs. 12 erster Satz ist auch auf männliche Versicherte, die nach dem 31. Dezember 1953 geboren sind, und auf weibliche Versicherte, die nach dem 31. Dezember 1958 geboren sind, so anzuwenden, dass 1. bei männlichen Versicherten an die Stelle des 738. Lebensmonates nicht das 60. Lebensjahr, sondern das 62. Lebensjahr tritt; 2. bei weiblichen Versicherten an die Stelle des 678. Lebensmonates nicht das 55. Lebensjahr, sondern das in der rechten Spalte genannte Lebensjahr tritt: 1. Jänner 1959 bis 31. Dezember 1959 57. Lebensjahr; 1. Jänner 1960 bis 31. Dezember 1960 58. Lebensjahr; 1. Jänner 1961 bis 31. Dezember 1961 59. Lebensjahr; 1. Jänner 1962 bis 31. Dezember 1963 60. Lebensjahr; 1. Jänner 1964 bis 30. Juni 1964 60,5. Lebensjahr; 1. Juli 1964 bis 31. Dezember 1964 61. Lebensjahr; 1. Jänner 1965 bis 30. Juni 1965 61,5. Lebensjahr; ab 1. Juli 1965 62. Lebensjahr; 3. bei weiblichen Versicherten statt 480 Beitragsmonaten – bei Personen nach Z 2 lit. a 504 Beitragsmonate, – bei Personen nach Z 2 lit. b 516 Beitragsmonate, – bei Personen nach Z 2 lit. c 528 Beitragsmonate, – bei Personen nach Z 2 lit. d bis h 540 Beitragsmonate erforderlich sind; 4. als Beitragsmonate lediglich Beitragsmonate auf Grund einer Erwerbstätigkeit sowie die im ersten bis dritten Teilstrich des § 607 Abs. 12 genannten Ersatzmonate zu berücksichtigen sind.“
* **§ 617 Abs 13 ASVG, Schlussteil:** „Die Höchstgrenze von 60 Versicherungsmonaten darf auch bei Vorliegen von entsprechenden Ersatzmonaten nach Z 4 nicht überschritten werden.“
* **§ 253b Abs 1 Z 4 ASVG (Fassung 31. Dezember 2003):** „der (die) Versicherte am Stichtag (§ 223 Abs. 2) weder der Pflichtversicherung in der Pensionsversicherung nach diesem Bundesgesetz, dem Gewerblichen Sozialversicherungsgesetz, dem Bauern-Sozialversicherungsgesetz und (oder) dem Bundesgesetz über die Sozialversicherung freiberuflich selbständig Erwerbstätiger unterliegt noch aus sonstigen selbständigen oder unselbständigen Erwerbstätigkeiten ein Erwerbseinkommen bezieht, das das gemäß § 5 Abs. 2 jeweils in Betracht kommende Monatseinkommen übersteigt.“
* **§ 253b Abs 5 ASVG (Fassung 31. Dezember 2003):** „Ein Antrag auf vorzeitige Alterspension bei langer Versicherungsdauer gemäß Abs. 1 ist nicht zulässig, wenn bereits ein bescheidmäßig zuerkannter Anspruch auf eine Pension aus einer gesetzlichen Pensionsversicherung mit Ausnahme von Pensionen aus dem Versicherungsfall des Todes besteht.“
* **§ 617 Abs 13 ASVG, Abschlag:** „Für Versicherte nach den Z 1 und 2, die die Leistung nach Vollendung des 62. Lebensjahres beanspruchen, ist anstelle des § 261 Abs. 4 die Bestimmung des § 15 Abs. 4 Z 1 APG anzuwenden.“
* **§ 5 Abs 2 APG:** „Bei einem Pensionsantritt vor dem Monatsersten nach der Erreichung des Regelpensionsalters (§§ 4 Abs. 1 und 16 Abs. 6) vermindert sich der nach Abs. 1 ermittelte Wert im Fall der Korridorpension (§ 4 Abs. 2) um 0,425 %, sonst um 0,35% für jeden Monat des früheren Pensionsantrittes.“
* **§ 253b Abs 2 ASVG (Fassung 31. Dezember 2003):** „Die Pension gemäß Abs. 1 fällt mit dem Tag weg, an dem der (die) Versicherte eine Erwerbstätigkeit ausübt, die das Entstehen eines Anspruches gemäß Abs. 1 Z 4 ausschließen würde.“
* **§ 16 Abs 3 APG:** „Für Personen, die nach dem 31. Dezember 1954 geboren sind und bis zum Ablauf des 31. Dezember 2004 mindestens einen Versicherungsmonat nach dem ASVG, GSVG, FSVG oder BSVG erworben haben, gelten für die Ermittlung der Voraussetzungen für den Anspruch auf eine Leistung aus dem Versicherungsfall des Alters auch die Bestimmungen des ASVG, GSVG, FSVG und BSVG, sofern dies für die versicherte Person günstiger ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfragen `ris.py judikatur "ASVG §607" --gericht Justiz` (8 Treffer) und `"ASVG §617"` (0), dazu Volltextsuche ‚'§ 617 Abs 13' UND Beitragsmonate‘ (4 Treffer); VwGH und VfGH nicht abgefragt.

* **RS0130111** (`ECLI:AT:OGH0002:2015:RS0130111`, 10 ObS 24/15z): »Ersatzzeiten des Bezugs einer Geldleistung aus der Arbeitslosenversicherung nach § 227 Abs 1 Z 5 ASVG bzw seit 1.1.2005 Zeiten der Teilversicherung nach § 8 Abs 1 Z 2 lit b ASVG stellen keine „Beitragsmonate“ iSd § 607 Abs 12 ASVG dar.«
* **10 ObS 24/15z** (`ECLI:AT:OGH0002:2015:010OBS00024.15Z.0428.000`, gelesen): die Klägerin war 1958 geboren, § 617 Abs 13 Z 4 war nicht anzuwenden; die Ersatzmonate des § 607 Abs 12 sind nach der Begründung taxativ. Der Gerichtshof hält es für nicht zu rechtfertigen, Teilversicherungszeiten des § 8 Abs 1 Z 2 als Beitragsmonate dieses Absatzes zu werten.
* **RS0130112** (`ECLI:AT:OGH0002:2015:RS0130112`): »Für Personen, die ab 1.1.1955 geboren wurden, sind Versicherungsmonate, die vor dem 1.1.2005 gelegen sind, als Beitrags- oder Ersatzmonate zu qualifizieren; Versicherungsmonate, die ab 1.1.2005 liegen, stellen immer Beitragszeiten dar.« Er sagt nichts dazu, welche Monate Beitragsmonate im Sinn des § 617 Abs 13 sind; der Wortlaut dort zählt sie auf.
* **10 ObS 101/21g** (`ECLI:AT:OGH0002:2021:E133327`) und **10 ObS 138/21y** (`ECLI:AT:OGH0002:2021:E133250`), Sachverhalt und Verfahrensrecht gelesen: Sie führen die Pension eines 1954 und eines 1955 geborenen Mannes ab 62 auf ‚§ 253b iVm § 607 Abs 10 und 12, § 617 Abs 13 ASVG‘ zurück. In der Sache entschieden sie den Rechtsweg zu einem Antrag auf Neuberechnung.

## Spannungen

### Teilversicherungszeiten in § 607 Abs 12
* **Art:** Ergänzung
* **Wortlaut:** Die Aufzählung in Abs 12 nennt Ersatzmonate, keine Teilversicherungszeiten nach § 8 Abs 1 Z 2.
* **Rechtsprechung:** 10 ObS 24/15z wertet Arbeitslosengeldzeiten der Teilversicherung nicht als Beitragsmonate und begründet das mit der Gleichbehandlung aller Teilversicherungszeiten; über Kindererziehung oder Präsenzdienst als Teilversicherung wurde nicht entschieden.
* **Modell:** `beitragsmonate12` zählt Teilversicherungsmonate nicht mit (Lesart, für Kindererziehung und Präsenzdienst Analogie). `beitragsmonate13` zählt sie, soweit § 617 Abs 13 sie nennt.

**Wortlautfragen ohne eigenen Rechtssatz:** § 617 Abs 13 Satz 1 erstreckt den ersten Satz des § 607 Abs 12, nicht dessen Schlussteil; ob Abs 11 (Erhöhung nach Wegfall) auch für diese Jahrgänge gilt, ist damit offen. Die Höhe (Abschlag) richtet sich für sie nach einem Verweis auf § 15 Abs 4 Z 1 APG.

## Befunde

* **Ein Jahr vor der Korridorpension (`langzeit_ein_jahr_vor_korridor`):** Ein ab April 1965 geborener Mann erreicht das Alter dieser Pension ein Jahr vor dem der Korridorpension, braucht dafür aber 540 Beitragsmonate der hier gezählten Art.
* **Frauen bis Jahrgang 1965 (`frauen_bis_1965_kein_frueherer_antritt`):** Für Frauen der Jahrgänge 1962 bis 1965 ist das Alter genau das Regelpensionsalter; erst ab Jahrgang 1966 liegt es darunter (`frauen_ab_1966_frueher`).

## Annahmen

* Wie in `APG.Pension`: Zeitpunkte sind Monate, die Person ist am Monatsersten ihres Geburtsmonats geboren, das Alter ist zum Monatsersten erreicht. Für später im Monat Geborene gibt `fruehesterStichtag` den Folgemonat; `anspruch` selbst kennt den Geburtstag nicht.
* Die Ausnahmen des § 253b Abs 1 Z 4 (Hausbesorgerentgelt bis zur Geringfügigkeitsgrenze, bäuerliche Pflichtversicherung bei Einheitswert bis 2 400 Euro, Ersatzleistung für Urlaubsentgelt) sind in der Eingabe `pflichtversichertPV` bereits abgezogen.
* Die Monate der Eingabe überschneiden sich nicht; die Rangfolge bei Überschneidung (Abs 12: § 231 Z 1) ist Sache des Aufrufers.
* Höhe für ab 1955 Geborene: nach § 1 APG rechnet das APG (§ 16 Abs 3 APG holt das ASVG nur für die Voraussetzungen), also der Abschlag „sonst“ des § 5 Abs 2 APG (`abschlag`). Diese Anwendung ist am Wortlaut gelesen, aber weder durch Rechtsprechung noch durch die Pensionsversicherungsanstalt bestätigt; der Verweis des § 617 Abs 13 auf § 15 Abs 4 Z 1 APG zielt auf eine nicht gelesene ältere Fassung.
* Die Günstigkeit nach § 16 Abs 3 APG wird nicht geprüft: wer die Voraussetzungen dieser Regel erfüllt und sie in Anspruch nehmen will, hat den Weg.

## Nicht modelliert

* @nicht-modelliert 10008147/p607/abs12/s2/satz1: Steigerungspunkte (2,0 bis 1,85) nur für Stichtage bis 2010; neue Stichtage fallen nicht mehr darunter, die Höhe schon zuerkannter Pensionen steht.
* @nicht-modelliert 10008147/p607/abs12/s2/satz2-3: Abschlag nach § 261 Abs 4 (Höhe der Pension), das Modell rechnet hier nur die Voraussetzungen.
* @nicht-modelliert 10008147/p607/abs12/s2/satz4: Rechtskraft früherer Entscheidungen steht der rückwirkenden Fassung nicht entgegen; Ordnungsregel ohne eigene Rechtsfolge für neue Anträge.
* @nicht-modelliert 10008147/p607/abs13: Wahrung der Steigerungspunkte für Anspruchsvoraussetzungen in den Kalenderjahren bis 2010 (Höhe, nicht Antritt).
* @nicht-modelliert 10008147/p607/abs14a: Wahrung eines nach Abs 14 bei früherem Antrag erworbenen Anspruchs; Abs 14 betrifft Geburtsjahrgänge bis 1963, die ihr Regelpensionsalter erreicht haben.
* @nicht-modelliert 10008147/p607/abs14/satz2-3: Verordnungsermächtigung (Schwerarbeit) mit Zustimmung der Bundesregierung; die Verordnung selbst ist eigenes Recht.
* @nicht-modelliert 10008147/p607/abs14/satz4: Berichtspflicht des Ministers an die Bundesregierung.
* @nicht-modelliert 10008147/p617/abs13/s2/satz2-3: Abschlag (Verweis auf § 15 Abs 4 Z 1 APG in einer nicht gelesenen Fassung und auf die Altersgrenze des Verfassungsgesetzes); für vor 1955 Geborene nicht gerechnet, für ab 1955 Geborene `abschlag` nach § 5 Abs 2 APG.
* Die Höhe der Pension, die Wartezeit (§ 236, Eingabe), der Wegfall und das Wiederaufleben nach § 253b Abs 2 außerhalb der Erwerbsgrenze (§ 471h, § 2 GSVG), § 607 Abs 14 Satz 1 zweiter Halbsatz (Abschlag 1,8 % statt 4,2 %). Andere Wege für Schwerarbeit neben § 607 Abs 14 und § 617 Abs 13, vor allem die Schwerarbeitspension ab 60 nach § 4 Abs 3 APG, sind hier nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 607 Abs 12 und 14, § 617 Abs 13 ASVG, § 16 Abs 3 APG, OGH RS0130111 | `langzeit_ein_jahr_vor_korridor`, `frauen_ab_1966_frueher`, `arbeitslosengeld_zaehlt_nicht`

namespace AustrianLawLean.ASVG.Langzeitversicherte617

open AustrianLawLean.APG.Pension (Geschlecht Geburt datum regelalter korridoralter)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 607 Abs 12 gilt unmittelbar: Männer vor 1954, Frauen vor 1959 geboren. -/
def altjahrgang (g : Geschlecht) (b : Geburt) : Bool :=
  match g with
  | .maennlich => decide (b.jahr < 1954)
  | .weiblich => decide (b.jahr < 1959)

/-- § 607 Abs 14 Satz 1: Schwerarbeit (mindestens 120 Beitragsmonate in den letzten 240 Kalendermonaten) erstreckt Abs 12 auf
    Männer der Jahrgänge 1954 bis 1958 und Frauen der Jahrgänge 1959 bis 1963.
    @key 10008147/p607/abs14/satz1 -/
def schwerarbeit14 (g : Geschlecht) (b : Geburt) (schwerarbeitsMonate : Nat) : Bool :=
  decide (120 ≤ schwerarbeitsMonate) && (match g with
  | .maennlich => decide (1954 ≤ b.jahr) && decide (b.jahr < 1959)
  | .weiblich => decide (1959 ≤ b.jahr) && decide (b.jahr < 1964))

/-- § 617 Abs 13 Z 1 und 2: das Alter in Monaten für die Jahrgänge ab 1954 (Männer) und 1959 (Frauen).
    @key 10008147/p617/abs13/z1
    @key 10008147/p617/abs13/z2 -/
def alter13 (g : Geschlecht) (b : Geburt) : Nat :=
  match g with
  | .maennlich => 744
  | .weiblich =>
    if b.jahr ≤ 1959 then 684
    else if b.jahr = 1960 then 696
    else if b.jahr = 1961 then 708
    else if b.jahr ≤ 1963 then 720
    else if b.jahr = 1964 then (if b.monat ≤ 6 then 726 else 732)
    else if b.jahr = 1965 ∧ b.monat ≤ 6 then 738
    else 744

/-- § 617 Abs 13 Z 3: nötige Beitragsmonate der Jahrgänge nach § 617 (Männer 540 nach Abs 12 Z 1).
    @key 10008147/p617/abs13/z3 -/
def monate13 (g : Geschlecht) (b : Geburt) : Nat :=
  match g with
  | .maennlich => 540
  | .weiblich =>
    if b.jahr ≤ 1959 then 504 else if b.jahr = 1960 then 516 else if b.jahr = 1961 then 528 else 540

/-- Der Weg über § 607 Abs 12 (Altjahrgänge) oder Abs 14 (Schwerarbeit): Anfallsalter in Monaten und nötige Beitragsmonate;
    `none`, wenn er nicht offensteht.
    @key 10008147/p607/abs12/satz1
    @key 10008147/p607/abs12/z1
    @key 10008147/p607/abs12/z2 -/
def weg12 (g : Geschlecht) (b : Geburt) (schwerarbeitsMonate : Nat) : Option (Nat × Nat) :=
  if altjahrgang g b || schwerarbeit14 g b schwerarbeitsMonate then
    some (match g with | .maennlich => (720, 540) | .weiblich => (660, 480))
  else none

/-- Der Weg über § 617 Abs 13: für alle nach 1953 geborenen Männer und nach 1958 geborenen Frauen, auch bei Schwerarbeit.
    @key 10008147/p617/abs13/satz1 -/
def weg13 (g : Geschlecht) (b : Geburt) : Option (Nat × Nat) :=
  if altjahrgang g b then none else some (alter13 g b, monate13 g b)

/-- Die Versicherungsmonate einer Person, nach den Arten, die § 607 Abs 12 und § 617 Abs 13 unterscheiden. -/
structure Monate where
  /-- Beitragsmonate der Pflichtversicherung aus Erwerbstätigkeit. -/
  erwerb : Nat
  /-- Beitragsmonate der freiwilligen Versicherung. -/
  freiwillig : Nat
  /-- Ersatzmonate für Kindererziehung (§§ 227a, 228a und GSVG/BSVG). -/
  kinderErsatz : Nat
  /-- Teilversicherung wegen Kindererziehung (§ 8 Abs 1 Z 2 lit g), soweit ohne gleichzeitige Erwerbs-Pflichtversicherung. -/
  kinderTeil : Nat
  /-- Ersatzmonate wegen Wochengeld (§ 227 Abs 1 Z 3). -/
  wochengeldErsatz : Nat
  /-- Teilversicherung wegen Wochengeld (§ 8 Abs 1 Z 2 lit a). -/
  wochengeldTeil : Nat
  /-- Ersatzmonate für Präsenz- oder Zivildienst (§ 227 Abs 1 Z 7 und 8). -/
  dienstErsatz : Nat
  /-- Teilversicherung wegen Präsenz-, Ausbildungs- oder Zivildienst (§ 8 Abs 1 Z 2 lit d und e). -/
  dienstTeil : Nat
  /-- Ersatzmonate wegen Krankengeldbezugs (§ 227 Abs 1 Z 6). -/
  krankengeldErsatz : Nat
  /-- Ersatzmonate nach § 116 Abs 1 Z 1 GSVG oder § 107 Abs 1 Z 1 BSVG, für die der Beitrag entrichtet wurde. -/
  nachgekauft : Nat
  /-- Zeiten mit Arbeitslosengeld oder anderer Leistung nach dem AlVG (Ersatz oder Teilversicherung). -/
  arbeitslos : Nat
  deriving DecidableEq, Repr

/-- § 607 Abs 12 mit den fünf Teilstrichen: Beitragsmonate der Altjahrgänge. Kindererziehung höchstens 60 Ersatzmonate;
    Teilversicherungs- und Arbeitslosenzeiten zählen nicht (10 ObS 24/15z, RS0130111).
    @key 10008147/p607/abs12/s1
    @key 10008147/p607/abs12/strich1
    @key 10008147/p607/abs12/strich2
    @key 10008147/p607/abs12/strich3
    @key 10008147/p607/abs12/strich4
    @key 10008147/p607/abs12/strich5 -/
def beitragsmonate12 (m : Monate) : Nat :=
  m.erwerb + m.freiwillig + min 60 m.kinderErsatz + m.wochengeldErsatz + m.dienstErsatz + m.krankengeldErsatz + m.nachgekauft

/-- § 617 Abs 13 Z 4 und Schlussteil: nur Monate aus Erwerbstätigkeit und die ersten drei Teilstriche, dazu die
    Teilversicherungsmonate der Teilstriche; Kindererziehung insgesamt höchstens 60 Monate.
    @key 10008147/p617/abs13/z4
    @key 10008147/p617/abs13/s1
    @key 10008147/p617/abs13/strich1
    @key 10008147/p617/abs13/strich2
    @key 10008147/p617/abs13/strich3
    @key 10008147/p617/abs13/s2/satz1 -/
def beitragsmonate13 (m : Monate) : Nat :=
  m.erwerb + m.wochengeldErsatz + m.wochengeldTeil + m.dienstErsatz + m.dienstTeil + min 60 (m.kinderErsatz + m.kinderTeil)

/-- § 253b Abs 1 Z 4 (Fassung 2003): schädlich ist eine Pflichtversicherung in der Pensionsversicherung oder ein
    Erwerbseinkommen über der Grenze des § 5 Abs 2. -/
def erwerbSchaedlich (pflichtversichertPV : Bool) (einkommenCent grenzeCent : Nat) : Bool :=
  pflichtversichertPV || decide (grenzeCent < einkommenCent)

/-- Die Angaben zum Antrag. -/
structure Lage where
  /-- Stichtag als Monat (`datum jahr monat`). -/
  stichtag : Nat
  /-- Beitragsmonate der Schwerarbeit in den letzten 240 Kalendermonaten. -/
  schwerarbeitsMonate : Nat
  /-- Die Monate nach Arten. -/
  monate : Monate
  /-- Wartezeit (§ 236) erfüllt. -/
  wartezeit : Wertung
  /-- Pflichtversicherung in der Pensionsversicherung am Stichtag (ohne die Ausnahmen des § 253b Abs 1 Z 4). -/
  pflichtversichertPV : Bool
  /-- Erwerbseinkommen am Stichtag in Cent je Monat. -/
  einkommenCent : Nat
  /-- Grenze des § 5 Abs 2 in Cent. -/
  grenzeCent : Nat
  /-- Es besteht schon ein bescheidmäßig zuerkannter Pensionsanspruch (ohne Hinterbliebenenpensionen). -/
  anderePensionZuerkannt : Bool
  /-- Mindestens ein Versicherungsmonat bis 31. Dezember 2004 (§ 16 Abs 3 APG, nur ab 1955 Geborene). -/
  monatBis2004 : Bool

/-- Alter am Stichtag erreicht und genug Monate auf dem Weg `weg`, gezählt nach seiner Zählweise `zaehlung`. -/
def wegErfuellt (weg : Option (Nat × Nat)) (b : Geburt) (stichtag zaehlung : Nat) : Bool :=
  match weg with
  | some (alter, noetig) => decide (b.idx + alter ≤ stichtag) && decide (noetig ≤ zaehlung)
  | none => false

/-- Frühester Stichtag (Monatserster nach Vollendung des Alters) für eine am `tag` des Geburtsmonats geborene Person:
    Wer am Ersten geboren ist, vollendet das Alter am Vortag, sonst zählt erst der folgende Monatserste. -/
def fruehesterStichtag (b : Geburt) (tag alterMonate : Nat) : Nat :=
  b.idx + alterMonate + (if tag ≤ 1 then 0 else 1)

/-- § 5 Abs 2 APG, Fall „sonst“: Abschlag in Hunderttausendsteln (12600 = 12,6 %) für den Antritt mit `antritt` Lebensmonaten,
    nur für ab 1955 Geborene (§ 1 Abs 3 APG); sonst `none`. -/
def abschlag (g : Geschlecht) (b : Geburt) (antritt : Nat) : Option Nat :=
  if b.jahr < 1955 then none
  else some (APG.Pensionskonto.abschlagProMonat .sonstige * (regelalter g b - antritt))

/-- § 607 Abs 12 und 14, § 617 Abs 13 mit § 253b Abs 1 und 5 (Fassung 2003) und § 16 Abs 3 APG: Anspruch auf die vorzeitige
    Alterspension bei langer Versicherungsdauer. Fehlt eine Voraussetzung, `nein`; sonst so sicher wie die Wartezeit. -/
def anspruch (g : Geschlecht) (b : Geburt) (l : Lage) : Wertung :=
  if decide (1955 ≤ b.jahr) && !l.monatBis2004 then nein
  else if l.anderePensionZuerkannt then nein
  else if erwerbSchaedlich l.pflichtversichertPV l.einkommenCent l.grenzeCent then nein
  else if wegErfuellt (weg12 g b l.schwerarbeitsMonate) b l.stichtag (beitragsmonate12 l.monate) ||
      wegErfuellt (weg13 g b) b l.stichtag (beitragsmonate13 l.monate) then l.wartezeit
  else nein

/-! ## Sätze -/

/-- Ab April 1965 geborene Männer: 62 statt der 63 Jahre der Korridorpension. -/
theorem langzeit_ein_jahr_vor_korridor (b : Geburt) (h : 1965 < b.jahr ∨ (b.jahr = 1965 ∧ 4 ≤ b.monat)) :
    alter13 .maennlich b + 12 = korridoralter b := by
  have h64 : ¬ b.jahr < 1964 := by omega
  have hk : korridoralter b = 63 * 12 := by
    simp only [korridoralter, AustrianLawLean.APG.Pension.quartaleSeit1964, h64, ite_false]
    omega
  simp [alter13, hk]

/-- Frauen der Jahrgänge 1962 bis 1965 haben dieses Alter erst mit dem Regelpensionsalter. -/
theorem frauen_bis_1965_kein_frueherer_antritt (b : Geburt) (h : 1962 ≤ b.jahr ∧ b.jahr ≤ 1965) :
    alter13 .weiblich b = regelalter .weiblich b := by
  obtain ⟨j, m⟩ := b
  have : j = 1962 ∨ j = 1963 ∨ j = 1964 ∨ j = 1965 := by simp at h; omega
  rcases this with rfl | rfl | rfl | rfl <;> by_cases hm : m ≤ 6 <;> simp [alter13, regelalter, hm]

/-- Frauen ab Jahrgang 1966 können früher als mit dem Regelpensionsalter. -/
theorem frauen_ab_1966_frueher (b : Geburt) (h : 1966 ≤ b.jahr) : alter13 .weiblich b < regelalter .weiblich b := by
  have h1 : ¬ b.jahr ≤ 1959 := by omega
  have h2 : b.jahr ≠ 1960 := by omega
  have h3 : b.jahr ≠ 1961 := by omega
  have h4 : ¬ b.jahr ≤ 1963 := by omega
  have h5 : b.jahr ≠ 1964 := by omega
  have h6 : ¬ (b.jahr = 1965 ∧ b.monat ≤ 6) := by omega
  have h7 : ¬ b.jahr < 1964 := by omega
  simp only [alter13, regelalter, h1, h2, h3, h4, h5, h6, h7, ite_false]
  split <;> omega

/-- Die Schwerarbeitsregel des Abs 14 verlangt nie mehr an Alter und Monaten als § 617 Abs 13 (die Zählweise ist verschieden). -/
theorem schwerarbeit14_nie_strenger (g : Geschlecht) (b : Geburt) (s : Nat) (h : schwerarbeit14 g b s = true)
    (a n : Nat) (hw : weg12 g b s = some (a, n)) : a ≤ alter13 g b ∧ n ≤ monate13 g b := by
  cases g
  · simp only [weg12, h, Bool.or_true, ite_true, Option.some.injEq, Prod.mk.injEq] at hw
    simp only [alter13, monate13]; omega
  · simp [schwerarbeit14] at h
    obtain ⟨j, m⟩ := b
    have : j = 1959 ∨ j = 1960 ∨ j = 1961 ∨ j = 1962 ∨ j = 1963 := by simp at h; omega
    rcases this with rfl | rfl | rfl | rfl | rfl <;>
      simp [weg12, schwerarbeit14, h.1] at hw <;> simp [alter13, monate13] <;> omega

/-- Muster: 535 Beitragsmonate aus Arbeit und 24 Monate Arbeitslosengeld. -/
def musterArbeitslos : Monate :=
  ⟨535, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24⟩

theorem arbeitslosengeld_zaehlt_nicht :
    beitragsmonate13 musterArbeitslos = 535 ∧ beitragsmonate12 musterArbeitslos = 535 := by decide

theorem zaehlung_beispiele :
    beitragsmonate13 ⟨400, 10, 40, 30, 0, 0, 0, 0, 5, 7, 0⟩ = 460 ∧
    beitragsmonate12 ⟨400, 10, 40, 30, 0, 0, 0, 0, 5, 7, 0⟩ = 462 ∧
    beitragsmonate13 ⟨400, 0, 61, 0, 1, 2, 3, 4, 0, 0, 0⟩ = 470 ∧
    beitragsmonate12 ⟨400, 0, 61, 0, 1, 2, 3, 4, 0, 0, 0⟩ = 464 ∧
    beitragsmonate13 ⟨400, 0, 0, 61, 0, 0, 0, 0, 0, 0, 0⟩ = 460 ∧
    beitragsmonate12 ⟨400, 0, 0, 61, 0, 0, 0, 0, 0, 0, 0⟩ = 400 := by decide

theorem alter_tabelle :
    (List.map (fun p : Nat × Nat => alter13 .weiblich ⟨p.1, p.2⟩)
      [(1959, 12), (1960, 1), (1961, 7), (1962, 1), (1963, 12), (1964, 6), (1964, 7), (1965, 6), (1965, 7), (1966, 1)]) =
      [684, 696, 708, 720, 720, 726, 732, 738, 744, 744] ∧
    (List.map (fun p : Nat × Nat => monate13 .weiblich ⟨p.1, p.2⟩) [(1959, 1), (1960, 1), (1961, 1), (1962, 1), (1970, 1)]) =
      [504, 516, 528, 540, 540] ∧
    alter13 .maennlich ⟨1980, 1⟩ = 744 ∧ monate13 .maennlich ⟨1980, 1⟩ = 540 := by decide

theorem langzeit_wege_beispiele :
    weg12 .maennlich ⟨1953, 12⟩ 0 = some (720, 540) ∧ weg12 .maennlich ⟨1954, 1⟩ 0 = none ∧
    weg12 .maennlich ⟨1954, 1⟩ 120 = some (720, 540) ∧ weg12 .maennlich ⟨1958, 12⟩ 119 = none ∧
    weg12 .maennlich ⟨1959, 1⟩ 200 = none ∧ weg12 .weiblich ⟨1958, 12⟩ 0 = some (660, 480) ∧
    weg12 .weiblich ⟨1959, 1⟩ 120 = some (660, 480) ∧ weg12 .weiblich ⟨1964, 1⟩ 120 = none ∧
    weg13 .maennlich ⟨1953, 12⟩ = none ∧ weg13 .maennlich ⟨1954, 1⟩ = some (744, 540) ∧
    weg13 .weiblich ⟨1958, 12⟩ = none ∧ weg13 .weiblich ⟨1959, 1⟩ = some (684, 504) := by decide

/-- Muster: März 1965 geborener Mann mit 540 Beitragsmonaten aus Arbeit; 62 im März 2027. -/
def musterLage : Lage :=
  ⟨datum 2027 3, 0, ⟨540, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩, ja, false, 0, 55110, false, true⟩

theorem schwerarbeit14_jahrgaenge :
    schwerarbeit14 .maennlich ⟨1953, 12⟩ 120 = false ∧ schwerarbeit14 .maennlich ⟨1958, 12⟩ 120 = true ∧
    schwerarbeit14 .maennlich ⟨1959, 1⟩ 120 = false ∧ schwerarbeit14 .weiblich ⟨1963, 12⟩ 120 = true ∧
    anspruch .maennlich ⟨1958, 1⟩ { musterLage with
      stichtag := datum 2027 1, schwerarbeitsMonate := 120, monate := ⟨500, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ } = ja := by decide

theorem langzeit_anspruch_beispiele :
    anspruch .maennlich ⟨1965, 3⟩ musterLage = ja ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with stichtag := datum 2027 2 } = nein ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with monate := ⟨539, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ } = nein ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with wartezeit := offen } = offen ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with einkommenCent := 55110 } = ja ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with einkommenCent := 55111 } = nein ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with pflichtversichertPV := true } = nein ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with anderePensionZuerkannt := true } = nein ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with monatBis2004 := false } = nein ∧
    anspruch .maennlich ⟨1954, 12⟩ { musterLage with monatBis2004 := false } = ja ∧
    anspruch .maennlich ⟨1955, 1⟩ { musterLage with monatBis2004 := false } = nein := by decide

/-- 1958 geborener Schwerarbeiter mit 500 Monaten aus Erwerbstätigkeit und 40 Monaten Teilversicherung wegen Präsenzdienst:
    nach Abs 14 zu wenig Monate, nach § 617 Abs 13 genug. -/
theorem schwerarbeit_zaehlt_auch_nach_617 :
    anspruch .maennlich ⟨1958, 1⟩ { musterLage with
      stichtag := datum 2027 1, schwerarbeitsMonate := 120, monate := ⟨500, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0⟩ } = ja ∧
    beitragsmonate12 ⟨500, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0⟩ = 500 := by decide

/-- Frühester Stichtag: am Ersten geboren im Monat selbst, sonst erst einen Monat später. -/
theorem fruehester_stichtag_beispiele :
    fruehesterStichtag ⟨1965, 3⟩ 1 744 = datum 2027 3 ∧ fruehesterStichtag ⟨1965, 3⟩ 2 744 = datum 2027 4 ∧
    fruehesterStichtag ⟨1965, 3⟩ 31 744 = datum 2027 4 := by decide

/-- Abschlag „sonst“: 36 Monate früher 12,6 %, 6 Monate 2,1 %; vor 1955 Geborene nicht gerechnet. -/
theorem abschlag_beispiele :
    abschlag .maennlich ⟨1965, 3⟩ 744 = some 12600 ∧ abschlag .weiblich ⟨1966, 3⟩ 744 = some 2100 ∧
    abschlag .maennlich ⟨1955, 1⟩ 780 = some 0 ∧ abschlag .maennlich ⟨1954, 12⟩ 744 = none := by decide

end AustrianLawLean.ASVG.Langzeitversicherte617
