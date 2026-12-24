import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Ordnungswidrigkeiten, Abmahnung und Strafverfolgung (§§ 107, 108 und 118 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 107 (`NOR40281225`, seit 1. November 2026), § 108 (`NOR40106137`, seit 18. Juni 2009), § 118 (`NOR40093807`, seit 1. Jänner 2008). Früherer gelesener Stand des § 107: `NOR40156029` (1. Jänner 2014 bis 31. Oktober 2026).

Zitate:
* **§ 107 StVG:**
  * § 107 Abs 1 Satz 1: „Eine Ordnungswidrigkeit begeht der Strafgefangene, der entgegen den Bestimmungen dieses Bundesgesetzes vorsätzlich“
  * § 107 Abs 1 Z 1: „die Anstalt verläßt oder sonst flüchtet;“
  * § 107 Abs 1 Z 2: „mit einer Person außerhalb der Anstalt, einer im Strafvollzuge oder sonst für die Anstalt tätigen Person, einem Bediensteten der öffentlichen Verwaltung, einem Unternehmer, anderen privaten Auftraggeber (§ 45 Abs. 2) oder einem seiner Bediensteten, einem Besucher oder mit einem anderen Strafgefangenen verkehrt;“
  * § 107 Abs 1 Z 2a: „gegen das Geschäfts- und Spielverbot (§ 30) verstößt;“
  * § 107 Abs 1 Z 3: „sich selbst am Körper verletzt oder an der Gesundheit schädigt oder durch einen anderen verletzen oder schädigen läßt, um sich zur Erfüllung seiner Pflichten untauglich zu machen, oder sich tätowiert oder tätowieren läßt;“
  * § 107 Abs 1 Z 4: „Äußerungen macht, in denen zu gerichtlich oder disziplinär strafbaren Handlungen aufgefordert wird oder in denen solche Handlungen gutgeheißen werden, oder den Anstand gröblich verletzt;“
  * § 107 Abs 1 Z 5: „Gegenstände in seiner Gewahrsame hat;“
  * § 107 Abs 1 Z 6: „eine der im § 36 angeführten Meldungen unterläßt oder eine solche Meldung wider besseres Wissen erstattet;“
  * § 107 Abs 1 Z 7: „trotz Abmahnung eine ihm zugewiesene Arbeit nicht verrichtet;“
  * § 107 Abs 1 Z 8: „die Strafe nach einer Unterbrechung der Freiheitsstrafe oder nach einem Ausgang nicht unverzüglich wieder antritt;“
  * § 107 Abs 1 Z 9: „sich einer im Strafvollzuge oder sonst für die Anstalt tätigen Person, einem Bediensteten der öffentlichen Verwaltung, einem Unternehmer, anderen privaten Auftraggeber (§ 45 Abs. 2) oder einem seiner Bediensteten oder einem Besucher gegenüber ungebührlich benimmt; oder“
  * § 107 Abs 1 Z 10: „sonst den allgemeinen Pflichten der Strafgefangenen nach § 26 zuwiderhandelt.“
  * § 107 Abs 2: „Eine Ordnungswidrigkeit begeht auch der Strafgefangene, der vorsätzlich oder grob fahrlässig einen Schaden am Anstaltsgut oder an den übrigen im § 35 genannten Gegenständen herbeiführt oder dieses Gut oder diese Gegenstände stark beschmutzt.“
  * § 107 Abs 3: „Eine Ordnungswidrigkeit begeht ferner unbeschadet des § 118 Abs. 1 der Strafgefangene, der sich einer in die Zuständigkeit der Bezirksgerichte fallenden strafbaren Handlung gegen die körperliche Sicherheit, gegen die Ehre oder gegen das Vermögen einer der im Abs. 1 Z. 9 genannten Personen oder eines Mitgefangenen oder einer in die Zuständigkeit der Bezirksgerichte fallenden strafbaren Handlung gegen das Anstaltsgut schuldig macht.“
  * § 107 Abs 4 Satz 1: „Für Ordnungswidrigkeiten gelten im Verfahren erster Instanz die allgemeinen Bestimmungen sowie die §§ 24, 31, 32, 34, 38, 44a Z 1 bis 3 und 5, 45, 52, 55 und 64 des Verwaltungsstrafgesetzes 1991, BGBl. Nr. 52/1991, in der jeweils geltenden Fassung, soweit in diesem Gesetz nicht anderes bestimmt ist.“
  * § 107 Abs 4 Satz 2: „Der Versuch ist strafbar.“
  * § 107 Abs 4 Satz 3: „Der im Ordnungsstrafverfahren bestimmte Verfahrenskostenbeitrag und der Ersatz der Barauslagen ist vom Hausgeld, gegebenenfalls in Teilbeträgen, einzubehalten.“
  * § 107 Abs 4 Satz 4: „Zur Bestreitung dieser Kosten dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
  * § 107 Abs 4 Satz 5: „Ein Mindestverfahrenskostenbeitrag ist nicht festzusetzen.“
  * § 107 Abs 4 Satz 6: „Die Höhe des Ersatzes der Barauslagen hat sich an der wirtschaftlichen Leistungsfähigkeit des Strafgefangenen zu orientieren.“
* **§ 108 StVG:**
  * § 108 Abs 1: „Begeht ein Strafgefangener eine Ordnungswidrigkeit, so ist er in jedem Fall durch den aufsichtführenden Strafvollzugsbediensteten abzumahnen.“
  * § 108 Abs 2 Satz 1: „Ist die Schuld des Strafgefangenen gering, hat die Ordnungswidrigkeit keine oder nur unbedeutende Folgen nach sich gezogen und scheint die Bestrafung auch nicht geboten, um den Strafgefangenen von künftigen Verfehlungen abzuhalten, so hat es bei der Abmahnung sein Bewenden.“
  * § 108 Abs 2 Satz 2: „Andernfalls ist gegen den Strafgefangenen eine Strafe zu verhängen.“
  * § 108 Abs 3: „Der aufsichtführende Strafvollzugsbedienstete hat die Begehung einer Ordnungswidrigkeit dem Anstaltsleiter zu melden, wenn er der Ansicht ist, daß nach Abs. 2 eine Strafe zu verhängen sei, oder wenn er dies zumindest für möglich hält.“
  * § 108 Abs 4: „Hat der aufsichtführende Strafvollzugsbedienstete die Begehung einer Ordnungswidrigkeit gemeldet und ist der Strafgefangene geständig oder erscheint der Sachverhalt sonst hinreichend geklärt, so kann der Anstaltsleiter ohne weiteres Verfahren durch Ordnungsstrafverfügung (§ 116a StVG) die Ordnungsstrafe des Verweises oder einer Geldbuße bis zu 70 Euro verhängen.“
* **§ 118 StVG:**
  * § 118 Abs 1: „Es hindert die strafrechtliche Verfolgung einer Tat nicht, daß sie auch als Ordnungswidrigkeit geahndet werden kann.“
  * § 118 Abs 2: „Die Strafvollzugsbehörden haben jeden Verdacht einer mit gerichtlicher Strafe bedrohten Handlung eines Strafgefangenen, die nicht bloß auf Verlangen des Opfers zu verfolgen ist, unverzüglich der Staatsanwaltschaft am Sitz des Landesgerichts, in dessen Sprengel die Anstalt gelegen ist, anzuzeigen.“
  * § 118 Abs 3: „Die Staatsanwaltschaft hat von der Verfolgung einer Straftat eines Strafgefangenen abzusehen und das Ermittlungsverfahren einzustellen, wenn die Tat geringfügig ist und die verhängte Strafe eine strafrechtliche Verfolgung entbehrlich macht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 107 StVG (7 Rechtssätze), § 108 (1) und § 118 (2). VwGH: 79 Treffer zu § 107, nur die Titel durchgesehen, nicht ausgewertet. VfGH zu § 107: 3 Treffer; G1/05 stellte Verfahren zu §§ 107 Abs 3 und 118 Abs 3 mangels Präjudizialität ein.

* § 107 (Verfahren), OGH **RS0088415** (12Os151/93; Volltext gelesen): »Bei den in § 107 StVG aufgezählten Ordnungswidrigkeiten handelt es sich um Verwaltungsübertretungen im Sinne des VStG. Für die Beurteilung und Verfolgung von Ordnungswidrigkeiten gelten daher - soweit aus den Bestimmungen des StVG nichts anderes folgt - die Bestimmungen des VStG.« Ergänzt § 107 Abs 4 (Lesart; dort ist nur eine Auswahl der VStG-Paragraphen genannt).
* § 108, OGH **RS0128223** (11Os122/12v; Volltext geholt, nur der Rechtssatz ausgewertet): »Ordnungswidrigkeiten, die ein Strafgefangener in der Zeit zwischen Rechtskraft des Beschlusses über seine bedingte Entlassung und seiner tatsächlichen Enthaftung begeht, sind nur nach §§ 108 ff StVG zu ahnden, sie können aber nicht Grundlage für eine Wiederaufnahme der bedingten Entlassung sein.«
* § 118 Abs 3, OGH **RS0088426** (9Os36/71, 1971; nur der Rechtssatz gelesen): Zum früheren Wortlaut, nach dem der Ankläger absehen ‚kann‘; heute ‚hat‘ die Staatsanwaltschaft abzusehen.
* § 107 Abs 1 Z 7, OLG Wien **RW0000752** (22Bs120/12a; Volltext geholt): zur Nichteinrechnung des Hausarrests nach § 115; siehe das Modul zu den Ordnungsstrafen.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 107 Abs 2 verlangt ‚vorsätzlich oder grob fahrlässig‘, der Versuch nach Abs 4 Satz 2 setzt Vorsatz voraus; das Modell rechnet den Versuch bei Abs 1 und Abs 2 nur bei Vorsatz (bei Abs 3 ist er Teil der Frage, ob eine strafbare Handlung vorliegt).
* § 107 Abs 4 Satz 1 nennt ‚die allgemeinen Bestimmungen sowie‘ einzelne Paragraphen des VStG; welche Teile ‚allgemein‘ sind, bleibt dem VStG überlassen.

## Befunde

* **Versuch und Vorsatz (`stvgOrdnungswidrigkeitTatbestaende`):** Die Fälle des § 107 Abs 1 setzen Vorsatz voraus, der Versuch ist strafbar; die Beschädigung von Anstaltsgut zählt auch bei grober Fahrlässigkeit.
* **Spielverbot als neuer Fall (`stvgSpielverbotGrenzen`):** Der Verstoß gegen das Geschäfts- und Spielverbot nach § 30 ist erst seit 1. November 2026 als eigener Fall genannt.
* **Abmahnung genügt nur bei drei Voraussetzungen zugleich (`stvgAbmahnungOderStrafe`):** Geringe Schuld, keine oder unbedeutende Folgen und kein spezialpräventives Bedürfnis müssen zusammentreffen.

**Annahmen:** Vorsatz, grobe Fahrlässigkeit, das Verwirklichen der einzelnen Fälle, die Zuständigkeit der Bezirksgerichte nach § 30 StPO und die Voraussetzungen des § 108 Abs 2 sind Wertungen oder Vorfragen.

## Nicht modelliert

* @nicht-modelliert p107/abs4/satz5: Ein Mindestverfahrenskostenbeitrag ist nicht festzusetzen; das Modell rechnet keine Beträge.
* @nicht-modelliert p107/abs4/satz4: Die sonst nicht verfügbaren Gelder dürfen verwendet werden; wie diese Gelder gebildet werden, regelt das Modul zu den Geldern.
* @nicht-modelliert p107/abs4/satz6: Die Höhe der Barauslagen orientiert sich an der Leistungsfähigkeit; kein Maßstab im Wortlaut.
* @nicht-modelliert p118/abs1: Eine Tat kann verfolgt werden, auch wenn sie Ordnungswidrigkeit ist; kein Merkmal.
* Die Verjährung nach §§ 31 und 32 VStG rechnet das Modul `VStG.Verjaehrung`; der Fristbeginn und die Unterbrechungen sind dort beschrieben.
* §§ 30, 35, 36 und 45 Abs 2 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 107, 108 und 118 StVG (Ordnungswidrigkeiten, Abmahnung, Ordnungsstrafverfügung, Anzeige) | `stvgOrdnungswidrigkeitTatbestaende`, `stvgSpielverbotGrenzen`, `stvgAbmahnungOderStrafe`, `stvgOrdnungswidrigkeitStichtage`, `stvgOrdnungswidrigkeitGrenzfaelle`

namespace AustrianLawLean.StVG.Ordnungswidrigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)

def standP107 : Datum := ⟨2014, 1, 1⟩
def standP108 : Datum := ⟨2009, 6, 18⟩
def standP118 : Datum := ⟨2008, 1, 1⟩

/-! ## § 107: Tatbestände -/

/-- Die Fälle des § 107 Abs 1 mit ihren Merkmalen. -/
inductive Handlung where
  /-- Z 1: verlässt die Anstalt oder flüchtet sonst. -/
  | z1 (verlaesstOderFluechtet : Wertung)
  /-- Z 2: verkehrt mit den genannten Personen. -/
  | z2 (verkehrtMitGenanntenPersonen : Wertung)
  /-- Z 2a (seit 1. November 2026): verstößt gegen das Geschäfts- und Spielverbot (§ 30). -/
  | z2a (verstossGeschaeftsOderSpielverbot : Wertung)
  /-- Z 3: verletzt sich oder lässt sich verletzen, um untauglich zu werden, oder tätowiert sich oder lässt sich tätowieren. -/
  | z3 (verletztSichOderLaesstSichVerletzen zurUntauglichkeit taetowiert : Wertung)
  /-- Z 4: Äußerungen mit Aufforderung oder Gutheißung strafbarer Handlungen oder gröbliche Anstandsverletzung. -/
  | z4 (aufforderungOderGutheissung groeblicheAnstandsverletzung : Wertung)
  /-- Z 5: Gegenstände im Gewahrsam. -/
  | z5 (gegenstaendeImGewahrsam : Wertung)
  /-- Z 6: unterlässt eine Meldung nach § 36 oder erstattet sie wider besseres Wissen. -/
  | z6 (meldungUnterlassen meldungWiderBesseresWissen : Wertung)
  /-- Z 7: verrichtet trotz Abmahnung die zugewiesene Arbeit nicht. -/
  | z7 (abgemahnt arbeitNichtVerrichtet : Wertung)
  /-- Z 8: tritt nach Unterbrechung oder Ausgang die Strafe nicht unverzüglich wieder an. -/
  | z8 (nichtUnverzueglichWiederAngetreten : Wertung)
  /-- Z 9: benimmt sich gegenüber den genannten Personen ungebührlich. -/
  | z9 (ungebuehrlichesBenehmen : Wertung)
  /-- Z 10: handelt sonst den allgemeinen Pflichten nach § 26 zuwider. -/
  | z10 (zuwiderhandlungGegenParagraph26 : Wertung)

/-- Ist die Handlung verwirklicht? -/
def Handlung.verwirklicht : Handlung → Wertung
  | .z1 a | .z2 a | .z2a a | .z5 a | .z8 a | .z9 a | .z10 a => a
  | .z3 v u t => Wertung.oder (Wertung.und v u) t
  | .z4 a b | .z6 a b => Wertung.oder a b
  | .z7 a n => Wertung.und a n

/-- § 107 Abs 1 und Abs 4 Satz 2: Ordnungswidrig ist, wer entgegen den Bestimmungen vorsätzlich eine der Handlungen begeht oder versucht. Z 2a erst seit 1. November 2026.
@key p107/abs1/satz1
@key p107/abs1/z1
@key p107/abs1/z2
@key p107/abs1/z2a
@key p107/abs1/z3
@key p107/abs1/z4
@key p107/abs1/z5
@key p107/abs1/z6
@key p107/abs1/z7
@key p107/abs1/z8
@key p107/abs1/z9
@key p107/abs1/z10
@key p107/abs4/satz2 -/
def ordnungswidrigNachAbs1 (tag : Datum) (h : Handlung) (versucht entgegenDenBestimmungen vorsatz : Wertung) : Option Folge :=
  (fassungAb standP107 novelle2026 tag).map fun f =>
    let tat := Wertung.oder h.verwirklicht versucht
    let folge := Folge.wenn (Wertung.und tat (Wertung.und entgegenDenBestimmungen vorsatz))
    match h, f with
    | .z2a _, .alt => .nichtGeregelt
    | _, _ => folge

/-- § 107 Abs 2: Schaden oder starke Beschmutzung am Anstaltsgut oder an den Gegenständen nach § 35, vorsätzlich oder grob fahrlässig. Der Versuch ist strafbar (Abs 4 Satz 2), er setzt Vorsatz voraus.
@key p107/abs2
@key p107/abs4/satz2 -/
def ordnungswidrigNachAbs2 (tag : Datum) (schadenOderStarkeBeschmutzung anstaltsgutOderParagraph35 vorsatz grobeFahrlaessigkeit versucht : Wertung) : Option Folge :=
  (fassungAb standP107 novelle2026 tag).map fun _ =>
    let vollendet := Wertung.und schadenOderStarkeBeschmutzung (Wertung.oder vorsatz grobeFahrlaessigkeit)
    Folge.wenn (Wertung.und anstaltsgutOderParagraph35 (Wertung.oder vollendet (Wertung.und versucht vorsatz)))

/-- Gegen wen sich die bezirksgerichtliche Handlung richtet. -/
inductive Angriffsziel where
  /-- Körperliche Sicherheit, Ehre oder Vermögen einer Person nach Abs 1 Z 9 oder eines Mitgefangenen. -/
  | genanntePerson
  | anstaltsgut
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 3: Eine in die Zuständigkeit der Bezirksgerichte fallende strafbare Handlung gegen diese Ziele ist auch Ordnungswidrigkeit, unbeschadet der Strafverfolgung (§ 118 Abs 1).
@key p107/abs3 -/
def ordnungswidrigNachAbs3 (tag : Datum) (strafbarSchuldig bezirksgerichtlich : Wertung) (ziel : Angriffsziel) : Option Folge :=
  (fassungAb standP107 novelle2026 tag).map fun _ =>
    Folge.wenn (Wertung.und strafbarSchuldig (Wertung.und bezirksgerichtlich (Wertung.ofBool (ziel != .andere))))

/-! ## § 107 Abs 4: Verfahren -/

/-- Eine Stelle des VStG. -/
inductive Vstg where
  | allgemeineBestimmungen
  /-- Paragraph; bei § 44a die Ziffer. -/
  | paragraph (nummer : Nat) (ziffer : Nat)
  deriving DecidableEq, Repr

/-- § 107 Abs 4 Satz 1: Im Verfahren erster Instanz gelten die allgemeinen Bestimmungen und die §§ 31, 32, 38, 44a Z 1 bis 3 und 5, 45, 52, 55 und 64 VStG; seit 1. November 2026 auch §§ 24 und 34.
@key p107/abs4/satz1 -/
def vstgAnwendbar (tag : Datum) (stelle : Vstg) : Option Folge :=
  (fassungAb standP107 novelle2026 tag).map fun f =>
    let genannt : Bool := match stelle with
      | .allgemeineBestimmungen => true
      | .paragraph 44 z => z == 1 || z == 2 || z == 3 || z == 5
      | .paragraph 24 _ | .paragraph 34 _ => decide (f = .neu)
      | .paragraph n _ => [31, 32, 38, 45, 52, 55, 64].contains n
    if genannt then .besteht else .nichtGeregelt

/-- Kosten des Ordnungsstrafverfahrens. -/
inductive Verfahrenskosten where
  | verfahrenskostenbeitrag
  | barauslagen
  deriving DecidableEq, Repr

/-- § 107 Abs 4 Satz 3: Der Beitrag (seit 1. November 2026 auch der Ersatz der Barauslagen) ist vom Hausgeld, gegebenenfalls in Teilbeträgen, einzubehalten.
@key p107/abs4/satz3 -/
def vomHausgeldEinzubehalten (tag : Datum) (art : Verfahrenskosten) : Option Folge :=
  (fassungAb standP107 novelle2026 tag).map fun f =>
    match art, f with
    | .barauslagen, .alt => .nichtGeregelt
    | _, _ => .besteht

/-! ## § 108: Abmahnung und Strafe -/

/-- § 108 Abs 1: Wer eine Ordnungswidrigkeit begeht, ist in jedem Fall abzumahnen.
@key p108/abs1 -/
def abzumahnen (tag : Datum) (ordnungswidrigkeitBegangen : Wertung) : Option Folge :=
  (fassungAb standP108 standP108 tag).map fun _ => Folge.wenn ordnungswidrigkeitBegangen

/-- § 108 Abs 2: Bei geringer Schuld, keinen oder unbedeutenden Folgen und fehlendem Bedürfnis hat es bei der Abmahnung zu bleiben; sonst ist zu strafen. -/
inductive Reaktion where
  | abmahnungAllein
  | strafeZuVerhaengen
  | offen
  deriving DecidableEq, Repr

/-- § 108 Abs 2.
@key p108/abs2/satz1
@key p108/abs2/satz2 -/
def reaktion (tag : Datum) (schuldGering folgenKeineOderUnbedeutend bestrafungNichtGeboten : Wertung) : Option Reaktion :=
  (fassungAb standP108 standP108 tag).map fun _ =>
    match Wertung.und schuldGering (Wertung.und folgenKeineOderUnbedeutend bestrafungNichtGeboten) with
    | .ja => .abmahnungAllein
    | .nein => .strafeZuVerhaengen
    | .offen => .offen

/-- § 108 Abs 3: Gemeldet wird, wenn der Bedienstete eine Strafe für geboten oder zumindest für möglich hält (‚offen‘).
@key p108/abs3 -/
def meldungAnAnstaltsleiter (tag : Datum) (strafeNachAnsichtDesBediensteten : Wertung) : Option Folge :=
  (fassungAb standP108 standP108 tag).map fun _ =>
    match strafeNachAnsichtDesBediensteten with
    | .ja | .offen => .besteht
    | .nein => .ausgeschlossen

/-- Die Strafe in der Ordnungsstrafverfügung. -/
inductive Verfuegungsstrafe where
  | verweis
  | geldbusse (cent : Nat)
  | andere
  deriving DecidableEq, Repr

/-- § 108 Abs 4: Ordnungsstrafverfügung ohne weiteres Verfahren nur nach Meldung bei Geständnis oder hinreichend geklärtem Sachverhalt; Verweis oder Geldbuße bis 70 Euro.
@key p108/abs4 -/
def ordnungsstrafverfuegungZulaessig (tag : Datum) (gemeldet gestaendig sachverhaltGeklaert : Wertung) (strafe : Verfuegungsstrafe) : Option Folge :=
  (fassungAb standP108 standP108 tag).map fun _ =>
    let strafeOk := match strafe with
      | .verweis => true
      | .geldbusse c => decide (c ≤ 7000)
      | .andere => false
    Folge.wenn (Wertung.und gemeldet (Wertung.und (Wertung.oder gestaendig sachverhaltGeklaert) (Wertung.ofBool strafeOk)))

/-! ## § 118: Strafverfolgung -/

/-- § 118 Abs 2: Jeden Verdacht einer gerichtlich strafbaren Handlung, die nicht nur auf Verlangen des Opfers verfolgt wird, haben die Vollzugsbehörden unverzüglich der Staatsanwaltschaft anzuzeigen.
@key p118/abs2 -/
def anzeigepflicht (tag : Datum) (verdachtGerichtlichStrafbar : Wertung) (nurAufVerlangenDesOpfersZuVerfolgen : Bool) : Option Folge :=
  (fassungAb standP118 standP118 tag).map fun _ =>
    Folge.wenn (Wertung.und verdachtGerichtlichStrafbar (Wertung.ofBool (!nurAufVerlangenDesOpfersZuVerfolgen)))

/-- § 118 Abs 3: Die Staatsanwaltschaft hat von der Verfolgung abzusehen und einzustellen, wenn die Tat geringfügig ist und die verhängte Strafe eine Verfolgung entbehrlich macht.
@key p118/abs3 -/
def vonVerfolgungAbzusehen (tag : Datum) (tatGeringfuegig verhaengteStrafeMachtEntbehrlich : Wertung) : Option Folge :=
  (fassungAb standP118 standP118 tag).map fun _ => Folge.wenn (Wertung.und tatGeringfuegig verhaengteStrafeMachtEntbehrlich)

/-! ## Sätze -/

/-- § 107 Abs 1 bis 3: Vorsatz und Versuch, Fahrlässigkeit nur beim Anstaltsgut, Zuständigkeit der Bezirksgerichte. -/
theorem stvgOrdnungswidrigkeitTatbestaende :
    ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z1 .ja) .nein .ja .ja = some .besteht
      ∧ ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z1 .nein) .ja .ja .ja = some .besteht
      ∧ ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z1 .ja) .nein .ja .nein = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z7 .nein .ja) .nein .ja .ja = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z3 .ja .nein .nein) .nein .ja .ja = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs1 ⟨2026, 12, 23⟩ (.z3 .nein .nein .ja) .nein .ja .ja = some .besteht
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .ja .ja .nein .ja .nein = some .besteht
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .nein .ja .ja .nein .ja = some .besteht
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .nein .ja .nein .ja .ja = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .nein .nein .ja .nein .ja = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .nein .ja .ja .nein .nein = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs2 ⟨2026, 12, 23⟩ .ja .ja .nein .nein .nein = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs3 ⟨2026, 12, 23⟩ .ja .ja .anstaltsgut = some .besteht
      ∧ ordnungswidrigNachAbs3 ⟨2026, 12, 23⟩ .ja .nein .genanntePerson = some .ausgeschlossen
      ∧ ordnungswidrigNachAbs3 ⟨2026, 12, 23⟩ .ja .ja .andere = some .ausgeschlossen := by
  decide

/-- § 107 Abs 1 Z 2a, Abs 4: Am 31. Oktober 2026 war das Spielverbot nicht genannt, §§ 24 und 34 VStG und die Barauslagen nicht aufgezählt. -/
theorem stvgSpielverbotGrenzen :
    ordnungswidrigNachAbs1 ⟨2026, 11, 1⟩ (.z2a .ja) .nein .ja .ja = some .besteht
      ∧ ordnungswidrigNachAbs1 ⟨2026, 10, 31⟩ (.z2a .ja) .nein .ja .ja = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2026, 11, 1⟩ (.paragraph 24 0) = some .besteht ∧ vstgAnwendbar ⟨2026, 10, 31⟩ (.paragraph 24 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2026, 11, 1⟩ (.paragraph 31 0) = some .besteht ∧ vstgAnwendbar ⟨2026, 11, 1⟩ (.paragraph 44 4) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2026, 11, 1⟩ (.paragraph 44 5) = some .besteht ∧ vstgAnwendbar ⟨2013, 12, 31⟩ .allgemeineBestimmungen = none
      ∧ vomHausgeldEinzubehalten ⟨2026, 10, 31⟩ .barauslagen = some .nichtGeregelt
      ∧ vomHausgeldEinzubehalten ⟨2026, 11, 1⟩ .barauslagen = some .besteht := by
  decide +kernel

/-- § 108: Abmahnung allein nur bei allen drei Voraussetzungen, die Verfügung bis 70 Euro. -/
theorem stvgAbmahnungOderStrafe :
    reaktion ⟨2026, 12, 23⟩ .ja .ja .ja = some .abmahnungAllein ∧ reaktion ⟨2026, 12, 23⟩ .nein .ja .ja = some .strafeZuVerhaengen
      ∧ reaktion ⟨2026, 12, 23⟩ .ja .nein .ja = some .strafeZuVerhaengen ∧ reaktion ⟨2026, 12, 23⟩ .ja .ja .nein = some .strafeZuVerhaengen
      ∧ reaktion ⟨2026, 12, 23⟩ .ja .offen .ja = some .offen
      ∧ meldungAnAnstaltsleiter ⟨2026, 12, 23⟩ .offen = some .besteht ∧ meldungAnAnstaltsleiter ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ abzumahnen ⟨2026, 12, 23⟩ .ja = some .besteht
      ∧ ordnungsstrafverfuegungZulaessig ⟨2026, 12, 23⟩ .ja .nein .ja (.geldbusse 7000) = some .besteht
      ∧ ordnungsstrafverfuegungZulaessig ⟨2026, 12, 23⟩ .ja .ja .nein (.geldbusse 7001) = some .ausgeschlossen
      ∧ ordnungsstrafverfuegungZulaessig ⟨2026, 12, 23⟩ .ja .nein .nein .verweis = some .ausgeschlossen
      ∧ ordnungsstrafverfuegungZulaessig ⟨2026, 12, 23⟩ .nein .ja .ja .verweis = some .ausgeschlossen
      ∧ ordnungsstrafverfuegungZulaessig ⟨2009, 6, 17⟩ .ja .ja .ja .verweis = none := by
  decide

/-- § 118 Abs 2 und 3: Anzeigepflicht und Absehen. -/
theorem stvgAnzeigeUndAbsehen :
    anzeigepflicht ⟨2026, 12, 23⟩ .ja false = some .besteht ∧ anzeigepflicht ⟨2026, 12, 23⟩ .ja true = some .ausgeschlossen
      ∧ vonVerfolgungAbzusehen ⟨2026, 12, 23⟩ .ja .ja = some .besteht
      ∧ vonVerfolgungAbzusehen ⟨2026, 12, 23⟩ .ja .nein = some .ausgeschlossen
      ∧ anzeigepflicht ⟨2007, 12, 31⟩ .ja false = none := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgOrdnungswidrigkeitStichtage :
    (ordnungswidrigNachAbs1 ⟨2013, 12, 31⟩ (.z1 .ja) .ja .ja .ja).isNone = true ∧ (ordnungswidrigNachAbs1 ⟨2014, 1, 1⟩ (.z1 .ja) .ja .ja .ja).isSome = true
      ∧ (ordnungswidrigNachAbs2 ⟨2013, 12, 31⟩ .ja .ja .ja .ja .ja).isNone = true ∧ (ordnungswidrigNachAbs2 ⟨2014, 1, 1⟩ .ja .ja .ja .ja .ja).isSome = true
      ∧ (ordnungswidrigNachAbs3 ⟨2013, 12, 31⟩ .ja .ja .genanntePerson).isNone = true ∧ (ordnungswidrigNachAbs3 ⟨2014, 1, 1⟩ .ja .ja .genanntePerson).isSome = true
      ∧ (vstgAnwendbar ⟨2013, 12, 31⟩ .allgemeineBestimmungen).isNone = true ∧ (vstgAnwendbar ⟨2014, 1, 1⟩ .allgemeineBestimmungen).isSome = true
      ∧ (vomHausgeldEinzubehalten ⟨2013, 12, 31⟩ .verfahrenskostenbeitrag).isNone = true ∧ (vomHausgeldEinzubehalten ⟨2014, 1, 1⟩ .verfahrenskostenbeitrag).isSome = true
      ∧ (abzumahnen ⟨2009, 6, 17⟩ .ja).isNone = true ∧ (abzumahnen ⟨2009, 6, 18⟩ .ja).isSome = true
      ∧ (reaktion ⟨2009, 6, 17⟩ .ja .ja .ja).isNone = true ∧ (reaktion ⟨2009, 6, 18⟩ .ja .ja .ja).isSome = true
      ∧ (meldungAnAnstaltsleiter ⟨2009, 6, 17⟩ .ja).isNone = true ∧ (meldungAnAnstaltsleiter ⟨2009, 6, 18⟩ .ja).isSome = true
      ∧ (ordnungsstrafverfuegungZulaessig ⟨2009, 6, 17⟩ .ja .ja .ja .verweis).isNone = true ∧ (ordnungsstrafverfuegungZulaessig ⟨2009, 6, 18⟩ .ja .ja .ja .verweis).isSome = true
      ∧ (anzeigepflicht ⟨2007, 12, 31⟩ .ja true).isNone = true ∧ (anzeigepflicht ⟨2008, 1, 1⟩ .ja true).isSome = true
      ∧ (vonVerfolgungAbzusehen ⟨2007, 12, 31⟩ .ja .ja).isNone = true ∧ (vonVerfolgungAbzusehen ⟨2008, 1, 1⟩ .ja .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: je eine Alternative der Z 4 genügt; die in § 107 Abs 4 genannten Stellen des VStG; Strafen der Ordnungsstrafverfügung. -/
theorem stvgOrdnungswidrigkeitGrenzfaelle :
    Handlung.verwirklicht (.z4 .ja .nein) = .ja
      ∧ Handlung.verwirklicht (.z6 .nein .ja) = .ja
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ .allgemeineBestimmungen = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 1) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 2) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 3) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 5) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 44 4) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 31 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 32 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 38 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 45 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 52 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 55 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 64 0) = some .besteht
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 30 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 33 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 37 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 39 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 46 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 51 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 53 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 54 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 56 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 63 0) = some .nichtGeregelt
      ∧ vstgAnwendbar ⟨2027, 1, 1⟩ (.paragraph 65 0) = some .nichtGeregelt
      ∧ ordnungsstrafverfuegungZulaessig ⟨2027, 1, 1⟩ .ja .ja .nein .verweis = some .besteht
      ∧ ordnungsstrafverfuegungZulaessig ⟨2027, 1, 1⟩ .ja .ja .nein .andere = some .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.StVG.Ordnungswidrigkeit
