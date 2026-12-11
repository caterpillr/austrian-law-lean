import AustrianLawLean.NOeKGG.Anschluss
import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Fall 2.14: Drei Kinder, ein Stichtag, das Pflichtjahr im Kindergarten

## Sachverhalt

Familie Huber hat ihren Hauptwohnsitz in Niederösterreich. Am 5. Dezember 2026 (Kindergartenjahr
2026/27) geht es um drei Kinder: Lena (geboren am 15. März 2021), Ben (geboren am 1. September 2021)
und Zoe (geboren am 2. September 2021).

Lena besucht seit September den Kindergarten, Montag bis Donnerstag jeweils von 8.00 bis 12.00 Uhr
(die Bildungszeit). Im Herbst war sie schon vier Wochen auf Urlaub, zu Weihnachten sollen zwei
weitere Wochen dazukommen. Ben soll nach dem Willen der Eltern zu Hause betreut werden; eine
Anzeige bei der Landesregierung haben sie nie erstattet. Zoe ist einen Tag jünger als Ben: Die
Eltern fragen, ob für sie dasselbe gilt.

Wer ist 2026 und 2027 zum Kindergartenbesuch verpflichtet, wann beginnt die Schulpflicht, was
verlangt das Gesetz bei Lena für das Ausmaß und den Urlaub, was droht den Eltern, und was kostet der
Besuch, wenn Lena an allen fünf Tagen von 8.00 bis 15.00 Uhr bleibt?

## Was der Fall zeigt

Er verbindet das Landesrecht (NÖ Kindergartengesetz 2006) mit dem Bundesrecht (Schulpflichtgesetz
1985) und der Vereinbarung nach Art. 15a B-VG über die Elementarpädagogik.

* **Pflichtjahr und Schulbeginn:** Lena (15. März) ist 2026 besuchspflichtig und beginnt 2027 mit
  der Schule. Zoe (2. September) ist erst 2027 besuchspflichtig und beginnt 2028 mit der Schule.
  Ben (1. September) hat den fünften Geburtstag „bis inklusive 1. September“ 2026 und ist 2026
  verpflichtet; er vollendet das sechste Lebensjahr mit Ablauf des 31. August 2027 (Anfang seines
  Geburtstags), der 1. September 2027 folgt darauf, und so beginnt die Schulpflicht 2027: genau ein
  Pflichtjahr wie bei den anderen (`pflichtjahre_der_drei`). Auch nach der Vereinbarung (‚bis zum
  31. August vollendet‘, gelesen als Vollendung spätestens mit Ablauf des 31. August) ist Ben 2026
  verpflichtet (`vereinbarung_und_noe`). Das ist eine Lesart von § 2 SchPflG; liest man „folgend“
  streng als „nach dem Geburtstag“, hätte Ben zwei Pflichtjahre.
* **Ausmaß:** Vier Tage mit je vier Stunden sind 16 Stunden und erfüllen die Pflicht von mindestens
  vier Tagen und 20 Stunden nicht; an fünf Tagen von 8.00 bis 12.00 Uhr (20 Stunden) wäre sie
  erfüllt und beitragsfrei (`lena_ausmass_und_urlaub`, `lena_beitrag`).
* **Urlaub:** Sechs Wochen sind mehr als die fünf Wochen des § 19a Abs 6 und ein Verstoß.
* **Strafe:** Verstöße gegen § 19a Abs 5 und 6 sind eine Verwaltungsübertretung nach § 37 Abs 2 (bis
  2.500 Euro, Ersatzfreiheitsstrafe bis sechs Wochen); bei Ben fehlt die Anzeige nach Abs 8
  (`strafe_lena_und_ben`). Die Ausnahmen und die Prognose der Landesregierung sind Parameter.
* **Kosten:** Bis 13.00 Uhr ist der Besuch Montag bis Freitag kostenlos; für 8.00 bis 15.00 Uhr
  fallen zwei Beitragsstunden pro Tag an, zusammen zehn pro Woche.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: NÖ Kindergartengesetz 2006 § 19a (`LNO40064971`), § 23 (`LNO40073014`), § 25
(`LNO40064977`), § 18 (`LNO40087828`), § 21 (`LNO40077874`), § 37 (`LNO40077890`); Vereinbarung
gemäß Art. 15a B-VG über die Elementarpädagogik Art. 5 (`NOR40247071`), Art. 6 (`NOR40247072`),
Art. 13 (`NOR40247079`); Schulpflichtgesetz 1985 § 2 (`NOR40197105`), § 24 (`NOR40273740`).

## Nicht modelliert

* Die Prognose und der Bescheid der Landesregierung nach § 19a Abs 8 (Parameter), Befreiung und
  Ausnahmen nach Abs 3 und 4, Information der Eltern 12 Monate vorher.
* Strafbemessung im Rahmen, Verschulden, Kumulation mehrerer Verstöße (VStG), Verjährung.
* Die Rechtslage in anderen Ländern (zieht die Familie um, ändert sich die Pflicht nach dem dortigen
  Landesgesetz; nur Niederösterreich ist modelliert).
* Die Indexanpassung des Beitrags nach § 25 Abs 2 und der Wortlaut der Vereinbarung nach 2026/27.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kindergartenpflicht

open AustrianLawLean.Grundlagen NOeKGG NOeKGG.Pflichtjahr NOeKGG.Besuch NOeKGG.Strafe NOeKGG.Anschluss

/-- Lena: geboren am 15. März 2021. **Annahme** (für alle drei Kinder): Keine Gefährdung anderer Kinder und keine unzumutbare
    Störung des Kindergartenbetriebes (Ausnahme Z 3, eine Wertung): `gefaehrdung := .nein`; die Voreinstellung `offen` ließe den
    Status der verpflichtenden Jahre offen. -/
def lena : Kind := { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein }

/-- Ben: geboren am 1. September 2021 (Annahme wie bei Lena). -/
def ben : Kind := { geb := ⟨2021, 9, 1⟩, gefaehrdung := .nein }

/-- Zoe: geboren am 2. September 2021 (Annahme wie bei Lena). -/
def zoe : Kind := { geb := ⟨2021, 9, 2⟩, gefaehrdung := .nein }

/-- Teil 1: Lena ist 2026 verpflichtet und 2027 schulpflichtig; Zoe erst 2027 verpflichtet und 2028
    schulpflichtig; Ben 2026 verpflichtet und 2027 schon schulpflichtig (Beginn der Schulpflicht am sechsten
    Geburtstag, 1. September 2027): bei allen dreien genau ein Pflichtjahr. -/
theorem pflichtjahre_der_drei :
    status lena 2026 = .verpflichtet ∧ status lena 2027 = .bereitsSchulpflichtig ∧
    status zoe 2026 = .nochNichtImPflichtalter ∧ status zoe 2027 = .verpflichtet ∧
    status zoe 2028 = .bereitsSchulpflichtig ∧
    status ben 2026 = .verpflichtet ∧ status ben 2027 = .bereitsSchulpflichtig ∧
    schulbeginnJahr lena.geb = 2027 ∧ schulbeginnJahr ben.geb = 2027 ∧
    schulbeginnJahr zoe.geb = 2028 ∧
    pflichtjahre lena.geb = 1 ∧ pflichtjahre ben.geb = 1 ∧ pflichtjahre zoe.geb = 1 := by
  decide

/-- Teil 2: Landesgesetz und Vereinbarung lassen die Pflicht für alle drei Kinder im selben Jahr
    beginnen, auch bei Ben (1. September). -/
theorem vereinbarung_und_noe :
    vereinbarungErsterJahr lena.geb = ersterPflichtjahr lena.geb ∧
    vereinbarungErsterJahr zoe.geb = ersterPflichtjahr zoe.geb ∧
    vereinbarungErsterJahr ben.geb = 2026 ∧ ersterPflichtjahr ben.geb = 2026 := by
  decide

/-- Lenas Besuch: vier Tage, vier Stunden täglich; Urlaub von insgesamt sechs Wochen. -/
def lenaEltern : Eltern :=
  { tage := 4, stunden := bildungszeitStunden 4,
    fernbleiben := [{ grund := .urlaub, urlaubswochen := 6 }] }

/-- Teil 3: Lenas Besuch erfüllt das Ausmaß nicht (16 statt 20 Stunden), mit fünf Tagen schon; sechs
    Wochen Urlaub sind nicht gerechtfertigt, fünf wären es. -/
theorem lena_ausmass_und_urlaub :
    ausmassErfuellt lenaEltern.tage lenaEltern.stunden = false ∧
    ausmassErfuellt 5 (bildungszeitStunden 5) = true ∧
    verstoss { grund := .urlaub, urlaubswochen := 6 } = true ∧
    verstoss { grund := .urlaub, urlaubswochen := 5 } = false := by
  decide

/-- Teil 4: Strafe. Lena: Verstoß gegen § 19a Abs 5 (Ausmaß) und Abs 6 (Urlaub); Ben: häusliche
    Erziehung ohne Anzeige ist ein Verstoß gegen Abs 8; ohne Besuchspflicht (Zoe 2026) nichts. Mit
    fünf Tagen und fünf Wochen Urlaub wäre bei Lena nichts zu bestrafen. Höchstens 2.500 Euro. -/
theorem strafe_lena_und_ben :
    beurteile (status lena 2026 == .verpflichtet) lenaEltern
      = .verwaltungsuebertretung [.p19a 5, .p19a 6] ∧
    beurteile (status ben 2026 == .verpflichtet) { erfuellung := some .haeuslichOderTagesmutter }
      = .verwaltungsuebertretung [.p19a 8] ∧
    beurteile (status zoe 2026 == .verpflichtet) { erfuellung := none } = .keineVerletzung ∧
    beurteile true { tage := 5, stunden := 20, fernbleiben := [{ grund := .urlaub, urlaubswochen := 5 }] }
      = .keineVerletzung ∧
    hoechststrafeCent = 250000 := by
  decide

/-- Teil 5: Beitrag. Von 8.00 bis 13.00 Uhr an fünf Tagen ist der Besuch kostenlos; von 8.00 bis
    15.00 Uhr fallen zehn Beitragsstunden pro Woche an. Das Pflichtausmaß ließe sich ohne Beitrag
    erfüllen. -/
theorem lena_beitrag :
    beitragsStundenWoche false
      [⟨.mo, 8, 13⟩, ⟨.di, 8, 13⟩, ⟨.mi, 8, 13⟩, ⟨.do, 8, 13⟩, ⟨.fr, 8, 13⟩] = 0 ∧
    beitragsStundenWoche false
      [⟨.mo, 8, 15⟩, ⟨.di, 8, 15⟩, ⟨.mi, 8, 15⟩, ⟨.do, 8, 15⟩, ⟨.fr, 8, 15⟩] = 10 ∧
    beitragsStundenWoche false
      [⟨.mo, 8, 12⟩, ⟨.di, 8, 12⟩, ⟨.mi, 8, 12⟩, ⟨.do, 8, 12⟩, ⟨.fr, 8, 12⟩] = 0 := by
  decide

/-- Variante: Zieht die Familie in ein anderes Bundesland, erfasst § 19a NÖ KG 2006 das Kind nicht
    mehr (ob dort eine Pflicht besteht, ist nicht modelliert). -/
example : status { lena with hauptwohnsitzNoe := false } 2026 = .keinHauptwohnsitzNoe := by decide

end AustrianLawLean.Faelle.Kindergartenpflicht
