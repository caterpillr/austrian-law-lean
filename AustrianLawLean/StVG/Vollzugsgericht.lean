import AustrianLawLean.StVG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Vollzugsgericht, Oberlandesgericht Wien und Verfahren (§§ 16, 16a, 17 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 16 (`NOR40281195`), seit 1. November 2026,
davor `NOR40156027`, § 16a (`NOR40281196`), davor `NOR40203094`, geändert nur die Bezeichnung des Ministeriums, und § 17 (`NOR40281197`), seit 1. November 2026, davor
`NOR40278452` vom 1. Juli bis 31. Oktober 2026 und `NOR40156028` bis 30. Juni 2026.

Zitate:
* **§ 16 StVG:**
  * § 16 Abs 1 Satz 1: „Vollzugsgericht ist das in Strafsachen tätige Landesgericht, in dessen Sprengel die Freiheitsstrafe vollzogen wird.“
  * § 16 Abs 1 Satz 2: „Die Entscheidung steht dem Einzelrichter zu.“
  * § 16 Abs 2 Satz 1: „Das Vollzugsgericht entscheidet“
  * § 16 Abs 2 Z 1: „über den Beitrag des Verurteilten zu den Kosten des Strafvollzuges (§ 32);“
  * § 16 Abs 2 Z 2: „über das Absehen vom Strafvollzug wegen Auslieferung (§ 4) nach Strafantritt;“
  * § 16 Abs 2 Z 3: „über die Nichteinrechnung der Zeit einer Unterbrechung oder der außerhalb der Strafe verbrachten Zeit in die Strafzeit (§ 99);“
  * § 16 Abs 2 Z 3a: „über die Nichteinrechnung der Zeit eines Ausganges oder der außerhalb der Strafe verbrachten Zeit in die Strafzeit (§§ 99a, 147);“
  * § 16 Abs 2 Z 4: „über die Aufrechterhaltung der im § 103 Abs. 2 Z. 4 vorgesehenen Sicherheitsmaßnahme, wenn diese mehr als eine Woche dauert;“
  * § 16 Abs 2 Z 5: „über die Aufrechterhaltung einer der im § 103 Abs. 2 Z. 5 vorgesehenen Sicherheitsmaßnahmen, wenn diese mehr als 48 Stunden dauern;“
  * § 16 Abs 2 Z 6: „über die Nichteinrechnung einer im Hausarrest zugebrachten Zeit in die Strafzeit (§ 115);“
  * § 16 Abs 2 Z 7: „über die Anhaltung eines Strafgefangenen in Einzelhaft gegen seinen Willen, wenn diese mehr als vier Wochen dauert (§ 125);“
  * § 16 Abs 2 Z 8: „über die in § 106 Abs. 2a angeführten Maßnahmen, die Erlassung eines Europäischen Haftbefehls und die Erwirkung der Auslieferung von geflohenen und nicht zurückgekehrten Strafgefangenen;“
  * § 16 Abs 2 Z 9: „über den nachträglichen Aufschub des Strafvollzuges (§ 133);“
  * § 16 Abs 2 Z 10: „über das vorläufige Absehen vom Strafvollzug wegen Einreiseverbotes oder Aufenthaltsverbotes (§§ 133a, 133b);“
  * § 16 Abs 2 Z 12: „über die bedingte Entlassung und die damit zusammenhängenden Anordnungen, über den Widerruf der bedingten Entlassung und darüber, daß die bedingte Entlassung endgültig geworden ist, soweit in den §§ 179 und 180 nichts anderes bestimmt wird (§§ 46, 48 bis 53 und 56 des Strafgesetzbuches).“
  * § 16 Abs 3 Satz 1: „Das Vollzugsgericht am Sitz des Oberlandesgerichts, in dessen Sprengel die Freiheitsstrafe vollzogen wird, entscheidet über Beschwerden“
  * § 16 Abs 3 Z 1: „gegen eine Entscheidung oder Anordnung des Anstaltsleiters,“
  * § 16 Abs 3 Z 2: „wegen Verletzung eines subjektiven Rechts durch ein Verhalten des Anstaltsleiters,“
  * § 16 Abs 3 Z 3: „wegen Verletzung der Entscheidungspflicht durch den Anstaltsleiter.“
* **§ 16a StVG:**
  * § 16a Abs 1 Satz 1: „Das Oberlandesgericht Wien entscheidet für das gesamte Bundesgebiet über Beschwerden“
  * § 16a Abs 1 Z 1: „gegen einen Beschluss des Vollzugsgerichts nach § 16 Abs. 3 wegen Rechtswidrigkeit,“
  * § 16a Abs 1 Z 2: „gegen einen Bescheid des Bundesministeriums für Justiz,“
  * § 16a Abs 1 Z 3: „wegen Verletzung der Entscheidungspflicht durch das Bundesministerium für Justiz.“
  * § 16a Abs 2: „Rechtswidrigkeit nach Abs. 1 Z 1 liegt nicht vor, soweit das Vollzugsgericht Ermessen im Sinne des Gesetzes geübt hat.“
  * § 16a Abs 3: „Gegen den Beschluss des Vollzugsgerichts nach § 16 Abs. 3 ist eine Beschwerde nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt, insbesondere weil das Vollzugsgericht von der bisherigen höchstgerichtlichen Rechtsprechung in Strafvollzugssachen abweicht, eine solche Rechtsprechung fehlt oder uneinheitlich ist.“
* **§ 17 StVG:**
  * § 17 Abs 1 Satz 1: „Für Entscheidungen des Gerichts nach § 16 Abs. 2 gelten die folgenden Bestimmungen:“
  * § 17 Abs 1 Z 1: „Das Gericht hat vor jeder Entscheidung eine Äußerung der Staatsanwaltschaft und mit Ausnahme der Entscheidung nach § 16 Abs. 2 Z 8 eine Äußerung des Verurteilten sowie mit Ausnahme der Entscheidung nach § 16 Abs. 2 Z 2 eine Äußerung des Anstaltsleiters einzuholen.“
  * § 17 Abs 1 Z 2: „Soweit der Sachverhalt im Hinblick auf den Gesundheitszustand oder die Wesensart des Verurteilten nicht genügend geklärt erscheint, sind vor der Entscheidung auch der in der Anstalt tätige Arzt, Psychotherapeut oder Psychologe und erforderlichenfalls auch andere ärztliche, psychotherapeutische oder psychologische Sachverständige zu hören.“
  * § 17 Abs 1 Z 3 Satz 1: „Für das Verfahren des Vollzugsgerichts gelten, soweit im Einzelnen nicht anderes angeordnet wird, die Bestimmungen der StPO sinngemäß.“
  * § 17 Abs 1 Z 3 Satz 2: „Der Verurteilte hat die Rechte des Beschuldigten.“
  * § 17 Abs 1 Z 3 Satz 3: „Der Beschluss ist dem Verurteilten stets selbst bekannt zu machen.“
  * § 17 Abs 1 Z 3 Satz 4: „Auf Verlangen des Verurteilten innerhalb der ihm offenstehenden Rechtsmittelfrist ist eine Ausfertigung des Beschlusses auch seinem Verteidiger zuzustellen, wodurch für diesen die Frist zur Erhebung einer Beschwerde (§ 88 Abs. 1 StPO) ausgelöst wird.“
  * § 17 Abs 1 Z 4: „Die Beschwerde gegen die Bewilligung einer der im § 16 Abs. 2 Z 1, 2, 6, 9, 10 und 12 bezeichneten Maßnahmen hat aufschiebende Wirkung, es sei denn, sie richte sich gegen die Nichteinrechnung einer Zeit in die Strafzeit und wäre offenbar aussichtslos oder es handelt sich um eine Beschwerde des Verurteilten gegen das Absehen vom Strafvollzug wegen Auslieferung (§ 4).“
  * § 17 Abs 2 Satz 1: „Im Verfahren nach den §§ 16 Abs. 3 und 16a hat das Gericht, soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sinngemäß die §§ 61 Abs. 2 erster Satz und zweiter Satz Z 4, 62 und 63 StPO sowie folgende Bestimmungen anzuwenden:“
  * § 17 Abs 2 Z 1: „im Beschwerdeverfahren nach den §§ 16 Abs. 3 Z 1 und 2 sowie 16a Abs. 1 Z 1 und 2 außer wegen eines Ordnungsstraferkenntnisses das AVG mit Ausnahme der §§ 2 bis 4, 38, 40 bis 44g, 51, 55, 57, 58a, 63 bis 66, 68 Abs. 2 bis 7, 73 Abs. 2 und 3 und 75 bis 80,“
  * § 17 Abs 2 Z 2: „im Beschwerdeverfahren nach den §§ 16 Abs. 3 Z 1 und 16a Abs. 1 Z 1 wegen eines Ordnungsstraferkenntnisses das AVG in dem in Z 1 genannten Umfang mit Ausnahme des § 11, und die §§ 1 bis 8, 19, 19a, 22, 25, 31, 32, 38, 44a Z 1 bis 3 und 5, 45, 52 und 55 VStG sowie die §§ 42, 43 und 52 VwGVG, mit der Maßgabe, dass hinsichtlich der Kosten nach § 52 VwGVG § 107 Abs. 4 dritter und vierter Satz anzuwenden ist und der im § 52 Abs. 2 VwGVG genannte Mindestverfahrenskostenbeitrag entfällt,“
  * § 17 Abs 2 Z 3: „im Beschwerdeverfahren nach den §§ 16 Abs. 3 Z 3 und 16a Abs. 1 Z 3 jene Bestimmungen in Bundesgesetzen, die die säumige Vollzugsbehörde anzuwenden gehabt hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `StVG §16` (20 Treffer), `§16a` (5), `§17` (15), dazu VwGH zu § 16 (20) und VfGH zu § 16a (1). Einige Rechtssätze ergingen zu früheren Fassungen.

* **RS0134199 (OGH):** „Vollzogen“ wird die Freiheitsstrafe in der zuständigen Justizanstalt, nicht am vorübergehenden Aufenthaltsort.
* **RS0087500:** Eine Überstellung während des Verfahrens ändert die Zuständigkeit nicht.
* **RS0087486 (zu einer früheren Fassung):** Die Angelegenheiten des § 16 Abs 2 sind erschöpfend aufgezählt.
* **RS0112119:** Die Zuständigkeit nach Z 9 erfasst auch zusammenhängende Anordnungen.
* **RS0132565:** Das OLG Wien entscheidet nach § 16a Abs 1 als letzte Instanz.
* **RS0087512:** Gegen Beschlüsse des Beschwerdegerichtes nach § 16 Abs 2 sieht das StVG kein Rechtsmittel vor.
* **RS0087515 und RS0131974:** Im Verfahren vor dem Vollzugsgericht gilt die StPO subsidiär, bei Unzuständigkeit § 38 StPO.
* **RS0133119:** Der Beschluss ist dem Verurteilten stets selbst bekannt zu machen.
* **RG0000041 (Graz, 2005, alter Text):** Ein spätes Verlangen auf Zustellung an einen nicht aktenkundigen Verteidiger verlängert die Frist nicht.
* **RW0000208 (zur früheren Fassung von § 17 Abs 4):** vierzehntägige Beschwerdefrist; der heutige § 17 enthält keine Abs 3 und 4.
* **RW0000955 und RW0000766:** Ermessen (§ 16a Abs 2) und erhebliche Rechtsfrage (§ 16a Abs 3).
* **RW0000767 (2014):** Keine subsidiäre Anwendung der StPO im Verfahren nach §§ 16 Abs 3, 16a; seit 1. Juli 2026 gelten dort die Bestimmungen der StPO über die Verfahrenshilfe.
* **VfGH G133/2024 (2025):** Aufhebung des § 17 Abs 2 Z 1 StVG in der Fassung BGBl I 190/2013 mit Ablauf des 30. Juni 2026.

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Aufschiebende Wirkung für Z 3 und 3a.** Die Novelle 2026 nennt bei der aufschiebenden Wirkung „1, 2, 6, 9, 10 und 12“; die früheren „1 bis 3a“ schlossen die Z 3 und 3a (Nichteinrechnung) ein. Die Erläuterungen zur Regierungsvorlage (625 BlgNR XXVIII. GP, ‚Zu Z 8, 19, 22 und 24‘) nennen nur den neuen Ausnahmefall für das Absehen nach § 4; zum Wegfall der Z 3 und 3a sagen sie nichts. Es ist eine Wortlautfrage, kein festgestellter Fehler (`stvgAufschiebendeWirkungZ3Verloren`).

## Befunde

* **Seit 1. November 2026 keine Äußerung des Verurteilten bei Z 8, keine des Anstaltsleiters bei Z 2 (`stvgAeusserungenSeitNovelle`).**
* **Verfahrenshilfe im Beschwerdeverfahren seit 1. Juli 2026 (`stvgVerfahrenshilfeSeitJuli2026`).**

**Annahme:** Keine.

## Nicht modelliert

* Die Verfahrensbestimmungen, auf die verwiesen wird (AVG, VStG, VwGVG, StPO), und die Frist zur Beschwerde in §§ 120 ff (Paket 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 17 StVG (Zuständigkeit des Vollzugsgerichts, Beschwerden, Oberlandesgericht Wien, Äußerungen, Zustellung, aufschiebende Wirkung, anwendbares Verfahrensrecht), OGH RS0134199, RS0087486, RS0132565 | `stvgAeusserungenSeitNovelle`, `stvgVerfahrenshilfeSeitJuli2026`, `stvgAufschiebendeWirkungZ3Verloren`

namespace AustrianLawLean.StVG.Vollzugsgericht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung

/-! ## § 16: Zuständigkeit -/

/-- Die Ziffern des § 16 Abs 2. -/
inductive Ziffer where
  | z1 | z2 | z3 | z3a | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z12
  deriving DecidableEq, Repr

/-- Gehört die Ziffer am Tag `tag` zum Katalog? Z 2 (§ 4 nach Strafantritt) und Z 8 (§ 106 Abs 2a, Europäischer Haftbefehl, Auslieferung) sind seit 1. November 2026 wieder besetzt; vor dem 1. Jänner 2014 keine Antwort.
@key p16/abs2/satz1
@key p16/abs2/z1
@key p16/abs2/z2
@key p16/abs2/z3
@key p16/abs2/z3a
@key p16/abs2/z4
@key p16/abs2/z5
@key p16/abs2/z6
@key p16/abs2/z7
@key p16/abs2/z8
@key p16/abs2/z9
@key p16/abs2/z10
@key p16/abs2/z12 -/
def imKatalog (tag : Datum) (z : Ziffer) : Option Bool :=
  (fassung standP16 tag).map fun f => f = .neu || (z != .z2 && z != .z8)

/-- Z 4: Besonders gesicherte Zelle, wenn sie mehr als eine Woche dauert.
@key p16/abs2/z4 -/
def gerichtBeiSicherheitsmassnahmeZ4 (dauerTage : Nat) : Bool := decide (7 < dauerTage)

/-- Z 5: Maßnahmen nach § 103 Abs 2 Z 5, wenn sie mehr als 48 Stunden dauern.
@key p16/abs2/z5 -/
def gerichtBeiSicherheitsmassnahmeZ5 (dauerStunden : Nat) : Bool := decide (48 < dauerStunden)

/-- Z 7: Einzelhaft gegen den Willen, wenn sie mehr als vier Wochen dauert.
@key p16/abs2/z7 -/
def gerichtBeiEinzelhaft (dauerTage : Nat) (gegenWillen : Bool) : Bool := gegenWillen && decide (28 < dauerTage)

/-- Spruchkörper, die nach §§ 16 und 16a entscheiden. -/
inductive Gericht where
  /-- Vollzugsgericht (Landesgericht in Strafsachen am Vollzugsort); Besetzung für die Z 12 siehe § 18c. -/
  | vollzugsgericht
  /-- Vollzugsgericht am Sitz des Oberlandesgerichts (Beschwerden gegen den Anstaltsleiter). -/
  | vollzugsgerichtAmOlgSitz
  /-- Oberlandesgericht Wien. -/
  | oberlandesgerichtWien
  /-- Nicht nach § 16: Die Zuständigkeit richtet sich nach § 179 (etwa das nach § 494a StPO zuständige Gericht). -/
  | nachP179
  deriving DecidableEq, Repr

/-- Gegenstand. -/
inductive Gegenstand where
  /-- Eine Entscheidung nach § 16 Abs 2. -/
  | entscheidung (z : Ziffer)
  /-- Beschwerde gegen den Anstaltsleiter nach § 16 Abs 3 Z 1 bis 3. -/
  | gegenAnstaltsleiter (z : Fin 3)
  /-- Beschwerde nach § 16a Abs 1 Z 1 bis 3. -/
  | anOlg (z : Fin 3)
  deriving DecidableEq, Repr

/-- Welches Gericht entscheidet? `abweichendNachP179`: Die Sache fällt unter die abweichende Zuständigkeit der §§ 179 und 180 (§ 16 Abs 2 Z 12 gilt nur, „soweit“ dort nichts anderes bestimmt ist, etwa beim Widerruf wegen neuer
    Verurteilung nach § 179 Abs 2 oder nach dem Übergang nach § 179 Abs 1). Dann entscheidet das Gericht nicht nach § 16 (`nachP179`). Die Eingabe zählt nur bei der Z 12.
@key p16/abs1/satz1
@key p16/abs1/satz2
@key p16/abs3/satz1
@key p16/abs3/z1
@key p16/abs3/z2
@key p16/abs3/z3
@key p16a/abs1/satz1
@key p16a/abs1/z1
@key p16a/abs1/z2
@key p16a/abs1/z3 -/
def gericht (tag : Datum) (g : Gegenstand) (abweichendNachP179 : Bool) : Option Gericht :=
  match g with
  | .entscheidung z => if imKatalog tag z = some true then (if z = .z12 ∧ abweichendNachP179 = true then some .nachP179 else some .vollzugsgericht) else none
  | .gegenAnstaltsleiter _ => (fassung standP16 tag).map fun _ => .vollzugsgerichtAmOlgSitz
  | .anOlg _ => (fassung standP16 tag).map fun _ => .oberlandesgerichtWien

/-! ## § 16a: Beschwerden an das Oberlandesgericht Wien -/

/-- Liegt Rechtswidrigkeit vor? Nicht, soweit das Vollzugsgericht Ermessen im Sinne des Gesetzes geübt hat.
@key p16a/abs2 -/
def rechtswidrigkeit (verstossGegenGesetz ermessenImSinneDesGesetzes : Wertung) : Wertung :=
  Wertung.und verstossGegenGesetz (Wertung.nicht ermessenImSinneDesGesetzes)

/-- Warum eine Rechtsfrage erheblich sein kann. -/
inductive Bedeutung where
  | abweichungVonRechtsprechung
  | rechtsprechungFehlt
  | rechtsprechungUneinheitlich
  /-- Anderer Grund („insbesondere“ lässt ihn offen). -/
  | sonstige (erheblich : Wertung)
  deriving DecidableEq, Repr

/-- Ist die Beschwerde gegen den Beschluss nach § 16 Abs 3 zulässig? Nur bei einer Rechtsfrage von erheblicher Bedeutung, von der die Entscheidung abhängt.
@key p16a/abs3 -/
def beschwerdeZulaessig (entscheidungHaengtAb : Wertung) (b : Bedeutung) : Wertung :=
  Wertung.und entscheidungHaengtAb
    (match b with
     | .sonstige w => w
     | _ => .ja)

/-! ## § 17 Abs 1: Verfahren des Vollzugsgerichts -/

/-- Von wem vor der Entscheidung eine Äußerung einzuholen ist. -/
inductive Beteiligter where
  | staatsanwaltschaft
  | verurteilter
  | anstaltsleiter
  deriving DecidableEq, Repr

/-- Von wem das Gericht vor jeder Entscheidung eine Äußerung einholen muss.
@key p17/abs1/satz1
@key p17/abs1/z1 -/
def aeusserungen (tag : Datum) (z : Ziffer) : Option (List Beteiligter) :=
  (fassung standP16 tag).map fun f =>
    [Beteiligter.staatsanwaltschaft]
      ++ (if f = .neu ∧ z = .z8 then [] else [.verurteilter])
      ++ (if f = .neu ∧ z = .z2 then [] else [.anstaltsleiter])

/-- Ist der in der Anstalt tätige Arzt, Psychotherapeut oder Psychologe zu hören? Soweit der Sachverhalt im Hinblick auf Gesundheit oder Wesensart nicht genügend geklärt ist; weitere Sachverständige, wenn erforderlich.
@key p17/abs1/z2 -/
def sachverstaendigeHoeren (sachverhaltUngeklaert weitereErforderlich : Wertung) : Wertung × Wertung :=
  (sachverhaltUngeklaert, Wertung.und sachverhaltUngeklaert weitereErforderlich)

/-- Ist dem Verteidiger eine Ausfertigung zuzustellen? Auf Verlangen; seit 1. November 2026 nur, wenn es innerhalb der Rechtsmittelfrist gestellt wird. Damit beginnt für den Verteidiger die Beschwerdefrist.
@key p17/abs1/z3/satz4
@nicht-modelliert p17/abs1/z3/satz1: sinngemäße Geltung der StPO
@nicht-modelliert p17/abs1/z3/satz2: Rechte des Beschuldigten nach der StPO
@nicht-modelliert p17/abs1/z3/satz3: Bekanntmachung an den Verurteilten ist stets geschuldet, ohne Bedingung -/
def ausfertigungAnVerteidiger (tag : Datum) (verlangt innerhalbRechtsmittelfrist : Bool) : Option Bool :=
  (fassung standP16 tag).map fun f => verlangt && (f == .alt || innerhalbRechtsmittelfrist)

/-- Ziffern, deren bewilligende Beschlüsse mit Beschwerde aufschiebende Wirkung haben. -/
def mitAufschiebenderWirkung (f : Fassung) (z : Ziffer) : Bool :=
  match f with
  | .neu => z == .z1 || z == .z2 || z == .z6 || z == .z9 || z == .z10 || z == .z12
  | .alt => z == .z1 || z == .z3 || z == .z3a || z == .z6 || z == .z9 || z == .z10 || z == .z12

/-- Hat die Beschwerde gegen die Bewilligung aufschiebende Wirkung? Ausnahmen: offenbar aussichtslose Beschwerde gegen eine Nichteinrechnung; seit 1. November 2026 die Beschwerde des Verurteilten gegen das Absehen wegen Auslieferung.
@key p17/abs1/z4 -/
def aufschiebendeWirkung (tag : Datum) (z : Ziffer) (gegenBewilligung beschwerdeDesVerurteilten : Bool) (offenbarAussichtslos : Wertung) : Option Wertung :=
  (fassung standP16 tag).map fun f =>
    let nichtEinrechnung := z == .z3 || z == .z3a || z == .z6
    let absehenAusnahme := f == .neu && z == .z2 && beschwerdeDesVerurteilten
    Wertung.und (Wertung.ofBool (gegenBewilligung && mitAufschiebenderWirkung f z && !absehenAusnahme))
      (if nichtEinrechnung then Wertung.nicht offenbarAussichtslos else .ja)

/-! ## § 17 Abs 2: Beschwerdeverfahren -/

/-- Welches Recht im Beschwerdeverfahren nach § 16 Abs 3 und § 16a anzuwenden ist. -/
inductive Verfahrensrecht where
  /-- Das AVG mit den in Z 1 genannten Ausnahmen. -/
  | avgEingeschraenkt
  /-- AVG wie in Z 1 ohne § 11 und die genannten Bestimmungen des VStG und VwGVG. -/
  | avgOhne11VStGVwGVG
  /-- Das Recht, das die säumige Vollzugsbehörde hätte anwenden müssen. -/
  | rechtDerSaeumigenBehoerde
  deriving DecidableEq, Repr

/-- Anzuwendendes Recht in den Beschwerdeverfahren. `none` bei Gegenständen, die keine Beschwerde sind, oder wenn Z 1 bis 3 den Fall nicht nennen.
@key p17/abs2/satz1
@key p17/abs2/z1
@key p17/abs2/z2
@key p17/abs2/z3 -/
def verfahrensrecht (g : Gegenstand) (ordnungsstraferkenntnis : Bool) : Option Verfahrensrecht :=
  match g with
  | .entscheidung _ => none
  | .gegenAnstaltsleiter z | .anOlg z =>
    if z.val = 2 then some .rechtDerSaeumigenBehoerde
    else if !ordnungsstraferkenntnis then some .avgEingeschraenkt
    else if z.val = 0 then some .avgOhne11VStGVwGVG
    else none

/-- Gelten im Beschwerdeverfahren die Vorschriften der StPO über die Verfahrenshilfe (§§ 61 Abs 2 Satz 1 und Satz 2 Z 4, 62, 63)? Seit 1. Juli 2026. -/
def verfahrenshilfeAnwendbar (tag : Datum) : Option Bool :=
  (fassungAb standP16 verfahrenshilfeAb tag).map fun f => f == .neu

/-! ## Sätze -/

/-- Beim Europäischen Haftbefehl (Z 8) wird der Verurteilte nicht gehört, beim Absehen wegen Auslieferung (Z 2) nicht der Anstaltsleiter; vor 1. November 2026 immer alle drei. -/
theorem stvgAeusserungenSeitNovelle :
    aeusserungen ⟨2026, 11, 1⟩ .z8 = some [.staatsanwaltschaft, .anstaltsleiter]
      ∧ aeusserungen ⟨2026, 11, 1⟩ .z2 = some [.staatsanwaltschaft, .verurteilter]
      ∧ aeusserungen ⟨2026, 11, 1⟩ .z12 = some [.staatsanwaltschaft, .verurteilter, .anstaltsleiter]
      ∧ aeusserungen ⟨2026, 10, 31⟩ .z8 = some [.staatsanwaltschaft, .verurteilter, .anstaltsleiter]
      ∧ aeusserungen ⟨2013, 12, 31⟩ .z1 = none := by decide

/-- Z 2 und Z 8 gehören erst seit 1. November 2026 zum Katalog. -/
theorem stvgKatalogSeitNovelle :
    gericht ⟨2026, 11, 1⟩ (.entscheidung .z2) false = some .vollzugsgericht ∧ gericht ⟨2026, 10, 31⟩ (.entscheidung .z2) false = none
      ∧ gericht ⟨2026, 11, 1⟩ (.entscheidung .z8) false = some .vollzugsgericht ∧ gericht ⟨2026, 10, 31⟩ (.entscheidung .z8) false = none
      ∧ gericht ⟨2026, 10, 31⟩ (.entscheidung .z12) false = some .vollzugsgericht
      ∧ gericht ⟨2026, 11, 1⟩ (.gegenAnstaltsleiter 0) false = some .vollzugsgerichtAmOlgSitz
      ∧ gericht ⟨2026, 11, 1⟩ (.anOlg 1) false = some .oberlandesgerichtWien := by decide

/-- Bei der Z 12 weicht die Zuständigkeit nach § 179 ab; bei anderen Ziffern und Beschwerden spielt die Eingabe keine Rolle. -/
theorem stvgP179NurBeiZ12 :
    gericht ⟨2026, 11, 1⟩ (.entscheidung .z12) true = some .nachP179 ∧ gericht ⟨2026, 10, 31⟩ (.entscheidung .z12) true = some .nachP179
      ∧ gericht ⟨2026, 11, 1⟩ (.entscheidung .z9) true = some .vollzugsgericht ∧ gericht ⟨2026, 11, 1⟩ (.gegenAnstaltsleiter 0) true = some .vollzugsgerichtAmOlgSitz
      ∧ gericht ⟨2013, 12, 31⟩ (.entscheidung .z12) true = none := by decide

/-- Die Schwellen sind echte „mehr als“: genau eine Woche, 48 Stunden und vier Wochen reichen nicht. -/
theorem stvgSchwellenDesKatalogs :
    gerichtBeiSicherheitsmassnahmeZ4 7 = false ∧ gerichtBeiSicherheitsmassnahmeZ4 8 = true ∧ gerichtBeiSicherheitsmassnahmeZ5 48 = false
      ∧ gerichtBeiSicherheitsmassnahmeZ5 49 = true ∧ gerichtBeiEinzelhaft 28 true = false ∧ gerichtBeiEinzelhaft 29 true = true
      ∧ gerichtBeiEinzelhaft 29 false = false := by decide

/-- Verteidiger: seit 1. November 2026 nur auf Verlangen innerhalb der Frist. -/
theorem stvgVerteidigerAusfertigung :
    ausfertigungAnVerteidiger ⟨2026, 11, 1⟩ true false = some false ∧ ausfertigungAnVerteidiger ⟨2026, 11, 1⟩ true true = some true
      ∧ ausfertigungAnVerteidiger ⟨2026, 10, 31⟩ true false = some true ∧ ausfertigungAnVerteidiger ⟨2026, 11, 1⟩ false true = some false := by decide

/-- Für die Z 3 entfällt die aufschiebende Wirkung mit 1. November 2026; bei Z 6 bleibt sie außer bei offenbarer Aussichtslosigkeit. -/
theorem stvgAufschiebendeWirkungZ3Verloren :
    aufschiebendeWirkung ⟨2026, 10, 31⟩ .z3 true false .nein = some .ja ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z3 true false .nein = some .nein
      ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z6 true false .ja = some .nein ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z6 true false .offen = some .offen
      ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z2 true true .nein = some .nein ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z2 true false .nein = some .ja
      ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z12 false false .nein = some .nein := by decide

/-- Verfahrenshilfe seit 1. Juli 2026; das Verfahrensrecht hängt am Weg und am Ordnungsstraferkenntnis. -/
theorem stvgVerfahrenshilfeSeitJuli2026 :
    verfahrenshilfeAnwendbar ⟨2026, 6, 30⟩ = some false ∧ verfahrenshilfeAnwendbar ⟨2026, 7, 1⟩ = some true
      ∧ verfahrensrecht (.gegenAnstaltsleiter 0) true = some .avgOhne11VStGVwGVG ∧ verfahrensrecht (.anOlg 1) false = some .avgEingeschraenkt
      ∧ verfahrensrecht (.anOlg 1) true = none ∧ verfahrensrecht (.gegenAnstaltsleiter 2) false = some .rechtDerSaeumigenBehoerde
      ∧ verfahrensrecht (.entscheidung .z12) false = none := by decide

/-- Keine Rechtswidrigkeit, soweit Ermessen im Sinne des Gesetzes geübt wurde; zulässig nur bei erheblicher Rechtsfrage. -/
theorem stvgBeschwerdeAnOlgBeispiele :
    rechtswidrigkeit .ja .ja = .nein ∧ rechtswidrigkeit .ja .nein = .ja ∧ beschwerdeZulaessig .ja .rechtsprechungFehlt = .ja
      ∧ beschwerdeZulaessig .nein .rechtsprechungFehlt = .nein ∧ beschwerdeZulaessig .ja (.sonstige .offen) = .offen
      ∧ sachverstaendigeHoeren .ja .nein = (.ja, .nein) ∧ sachverstaendigeHoeren .nein .ja = (.nein, .nein) := by decide

/-- Die Ziffern mit aufschiebender Wirkung, vollständig, für beide Fassungen. -/
theorem stvgZiffernMitAufschiebenderWirkung :
    let alle : List Ziffer := [.z1, .z2, .z3, .z3a, .z4, .z5, .z6, .z7, .z8, .z9, .z10, .z12]
    alle.filter (mitAufschiebenderWirkung .neu) = [.z1, .z2, .z6, .z9, .z10, .z12]
      ∧ alle.filter (mitAufschiebenderWirkung .alt) = [.z1, .z3, .z3a, .z6, .z9, .z10, .z12] := by decide

/-- Die Aussichtslosigkeit zählt nur bei der Nichteinrechnung (Z 3, 3a, 6). -/
theorem stvgAussichtslosNurBeiNichteinrechnung :
    aufschiebendeWirkung ⟨2026, 10, 31⟩ .z3 true false .ja = some .nein ∧ aufschiebendeWirkung ⟨2026, 10, 31⟩ .z3a true false .ja = some .nein
      ∧ aufschiebendeWirkung ⟨2026, 10, 31⟩ .z6 true false .ja = some .nein ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z1 true false .ja = some .ja
      ∧ aufschiebendeWirkung ⟨2026, 11, 1⟩ .z12 true false .ja = some .ja := by decide

end AustrianLawLean.StVG.Vollzugsgericht
