import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.RuhenVerfahren168
import AustrianLawLean.ZPO.UnterbrechungWirkung163
import AustrianLawLean.AussStrG.Geltung

/-!
# Unterbrechung, Ruhen, Innehalten (§§ 25 bis 29 AußStrG)

Stillstand des Verfahrens; Ruhen und Fristen wie in `ZPO.RuhenVerfahren168`, Fristbeginn nach Fortsetzung wie `ZPO.UnterbrechungWirkung163`. Die Gründe zählen für Umstände ab 1. Jänner 2005 (§ 203 Abs 5).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 25 (`NOR40120169`), § 26 (`NOR40046654`), § 27 (`NOR40046655`), § 28 (`NOR40046656`), § 29 (`NOR40046657`).

Zitate:
* **§ 25 AußStrG:**
  * § 25 Abs 1 Satz 1: „Das Verfahren wird unterbrochen, wenn“
  * § 25 Abs 1 Z 1: „die unvertretene Partei stirbt oder die Fähigkeit verliert, selbständig vor Gericht als Partei zu handeln;“
  * § 25 Abs 1 Z 2: „der gesetzliche Vertreter der Partei stirbt oder die Vertretungsbefugnis verliert, und die Partei weder selbständig vor Gericht handeln kann, noch durch eine mit Prozessvollmacht ausgestattete Person vertreten ist;“
  * § 25 Abs 1 Z 3: „der Rechtsanwalt oder Notar stirbt oder die Fähigkeit verliert, die Vertretung der Partei fortzuführen, soweit eine solche Vertretung gesetzlich geboten ist;“
  * § 25 Abs 1 Z 4: „ein Insolvenzverfahren über das Vermögen einer Partei eröffnet wird, sofern die Bestimmungen der Insolvenzordnung dies vorsehen;“
  * § 25 Abs 1 Z 5: „das Gericht infolge eines Krieges oder eines anderen vergleichbar schwerwiegenden Ereignisses seine Amtstätigkeit einstellt.“
  * § 25 Abs 2 Satz 1: „Das Verfahren kann ganz oder zum Teil von Amts wegen oder auf Antrag unterbrochen werden, wenn“
  * § 25 Abs 2 Z 1: „eine Vorfrage über das Bestehen oder Nichtbestehen eines Rechtsverhältnisses den Gegenstand eines anderen anhängigen oder eines von Amts wegen einzuleitenden Verfahrens vor einem Gericht oder einer Verwaltungsbehörde bildet, die Lösung der Vorfrage im anhängigen Verfahren nicht ohne einen erheblichen Verfahrensaufwand möglich und mit der Unterbrechung keine unzumutbare Verzögerung verbunden ist,“
  * § 25 Abs 2 Z 2: „sich der Verdacht einer strafbaren Handlung ergibt, deren Ermittlung und Aburteilung für die Entscheidung im anhängigen Verfahren voraussichtlich von maßgeblichem Einfluss ist, oder“
  * § 25 Abs 2 Z 3: „eine Partei infolge eines Krieges oder eines anderen vergleichbar schwerwiegenden Ereignisses an einer Verfahrensbeteiligung verhindert ist und zugleich die Besorgnis besteht, dass die abwesende Partei dadurch erhebliche Nachteile erleiden würde.“
* **§ 26 AußStrG:**
  * § 26 Abs 1 Satz 1: „Während der Unterbrechung hat das Gericht nur dringend gebotene Verfahrenshandlungen vorzunehmen.“
  * § 26 Abs 1 Satz 2: „Im Fall des § 25 Abs. 2 Z 1 und 2 können Verfahrenshandlungen des Gerichtes und der Parteien vorgenommen werden, soweit sie der Entscheidung über die Vorfrage nicht vorgreifen.“
  * § 26 Abs 1 Satz 3: „Tritt die Unterbrechung ein, nachdem die Sache zur Entscheidung reif geworden ist, hindert sie die Erlassung der Entscheidung nicht.“
  * § 26 Abs 2 Satz 1: „Mit der Unterbrechung hört der Lauf jeder Frist zur Vornahme einer Verfahrenshandlung auf.“
  * § 26 Abs 2 Satz 2: „Dies gilt nicht für Fristen, die das Gericht für dringend gebotene Verfahrenshandlungen ungeachtet der Unterbrechung festsetzt.“
  * § 26 Abs 2 Satz 3: „Sonst entfalten Verfahrenshandlungen während der Unterbrechung anderen Parteien gegenüber keinerlei Wirkung.“
  * § 26 Abs 3 Satz 1: „Ein unterbrochenes Verfahren ist auf Antrag einer Partei mit Beschluss fortzusetzen, wenn die Gründe für die Unterbrechung weggefallen sind.“
  * § 26 Abs 3 Satz 2: „Ein Verfahren, das von Amts wegen eingeleitet werden kann, ist von Amts wegen darüber hinaus auch dann mit Beschluss fortzusetzen, wenn ansonsten Belange einer Partei oder der Allgemeinheit gefährdet werden könnten, deren Schutz Zweck des Verfahrens ist.“
  * § 26 Abs 3 Satz 3: „Mit der Zustellung des Fortsetzungsbeschlusses beginnen unterbrochene Fristen von neuem.“
  * § 26 Abs 4: „Der Beschluss, mit dem die Unterbrechung des Verfahrens angeordnet oder die Fortsetzung des unterbrochenen Verfahrens verweigert wird, ist selbständig anfechtbar.“
* **§ 27 AußStrG:**
  * § 27 Abs 1 Satz 1: „Wird das Verfahren aus Gründen, die in der Person einer Partei oder ihres gesetzlichen Vertreters liegen (§ 25 Abs. 1 Z 1 und 2), unterbrochen, so ist das Verfahren mit dem in der Folge bestellten Vertreter fortzusetzen.“
  * § 27 Abs 1 Satz 2: „Liegt der Grund für die Unterbrechung in der Person des Rechtsanwalts oder Notars (§ 25 Abs. 1 Z 3), so hat das Gericht die Partei unter Setzung einer angemessenen Frist aufzufordern, dem Gericht ihren neuen Vertreter bekannt zu geben.“
  * § 27 Abs 1 Satz 3: „Wird der Aufforderung nicht fristgerecht nachgekommen, so ist das Verfahren ungeachtet dieses Umstands mit Beschluss fortzusetzen.“
  * § 27 Abs 2: „Wird ein Verfahren zur Lösung einer Vorfrage (§ 25 Abs. 2 Z 1) unterbrochen und ist die Vorfrage in einem von Amts wegen einzuleitenden Verfahren zu lösen, so hat das Gericht die unverzügliche Einleitung eines solchen Verfahrens anzuregen.“
* **§ 28 AußStrG:**
  * § 28 Abs 1: „Sind an einem Verfahren mindestens zwei Parteien beteiligt, so tritt Ruhen des Verfahrens ein, wenn dies alle Parteien ausdrücklich vereinbaren und die Vereinbarung dem Gericht anzeigen; eine solche Vereinbarung wird mit dem Zeitpunkt wirksam, mit dem sie von allen Parteien bei Gericht angezeigt wurde.“
  * § 28 Abs 2: „Sind an einem Verfahren, das nur auf Antrag eingeleitet werden kann, mindestens zwei Parteien beteiligt, so tritt Ruhen auch dann ein, wenn zu einer mündlichen Verhandlung alle Parteien mit dem Hinweis auf diese Rechtsfolge geladen wurden, aber keine Partei der Ladung Folge leistet oder die anwesenden Parteien erklären, nicht verhandeln zu wollen.“
  * § 28 Abs 3 Satz 1: „Mit dem Ruhen des Verfahrens sind die Wirkungen einer Unterbrechung des Verfahrens verbunden; Notfristen laufen jedoch weiter.“
  * § 28 Abs 3 Satz 2: „Ein Verfahren, das ruht, darf nicht vor Ablauf von drei Monaten seit dem Eintritt des Ruhens fortgesetzt werden.“
  * § 28 Abs 3 Satz 3: „Verfahren, die auch von Amts wegen eingeleitet werden können, sind jedoch schon dann fortzusetzen, wenn sonst Belange einer Partei oder der Allgemeinheit gefährdet werden könnten, deren Schutz Zweck des Verfahrens ist.“
  * § 28 Abs 4 Satz 1: „Nach dem Ablauf der dreimonatigen Frist ist das Verfahren auf Antrag einer Partei fortzusetzen.“
  * § 28 Abs 4 Satz 2: „Verfahren, die von Amts wegen eingeleitet werden können, kann das Gericht auch von Amts wegen fortsetzen.“
  * § 28 Abs 5: „Wurde ein ruhendes Verfahren bereits einmal von Amts wegen fortgesetzt, so bedarf jede neuerliche Vereinbarung des Ruhens zu ihrer Wirksamkeit der Genehmigung des Gerichtes.“
  * § 28 Abs 6: „Der Beschluss, mit dem die Fortsetzung des ruhenden Verfahrens nach Ablauf von drei Monaten verweigert wird, ist selbständig anfechtbar.“
* **§ 29 AußStrG:**
  * § 29 Abs 1: „Ist eine einvernehmliche Regelung zwischen den Parteien, insbesondere mit Unterstützung einer dafür geeigneten Einrichtung, zu erwarten, so kann das Gericht mit dem Verfahren innehalten, soweit dadurch nicht Belange einer Partei oder der Allgemeinheit gefährdet werden, deren Schutz Zweck des Verfahrens ist.“
  * § 29 Abs 2 Satz 1: „Das Innehalten darf während des Verfahrens über eine Sache nur für einen Zeitraum von höchstens sechs Monaten angeordnet werden.“
  * § 29 Abs 2 Satz 2: „Während des Innehaltens hat das Gericht nur dringend gebotene Verfahrenshandlungen vorzunehmen.“
  * § 29 Abs 3: „Zeigt sich schon vor Ablauf des festgesetzten Zeitraums, dass die Voraussetzungen für das Innehalten nicht mehr gegeben sind, so ist das Verfahren mit Beschluss fortzusetzen.“
  * § 29 Abs 4: „Ein Beschluss auf Innehalten, der gegen Abs. 2 verstößt, ist selbständig anfechtbar.“

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 25, OGH **RS0132126** (`ECLI:AT:OGH0002:2018:RS0132126`, 6Ob72/18h; 8Ob2/25i; 2025-08-12): »Die in § 25 Abs 2 Z 1 AußStrG genannten Voraussetzungen für eine Unterbrechung des Verfahrens müssen kumulativ vorliegen. Damit eine Unterbrechung zulässig ist, müsste die selbständige Beurteilung der präjudiziellen Vorfrage im Außerstreitverfahren einen erheblichen Verfahrensaufwand (etwa durch die Einholung von Sachverständigengutachten, die Durchführung von Rechtshilfeersuchen ins Ausland und dergleichen) erfordern; ist dies nicht der Fall, ist eine Unterbrechung untunlich bzw unzweckmäßig.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Stillstand.unterbrechungWegenVorfrage` (kumulativ).
* § 25, OGH **RS0131141** (`ECLI:AT:OGH0002:2016:RS0131141`, 1Ob135/16h; 1Ob221/16f; 6Ob72/18h; 2020-09-02): »Auch für die Unterbrechung nach § 25 Abs 2 Z 1 AußStrG ist Grundvoraussetzung ein anhängiges (oder ein von Amts wegen einzuleitendes) Verfahren vor einem Gericht oder vor einer Verwaltungsbehörde, in welchem – als Hauptfrage! – über das Bestehen oder Nichtbestehen eines Rechtsverhältnisses zu entscheiden ist, das im zu unterbrechenden Verfahren als Vorfrage zu beurteilen ist.« Einordnung: nicht anders modelliert: Voraussetzung ist ein anderes Verfahren.
* § 25, OGH **RS0132629** (`ECLI:AT:OGH0002:2019:RS0132629`, 3Ob73/19k; 2019-05-23): »Für eine Unterbrechung nach § 25 Abs 2 Z 2 AußStrG muss das Strafverfahren nicht präjudiziell sein.« Einordnung: im Modell berücksichtigt: Präjudizialität nicht verlangt.
* § 25, OGH **RS0116275** (`ECLI:AT:OGH0002:2002:RS0116275`, 4Ob86/02d; 7Ob139/04y; 8Ob103/04m; 2024-03-14): »Eine Unterbrechungsmöglichkeit gemäß § 190 ZPO ist weder bei einem vor dem Verfassungsgerichtshof anhängigen präjudiziellen Verfahren noch für das Außerstreitverfahren ausdrücklich vorgesehen. Diese planwidrige Gesetzeslücke ist durch analoge Anwendung des § 190 ZPO zu schließen, weil der Zweck der Bestimmung, widersprechende Entscheidungen im Sinne der Einheit der Rechtsordnung zu verhindern, auch im vorliegenden Fall zutrifft.« Einordnung: nicht modelliert: analoge Anwendung des § 190 ZPO.
* § 25, OGH **RS0036533** (`ECLI:AT:OGH0002:1971:RS0036533`, 1Ob84/71; Bkd72/85; 15Os163/01; 2025-03-19): »Als unfähig, die Vertretung einer Partei fortzuführen, ist von seinem Tod abgesehen, nur ein Rechtsanwalt anzusehen, dessen Rechtsanwaltschaft im Sinne des § 34 Abs 1 RAO erloschen ist oder dem die Ausübung der Rechtsanwaltschaft im Sinne des § 34 Abs 2 RAO oder aus anderen Gründen eingestellt wurde.« Einordnung: nicht modelliert: wann ein Rechtsanwalt unfähig ist.
* § 25, OGH **RS0143710** (`ECLI:AT:OGH0002:2025:RS0143710`, 2Ob106/25i (2Ob123/25i; 2Ob124/25m); 2025-10-23): »Die Eröffnung des Insolvenzverfahrens über einen Nachlass bewirkt nach § 25 Abs 1 Z 4 AußStrG iVm § 8a IO nur die Unterbrechung von massebezogenen Teilen des Verlassenschaftsverfahrens, insbesondere daher von solchen, die Befugnisse des Insolvenzgerichts oder des Insolvenzverwalters berühren.« Einordnung: nicht modelliert: Teilunterbrechung bei Nachlassinsolvenz.
* § 26, OGH **RS0037023** (`ECLI:AT:OGH0002:1970:RS0037023`, 6Ob209/70; 6Ob304/70; 1Ob84/71; 2025-09-23): »Das Gericht kann über ein nach Eintritt der Unterbrechung des Verfahrens eingebrachtes Rechtsmittel, solange das Verfahren nicht wieder aufgenommen ist, nicht meritorisch entscheiden, sondern kann nur mit der Zurückweisung dieses Rechtsmittels beziehungsweise der erstatteten Rechtsmittelschriften vorgehen.« Einordnung: nicht modelliert: Entscheidung über Rechtsmittel während der Unterbrechung.
* § 26, OGH **RS0120689** (`ECLI:AT:OGH0002:2006:RS0120689`, 3Ob85/06f; 2Ob46/18f (2Ob100/18x); 5Ob180/24t; 2025-09-23): »Rechtsmittel, die nach Eintritt der Unterbrechung des Verfahrens und während deren Wirkung eingebracht wurden, sind zurückzuweisen, wenn sie nicht der Sicherung der Unterbrechungswirkung oder der Klärung der Frage dienen, ob eine Unterbrechung überhaupt eingetreten ist.« Einordnung: nicht modelliert: Rechtsmittel während der Unterbrechung.
* § 26, OGH **RS0128680** (`ECLI:AT:OGH0002:2013:RS0128680`, 1Ob233/12i; 9ObA152/16t; 9ObA162/16p; 2023-01-31): »Eine Verfahrensfortsetzung hat nach § 26 Abs 3 Satz 1 AußStrG auch zu erfolgen, wenn sich das präjudizielle Verfahren in einer Weise entwickelt, dass ein weiteres Zuwarten im unterbrochenen Verfahren für eine Partei mit einer unzumutbaren Verzögerung verbunden wäre.« Einordnung: nicht modelliert: unzumutbare Verzögerung als Fortsetzungsgrund.
* § 26, OGH **RS0120969** (`ECLI:AT:OGH0002:2006:RS0120969`, 5Ob158/06f; 6Ob87/07y (6Ob88/07w); 2Ob96/24t; 2025-03-18): »Die Ablehnung der Unterbrechung oder die Fortsetzung des Verfahrens nach Unterbrechung ist nicht gesondert überprüfbar.« Einordnung: siehe Spannungen.
* § 26, OGH **RS0122154** (`ECLI:AT:OGH0002:2007:RS0122154`, 6Ob87/07y (6Ob88/07w); 10Ob22/25w; 2025-03-18): »Ein Beschluss, der die Fortsetzung des Verfahrens anordnet, ist anfechtbar. Es besteht grundsätzlich gemäß § 45 AußStrG 2005 nur ein Ausschluss der abgesonderten Anfechtbarkeit. Allerdings ist der selbständige Rekurs gegen eine an sich nicht abgesondert anfechtbare Entscheidung zulässig, wenn infolge bereits gefasster Entscheidung über die Sache eine weitere anfechtbare Entscheidung in der Sache nicht ergehen kann.« Einordnung: siehe Spannungen.
* § 28, OGH **RS0124333** (`ECLI:AT:OGH0002:2008:RS0124333`, 5Ob200/08k; 2008-10-21): »Die Bestimmungen des § 28 AußStrG über das Ruhen sind im Grundbuchsverfahren nicht anzuwenden. Im Verfahren über die Anmerkung der Klage nach § 27 Abs 2 WEG 2002 ist somit ein Ruhen ausgeschlossen.« Einordnung: nicht modelliert: Grundbuchsverfahren.
* § 28, OGH **RS0131018** (`ECLI:AT:OGH0002:2016:RS0131018`, 6Ob5/16b; 6Ob93/22b; 5Ob227/23b; 2024-01-15): »Vereinbaren in einem Zwei- oder Mehrparteienverfahren die Parteien während des Revisionsrekursverfahrens Ruhen des Verfahrens, dann entfällt für dessen Dauer grundsätzlich eine Sachentscheidung des Obersten Gerichtshofs. Die Akten sind dem Erstgericht zurückzustellen.« Einordnung: nicht modelliert: Ruhen im Revisionsrekursverfahren.

## Spannungen

### Anfechtbarkeit des Fortsetzungsbeschlusses
**Art:** Höchstgericht

**Wortlaut:** § 26 Abs 4: „Der Beschluss, mit dem die Unterbrechung des Verfahrens angeordnet oder die Fortsetzung des unterbrochenen Verfahrens verweigert wird, ist selbständig anfechtbar.“

**Rechtsprechung:** OGH RS0120969: »Die Ablehnung der Unterbrechung oder die Fortsetzung des Verfahrens nach Unterbrechung ist nicht gesondert überprüfbar.«; OGH RS0122154: »Ein Beschluss, der die Fortsetzung des Verfahrens anordnet, ist anfechtbar.«

**Modell:** `selbstaendigAnfechtbar26` gibt für die Fortsetzung `nichtGeregelt`.

### Amtswegige Fortsetzung nach Wegfall des Grundes
**Art:** Ergänzung

**Wortlaut:** § 26 Abs 3 Satz 1: „Ein unterbrochenes Verfahren ist auf Antrag einer Partei mit Beschluss fortzusetzen, wenn die Gründe für die Unterbrechung weggefallen sind.“

**Rechtsprechung:** OGH RS0128680: »Eine Verfahrensfortsetzung hat nach § 26 Abs 3 Satz 1 AußStrG auch zu erfolgen, wenn sich das präjudizielle Verfahren in einer Weise entwickelt, dass ein weiteres Zuwarten im unterbrochenen Verfahren für eine Partei mit einer unzumutbaren Verzögerung verbunden wäre.«

**Modell:** ohne Antrag und ohne gefährdete Belange `offen` (`fortsetzen_beispiele`).

## Befunde

* **Notfristen laufen im Ruhen (`notfrist_laeuft_im_ruhen`).**
* **Nach der Fortsetzung beginnt die Frist neu in voller Länge (`fristNachFortsetzung_beginnt_neu`).**
* **Innehalten höchstens sechs Monate je Sache (`innehalten_grenzen`).**

## Annahmen

* „Insgesamt“ sechs Monate liest § 29 Abs 2 Satz 1 („während des Verfahrens über eine Sache nur“).
* Zwischen rechnerischem und verschobenem Ende der Dreimonatsfrist ist die Fortsetzung `offen`.

## Nicht modelliert

* **§ 28 Abs 2 im amtswegig einleitbaren Verfahren** (dort kein Ruhen durch Ausbleiben).
* **Insolvenzordnung** (Unterbrechung nach § 25 Abs 1 Z 4): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 29 AußStrG, OGH RS0132126, RS0120969, RS0122154, RS0128680 (Unterbrechung, Ruhen, Innehalten) | `notfrist_laeuft_im_ruhen`, `innehalten_grenzen`

namespace AustrianLawLean.AussStrG.Stillstand

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.RuhenVerfahren168 (fristLaeuftWaehrendRuhen mindestdauerRechnerisch mindestdauerEnde)
open AustrianLawLean.ZPO.UnterbrechungWirkung163 (fristendeNachAufnahme)

/-- **§ 25 Abs 1:** Die Ereignisse, die von selbst unterbrechen. -/
inductive Unterbrechungsfall where
  /-- Tod oder Verlust der Verfahrensfähigkeit der unvertretenen Partei (Z 1). -/
  | parteiStirbtOderVerliertFaehigkeit (unvertreten : Bool)
  /-- Tod oder Verlust der Vertretungsbefugnis des gesetzlichen Vertreters (Z 2). -/
  | gesetzlicherVertreterFaellt (parteiKannSelbstHandeln prozessbevollmaechtigtVertreten : Bool)
  /-- Tod oder Unfähigkeit von Rechtsanwalt oder Notar (Z 3). -/
  | anwaltOderNotarFaellt (vertretungGeboten : Bool)
  /-- Insolvenzeröffnung über das Vermögen einer Partei (Z 4). -/
  | insolvenz (inOSiehtUnterbrechungVor : Bool)
  /-- Das Gericht stellt infolge eines Krieges oder vergleichbaren Ereignisses die Amtstätigkeit ein (Z 5). -/
  | gerichtsstillstand
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1** (für Stillstandsgründe nach dem 31. Dezember 2004, § 203 Abs 5; Z 4 im heutigen Wortlaut ab 1. August 2010, die übrigen Ziffern seit 2005
    wortgleich): Tritt die Unterbrechung ein?
    * @key 20003047/p25/abs1/satz1
    * @key 20003047/p25/abs1/z1
    * @key 20003047/p25/abs1/z2
    * @key 20003047/p25/abs1/z3
    * @key 20003047/p25/abs1/z4
    * @key 20003047/p25/abs1/z5 -/
def unterbrechungVonSelbst (ereignisTag : Datum) (f : Unterbrechungsfall) : Option Ausgang :=
  Geltung.nurAb (match f with | .insolvenz _ => Geltung.fassungAb 25 1 | _ => Geltung.inkrafttreten) ereignisTag
    (match f with
     | .parteiStirbtOderVerliertFaehigkeit unvertreten => if unvertreten then .besteht else .ausgeschlossen
     | .gesetzlicherVertreterFaellt selbst bevollmaechtigt => if !selbst && !bevollmaechtigt then .besteht else .ausgeschlossen
     | .anwaltOderNotarFaellt geboten => if geboten then .besteht else .ausgeschlossen
     | .insolvenz io => if io then .besteht else .ausgeschlossen
     | .gerichtsstillstand => .besteht)

/-- **§ 25 Abs 2 Z 1:** Unterbrechung wegen einer Vorfrage: alle drei Voraussetzungen (RS0132126: kumulativ): anderes Verfahren anhängig oder von Amts wegen einzuleiten,
    erheblicher Aufwand beim Selbstlösen, keine unzumutbare Verzögerung (Wertungen). „kann“: `besteht` heißt, das Gericht darf. Zum Normprüfungsverfahren vor dem
    VfGH sagt die Funktion nichts: RS0116275 (AußStrG 1854) wendet § 190 ZPO analog an, was hier nicht modelliert ist; ein `ausgeschlossen` ist für diesen Fall keine Aussage.
    * @key 20003047/p25/abs2/satz1
    * @key 20003047/p25/abs2/z1 -/
def unterbrechungWegenVorfrage (ereignisTag : Datum) (anderesVerfahrenAnhaengigOderEinzuleiten erheblicherAufwand unzumutbareVerzoegerung : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 25 2 ereignisTag
    (match Wertung.und (Wertung.und anderesVerfahrenAnhaengigOderEinzuleiten erheblicherAufwand) (Wertung.nicht unzumutbareVerzoegerung) with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- **§ 25 Abs 2 Z 2:** Verdacht einer Straftat mit voraussichtlich maßgeblichem Einfluss.
    * @key 20003047/p25/abs2/z2 -/
def unterbrechungWegenStrafverdacht (ereignisTag : Datum) (verdacht massgeblicherEinfluss : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 25 2 ereignisTag (Ausgang.ausWertung (Wertung.und verdacht massgeblicherEinfluss))

/-- **§ 25 Abs 2 Z 3:** Verhinderung infolge Krieges und Besorgnis erheblicher Nachteile.
    * @key 20003047/p25/abs2/z3 -/
def unterbrechungWegenVerhinderung (ereignisTag : Datum) (verhindert erheblicheNachteileBesorgt : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 25 2 ereignisTag (Ausgang.ausWertung (Wertung.und verhindert erheblicheNachteileBesorgt))

/-- Art der Verfahrenshandlung während der Unterbrechung (§ 26 Abs 1). -/
inductive Handlung26 where
  /-- Dringend geboten. -/
  | dringend
  /-- Im Vorfragenfall (§ 25 Abs 2 Z 1, 2), ohne der Entscheidung vorzugreifen. -/
  | vorfragenfallNichtVorgreifend
  /-- Erlassung der Entscheidung, weil die Sache vor der Unterbrechung entscheidungsreif war. -/
  | entscheidungReifVorUnterbrechung
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1:** Darf das Gericht die Handlung während der Unterbrechung vornehmen?
    * @key 20003047/p26/abs1/satz1
    * @key 20003047/p26/abs1/satz2
    * @key 20003047/p26/abs1/satz3 -/
def handlungZulaessig : Handlung26 → Ausgang
  | .andere => .ausgeschlossen
  | _ => .besteht

/-- **§ 26 Abs 2 Satz 1 und 2:** Läuft eine Frist zur Vornahme einer Verfahrenshandlung weiter? Nur die vom Gericht für dringende Handlungen während der Unterbrechung gesetzte.
    * @key 20003047/p26/abs2/satz1
    * @key 20003047/p26/abs2/satz2 -/
def fristLaeuft (unterbrochen fuerDringendeHandlungWaehrendUnterbrechungGesetzt : Bool) : Ausgang :=
  if !unterbrochen || fuerDringendeHandlungWaehrendUnterbrechungGesetzt then .besteht else .ausgeschlossen

/-- **§ 26 Abs 2 Satz 3:** Hat eine sonstige Verfahrenshandlung während der Unterbrechung anderen Parteien gegenüber Wirkung? Keinerlei.
    * @key 20003047/p26/abs2/satz3 -/
def wirkungGegenueberAnderen (unterbrochen handlungDringendOderZulaessig : Bool) : Ausgang :=
  if unterbrochen && !handlungDringendOderZulaessig then .ausgeschlossen else .nichtGeregelt

/-- **§ 26 Abs 3 Satz 1 und 2:** Ist das unterbrochene Verfahren fortzusetzen? Auf Antrag, wenn die Gründe weggefallen sind; in amtswegig einleitbaren Verfahren auch von
    Amts wegen, wenn sonst schutzwürdige Belange gefährdet werden könnten (Wertung). Ob allein der Wegfall im anderen Fall zur amtswegigen Fortsetzung verpflichtet,
    sagt Abs 3 nicht (Satz 1 nennt den Antrag, Satz 2 die Gefährdung): dann `offen`. RS0128680 betrifft die unzumutbare Verzögerung, nicht den bloßen Wegfall.
    * @key 20003047/p26/abs3/satz1
    * @key 20003047/p26/abs3/satz2 -/
def fortsetzen (antragEinerPartei gruendeWeggefallen vonAmtsWegenEinleitbar : Bool) (belangeGefaehrdet : Wertung) : Ausgang :=
  if antragEinerPartei && gruendeWeggefallen then .besteht
  else if vonAmtsWegenEinleitbar && belangeGefaehrdet = .ja then .besteht
  else if gruendeWeggefallen then .offen
  else .nichtGeregelt

/-- **§ 26 Abs 3 Satz 3:** Unterbrochene Fristen beginnen mit Zustellung des Fortsetzungsbeschlusses von neuem, mit voller Länge (`ZPO.UnterbrechungWirkung163.fristendeNachAufnahme`).
    * @key 20003047/p26/abs3/satz3 -/
def fristNachFortsetzung (k : Fristkalender) (zustellungFortsetzungsbeschluss : Tag) (tage verbraucht : Nat) : Tag :=
  fristendeNachAufnahme k zustellungFortsetzungsbeschluss tage verbraucht

/-- Die Entscheidung, deren Anfechtbarkeit zu prüfen ist. -/
inductive Stillstandsbeschluss where
  /-- Anordnung der Unterbrechung. -/
  | anordnung
  /-- Ablehnung der Unterbrechung. -/
  | ablehnung
  /-- Verweigerung der Fortsetzung. -/
  | fortsetzungVerweigert
  /-- Fortsetzung. -/
  | fortsetzung
  deriving DecidableEq, Repr

/-- **§ 26 Abs 4:** Selbständig anfechtbar sind Anordnung der Unterbrechung und Verweigerung der Fortsetzung; über die anderen Beschlüsse sagt Abs 4 nichts.
    * @key 20003047/p26/abs4 -/
def selbstaendigAnfechtbar26 : Stillstandsbeschluss → Ausgang
  | .anordnung => .besteht
  | .fortsetzungVerweigert => .besteht
  | _ => .nichtGeregelt

/-- **§ 27 Abs 1:** Mit wem ist fortzusetzen? -/
inductive Fortsetzungsweise where
  /-- Mit dem in der Folge bestellten Vertreter (Z 1, 2). -/
  | mitBestelltemVertreter
  /-- Die Partei ist zur Bekanntgabe eines neuen Vertreters aufzufordern (Z 3). -/
  | aufforderungNeuerVertreter
  /-- Trotz fehlender Bekanntgabe nach Fristablauf mit Beschluss fortzusetzen. -/
  | fortsetzungOhneVertreter
  /-- Die Frist läuft noch. -/
  | fristLaeuftNoch
  /-- § 27 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 27 Abs 1:** Fortsetzung nach den Fällen des § 25 Abs 1. Wo das Verfahren nach § 25 Abs 1 nicht unterbrochen ist (vertretene Partei, keine gebotene Vertretung),
    regelt § 27 nichts.
    * @key 20003047/p27/abs1/satz1
    * @key 20003047/p27/abs1/satz2
    * @key 20003047/p27/abs1/satz3 -/
def fortsetzungsweise (f : Unterbrechungsfall) (neuerVertreterBekannt : Bool) (fristEnde : Option Tag) (heute : Tag) : Fortsetzungsweise :=
  match f with
  | .parteiStirbtOderVerliertFaehigkeit unvertreten => if unvertreten then .mitBestelltemVertreter else .nichtGeregelt
  | .gesetzlicherVertreterFaellt selbst bevollmaechtigt => if !selbst && !bevollmaechtigt then .mitBestelltemVertreter else .nichtGeregelt
  | .anwaltOderNotarFaellt geboten =>
    if !geboten then .nichtGeregelt
    else if neuerVertreterBekannt then .mitBestelltemVertreter
    else match fristEnde with
      | none => .aufforderungNeuerVertreter
      | some e => if heute ≤ e then .fristLaeuftNoch else .fortsetzungOhneVertreter
  | _ => .nichtGeregelt

/-- **§ 27 Abs 2:** Muss das Gericht die Einleitung des Vorfragenverfahrens anregen? Wenn zur Vorfrage unterbrochen wurde und jenes Verfahren von Amts wegen einzuleiten ist.
    * @key 20003047/p27/abs2 -/
def einleitungAnzuregen (wegenVorfrageUnterbrochen vorfrageVonAmtsWegenEinzuleiten : Bool) : Ausgang :=
  if wegenVorfrageUnterbrochen && vorfrageVonAmtsWegenEinzuleiten then .besteht else .nichtGeregelt

/-- **§ 28 Abs 1 und 5:** Ruhen durch Vereinbarung: mindestens zwei Parteien, alle vereinbaren ausdrücklich und alle zeigen an; wirksam mit der letzten Anzeige. Wurde das
    Verfahren schon einmal von Amts wegen fortgesetzt, braucht jede neuerliche Vereinbarung die Genehmigung des Gerichts (Abs 5); ob das der Fall war oder die
    Genehmigung vorliegt, ist eine Wertung (offen, wenn unbekannt).
    * @key 20003047/p28/abs1
    * @key 20003047/p28/abs5 -/
def ruhenDurchVereinbarung (ereignisTag : Datum) (parteien : Nat) (alleVereinbarenAusdruecklich : Bool) (letzteAnzeigeAm : Option Tag) (heute : Tag)
    (bereitsVonAmtsWegenFortgesetzt genehmigtVomGericht : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 28 1 ereignisTag
    (if parteien < 2 then .ausgeschlossen
     else match letzteAnzeigeAm with
      | some a =>
        if alleVereinbarenAusdruecklich && a ≤ heute then
          match Wertung.oder (Wertung.nicht bereitsVonAmtsWegenFortgesetzt) genehmigtVomGericht with
          | .ja => .besteht
          | .nein => .ausgeschlossen
          | .offen => .offen
        else .ausgeschlossen
      | none => .ausgeschlossen)

/-- **§ 28 Abs 2:** Ruhen durch Ausbleiben oder Weigerung in einem reinen Antragsverfahren mit mindestens zwei Parteien, alle mit Hinweis auf die Folge geladen.
    * @key 20003047/p28/abs2 -/
def ruhenDurchAusbleiben28 (ereignisTag : Datum) (parteien : Nat) (nurAufAntrag alleMitHinweisGeladen keineErschienenOderVerhandlungVerweigert : Bool) : Option Ausgang :=
  Geltung.nurGeltend 28 2 ereignisTag
    (if parteien < 2 || !nurAufAntrag || !alleMitHinweisGeladen then .ausgeschlossen
     else if keineErschienenOderVerhandlungVerweigert then .besteht else .ausgeschlossen)

/-- **§ 28 Abs 3 Satz 1:** Läuft eine Frist während des Ruhens? Notfristen ja, andere nicht (wie `ZPO.RuhenVerfahren168.fristLaeuftWaehrendRuhen`).
    * @key 20003047/p28/abs3/satz1 -/
def fristLaeuftWaehrendRuhen28 (ruht notfrist : Bool) : Ausgang := fristLaeuftWaehrendRuhen ruht notfrist

/-- **§ 28 Abs 3 Satz 2 und 3:** Darf vor Ablauf der drei Monate fortgesetzt werden? Bis zum rechnerischen Ende nicht; nach dem (mit § 126 ZPO verschobenen) Ende ja;
    dazwischen `offen`. In amtswegig einleitbaren Verfahren auch früher, wenn sonst schutzwürdige Belange gefährdet werden könnten.
    * @key 20003047/p28/abs3/satz2
    * @key 20003047/p28/abs3/satz3 -/
def fortsetzungNachRuhen (k : Fristkalender) (anzeige : Datum) (tag : Tag) (vonAmtsWegenEinleitbar : Bool) (belangeGefaehrdet : Wertung) : Ausgang :=
  if vonAmtsWegenEinleitbar && belangeGefaehrdet = .ja then .besteht
  else if tag ≤ mindestdauerRechnerisch anzeige then .ausgeschlossen
  else if mindestdauerEnde k anzeige < tag then .besteht
  else .offen

/-- **§ 28 Abs 4:** Wird nach Ablauf fortgesetzt? Auf Antrag einer Partei ja; in amtswegig einleitbaren Verfahren kann das Gericht auch von Amts wegen (`offen`: Ermessen).
    * @key 20003047/p28/abs4/satz1
    * @key 20003047/p28/abs4/satz2 -/
def fortsetzungNachAblauf (abgelaufen antragEinerPartei vonAmtsWegenEinleitbar : Bool) : Ausgang :=
  if !abgelaufen then .nichtGeregelt
  else if antragEinerPartei then .besteht
  else if vonAmtsWegenEinleitbar then .offen else .nichtGeregelt

/-- **§ 28 Abs 5:** Braucht eine neuerliche Ruhensvereinbarung die Genehmigung des Gerichts? Ja, wenn das Verfahren schon einmal von Amts wegen fortgesetzt wurde.
    * @key 20003047/p28/abs5 -/
def genehmigungNoetig (bereitsVonAmtsWegenFortgesetzt : Bool) : Ausgang :=
  if bereitsVonAmtsWegenFortgesetzt then .besteht else .nichtGeregelt

/-- **§ 28 Abs 6:** Selbständig anfechtbar ist die Verweigerung der Fortsetzung nach Ablauf.
    * @key 20003047/p28/abs6 -/
def verweigerungAnfechtbar (verweigertNachAblauf : Bool) : Ausgang :=
  if verweigertNachAblauf then .besteht else .nichtGeregelt

/-- **§ 29 Abs 1:** Darf das Gericht innehalten? Bei zu erwartender einvernehmlicher Regelung und ohne Gefährdung schutzwürdiger Belange (Wertungen).
    * @key 20003047/p29/abs1 -/
def innehaltenZulaessig (einigungZuErwarten belangeGefaehrdet : Wertung) : Ausgang :=
  match Wertung.und einigungZuErwarten (Wertung.nicht belangeGefaehrdet) with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 29 Abs 2 Satz 1 und 4:** Ist die Anordnung im Zeitrahmen? Insgesamt höchstens sechs Monate je Sache; darüber ausgeschlossen und selbständig anfechtbar.
    * @key 20003047/p29/abs2/satz1
    * @key 20003047/p29/abs4 -/
def innehaltenDauer (bisherigeMonate neueMonate : Nat) : Ausgang :=
  if bisherigeMonate + neueMonate ≤ 6 then .besteht else .ausgeschlossen

/-- **§ 29 Abs 4:** Ist der Beschluss selbständig anfechtbar? Wenn er gegen Abs 2 verstößt (Dauer); sonst sagt Abs 4 nichts.
    * @key 20003047/p29/abs4 -/
def innehaltenAnfechtbar (bisherigeMonate neueMonate : Nat) : Ausgang :=
  match innehaltenDauer bisherigeMonate neueMonate with
  | .ausgeschlossen => .besteht
  | _ => .nichtGeregelt

/-- **§ 29 Abs 2 Satz 2:** Während des Innehaltens nur dringend gebotene Handlungen.
    * @key 20003047/p29/abs2/satz2 -/
def handlungWaehrendInnehalten (dringend : Bool) : Ausgang :=
  if dringend then .besteht else .ausgeschlossen

/-- **§ 29 Abs 3:** Ist vor Ablauf fortzusetzen? Wenn die Voraussetzungen nicht mehr gegeben sind.
    * @key 20003047/p29/abs3 -/
def fortsetzungVorAblauf (voraussetzungenWeggefallen : Wertung) : Ausgang := Ausgang.ausWertung voraussetzungenWeggefallen

theorem unterbrechung_ausstrg_beispiele :
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.parteiStirbtOderVerliertFaehigkeit true) = some .besteht ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.parteiStirbtOderVerliertFaehigkeit false) = some .ausgeschlossen ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.gesetzlicherVertreterFaellt false false) = some .besteht ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.gesetzlicherVertreterFaellt true false) = some .ausgeschlossen ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.gesetzlicherVertreterFaellt false true) = some .ausgeschlossen ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.anwaltOderNotarFaellt true) = some .besteht ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.anwaltOderNotarFaellt false) = some .ausgeschlossen ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.insolvenz true) = some .besteht ∧ unterbrechungVonSelbst ⟨2026, 3, 1⟩ (.insolvenz false) = some .ausgeschlossen ∧
    unterbrechungVonSelbst ⟨2026, 3, 1⟩ .gerichtsstillstand = some .besteht ∧ unterbrechungVonSelbst ⟨2005, 1, 1⟩ .gerichtsstillstand = some .besteht ∧ unterbrechungVonSelbst ⟨2004, 12, 31⟩ .gerichtsstillstand = none ∧
    unterbrechungVonSelbst ⟨2010, 7, 31⟩ (.insolvenz true) = none ∧ unterbrechungVonSelbst ⟨2010, 8, 1⟩ (.insolvenz true) = some .besteht := by decide

theorem vorfrage_ausstrg_beispiele :
    unterbrechungWegenVorfrage ⟨2026, 3, 1⟩ .ja .ja .nein = some .besteht ∧ unterbrechungWegenVorfrage ⟨2026, 3, 1⟩ .nein .ja .nein = some .ausgeschlossen ∧
    unterbrechungWegenVorfrage ⟨2026, 3, 1⟩ .ja .nein .nein = some .ausgeschlossen ∧ unterbrechungWegenVorfrage ⟨2026, 3, 1⟩ .ja .ja .ja = some .ausgeschlossen ∧
    unterbrechungWegenVorfrage ⟨2026, 3, 1⟩ .ja .offen .nein = some .offen ∧
    unterbrechungWegenStrafverdacht ⟨2026, 3, 1⟩ .ja .ja = some .besteht ∧ unterbrechungWegenStrafverdacht ⟨2026, 3, 1⟩ .ja .nein = some .nichtGeregelt ∧
    unterbrechungWegenVerhinderung ⟨2026, 3, 1⟩ .ja .ja = some .besteht ∧ unterbrechungWegenVerhinderung ⟨2026, 3, 1⟩ .nein .ja = some .nichtGeregelt := by decide

theorem handlung26_beispiele :
    handlungZulaessig .dringend = .besteht ∧ handlungZulaessig .vorfragenfallNichtVorgreifend = .besteht ∧
    handlungZulaessig .entscheidungReifVorUnterbrechung = .besteht ∧ handlungZulaessig .andere = .ausgeschlossen ∧
    fristLaeuft true false = .ausgeschlossen ∧ fristLaeuft true true = .besteht ∧ fristLaeuft false false = .besteht ∧
    wirkungGegenueberAnderen true false = .ausgeschlossen ∧ wirkungGegenueberAnderen true true = .nichtGeregelt ∧
    wirkungGegenueberAnderen false false = .nichtGeregelt := by decide

theorem fortsetzen_beispiele :
    fortsetzen true true false .nein = .besteht ∧ fortsetzen false true false .nein = .offen ∧ fortsetzen false false true .ja = .besteht ∧
    fortsetzen false false false .ja = .nichtGeregelt ∧ fortsetzen true false false .nein = .nichtGeregelt ∧
    selbstaendigAnfechtbar26 .anordnung = .besteht ∧ selbstaendigAnfechtbar26 .fortsetzungVerweigert = .besteht ∧
    selbstaendigAnfechtbar26 .ablehnung = .nichtGeregelt ∧ selbstaendigAnfechtbar26 .fortsetzung = .nichtGeregelt := by decide

theorem fristNachFortsetzung_beginnt_neu (k : Fristkalender) (z : Tag) (tage a b : Nat) :
    fristNachFortsetzung k z tage a = fristNachFortsetzung k z tage b := rfl

theorem fristNachFortsetzung_beispiel : fristNachFortsetzung kalender2026 (tagNr 2026 3 2) 14 9 = tagNr 2026 3 16 := by decide

theorem fortsetzungsweise_beispiele :
    fortsetzungsweise (.parteiStirbtOderVerliertFaehigkeit true) false none 1 = .mitBestelltemVertreter ∧
    fortsetzungsweise (.gesetzlicherVertreterFaellt false false) false none 1 = .mitBestelltemVertreter ∧
    fortsetzungsweise (.anwaltOderNotarFaellt true) false none 1 = .aufforderungNeuerVertreter ∧
    fortsetzungsweise (.anwaltOderNotarFaellt true) true none 1 = .mitBestelltemVertreter ∧
    fortsetzungsweise (.anwaltOderNotarFaellt true) false (some 10) 10 = .fristLaeuftNoch ∧
    fortsetzungsweise (.anwaltOderNotarFaellt true) false (some 10) 11 = .fortsetzungOhneVertreter ∧
    fortsetzungsweise (.anwaltOderNotarFaellt false) false none 1 = .nichtGeregelt ∧
    fortsetzungsweise (.parteiStirbtOderVerliertFaehigkeit false) false none 1 = .nichtGeregelt ∧
    fortsetzungsweise (.gesetzlicherVertreterFaellt true false) false none 1 = .nichtGeregelt ∧
    fortsetzungsweise (.gesetzlicherVertreterFaellt false true) false none 1 = .nichtGeregelt ∧
    fortsetzungsweise .gerichtsstillstand false none 1 = .nichtGeregelt ∧ fortsetzungsweise (.insolvenz true) false none 1 = .nichtGeregelt ∧
    einleitungAnzuregen true true = .besteht ∧ einleitungAnzuregen true false = .nichtGeregelt ∧ einleitungAnzuregen false true = .nichtGeregelt := by decide

theorem ruhen_ausstrg_beispiele :
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .nein .nein = some .besteht ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 11) 10 .nein .nein = some .ausgeschlossen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 1 true (some 10) 10 .nein .nein = some .ausgeschlossen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 false (some 10) 10 .nein .nein = some .ausgeschlossen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true none 10 .nein .nein = some .ausgeschlossen ∧
    ruhenDurchAusbleiben28 ⟨2026, 3, 1⟩ 2 true true true = some .besteht ∧
    ruhenDurchAusbleiben28 ⟨2026, 3, 1⟩ 1 true true true = some .ausgeschlossen ∧
    ruhenDurchAusbleiben28 ⟨2026, 3, 1⟩ 2 false true true = some .ausgeschlossen ∧
    ruhenDurchAusbleiben28 ⟨2026, 3, 1⟩ 2 true false true = some .ausgeschlossen ∧
    ruhenDurchAusbleiben28 ⟨2026, 3, 1⟩ 2 true true false = some .ausgeschlossen := by decide

theorem ruhen_nach_amtswegiger_fortsetzung :
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .ja .nein = some .ausgeschlossen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .ja .ja = some .besteht ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .ja .offen = some .offen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .offen .nein = some .offen ∧
    ruhenDurchVereinbarung ⟨2026, 3, 1⟩ 2 true (some 10) 10 .nein .nein = some .besteht := by decide

theorem notfrist_laeuft_im_ruhen :
    fristLaeuftWaehrendRuhen28 true true = .besteht ∧ fristLaeuftWaehrendRuhen28 true false = .ausgeschlossen := by decide

/-- Anzeige 15. Jänner 2026: rechnerisches Ende 15. April (Mittwoch), also ab 16. April. -/
theorem fortsetzungNachRuhen_grenzen :
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 15⟩ (tagNr 2026 4 15) false .nein = .ausgeschlossen ∧
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 15⟩ (tagNr 2026 4 16) false .nein = .besteht ∧
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 15⟩ (tagNr 2026 4 1) true .ja = .besteht ∧
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 15⟩ (tagNr 2026 4 1) false .ja = .ausgeschlossen ∧
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 3⟩ (tagNr 2026 4 4) false .nein = .offen := by decide

theorem nachAblauf_beispiele :
    fortsetzungNachAblauf true true false = .besteht ∧ fortsetzungNachAblauf true false true = .offen ∧
    fortsetzungNachAblauf true false false = .nichtGeregelt ∧ fortsetzungNachAblauf false true true = .nichtGeregelt ∧
    genehmigungNoetig true = .besteht ∧ genehmigungNoetig false = .nichtGeregelt ∧ verweigerungAnfechtbar true = .besteht ∧
    verweigerungAnfechtbar false = .nichtGeregelt := by decide

theorem innehalten_grenzen :
    innehaltenDauer 0 6 = .besteht ∧ innehaltenDauer 0 7 = .ausgeschlossen ∧ innehaltenDauer 4 2 = .besteht ∧ innehaltenDauer 4 3 = .ausgeschlossen ∧
    innehaltenAnfechtbar 4 3 = .besteht ∧ innehaltenAnfechtbar 4 2 = .nichtGeregelt ∧ handlungWaehrendInnehalten true = .besteht ∧
    handlungWaehrendInnehalten false = .ausgeschlossen ∧ fortsetzungVorAblauf .ja = .besteht ∧ fortsetzungVorAblauf .nein = .nichtGeregelt := by decide

theorem innehaltenZulaessig_beispiele :
    innehaltenZulaessig .ja .nein = .besteht ∧ innehaltenZulaessig .ja .ja = .ausgeschlossen ∧ innehaltenZulaessig .nein .nein = .ausgeschlossen ∧
    innehaltenZulaessig .offen .nein = .offen := by decide

/-- § 25 Abs 2 ist seit 2005 wortgleich. -/
theorem fassung25_grenzen :
    unterbrechungWegenVorfrage ⟨2004, 12, 31⟩ .ja .ja .nein = none ∧ unterbrechungWegenVorfrage ⟨2005, 1, 1⟩ .ja .ja .nein = some .besteht ∧
    unterbrechungWegenStrafverdacht ⟨2004, 12, 31⟩ .ja .ja = none ∧ unterbrechungWegenStrafverdacht ⟨2005, 1, 1⟩ .ja .ja = some .besteht ∧
    unterbrechungWegenVerhinderung ⟨2004, 12, 31⟩ .ja .ja = none ∧ unterbrechungWegenVerhinderung ⟨2005, 1, 1⟩ .ja .ja = some .besteht := by decide

/-- Anzeige 3. Jänner 2026: rechnerisches Ende am Karfreitag, verschoben auf den 7. April. An diesem Tag noch `offen`, ab dem 8. April zulässig. -/
theorem fortsetzungNachRuhen_am_verschobenen_ende :
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 3⟩ (tagNr 2026 4 7) false .nein = .offen ∧
    fortsetzungNachRuhen kalender2026 ⟨2026, 1, 3⟩ (tagNr 2026 4 8) false .nein = .besteht := by decide

end AustrianLawLean.AussStrG.Stillstand
