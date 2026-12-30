import AustrianLawLean.ZDG.Verlaengerung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Aufschubgrenze

/-!
# Befreiung, Aufschub, Teilung und außerordentlicher Zivildienst (§§ 7 Abs 3, 13, 13a, 14, 21 Abs 3 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 7 (`NOR40282451`), § 13 (`NOR40263251`),
§ 13a (`NOR40068159`), § 14 (`NOR40068160`), § 21 (`NOR40282457`), § 21a (`NOR40282458`, seit 29. Dezember 2026; siehe `ZDG.Verlaengerung`).

Zitate:
* **§ 7 Abs 3 ZDG:** „Dem Zivildienstpflichtigen kann auf Antrag vor der Zuweisung eine einmalige Teilung der Zivildienstleistung gewährt
  werden, wenn dies besonders berücksichtigungswürdige wirtschaftliche oder familiäre Interessen erfordern und der Zivildienstpflichtige die
  Zustimmung zur Teilung durch die Einrichtung nach § 8 Abs. 3 gleichzeitig mit dem Antrag einbringt.“
* **§ 13 Abs 1 ZDG:** „Die Zivildienstserviceagentur hat den Zivildienstpflichtigen – gleichgültig ob er bereits Zivildienst leistet oder noch
  nicht – von der Verpflichtung zur Leistung des ordentlichen Zivildienstes zu befreien“ 1. „von Amts wegen, wenn und solange es Belange des
  Zivildienstes oder sonstige öffentliche Interessen – insbesondere gesamtwirtschaftliche, familienpolitische oder Interessen der
  Entwicklungshilfe – erfordern,“ 2. „auf Antrag des Zivildienstpflichtigen, wenn und solange es besonders berücksichtigungswürdige
  wirtschaftliche oder familiäre Interessen erfordern.“ **Abs 3:** „Die Zivildienstserviceagentur hat die Befreiung (Abs. 1) zu widerrufen, wenn
  die Voraussetzung für die Befreiung wegfällt.“ **Abs 4:** „Der auf seinen Antrag von der Leistung des Zivildienstes befreite
  Zivildienstpflichtige hat das weitere Vorliegen der Voraussetzung jedes dritte Jahr der Zivildienstserviceagentur nachzuweisen und den Wegfall
  der Voraussetzung unverzüglich der Zivildienstserviceagentur mitzuteilen. Wird ein solcher Nachweis nicht erbracht, so tritt der Bescheid über
  die Befreiung nach einem weiteren Monat außer Kraft.“
* **§ 13a Abs 1 ZDG:** „Von der Verpflichtung zur Leistung des Zivildienstes sind folgende, einer gesetzlich anerkannten Kirche oder
  Religionsgesellschaft angehörende Zivildienstpflichtige befreit: 1. ausgeweihte Priester, 2. Personen, die auf Grund absolvierter
  theologischer Studien im Seelsorgedienst oder in einem geistlichen Lehramt tätig sind, 3. Ordenspersonen, die die ewigen Gelübde abgelegt
  haben, und 4. Studierende der Theologie, die sich auf ein geistliches Amt vorbereiten.“
* **§ 14 Abs 1 ZDG:** „Zivildienstpflichtigen, die zu dem im § 25 Abs. 1 Z 4 WG 2001 genannten Zeitpunkt in Berufsvorbereitung, Schul- oder
  Hochschulausbildung stehen, ist – sofern Erfordernisse des Zivildienstes nicht entgegenstehen – auf deren Antrag der Antritt des ordentlichen
  Zivildienstes bis zum Abschluß der begonnenen Ausbildung oder Berufsvorbereitung, längstens jedoch bis zum Ablauf des 15. September des
  Kalenderjahres aufzuschieben, in dem die Zivildienstpflichtigen das 28. Lebensjahr vollenden.“ **Abs 2:** „Zivildienstpflichtigen ist auf
  Antrag der ordentliche Zivildienst aufzuschieben, wenn Erfordernisse des Zivildienstes nicht entgegenstehen, sie noch nicht zum ordentlichen
  Zivildienst mit Dienstantritt innerhalb eines Jahres nach Wirksamwerden der Zivildiensterklärung oder nach Ende des Aufschubes gemäß Abs. 1
  zugewiesen sind und durch die Unterbrechung einer Berufsvorbereitung, Schul- oder Hochschulausbildung, die sie nach dem in § 25 Abs. 1 Z 4
  WG 2001 genannten Zeitpunkt begonnen haben, einen bedeutenden Nachteil erleiden würden. Dasselbe gilt, wenn der Zivildienstpflichtige ohne
  zugewiesen zu sein, eine weiterführende Ausbildung, etwa ein Hochschulstudium, begonnen hat und eine Unterbrechung der Ausbildung eine
  außerordentliche Härte bedeuten würde.“ **Abs 4:** „§ 13 Abs. 3 und 4 gilt mit der Maßgabe, daß der Nachweis jedes zweite Jahr zu erbringen
  ist.“
* **§ 21 Abs 3 ZDG:** „Die Pflicht, außerordentlichen Zivildienst zu leisten, erlischt mit der Vollendung des 50. Lebensjahres.“
* **§ 21 Abs 2 ZDG:** „Die §§ 8 (ausgenommen Abs. 2), 9, 11 (ausgenommen Abs. 1, soweit dieser die Angabe des Zeitpunktes, in dem der
  Zivildienst endet, und den Ausspruch der Verpflichtung nach Abs. 1 letzter Satz betrifft), 12, 13, 13a, 15, 17, 18, 19, 19a und 20 sind
  anzuwenden.“
* **§ 21a Abs 1 Satz 2 ZDG** (seit 29. Dezember 2026): „Aus diesem Anlass ist bescheidmäßig die Verpflichtung zur Leistung des
  außerordentlichen Zivildienstes für die Dauer von bis zu zwei Monaten innerhalb von zwei Jahren ab dem Datum des Endes der Ableistung des
  Zivildienstes festzustellen, falls der außerordentliche Zivildienst in den Fällen des § 21 Abs. 1 vom zuständigen Bundesminister durch
  Verordnung angeordnet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 7 Abs 3 (Teilung) steht seit dem 19. Juli 2024 im Gesetz (bis dahin `NOR40122076` ohne Abs 3); `teilungMoeglich` gibt für frühere
Anträge `none`. § 13 Abs 1 Z 2 nannte bis 18. Juli 2024 auch Interessen aus einer eingetragenen Partnerschaft (`NOR40122081`); das Modell
führt die privaten Interessen als Wertung. § 14 steht seit 1. Oktober 2005 in `NOR40068160`; die Vorfassung (`NOR12065691`) hatte dieselben
Voraussetzungen und dieselbe Höchstgrenze (mit Verweis auf § 36a Abs 3 WG). Aufschübe vor dem 1. Jänner 1997 gelten nach § 76 Abs 1 als
solche nach § 14 (nicht modelliert). § 21 Abs 3 steht in `NOR40014277` gleich.

**Zum Inkrafttreten der Novelle 2024:** § 76c Abs 39 nennt für BGBl. I Nr. 104/2024 als Tag ‚XX. XXXX 202X‘, so auch die Kundmachung
selbst. Ohne gültige Angabe wendet das Modell Art 49 Abs 1 B-VG (`NOR40152501`) an (**Annahme**, eigene Folgerung): Das Gesetz tritt mit Ablauf
des Tages seiner Kundmachung (18. Juli 2024) in Kraft, also ab dem 19. Juli 2024. Das ist auch das Datum, das das RIS den neuen Fassungen
gibt.

**Geburt am 1. Jänner:** Die Höchstgrenze des § 14 ist dann offen (`Grundlagen.Aufschubgrenze`, gemeinsam mit § 26 WG 2001).

## Rechtsprechung

* VwGH 9. 6. 2022, Ra 2022/11/0061 (ECLI:AT:VWGH:2022:RA2022110061.L01): Wer seine wirtschaftlichen Angelegenheiten nicht mit der zu
  erwartenden Dienstleistung harmonisiert, kann daraus keine besonders rücksichtswürdigen Interessen ableiten (in die Wertung `privat`).
* VwGH 22. 4. 2008, 2008/11/0005 (ECLI:AT:VWGH:2008:2008110005.X01): Die Befreiung verlangt Interessen des Zivildienstpflichtigen »SELBST«,
  nicht bloß der von ihm betreuten Personen (dort: Künstler einer Agentur).
* VwGH 20. 3. 2001, 99/11/0044 (ECLI:AT:VWGH:2001:1999110044.X01): Die mit dem Zivildienst verbundene Verhinderung eines zügigen Studiums
  »stellt für sich allein noch keinen bedeutenden Nachteil iSd Gesetzes dar« (in die Wertung `bedeutenderNachteil`).
* VwGH 26. 9. 2013, 2013/11/0165 (ECLI:AT:VWGH:2013:2013110165.X01): Für § 14 Abs 2 Satz 1 kommt es darauf an, dass der Antragsteller bei
  Erlassung des Bescheids nicht so zugewiesen war, dass er den Zivildienst binnen Jahresfrist anzutreten hatte. Die Entscheidung erging nach
  dem Sachverhalt innerhalb eines Jahres nach der Zivildiensterklärung (siehe Spannungen).
* VwGH 23. 5. 2000, 2000/11/0009 (ECLI:AT:VWGH:2000:2000110009.X01): Wurde innerhalb der Einjahresfrist entschieden, ohne dass zugewiesen war,
  war der Antrag »am zweiten Satz des § 14 Abs 2 ZDG zu messen« (siehe Spannungen).

Abgefragt beim VwGH (nur Rechtssätze): „ZDG 1986 §13“ (85 Treffer, die 20 jüngsten gelesen), „§14“ (79; die 20 jüngsten gelesen,
dazu die Treffer zur Einjahresfrist). Die übrigen Treffer sind nicht gelesen.

## Spannungen

### Innerhalb der Einjahresfrist misst ein Teil der Rechtsprechung den Antrag nur am zweiten Satz

**Art:** Gerichte

**Wortlaut:** § 14 Abs 2: „Dasselbe gilt, wenn der Zivildienstpflichtige ohne zugewiesen zu sein, eine weiterführende Ausbildung, etwa ein
Hochschulstudium, begonnen hat und eine Unterbrechung der Ausbildung eine außerordentliche Härte bedeuten würde.“ (`NOR40068160`)

**Rechtsprechung:** VwGH 23. 5. 2000, 2000/11/0009 (ECLI:AT:VWGH:2000:2000110009.X01): »Damit war sein Aufschiebungsantrag am zweiten Satz des § 14 Abs 2 ZDG zu messen«

VwGH 17. 11. 1998, 98/11/0122 (ECLI:AT:VWGH:1998:1998110122.X02): »Andernfalls ist der Aufschubantrag an § 14 Abs 2 erster Satz ZDG idF der ZDGNov 1996 zu messen«
(‚andernfalls‘: wenn die Ausbildung nicht dieselbe ist wie die, für die schon ein Aufschub bewilligt wurde; ob das Jahr schon abgelaufen war, sagt
der Rechtssatz nicht)

VwGH 20. 2. 2013, 2012/11/0081 (ECLI:AT:VWGH:2013:2012110081.X01): Für Satz 1 kommt es darauf an, dass der Antragsteller bei Erlassung des
Bescheids nicht so zugewiesen war, dass er den Zivildienst binnen Jahresfrist anzutreten hatte.

VwGH 26. 9. 2013, 2013/11/0165 (ECLI:AT:VWGH:2013:2013110165.X00, Erkenntnis im Volltext): Antrag vom 11. 5. 2012, erstmals tauglich am 17. 11. 2011.
Die Zivildiensterklärung folgt der Tauglichkeit, der Bescheid vom 3. 10. 2012 erging also innerhalb eines Jahres nach ihrem Wirksamwerden (eigene
Folgerung aus den Daten). Der VwGH maß den Antrag an § 14 Abs 2 und wandte Satz 1 an (bedeutender Nachteil; die Beschwerde wurde abgewiesen).
Ob das Jahr noch lief, erörtert er nicht.

**Modell:** Vor Ablauf des Jahres ist sowohl der bedeutende Nachteil (Satz 1) als auch die außerordentliche Härte ohne weiterführende Ausbildung
`offen` (`haerte_vor_ablauf`).

## Befunde

* **Der 15. September hängt am Geburtsjahr (`aufschub_hoechstens`).** Der Aufschub endet spätestens mit dem 15. September des Jahres, in dem das
  28. Lebensjahr vollendet wird; bei Geburt am 31. Dezember und am darauf folgenden 1. Jänner ist es derselbe Tag.
* **Ein Monat nach dem versäumten Nachweis (`ausserKraft_nach_nachweis`).** Ein Befreiungsbescheid tritt nicht schon mit dem Fälligkeitstag des
  Nachweises, sondern erst einen Monat danach außer Kraft.
* **Der Verweis für den außerordentlichen Zivildienst nennt weder § 8 Abs 2 noch §§ 14 und 16 (`verweis_ohne_aufschub`).**

## Nicht modelliert

* @nicht-modelliert 10005603/p21a/abs1/satz1: Bestätigung über Beginn und Ende.
* @nicht-modelliert 10005603/p21a/abs2: Einschränkung der Anordnung durch Verordnung (Sparten, Länder, Zeit).
* @nicht-modelliert 10005603/p21a/abs3: Antritt am übernächsten Arbeitstag, ohne eigene Rechnung.
* @nicht-modelliert 10005603/p21a/abs4: Wahl der Einrichtung.

* Die Fälligkeit „jedes dritte Jahr“ bzw. „jedes zweite Jahr“: Ab welchem Tag gezählt wird, sagt der Text nicht; der Fälligkeitstag ist eine
  Eingabe.
* Was „besonders berücksichtigungswürdige“ Interessen, „bedeutender Nachteil“ und „außerordentliche Härte“ sind (Wertungen); § 13 Abs 2 und
  § 14 Abs 4 Satz 1 (der Bescheid setzt den Zuweisungsbescheid außer Kraft); § 14 Abs 5 (Mitteilung; Strafe siehe `ZDG.Strafen`); der Zeitpunkt
  des § 25 Abs 1 Z 4 WG 2001 (Eingabe).
* Zeitpunkt und Dauer der Teilung (§ 7 Abs 3 Satz 2), § 7 Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 Abs 3, 13, 13a, 14, 21 Abs 3 ZDG | `aufschub_hoechstens`, `ausserKraft_nach_nachweis`, `ausserordentlich_bis_50`

namespace AustrianLawLean.ZDG.Aufschub

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)

/-! ## Befreiung (§ 13) -/

/-- Der Weg zur Befreiung nach § 13 Abs 1. -/
structure Befreiung where
  /-- Z 2: Es liegt ein Antrag des Zivildienstpflichtigen vor. -/
  antrag : Bool
  /-- Z 1: Belange des Zivildienstes oder sonstige öffentliche Interessen erfordern die Befreiung (Wertung). -/
  oeffentlich : Wertung
  /-- Z 2: Besonders berücksichtigungswürdige wirtschaftliche oder familiäre Interessen erfordern sie (Wertung). -/
  privat : Wertung

/-- § 13 Abs 1 Z 1 und 2: Ist zu befreien? Von Amts wegen aus öffentlichen Interessen, auf Antrag auch aus privaten. Ohne Antrag zählen private
    Interessen allein nicht.
    @key 10005603/p13/abs1
    @nicht-modelliert 10005603/p13/abs2: Wirkung auf einen Zuweisungsbescheid, keine Rechenregel. -/
def zuBefreien (b : Befreiung) : Wertung :=
  b.oeffentlich.oder ((Wertung.ofBool b.antrag).und b.privat)

/-- § 13 Abs 3: Ist die Befreiung zu widerrufen? Wenn die Voraussetzung wegfällt.
    @key 10005603/p13/abs3 -/
def zuWiderrufen (b : Befreiung) : Wertung := (zuBefreien b).nicht

/-- § 13 Abs 4 Satz 2: Gilt der Befreiungsbescheid am Tag `tag` noch, gemessen an dem Nachweis, der zum Tag `faellig` zu erbringen ist?
    Die Pflicht trifft den auf Antrag Befreiten (`aufAntrag`). `nachweis` ist der Tag, an dem der Nachweis **für diesen Termin** erbracht
    wurde. Ohne ihn tritt der Bescheid nach einem weiteren Monat außer Kraft (Monatsfrist mit Klemmregel; ob ein freier Tag verschiebt, ist
    offen). Ob ein Nachweis erst im weiteren Monat noch rettet, sagt der Text nicht (`offen`).
    @key 10005603/p13/abs4/satz2
    @key 10005603/p14/abs4/satz2
    @nicht-modelliert 10005603/p13/abs4/satz1: Nachweis- und Mitteilungspflicht; ab wann die drei (beim Aufschub zwei) Jahre zählen, sagt der Text nicht, der Fälligkeitstag ist Eingabe.
    @nicht-modelliert 10005603/p13/abs4/satz3: Aufhebungsvermerk. -/
def gilt (aufAntrag : Bool) (faellig : Datum) (nachweis : Option Datum) (tag : Datum) : Wertung :=
  if !aufAntrag || nachweis.any (fun n => Datum.le n faellig) then .ja
  else
    let frist := rechtzeitigMitOderOhneVerschiebung (plusMonate faellig 1) tag
    if nachweis.any (fun n => rechtzeitigMitOderOhneVerschiebung (plusMonate faellig 1) n != .nein) then frist.oder .offen else frist

/-- Ausgewiesen (folgt aus der Definition): Ohne Antrag folgt die Befreiung nur aus öffentlichen Interessen. -/
theorem ohne_antrag_nur_oeffentlich (b : Befreiung) (h : b.antrag = false) : zuBefreien b = b.oeffentlich := by
  cases ho : b.oeffentlich <;> cases hp : b.privat <;> simp [zuBefreien, h, ho, hp, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- Befund: Ein Befreiungsbescheid gilt am Fälligkeitstag des Nachweises noch, und bis einen Monat danach. -/
theorem ausserKraft_nach_nachweis :
    gilt true ⟨2027, 3, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧
    gilt true ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ = .ja ∧
    gilt true ⟨2027, 3, 1⟩ none ⟨2027, 4, 2⟩ = .nein ∧
    gilt true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2029, 1, 1⟩ = .ja := by
  decide +kernel

/-- Beispiele: ein Nachweis im weiteren Monat lässt danach offen, ein späterer nicht; die Befreiung von Amts wegen hat keinen Nachweis. -/
example :
    gilt true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2029, 1, 1⟩ = .offen ∧
    gilt true ⟨2027, 3, 1⟩ (some ⟨2027, 4, 2⟩) ⟨2029, 1, 1⟩ = .nein ∧
    gilt false ⟨2027, 3, 1⟩ none ⟨2029, 1, 1⟩ = .ja := by
  decide +kernel

/-- Beispiele zu § 13 Abs 1: öffentliches Interesse genügt ohne Antrag; private Interessen nur mit Antrag; ein offenes Interesse bleibt
    offen. -/
example :
    zuBefreien ⟨false, .ja, .nein⟩ = .ja ∧
    zuBefreien ⟨false, .nein, .ja⟩ = .nein ∧
    zuBefreien ⟨true, .nein, .ja⟩ = .ja ∧
    zuBefreien ⟨true, .nein, .offen⟩ = .offen ∧
    zuWiderrufen ⟨true, .nein, .nein⟩ = .ja ∧
    zuWiderrufen ⟨true, .nein, .ja⟩ = .nein := by
  decide

/-! ## Geistliche (§ 13a) -/

/-- § 13a Abs 1 Z 1 bis 4. -/
inductive Geistlich where
  /-- Z 1: ausgeweihter Priester. -/
  | priester
  /-- Z 2: auf Grund absolvierter theologischer Studien in Seelsorge oder geistlichem Lehramt tätig. -/
  | seelsorge
  /-- Z 3: Ordensperson mit ewigen Gelübden. -/
  | ewigeGeluebde
  /-- Z 4: Theologiestudent, der sich auf ein geistliches Amt vorbereitet. -/
  | theologieStudium
  /-- Keine dieser Stellungen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 13a Abs 1: befreit, wer einer gesetzlich anerkannten Kirche oder Religionsgesellschaft angehört und eine der Stellungen der Z 1 bis 4
    hat.
    @key 10005603/p13a/abs1
    @nicht-modelliert 10005603/p13a/abs2: Mitteilungspflicht (Strafe: § 66). -/
def geistlichBefreit (anerkannteKirche : Bool) (g : Geistlich) : Bool :=
  anerkannteKirche && g != .keine

/-- Beispiele: ein Priester einer anerkannten Kirche ist befreit, derselbe ohne Anerkennung nicht, ein Laie nicht. -/
example :
    geistlichBefreit true .priester = true ∧ geistlichBefreit true .seelsorge = true ∧ geistlichBefreit true .ewigeGeluebde = true ∧
    geistlichBefreit true .theologieStudium = true ∧ geistlichBefreit false .priester = false ∧ geistlichBefreit true .keine = false := by
  decide

/-! ## Aufschub (§ 14) -/

/-- § 14 Abs 1 und 3: die Höchstgrenze, der 15. September des Jahres, in dem das 28. Lebensjahr vollendet wird. `none` bei Geburt am
    1. Jänner, weil offen ist, in welchem Jahr es vollendet ist (`Grundlagen.Aufschubgrenze`).
    @key 10005603/p14/abs1/satz1 -/
def aufschubHoechstens (geburt : Datum) : Option Datum := Aufschubgrenze.grenze geburt

/-- § 14 Abs 1: Voraussetzungen des Aufschubs wegen einer bereits laufenden Ausbildung. -/
structure AufschubEins where
  /-- Es liegt ein Antrag vor. -/
  antrag : Bool
  /-- Berufsvorbereitung, Schul- oder Hochschulausbildung zum Zeitpunkt des § 25 Abs 1 Z 4 WG 2001 (bei Erklärung nach vollständigem
      Grundwehrdienst: beim Entstehen der Zivildienstpflicht, § 14 Abs 1 Satz 2). -/
  inAusbildungZumStichtag : Bool
  /-- Erfordernisse des Zivildienstes stehen entgegen (Wertung). -/
  erfordernisseDagegen : Wertung
  /-- § 14 Abs 1: Die Ausbildung ist am Entscheidungstag bereits abgeschlossen (aufgeschoben wird nur „bis zum Abschluß“). -/
  abgeschlossen : Bool

/-- § 14 Abs 1: Ist auf Antrag am Tag `tag` aufzuschieben? Nach dem 15. September der Höchstgrenze und nach Abschluss der
    Ausbildung nicht mehr.
    @key 10005603/p14/abs1/satz2 -/
def aufschubEins (tag geburt : Datum) (a : AufschubEins) : Wertung :=
  (Aufschubgrenze.vorbei geburt tag).nicht.und
    ((Wertung.ofBool (a.antrag && a.inAusbildungZumStichtag && !a.abgeschlossen)).und a.erfordernisseDagegen.nicht)

/-- § 14 Abs 1 und 3: bis wann der Aufschub reicht: Abschluss der Ausbildung, längstens die Höchstgrenze.
    @key 10005603/p14/abs3
    @nicht-modelliert 10005603/p14/abs4/satz1: Wirkung auf einen Zuweisungsbescheid, keine Rechenregel.
    @nicht-modelliert 10005603/p14/abs5: Mitteilungspflicht. -/
def aufschubBis (geburt abschluss : Datum) : Option Datum := Aufschubgrenze.bis geburt abschluss

/-- § 14 Abs 2: Voraussetzungen des Aufschubs wegen einer später begonnenen Ausbildung. -/
structure AufschubZwei where
  /-- Es liegt ein Antrag vor. -/
  antrag : Bool
  /-- Erfordernisse des Zivildienstes stehen entgegen (Wertung). -/
  erfordernisseDagegen : Wertung
  /-- Satz 1: bereits zugewiesen mit Dienstantritt innerhalb eines Jahres nach Wirksamwerden der Erklärung oder nach Ende des Aufschubs
      nach Abs 1. -/
  zugewiesenImJahr : Bool
  /-- Satz 1: Es wird entschieden, bevor das Jahr nach Wirksamwerden der Erklärung (bzw. nach Ende des Aufschubs) abgelaufen ist. -/
  vorAblaufDesJahres : Bool
  /-- Satz 1: die Ausbildung wurde nach dem Zeitpunkt des § 25 Abs 1 Z 4 WG 2001 begonnen. -/
  ausbildungNachStichtag : Bool
  /-- Satz 1: Die Unterbrechung wäre ein bedeutender Nachteil (Wertung). -/
  bedeutenderNachteil : Wertung
  /-- Satz 2: eine weiterführende Ausbildung wurde ohne Zuweisung begonnen. -/
  weiterfuehrendOhneZuweisung : Bool
  /-- Satz 2: Die Unterbrechung wäre eine außerordentliche Härte (Wertung). -/
  ausserordentlicheHaerte : Wertung

/-- § 14 Abs 2 Satz 1 und 2: Ist auf Antrag aufzuschieben? „Dasselbe gilt“ (Satz 2) übernimmt Antrag und entgegenstehende Erfordernisse
    (Lesart); die fehlende Zuweisung steht dort selbst. Ob vor Ablauf des Jahres Satz 1 greift oder der Antrag an Satz 2 zu messen ist, ist
    offen (siehe Spannungen im Kopf); deshalb bleibt dort auch die außerordentliche Härte ohne weiterführende Ausbildung offen.
    @key 10005603/p14/abs2 -/
def aufschubZwei (tag geburt : Datum) (a : AufschubZwei) : Wertung :=
  (Aufschubgrenze.vorbei geburt tag).nicht.und <|
  (Wertung.ofBool a.antrag).und <| a.erfordernisseDagegen.nicht.und <|
    (((Wertung.ofBool (!a.zugewiesenImJahr && a.ausbildungNachStichtag)).und a.bedeutenderNachteil).und
        (if a.vorAblaufDesJahres then .offen else .ja)).oder
      (((Wertung.ofBool a.weiterfuehrendOhneZuweisung).und a.ausserordentlicheHaerte).oder
        ((Wertung.ofBool (a.vorAblaufDesJahres && !a.zugewiesenImJahr)).und (a.ausserordentlicheHaerte.und .offen)))

/-- Befund: Ein festgestelltes Ende liegt nie nach dem 15. September des Jahres des 28. Geburtstags. -/
theorem aufschub_hoechstens (geburt abschluss ende : Datum) (h : aufschubBis geburt abschluss = some ende) :
    Datum.le ende (Aufschubgrenze.spaete geburt) = true :=
  Aufschubgrenze.bis_hoechstens_spaet geburt abschluss ende h

/-- Beispiele: geboren am 2. Juni 2004, Höchstgrenze 15. September 2032; Abschluss im Juli 2030 gilt selbst, im Jahr 2035 gilt die Grenze.
    Geboren am 31. Dezember 2004: ebenfalls 2032; am 1. Jänner 2005: offen; am 2. Jänner 2005: 2033. Am 16. September 2032 ist der Aufschub
    eines am 1. Jänner 2005 Geborenen weder sicher noch sicher nicht möglich. -/
example :
    aufschubBis ⟨2004, 6, 2⟩ ⟨2030, 7, 1⟩ = some ⟨2030, 7, 1⟩ ∧
    aufschubBis ⟨2004, 6, 2⟩ ⟨2035, 7, 1⟩ = some ⟨2032, 9, 15⟩ ∧
    aufschubHoechstens ⟨2004, 12, 31⟩ = some ⟨2032, 9, 15⟩ ∧
    aufschubHoechstens ⟨2005, 1, 1⟩ = none ∧
    aufschubHoechstens ⟨2005, 1, 2⟩ = some ⟨2033, 9, 15⟩ ∧
    aufschubEins ⟨2032, 9, 16⟩ ⟨2005, 1, 1⟩ ⟨true, true, .nein, false⟩ = .offen ∧
    aufschubEins ⟨2032, 9, 16⟩ ⟨2005, 1, 1⟩ ⟨false, true, .nein, false⟩ = .nein ∧
    aufschubZwei ⟨2033, 9, 16⟩ ⟨2005, 1, 1⟩ ⟨true, .nein, false, false, true, .ja, false, .nein⟩ = .nein := by
  decide +kernel

/-- Befund: Vor Ablauf des Jahres bleibt die außerordentliche Härte auch ohne weiterführende Ausbildung offen, danach reicht sie allein nicht. -/
theorem haerte_vor_ablauf :
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, true, false, .nein, false, .ja⟩ = .offen ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, false, .nein, false, .ja⟩ = .nein ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, true, true, false, .nein, false, .ja⟩ = .nein := by
  decide +kernel

/-- Beispiele zu § 14 Abs 1 und 2; vor Ablauf des Jahres bleibt der Weg über den bedeutenden Nachteil offen. -/
example :
    aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, true, .nein, false⟩ = .ja ∧
    aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, true, .nein, true⟩ = .nein ∧ aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, true, .ja, false⟩ = .nein ∧ aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨false, true, .nein, false⟩ = .nein ∧
    aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, false, .nein, false⟩ = .nein ∧ aufschubEins ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, true, .offen, false⟩ = .offen ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .ja, false, .nein⟩ = .ja ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, true, true, .ja, false, .nein⟩ = .offen ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, true, false, true, .ja, false, .nein⟩ = .nein ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, true, false, false, .nein, true, .ja⟩ = .ja ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨false, .nein, false, false, true, .ja, true, .ja⟩ = .nein ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .offen, false, .nein⟩ = .offen ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .ja, false, false, true, .ja, true, .ja⟩ = .nein := by
  decide +kernel

/-- Beispiele: Am 15. September 2032 noch, am Tag danach nicht mehr (geboren 2. Juni 2004). -/
example :
    aufschubEins ⟨2032, 9, 15⟩ ⟨2004, 6, 2⟩ ⟨true, true, .nein, false⟩ = .ja ∧ aufschubEins ⟨2032, 9, 16⟩ ⟨2004, 6, 2⟩ ⟨true, true, .nein, false⟩ = .nein ∧
    aufschubZwei ⟨2032, 9, 16⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .ja, false, .nein⟩ = .nein := by
  decide +kernel

/-! ## Teilung (§ 7 Abs 3) und außerordentlicher Zivildienst (§ 21 Abs 3) -/

/-- § 7 Abs 3: Antrag auf einmalige Teilung der Zivildienstleistung. -/
structure Teilung where
  /-- Der Antrag kommt vor der Zuweisung. -/
  vorZuweisung : Bool
  /-- Die Zustimmung der Einrichtung wird gleichzeitig mit dem Antrag eingebracht. -/
  zustimmungGleichzeitig : Bool
  /-- Schon einmal gewährt (die Teilung ist einmalig). -/
  schonGewaehrt : Bool
  /-- Besonders berücksichtigungswürdige wirtschaftliche oder familiäre Interessen erfordern sie (Wertung). -/
  interessen : Wertung

/-- § 7 Abs 3 steht seit dem 19. Juli 2024 im Gesetz (BGBl. I Nr. 104/2024; die Fassung bis 18. Juli 2024, `NOR40122076`, hat
    keinen Abs 3). -/
def abTeilung : Datum := ⟨2024, 7, 19⟩

/-- § 7 Abs 3: Kann die Teilung bei einem Antrag am Tag `antrag` gewährt werden? Der Text gibt eine Befugnis („kann“): `ja` bedeutet, die
    Voraussetzungen sind erfüllt, nicht, dass ein Anspruch besteht. Vor dem 19. Juli 2024 `none`.
    @key 10005603/p7/abs3/satz1
    @nicht-modelliert 10005603/p7/abs1: In `ZDG.Dauer` modelliert.
    @nicht-modelliert 10005603/p7/abs2: In `ZDG.Dauer` modelliert.
    @nicht-modelliert 10005603/p7/abs3/satz2: Inhalt des Zuweisungsbescheids.
    @nicht-modelliert 10005603/p7/abs4: Ununterbrochene Leistung, mit den dort genannten Ausnahmen; keine eigene Rechenregel. -/
def teilungMoeglich (antrag : Datum) (t : Teilung) : Option Wertung :=
  if Datum.lt antrag abTeilung then none
  else some ((Wertung.ofBool (t.vorZuweisung && t.zustimmungGleichzeitig && !t.schonGewaehrt)).und t.interessen)

/-- § 21 Abs 3: Besteht die Pflicht zum außerordentlichen Zivildienst noch? Sie erlischt mit der Vollendung des 50. Lebensjahres (§ 903
    ABGB: mit dem Beginn des Geburtstags, wie in `ZDG.Dauer`).
    @key 10005603/p21/abs3 -/
def ausserordentlichPflichtig (geburt tag : Datum) : Bool := !vollendetAmAnfang geburt tag 50

/-- Befund: Die Pflicht zum außerordentlichen Zivildienst besteht am Tag vor dem 50. Geburtstag noch, am Geburtstag nicht mehr. -/
theorem ausserordentlich_bis_50 :
    ausserordentlichPflichtig ⟨1980, 5, 10⟩ ⟨2030, 5, 9⟩ = true ∧ ausserordentlichPflichtig ⟨1980, 5, 10⟩ ⟨2030, 5, 10⟩ = false := by
  decide

/-- Beispiele zu § 7 Abs 3: mit allem und Interesse möglich; nach der Zuweisung oder beim zweiten Mal nicht; vor dem 19. Juli 2024 nicht
    geregelt. -/
example :
    teilungMoeglich ⟨2027, 1, 1⟩ ⟨true, true, false, .ja⟩ = some .ja ∧ teilungMoeglich ⟨2027, 1, 1⟩ ⟨false, true, false, .ja⟩ = some .nein ∧
    teilungMoeglich ⟨2027, 1, 1⟩ ⟨true, false, false, .ja⟩ = some .nein ∧ teilungMoeglich ⟨2027, 1, 1⟩ ⟨true, true, true, .ja⟩ = some .nein ∧
    teilungMoeglich ⟨2027, 1, 1⟩ ⟨true, true, false, .offen⟩ = some .offen ∧
    teilungMoeglich ⟨2024, 7, 18⟩ ⟨true, true, false, .ja⟩ = none ∧ teilungMoeglich ⟨2024, 7, 19⟩ ⟨true, true, false, .ja⟩ = some .ja := by
  decide

/-! ## Verweis für den außerordentlichen Zivildienst (§ 21 Abs 2) -/

/-- Die Bestimmungen der §§ 8 bis 20, nach denen § 21 Abs 2 gefragt werden kann; bei § 8 und § 11 mit dem Absatz. -/
inductive Zuweisungsrecht where
  | p8 (absatz : Nat)
  | p9
  | p10
  | p11 (absatz : Nat)
  | p12
  | p13
  | p13a
  | p14
  | p15
  | p16
  | p17
  | p18
  | p19
  | p19a
  | p20

/-- § 21 Abs 2: Nennt der Verweis die Bestimmung für den außerordentlichen Zivildienst? Bei § 11 Abs 1 nur zum Teil ausgenommen (`offen`).
    Ob eine nicht genannte Bestimmung aus einem anderen Grund gilt, sagt die Funktion nicht.
    @key 10005603/p21/abs2
    @nicht-modelliert 10005603/p21/abs1: Verpflichtung bei Notständen im notwendigen Ausmaß, Ermessen.
    @nicht-modelliert 10005603/p21/abs4: Zuweisung zum Bundesministerium, Ermessen. -/
def vomVerweisErfasst : Zuweisungsrecht → Wertung
  | .p8 a => Wertung.ofBool (a != 2)
  | .p11 a => if a = 1 then .offen else .ja
  | .p10 => .nein
  | .p14 => .nein
  | .p16 => .nein
  | _ => .ja

/-- Ausgewiesen (folgt aus der Definition): Weder die Sechswochenfrist der Genehmigung (§ 8 Abs 2) noch der Aufschub (§ 14) oder § 16 sind genannt; die Befreiung (§ 13)
    schon. -/
theorem verweis_ohne_aufschub :
    vomVerweisErfasst (.p8 2) = .nein ∧ vomVerweisErfasst .p14 = .nein ∧ vomVerweisErfasst .p16 = .nein ∧
    vomVerweisErfasst .p13 = .ja ∧ vomVerweisErfasst (.p8 4) = .ja ∧ vomVerweisErfasst (.p11 1) = .offen ∧
    vomVerweisErfasst (.p11 2) = .ja ∧ vomVerweisErfasst .p10 = .nein := by
  decide

/-! ## Außerordentlicher Zivildienst nach dem Ende des ordentlichen (§ 21a, seit 29. Dezember 2026) -/

/-- § 21a Abs 1 Satz 2: Fällt der Einsatztag `tag` in die zwei Jahre nach dem Ende des ordentlichen Dienstes (`ende`), in denen die
    Verpflichtung zu bis zu zwei Monaten außerordentlichem Dienst festzustellen ist? Sie greift erst, wenn der Bundesminister den Dienst durch
    Verordnung anordnet (`angeordnet`). Vor dem 29. Dezember 2026 beendeter Dienst: `none` (der Bescheid ergeht „aus diesem Anlass“, ein
    Übergang ist nicht geregelt).
    @key 10005603/p21a/abs1/satz2 -/
def ausserordentlichNachDienstende (ende tag : Datum) (angeordnet : Bool) : Option Bool :=
  if Datum.lt ende Verlaengerung.abNovelle2026 then none
  else some (angeordnet && Datum.lt ende tag && Datum.le tag (Datum.plusMonate ende 24))

/-- § 21a Abs 1 Satz 2: Höchstdauer in Monaten. -/
def hoechstMonateNachDienstende : Nat := 2

example :
    ausserordentlichNachDienstende ⟨2027, 3, 31⟩ ⟨2029, 3, 31⟩ true = some true ∧
    ausserordentlichNachDienstende ⟨2027, 3, 31⟩ ⟨2029, 4, 1⟩ true = some false ∧
    ausserordentlichNachDienstende ⟨2027, 3, 31⟩ ⟨2028, 1, 1⟩ false = some false ∧
    ausserordentlichNachDienstende ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ true = some false ∧
    ausserordentlichNachDienstende ⟨2026, 12, 28⟩ ⟨2027, 6, 1⟩ true = none ∧ hoechstMonateNachDienstende = 2 := by
  decide +kernel

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : ausserordentlichNachDienstende ⟨2026, 12, 29⟩ ⟨2027, 1, 1⟩ true = some true := by decide

end AustrianLawLean.ZDG.Aufschub
