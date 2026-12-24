import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.NotariatsaktZeugen
import AustrianLawLean.NO.NotariatsaktOnline
import AustrianLawLean.ABGB.TestamentForm
import AustrianLawLean.Grundlagen.Wertung

/-!
# Testament beim Notar: Notariatsakt und notarielles Protokoll (§§ 67, 70 bis 73, 75 NO)

Kann man ein Testament beim Notar digital machen, wer muss dabei sein, wenn man blind oder sprachunkundig ist, und wie wird ein Testament beim Notar widerrufen?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 67 (`NOR40279840`), § 70 (`NOR40279841`), § 71 (`NOR40173223`), § 72 (`NOR40263749`), § 73 (`NOR40279842`), § 75 (`NOR40279843`); frühere Fassungen (bis 31. Juli 2026) `NOR40072158` (§ 67), `NOR40173222` (§ 70), `NOR40015723` (§ 73), `NOR40015725` (§ 75).
Die §§ 67 Abs 1, 70, 75 Abs 1 und 2 in der Fassung BGBl I 62/2026 sind seit 1. August 2026 in Kraft; § 73 Abs 3 und § 74 sind mit Ablauf des 31. Juli 2026 außer Kraft (§ 189 Abs 22 NO, `NOR40280325`). Die Änderungen der NO in Art. 20 BGBl. I Nr. 62/2026 wurden am 24. Dezember 2026 gelesen und stimmen mit dem hier gerechneten Stichtag überein.

Zitate:
* **§ 67 NO:**
  * § 67 Abs 1 Satz 1: „Wird ein Notariatsakt über einen Erbvertrag oder über eine andere letztwillige Anordnung aufgenommen, so sind auch die §§ 569, 587 bis 589 und 591 ABGB zu beachten.“
  * § 67 Abs 1 Satz 2: „Dieser Notariatsakt kann nicht in elektronischer Form errichtet werden.“
  * § 67 Abs 2: „Der Notar und die zugezogenen Actszeugen können, wenn sie die Eignung dazu besitzen, auch Zeugen des letzten Willens sein, und es entfällt die Nothwendigkeit der Zuziehung eines dritten Zeugen, wenn im Falle der Zuziehung zweier Notare beide die gesetzliche Eignung als Zeugen des letzten Willens besitzen.“
* **§ 70 NO:**
  * § 70 Satz 1: „Bei der Aufnahme letztwilliger Anordnungen sind die allgemeinen Vorschriften über die Amtsführung der Notare und die §§ 569, 587 bis 589 und 591 ABGB sowie die in den §§ 72 und 73 dieses Bundesgesetzes gebotenen Förmlichkeiten zu beachten.“
  * § 70 Satz 2: „In elektronischer Form können letztwillige Anordnungen nicht wirksam errichtet werden.“
* **§ 71 NO:**
  * § 71 Abs 1: „Bei Aufnahme mündlicher letztwilliger Anordnungen hat der Notar, wenn der letztwillig Verfügende dunkle oder zweideutige Bestimmungen aufnehmen will, welche leicht Anlaß zu einem Rechtsstreite geben könnten, oder welche die von dem letztwillig Verfügenden beabsichtigte Wirkung zu äußern nicht geeignet wären, denselben in angemessener Weise zu belehren.“
  * § 71 Abs 2: „Besteht der letztwillig Verfügende dessenungeachtet auf diesen Bestimmungen, so hat der Notar zwar die letztwillige Anordnung aufzunehmen, jedoch die von ihm gemachte Vorstellung darin ausdrücklich anzuführen.“
* **§ 72 NO:**
  * § 72 Satz 1: „Ist der letztwillig Verfügende blind, gehörlos, hochgradig hörbehindert oder sprachbehindert, so müssen auch in diesem Falle die in den §§.“
  * § 72 Satz 2: „59-61 gegebenen Vorschriften, und wenn wegen der Sprachunkenntniß desselben einer der in den §§.“
  * § 72 Satz 3: „62-64 bezeichneten Fälle eintritt, auch die dort gegebenen Vorschriften beobachtet werden.“
* **§ 73 NO:**
  * § 73 Abs 1 Satz 1: „Ueber die Amtshandlung ist ein Protokoll mit Beobachtung der Bestimmungen des §.“
  * § 73 Abs 1 Satz 2: „68 aufzunehmen.“
  * § 73 Abs 2 Satz 1: „Kann die Partei auch nicht das Handzeichen beisetzen, so ist das entgegenstehende Hinderniß ausdrücklich anzuführen und von den Actszeugen zu bestätigen.“
  * § 73 Abs 2 Satz 2: „(Anm.: Abs. 3 aufgehoben durch Art. 20 Z 3, BGBl. I Nr. 62/2026)“
* **§ 75 NO:**
  * § 75 Abs 1 Satz 1: „Die Vorschriften der §§.“
  * § 75 Abs 1 Satz 2: „70-73 finden auch dann Anwendung, wenn die Partei eine letztwillige Anordnung mit der Kraft einer notariellen letztwilligen Anordnung widerrufen will.“
  * § 75 Abs 2: „Ist die widerrufene letztwillige Anordnung vor dem Notare errichtet worden, so ist der Widerruf auf dem ursprünglich aufgenommenen Protokolle anzumerken.“
  * § 75 Abs 3: „Die gleiche Anmerkung hat der Notar dann vorzunehmen, wenn er über den Widerruf einen Notariatsact aufnimmt, oder wenn eine letztwillige Anordnung widerrufen wird, über welche er einen Notariatsact aufgenommen hat.“
  * § 75 Abs 4: „Gleiches gilt, wenn dem Notar eine beglaubigte Abschrift eines in Form der §§ 70 bis 73 oder eines Notariatsakts errichteten Widerrufs übermittelt wird.“

* **§ 189 NO:**
  * § 189 Abs 22 Satz 1: „§ 67 Abs. 1, § 70, § 75 Abs. 1 und 2, § 96 Abs. 1, § 111 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. August 2026 in Kraft; § 73 Abs. 3 und § 74 sowie § 111 Abs. 2 treten mit Ablauf des 31. Juli 2026 außer Kraft.“
  * § 189 Abs 22 Satz 2: „Die Gültigkeit der vor dem 1. August 2026 nach diesen Bestimmungen errichteten und bei einem Notar hinterlegten letztwilligen Anordnungen bleiben von den Änderungen unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §67‘ (1 Treffer), ‚§70‘ (7 Treffer, alle gelesen), ‚§71‘, ‚§72‘, ‚§73‘, ‚§75‘ (0 Treffer). Nicht abgefragt: VwGH, VfGH.

* §§ 67, 70, OGH **RS0134006** (`ECLI:AT:OGH0002:2022:RS0134006`, 2Ob63/22m): »Bei Errichtung einer notariellen letztwilligen Verfügung ist – unabhängig davon, ob diese in Form eines Notariatsakts, bei dem das Rechtsgeschäft unmittelbar als solcher errichtet wird, oder eines notariellen Protokolls nach §§ 70 ff NO erfolgt – keine eigenhändige Nuncupatio des Erblassers iSd § 579 ABGB erforderlich.« Einordnung: in der Prüfung der Form kein Erfordernis.
* § 70, OGH **RS0134852** (`ECLI:AT:OGH0002:2024:RS0134852`, 2Ob81/24m): »§ 590 ABGB ist kraft teleologischer Reduktion entgegen dem Verweis in § 70 NO bei Errichtung einer letztwilligen Verfügung in Form eines notariellen Protokolls durch einen Blinden nicht anzuwenden.« Einordnung: zur Fassung bis 31. Juli 2026, die auf § 590 verwies; die neue Fassung nennt § 590 nicht mehr.
* § 70, OGH **RS0058683** (`ECLI:AT:OGH0002:1952:RS0058683`, 3Ob47/52): zum alten Entmündigungsrecht; überholt, nicht gerechnet.
* § 70, OGH RS0026320, RS0026322, RS0026327 (1986): Sorgfalts- und Beratungspflichten des Notars bei der Testamentserrichtung, Haftung auch gegenüber dem Bedachten. Einordnung: Haftung, nicht modelliert.
* § 70, OGH RS0029463 (1958): bloße Bejahung eines Vorschlags genügt nicht (§ 565 ABGB). Einordnung: Testierwille, nicht Form der Notariatsordnung.

## Spannungen

**Wortlautfragen:**
* § 70 Satz 1 verweist seit 1. August 2026 auf die §§ 569, 587 bis 589 und 591 ABGB, nicht mehr auf §§ 581, 582 und 590; bis dahin waren sie genannt. Ob §§ 581, 582 nun gar nicht gelten, sagt § 70 nicht.
* § 67 Abs 2 sagt nur, wann die Zuziehung eines dritten Zeugen entfällt, nicht, was sonst gilt.
* § 75 Abs 2 bis 4: Was die unterlassene Anmerkung bewirkt, ist nicht geregelt.

## Befunde

* **Kein digitales Testament beim Notar:** letztwillige Anordnungen können nicht wirksam in elektronischer Form errichtet werden (`no_testament_nicht_elektronisch`).
* **Zwei Notare als Zeugen:** sind beide testamentszeugenfähig, braucht es keinen dritten Zeugen (`no_dritter_zeuge_entfaellt`).
* **Formprüfung** nach § 583 ABGB mit den Zeugenregeln der §§ 587 bis 589, ohne zweite Zeugenprüfung (`no_form_testament`).
* **Seit 1. August 2026** dürfen die Parteien nicht mehr ihr Siegel auf den Umschlag drücken (§ 73 Abs 3 aufgehoben, `no_siegel_aufgehoben`); Testamente, die vor dem 1. August 2026 nach diesen Bestimmungen errichtet und bei einem Notar hinterlegt wurden, verlieren durch die Änderung nichts an Gültigkeit (`no_alte_testamente`).

## Annahmen

* Ob die Zeugen und Notare fähig sind, rechnet `AustrianLawLean.ABGB.TestamentForm.Zeuge.faehig`. Ob die Belehrung nach § 71 angemessen ist, ist Wertung. Die Funktionen rechnen das Recht am Tag der Errichtung: § 70 ab 1. 1. 2017 (§ 189 Abs 1), § 71 ab 1. 1. 2017, § 72 ab 19. 7. 2024, § 73 ab 1. 8. 1989, § 75 ab 1. 11. 1993; davor `none`. § 67 Abs 2 ab 1. 1. 2017, weil die Zeugenfähigkeit nach ABGB erst ab dann gerechnet ist.

## Nicht modelliert

* @nicht-modelliert p189/abs1: Inkrafttreten der §§ 70 bis 72 aus 2015; als Stichtag 1. Jänner 2017 in den Funktionen berücksichtigt.
* @nicht-modelliert p189/abs2-21, p189/abs23: Inkrafttretens- und Übergangsregeln anderer Novellen.
* @nicht-modelliert p72/t1/satz1: Nur der erste Satzteil (‚… in den §§.‘); die Regel steht in den Sätzen 2 und 3 und ist in `erfordernisse72` gerechnet.
* @nicht-modelliert p72/t1/satz3: Verweis auf die §§ 62 bis 64 bei Sprachunkenntnis; sie sind in `AustrianLawLean.NO.NotariatsaktSprache` gerechnet.
* @nicht-modelliert p73/abs1/satz1: Nur der erste Satzteil (‚… des §.‘); der Verweis auf § 68 steht in Satz 2.
* @nicht-modelliert p73/abs1/satz2: Verweis auf die Förmlichkeiten des § 68, die in `AustrianLawLean.NO.NotariatsaktMaengel` gerechnet sind.
* @nicht-modelliert p73/abs2/satz2: Nur die Anmerkung des RIS über die Aufhebung von Abs 3.
* @nicht-modelliert p75/abs1/satz1: Nur der erste Satzteil (‚Die Vorschriften der §§.‘).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67, 70 bis 73, 75 NO (letztwillige Anordnungen beim Notar), OGH RS0134006, RS0134852 | `no_testament_nicht_elektronisch`, `no_dritter_zeuge_entfaellt`, `no_form_testament`, `no_widerruf_anmerkung`

namespace AustrianLawLean.NO.NotariellesTestament

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ABGB.TestamentForm (Zeuge Notariell Pruefung pruefeNotariell)

/-- Die Paragraphen des ABGB, auf die § 67 und § 70 NO verweisen. -/
inductive AbgbVerweis where
  | p569 | p581 | p582 | p587 | p588 | p589 | p590 | p591
  deriving DecidableEq, Repr

/-- **§ 70 Satz 1:** Welche ABGB-Paragraphen gelten bei der Aufnahme? Seit 1. August 2026 §§ 569, 587 bis 589 und 591; davor auch §§ 581, 582 und 590. Die allgemeinen Vorschriften über die Amtsführung und die §§ 72, 73 NO gelten daneben.
    `none` vor 2017.
    * @key p70/t1/satz1 -/
def abgbVerweise70 (errichtung : Datum) : Option (List AbgbVerweis) :=
  abFassung ⟨2017, 1, 1⟩ errichtung
    (if Datum.lt errichtung ⟨2026, 8, 1⟩ then [.p569, .p581, .p582, .p587, .p588, .p589, .p590, .p591]
     else [.p569, .p587, .p588, .p589, .p591])

/-- **§ 67 Abs 1 Satz 1:** Bei einem Notariatsakt über einen Erbvertrag oder eine andere letztwillige Anordnung: seit 1. August 2026 §§ 569, 587 bis 589 und 591 ABGB; davor die ‚besonderen Vorschriften‘ des ABGB, welche die Gültigkeit bedingen (`none` für die Liste).
    * @key p67/abs1/satz1 -/
def abgbVerweise67 (errichtung : Datum) : Option (List AbgbVerweis) :=
  abFassung ⟨2026, 8, 1⟩ errichtung [.p569, .p587, .p588, .p589, .p591]

/-- **§ 70 Satz 2 und § 67 Abs 1 Satz 2:** Kann die letztwillige Anordnung wirksam in elektronischer Form errichtet werden? Nein. § 67 sagt es für den Notariatsakt seit 2007.
    * @key p70/t1/satz2
    * @key p67/abs1/satz2 -/
def elektronischeErrichtung67 (errichtung : Datum) : Option Ausgang :=
  abFassung ⟨2017, 1, 1⟩ errichtung .ausgeschlossen

/-- **§ 67 Abs 2:** Braucht es einen dritten Zeugen des letzten Willens, wenn zwei Notare zugezogen sind? Er entfällt, wenn beide die Eignung als Zeugen haben; sonst sagt der Satz nichts.
    * @key p67/abs2 -/
def dritterZeugeEntfaellt67 (stichtag : Datum) (zweiNotare : Bool) (n1 n2 : Zeuge) : Option Ausgang :=
  abFassung ⟨2017, 1, 1⟩ stichtag
    (if zweiNotare && Zeuge.faehig false n1 && Zeuge.faehig false n2 then .besteht else .nichtGeregelt)

/-- **§ 70 Satz 1 (mit § 583 ABGB):** Die Form des notariellen Testaments: Besetzung und Fähigkeit nach ABGB, die Förmlichkeiten der Notariatsordnung als Eingabe.
    Kein zweiter Zeugentest, sondern `pruefeNotariell`. -/
def formNotariell70 (errichtung : Datum) (noEingehalten : Bool) (n : Notariell) : Option Pruefung :=
  abFassung ⟨2017, 1, 1⟩ errichtung (pruefeNotariell { n with notariatsordnungEingehalten := noEingehalten })

/-! ## §§ 71 bis 73: Belehrung, Behinderung, Protokoll -/

/-- Was der Notar bei dunklen, zweideutigen oder untauglichen Bestimmungen tut. `besteht`: die Pflicht bzw. das Aufnehmen ist angeordnet; `nichtGeregelt`: § 71 sagt dazu nichts. -/
structure Folge71 where
  belehren : Ausgang
  aufnehmen : Ausgang
  vorstellungAnfuehren : Ausgang
  deriving DecidableEq, Repr

/-- Aus der Wertung, ob die Voraussetzung vorliegt, die Folge des § 71. -/
def angeordnet71 : Wertung → Ausgang
  | .ja => .besteht
  | .offen => .offen
  | .nein => .nichtGeregelt

/-- **§ 71:** Bei mündlichen letztwilligen Anordnungen: bei dunklen oder zweideutigen Bestimmungen mit Anlass zu Streit oder untauglich zur Wirkung belehren; besteht der Verfügende darauf, trotzdem aufnehmen und die Vorstellung anführen. Sonst sagt der Paragraph nichts;
    die allgemeine Belehrungspflicht des Notars bei der Testamentserrichtung bleibt (OGH RS0026322).
    * @key p71/abs1
    * @key p71/abs2 -/
def folge71 (errichtung : Datum) (muendlich : Bool) (dunkelOderZweideutigOderUntauglich : Wertung) (bestehtDarauf : Bool) : Option Folge71 :=
  abFassung ⟨2017, 1, 1⟩ errichtung
    (if !muendlich then ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩
     else
       let w := dunkelOderZweideutigOderUntauglich
       let beharrt := angeordnet71 (Wertung.und w (Wertung.ofBool bestehtDarauf))
       ⟨angeordnet71 w, beharrt, beharrt⟩)

/-- **§ 72:** Bei einem blinden, gehörlosen, hochgradig hörbehinderten oder sprachbehinderten Verfügenden gelten die §§ 59 bis 61, bei Sprachunkenntnis die §§ 62 bis 64.
    * @key p72/t1/satz2 -/
def erfordernisse72 (errichtung : Datum) (lagen : List AustrianLawLean.NO.NotariatsaktZeugen.Lage) : Option (List AustrianLawLean.NO.NotariatsaktZeugen.Erfordernis) :=
  if Datum.lt errichtung ⟨2024, 7, 19⟩ then none else AustrianLawLean.NO.NotariatsaktZeugen.erfordernisse errichtung false lagen

/-- **§ 73 Abs 2:** Kann die Partei auch nicht das Handzeichen beisetzen: Hindernis ausdrücklich anführen und von den Aktszeugen bestätigen lassen.
    * @key p73/abs2/satz1 -/
def handzeichenHindernis73 (errichtung : Datum) (angefuehrt vonAktszeugenBestaetigt : Bool) : Option Bool :=
  abFassung ⟨1989, 8, 1⟩ errichtung (angefuehrt && vonAktszeugenBestaetigt)

/-- Die Befugnis, den Umschlag mit dem eigenen Siegel zu versehen (§ 73 Abs 3 alter Fassung). -/
inductive Siegel73 where
  /-- Bis 31. Juli 2026: erlaubt; geschieht es, ist es im Protokoll zu erwähnen. -/
  | erlaubtUndZuErwaehnen
  | aufgehoben
  deriving DecidableEq, Repr

/-- **§ 73 Abs 3 (aufgehoben):** Darf die Partei beim Verschließen ihr eigenes Siegel beidrücken? Nur bis 31. Juli 2026.
    * @key p189/abs22/satz1 -/
def siegelUmschlag73 (errichtung : Datum) : Option Siegel73 :=
  abFassung ⟨1989, 8, 1⟩ errichtung (if Datum.lt errichtung ⟨2026, 8, 1⟩ then .erlaubtUndZuErwaehnen else .aufgehoben)

/-- **§ 189 Abs 22 Satz 2:** Bleibt die Gültigkeit einer Anordnung von den Änderungen unberührt? Wenn sie vor dem 1. August 2026 nach diesen Bestimmungen errichtet und bei einem Notar hinterlegt ist; für andere sagt der Satz nichts.
    * @key p189/abs22/satz2 -/
def gueltigkeitUnberuehrt189 (errichtung : Datum) (nachDiesenBestimmungen beiNotarHinterlegt : Bool) : Ausgang :=
  if Datum.lt errichtung ⟨2026, 8, 1⟩ && nachDiesenBestimmungen && beiNotarHinterlegt then .besteht else .nichtGeregelt

/-! ## § 75: Widerruf -/

/-- Wo der Widerruf anzumerken ist. -/
inductive Anmerkung75 where
  /-- Auf dem ursprünglich aufgenommenen Protokoll. -/
  | aufDemProtokoll
  /-- Bis 31. Juli 2026: betrifft der Widerruf eine übergebene schriftliche Anordnung, zusätzlich auf dieser selbst. -/
  | aufDerSchriftlichenAnordnung
  deriving DecidableEq, Repr

/-- **§ 75 Abs 1:** Gelten die Vorschriften der §§ 70 bis 73 für den Widerruf? Wenn er die Kraft einer notariellen (bis Juli 2026: gerichtlichen) letztwilligen Anordnung haben soll.
    * @key p75/abs1/satz2 -/
def formWiderruf75 (stichtag : Datum) (mitKraftEinerNotariellen : Bool) : Option Ausgang :=
  abFassung ⟨1993, 11, 1⟩ stichtag (if mitKraftEinerNotariellen then .besteht else .nichtGeregelt)

/-- Die Lage beim Widerruf. -/
structure Widerruf75 where
  /-- Die widerrufene Anordnung wurde vor dem Notar errichtet. -/
  vorNotarErrichtet : Bool
  /-- Der Widerruf betrifft eine dem Notar übergebene schriftliche Anordnung. -/
  uebergebeneSchriftliche : Bool
  /-- Der Notar nimmt über den Widerruf einen Notariatsakt auf. -/
  notariatsaktUeberWiderruf : Bool
  /-- Über die widerrufene Anordnung hat der Notar einen Notariatsakt aufgenommen. -/
  notariatsaktUeberAnordnung : Bool
  /-- Dem Notar wird eine beglaubigte Abschrift eines Widerrufs in Form der §§ 70 bis 73 oder eines Notariatsakts übermittelt. -/
  abschriftUebermittelt : Bool
  deriving DecidableEq, Repr

/-- **§ 75 Abs 2 bis 4:** Muss der Notar den Widerruf anmerken, und wo?
    * @key p75/abs2
    * @key p75/abs3
    * @key p75/abs4 -/
def anmerkung75 (stichtag : Datum) (w : Widerruf75) : Option (List Anmerkung75) :=
  abFassung ⟨1993, 11, 1⟩ stichtag
    (if w.vorNotarErrichtet || w.notariatsaktUeberWiderruf || w.notariatsaktUeberAnordnung || w.abschriftUebermittelt then
       .aufDemProtokoll :: (if w.uebergebeneSchriftliche && Datum.lt stichtag ⟨2026, 8, 1⟩ then [.aufDerSchriftlichenAnordnung] else [])
     else [])

/-! ## Beispiele -/

def fz : Zeuge := { alter := 40 }
def musterNotariell : Notariell := { notare := 1, zeugen := [fz, fz] }

theorem no_testament_nicht_elektronisch :
    elektronischeErrichtung67 ⟨2026, 12, 24⟩ = some .ausgeschlossen ∧ elektronischeErrichtung67 ⟨2017, 1, 1⟩ = some .ausgeschlossen ∧ elektronischeErrichtung67 ⟨2016, 12, 31⟩ = none ∧
    AustrianLawLean.NO.NotariatsaktOnline.videoNotariatsakt69b ⟨2026, 12, 24⟩ .letztwilligeAnordnung AustrianLawLean.NO.NotariatsaktOnline.musterVideo = some .ausgeschlossen := by decide

theorem no_dritter_zeuge_entfaellt :
    dritterZeugeEntfaellt67 ⟨2026, 12, 24⟩ true fz fz = some .besteht ∧ dritterZeugeEntfaellt67 ⟨2026, 12, 24⟩ false fz fz = some .nichtGeregelt ∧
    dritterZeugeEntfaellt67 ⟨2026, 12, 24⟩ true fz { fz with alter := 17 } = some .nichtGeregelt ∧ dritterZeugeEntfaellt67 ⟨2026, 12, 24⟩ true { fz with bedachtOderNahestehend := true } fz = some .nichtGeregelt ∧
    dritterZeugeEntfaellt67 ⟨2016, 12, 31⟩ true fz fz = none ∧ dritterZeugeEntfaellt67 ⟨2017, 1, 1⟩ true fz fz = some .besteht := by decide

theorem no_abgb_verweise :
    abgbVerweise70 ⟨2026, 7, 31⟩ = some [.p569, .p581, .p582, .p587, .p588, .p589, .p590, .p591] ∧ abgbVerweise70 ⟨2026, 8, 1⟩ = some [.p569, .p587, .p588, .p589, .p591] ∧ abgbVerweise70 ⟨2016, 12, 31⟩ = none ∧
    abgbVerweise67 ⟨2026, 7, 31⟩ = none ∧ abgbVerweise67 ⟨2026, 8, 1⟩ = some [.p569, .p587, .p588, .p589, .p591] := by decide

theorem no_form_testament :
    formNotariell70 ⟨2026, 12, 24⟩ true musterNotariell = some .formgueltig ∧ formNotariell70 ⟨2016, 12, 31⟩ true musterNotariell = none ∧ formNotariell70 ⟨2017, 1, 1⟩ true musterNotariell = some .formgueltig ∧
    (formNotariell70 ⟨2026, 12, 24⟩ false musterNotariell).map Pruefung.istGueltig = some false ∧ (formNotariell70 ⟨2026, 12, 24⟩ true { musterNotariell with zeugen := [fz] }).map Pruefung.istGueltig = some false ∧
    folge71 ⟨2026, 12, 24⟩ true .ja true = some ⟨.besteht, .besteht, .besteht⟩ ∧ folge71 ⟨2026, 12, 24⟩ true .ja false = some ⟨.besteht, .nichtGeregelt, .nichtGeregelt⟩ ∧
    folge71 ⟨2026, 12, 24⟩ true .nein true = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧ folge71 ⟨2026, 12, 24⟩ true .offen true = some ⟨.offen, .offen, .offen⟩ ∧
    folge71 ⟨2026, 12, 24⟩ false .ja true = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧ folge71 ⟨2016, 12, 31⟩ true .ja true = none := by decide

theorem no_blinder_und_protokoll :
    erfordernisse72 ⟨2026, 12, 24⟩ [.blind] = some [.aktszeugenDurchgehendAnwesend, .anwesenheitImAktAnfuehren] ∧ erfordernisse72 ⟨2024, 7, 18⟩ [.blind] = none ∧ erfordernisse72 ⟨2024, 7, 19⟩ [] = some [] ∧
    handzeichenHindernis73 ⟨2026, 12, 24⟩ true true = some true ∧ handzeichenHindernis73 ⟨2026, 12, 24⟩ true false = some false ∧ handzeichenHindernis73 ⟨2026, 12, 24⟩ false true = some false ∧ handzeichenHindernis73 ⟨1989, 7, 31⟩ true true = none := by decide

theorem no_siegel_aufgehoben :
    siegelUmschlag73 ⟨2026, 7, 31⟩ = some .erlaubtUndZuErwaehnen ∧ siegelUmschlag73 ⟨2026, 8, 1⟩ = some .aufgehoben ∧ siegelUmschlag73 ⟨1989, 7, 31⟩ = none := by decide

theorem no_alte_testamente :
    gueltigkeitUnberuehrt189 ⟨2026, 7, 31⟩ true true = .besteht ∧ gueltigkeitUnberuehrt189 ⟨2026, 8, 1⟩ true true = .nichtGeregelt ∧ gueltigkeitUnberuehrt189 ⟨2026, 7, 31⟩ true false = .nichtGeregelt ∧
    gueltigkeitUnberuehrt189 ⟨2026, 7, 31⟩ false true = .nichtGeregelt := by decide

theorem no_widerruf_anmerkung :
    formWiderruf75 ⟨2026, 12, 24⟩ true = some .besteht ∧ formWiderruf75 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧ formWiderruf75 ⟨1993, 10, 31⟩ true = none ∧
    anmerkung75 ⟨2026, 12, 24⟩ ⟨true, false, false, false, false⟩ = some [.aufDemProtokoll] ∧ anmerkung75 ⟨2026, 12, 24⟩ ⟨false, false, true, false, false⟩ = some [.aufDemProtokoll] ∧
    anmerkung75 ⟨2026, 12, 24⟩ ⟨false, false, false, true, false⟩ = some [.aufDemProtokoll] ∧ anmerkung75 ⟨2026, 12, 24⟩ ⟨false, false, false, false, true⟩ = some [.aufDemProtokoll] ∧
    anmerkung75 ⟨2026, 12, 24⟩ ⟨false, false, false, false, false⟩ = some [] ∧ anmerkung75 ⟨2026, 7, 31⟩ ⟨true, true, false, false, false⟩ = some [.aufDemProtokoll, .aufDerSchriftlichenAnordnung] ∧
    anmerkung75 ⟨2026, 8, 1⟩ ⟨true, true, false, false, false⟩ = some [.aufDemProtokoll] ∧ anmerkung75 ⟨1993, 10, 31⟩ ⟨true, false, false, false, false⟩ = none := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_NotariellesTestament :
    abgbVerweise70 ⟨2017, 1, 1⟩ = some [.p569, .p581, .p582, .p587, .p588, .p589, .p590, .p591] ∧
    folge71 ⟨2017, 1, 1⟩ true .ja true = some ⟨.besteht, .besteht, .besteht⟩ ∧
    erfordernisse72 ⟨2024, 7, 19⟩ [] = some [] ∧
    handzeichenHindernis73 ⟨1989, 8, 1⟩ true true = some true := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn2_NotariellesTestament :
    siegelUmschlag73 ⟨1989, 8, 1⟩ = some .erlaubtUndZuErwaehnen ∧
    formWiderruf75 ⟨1993, 11, 1⟩ true = some .besteht ∧
    anmerkung75 ⟨1993, 11, 1⟩ ⟨true, false, false, false, false⟩ = some [.aufDemProtokoll] ∧
    dritterZeugeEntfaellt67 ⟨2026, 12, 24⟩ true { fz with alter := 17 } fz = some .nichtGeregelt := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn3_NotariellesTestament :
    erfordernisse72 ⟨2026, 12, 24⟩ [.sprachbehindert true] = some [.aktszeugenDurchgehendAnwesend, .anwesenheitImAktAnfuehren, .selbstLesenUndEigenhaendigBestaetigen] := by decide

end AustrianLawLean.NO.NotariellesTestament
