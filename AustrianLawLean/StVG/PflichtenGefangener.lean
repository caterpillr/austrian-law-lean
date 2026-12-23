import AustrianLawLean.StVG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Hausordnung, allgemeine Pflichten, Verbote, Anstaltsgut und Meldepflicht (§§ 25 bis 27, 30, 35, 36 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 25 (`NOR40281203`), § 26 (`NOR40281204`), § 27 (`NOR12028186`), § 30 (`NOR40281205`), § 35 (`NOR12028194`), § 36 (`NOR12028195`).
Als frühere Fassungen gelesen (historisch): § 25 `NOR40167987`, `NOR40106123`; § 26 `NOR12028185`; § 30 `NOR12037087`.
**Ab wann:** § 25 Abs 1 und § 30 Abs 1 haben seit 1. November 2026 neuen Wortlaut (§ 181 Abs 34, Strafvollzugsnovelle 2026, BGBl. I Nr. 91/2026, keine Übergangsbestimmung); gelesen sind die früheren Fassungen ab 1. Juli 2015
(§ 25) und ab 1. Jänner 1994 (§ 30). Die geänderte Wendung in § 26 Abs 3 ist redaktionell. §§ 27, 35, 36 und § 26 Abs 1 und 2 stehen seit 1970 im heutigen Wortlaut; die Funktionen zu §§ 26, 27, 35 und 36 haben keinen Stichtag, die zu § 25 rechnen ab 1. Juli 2015, die zu § 30 ab 1. Jänner 1994, davor keine Antwort.

Zitate:
* **§ 25 StVG:**
  * § 25 Abs 1 Satz 1: „Der Anstaltsleiter hat die Anordnungen über die Besuchszeiten (§ 94 Abs. 1), über das mündliche Vorbringen von Ansuchen und Beschwerden (§§ 119 und 120 Abs. 2) und andere unter Berücksichtigung der Verhältnisse der Anstalt ergehende allgemeine Anordnungen über den Vollzug, soweit sie das Verhalten der Strafgefangenen betreffen und ihrer Art nach nicht bloß vorübergehender Natur sind, in einer Hausordnung zusammenzufassen.“
  * § 25 Abs 1 Satz 2: „Die Regelungen der Hausordnung bedürfen, soweit sie subjektive Rechte betreffen, der Genehmigung durch die Bundesministerin für Justiz.“
  * § 25 Abs 2: „Je ein Abdruck der Hausordnung und der das Verhalten der Strafgefangenen betreffenden Bestimmungen dieses Bundesgesetzes ist in jedem Haftraum aufzulegen.“
* **§ 26 StVG:**
  * § 26 Abs 1 Satz 1: „Die Strafgefangenen haben den Anordnungen der im Strafvollzug tätigen Personen Folge zu leisten.“
  * § 26 Abs 1 Satz 2: „Sie dürfen die Befolgung von Anordnungen nur ablehnen, wenn die Anordnung gegen strafgesetzliche Vorschriften verstößt oder die Befolgung dagegen verstoßen oder offensichtlich die Menschenwürde verletzen würde.“
  * § 26 Abs 2 Satz 1: „Die Strafgefangenen haben alles zu unterlassen, was die Sicherheit und Ordnung in der Anstalt oder sonst die Verwirklichung der Grundsätze des Strafvollzuges gefährden könnte.“
  * § 26 Abs 2 Satz 2: „Sie haben sich so zu benehmen, wie es der Anstand gebietet.“
  * § 26 Abs 3 Satz 1: „Die Strafgefangenen dürfen nicht eigenmächtig die ihnen zum Aufenthalt angewiesenen Räume verlassen oder die ihnen bei der Arbeit, beim Aufenthalt im Freien, im gemeinsamen Schlafraum oder sonst zugewiesenen Plätze wechseln.“
  * § 26 Abs 3 Satz 2: „Sie haben sich an die Tageseinteilung zu halten.“
  * § 26 Abs 4: „Die Strafgefangenen haben die auf die Vermittlung einer rechtschaffenen Lebenseinstellung und auf ihre Wiedereingliederung in das Gemeinschaftsleben gerichteten Bemühungen nach Kräften zu unterstützen.“
* **§ 27 StVG:**
  * § 27 Abs 1: „Die Strafgefangenen dürfen sich nicht am Körper verletzen oder an der Gesundheit schädigen, um sich zur Erfüllung ihrer Pflichten untauglich zu machen; sie dürfen sich auch nicht zu diesem Zweck durch einen anderen verletzen oder schädigen lassen.“
  * § 27 Abs 2: „Das Tätowieren ist verboten.“
* **§ 30 StVG:**
  * § 30 Abs 1 Satz 1: „Die Strafgefangenen dürfen weder mit einer im Strafvollzug tätigen Person noch mit einem anderen Strafgefangenen oder Untersuchungshäftling Geschäfte abschließen.“
  * § 30 Abs 1 Satz 2: „Dies gilt auch für Geschäfte mit einer juristischen Person, wenn ein anderer Strafgefangener oder Untersuchungshäftling oder – sofern die Geschäftsbeziehung gegen die Zwecke des Strafvollzugs (§ 20) verstößt – eine im Strafvollzug tätige Person Inhaber oder außenvertretungsbefugtes Organ der juristischen Person ist oder sonst wesentliche Aufgaben für die juristische Person wahrnimmt .“
  * § 30 Abs 2: „Die Strafgefangenen dürfen sich an Lotteriespielen und anderen Spielen um einen Einsatz nicht beteiligen.“
  * § 30 Abs 3: „Soweit in diesem Bundesgesetz nichts anderes bestimmt und davon keine Gefährdung der Ordnung des Strafvollzuges zu befürchten ist, dürfen die Strafgefangenen Nahrungs- und Genußmittel geringen Wertes als Geschenk annehmen; die Entscheidung darüber steht dem Anstaltsleiter oder dem von ihm hiezu ermächtigten unmittelbar aufsichtführenden Strafvollzugsbediensteten zu.“
* **§ 35 StVG:**
  * § 35: „Die Strafgefangenen haben von ihnen benützte Anstaltsräume und deren Einrichtung sauber und in Ordnung zu halten und die ihnen überlassenen Anstaltssachen sowie die Gegenstände, mit denen sie bei Verrichtung der ihnen zugewiesenen Arbeit zu tun haben, schonend zu behandeln, soweit es notwendig ist zu pflegen und nur ihrer Zweckbestimmung entsprechend zu gebrauchen.“
* **§ 36 StVG:**
  * § 36 Abs 1: „Jeder Strafgefangene, der erkrankt, verletzt oder von Ungeziefer befallen ist, hat dies unverzüglich zu melden.“
  * § 36 Abs 2: „Ebenso ist jeder Strafgefangene, der etwas wahrnimmt, woraus eine ernste Gefahr für die körperliche Sicherheit von Menschen oder für die im § 35 bezeichneten Gegenstände in großem Ausmaß entstehen könnte, verpflichtet, dies unverzüglich zu melden, wenn er die Meldung leicht und ohne sich einer Gefahr auszusetzen erstatten kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: §§ 25, 36 keine; § 35 VfGH 1; § 26 Justiz 0, VwGH 47; § 27 VwGH 1; § 30 Justiz 1, VwGH 1. Die Sätze zum VwGH betreffen die Rechtslage bis 2013.

* **§ 26 Abs 1, VwGH 98/20/0208, 99/20/0261, 92/01/0047, 2006/06/0298:** Ablehnen kann nur, wer einen der drei Gründe aufzeigt; eine offensichtliche Verletzung der Menschenwürde wird in der Beschwerde erst bei erniedrigendem Eingriff bejaht. In 99/20/0261 war eine unnötige Beobachtung beim Harnlassen erniedrigend und die Bestrafung der Weigerung rechtswidrig.
  Gesundheitsbedenken rechtfertigen die Weigerung nicht (VwGH 94/20/0291, 86/01/0091), sondern Ansuchen und Beschwerde (§§ 119, 120).
* **§ 26 Abs 2, VwGH 2009/06/0048 und 2007/06/0290:** Die Pflicht wird in Ordnungsstrafverfahren (§ 107) angewendet; nicht modelliert.
* **§ 27, VwGH 1963/75:** »Nur die Selbstbeschädigung in der Absicht, sich seinen Pflichten zu entziehen, ist gemäß §§ 27 Abs 1 und 107 Abs 1 Z 3 StVG strafbar.«
* **§ 35, VfGH B297/73:** Selbstgebaute Radiogeräte in einer Schachtel im Haftraum: die Ordnungsstrafe, weil der Haftraum nicht in Ordnung gehalten war, ist nicht ohne jede Rechtsgrundlage (Verfahren über eine Ordnungsstrafe).
* **§ 30 Abs 1 und § 33, OGH RS0087529:** »in Abwicklung eines zwischen Strafgefangenen und Strafvollzugsbediensteten generell verbotenen Geschäftes (§ 30 Abs 1 StVG)« (Strafrecht zum Amtsmissbrauch, frühere Fassung).
* **§ 30 Abs 3, VwGH 2191/75:** »Die Annahme geringwertiger Nahrungs- oder Genußmittel als Geschenk von einem Mitgefangenen ist nur unter der Voraussetzung zulässig, daß noch VOR der Geschenkannahme die im Gesetz vorgesehene Erlaubnis erteilt worden ist.«

## Spannungen

**Wortlautfragen:**
* § 25 Abs 1 Satz 1: Gilt ‚soweit sie das Verhalten der Strafgefangenen betreffen und ihrer Art nach nicht bloß vorübergehender Natur sind‘ auch für die Anordnungen über Besuchszeiten und Vorbringen? In den eingeordneten Rechtssätzen nicht beantwortet.
* § 26 Abs 1 Satz 2: ‚offensichtlich‘ steht nur vor der Verletzung der Menschenwürde.
* § 30 Abs 1 Satz 2: ‚sofern … gegen die Zwecke des Strafvollzugs verstößt‘ steht nur vor der im Strafvollzug tätigen Person; ob ein Gefangener beteiligt ist, ist davon unabhängig.
* § 30 Abs 3: ‚Soweit in diesem Bundesgesetz nichts anderes bestimmt‘: § 91 Abs 2 verbietet Nahrungs- und Genussmittel im Paketweg.
* § 35: ‚soweit es notwendig ist‘ wird nur auf das Pflegen bezogen.

## Befunde

* **Zwei Sätze der Ablehnung sind nur notwendige Bedingungen (`stvgAblehnungOffensichtlichNurMenschenwuerde`):** ‚nur ablehnen, wenn‘ schließt ohne Grund aus und sagt bei Grund nicht mehr, als dass nicht ausgeschlossen ist.
* **Ab 1. November 2026 kein Geschäft mit einem Gefangenen, auch aus einer anderen Anstalt (`stvgGeschaeftsverbotGrenzen`).**
* **Geschenke nur mit vorheriger Erlaubnis (`stvgGeschenkErfordernisse`):** nach VwGH 2191/75.

**Annahmen:** Die Rollen ‚Inhaber, außenvertretungsbefugtes Organ oder wesentliche Aufgaben‘ werden als eine Beteiligung zusammengefasst; die Prüfung der Rolle selbst ist Tatsache. **Lesart zu § 30 Abs 3:** Das Modell verlangt die Erlaubnis vor der Annahme für jedes Geschenk, von wem immer; VwGH 2191/75 spricht nur vom Geschenk eines Mitgefangenen.

## Nicht modelliert

* Die in §§ 94 Abs 1, 119, 120 Abs 2 und 20 genannten Bestimmungen; die Ordnungsstrafen (§§ 107 ff) folgen in späteren Paketen.
* Die Pflicht zum Auflegen der Hausordnung im Haftraum ist ein Auftrag an die Anstalt ohne Voraussetzung.
* @nicht-modelliert p25/abs2: Auflegen der Hausordnung in jedem Haftraum, Auftrag ohne Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 27, 30, 35, 36 StVG (Hausordnung, Gehorsam und Ablehnungsgründe, Verbote, Geschäfts- und Geschenkverbot, Anstaltsgut, Meldepflicht), OGH RS0087529 | `stvgAblehnungOffensichtlichNurMenschenwuerde`, `stvgGeschaeftsverbotGrenzen`, `stvgGeschenkErfordernisse`, `stvgPflichtenBeispiele`

namespace AustrianLawLean.StVG.PflichtenGefangener

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung

/-! ## Gemeinsame Ergebnisse der §§ 25 bis 63 -/

/-- Rechtsfolge einer Regel der §§ 25 bis 63 (Pflicht, Verbot, Recht oder Maßnahme, je nach Funktion). -/
inductive Folge where
  /-- Die Rechtsfolge tritt ein: Die Pflicht, das Verbot oder das Recht besteht. -/
  | besteht
  /-- Ein im Wortlaut genanntes Erfordernis fehlt: Diese Bestimmung gibt die Rechtsfolge nicht. -/
  | ausgeschlossen
  /-- Die notwendige Bedingung eines ‚nur‘-Satzes ist erfüllt; daraus allein folgt nichts weiter. -/
  | nichtAusgeschlossen
  /-- Das Gesetz sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  /-- Eine Wertung oder Lesart ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- ‚Wenn die Voraussetzung vorliegt, dann‘: bei Ja besteht die Folge, bei Nein ist sie ausgeschlossen. -/
def Folge.wenn : Wertung → Folge
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Ein Satz, der etwas nur anordnet oder einräumt (ohne ‚nur‘, ‚erst‘, ‚höchstens‘): bei Ja besteht die Folge, sonst regelt er nichts. -/
def Folge.angeordnet : Wertung → Folge
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- ‚Nur wenn‘: eine verfehlte Bedingung schließt aus, eine erfüllte beweist allein nichts. -/
def Folge.nurWenn : Wertung → Folge
  | .ja => .nichtAusgeschlossen
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Ist der Tag nicht vor dem ältesten gelesenen Stand der Regel? (Weiche aus `StVG.Geltung`.) -/
def seit (stand tag : Datum) : Bool := (fassungAb stand stand tag).isSome

/-- Ältester gelesener Stand der §§ 25 Abs 1 und 26 sowie des § 30 (Tabelle im Modulkopf). -/
def standP25 : Datum := ⟨2015, 7, 1⟩
def standP30 : Datum := ⟨1994, 1, 1⟩

/-! ## § 25: Hausordnung -/

/-- Art einer Anordnung, die in die Hausordnung gehören kann. -/
inductive Anordnung25 where
  /-- Über die Besuchszeiten (§ 94 Abs 1). -/
  | besuchszeiten
  /-- Über das mündliche Vorbringen von Ansuchen und Beschwerden (§§ 119, 120 Abs 2). -/
  | muendlichesVorbringen
  /-- Eine andere, unter Berücksichtigung der Verhältnisse der Anstalt ergehende allgemeine Anordnung über den Vollzug. -/
  | andereAllgemeine
  /-- Eine Anordnung im Einzelfall. -/
  | einzelfall
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 1: Ist die Anordnung in die Hausordnung zusammenzufassen? Ob der Nebensatz ‚soweit sie das Verhalten … betreffen und … nicht bloß vorübergehender Natur sind‘ auch die Anordnungen über Besuchszeiten und Vorbringen
trifft, ist Wortlautfrage: Ergebnis nur, wenn beide Lesarten übereinstimmen.
@key p25/abs1/satz1 -/
def inHausordnung (tag : Datum) (a : Anordnung25) (betrifftVerhalten nichtBlossVoruebergehend : Wertung) : Option Folge :=
  if !seit standP25 tag then none
  else
  let beschraenkt := Wertung.und betrifftVerhalten nichtBlossVoruebergehend
  some <| match a with
  | .andereAllgemeine => Folge.wenn beschraenkt
  | .einzelfall => .nichtGeregelt
  | _ => if beschraenkt = .ja then .besteht else .offen

/-- § 25 Abs 1 Satz 2 (seit 1. November 2026): Genehmigung durch die Bundesministerin für Justiz, soweit die Regelung subjektive Rechte betrifft. Vom 1. Juli 2015 bis 31. Oktober 2026 enthielt § 25 keinen solchen Satz.
@key p25/abs1/satz2 -/
def hausordnungGenehmigung (tag : Datum) (betrifftSubjektiveRechte : Wertung) : Option Folge :=
  match fassung standP25 tag with
  | none => none
  | some .alt => some .nichtGeregelt
  | some .neu => some (Folge.wenn betrifftSubjektiveRechte)

/-! ## § 26: allgemeine Pflichten -/

/-- § 26 Abs 1: Darf die Befolgung einer Anordnung abgelehnt werden? Nur wenn die Anordnung gegen strafgesetzliche Vorschriften verstößt, die Befolgung dagegen verstieße oder offensichtlich die Menschenwürde verletzen würde
(‚offensichtlich‘ nur bei der Menschenwürde).
@key p26/abs1/satz2
@nicht-modelliert p26/abs1/satz1: Gehorsamspflicht ohne eigene Voraussetzung; ihre Grenzen stehen in Satz 2 -/
def ablehnungDerAnordnung (anordnungVerstoesstStrafgesetz befolgungVerstoesstStrafgesetz verletztMenschenwuerde offensichtlich : Wertung) : Folge :=
  Folge.nurWenn (Wertung.oder anordnungVerstoesstStrafgesetz
    (Wertung.oder befolgungVerstoesstStrafgesetz (Wertung.und verletztMenschenwuerde offensichtlich)))

/-- § 26 Abs 2 Satz 1: Zu unterlassen ist, was die Sicherheit und Ordnung oder die Verwirklichung der Grundsätze des Strafvollzuges gefährden könnte.
@key p26/abs2/satz1
@nicht-modelliert p26/abs2/satz2: Anstandsgebot ohne prüfbares Merkmal -/
def gefaehrdendesZuUnterlassen (koennteSicherheitOderOrdnung koennteGrundsaetze : Wertung) : Folge :=
  Folge.wenn (Wertung.oder koennteSicherheitOderOrdnung koennteGrundsaetze)

/-- § 26 Abs 3 Satz 1: Verbot, eigenmächtig angewiesene Räume zu verlassen oder zugewiesene Plätze zu wechseln (heute auch beim ‚Aufenthalt im Freien‘, früher ‚Bewegung im Freien‘).
@key p26/abs3/satz1
@nicht-modelliert p26/abs3/satz2: Pflicht zur Tageseinteilung ohne eigene Voraussetzung
@nicht-modelliert p26/abs4: Mitwirkungspflicht ‚nach Kräften‘, Zielvorgabe ohne prüfbare Schwelle -/
def eigenmaechtigesVerlassenVerboten (eigenmaechtig verlaesstAngewiesenenRaum wechseltZugewiesenenPlatz : Bool) : Folge :=
  if eigenmaechtig && (verlaesstAngewiesenenRaum || wechseltZugewiesenenPlatz) then .besteht else .ausgeschlossen

/-! ## § 27: Selbstbeschädigung und Tätowieren -/

/-- Handlung nach § 27. -/
inductive Handlung27 where
  /-- Sich selbst am Körper verletzen oder an der Gesundheit schädigen. -/
  | selbstSchaedigen
  /-- Sich durch einen anderen verletzen oder schädigen lassen. -/
  | durchAnderenLassen
  /-- Tätowieren. -/
  | taetowieren
  deriving DecidableEq, Repr

/-- § 27: Ist die Handlung verboten? Verletzen und Schädigen nur zu dem Zweck, sich zur Erfüllung der Pflichten untauglich zu machen (VwGH 1963/75); das Tätowieren ohne weitere Voraussetzung.
@key p27/abs1
@key p27/abs2 -/
def selbstschaedigungOderTaetowierenVerboten (h : Handlung27) (umSichUntauglichZuMachen : Bool) : Folge :=
  match h with
  | .taetowieren => .besteht
  | _ => if umSichUntauglichZuMachen then .besteht else .ausgeschlossen

/-! ## § 30: Geschäfte, Spiele, Geschenke -/

/-- Geschäftspartner eines Strafgefangenen. -/
inductive Geschaeftspartner where
  /-- Eine im Strafvollzug tätige Person. -/
  | imVollzugTaetige
  /-- Ein Strafgefangener oder Untersuchungshäftling; `inDerselbenAnstalt` nur für die frühere Fassung. -/
  | gefangener (inDerselbenAnstalt : Bool)
  /-- Eine juristische Person, mit den Rollen, die Inhaber, außenvertretungsbefugtes Organ oder wesentliche Aufgaben haben. -/
  | juristischePerson (gefangenerBeteiligt taetigePersonBeteiligt : Bool)
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 30 Abs 1: Geschäftsverbot. Seit 1. November 2026 auch mit juristischen Personen; ‚sofern die Geschäftsbeziehung gegen die Zwecke des Strafvollzugs (§ 20) verstößt‘ gilt nur für die im Strafvollzug tätige Person.
Vorher (seit 1. Jänner 1994) traf das Verbot Mitgefangene nur in derselben Anstalt.
@key p30/abs1/satz1
@key p30/abs1/satz2 -/
def geschaeftVerboten (tag : Datum) (g : Geschaeftspartner) (verstoesstGegenZwecke : Wertung) : Option Folge :=
  (fassung standP30 tag).map fun f =>
    match f, g with
    | _, .imVollzugTaetige => .besteht
    | .neu, .gefangener _ => .besteht
    | .alt, .gefangener dieselbe => if dieselbe then .besteht else .nichtGeregelt
    | .neu, .juristischePerson true _ => .besteht
    | .neu, .juristischePerson false true => Folge.wenn verstoesstGegenZwecke
    | .neu, .juristischePerson false false => .ausgeschlossen
    | .alt, .juristischePerson _ _ => .nichtGeregelt
    | _, .sonstige => .nichtGeregelt

/-- § 30 Abs 3: Darf das Geschenk angenommen werden? Nur Nahrungs- und Genußmittel geringen Wertes, soweit nichts anderes bestimmt ist (§ 91 Abs 2: im Paketweg unzulässig) und keine Gefährdung der Ordnung zu befürchten ist;
nach VwGH 2191/75 muss die Erlaubnis vor der Annahme erteilt sein.
@key p30/abs3
@nicht-modelliert p30/abs2: Spielverbot ohne weitere Voraussetzung -/
def geschenkAnnehmen (tag : Datum) (nahrungsOderGenussmittel : Bool) (geringerWert : Wertung) (imPaketweg andereBestimmung : Bool)
    (ordnungGefaehrdungZuBefuerchten : Wertung) (erlaubnisVorAnnahme : Bool) : Option Folge :=
  if !seit standP30 tag then none
  else some <| if andereBestimmung then .nichtGeregelt
    else if imPaketweg || !erlaubnisVorAnnahme then .ausgeschlossen
    else Folge.wenn (Wertung.und (Wertung.ofBool nahrungsOderGenussmittel)
      (Wertung.und geringerWert (Wertung.nicht ordnungGefaehrdungZuBefuerchten)))

/-- Wer entscheidet über das Geschenk? -/
inductive Organ30 where
  | anstaltsleiter
  | aufsichtfuehrendeVollzugsbedienstete (vomAnstaltsleiterErmaechtigt : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- § 30 Abs 3 zweiter Halbsatz: Die Entscheidung steht dem Anstaltsleiter oder dem von ihm ermächtigten unmittelbar aufsichtführenden Strafvollzugsbediensteten zu. -/
def entscheidetUeberGeschenk (tag : Datum) (o : Organ30) : Option Bool :=
  if !seit standP30 tag then none
  else some <| match o with
    | .anstaltsleiter => true
    | .aufsichtfuehrendeVollzugsbedienstete e => e
    | .anderes => false

/-! ## § 35: Anstaltsgut -/

/-- Gegenstand der Behandlungspflicht. -/
inductive Anstaltsgegenstand where
  /-- Benützter Anstaltsraum und seine Einrichtung. -/
  | raum
  /-- Überlassene Anstaltssache. -/
  | ueberlasseneSache
  /-- Gegenstand, mit dem bei der zugewiesenen Arbeit zu tun ist. -/
  | arbeitsgegenstand
  deriving DecidableEq, Repr

/-- Pflichtinhalt nach § 35. -/
inductive Behandlung35 where
  | sauberUndInOrdnung
  | schonend
  | pflegen
  | zweckgemaess
  deriving DecidableEq, Repr

/-- § 35: Welche Pflicht trifft welchen Gegenstand? Räume sauber und in Ordnung; Sachen und Arbeitsgegenstände schonend, soweit notwendig gepflegt und nur zweckgemäß (Lesart: ‚soweit es notwendig ist‘ gehört nur zum Pflegen).
@key p35/t1 -/
def anstaltsgutPflicht (g : Anstaltsgegenstand) (p : Behandlung35) (pflegeNotwendig : Wertung) : Folge :=
  match g, p with
  | .raum, .sauberUndInOrdnung => .besteht
  | .raum, _ => .nichtGeregelt
  | _, .sauberUndInOrdnung => .nichtGeregelt
  | _, .pflegen => Folge.wenn pflegeNotwendig
  | _, _ => .besteht

/-! ## § 36: Meldepflicht -/

/-- § 36 Abs 1: Unverzüglich zu melden, wenn erkrankt, verletzt oder von Ungeziefer befallen.
@key p36/abs1 -/
def eigeneMeldepflicht (erkrankt verletzt vonUngezieferBefallen : Bool) : Folge :=
  if erkrankt || verletzt || vonUngezieferBefallen then .besteht else .ausgeschlossen

/-- § 36 Abs 2: Unverzüglich zu melden ist eine wahrgenommene ernste Gefahr für die körperliche Sicherheit von Menschen oder in großem Ausmaß für die Gegenstände des § 35, wenn die Meldung leicht und ohne eigene Gefahr möglich ist.
@key p36/abs2 -/
def gefahrenMeldepflicht (ernsteGefahr fuerMenschen fuerAnstaltsgut grossesAusmass leichtMoeglich eigeneGefahr : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.und ernsteGefahr (Wertung.oder fuerMenschen (Wertung.und fuerAnstaltsgut grossesAusmass)))
    (Wertung.und leichtMoeglich (Wertung.nicht eigeneGefahr)))

/-! ## Sätze -/

/-- § 26 Abs 1: ‚offensichtlich‘ gehört nur zur Menschenwürde; die beiden Strafgesetzgründe genügen ohne sie. -/
theorem stvgAblehnungOffensichtlichNurMenschenwuerde :
    ablehnungDerAnordnung .nein .nein .ja .nein = .ausgeschlossen ∧ ablehnungDerAnordnung .nein .nein .ja .ja = .nichtAusgeschlossen
      ∧ ablehnungDerAnordnung .ja .nein .nein .nein = .nichtAusgeschlossen ∧ ablehnungDerAnordnung .nein .ja .nein .nein = .nichtAusgeschlossen
      ∧ ablehnungDerAnordnung .nein .nein .nein .ja = .ausgeschlossen ∧ ablehnungDerAnordnung .nein .nein .offen .ja = .offen := by decide

/-- § 25: Bei Besuchszeiten ist das Ergebnis nur dann entschieden, wenn auch die strengere Lesart zustimmt; Einzelanordnungen regelt § 25 nicht. -/
theorem stvgHausordnungLesarten :
    inHausordnung ⟨2026, 11, 1⟩ .besuchszeiten .ja .ja = some .besteht ∧ inHausordnung ⟨2026, 11, 1⟩ .besuchszeiten .nein .nein = some .offen
      ∧ inHausordnung ⟨2026, 11, 1⟩ .muendlichesVorbringen .ja .nein = some .offen ∧ inHausordnung ⟨2026, 11, 1⟩ .andereAllgemeine .ja .nein = some .ausgeschlossen
      ∧ inHausordnung ⟨2026, 11, 1⟩ .andereAllgemeine .ja .ja = some .besteht ∧ inHausordnung ⟨2026, 11, 1⟩ .einzelfall .ja .ja = some .nichtGeregelt := by decide

/-- § 25 Abs 1 Satz 2: Genehmigung erst seit 1. November 2026; vor dem 1. Juli 2015 keine Antwort. -/
theorem stvgHausordnungGenehmigungGrenzen :
    hausordnungGenehmigung ⟨2026, 10, 31⟩ .ja = some .nichtGeregelt ∧ hausordnungGenehmigung ⟨2026, 11, 1⟩ .ja = some .besteht
      ∧ hausordnungGenehmigung ⟨2026, 11, 1⟩ .nein = some .ausgeschlossen ∧ hausordnungGenehmigung ⟨2015, 6, 30⟩ .ja = none
      ∧ hausordnungGenehmigung ⟨2015, 7, 1⟩ .ja = some .nichtGeregelt := by decide

/-- § 27: Ohne den Zweck kein Verbot der Selbstbeschädigung, das Tätowieren ist immer verboten. -/
theorem stvgSelbstbeschaedigungNurMitZweck :
    selbstschaedigungOderTaetowierenVerboten .selbstSchaedigen false = .ausgeschlossen
      ∧ selbstschaedigungOderTaetowierenVerboten .durchAnderenLassen true = .besteht
      ∧ selbstschaedigungOderTaetowierenVerboten .selbstSchaedigen true = .besteht
      ∧ selbstschaedigungOderTaetowierenVerboten .taetowieren false = .besteht := by decide

/-- § 30 Abs 1: Am 1. November 2026 entfällt das Erfordernis derselben Anstalt, und juristische Personen kommen hinzu. -/
theorem stvgGeschaeftsverbotGrenzen :
    geschaeftVerboten ⟨2026, 10, 31⟩ (.gefangener false) .nein = some .nichtGeregelt
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ (.gefangener false) .nein = some .besteht
      ∧ geschaeftVerboten ⟨2026, 10, 31⟩ (.gefangener true) .nein = some .besteht
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ (.juristischePerson true false) .nein = some .besteht
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ (.juristischePerson false true) .nein = some .ausgeschlossen
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ (.juristischePerson false true) .ja = some .besteht
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ (.juristischePerson false false) .ja = some .ausgeschlossen
      ∧ geschaeftVerboten ⟨2026, 10, 31⟩ (.juristischePerson true true) .ja = some .nichtGeregelt
      ∧ geschaeftVerboten ⟨1993, 12, 31⟩ .imVollzugTaetige .ja = none
      ∧ geschaeftVerboten ⟨1994, 1, 1⟩ .imVollzugTaetige .nein = some .besteht
      ∧ geschaeftVerboten ⟨2026, 11, 1⟩ .sonstige .ja = some .nichtGeregelt := by decide

/-- § 30 Abs 3: Jedes Erfordernis fehlt für sich; ohne Erlaubnis vor der Annahme oder im Paketweg kein Geschenk. -/
theorem stvgGeschenkErfordernisse :
    geschenkAnnehmen ⟨2026, 11, 1⟩ true .ja false false .nein true = some .besteht ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ false .ja false false .nein true = some .ausgeschlossen
      ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .nein false false .nein true = some .ausgeschlossen ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .ja true false .nein true = some .ausgeschlossen
      ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .ja false true .nein true = some .nichtGeregelt ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .ja false false .ja true = some .ausgeschlossen
      ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .ja false false .nein false = some .ausgeschlossen ∧ geschenkAnnehmen ⟨2026, 11, 1⟩ true .offen false false .nein true = some .offen
      ∧ entscheidetUeberGeschenk ⟨2026, 11, 1⟩ .anstaltsleiter = some true ∧ entscheidetUeberGeschenk ⟨2026, 11, 1⟩ (.aufsichtfuehrendeVollzugsbedienstete false) = some false
      ∧ entscheidetUeberGeschenk ⟨2026, 11, 1⟩ (.aufsichtfuehrendeVollzugsbedienstete true) = some true ∧ entscheidetUeberGeschenk ⟨2026, 11, 1⟩ .anderes = some false := by decide

/-- Die Stände 1. Juli 2015 (§ 25) und 1. Jänner 1994 (§ 30 Abs 3): am Tag davor keine Antwort. -/
theorem stvgPflichtenStichtage :
    inHausordnung ⟨2015, 7, 1⟩ .andereAllgemeine .ja .ja = some .besteht ∧ inHausordnung ⟨2015, 6, 30⟩ .andereAllgemeine .ja .ja = none
      ∧ geschenkAnnehmen ⟨1994, 1, 1⟩ true .ja false false .nein true = some .besteht
      ∧ geschenkAnnehmen ⟨1993, 12, 31⟩ true .ja false false .nein true = none
      ∧ entscheidetUeberGeschenk ⟨1994, 1, 1⟩ .anstaltsleiter = some true ∧ entscheidetUeberGeschenk ⟨1993, 12, 31⟩ .anstaltsleiter = none := by
  decide

/-- § 35 und § 36: Grenzfälle der Pflichten. -/
theorem stvgPflichtenBeispiele :
    anstaltsgutPflicht .raum .sauberUndInOrdnung .nein = .besteht ∧ anstaltsgutPflicht .raum .schonend .ja = .nichtGeregelt
      ∧ anstaltsgutPflicht .ueberlasseneSache .pflegen .nein = .ausgeschlossen ∧ anstaltsgutPflicht .arbeitsgegenstand .pflegen .ja = .besteht
      ∧ anstaltsgutPflicht .ueberlasseneSache .schonend .nein = .besteht ∧ anstaltsgutPflicht .ueberlasseneSache .sauberUndInOrdnung .ja = .nichtGeregelt
      ∧ eigeneMeldepflicht false false true = .besteht ∧ eigeneMeldepflicht false false false = .ausgeschlossen
      ∧ gefahrenMeldepflicht .ja .ja .nein .nein .ja .nein = .besteht ∧ gefahrenMeldepflicht .ja .nein .ja .nein .ja .nein = .ausgeschlossen
      ∧ gefahrenMeldepflicht .ja .nein .ja .ja .ja .nein = .besteht ∧ gefahrenMeldepflicht .ja .ja .nein .nein .nein .nein = .ausgeschlossen
      ∧ gefahrenMeldepflicht .ja .ja .nein .nein .ja .ja = .ausgeschlossen
      ∧ eigenmaechtigesVerlassenVerboten true true false = .besteht ∧ eigenmaechtigesVerlassenVerboten true false true = .besteht
      ∧ eigenmaechtigesVerlassenVerboten false true true = .ausgeschlossen
      ∧ gefaehrdendesZuUnterlassen .nein .ja = .besteht ∧ gefaehrdendesZuUnterlassen .nein .nein = .ausgeschlossen := by decide

/-- Grenztag der Weiche und jeder Meldeanlass des § 36 Abs 1 für sich. -/
theorem stvgStichtagUndMeldeanlass :
    seit ⟨1994, 1, 1⟩ ⟨1994, 1, 1⟩ = true ∧ seit ⟨1995, 6, 1⟩ ⟨1994, 1, 1⟩ = false ∧ seit ⟨1994, 1, 1⟩ ⟨1995, 6, 1⟩ = true
      ∧ eigeneMeldepflicht true false false = .besteht ∧ eigeneMeldepflicht false true false = .besteht
      ∧ eigeneMeldepflicht false false true = .besteht ∧ eigeneMeldepflicht false false false = .ausgeschlossen := by
  decide

end AustrianLawLean.StVG.PflichtenGefangener
