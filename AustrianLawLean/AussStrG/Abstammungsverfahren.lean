import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Verfahrensfuehrung
import AustrianLawLean.AussStrG.Verhandlung
import AustrianLawLean.AussStrG.Kostenersatz
import AustrianLawLean.AussStrG.Abaenderungsantrag
import AustrianLawLean.AussStrG.Rekurs

/-!
# Verfahren über die Abstammung (§§ 81 bis 85 AußStrG)

Niederschrift über die Anerkennung, Parteien, mündliche Verhandlung, Zurücknahmefiktion, Verbot von Vergleich und Anerkenntnis, Kosten, Frist von 30 Jahren,
mehrere Anträge, Mitwirkung an der Befundaufnahme. **Ab wann:** seit 1. Jänner 2005 (§ 199), soweit nicht anders: § 82 Abs 2 im heutigen Wortlaut seit 1. Juli 2018
(§ 207m Abs 1), § 82 Abs 3 seit 14. Jänner 2006 (§ 207a), § 83 Abs 5 Satz 1 seit 1. April 2009 (§ 207c). Die Abstammung selbst (wer Vater oder Mutter ist) rechnen die
Module `ABGB.VaterschaftAnerkenntnis`, `ABGB.VaterschaftFeststellung` und `ABGB.AbstammungNichtabstammung`; hier geht es um das Verfahren.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 81 (`NOR40214096`), § 82 (`NOR40192607`), § 83 (`NOR40105097`),
§ 84 (`NOR40046712`), § 85 (`NOR40046713`). Vorfassungen, Absatz für Absatz verglichen: § 81 (`NOR40046709`, nur die Überschrift des Hauptstücks geändert), § 82 (`NOR40046710`
ohne Abs 3, `NOR40072365` mit ‚einsichts- und urteilsfähig‘), § 83 (`NOR40046711`, § 74 Abs 4 statt Abs 5).

Zitate:
* **§ 81 AußStrG:**
  * § 81 Abs 1: „Über die Anerkennung der Vaterschaft und über damit zusammenhängende Erklärungen hat das Gericht eine Niederschrift aufzunehmen.“
  * § 81 Abs 2 Satz 1: „Die Niederschrift über die Anerkennung hat zu enthalten“
  * § 81 Abs 2 Z 1: „die ausdrückliche Anerkennung der Vaterschaft,“
  * § 81 Abs 2 Z 2: „Vor- und Familiennamen, Tag und Ort der Geburt, Staatsangehörigkeit, Beruf, Anschrift und Zugehörigkeit zu einer gesetzlich anerkannten Kirche oder Religionsgesellschaft des Anerkennenden sowie tunlichst einen Hinweis auf die Eintragung in dessen Geburtenbuch und“
  * § 81 Abs 2 Z 3: „– soweit bekannt – Vor- und Familiennamen, Tag und Ort der Geburt, Staatsangehörigkeit, Beruf und Anschrift des Kindes und der Mutter sowie tunlichst einen Hinweis auf die Eintragung in deren Geburtenbuch.“
  * § 81 Abs 3: „Das Gericht hat Ausfertigungen der von ihm beurkundeten Erklärungen oder der ihm zur Weiterleitung übergebenen beglaubigten Erklärungen der zuständigen Personenstandsbehörde zu übermitteln.“
  * § 81 Abs 4: „Die vorstehenden Regelungen gelten für die Anerkennung der Mutterschaft entsprechend, soweit diese nach ausländischem Recht in Betracht kommt.“
* **§ 82 AußStrG:**
  * § 82 Abs 1: „Verfahren über die Abstammung werden, sofern nichts anderes angeordnet ist, nur auf Antrag eingeleitet.“
  * § 82 Abs 2: „In Verfahren über die Abstammung sind jedenfalls das Kind, die Person, deren Elternschaft durch das Verfahren begründet, beseitigt oder wieder begründet werden kann, und der andere Elternteil des Kindes, sofern er entscheidungsfähig sowie am Leben ist, Parteien.“
  * § 82 Abs 3: „In Verfahren über die Abstammung minderjähriger Kinder bleiben bei Entscheidungen über die Verfahrenshilfe die Unterhaltsansprüche des minderjährigen Kindes außer Betracht.“
* **§ 83 AußStrG:**
  * § 83 Abs 1: „In Abstammungsverfahren ist mündlich zu verhandeln.“
  * § 83 Abs 2 Satz 1: „Ein Antrag ist von Amts wegen als ohne Verzicht auf den Anspruch zurückgenommen zu erklären, soweit das Begehren auf andere Weise als durch Entscheidung des Gerichtes, insbesondere durch Anerkennung der Abstammung, erfüllt wurde und sich der Antragsteller nach Belehrung nicht dagegen ausspricht.“
  * § 83 Abs 2 Satz 2: „Betrifft das Verfahren die Feststellung einer Nichtabstammung, so hat das Gericht den Antrag auf Verlangen des Antragsgegners als ohne Verzicht auf den Anspruch zurückgenommen zu erklären, wenn der Antragsteller zur mündlichen Verhandlung nicht erscheint.“
  * § 83 Abs 2 Satz 3: „Auf diese Rechtsfolge ist der Antragsteller in der Ladung hinzuweisen.“
  * § 83 Abs 3 Satz 1: „Vergleiche oder Entscheidungen auf Grund eines Anerkenntnisses sind unzulässig.“
  * § 83 Abs 3 Satz 2: „§ 17 ist nur so weit anzuwenden, als es im Interesse der Feststellung der Abstammung eines minderjährigen Kindes liegt.“
  * § 83 Abs 4: „In Verfahren über die Abstammung minderjähriger Kinder sind Kosten nicht zu ersetzen.“
  * § 83 Abs 5 Satz 1: „Im Abstammungsverfahren beträgt die Frist nach § 74 Abs. 5 30 Jahre.“
  * § 83 Abs 5 Satz 2: „Entscheidungen in der Sache sind immer zu begründen.“
  * § 83 Abs 5 Satz 3: „Wird durch die Entscheidung die Abstammung festgestellt, so hat sie tunlichst die Angaben des § 81 Abs. 2 Z 2 und 3 zu enthalten.“
* **§ 84 AußStrG:**
  * § 84 Abs 1: „Verfahren, die die Abstammung desselben Kindes betreffen, sind tunlichst zu verbinden und durch eine einzige Entscheidung zu erledigen.“
  * § 84 Abs 2 Satz 1: „Setzt die Feststellung einer Abstammung nach dem anzuwendenden materiellen Recht die Feststellung der Nichtabstammung von einer anderen Person voraus, so“
  * § 84 Abs 2 Z 1: „ist eine Verbindung nach Abs. 1 nur zulässig, wenn der Antrag auf Feststellung der Abstammung vor der Entscheidung erster Instanz über die Feststellung der Nichtabstammung gestellt worden ist;“
  * § 84 Abs 2 Z 2: „hat das Gericht die Partei, welche die Feststellung der Abstammung begehrt, ohne dass ein Antrag auf Feststellung der Nichtabstammung gestellt wurde, über die Rechtslage zu belehren und das Verfahren erforderlichenfalls auf längstens zwei Jahre zu unterbrechen;“
  * § 84 Abs 2 Z 3: „wird der Beschluss, mit dem die Feststellung ausgesprochen wird, nicht vor der Rechtskraft des Beschlusses, mit dem die Nichtabstammung ausgesprochen wird, wirksam.“
  * § 84 Abs 3 Satz 1: „Werden mehrere Personen auf Feststellung der Abstammung zum selben Kind in Anspruch genommen und kann nach dem anzuwendenden materiellen Recht nur die Abstammung von einer von ihnen festgestellt werden, so hat das Gericht den Beschluss über die Feststellung der Abstammung von einer Person mit der Abweisung der Anträge auf Feststellung der Abstammung von den anderen Personen zu verbinden.“
  * § 84 Abs 3 Satz 2: „Der Beschluss über die Abweisung der Anträge kann nur gemeinsam mit dem Beschluss über die Feststellung mit Rechtsmitteln und Abänderungsanträgen bekämpft und rechtskräftig werden.“
* **§ 85 AußStrG:**
  * § 85 Abs 1: „Soweit es zur Feststellung der Abstammung erforderlich ist, haben die Parteien und alle Personen, die nach den Ergebnissen des Verfahrens zur Aufklärung des Sachverhalts beitragen können, bei der Befundaufnahme durch einen vom Gericht bestellten Sachverständigen, insbesondere an der notwendigen Gewinnung von Gewebeproben, Körperflüssigkeiten und Blutproben, mitzuwirken.“
  * § 85 Abs 2 Satz 1: „Die Pflicht zur Mitwirkung besteht nicht, soweit diese mit einer ernsten oder dauernden Gefahr für Leben oder Gesundheit verbunden wäre.“
  * § 85 Abs 2 Satz 2: „Vor einer Befundaufnahme hat das Gericht die zur Mitwirkung aufgeforderten Personen über die Weigerungsgründe zu belehren und zur Äußerung aufzufordern.“
  * § 85 Abs 2 Satz 3: „Über die Weigerung ist mit besonderem, selbständig anfechtbaren Beschluss zu entscheiden.“
  * § 85 Abs 2 Satz 4: „Im Fall einer rechtmäßigen Weigerung hat das Gericht eine nicht mit der angeführten Gefahr verbundene Methode der Abstammungsuntersuchung anzuordnen.“
  * § 85 Abs 3 Satz 1: „Zur Gewinnung von Gewebeproben mit Methoden, bei denen die körperliche Integrität nicht verletzt wird, hat das Gericht erforderlichenfalls die zwangsweise Vorführung und die Anwendung angemessenen unmittelbaren Zwanges anzuordnen.“
  * § 85 Abs 3 Satz 2: „Dabei sind die Organe der öffentlichen Sicherheit zur Hilfeleistung verpflichtet.“
  * § 85 Abs 3 Satz 3: „Die Kosten der Vorführung und des Zwanges sind von der mitwirkungspflichtigen Person zu ersetzen.“
  * § 85 Abs 4: „Soweit die erforderlichen Beweise nicht nach den vorstehenden Absätzen erbracht werden können und besondere gesetzliche Bestimmungen nicht entgegenstehen, kann das Gericht von jedermann die Herausgabe notwendiger Gewebeproben, Körperflüssigkeiten und Blutproben der in Abs. 1 genannten Personen, auch wenn diese bereits verstorben sind, verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte) je Paragraf bis 50 Treffer, mit Text: § 81: 0, § 82: 8, § 83: 1, § 84: 1, § 85: 2 Treffer; VfGH
(Rechtssätze je Paragraf, dazu drei Volltextsuchen): keine Aufhebung der §§ 81 bis 85 gefunden. Entscheidungstexte: Stichproben zu § 83 Abs 2 und 5 und § 85 Abs 3.
* § 82, OGH **RS0122958** (`ECLI:AT:OGH0002:2007:RS0122958`, 3Ob229/07h; 3Ob12/25y; 2025-05-28): »Die in §82 AußStrG angeführten Abstammungsverfahren schließen Begründung und Beseitigung der Mutterschaft zweifelsfrei ein.« Einordnung: im Modell berücksichtigt: Mutterschaft ist mitumfasst (`Abstammungsverfahren.parteistellung82`).
* § 82, OGH **RS0129793** (`ECLI:AT:OGH0002:2014:RS0129793`, 2Ob114/14z; 2014-10-02): »Eine potentielle gesetzliche Erbin hat im Abstammungsverfahren, in dem der Antragsteller seine Abstammung vom Verstorbenen gegenüber dem ruhenden Nachlass geltend macht, keine Parteistellung.« Einordnung: im Modell berücksichtigt als Sonderrolle in `parteistellung82` (nur für die Feststellung der Abstammung vom Verstorbenen gegenüber dem ruhenden Nachlass).
* § 82, OGH **RS0120482** (`ECLI:AT:OGH0002:2005:RS0120482`, 1Ob236/05w; 2005-12-20): »Wird im Abstammungsverfahren das Kind, das bei der ein Vaterschaftsanerkenntnis nach § 163e Abs 4 ABGB betreffenden Zustimmung gemäß § 163e Abs 4 ABGB durch den Jugendwohlfahrtsträger gesetzlich vertreten wird, nicht beigezogen, begründet dies Nichtigkeit gemäß § 66 Abs 1 Z 1 in Verbindung mit § 58 Abs 1 Z 2 AußStrG.« Einordnung: nicht modelliert: Nichtigkeit nach §§ 58, 66 bei nicht beigezogenem Kind (Rechtsmittelrecht, § 57 in `AussStrG.RekursAufhebung`).
* § 82, OGH **RS0128138** (`ECLI:AT:OGH0002:2012:RS0128138`, 9Ob30/12w; 2012-08-22): »Das Verfahren über die Erklärung der Rechtsunwirksamkeit eines Vaterschaftsanerkenntnisses nach § 164 ABGB ist grundsätzlich ein außerstreitiges Verfahren. Ob der Antragsteller einen tauglichen Grund für die von ihm begehrte Rechtsunwirksamkeitserklärung iSd § 164 Abs 1 Z 3 ABGB geltend macht, spielt für die Rechtswegzulässigkeit keine Rolle.« Einordnung: nicht modelliert: Rechtswegzulässigkeit des Verfahrens nach § 164 ABGB; die Fassung des § 164 ABGB wurde nicht geprüft.
* § 82, OGH **RS0122957** (`ECLI:AT:OGH0002:2007:RS0122957`, 3Ob229/07h; 2007-12-19): »Begehrt eine Frau die Feststellung der Mutterschaft zu einem Kind mit der Behauptung, sie habe in einer ausländischen Urkunde über die Geburt dieses Kindes sowohl für sich selbst als Mutter als auch für den (angeblich ehelichen) Vater einen Phantasienamen angegeben, so ist für dieses Begehren der außerstreitige Rechtsweg zulässig.« Einordnung: nicht modelliert: Rechtsweg bei Mutterschaftsfeststellung.
* § 82, OGH **RS0007722** (`ECLI:AT:OGH0002:1980:RS0007722`, 1Ob751/80 (1Ob754/80); 6Ob680/81; 1981-09-16): »Wird von einem geschiedenen Ehegatten die Herausgabe der von der Aufteilung ausgenommenen Sachen begehrt, ist der Anspruch im streitigen Verfahren geltend zu machen; es kommt auch eine Überweisung in das außerstreitige Verfahren nach § 235 Abs 1 AußStrG nicht in Betracht, weil es sich nicht um eheliches Gebrauchsvermögen oder eheliche Ersparnisse handelt, die allein im Sinn dieser Gesetzesvorschrift der Aufteilung unterliegen.« Einordnung: nicht einschlägig: Aufteilung, altes AußStrG.
* § 83 Abs 4, LG Salzburg **RSA0000034** (`ECLI:AT:LG00569:2005:RSA0000034`, 21R352/05v; 2005-08-31): »§ 83 Abs 4 AußStrG schließt nur einen Kostenersatz der Parteien untereinander aus, nicht jedoch eine Verpflichtung der Parteien gegenüber dem Bund hinsichtlich Verfahrenskosten im engeren Sinne (Sachverständigengebühren); insoweit greift die subsidiäre Regelung des § 2 Abs 1, 3. Satz GEG ein.« Einordnung: gelesen: Entscheidung eines Gerichts zweiter Instanz; als Eingabe in `kostenersatz83` nicht berücksichtigt, die Funktion regelt nur den Ersatz unter den Parteien.
* § 84, OGH **RS0129741** (`ECLI:AT:OGH0002:2014:RS0129741`, 6Ob163/14k; 2014-10-09): »Sowohl aus § 86a Abs 1 ZPO als auch aus § 10 Abs 4 bis 6 AußStrG ergibt sich der Wille des Gesetzgebers, die Behandlung beleidigender bzw verworrener, unklarer und sinn- oder zweckloser Schriftsätze den Verbesserungsvorschriften von ZPO bzw AußStrG zu unterstellen. Demnach ist zwar nicht die Anordnung einer Verbesserung, wohl aber die Zurückweisung eines nicht verbesserten Schriftsatzes anfechtbar (§§ 84, 85 ZPO), es sei denn die Anfechtung des Zurückweisungsbeschlusses wäre nach allgemeinen Grundsätzen unzulässig. Dies ist vor allem bei vorbereitenden Schriftsätzen im Hinblick auf § 257 Abs 4 ZPO der Fall.« Einordnung: nicht einschlägig: betrifft § 10 AußStrG und § 86a ZPO.
* § 85, OGH **RS0131465** (`ECLI:AT:OGH0002:2017:RS0131465`, 9Ob3/17g; 2Ob97/25s; 2025-09-18): »Die Mitwirkung der Parteien und aller Personen, die nach den Ergebnissen des Verfahrens zur Aufklärung des Sachverhalts beitragen können, ist erforderlich, wenn dies zur Klärung des Sachverhalts offenbar notwendig ist.« Einordnung: im Modell als Wertung ‚erforderlich‘ in `mitwirkungspflicht85`; ob etwas offenbar notwendig ist, entscheidet das Gericht.
* § 85 Abs 4, OGH **RS0127570** (`ECLI:AT:OGH0002:2012:RS0127570`, 3Ob2/12h; 2012-01-18): »Genetische Informationen, die durch erkennungsdienstliche Maßnahmen ermittelt wurden, dürfen aufgrund der dem § 85 AußStrG zugunde liegenden grundrechtlichen Abwägung nicht zur Verwertung in einem Abstammungsverfahren ausgefolgt werden.« Einordnung: im Modell berücksichtigt in `herausgabe85`: erkennungsdienstlich gewonnene genetische Informationen werden nicht herausgegeben.

OGH 9 Ob 40/24h (17. Juli 2025, Volltext) zu § 85 Abs 2 und 3: die Weigerung sei nur bei sachlich ausreichender Begründung gerechtfertigt, und das Gesetz nenne die ernste
oder dauernde Gefahr; im Modell ist die Gefahr die einzige Weigerungsgründe-Eingabe. Eine Entscheidung zu einer gesetzlichen Vermutung oder einer Beweisvereitelung
bei verweigerter Mitwirkung wurde nicht gefunden (Rechtssatzsuche und zwei Volltextsuchen, 0 Treffer zur Vereitelung); § 85 ordnet keine Vermutung an.
OGH 2 Ob 238/13h (27. November 2014, Volltext) wendet §§ 91a ff analog auf ausländische Entscheidungen über die Vaterschaft an (RS0129863, siehe `AussStrG.AuslandsAnerkennung`).

## Spannungen

**Wortlautfragen.**
* § 83 Abs 2 Satz 3 verlangt den Hinweis in der Ladung, nennt aber keine Folge seines Fehlens. Lesart des Modells: Ohne Hinweis tritt die Zurücknahmefiktion nicht ein
  (wie bei § 17 Satz 2, der den Hinweis zur Voraussetzung macht).
* § 85 Abs 3 sieht Vorführung und unmittelbaren Zwang nur für Gewebeproben mit nicht verletzenden Methoden vor. Lesart: Für verletzende Methoden und für andere Proben
  (Körperflüssigkeiten, Blutproben) gibt es nach Abs 3 keinen unmittelbaren Zwang; andere Mittel (Beugestrafen nach § 79) entscheidet dieser Absatz nicht.
* § 17 ist ‚nur so weit‘ anzuwenden, als es im Interesse der Feststellung der Abstammung eines minderjährigen Kindes liegt. In Verfahren über Volljährige folgt daraus:
  § 17 ist nicht anzuwenden.

## Befunde

* **Abstammungsverfahren: kein Vergleich und kein Anerkenntnisbeschluss, immer mündlich (`ausstr_abstammung_erledigung`).**
* **Die Abänderungsfrist ist dreißig statt zehn Jahre (`ausstr_abstammung_dreissig_jahre`).**
* **Bei Minderjährigen ersetzt niemand die Kosten (`ausstr_abstammung_kosten`).**

## Annahmen

* Ob die Befundaufnahme erforderlich, eine Gefahr ernst oder dauernd und eine Verbindung tunlich ist, sind Wertungen.
* Ob das anzuwendende materielle Recht die vorherige Feststellung der Nichtabstammung verlangt (§ 84 Abs 2) und ob nur eine Abstammung festgestellt werden kann (§ 84 Abs 3), sind Wertungen (Eingaben).

## Nicht modelliert

* Die Verständigung der Personenstandsbehörde im Einzelnen (§ 81 Abs 3 nur ob), die Organisation der Sicherheitsorgane (§ 85 Abs 3 Satz 2).
* Die Belehrung und das Ausmaß der Unterbrechung im Einzelnen (§ 84 Abs 2 Z 2 nur die Höchstdauer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 85 AußStrG, OGH RS0122958, RS0129793, RS0131465, RS0127570 (Abstammungsverfahren: Parteien, Zurücknahmefiktion, Kosten, Frist, Mitwirkung) | `ausstr_abstammung_zuruecknahme`, `ausstr_abstammung_dreissig_jahre`, `ausstr_mitwirkung_gefahr`

namespace AustrianLawLean.AussStrG.Abstammungsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurGeltend nurAb inkrafttreten)

/-- Die Angaben über den Anerkennenden (§ 81 Abs 2 Z 2). -/
structure Anerkennender81 where
  namen : Bool
  geburtTagUndOrt : Bool
  staatsangehoerigkeit : Bool
  beruf : Bool
  anschrift : Bool
  kirche : Bool

/-- Eine Angabe über Kind oder Mutter: nur ‚soweit bekannt‘ (§ 81 Abs 2 Z 3). -/
structure Angabe81 where
  bekannt : Bool
  enthalten : Bool

/-- Die Niederschrift über die Anerkennung (§ 81 Abs 2). Die ‚tunlichst‘ aufzunehmenden Hinweise auf das Geburtenbuch sind keine Voraussetzung. -/
structure Niederschrift81 where
  ausdruecklicheAnerkennung : Bool
  anerkennender : Anerkennender81
  kindUndMutter : List Angabe81

/-- **§ 81 Abs 2:** Enthält die Niederschrift die zwingenden Angaben? Die Angaben des Anerkennenden alle, die des Kindes und der Mutter nur, soweit bekannt.
    * @key 20003047/p81/abs2 -/
def niederschriftVollstaendig81 (n : Niederschrift81) : Bool :=
  n.ausdruecklicheAnerkennung && n.anerkennender.namen && n.anerkennender.geburtTagUndOrt && n.anerkennender.staatsangehoerigkeit && n.anerkennender.beruf &&
    n.anerkennender.anschrift && n.anerkennender.kirche && n.kindUndMutter.all (fun a => !a.bekannt || a.enthalten)

/-- Wovon die Erklärung handelt (§ 81 Abs 1 und 4). -/
inductive Erklaerung81 where
  /-- Anerkennung der Vaterschaft. -/
  | vaterschaft
  /-- Mit ihr zusammenhängende Erklärung. -/
  | zusammenhaengend
  /-- Anerkennung der Mutterschaft. -/
  | mutterschaft (nachAuslaendischemRechtInBetracht : Wertung)
  deriving DecidableEq, Repr

/-- **§ 81 Abs 1 und 4:** Ist eine Niederschrift aufzunehmen? Für die Vaterschaft und damit zusammenhängende Erklärungen ja; für die Mutterschaft entsprechend, soweit das ausländische Recht sie kennt.
    * @key 20003047/p81/abs1
    * @key 20003047/p81/abs4 -/
def niederschriftPflicht81 : Erklaerung81 → Ausgang
  | .vaterschaft | .zusammenhaengend => .besteht
  | .mutterschaft w => match w with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-- **§ 81 Abs 3:** Sind Ausfertigungen der Personenstandsbehörde zu übermitteln? Von beurkundeten und zur Weiterleitung übergebenen beglaubigten Erklärungen; sonst sagt Abs 3 nichts.
    * @key 20003047/p81/abs3 -/
def uebermittlung81 (vomGerichtBeurkundet beglaubigtZurWeiterleitungUebergeben : Bool) : Ausgang :=
  if vomGerichtBeurkundet || beglaubigtZurWeiterleitungUebergeben then .besteht else .nichtGeregelt

/-- **§ 82 Abs 1:** Ist das Verfahren nur auf Antrag einzuleiten? Ja, sofern nichts anderes angeordnet ist.
    * @key 20003047/p82/abs1 -/
def nurAufAntrag82 (andersAngeordnet : Bool) : Ausgang := if andersAngeordnet then .nichtGeregelt else .besteht

/-- Wer am Abstammungsverfahren beteiligt sein will (§ 82 Abs 2). -/
inductive Beteiligter82 where
  /-- Das Kind. -/
  | kind
  /-- Die Person, deren Elternschaft begründet, beseitigt oder wieder begründet werden kann. -/
  | betroffenerElternteil
  /-- Der andere Elternteil. -/
  | andererElternteil (entscheidungsfaehig : Wertung) (amLeben : Bool)
  /-- Eine potentielle gesetzliche Erbin, wenn die Abstammung vom Verstorbenen gegenüber dem ruhenden Nachlass geltend gemacht wird (RS0129793). -/
  | potentielleErbinGegenNachlass
  /-- Sonst jemand. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 82 Abs 2:** Ist die Person ‚jedenfalls‘ Partei? Kind und betroffener Elternteil immer, der andere Elternteil, wenn entscheidungsfähig und am Leben. Die übrigen Fälle: nicht durch Abs 2
    entschieden (§ 2, `AussStrG.Parteien.parteistellung`), außer dem Fall von RS0129793. Vor dem 1. Juli 2018 ohne Ergebnis.
    * @key 20003047/p82/abs2 -/
def parteistellung82 (verfahrenstag : Datum) (p : Beteiligter82) : Option Ausgang :=
  nurGeltend 82 2 verfahrenstag
    (match p with
     | .kind | .betroffenerElternteil => .besteht
     | .andererElternteil e l =>
       match Wertung.und e (Wertung.ofBool l) with
       | .ja => .besteht
       | .nein => .nichtGeregelt
       | .offen => .offen
     | .potentielleErbinGegenNachlass => .ausgeschlossen
     | .andere => .nichtGeregelt)

/-- **§ 82 Abs 3:** Bleiben die Unterhaltsansprüche des Kindes bei der Verfahrenshilfe außer Betracht? Bei Verfahren über die Abstammung minderjähriger Kinder; seit 14. Jänner 2006 (§ 207a, auch anhängige Verfahren).
    * @key 20003047/p82/abs3
    * @key 20003047/p207a/t1/satz1
    * @key 20003047/p207a/t1/satz2 -/
def unterhaltAusserBetracht82 (verfahrenstag : Datum) (minderjaehrig : Bool) : Option Ausgang :=
  nurGeltend 82 3 verfahrenstag (if minderjaehrig then .besteht else .nichtGeregelt)

/-- **§ 83 Abs 1:** Mündlich ist zu verhandeln: die Tagsatzung ist zwingend (`Verhandlung.tagsatzung`), unabhängig von der Zweckmäßigkeit.
    * @key 20003047/p83/abs1 -/
def verhandlung83 (zweckmaessig : Wertung) : AustrianLawLean.AussStrG.Verhandlung.Tagsatzungspflicht :=
  AustrianLawLean.AussStrG.Verhandlung.tagsatzung true zweckmaessig

/-- Wie sich das Begehren erledigt (§ 83 Abs 2 Satz 1). -/
structure Erfuellung83 where
  /-- Der Umfang des Begehrens. -/
  begehrt : Nat
  /-- Davon anders als durch gerichtliche Entscheidung erfüllt (etwa durch Anerkennung). -/
  andersErfuellt : Nat
  /-- Der Antragsteller wurde belehrt. -/
  belehrt : Bool
  /-- Der Antragsteller spricht sich nach der Belehrung dagegen aus. -/
  widerspricht : Bool

/-- **§ 83 Abs 2 Satz 1:** Welcher Teil des Antrags ist von Amts wegen (ohne Verzicht) als zurückgenommen zu erklären? ‚soweit‘ anders erfüllt, nach Belehrung und ohne Widerspruch; ohne Belehrung tritt die Folge nicht ein.
    * @key 20003047/p83/abs2/satz1 -/
def zurueckgenommen83 (e : Erfuellung83) : Nat :=
  if e.belehrt && !e.widerspricht then min e.begehrt e.andersErfuellt else 0

/-- **§ 83 Abs 2 Satz 2 und 3:** Ist der Antrag auf Verlangen des Antragsgegners als zurückgenommen zu erklären? Nur im Verfahren auf Feststellung einer Nichtabstammung, bei Nichterscheinen
    und (Lesart) nach Hinweis in der Ladung. Für andere Verfahren sagt Satz 2 nichts.
    * @key 20003047/p83/abs2/satz2
    * @key 20003047/p83/abs2/satz3 -/
def zurueckgenommenAufVerlangen83 (nichtabstammung erschienen verlangtVomGegner hinweisInLadung : Bool) : Ausgang :=
  if !nichtabstammung then .nichtGeregelt
  else if !erschienen && verlangtVomGegner && hinweisInLadung then .besteht else .ausgeschlossen

/-- Wie ein Abstammungsverfahren erledigt werden soll (§ 83 Abs 3 Satz 1). -/
inductive Erledigung83 where
  | vergleich
  | anerkenntnisbeschluss
  | entscheidungInDerSache
  deriving DecidableEq, Repr

/-- **§ 83 Abs 3 Satz 1:** Vergleiche und Entscheidungen auf Grund eines Anerkenntnisses sind unzulässig; über die Sachentscheidung sagt der Satz nichts.
    * @key 20003047/p83/abs3/satz1 -/
def erledigungZulaessig83 : Erledigung83 → Ausgang
  | .vergleich | .anerkenntnisbeschluss => .ausgeschlossen
  | .entscheidungInDerSache => .nichtGeregelt

/-- **§ 83 Abs 3 Satz 2:** Ist auf diesen Punkt § 17 (Säumnisfolge) anzuwenden? Nur soweit es im Interesse der Feststellung der Abstammung eines minderjährigen Kindes liegt; dann entscheidet `Verfahrensfuehrung.einwendungsverzicht`.
    * @key 20003047/p83/abs3/satz2 -/
def einwendungsverzicht83 (minderjaehrig : Bool) (imInteresseDerFeststellung : Wertung) (s : AustrianLawLean.AussStrG.Verfahrensfuehrung.Saeumnislage) : Ausgang :=
  if !minderjaehrig then .ausgeschlossen
  else match imInteresseDerFeststellung with
    | .ja => AustrianLawLean.AussStrG.Verfahrensfuehrung.einwendungsverzicht s
    | .nein => .ausgeschlossen
    | .offen => if AustrianLawLean.AussStrG.Verfahrensfuehrung.einwendungsverzicht s = .ausgeschlossen then .ausgeschlossen else .offen

/-- **§ 83 Abs 4:** Kosten in Verfahren über die Abstammung minderjähriger Kinder sind nicht zu ersetzen; bei Volljährigen gilt § 78 (`Kostenersatz.ersatz78`).
    * @key 20003047/p83/abs4 -/
def kostenersatz83 (minderjaehrig : Bool) (l : AustrianLawLean.AussStrG.Kostenersatz.Ersatzlage78) : AustrianLawLean.AussStrG.Kostenersatz.Kostenfolge78 :=
  if minderjaehrig then ⟨.selbstTragen, .selbstTragen⟩ else AustrianLawLean.AussStrG.Kostenersatz.ersatz78 l

/-- **§ 83 Abs 5 Satz 1:** Das Ende der 30 Jahre nach Rechtskraft, die im Abstammungsverfahren an die Stelle der zehn des § 74 Abs 5 treten. -/
def dreissigJahreEnde83 (rechtskraft : Datum) : Datum := rechtskraft.plusMonate 360

/-- **§ 83 Abs 5 Satz 1:** Ist der Abänderungsantrag nach § 74 Abs 5 noch zulässig? Wie `Abaenderungsantrag.nachZehnJahren74`, mit dem Ende nach dreißig Jahren. Vor dem 1. April 2009 (§ 207c) ohne
    Ergebnis, ebenso, wenn die Entscheidung erster Instanz, deren Abänderung beantragt wird, vor 2005 datiert (§ 203 Abs 8: das Abänderungsverfahren gilt nur für Entscheidungen ab 1. Jänner 2005).
    * @key 20003047/p83/abs5/satz1
    * @key 20003047/p203/abs8
    * @key 20003047/p207c/t1 -/
def nachDreissigJahren83 (verfahrenstag entscheidungErsterInstanz : Datum) (k : Fristkalender) (g : AustrianLawLean.AussStrG.Abaenderungsantrag.Grund73) (rechtskraft : Datum) (einbringung : Tag) :
    Option Ausgang :=
  (nurAb inkrafttreten entscheidungErsterInstanz ()).bind (fun _ => nurGeltend 83 5 verfahrenstag
    (AustrianLawLean.AussStrG.Abaenderungsantrag.nachZehnJahren74 k g (dreissigJahreEnde83 rechtskraft).toTag einbringung))

/-- Die Art der Entscheidung (§ 83 Abs 5 Satz 2). -/
inductive Entscheidungsart83 where
  | inDerSache
  | verfahrensleitend
  deriving DecidableEq, Repr

/-- **§ 83 Abs 5 Satz 2:** Ist die Entscheidung zu begründen? Entscheidungen in der Sache immer (auch wo § 39 Abs 4 die Begründung sonst entbehrlich machte, `Beschluesse.begruendungEntbehrlich`); über andere sagt Satz 2 nichts.
    * @key 20003047/p83/abs5/satz2 -/
def begruendungPflicht83 : Entscheidungsart83 → Ausgang
  | .inDerSache => .besteht
  | .verfahrensleitend => .nichtGeregelt

/-- **§ 83 Abs 5 Satz 3:** Hat die Entscheidung die Angaben des § 81 Abs 2 Z 2 und 3 zu enthalten? Wird die Abstammung festgestellt, tunlichst (Soll-Vorschrift); sonst nicht geregelt.
    * @key 20003047/p83/abs5/satz3 -/
def angabenTunlich83 (abstammungFestgestellt : Bool) : Ausgang := if abstammungFestgestellt then .besteht else .nichtGeregelt

/-- **§ 84 Abs 1:** Sind die Verfahren zu verbinden? Nur Verfahren über dasselbe Kind, und dann ‚tunlichst‘ (Wertung).
    * @key 20003047/p84/abs1 -/
def verbindung84 (selbesKind : Bool) (tunlich : Wertung) : Ausgang :=
  if !selbesKind then .nichtGeregelt else match tunlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-- **§ 84 Abs 2 Z 1:** Darf verbunden werden? Die Z 1 gilt nur, wenn die Feststellung nach dem anzuwendenden materiellen Recht die Feststellung der Nichtabstammung von einem anderen voraussetzt
    (`voraussetztNichtabstammung`); dann nur, wenn der Feststellungsantrag vor der Entscheidung erster Instanz über die Nichtabstammung gestellt wurde (am selben Tag offen, ‚none‘: noch nicht entschieden).
    Ohne diese Voraussetzung sagt Abs 2 nichts.
    * @key 20003047/p84/abs2/satz1
    * @key 20003047/p84/abs2/z1 -/
def verbindungZulaessig84 (voraussetztNichtabstammung : Wertung) (feststellungsantrag : Tag) (entscheidungNichtabstammung : Option Tag) : Ausgang :=
  let z1 : Ausgang := match entscheidungNichtabstammung with
    | none => .besteht
    | some e => if feststellungsantrag < e then .besteht else if feststellungsantrag = e then .offen else .ausgeschlossen
  match voraussetztNichtabstammung with
  | .ja => z1
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 84 Abs 2 Z 2:** Ist die Unterbrechung so lange zulässig? Setzt die Feststellung die Nichtabstammung voraus und wurde kein Antrag auf Nichtabstammung gestellt, höchstens zwei Jahre (24 Monate);
    mit Antrag oder ohne die Voraussetzung regelt Z 2 nichts.
    * @key 20003047/p84/abs2/z2 -/
def unterbrechungZulaessig84 (voraussetztNichtabstammung : Wertung) (antragNichtabstammungGestellt : Bool) (monate : Nat) : Ausgang :=
  if antragNichtabstammungGestellt then .nichtGeregelt
  else match voraussetztNichtabstammung with
    | .ja => if monate ≤ 24 then .besteht else .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 84 Abs 2 Z 3:** Ab wann ist der Feststellungsbeschluss wirksam? Setzt die Feststellung die Nichtabstammung voraus, nicht vor der Rechtskraft des Nichtabstammungsbeschlusses; sonst mit seinem
    eigenen Wirksamwerden. ‚none‘: nicht bestimmbar (eine Rechtskraft steht aus oder die Voraussetzung ist offen und macht den Unterschied).
    * @key 20003047/p84/abs2/z3 -/
def wirksamAb84 (voraussetztNichtabstammung : Wertung) (rechtskraftNichtabstammung wirksamkeitFeststellung : Option Tag) : Option Tag :=
  let z3 : Option Tag := match rechtskraftNichtabstammung, wirksamkeitFeststellung with
    | some r, some f => some (max r f)
    | _, _ => none
  match voraussetztNichtabstammung with
  | .ja => z3
  | .nein => wirksamkeitFeststellung
  | .offen => if z3 = wirksamkeitFeststellung then z3 else none

/-- **§ 84 Abs 3 Satz 1:** Ist der Beschluss über die Feststellung mit der Abweisung der übrigen Anträge zu verbinden? Werden mehrere Personen auf Feststellung zum selben Kind in Anspruch genommen und kann
    nach dem anzuwendenden materiellen Recht nur eine festgestellt werden, ja; sonst sagt Satz 1 nichts.
    * @key 20003047/p84/abs3/satz1 -/
def verbindungPflicht84 (mehrereInAnspruchGenommen : Bool) (nurEineAbstammungMoeglich : Wertung) : Ausgang :=
  if !mehrereInAnspruchGenommen then .nichtGeregelt
  else match nurEineAbstammungMoeglich with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 84 Abs 3:** Werden mehrere Personen als Elternteil in Anspruch genommen, obwohl nur eine es sein kann: Die Abweisung der übrigen ist mit der Feststellung zu verbinden und nur gemeinsam mit ihr bekämpfbar.
    * @key 20003047/p84/abs3/satz2 -/
def abweisungAnfechtbar84 (nurEineAbstammungMoeglich gemeinsamMitFeststellung : Bool) : Ausgang :=
  if !nurEineAbstammungMoeglich then .nichtGeregelt else if gemeinsamMitFeststellung then .besteht else .ausgeschlossen

/-- **§ 84 Abs 3 Satz 2:** Der Tag, an dem beide Beschlüsse rechtskräftig werden (gemeinsam: der spätere; ‚none‘: einer steht aus).
    * @key 20003047/p84/abs3/satz2 -/
def rechtskraftGemeinsam84 (feststellung abweisung : Option Tag) : Option Tag :=
  match feststellung, abweisung with
  | some f, some a => some (max f a)
  | _, _ => none

/-- Die Person, die bei der Befundaufnahme mitwirken soll (§ 85). -/
structure Mitwirkende85 where
  /-- Partei oder sonst jemand, der zur Aufklärung beitragen kann. -/
  kannBeitragen : Wertung
  /-- Die Mitwirkung ist zur Feststellung der Abstammung erforderlich. -/
  erforderlich : Wertung
  /-- Mit der Mitwirkung ist eine ernste oder dauernde Gefahr für Leben oder Gesundheit verbunden. -/
  gefahr : Wertung

/-- **§ 85 Abs 1 und Abs 2 Satz 1:** Besteht die Pflicht zur Mitwirkung (soweit keine ernste oder dauernde Gefahr)? Feststehend fehlende Voraussetzung oder Gefahr schlägt offen.
    * @key 20003047/p85/abs1
    * @key 20003047/p85/abs2/satz1 -/
def mitwirkungspflicht85 (m : Mitwirkende85) : Ausgang :=
  match Wertung.und (Wertung.und m.kannBeitragen m.erforderlich) (Wertung.nicht m.gefahr) with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 85 Abs 2 Satz 2:** Sind vor der Befundaufnahme die Voraussetzungen erfüllt (Belehrung über die Weigerungsgründe und Aufforderung zur Äußerung)?
    * @key 20003047/p85/abs2/satz2 -/
def befundaufnahmeVorbereitet85 (ueberWeigerungsgruendeBelehrt zurAeusserungAufgefordert : Bool) : Bool :=
  ueberWeigerungsgruendeBelehrt && zurAeusserungAufgefordert

/-- **§ 85 Abs 2 Satz 3:** Wie wird über eine Weigerung entschieden? Mit besonderem, selbständig anfechtbarem Beschluss (`Rekurs.anfechtungsweg45`); ohne Weigerung kein solcher Beschluss.
    * @key 20003047/p85/abs2/satz3 -/
def weigerungsbeschluss85 (weigerung : Bool) : Option AustrianLawLean.AussStrG.Rekurs.Anfechtungsweg :=
  if weigerung then some (AustrianLawLean.AussStrG.Rekurs.anfechtungsweg45 .verfahrensleitendSelbstaendig) else none

/-- **§ 85 Abs 2 Satz 4:** Ist bei rechtmäßiger Weigerung eine nicht gefährliche Methode anzuordnen?
    * @key 20003047/p85/abs2/satz4 -/
def ersatzmethode85 (weigerungRechtmaessig : Wertung) : Ausgang := Ausgang.ausWertung weigerungRechtmaessig

/-- Die Proben, die bei der Befundaufnahme gewonnen werden (§ 85 Abs 1). -/
inductive Probe85 where
  | gewebeprobe
  | koerperfluessigkeit
  | blutprobe
  deriving DecidableEq, Repr

/-- **§ 85 Abs 3 Satz 1:** Darf das Gericht nach diesem Absatz zwangsweise Vorführung und angemessenen unmittelbaren Zwang anordnen? Nur zur Gewinnung von Gewebeproben mit Methoden, bei denen die
    körperliche Integrität nicht verletzt wird, nur erforderlichenfalls und nur bei bestehender Mitwirkungspflicht (`mitwirkungspflicht85`). Lesart: Für verletzende Methoden und andere Proben gibt
    dieser Absatz keinen Zwang.
    * @key 20003047/p85/abs3/satz1 -/
def unmittelbarerZwang85 (mitwirkungspflicht : Ausgang) (probe : Probe85) (verletztKoerperlicheIntegritaet : Bool) (erforderlich : Wertung) : Ausgang :=
  if probe != .gewebeprobe || verletztKoerperlicheIntegritaet || mitwirkungspflicht == .ausgeschlossen || erforderlich == .nein then .ausgeschlossen
  else if mitwirkungspflicht == .besteht && erforderlich == .ja then .besteht
  else .offen

/-- **§ 85 Abs 3 Satz 2 und 3:** Wer trägt die Kosten der Vorführung und des Zwanges? Die mitwirkungspflichtige Person (Sicherheitsorgane helfen).
    * @key 20003047/p85/abs3/satz2
    * @key 20003047/p85/abs3/satz3 -/
def vorfuehrungskostenVonPflichtiger85 (vorgefuehrt : Bool) : Ausgang := if vorgefuehrt then .besteht else .nichtGeregelt

/-- **§ 85 Abs 4:** Kann das Gericht von jedermann die Herausgabe der Proben verlangen (auch Verstorbener)? Soweit die Beweise nicht nach Abs 1 bis 3 erbracht werden können und kein
    Sondergesetz entgegensteht; erkennungsdienstliche genetische Informationen nicht (RS0127570). Ein ‚kann‘: eine Befugnis.
    * @key 20003047/p85/abs4 -/
def herausgabe85 (nachAbs1Bis3Erbringbar : Wertung) (sondervorschriftEntgegen erkennungsdienstlich : Bool) : Ausgang :=
  if sondervorschriftEntgegen || erkennungsdienstlich then .ausgeschlossen
  else match nachAbs1Bis3Erbringbar with | .nein => .besteht | .ja => .ausgeschlossen | .offen => .offen

/-- Ein Beispiel für die Niederschrift. -/
def musterNiederschrift81 : Niederschrift81 :=
  ⟨true, ⟨true, true, true, true, true, true⟩, [⟨true, true⟩, ⟨false, false⟩]⟩

theorem ausstr_abstammung_niederschrift :
    niederschriftVollstaendig81 musterNiederschrift81 = true ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with ausdruecklicheAnerkennung := false } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with kindUndMutter := [⟨true, false⟩] } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨true, true, true, true, true, false⟩ } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨false, true, true, true, true, true⟩ } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨true, false, true, true, true, true⟩ } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨true, true, false, true, true, true⟩ } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨true, true, true, false, true, true⟩ } = false ∧
    niederschriftVollstaendig81 { musterNiederschrift81 with anerkennender := ⟨true, true, true, true, false, true⟩ } = false := by decide

theorem ausstr_abstammung_niederschrift_pflicht :
    niederschriftPflicht81 .vaterschaft = .besteht ∧ niederschriftPflicht81 .zusammenhaengend = .besteht ∧ niederschriftPflicht81 (.mutterschaft .ja) = .besteht ∧
    niederschriftPflicht81 (.mutterschaft .nein) = .ausgeschlossen ∧ niederschriftPflicht81 (.mutterschaft .offen) = .offen ∧
    uebermittlung81 true false = .besteht ∧ uebermittlung81 false true = .besteht ∧ uebermittlung81 false false = .nichtGeregelt ∧
    nurAufAntrag82 false = .besteht ∧ nurAufAntrag82 true = .nichtGeregelt := by decide

theorem ausstr_abstammung_parteien :
    parteistellung82 ⟨2026, 3, 1⟩ .kind = some .besteht ∧ parteistellung82 ⟨2026, 3, 1⟩ .betroffenerElternteil = some .besteht ∧
    parteistellung82 ⟨2026, 3, 1⟩ (.andererElternteil .ja true) = some .besteht ∧ parteistellung82 ⟨2026, 3, 1⟩ (.andererElternteil .ja false) = some .nichtGeregelt ∧
    parteistellung82 ⟨2026, 3, 1⟩ (.andererElternteil .nein true) = some .nichtGeregelt ∧ parteistellung82 ⟨2026, 3, 1⟩ (.andererElternteil .offen true) = some .offen ∧
    parteistellung82 ⟨2026, 3, 1⟩ .potentielleErbinGegenNachlass = some .ausgeschlossen ∧ parteistellung82 ⟨2026, 3, 1⟩ .andere = some .nichtGeregelt ∧
    parteistellung82 ⟨2018, 7, 1⟩ .kind = some .besteht ∧ parteistellung82 ⟨2018, 6, 30⟩ .kind = none := by decide

theorem ausstr_abstammung_unterhalt :
    unterhaltAusserBetracht82 ⟨2006, 1, 14⟩ true = some .besteht ∧ unterhaltAusserBetracht82 ⟨2006, 1, 13⟩ true = none ∧
    unterhaltAusserBetracht82 ⟨2026, 3, 1⟩ false = some .nichtGeregelt := by decide

theorem ausstr_abstammung_muendlich : ∀ w, verhandlung83 w = .muss := by
  intro w; cases w <;> rfl

theorem ausstr_abstammung_zuruecknahme :
    zurueckgenommen83 ⟨100, 40, true, false⟩ = 40 ∧ zurueckgenommen83 ⟨100, 140, true, false⟩ = 100 ∧ zurueckgenommen83 ⟨100, 40, false, false⟩ = 0 ∧
    zurueckgenommen83 ⟨100, 40, true, true⟩ = 0 ∧ zurueckgenommenAufVerlangen83 true false true true = .besteht ∧
    zurueckgenommenAufVerlangen83 true true true true = .ausgeschlossen ∧ zurueckgenommenAufVerlangen83 true false false true = .ausgeschlossen ∧
    zurueckgenommenAufVerlangen83 true false true false = .ausgeschlossen ∧ zurueckgenommenAufVerlangen83 false false true true = .nichtGeregelt := by decide

theorem ausstr_abstammung_erledigung :
    erledigungZulaessig83 .vergleich = .ausgeschlossen ∧ erledigungZulaessig83 .anerkenntnisbeschluss = .ausgeschlossen ∧
    erledigungZulaessig83 .entscheidungInDerSache = .nichtGeregelt ∧ begruendungPflicht83 .inDerSache = .besteht ∧
    begruendungPflicht83 .verfahrensleitend = .nichtGeregelt ∧ angabenTunlich83 true = .besteht ∧ angabenTunlich83 false = .nichtGeregelt := by decide

/-- § 17 nur im Interesse der Feststellung: auch die vollständige Säumnis hilft bei Volljährigen nicht. -/
theorem ausstr_abstammung_saeumnis (s : AustrianLawLean.AussStrG.Verfahrensfuehrung.Saeumnislage) (w : Wertung) :
    einwendungsverzicht83 false w s = .ausgeschlossen ∧ einwendungsverzicht83 true .nein s = .ausgeschlossen := by
  simp [einwendungsverzicht83]

theorem ausstr_abstammung_saeumnis_ja :
    einwendungsverzicht83 true .ja AustrianLawLean.AussStrG.Verfahrensfuehrung.musterSaeumnis = .besteht ∧
    einwendungsverzicht83 true .offen AustrianLawLean.AussStrG.Verfahrensfuehrung.musterSaeumnis = .offen := by decide

theorem ausstr_abstammung_kosten (l : AustrianLawLean.AussStrG.Kostenersatz.Ersatzlage78) :
    kostenersatz83 true l = ⟨.selbstTragen, .selbstTragen⟩ ∧ kostenersatz83 false l = AustrianLawLean.AussStrG.Kostenersatz.ersatz78 l := ⟨rfl, rfl⟩

theorem ausstr_abstammung_dreissig_jahre :
    dreissigJahreEnde83 ⟨2010, 3, 15⟩ = ⟨2040, 3, 15⟩ ∧ AustrianLawLean.AussStrG.Abaenderungsantrag.zehnJahreEnde74 ⟨2010, 3, 15⟩ = ⟨2020, 3, 15⟩ ∧
    nachDreissigJahren83 ⟨2035, 6, 1⟩ ⟨2005, 1, 1⟩ kalender2026 .neueTatsachen ⟨2005, 6, 1⟩ (tagNr 2035 6 1) = some .besteht ∧
    nachDreissigJahren83 ⟨2035, 6, 2⟩ ⟨2005, 1, 1⟩ kalender2026 .neueTatsachen ⟨2005, 6, 1⟩ (tagNr 2035 6 2) = some .ausgeschlossen ∧
    nachDreissigJahren83 ⟨2035, 6, 1⟩ ⟨2004, 12, 31⟩ kalender2026 .neueTatsachen ⟨2005, 6, 1⟩ (tagNr 2035 6 1) = none ∧
    nachDreissigJahren83 ⟨2009, 3, 31⟩ ⟨2005, 1, 1⟩ kalender2026 .neueTatsachen ⟨2005, 6, 1⟩ (tagNr 2009 3 31) = none ∧
    nachDreissigJahren83 ⟨2009, 4, 1⟩ ⟨2005, 1, 1⟩ kalender2026 .neueTatsachen ⟨2005, 6, 1⟩ (tagNr 2009 4 1) = some .besteht := by decide

theorem ausstr_abstammung_verbindung :
    verbindung84 true .ja = .besteht ∧ verbindung84 true .nein = .ausgeschlossen ∧ verbindung84 true .offen = .offen ∧ verbindung84 false .ja = .nichtGeregelt ∧
    verbindungZulaessig84 .ja 9 (some 10) = .besteht ∧ verbindungZulaessig84 .ja 10 (some 10) = .offen ∧ verbindungZulaessig84 .ja 11 (some 10) = .ausgeschlossen ∧
    verbindungZulaessig84 .ja 11 none = .besteht ∧ verbindungZulaessig84 .nein 11 (some 10) = .nichtGeregelt ∧ verbindungZulaessig84 .offen 9 (some 10) = .offen ∧
    unterbrechungZulaessig84 .ja false 24 = .besteht ∧ unterbrechungZulaessig84 .ja false 25 = .ausgeschlossen ∧
    unterbrechungZulaessig84 .ja true 25 = .nichtGeregelt ∧ unterbrechungZulaessig84 .nein false 25 = .nichtGeregelt ∧ unterbrechungZulaessig84 .offen false 25 = .offen := by decide

theorem ausstr_abstammung_wirksam :
    wirksamAb84 .ja (some 10) (some 5) = some 10 ∧ wirksamAb84 .ja (some 10) (some 20) = some 20 ∧ wirksamAb84 .ja none (some 20) = none ∧
    wirksamAb84 .ja (some 10) none = none ∧ wirksamAb84 .nein none (some 20) = some 20 ∧ wirksamAb84 .offen (some 10) (some 20) = some 20 ∧
    wirksamAb84 .offen (some 10) (some 5) = none ∧ wirksamAb84 .offen none (some 20) = none ∧
    verbindungPflicht84 true .ja = .besteht ∧ verbindungPflicht84 true .nein = .nichtGeregelt ∧ verbindungPflicht84 true .offen = .offen ∧
    verbindungPflicht84 false .ja = .nichtGeregelt ∧ rechtskraftGemeinsam84 (some 10) (some 5) = some 10 ∧ rechtskraftGemeinsam84 (some 3) (some 5) = some 5 ∧
    rechtskraftGemeinsam84 none (some 5) = none ∧ rechtskraftGemeinsam84 (some 5) none = none ∧ abweisungAnfechtbar84 true true = .besteht ∧ abweisungAnfechtbar84 true false = .ausgeschlossen ∧
    abweisungAnfechtbar84 false true = .nichtGeregelt := by decide

theorem ausstr_mitwirkung_gefahr :
    mitwirkungspflicht85 ⟨.ja, .ja, .nein⟩ = .besteht ∧ mitwirkungspflicht85 ⟨.ja, .ja, .ja⟩ = .ausgeschlossen ∧
    mitwirkungspflicht85 ⟨.ja, .nein, .offen⟩ = .ausgeschlossen ∧ mitwirkungspflicht85 ⟨.nein, .ja, .nein⟩ = .ausgeschlossen ∧
    mitwirkungspflicht85 ⟨.ja, .ja, .offen⟩ = .offen := by decide

theorem ausstr_mitwirkung_verfahren :
    befundaufnahmeVorbereitet85 true true = true ∧ befundaufnahmeVorbereitet85 false true = false ∧ befundaufnahmeVorbereitet85 true false = false ∧
    weigerungsbeschluss85 true = some .selbstaendigerRekurs ∧ weigerungsbeschluss85 false = none ∧ ersatzmethode85 .ja = .besteht ∧
    ersatzmethode85 .nein = .nichtGeregelt ∧ vorfuehrungskostenVonPflichtiger85 true = .besteht ∧
    vorfuehrungskostenVonPflichtiger85 false = .nichtGeregelt := by decide

theorem ausstr_unmittelbarer_zwang :
    unmittelbarerZwang85 .besteht .gewebeprobe false .ja = .besteht ∧ unmittelbarerZwang85 .besteht .gewebeprobe false .nein = .ausgeschlossen ∧
    unmittelbarerZwang85 .besteht .gewebeprobe false .offen = .offen ∧ unmittelbarerZwang85 .besteht .gewebeprobe true .ja = .ausgeschlossen ∧
    unmittelbarerZwang85 .ausgeschlossen .gewebeprobe false .ja = .ausgeschlossen ∧ unmittelbarerZwang85 .offen .gewebeprobe false .ja = .offen ∧
    unmittelbarerZwang85 .besteht .koerperfluessigkeit false .ja = .ausgeschlossen ∧ unmittelbarerZwang85 .besteht .blutprobe false .ja = .ausgeschlossen := by decide

theorem ausstr_herausgabe85 :
    herausgabe85 .nein false false = .besteht ∧ herausgabe85 .ja false false = .ausgeschlossen ∧ herausgabe85 .offen false false = .offen ∧
    herausgabe85 .nein true false = .ausgeschlossen ∧ herausgabe85 .nein false true = .ausgeschlossen := by decide

end AustrianLawLean.AussStrG.Abstammungsverfahren
