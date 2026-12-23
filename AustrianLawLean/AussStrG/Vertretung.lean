import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Gebaerdensprachdolmetscher
import AustrianLawLean.ZPO.VerfahrenshilfeFristlauf
import AustrianLawLean.AussStrG.Geltung

/-!
# Vertretung, gesetzliche Vertreter, Verfahrenshilfe (§§ 4 bis 7 AußStrG)

Selbstvertretung, Vertretungspflicht je Instanz und Verfahrensart, Kurator, Unterbrechung von Notfristen und Verfahrenshilfe. Der Fristbeginn nach § 7 Abs 2 nimmt die Entscheidung über die Verfahrenshilfe wie `ZPO.VerfahrenshilfeFristlauf`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 4 (`NOR40192590`), § 5 (`NOR40204940`), § 6 (`NOR40192603`), § 7 (`NOR40105197`).

Zitate:
* **§ 4 AußStrG:**
  * § 4 Abs 1: „Die Parteien können in erster und zweiter Instanz selbst vor Gericht handeln und sich in erster Instanz durch jede Person vertreten lassen, die volljährig und geschäftsfähig ist und für die in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam ist.“
  * § 4 Abs 2 Satz 1: „Vermag sich eine Partei schriftlich oder mündlich nicht verständlich auszudrücken, so hat ihr das Gericht unter Setzung einer angemessenen Frist den Auftrag zu erteilen, einen geeigneten Bevollmächtigten zu bestellen, wenn dies notwendig ist, um das Verfahren zweckentsprechend durchzuführen.“
  * § 4 Abs 2 Satz 2: „Kommt die Partei einem solchen Auftrag nicht fristgerecht nach, so hat das Gericht auf ihre Gefahr und Kosten einen geeigneten Vertreter zu bestellen.“
  * § 4 Abs 3: „§ 73a ZPO gilt sinngemäß.“
* **§ 5 AußStrG:**
  * § 5 Abs 1 Satz 1: „Der Mangel der Verfahrensfähigkeit, der gesetzlichen Vertretung sowie der etwa erforderlichen besonderen Ermächtigung zur Verfahrensführung ist in jeder Lage des Verfahrens von Amts wegen zu berücksichtigen.“
  * § 5 Abs 1 Satz 2: „Zur Beseitigung derartiger Mängel hat das Gericht das Erforderliche anzuordnen sowie Vorsorge zu treffen, dass der Partei hieraus keine Nachteile erwachsen.“
  * § 5 Abs 1 Satz 3: „Solche gerichtlichen Verfügungen sind nicht selbständig anfechtbar.“
  * § 5 Abs 2 Satz 1: „Das Gericht hat in einem anhängigen Verfahren von Amts wegen“
  * § 5 Abs 2 Z 1 Satz 1: „einen gesetzlichen Vertreter (Kurator) zu bestellen, wenn“
  * § 5 Abs 2 Z 1 lit a: „dem gesetzlichen Vertreter einer Partei die Vertretung wegen eines Interessenwiderspruchs untersagt ist (§ 277 Abs. 2 ABGB);“
  * § 5 Abs 2 Z 1 lit b: „an eine Partei nur durch öffentliche Bekanntmachung zugestellt werden könnte und sie infolge der Zustellung zur Wahrung ihrer Rechte eine Verfahrenshandlung vorzunehmen hätte, insbesondere das zuzustellende Schriftstück eine Ladung enthält;“
  * § 5 Abs 2 Z 2 Satz 1: „für die Bestellung eines gesetzlichen Vertreters zu sorgen, wenn“
  * § 5 Abs 2 Z 2 lit a: „eine Partei noch nicht geboren ist (§ 277 Abs. 1 Z 2 ABGB);“
  * § 5 Abs 2 Z 2 lit b: „die Person oder der Aufenthalt einer Partei unbekannt ist und ohne einen solchen Vertreter die Partei oder ein Dritter in der Verfolgung ihrer Rechte beeinträchtigt werden könnten (§ 277 Abs. 1 Z 1, 3, 4 und Abs. 3 ABGB);“
  * § 5 Abs 2 Z 2 lit c: „sich bei der Partei Anzeichen für das Vorliegen der Voraussetzungen des § 271 ABGB ergeben;“
  * § 5 Abs 2 Z 2 lit d: „eine Partei aus anderen Gründen eines gesetzlichen Vertreters für das Verfahren bedarf.“
  * § 5 Abs 3: „Soweit nichts anderes angeordnet ist, ist über die Bestellung und die Enthebung des gesetzlichen Vertreters nach Abs. 2 Z 2 sowie die aus seinem Einschreiten entstehenden Ansprüche in dem dafür vorgesehenen besonderen Verfahren zu entscheiden.“
  * § 5 Abs 4 Satz 1: „Sobald das Gericht eine Verfahrenshandlung wegen der Bestellung eines gesetzlichen Vertreters vornimmt, werden der betroffenen Partei gegenüber laufende Notfristen unterbrochen, und zwar unabhängig davon, ob das Verfahren unterbrochen wird.“
  * § 5 Abs 4 Satz 2: „Sie beginnen von neuem mit Rechtskraft der Entscheidung über die Bestellung des gesetzlichen Vertreters.“
  * § 5 Abs 4 Satz 3: „Wird ein gesetzlicher Vertreter bestellt und war die Zustellung eines Schriftstücks fristauslösend, so beginnt die Frist mit Zustellung des Schriftstücks an diesen.“
* **§ 6 AußStrG:**
  * § 6 Abs 1: „In Verfahren, in denen einander Anträge zweier oder mehrerer Parteien gegenüberstehen können, ist im Rekursverfahren nur ein Rechtsanwalt vertretungsbefugt; im Revisionsrekursverfahren müssen sich die Parteien in solchen Verfahren durch einen Rechtsanwalt vertreten lassen.“
  * § 6 Abs 2: „Sonst, jedenfalls aber in Verfahren über die Annahme an Kindes statt, über die Erwachsenenvertretung einschließlich der Vermögensrechte von Personen mit Erwachsenenvertreter sowie in Verfahren über die Genehmigung von Rechtshandlungen sonstiger schutzberechtigter Personen, weiters – vorbehaltlich des § 162 – in Verlassenschaftsverfahren, in Verfahren zur Todeserklärung und Kraftloserklärung sowie in Grundbuchs-, Firmenbuch- und anderen Registerverfahren, ist im Rekursverfahren nur ein Rechtsanwalt oder Notar vertretungsbefugt; im Revisionsrekursverfahren müssen sich die Parteien durch einen Rechtsanwalt oder Notar vertreten lassen.“
  * § 6 Abs 3 Satz 1: „Schreiten die Präsidenten der Oberlandesgerichte, die Kinder- und Jugendhilfeträger, Staatsanwälte oder die Finanzprokuratur als Partei oder Parteienvertreter ein, so besteht für sie keine Vertretungspflicht.“
  * § 6 Abs 3 Satz 2: „Sie sind den durch einen Rechtsanwalt vertretenen Parteien gleichzuhalten.“
  * § 6 Abs 4: „Soweit im Übrigen nichts anderes angeordnet ist, sind die Bestimmungen der Zivilprozessordnung über Bevollmächtigte sinngemäß anzuwenden.“
* **§ 7 AußStrG:**
  * § 7 Abs 1 Satz 1: „Die Bestimmungen der Zivilprozessordnung über die Verfahrenshilfe und die Prozessbegleitung sind sinngemäß anzuwenden.“
  * § 7 Abs 1 Satz 2: „Der Beschluss über die Bewilligung der Verfahrenshilfe ist nur jener Partei, die sie beantragt hat sowie dem Revisor zuzustellen.“
  * § 7 Abs 1 Satz 3: „Nur diesen steht ein Rekurs oder eine Rekursbeantwortung zu.“
  * § 7 Abs 2 Satz 1: „Beantragt eine Partei innerhalb einer verfahrensrechtlichen Notfrist oder einer für eine solche eingeräumten Verbesserungsfrist die Beigebung eines Rechtsanwalts im Wege der Verfahrenshilfe, so beginnt für sie die Frist mit der Zustellung des Bescheides über die Bestellung des Rechtsanwalts und, wenn ein Schriftstück fristauslösend war, mit Zustellung auch dieses an den bestellten Rechtsanwalt neu zu laufen; der Bescheid ist durch das Gericht zuzustellen.“
  * § 7 Abs 2 Satz 2: „Wird der rechtzeitig gestellte Antrag auf Beigebung eines Rechtsanwalts abgewiesen, so beginnt die Frist mit dem Eintritt der Rechtskraft des abweisenden Beschlusses.“

@nicht-modelliert p6/abs4: Verweis auf die ZPO-Vertretungsregeln, ohne Bestimmung.
@nicht-modelliert p7/abs1/satz1: Reiner Verweis auf die ZPO-Verfahrenshilfe (`ZPO.Verfahrenshilfe…`).

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 4, OGH **RS0128808** (`ECLI:AT:OGH0002:2013:RS0128808`, 1Ob29/13s; 2013-04-11): »Verfügt eine Partei nicht über ausreichende Kenntnisse der Gerichtssprache, ist im Verfahren außer Streitsachen bei mündlichem Vorbringen ein Dolmetscher beizuziehen. Bringt eine Partei einen Schriftsatz nicht in der Gerichtssprache ein, ist ihr dessen Verbesserung durch Übersetzung in diese aufzutragen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Vertretung.auftragBevollmaechtigten` (Dolmetscher zuerst).
* § 4, OGH **RS0123745** (`ECLI:AT:OGH0002:2008:RS0123745`, 5Ob116/08g; 2Ob73/11s; 1Ob29/13s; 2013-04-11): »Beim Auftrag gemäß § 4 Abs 2 AußStrG 2005, einen geeigneten Bevollmächtigten zu bestellen, handelt es sich um einen verfahrensleitenden Beschluss, der im Sinn des § 45 Satz 2 AußStrG nicht selbstständig anfechtbar ist.« Einordnung: nicht modelliert: Anfechtbarkeit des Auftrags (§ 45).
* § 5, OGH **RS0128524** (`ECLI:AT:OGH0002:2012:RS0128524`, 8Ob99/12k; 4Ob80/25f; 2025-07-22): »Die Rechtsmittelbeschränkung des § 5 Abs 1 letzter Satz AußStrG gilt für die Bestellung eines gesetzlichen Vertreters nicht. Der Beschluss über die Bestellung eines gesetzlichen Vertreters auch nach § 5 Abs 2 Z 1 AußStrG ist selbständig anfechtbar.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Vertretung.selbstaendigAnfechtbar5`.
* § 5, OGH **RS0124759** (`ECLI:AT:OGH0002:2009:RS0124759`, 10Ob91/08t; 8Ob145/17g; 3Ob41/19d; 2021-03-15): »In einem konkreten Verfahren hat das Gericht selbst (nur) Kollisions- oder Zustellkuratoren gemäß §5 Abs2 Z1 AußStrG zu bestellen.« Einordnung: nicht modelliert: Zuständigkeit für den Abwesenheitskurator.
* § 6, OGH **RS0122666** (`ECLI:AT:OGH0002:2007:RS0122666`, 1Ob112/07p; 1Ob218/10f; 2Ob52/13f; 2026-07-20): »Wenn der Oberste Gerichtshof als zweite Instanz entscheidet, besteht nur relative Vertretungspflicht, weshalb die Unterfertigung des von einer Partei persönlich erhobenen Rechtsmittels durch einen Rechtsanwalt entbehrlich ist.« Einordnung: nicht modelliert: OGH als zweite Instanz.
* § 6, OGH **RS0120028** (`ECLI:AT:OGH0002:2005:RS0120028`, 1Ob96/05g; 2005-05-10): »Die Bestimmungen über die Vertretung im Rekursverfahren und im Revisionsrekursverfahren gelten auch für das Ablehnungsverfahren im Rahmen eines Sachwalterschaftsverfahrens, mangelt es doch soweit an einer gesetzlichen Ausnahme.« Einordnung: nicht anders modelliert: `vertretungspflicht6` unterscheidet keine Verfahrensgegenstände.
* § 7, OGH **RS0124916** (`ECLI:AT:OGH0002:2009:RS0124916`, 1Ob92/09z; 2009-06-09): »Die Unterbrechungswirkung des § 7 Abs 2 AußStrG tritt auch dann ein, wenn die Partei zwar ursprünglich innerhalb der offenen Rechtsmittelfrist die Beigebung eines Verfahrenshilfeanwalts beantragt, in der Folge aber ein nicht der Anwaltspflicht unterliegendes Rechtsmittel selbst verfasst und einbringt.« Einordnung: nicht modelliert: Folge eines selbst verfassten Rechtsmittels.
* § 7, OGH **RS0122115** (`ECLI:AT:OGH0002:2007:RS0122115`, 2Ob41/07d (2Ob42/07a); 1Ob82/08b; 5Ob256/08w; 2026-09-17): »Wird nach einem erfolglosen Antrag auf Beigebung eines Rechtsanwaltes sofort wieder ein neuer (verbesserungsbedürftiger) Antrag gestellt, ohne den Eintritt geänderter Verhältnisse auch nur andeutungsweise darzutun, ist diesem die Unterbrechungswirkung abzusprechen, weil die Partei ansonsten in missbräuchlicher Art und Weise die theoretisch unbegrenzte Erstreckung einer Frist bewirken könnte.« Einordnung: nicht modelliert: Missbrauch durch Wiederholungsanträge.
* § 7, OGH **RS0111923** (`ECLI:AT:OGH0002:1999:RS0111923`, 6Ob311/98y; 5Ob105/99y; 9Ob153/00s; 2025-12-17): »Ein während der Rekursfrist in einem außerstreitigen Verfahren eingebrachter Verfahrenshilfeantrag auf Beigebung eines Rechtsanwalts unterbricht die Rekursfrist. Dies gilt auch dann, wenn ein schon zuvor im Verfahren erster Instanz gestellter Antrag erst nach der Sachentscheidung erster Instanz rechtskräftig abgewiesen wird.« Einordnung: nicht modelliert: Unterbrechung der Rekursfrist; `fristbeginn7` setzt den Antrag in der Frist voraus.
* § 7, OGH **RS0130322** (`ECLI:AT:OGH0002:2015:RS0130322`, 6Ob26/15i; 6Ob242/24t; 6Ob241/24w; 2025-01-17): »Wird der Antrag auf Beigebung eines Verfahrenshilfeanwalts abgewiesen, so wird die 14-tägige Rekursfrist durch einen neuerlichen Antrag auf Beigebung eines Rechtsanwalts zur Einbringung eines Rekurses gegen diesen abweislichen Beschluss nicht unterbrochen.« Einordnung: nicht modelliert: keine Unterbrechung der Rekursfrist gegen die Abweisung.

Älteres Recht, nicht übertragen: OGH RS0036235 (Armenrecht nach Ablauf der Berufungsfrist) und RS0117835 (ZPO).

## Befunde

* **Vertretungszwang im Rechtsmittel nur im Revisionsrekurs (`vertretungspflicht6_beispiele`, `vertretungspflichtAm_beispiele`):** Für den Rekurs begrenzt § 6 nur, wer befugt ist (`vertreterBefugt6`).
* **Die Notfristen werden unabhängig von der Unterbrechung des Verfahrens unterbrochen (`notfristen_unabhaengig_vom_stillstand`).**

## Annahmen

* Für `vertretungspflicht6` sind die Stellen des § 6 Abs 3 Satz 1 eine Eingabe; für die Befugnis (`vertreterBefugt6`) ist es die Art der Stelle. Sie werden wie ein Rechtsanwalt behandelt, weil Satz 2 sie den durch einen Rechtsanwalt vertretenen Parteien gleichhält.
* § 6 Abs 1 und 2 verlangen die Vertretung im Revisionsrekurs; dass ein Rechtsanwalt bzw. Notar genügt, sagt Abs 1 nicht eigens (`nichtGeregelt`).

## Nicht modelliert

* **Die in § 5 Abs 2 Z 1 und 2 genannten Verfahren und die Bestellung selbst** (ABGB, § 116 ZPO).
* **Die Verfahrenshilfe selbst** (§§ 63 ff ZPO, `ZPO.Verfahrenshilfe…`): § 7 Abs 1 Satz 1 verweist nur.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7 AußStrG, OGH RS0128524, RS0128808 (Selbstvertretung, Vertretungspflicht, Kurator, Verfahrenshilfe) | `vertretungspflicht6_beispiele`, `notfristen_unabhaengig_vom_stillstand`

namespace AustrianLawLean.AussStrG.Vertretung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Gebaerdensprachdolmetscher (Beeintraechtigung dolmetscherBeizuziehen)
open AustrianLawLean.ZPO.VerfahrenshilfeFristlauf (Entscheidung)

/-- Die Instanz. -/
inductive Instanz where
  /-- Verfahren erster Instanz. -/
  | erste
  /-- Rekursverfahren (zweite Instanz). -/
  | rekurs
  /-- Revisionsrekursverfahren. -/
  | revisionsrekurs
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1:** Kann die Partei selbst vor Gericht handeln? In erster und zweiter Instanz ja; für den Revisionsrekurs sagt § 4 nichts (`vertretungspflicht6`).
    * @key 20003047/p4/abs1 -/
def selbstHandeln (i : Instanz) : Ausgang :=
  match i with
  | .revisionsrekurs => .nichtGeregelt
  | _ => .besteht

/-- Die Person, die vertreten will (§ 4 Abs 1). -/
structure Vertreterperson where
  /-- Volljährig. -/
  volljaehrig : Bool
  /-- Geschäftsfähig. -/
  geschaeftsfaehig : Wertung := .offen
  /-- Für sie ist in irgendeinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam. -/
  selbstVertreten : Bool
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1:** Kann diese Person in erster Instanz vertreten? Jede volljährige, geschäftsfähige Person ohne eigene Vertretung; die Aufzählung ist abschließend („jede Person …, die“).
    * @key 20003047/p4/abs1 -/
def vertretungErsteInstanz (verfahrenstag : Datum) (v : Vertreterperson) : Option Ausgang :=
  Geltung.nurGeltend 4 1 verfahrenstag
    (match Wertung.und (Wertung.ofBool (v.volljaehrig && !v.selbstVertreten)) v.geschaeftsfaehig with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- **§ 4 Abs 2 Satz 1:** Hat das Gericht den Auftrag zu erteilen, einen Bevollmächtigten zu bestellen (mit angemessener Frist)? Wenn die Partei sich nicht verständlich
    ausdrücken kann und die Bestellung für ein zweckentsprechendes Verfahren notwendig ist. RS0128808 verlangt bei fehlenden Sprachkenntnissen zuerst den Dolmetscher
    bzw. die Übersetzung (Eingabe `behebbarDurchDolmetscher`).
    * @key 20003047/p4/abs2/satz1 -/
def auftragBevollmaechtigten (kannSichNichtVerstaendlichAusdruecken notwendig behebbarDurchDolmetscher : Wertung) : Ausgang :=
  match Wertung.und (Wertung.und kannSichNichtVerstaendlichAusdruecken notwendig) (Wertung.nicht behebbarDurchDolmetscher) with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 4 Abs 2 Satz 2:** Hat das Gericht auf Gefahr und Kosten der Partei einen Vertreter zu bestellen? Wenn die Partei dem Auftrag nicht fristgerecht nachkommt; solange
    die Frist läuft, nicht. `fristEnde` ist der letzte Tag der gesetzten Frist (`Fristen.frist23`).
    * @key 20003047/p4/abs2/satz2 -/
def vertreterBestellen (auftragErteilt : Bool) (fristEnde heute : Tag) (bevollmaechtigterBestelltAm : Option Tag) : Ausgang :=
  if !auftragErteilt then .nichtGeregelt
  else match bevollmaechtigterBestelltAm with
    | some t => if t ≤ fristEnde then .ausgeschlossen else .besteht
    | none => if heute ≤ fristEnde then .ausgeschlossen else .besteht

/-- **§ 4 Abs 3:** § 73a ZPO (Gebärdensprachdolmetscher) gilt sinngemäß (`ZPO.Gebaerdensprachdolmetscher.dolmetscherBeizuziehen`).
    * @key 20003047/p4/abs3 -/
def gebaerdendolmetscher (b : Beeintraechtigung) (kannSichInGebaerdenspracheVerstaendigen : Bool) : Ausgang :=
  dolmetscherBeizuziehen b kannSichInGebaerdenspracheVerstaendigen

/-- **§ 5 Abs 1 Satz 1 und 2:** Ist ein Mangel der Verfahrensfähigkeit, der gesetzlichen Vertretung oder der besonderen Ermächtigung wahrzunehmen? In jeder Lage, von Amts wegen;
    ohne Mangel regelt Abs 1 nichts.
    * @key 20003047/p5/abs1/satz1
    * @key 20003047/p5/abs1/satz2 -/
def mangelWahrzunehmen (mangel : Wertung) : Ausgang :=
  Ausgang.ausWertung mangel

/-- Die Art der Verfügung nach § 5. -/
inductive Verfuegung5 where
  /-- Anordnung zur Beseitigung eines Mangels (Abs 1). -/
  | maengelbehebung
  /-- Bestellung eines gesetzlichen Vertreters (Kurators, Abs 2). -/
  | bestellungVertreter
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1 Satz 3:** Ist die Verfügung selbständig anfechtbar? Verfügungen nach Abs 1 nicht. Die Bestellung eines Vertreters ist nach RS0128524 selbständig anfechtbar.
    * @key 20003047/p5/abs1/satz3 -/
def selbstaendigAnfechtbar5 : Verfuegung5 → Ausgang
  | .maengelbehebung => .ausgeschlossen
  | .bestellungVertreter => .besteht

/-- Die Umstände des § 5 Abs 2. -/
structure Lage5 where
  /-- Ein Verfahren ist anhängig. -/
  verfahrenAnhaengig : Bool
  /-- Dem gesetzlichen Vertreter ist die Vertretung wegen Interessenwiderspruchs untersagt (§ 277 Abs 2 ABGB; Z 1 lit a). -/
  vertretungUntersagt : Bool
  /-- An die Partei könnte nur durch öffentliche Bekanntmachung zugestellt werden (Z 1 lit b). -/
  nurOeffentlicheBekanntmachung : Bool
  /-- Infolge der Zustellung hätte sie zur Wahrung ihrer Rechte eine Verfahrenshandlung vorzunehmen (Z 1 lit b). -/
  verfahrenshandlungNoetig : Wertung := .offen
  /-- Die Partei ist noch nicht geboren (Z 2 lit a). -/
  ungeboren : Bool
  /-- Person oder Aufenthalt der Partei sind unbekannt (Z 2 lit b). -/
  unbekannt : Bool
  /-- Ohne Vertreter könnte die Partei oder ein Dritter in der Rechtsverfolgung beeinträchtigt werden (Z 2 lit b). -/
  beeintraechtigungOhneVertreter : Wertung := .offen
  /-- Es zeigen sich Anzeichen für die Voraussetzungen des § 271 ABGB (Z 2 lit c). -/
  anzeichen271 : Wertung := .offen
  /-- Die Partei bedarf aus anderen Gründen eines gesetzlichen Vertreters für das Verfahren (Z 2 lit d). -/
  andererGrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ein Lagebeispiel ohne jeden Grund. -/
def beispielLage5 : Lage5 :=
  { verfahrenAnhaengig := true, vertretungUntersagt := false, nurOeffentlicheBekanntmachung := false, verfahrenshandlungNoetig := .nein,
    ungeboren := false, unbekannt := false, beeintraechtigungOhneVertreter := .nein, anzeichen271 := .nein, andererGrund := .nein }

/-- **§ 5 Abs 2 Z 1:** Hat das Gericht selbst einen Kurator zu bestellen?
    * @key 20003047/p5/abs2/satz1
    * @key 20003047/p5/abs2/z1/satz1
    * @key 20003047/p5/abs2/z1/lita
    * @key 20003047/p5/abs2/z1/litb -/
def kuratorBestellen (verfahrenstag : Datum) (l : Lage5) : Option Ausgang :=
  Geltung.nurGeltend 5 2 verfahrenstag
    (if !l.verfahrenAnhaengig then .nichtGeregelt
     else Ausgang.ausWertung (Wertung.oder (Wertung.ofBool l.vertretungUntersagt)
       (Wertung.und (Wertung.ofBool l.nurOeffentlicheBekanntmachung) l.verfahrenshandlungNoetig)))

/-- **§ 5 Abs 2 Z 2:** Hat das Gericht für die Bestellung eines gesetzlichen Vertreters zu sorgen?
    * @key 20003047/p5/abs2/z2/satz1
    * @key 20003047/p5/abs2/z2/lita
    * @key 20003047/p5/abs2/z2/litb
    * @key 20003047/p5/abs2/z2/litc
    * @key 20003047/p5/abs2/z2/litd -/
def fuerVertreterSorgen (verfahrenstag : Datum) (l : Lage5) : Option Ausgang :=
  Geltung.nurGeltend 5 2 verfahrenstag
    (if !l.verfahrenAnhaengig then .nichtGeregelt
     else Ausgang.ausWertung (Wertung.oder (Wertung.ofBool l.ungeboren)
       (Wertung.oder (Wertung.und (Wertung.ofBool l.unbekannt) l.beeintraechtigungOhneVertreter)
         (Wertung.oder l.anzeichen271 l.andererGrund))))

/-- **§ 5 Abs 3:** Ist über Bestellung, Enthebung und Ansprüche eines Vertreters nach Abs 2 Z 2 im dafür vorgesehenen besonderen Verfahren zu entscheiden?
    Ja, soweit nichts anderes angeordnet ist.
    * @key 20003047/p5/abs3 -/
def besonderesVerfahren (vertreterNachZ2 anderesAngeordnet : Bool) : Ausgang :=
  if !vertreterNachZ2 then .nichtGeregelt else if anderesAngeordnet then .ausgeschlossen else .besteht

/-- **§ 5 Abs 4 Satz 1:** Werden laufende Notfristen der betroffenen Partei unterbrochen? Sobald das Gericht eine Verfahrenshandlung wegen der Vertreterbestellung
    vornimmt, unabhängig davon, ob das Verfahren unterbrochen wird.
    * @key 20003047/p5/abs4/satz1 -/
def notfristenUnterbrochen (handlungWegenBestellung _verfahrenUnterbrochen : Bool) : Ausgang :=
  if handlungWegenBestellung then .besteht else .nichtGeregelt

/-- **§ 5 Abs 4 Satz 2 und 3:** Ab wann läuft die Frist neu? Mit Rechtskraft der Bestellung; war die Zustellung eines Schriftstücks fristauslösend, mit der Zustellung an den
    Vertreter. Wird vor der Rechtskraft zugestellt, sagen die beiden Sätze Verschiedenes: zwischen den beiden Tagen. Ohne Angaben kein Ergebnis.
    * @key 20003047/p5/abs4/satz2
    * @key 20003047/p5/abs4/satz3 -/
def neuerFristbeginn (rechtskraftBestellung : Option Tag) (zustellungFristausloesend : Bool) (zustellungAnVertreter : Option Tag) : Option Ende :=
  if zustellungFristausloesend then
    match zustellungAnVertreter, rechtskraftBestellung with
    | some z, some r => some (if r ≤ z then .am z else .offen z r)
    | _, _ => none
  else rechtskraftBestellung.map .am

/-- Die Art des Verfahrens im Sinn des § 6 Abs 1 und 2. -/
inductive Verfahrensart6 where
  /-- Annahme an Kindes statt. -/
  | annahme
  /-- Erwachsenenvertretung samt Vermögensrechten. -/
  | erwachsenenvertretung
  /-- Genehmigung von Rechtshandlungen sonstiger schutzberechtigter Personen. -/
  | genehmigungSchutzberechtigter
  /-- Verlassenschaftsverfahren (vorbehaltlich § 162). -/
  | verlassenschaft
  /-- Das Verfahren über das Erbrecht (§§ 161 bis 163 AußStrG): nur Rechtsanwalt (§ 162 Satz 2, den § 6 Abs 2 vorbehält; `AussStrG.Erbrechtsfeststellung.handelnKann162`). -/
  | erbrechtsverfahren
  /-- Todeserklärung oder Kraftloserklärung. -/
  | todesOderKraftloserklaerung
  /-- Grundbuchs-, Firmenbuch- und andere Registerverfahren. -/
  | register
  /-- Ein anderes Verfahren; `gegenueberstehend`: In ihm können einander Anträge mehrerer Parteien gegenüberstehen. -/
  | sonstiges (gegenueberstehend : Bool)
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1 und 2, § 162 Satz 2:** Darf nur ein Rechtsanwalt vertreten? Ein sonstiges Verfahren mit möglichen Gegenanträgen (Abs 1) und das Verfahren über das Erbrecht (§ 162); alle anderen fallen unter Abs 2 (Rechtsanwalt oder Notar).
    * @key 20003047/p6/abs1
    * @key 20003047/p6/abs2 -/
def nurRechtsanwalt : Verfahrensart6 → Bool
  | .sonstiges g => g
  | .erbrechtsverfahren => true
  | _ => false

/-- **§ 6 Abs 1 bis 3:** Müssen sich die Parteien im Rechtsmittelverfahren vertreten lassen? Im Revisionsrekurs ja, außer für die in Abs 3 Genannten; im Rekurs ordnet § 6
    keine Pflicht an (§ 4 Abs 1: selbst handeln, `selbstHandeln`); für die erste Instanz sagt § 6 nichts.
    * @key 20003047/p6/abs1
    * @key 20003047/p6/abs2
    * @key 20003047/p6/abs3/satz1 -/
def vertretungspflicht6 (i : Instanz) (befreitNachAbs3 : Bool) : Ausgang :=
  if befreitNachAbs3 then .ausgeschlossen
  else match i with
    | .revisionsrekurs => .besteht
    | _ => .nichtGeregelt

/-- Die in § 6 Abs 3 Satz 1 Genannten. -/
inductive Stelle6Abs3 where
  /-- Die Präsidenten der Oberlandesgerichte. -/
  | praesidentOlg
  /-- Die Kinder- und Jugendhilfeträger. -/
  | kinderUndJugendhilfetraeger
  /-- Staatsanwälte. -/
  | staatsanwalt
  /-- Die Finanzprokuratur. -/
  | finanzprokuratur
  deriving DecidableEq, Repr

/-- Wer als Vertreter auftritt. -/
inductive Vertreterart where
  /-- Rechtsanwalt. -/
  | rechtsanwalt
  /-- Notar. -/
  | notar
  /-- Eine der in § 6 Abs 3 genannten Stellen, als Partei oder Parteienvertreter. -/
  | stelleNachAbs3 (s : Stelle6Abs3)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1 und 2:** Ist diese Person im Rechtsmittelverfahren als Vertreter befugt? „Nur“ ein Rechtsanwalt (Abs 1) bzw. Rechtsanwalt oder Notar (Abs 2) schließt die
    anderen aus; dass der Genannte genügt, sagt der Satz nicht eigens (`nichtGeregelt`). Die Stellen des Abs 3 sind den durch einen Rechtsanwalt vertretenen Parteien
    gleichzuhalten (Abs 3 Satz 2) und werden hier wie ein Rechtsanwalt behandelt (OGH 5 Ob 86/24v Rz 8: Kinder- und Jugendhilfeträger im Revisionsrekursverfahren).
    Für die erste Instanz gilt § 4 Abs 1, außer im Verfahren über das Erbrecht: Dort kann sich die Partei auch in erster Instanz nur durch einen Rechtsanwalt vertreten lassen (§ 162 Satz 2).
    * @key 20003047/p6/abs1
    * @key 20003047/p6/abs2
    * @key 20003047/p6/abs3/satz1 -/
def vertreterBefugt6 (i : Instanz) (art : Verfahrensart6) (v : Vertreterart) : Ausgang :=
  if i = .erste && art != .erbrechtsverfahren then .nichtGeregelt
  else match v with
    | .rechtsanwalt => .nichtGeregelt
    | .notar => if nurRechtsanwalt art then .ausgeschlossen else .nichtGeregelt
    | .stelleNachAbs3 _ => .nichtGeregelt
    | .andere => .ausgeschlossen

/-- **§ 6 Abs 1 bis 3 mit § 203 Abs 1:** Die Vertretungspflicht, nur wenn die angefochtene Entscheidung nach dem 31. Dezember 2004 erging. Die Pflicht nach Abs 1
    und 2 ist seither dieselbe (`Geltung`); die Ausnahme des Abs 3 im heutigen Wortlaut erst ab 26. April 2017, nach demselben Datum.
    * @key 20003047/p6/abs1 -/
def vertretungspflichtAm (datumAngefochteneEntscheidung : Datum) (i : Instanz) (befreitNachAbs3 : Bool) : Option Ausgang :=
  Geltung.nurGeltend 6 (if befreitNachAbs3 then 3 else 1) datumAngefochteneEntscheidung (vertretungspflicht6 i befreitNachAbs3)

/-- **§ 6 Abs 3 Satz 2:** Sind die in Satz 1 Genannten den durch einen Rechtsanwalt vertretenen Parteien gleichzuhalten? Ja, wenn sie als Partei oder Parteienvertreter einschreiten.
    * @key 20003047/p6/abs3/satz2 -/
def giltAlsAnwaltlichVertreten (praesidentOlgKjhtStaatsanwaltFinanzprokuratur schreitetEin : Bool) : Ausgang :=
  if praesidentOlgKjhtStaatsanwaltFinanzprokuratur && schreitetEin then .besteht else .nichtGeregelt

/-- **§ 7 Abs 1 Satz 2 und 3:** Wem ist der Beschluss über die Bewilligung der Verfahrenshilfe zuzustellen, und wem steht ein Rekurs oder eine Rekursbeantwortung zu? -/
inductive Person7 where
  /-- Die Partei, die die Verfahrenshilfe beantragt hat. -/
  | antragstellendePartei
  /-- Der Revisor. -/
  | revisor
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1 Satz 2:** Ist ihr der Beschluss zuzustellen? „Nur“ diesen beiden.
    * @key 20003047/p7/abs1/satz2 -/
def beschlussZuzustellen7 : Person7 → Ausgang
  | .andere => .ausgeschlossen
  | _ => .besteht

/-- **§ 7 Abs 1 Satz 3:** Steht ihr ein Rekurs oder eine Rekursbeantwortung zu? „Nur diesen“.
    * @key 20003047/p7/abs1/satz3 -/
def rekursrecht7 : Person7 → Ausgang
  | .andere => .ausgeschlossen
  | _ => .besteht

/-- **§ 7 Abs 2:** Ab wann läuft die Frist neu? Nur wenn die Partei die Beigebung eines Rechtsanwalts innerhalb einer Notfrist (oder der dafür eingeräumten
    Verbesserungsfrist) beantragt hat: mit Zustellung des Bestellungsbescheides und, war ein Schriftstück fristauslösend, auch dieses an den Rechtsanwalt (also mit dem späteren
    Tag); wird der Antrag abgewiesen, mit Rechtskraft der Abweisung. `none`: noch nicht bestimmbar oder Abs 2 greift nicht (`Entscheidung` wie in `ZPO.VerfahrenshilfeFristlauf`).
    * @key 20003047/p7/abs2/satz1
    * @key 20003047/p7/abs2/satz2 -/
def fristbeginn7 (verfahrenstag : Datum) (notfristOderVerbesserungsfristDafuer antragInnerhalbDerFrist : Bool) (e : Entscheidung)
    (schriftstueckFristausloesend : Bool) (schriftstueckAnAnwalt : Option Tag) : Option Tag :=
  (Geltung.nurGeltend 7 2 verfahrenstag
    (if !(notfristOderVerbesserungsfristDafuer && antragInnerhalbDerFrist) then none
     else match e with
      | .ausstehend => none
      | .versagt rechtskraft => some rechtskraft
      | .bestellt bescheid =>
        if schriftstueckFristausloesend then schriftstueckAnAnwalt.map (max bescheid) else some bescheid)).join

/-- **§ 7 Abs 2 Satz 1 letzter Halbsatz:** Stellt das Gericht den Bestellungsbescheid zu?
    * @key 20003047/p7/abs2/satz1 -/
def bescheidDurchGericht7 (bescheidUeberBestellung : Bool) : Ausgang :=
  if bescheidUeberBestellung then .besteht else .nichtGeregelt

theorem selbstHandeln_beispiele :
    selbstHandeln .erste = .besteht ∧ selbstHandeln .rekurs = .besteht ∧ selbstHandeln .revisionsrekurs = .nichtGeregelt := by decide

theorem vertretungErsteInstanz_beispiele :
    vertretungErsteInstanz ⟨2026, 3, 1⟩ ⟨true, .ja, false⟩ = some .besteht ∧
    vertretungErsteInstanz ⟨2026, 3, 1⟩ ⟨false, .ja, false⟩ = some .ausgeschlossen ∧
    vertretungErsteInstanz ⟨2026, 3, 1⟩ ⟨true, .ja, true⟩ = some .ausgeschlossen ∧
    vertretungErsteInstanz ⟨2026, 3, 1⟩ ⟨true, .offen, false⟩ = some .offen ∧
    vertretungErsteInstanz ⟨2018, 6, 30⟩ ⟨true, .ja, false⟩ = none := by decide

theorem auftrag_ausstrg_beispiele :
    auftragBevollmaechtigten .ja .ja .nein = .besteht ∧ auftragBevollmaechtigten .ja .ja .ja = .nichtGeregelt ∧
    auftragBevollmaechtigten .ja .nein .nein = .nichtGeregelt ∧ auftragBevollmaechtigten .nein .ja .nein = .nichtGeregelt ∧
    auftragBevollmaechtigten .offen .ja .nein = .offen := by decide

theorem vertreterBestellen_grenzen :
    vertreterBestellen true 100 100 none = .ausgeschlossen ∧ vertreterBestellen true 100 101 none = .besteht ∧
    vertreterBestellen true 100 200 (some 100) = .ausgeschlossen ∧ vertreterBestellen true 100 200 (some 101) = .besteht ∧
    vertreterBestellen false 100 200 none = .nichtGeregelt := by decide

theorem gebaerdendolmetscher_beispiele :
    gebaerdendolmetscher ⟨.ja, .nein, .nein⟩ true = .besteht ∧ gebaerdendolmetscher ⟨.nein, .nein, .nein⟩ true ≠ .besteht := by decide

theorem mangel_ausstrg_beispiele :
    mangelWahrzunehmen .ja = .besteht ∧ mangelWahrzunehmen .nein = .nichtGeregelt ∧
    selbstaendigAnfechtbar5 .maengelbehebung = .ausgeschlossen ∧ selbstaendigAnfechtbar5 .bestellungVertreter = .besteht := by decide

theorem kurator_ausstrg_beispiele :
    kuratorBestellen ⟨2026, 3, 1⟩ beispielLage5 = some .nichtGeregelt ∧
    kuratorBestellen ⟨2026, 3, 1⟩ { beispielLage5 with vertretungUntersagt := true } = some .besteht ∧
    kuratorBestellen ⟨2026, 3, 1⟩ { beispielLage5 with nurOeffentlicheBekanntmachung := true, verfahrenshandlungNoetig := .ja } = some .besteht ∧
    kuratorBestellen ⟨2026, 3, 1⟩ { beispielLage5 with nurOeffentlicheBekanntmachung := true } = some .nichtGeregelt ∧
    kuratorBestellen ⟨2026, 3, 1⟩ { beispielLage5 with verfahrenshandlungNoetig := .ja } = some .nichtGeregelt ∧
    kuratorBestellen ⟨2026, 3, 1⟩ { beispielLage5 with vertretungUntersagt := true, verfahrenAnhaengig := false } = some .nichtGeregelt ∧
    kuratorBestellen ⟨2018, 7, 31⟩ beispielLage5 = none := by decide

theorem sorgen_beispiele :
    fuerVertreterSorgen ⟨2026, 3, 1⟩ beispielLage5 = some .nichtGeregelt ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with ungeboren := true } = some .besteht ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with unbekannt := true, beeintraechtigungOhneVertreter := .ja } = some .besteht ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with unbekannt := true } = some .nichtGeregelt ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with beeintraechtigungOhneVertreter := .ja } = some .nichtGeregelt ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with anzeichen271 := .ja } = some .besteht ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with andererGrund := .offen } = some .offen ∧
    fuerVertreterSorgen ⟨2026, 3, 1⟩ { beispielLage5 with ungeboren := true, verfahrenAnhaengig := false } = some .nichtGeregelt := by decide

theorem besonderesVerfahren_beispiele :
    besonderesVerfahren true false = .besteht ∧ besonderesVerfahren true true = .ausgeschlossen ∧ besonderesVerfahren false false = .nichtGeregelt := by decide

/-- Die Unterbrechung des Verfahrens ist für die Notfristen unerheblich. -/
theorem notfristen_unabhaengig_vom_stillstand (h : Bool) : notfristenUnterbrochen h true = notfristenUnterbrochen h false := rfl

theorem notfristen_beispiele :
    notfristenUnterbrochen true false = .besteht ∧ notfristenUnterbrochen false true = .nichtGeregelt := by decide

theorem neuerFristbeginn_grenzen :
    neuerFristbeginn (some 100) false none = some (.am 100) ∧ neuerFristbeginn (some 100) true (some 100) = some (.am 100) ∧
    neuerFristbeginn (some 100) true (some 120) = some (.am 120) ∧ neuerFristbeginn (some 100) true (some 99) = some (.offen 99 100) ∧
    neuerFristbeginn (some 100) true none = none ∧ neuerFristbeginn none true (some 120) = none ∧ neuerFristbeginn none false none = none := by decide

theorem nurRechtsanwalt_beispiele :
    nurRechtsanwalt (.sonstiges true) = true ∧ nurRechtsanwalt (.sonstiges false) = false ∧ nurRechtsanwalt .annahme = false ∧
    nurRechtsanwalt .erwachsenenvertretung = false ∧ nurRechtsanwalt .genehmigungSchutzberechtigter = false ∧ nurRechtsanwalt .verlassenschaft = false ∧
    nurRechtsanwalt .todesOderKraftloserklaerung = false ∧ nurRechtsanwalt .register = false ∧ nurRechtsanwalt .erbrechtsverfahren = true := by decide

theorem vertretungspflicht6_beispiele :
    vertretungspflicht6 .revisionsrekurs false = .besteht ∧ vertretungspflicht6 .revisionsrekurs true = .ausgeschlossen ∧
    vertretungspflicht6 .rekurs false = .nichtGeregelt ∧ vertretungspflicht6 .erste false = .nichtGeregelt := by decide

theorem vertreterBefugt6_beispiele :
    vertreterBefugt6 .rekurs (.sonstiges true) .notar = .ausgeschlossen ∧ vertreterBefugt6 .rekurs .annahme .notar = .nichtGeregelt ∧
    vertreterBefugt6 .revisionsrekurs .register .andere = .ausgeschlossen ∧ vertreterBefugt6 .rekurs (.sonstiges true) .rechtsanwalt = .nichtGeregelt ∧
    vertreterBefugt6 .erste (.sonstiges true) .andere = .nichtGeregelt ∧
    vertreterBefugt6 .rekurs .erbrechtsverfahren .notar = .ausgeschlossen ∧ vertreterBefugt6 .erste .erbrechtsverfahren .notar = .ausgeschlossen ∧
    vertreterBefugt6 .erste .verlassenschaft .notar = .nichtGeregelt ∧ vertreterBefugt6 .revisionsrekurs .erbrechtsverfahren .rechtsanwalt = .nichtGeregelt := by decide

/-- Die Stellen des § 6 Abs 3 sind im Rechtsmittelverfahren nicht ausgeschlossen, auch nicht in Verfahren, in denen sonst nur ein Rechtsanwalt befugt ist. -/
theorem stelleNachAbs3_nicht_ausgeschlossen (i : Instanz) (art : Verfahrensart6) (s : Stelle6Abs3) :
    vertreterBefugt6 i art (.stelleNachAbs3 s) = .nichtGeregelt := by
  unfold vertreterBefugt6
  split <;> rfl

/-- Seit 2005; vor 2005 erging die angefochtene Entscheidung nach altem Vertretungsrecht (§ 203 Abs 1); die Ausnahme des Abs 3 seit 26. April 2017. -/
theorem vertretungspflichtAm_beispiele :
    vertretungspflichtAm ⟨2005, 1, 1⟩ .revisionsrekurs false = some .besteht ∧ vertretungspflichtAm ⟨2004, 12, 31⟩ .revisionsrekurs false = none ∧
    vertretungspflichtAm ⟨2017, 4, 26⟩ .revisionsrekurs true = some .ausgeschlossen ∧ vertretungspflichtAm ⟨2017, 4, 25⟩ .revisionsrekurs true = none ∧
    vertretungspflichtAm ⟨2017, 4, 25⟩ .revisionsrekurs false = some .besteht := by decide

theorem gilt_als_vertreten_beispiele :
    giltAlsAnwaltlichVertreten true true = .besteht ∧ giltAlsAnwaltlichVertreten true false = .nichtGeregelt ∧
    giltAlsAnwaltlichVertreten false true = .nichtGeregelt := by decide

theorem verfahrenshilfe_beschluss :
    beschlussZuzustellen7 .antragstellendePartei = .besteht ∧ beschlussZuzustellen7 .revisor = .besteht ∧ beschlussZuzustellen7 .andere = .ausgeschlossen ∧
    rekursrecht7 .antragstellendePartei = .besteht ∧ rekursrecht7 .revisor = .besteht ∧ rekursrecht7 .andere = .ausgeschlossen ∧
    bescheidDurchGericht7 true = .besteht ∧ bescheidDurchGericht7 false = .nichtGeregelt := by decide

theorem fristbeginn7_beispiele :
    fristbeginn7 ⟨2026, 3, 1⟩ true true (.bestellt 100) false none = some 100 ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true true (.bestellt 100) true (some 110) = some 110 ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true true (.bestellt 100) true (some 90) = some 100 ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true true (.bestellt 100) true none = none ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true true (.versagt 130) true none = some 130 ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true true .ausstehend false none = none ∧
    fristbeginn7 ⟨2026, 3, 1⟩ false true (.bestellt 100) false none = none ∧
    fristbeginn7 ⟨2026, 3, 1⟩ true false (.bestellt 100) false none = none ∧
    fristbeginn7 ⟨2004, 12, 31⟩ true true (.bestellt 100) false none = none := by decide

/-- Die Grenzen je Absatz: § 4 Abs 1 ab 1. Juli 2018, § 5 Abs 2 ab 1. August 2018, § 7 Abs 2 seit 2005. -/
theorem fassung4_5_7_grenzen :
    vertretungErsteInstanz ⟨2018, 7, 1⟩ ⟨true, .ja, false⟩ = some .besteht ∧
    fuerVertreterSorgen ⟨2018, 7, 31⟩ beispielLage5 = none ∧ fuerVertreterSorgen ⟨2018, 8, 1⟩ beispielLage5 = some .nichtGeregelt ∧
    fristbeginn7 ⟨2005, 1, 1⟩ true true (.bestellt 100) false none = some 100 := by decide

end AustrianLawLean.AussStrG.Vertretung
