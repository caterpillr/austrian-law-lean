import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Pflichten, Haftung, Befugnisse und Überwachung des Insolvenzverwalters (§§ 81, 81a, 83, 84 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 81 (`NOR40236936`), § 81a (`NOR40117938`), § 83 (`NOR40236937`), § 84 (`NOR40118469`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 (`NOR40236941`, gerechnet in `IO.Glaeubigerausschuss`), § 117 (`NOR40181497`), § 177 (`NOR40118011`).

* **§ 81 Abs 1:** Der Verwalter hat „die durch den Gegenstand seiner Geschäftsführung gebotene Sorgfalt (§ 1299 ABGB) anzuwenden“.
* **§ 81 Abs 2 und 3:** Er wahrt „die gemeinsamen Interessen“ und „ist allen Beteiligten für Vermögensnachteile, die er ihnen durch pflichtwidrige Führung seines Amtes verursacht, verantwortlich“.
* **§ 81 Abs 4:** Er hat seine Aufgaben „selbst auszuüben“. Dritte kann er für einzelne Tätigkeiten „mit Zustimmung des Gerichtes heranziehen“; sie „darf nur erteilt werden, wenn die betreffende Tätigkeit besondere Schwierigkeiten bietet“, der Dritte „geeignet und verläßlich ist und eine wesentliche Schmälerung der Masse nicht zu gewärtigen ist“.
* **§ 81a:** Er hat sich „unverzüglich genaue Kenntnis zu verschaffen“ über sechs Punkte, von der wirtschaftlichen Lage bis zu „Haftungserklärungen Dritter“, und „spätestens bis zur Berichtstagsatzung zu prüfen“, ob eine Fortführung und ein Sanierungsplan möglich sind.
* **§ 83 Abs 1:** Gegenüber Dritten darf er alle Geschäfte seines Amtes abschließen, „außer in den Fällen des § 117“ und soweit nicht das Gericht im Einzelfall „eine Beschränkung der Befugnisse des Insolvenzverwalters verfügt und dem Dritten bekannt gegeben hat“.
* **§ 84 Abs 1 und 2:** Das Gericht überwacht ihn, kann Weisungen erteilen, „durch Geldstrafen anhalten und in dringenden Fällen auf seine Kosten und Gefahr“ einen besonderen Verwalter bestellen.
* **§ 84 Abs 3:** Über Beschwerden „eines Gläubigers, eines Mitglieds des Gläubigerausschusses oder des Schuldners“ entscheidet das Insolvenzgericht. „Gegen dessen Entscheidung ist kein Rechtsmittel zulässig.“
* **§ 117 Abs 1:** Der „Genehmigung des Gläubigerausschusses und des Insolvenzgerichts“ bedürfen Verkauf oder Verpachtung des Unternehmens oder eines Anteils daran, „des gesamten beweglichen Anlage- und Umlaufvermögens oder eines für den Betrieb notwendigen Teils davon“ und „die freiwillige Veräußerung oder Verpachtung einer unbeweglichen Sache“. Ist kein Ausschuss bestellt, tritt das Gericht an seine Stelle (§ 90).

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 81 3/106, § 81a 2/5, § 83 1/34, § 84 9/32; VwGH: § 81 0/137, § 81a 13/6, § 83 9/158, § 84 0/1 (nicht ausgewertet; sie betreffen vor allem Abgaben und Gewerberecht); VfGH: § 81 2/2. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 1 Ob 235/16i, 17 Ob 16/19f, 8 Ob 3/07k, 8 Ob 289/97a, 1 Ob 2050/96v, 8 Ob 80/21d, 8 Ob 147/19d, 8 Ob 36/23m, 8 Ob 74/02v.

* **OGH RS0110545** (zur KO, zuletzt 2017): Die Haftung »greift nur ein, wenn er konkursspezifische Pflichten verletzt«.
* **OGH RS0065416** (zur KO, zuletzt 2023): Sie ist »nicht bloß subsidiär«, setzt aber Verschulden voraus.
* **OGH RS0065408** (zur KO, zuletzt 2012): Beteiligt ist, wessen Rechtsstellung »von der Gestaltung des Konkursverfahrens beeinflusst wird«, soweit ihn der Verwalter schützen muss; auch der Schuldner für sein Vermögen außerhalb der Masse.
* **OGH 1 Ob 2050/96v, RS0106337** (zur KO, zuletzt 2018): Maßstab sind die Kenntnisse, die bei einem Verwalter aus seinem Berufsstand »gewöhnlich vorauszusetzen sind«. **RS0120253** (zuletzt 2017): Zu Beginn »nicht überspannt«.
* **OGH 8 Ob 3/07k, RS0122099** (zur KO, zuletzt 2026): Verliert die Masse einen Prozess und kann die Kosten nicht zahlen, haftet der Verwalter dem Gegner »nicht nach § 81 Abs 3 KO, sondern nur nach allgemeinen zivilrechtlichen Grundsätzen, somit nach § 1295 Abs 2 ABGB«.
* **OGH 1 Ob 235/16i, RS0131466** (2017): Schäden aller Gläubiger (Gemeinschaftsschäden) kann während des Verfahrens nur ein neuer Verwalter geltend machen, oder sie werden bei der Rechnungslegung berücksichtigt. Nach der Aufhebung kann jeder Gläubiger seinen Anteil selbst verlangen, »solange das Insolvenzgericht nicht« eine Nachtragsverteilung mit einem neuen Verwalter angeordnet hat. Zur Beweislast: Der Verwalter muss beweisen, dass er die »geforderte objektive Sorgfalt« eingehalten hat (§ 1298 ABGB).
* **OGH 17 Ob 16/19f, RS0132773** (2019): Wegen eines Einzelschadens kann der Verwalter nach der Aufhebung »nur vom Geschädigten geklagt werden«, nicht vom Schuldner anstelle der geschädigten Bank.
* **OGH 8 Ob 289/97a, RS0109123, RS0109122** (zur KO, zuletzt 2014): § 81 Abs 4 beschränkt nur »im Innenverhältnis«: Der Vertrag mit einem Dritten ist auch ohne Zustimmung gültig; der Verwalter haftet der Masse für die Kosten und nach § 1313a ABGB für Fehler des Dritten. Nach außen beschränken nur § 117, der »Konkurszweck« und bekannt gegebene Verfügungen des Gerichts.
* **OGH 8 Ob 147/19d, 8 Ob 36/23m, RS0114471** (zuletzt 2023): Dem Verwalter, »nicht jedoch dem einzelnen Gläubiger«, »steht gegen Weisungen des Konkursgerichtes an den Masseverwalter (Sachwalter der Gläubiger) im Verwertungsverfahren ein Rekursrecht zu«. Beide Entscheidungen sagen es für Weisungen allgemein: Grundsätzlich gilt der Rechtsmittelausschluss des § 84 Abs 3; davon ist »der Insolvenzverwalter, nicht hingegen der Schuldner ausgenommen«.
* **OGH 8 Ob 80/21d, RS0133768** (2021): Die Überwachung erfasst »alle Tätigkeitsbereiche«. Auch wenn das Gericht eine beantragte Weisung ablehnt, gibt es kein Rechtsmittel. **RS0119457** (zuletzt 2021): Der Ausschluss ist verfassungsrechtlich unbedenklich.
* **OGH 8 Ob 74/02v, RS0117185** (zur KO, 2002): Einen Einzelschaden kann der Geschädigte »bereits während des Konkurses unmittelbar im streitigen Rechtsweg« einklagen. Die Verjährung von drei Jahren läuft deshalb auch schon während des Verfahrens, ab Kenntnis von Schaden und Schädiger.
* **OGH 1 Ob 2050/96v, RS0106333** (zur KO, zuletzt 2002): Das Gericht muss den Verwalter nicht »auf Schritt und Tritt« überwachen.
* **VfGH G 74/2025** (5. Juni 2025): Der Antrag eines Beteiligten, unter anderem § 81 IO aufzuheben, ist im Insolvenzverfahren unzulässig.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP zu § 83: Nach außen wirkt nur noch die Genehmigung nach § 117; bei § 116 wäre eine Einschränkung ‚weder geboten noch zweckmäßig‘.

## Befunde

* **Ein Fehler des Verwalters trifft oft alle Gläubiger; dann kann der Einzelne während des Verfahrens nicht klagen** (`io_verwalterhaftung_klage`), sondern erst nach der Aufhebung, und nur auf seinen Anteil (`io_verwalterhaftung_anteil`).
* **Dass er sorgfältig gearbeitet hat, muss der Verwalter beweisen** (`io_verwalterhaftung_beweis`), nicht der Gläubiger das Gegenteil.
* **Kann die Masse nach einem verlorenen eigenen Prozess die Kosten nicht zahlen, haftet der Verwalter dem Gegner dafür nicht nach § 81 Abs 3** (`io_verwalterhaftung`), sondern nur in krassen Fällen nach § 1295 Abs 2 ABGB.
* **Wer mit dem Verwalter Verträge schließt, darf sich in der Regel auf ihn verlassen** (`io_verwalter_vertrag`), nicht aber beim Kauf des Unternehmens oder einer Liegenschaft.
* **Gegen Entscheidungen des Gerichts über Beschwerden gibt es kein Rechtsmittel** (`io_verwalter_aufsicht_rekurs`).

## Auslegung

* **Einzelschaden während des Verfahrens:** Die Klage ist auch vor der Aufhebung möglich (8 Ob 74/02v).
* **Beweis von Schaden, Pflichtverletzung und Ursache:** 1 Ob 235/16i spricht nur über die Sorgfalt. Für die übrigen Voraussetzungen gilt die allgemeine Regel, dass sie beweisen muss, wer Ersatz verlangt; so liest es das Modell.
* **Andere Schäden eines Prozessgegners:** RS0122099 betrifft nur den Kostenschaden aus einem verlorenen Aktivprozess einer unzulänglichen Masse. Ob der Gegner sonst Beteiligter ist, bleibt `offen`.
* **Konkurszweck** (RS0109122): Ein Geschäft, das dem Zweck des Verfahrens widerspricht, bindet die Masse nicht. Wann das so ist, bleibt Wertung.
* **„Gegen diesen Beschluß“** (§ 81 Abs 4 letzter Satz): gelesen als der Beschluss über die Prüfung durch Sachverständige (Satz 4). Ob auch die Zustimmung nach Satz 2 unanfechtbar ist, bleibt `offen`.
* **Weisungen außerhalb der Verwertung:** Der Rechtssatz RS0114471 spricht nur vom Verwertungsverfahren, 8 Ob 147/19d und 8 Ob 36/23m von jeder Weisung, soweit eine »Sonderregelung« fehlt. Das Modell folgt den Entscheidungen.
* **Beschwerde als Antrag auf Weisung:** Ein Antrag eines Gläubigers, dem Verwalter etwas aufzutragen, ist eine Beschwerde (8 Ob 80/21d).
* **Rekurs des Verwalters gegen die Entscheidung über eine Beschwerde:** § 84 Abs 3 schließt „kein Rechtsmittel“ für alle aus. Enthält sie eine Weisung an ihn, kommt sein Rekursrecht nach RS0114471 in Betracht: `offen`.

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Die Änderungen der §§ 81 und 83 vom 27. Juli 2021 ändern an den gerechneten Regeln nichts. Die Funktionen kennen diese Stichtage nicht.
* **Sanierungsverwalter:** § 81 Abs 2 und 3 gelten für ihn entsprechend (§ 177 Abs 2); für sein Handeln nach außen gilt § 177 Abs 1.

## Nicht modelliert

* Rechnungslegung (§§ 121 ff), Höhe der Geldstrafen, Verjährung der Haftung, Haftpflichtversicherung, Haftung nach Abgabenrecht, Ermächtigungsurkunde (§ 83 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 81a, 83, 84 IO (Pflichten, Haftung, Befugnisse und Überwachung des Insolvenzverwalters), OGH 1 Ob 235/16i, 17 Ob 16/19f, 8 Ob 3/07k, 8 Ob 289/97a, 8 Ob 80/21d | `io_verwalterhaftung`, `io_verwalterhaftung_beweis`, `io_verwalterhaftung_klage`, `io_verwalterhaftung_anteil`, `io_verwalter_dritte`, `io_verwalter_berichtstagsatzung`, `io_verwalter_vertrag`, `io_verwalter_aufsicht`, `io_verwalter_aufsicht_rekurs`

namespace AustrianLawLean.IO.Verwalterpflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (Vorhaben genehmigt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Haftung (§ 81 Abs 1 bis 3) -/

/-- Wer den Schaden hat. -/
inductive Geschaedigter where
  /-- Ein Insolvenz-, Masse-, Aussonderungs- oder Absonderungsgläubiger. -/
  | glaeubiger
  /-- Der Schuldner für sein Vermögen außerhalb der Masse. -/
  | schuldner
  /-- Der Gegner in einem Prozess der Masse. `kostenschaden`: Es geht um seine Kosten, weil die Masse einen selbst geführten Prozess (Aktivprozess) verloren hat und nicht zahlen kann (RS0122099). -/
  | prozessgegner (kostenschaden : Bool)
  /-- Jemand anderer; ob er in diesem Sinn beteiligt ist (RS0065408). -/
  | anderer (beteiligt : Wertung)
  deriving DecidableEq, Repr

/-- § 81 Abs 1 und 3: Haftet der Verwalter dieser Person? `pflichtverletzung`: Er hat eine Pflicht verletzt, die ihn gerade als Insolvenzverwalter trifft. `verschulden`: Er hat die Sorgfalt nach § 1299 ABGB nicht eingehalten. `nachteil`: Die Person hat dadurch einen Vermögensnachteil. Für den Kostenschaden des Prozessgegners bleibt § 1295 Abs 2 ABGB.
    * @key p81/abs1
    * @key p81/abs3
    * @nicht-modelliert p81/abs2: Abwägung zwischen gemeinsamen und Sonderinteressen. -/
def haftung (pflichtverletzung verschulden nachteil : Wertung) (g : Geschaedigter) : Ausgang :=
  let grund := (pflichtverletzung.und verschulden).und nachteil
  match g with
  | .glaeubiger | .schuldner => folgeWenn grund
  | .prozessgegner true => .ausgeschlossen
  | .prozessgegner false => folgeWenn (grund.und .offen)
  | .anderer beteiligt => folgeWenn (grund.und beteiligt)

/-- Pflichtverletzung, Verschulden und Nachteil müssen zusammenkommen; der Kostenschaden des Prozessgegners fällt nicht unter § 81 Abs 3, andere Schäden sind offen. -/
theorem io_verwalterhaftung :
    haftung .ja .ja .ja .glaeubiger = .besteht ∧ haftung .ja .ja .ja .schuldner = .besteht ∧ haftung .nein .ja .ja .glaeubiger = .nichtGeregelt ∧ haftung .ja .nein .ja .glaeubiger = .nichtGeregelt ∧ haftung .ja .ja .nein .glaeubiger = .nichtGeregelt ∧ haftung .ja .offen .ja .glaeubiger = .offen ∧
    haftung .ja .ja .ja (.prozessgegner true) = .ausgeschlossen ∧ haftung .ja .ja .ja (.prozessgegner false) = .offen ∧ haftung .nein .ja .ja (.prozessgegner false) = .nichtGeregelt ∧ haftung .ja .ja .ja (.anderer .ja) = .besteht ∧ haftung .ja .ja .ja (.anderer .nein) = .nichtGeregelt ∧ haftung .ja .ja .ja (.anderer .offen) = .offen := by
  decide

/-- Was im Prozess gegen den Verwalter zu beweisen ist. -/
inductive Beweisthema where
  /-- Dass ein Schaden entstanden ist. -/
  | schaden
  /-- Dass der Verwalter eine Pflicht als Insolvenzverwalter verletzt hat. -/
  | pflichtverletzung
  /-- Dass der Schaden daher kommt. -/
  | ursache
  /-- Ob er sorgfältig gearbeitet hat (§ 1299 ABGB). -/
  | sorgfalt
  deriving DecidableEq, Repr

/-- Wer den Beweis führen muss. -/
inductive Beweispflichtiger where
  /-- Wer Ersatz verlangt. -/
  | geschaedigter
  /-- Der Insolvenzverwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- § 81 Abs 1 mit §§ 1298, 1299 ABGB, 1 Ob 235/16i: Wer trägt die Beweislast? Bei allem außer der Sorgfalt nach der allgemeinen Regel (Lesart, siehe Kopf). -/
def beweislast : Beweisthema → Beweispflichtiger
  | .schaden | .pflichtverletzung | .ursache => .geschaedigter
  | .sorgfalt => .verwalter

/-- Nur die Sorgfalt muss der Verwalter beweisen. -/
theorem io_verwalterhaftung_beweis :
    beweislast .schaden = .geschaedigter ∧ beweislast .pflichtverletzung = .geschaedigter ∧ beweislast .ursache = .geschaedigter ∧ beweislast .sorgfalt = .verwalter := by
  decide

/-- Wen der Schaden trifft. -/
inductive Schaden where
  /-- Gemeinschaftsschaden: Die Masse ist kleiner, alle Insolvenzgläubiger bekommen weniger. -/
  | gemeinschaft
  /-- Einzelschaden: Er trifft nur eine Person, etwa eine Bank mit Pfandrecht. -/
  | einzel
  deriving DecidableEq, Repr

/-- Stand des Verfahrens. -/
inductive Stand where
  /-- Es läuft noch. -/
  | laufend
  /-- Es ist aufgehoben. `nachtragsverteilung`: Das Gericht hat eine Nachtragsverteilung angeordnet und dafür einen neuen Verwalter bestellt. -/
  | aufgehoben (nachtragsverteilung : Bool)
  deriving DecidableEq, Repr

/-- Wer klagt. -/
inductive Klaeger where
  /-- Ein geschädigter Gläubiger; bei einem Gemeinschaftsschaden nur auf seinen Anteil. -/
  | geschaedigter
  /-- Ein neuer Insolvenzverwalter für die Masse. -/
  | neuerVerwalter
  /-- Jemand, der den Schaden nicht selbst hat. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 81 Abs 3 mit 1 Ob 235/16i und 17 Ob 16/19f: Kann diese Person den Schaden gegen den Verwalter einklagen?
    * @key p81/abs3 -/
def klagelegitimation (s : Schaden) (stand : Stand) (k : Klaeger) : Ausgang :=
  match s, stand, k with
  | _, _, .anderer => .ausgeschlossen
  | .einzel, _, .geschaedigter => .besteht
  | .einzel, _, .neuerVerwalter => .ausgeschlossen
  | .gemeinschaft, .laufend, .neuerVerwalter | .gemeinschaft, .aufgehoben true, .neuerVerwalter | .gemeinschaft, .aufgehoben false, .geschaedigter => .besteht
  | .gemeinschaft, .laufend, .geschaedigter | .gemeinschaft, .aufgehoben true, .geschaedigter | .gemeinschaft, .aufgehoben false, .neuerVerwalter => .ausgeschlossen

/-- Ein zu billiger Verkauf aus der Masse schadet allen: Während des Verfahrens klagt nur ein neuer Verwalter, danach jeder Gläubiger für sich. Der Schaden der Pfandgläubigerin gehört nur ihr. -/
theorem io_verwalterhaftung_klage :
    klagelegitimation .gemeinschaft .laufend .geschaedigter = .ausgeschlossen ∧ klagelegitimation .gemeinschaft .laufend .neuerVerwalter = .besteht ∧ klagelegitimation .gemeinschaft (.aufgehoben false) .geschaedigter = .besteht ∧ klagelegitimation .gemeinschaft (.aufgehoben true) .geschaedigter = .ausgeschlossen ∧ klagelegitimation .gemeinschaft (.aufgehoben true) .neuerVerwalter = .besteht ∧ klagelegitimation .gemeinschaft (.aufgehoben false) .neuerVerwalter = .ausgeschlossen ∧
    klagelegitimation .einzel (.aufgehoben false) .geschaedigter = .besteht ∧ klagelegitimation .einzel .laufend .geschaedigter = .besteht ∧ klagelegitimation .einzel .laufend .neuerVerwalter = .ausgeschlossen ∧ klagelegitimation .einzel (.aufgehoben false) .anderer = .ausgeschlossen ∧ klagelegitimation .gemeinschaft (.aufgehoben false) .anderer = .ausgeschlossen := by
  decide

/-- Der Anteil eines Gläubigers am Gemeinschaftsschaden, in Cent, nach dem Verhältnis der Forderungen wie bei der Verteilung. `none`: keine Forderungen. -/
def schadensanteil (schaden forderung alleForderungen : Nat) : Option Nat :=
  if alleForderungen = 0 then none else some (schaden * forderung / alleForderungen)

/-- Die Masse ist um 50.000 Euro zu klein, eigene Forderung 8.000 von insgesamt 200.000 Euro: 2.000 Euro. -/
theorem io_verwalterhaftung_anteil : schadensanteil 5000000 800000 20000000 = some 200000 ∧ schadensanteil 5000000 0 0 = none := by
  decide

/-! ## Dritte heranziehen (§ 81 Abs 4) -/

/-- § 81 Abs 4 Satz 1 bis 4: Darf das Gericht der Heranziehung eines Dritten zustimmen oder eine Prüfung durch Sachverständige anordnen? `schwierig`: Die Tätigkeit bietet besondere Schwierigkeiten. `schmaelerung`: Die Masse würde wesentlich geschmälert.
    * @key p81/abs4/satz1
    * @key p81/abs4/satz2
    * @key p81/abs4/satz3
    * @key p81/abs4/satz4 -/
def dritteZulaessig (schwierig geeignetUndVerlaesslich schmaelerung : Wertung) : Ausgang :=
  match (schwierig.und geeignetUndVerlaesslich).und schmaelerung.nicht with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Alle drei Voraussetzungen sind nötig. -/
theorem io_verwalter_dritte :
    dritteZulaessig .ja .ja .nein = .besteht ∧ dritteZulaessig .nein .ja .nein = .ausgeschlossen ∧ dritteZulaessig .ja .nein .nein = .ausgeschlossen ∧ dritteZulaessig .ja .ja .ja = .ausgeschlossen ∧ dritteZulaessig .ja .ja .offen = .offen := by
  decide

/-! ## Was bis zur Berichtstagsatzung zu tun ist (§ 81a) -/

/-- Was der Verwalter klären muss. -/
inductive Aufgabe where
  /-- Abs 1 Z 1: wirtschaftliche Lage. -/
  | wirtschaftlicheLage
  /-- Abs 1 Z 2: bisherige Geschäftsführung. -/
  | geschaeftsfuehrung
  /-- Abs 1 Z 3: Ursachen des Vermögensverfalls. -/
  | ursachen
  /-- Abs 1 Z 4: Gefährdung von Arbeitsplätzen. -/
  | arbeitsplaetze
  /-- Abs 1 Z 5: Haftungserklärungen Dritter. -/
  | haftungenDritter
  /-- Abs 1 Z 6: andere wichtige Umstände für die Gläubiger. -/
  | wichtigeUmstaende
  /-- Abs 3 Z 1: ob eine Fortführung möglich ist. -/
  | fortfuehrung
  /-- Abs 3 Z 2: ob ein Sanierungsplan im gemeinsamen Interesse liegt und erfüllbar ist. -/
  | sanierungsplan
  deriving DecidableEq, Repr

/-- § 81a Abs 1 und 3: Welche Aufgaben sind am Tag der Berichtstagsatzung offen? Für Abs 1 („unverzüglich“) ist das nur die äußerste Grenze. `erledigt`: Aufgabe und Tag. `unternehmen`: Der Schuldner hat ein Unternehmen; sonst entfallen Fortführung und Arbeitsplätze.
    * @key p81a/abs1/satz1
    * @key p81a/abs1/z1
    * @key p81a/abs1/z2
    * @key p81a/abs1/z3
    * @key p81a/abs1/z4
    * @key p81a/abs1/z5
    * @key p81a/abs1/z6
    * @key p81a/abs3/satz2
    * @key p81a/abs3/z1
    * @key p81a/abs3/z2
    * @nicht-modelliert p81a/abs2: Ermittlung der Masse, Prüfung der Forderungen, Prozesse.
    * @nicht-modelliert p81a/abs3/satz1: Unverzügliche erste Prüfung der Fortführung. -/
def offeneAufgaben (unternehmen : Bool) (erledigt : List (Aufgabe × Datum)) (berichtstagsatzung : Datum) : List Aufgabe :=
  let alle : List Aufgabe := [.wirtschaftlicheLage, .geschaeftsfuehrung, .ursachen, .arbeitsplaetze, .haftungenDritter, .wichtigeUmstaende, .fortfuehrung, .sanierungsplan]
  let noetig := alle.filter (fun a => unternehmen || (a ≠ .arbeitsplaetze && a ≠ .fortfuehrung))
  noetig.filter (fun a => !erledigt.any (fun e => e.1 = a && Datum.le e.2 berichtstagsatzung))

/-- Berichtstagsatzung am 10. Mai 2027: Die Fortführung wurde am selben Tag geprüft, der Sanierungsplan erst danach. -/
theorem io_verwalter_berichtstagsatzung :
    let e : List (Aufgabe × Datum) := [(.wirtschaftlicheLage, ⟨2027, 3, 10⟩), (.geschaeftsfuehrung, ⟨2027, 3, 10⟩), (.ursachen, ⟨2027, 3, 10⟩), (.haftungenDritter, ⟨2027, 3, 12⟩), (.wichtigeUmstaende, ⟨2027, 4, 1⟩), (.fortfuehrung, ⟨2027, 5, 10⟩), (.sanierungsplan, ⟨2027, 5, 11⟩)]
    offeneAufgaben true e ⟨2027, 5, 10⟩ = [.arbeitsplaetze, .sanierungsplan] ∧ offeneAufgaben false e ⟨2027, 5, 11⟩ = [] ∧ offeneAufgaben false [] ⟨2027, 5, 10⟩ = [.wirtschaftlicheLage, .geschaeftsfuehrung, .ursachen, .haftungenDritter, .wichtigeUmstaende, .sanierungsplan] ∧
    offeneAufgaben true [] ⟨2027, 5, 10⟩ = [.wirtschaftlicheLage, .geschaeftsfuehrung, .ursachen, .arbeitsplaetze, .haftungenDritter, .wichtigeUmstaende, .fortfuehrung, .sanierungsplan] := by
  decide

/-! ## Verträge mit Dritten (§ 83) -/

/-- Ein Geschäft des Verwalters mit einem Dritten. -/
structure Geschaeft where
  /-- Was er verkauft oder verpachtet (§ 117 Abs 1); `keines` bei allen anderen Geschäften. -/
  vorhaben : Vorhaben
  /-- Der Gläubigerausschuss hat genehmigt; `none`, wenn keiner bestellt ist (§ 90). -/
  ausschuss : Option Bool
  /-- Das Insolvenzgericht hat genehmigt. -/
  gericht : Bool
  /-- Das Gericht hat die Befugnisse beschränkt; `some` sagt, ob es das dem Dritten bekannt gegeben hat. -/
  beschraenkung : Option Bool
  /-- Es widerspricht dem Zweck des Verfahrens (RS0109122). -/
  zweckwidrig : Wertung
  /-- Der Verwalter zieht damit einen Dritten für eigene Aufgaben ohne Zustimmung des Gerichts heran (§ 81 Abs 4). -/
  ohneZustimmung81 : Bool
  deriving DecidableEq, Repr

/-- Bindet das Geschäft die Masse, und haftet der Verwalter ihr im Innenverhältnis? -/
structure Wirkung where
  /-- Gegenüber dem Dritten wirksam. -/
  nachAussen : Ausgang
  /-- Der Verwalter hat seine Befugnisse gegenüber der Masse überschritten. -/
  innenUeberschritten : Bool
  deriving DecidableEq, Repr

/-- § 83 Abs 1 mit § 81 Abs 4 und § 117: Wirkung des Geschäfts. Das Innenverhältnis nennt nur die beiden Fälle, die nach außen nicht wirken: fehlende Zustimmung nach § 81 Abs 4 und eine nicht bekannt gegebene Beschränkung.
    * @key p83/abs1
    * @nicht-modelliert p83/abs2: Ermächtigungsurkunde. -/
def wirkung (g : Geschaeft) : Wirkung :=
  { nachAussen := match ((genehmigt g.vorhaben g.ausschuss g.gericht).nicht.oder (Wertung.ofBool (g.beschraenkung = some true))).oder g.zweckwidrig with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen
    innenUeberschritten := g.ohneZustimmung81 || g.beschraenkung = some false }

/-- Ein gewöhnlicher Vertrag bindet die Masse, auch wenn die Zustimmung nach § 81 Abs 4 fehlt. Beim Hausverkauf ohne Genehmigung nicht, und nicht bei einer bekannten Beschränkung. Gibt es keinen Ausschuss, genügt beim Haus das Gericht (§ 90); beim ganzen Unternehmen ist das offen. -/
theorem io_verwalter_vertrag :
    let g : Geschaeft := ⟨.keines, none, false, none, .nein, false⟩
    let haus : Geschaeft := { g with vorhaben := .liegenschaft }
    wirkung g = ⟨.besteht, false⟩ ∧ wirkung { g with ohneZustimmung81 := true } = ⟨.besteht, true⟩ ∧ wirkung { g with beschraenkung := some false } = ⟨.besteht, true⟩ ∧ wirkung { g with beschraenkung := some true } = ⟨.ausgeschlossen, false⟩ ∧
    wirkung { haus with ausschuss := some true, gericht := true } = ⟨.besteht, false⟩ ∧ wirkung { haus with ausschuss := some true } = ⟨.ausgeschlossen, false⟩ ∧ wirkung { haus with ausschuss := some false, gericht := true } = ⟨.ausgeschlossen, false⟩ ∧ wirkung { haus with gericht := true } = ⟨.besteht, false⟩ ∧ wirkung haus = ⟨.ausgeschlossen, false⟩ ∧ wirkung { g with vorhaben := .unternehmen, gericht := true } = ⟨.offen, false⟩ ∧ wirkung { g with zweckwidrig := .ja } = ⟨.ausgeschlossen, false⟩ ∧ wirkung { g with zweckwidrig := .offen } = ⟨.offen, false⟩ := by
  decide

/-! ## Aufsicht des Gerichts (§ 84) -/

/-- Mittel des Gerichts gegen einen Verwalter. -/
inductive Mittel where
  /-- Weisung erteilen, Bericht verlangen, Rechnungen einsehen. -/
  | weisung
  /-- Geldstrafe. -/
  | geldstrafe
  /-- Besonderer Verwalter auf Kosten und Gefahr des Verwalters. -/
  | ersatzvornahme
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 2: Kann das Gericht dieses Mittel einsetzen? `saeumig`: Der Verwalter erfüllt seine Pflichten nicht oder nicht rechtzeitig. `dringend`: Es ist dringend.
    * @key p84/abs1/satz1
    * @key p84/abs1/satz2
    * @key p84/abs2
    * @nicht-modelliert p84/abs1/satz3: Weisungen des Gläubigerausschusses einholen lassen. -/
def aufsicht (saeumig dringend : Wertung) : Mittel → Ausgang
  | .weisung => .besteht
  | .geldstrafe => folgeWenn saeumig
  | .ersatzvornahme => folgeWenn (saeumig.und dringend)

/-- Weisungen immer, Strafen bei Säumnis, Ersatzvornahme nur, wenn es auch dringend ist. -/
theorem io_verwalter_aufsicht :
    aufsicht .nein .nein .weisung = .besteht ∧ aufsicht .ja .nein .geldstrafe = .besteht ∧ aufsicht .nein .ja .geldstrafe = .nichtGeregelt ∧ aufsicht .ja .ja .ersatzvornahme = .besteht ∧ aufsicht .ja .nein .ersatzvornahme = .nichtGeregelt ∧ aufsicht .nein .ja .ersatzvornahme = .nichtGeregelt := by
  decide

/-- Wer sich beschwert oder Rekurs erhebt. -/
inductive Person where
  /-- Ein Gläubiger. -/
  | glaeubiger
  /-- Ein Mitglied des Gläubigerausschusses. -/
  | ausschussmitglied
  /-- Der Schuldner. -/
  | schuldner
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Jemand anderer, etwa ein Kaufinteressent. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 84 Abs 3 Satz 1: Kann sich diese Person beim Insolvenzgericht über den Verwalter beschweren?
    * @key p84/abs3/satz1 -/
def beschwerde : Person → Ausgang
  | .glaeubiger | .ausschussmitglied | .schuldner => .besteht
  | .verwalter | .anderer => .nichtGeregelt

/-- Beschlüsse der Aufsicht. -/
inductive Aufsichtsbeschluss where
  /-- Entscheidung über eine Beschwerde; auch wenn das Gericht eine beantragte Weisung ablehnt. -/
  | beschwerdeentscheidung
  /-- Weisung an den Verwalter. -/
  | weisung
  /-- Prüfung durch Sachverständige (§ 81 Abs 4 Satz 4). -/
  | sachverstaendige
  /-- Zustimmung zur Heranziehung Dritter (§ 81 Abs 4 Satz 2). -/
  | zustimmung
  deriving DecidableEq, Repr

/-- § 84 Abs 3 Satz 2, § 81 Abs 4 Satz 5: Ist ein Rekurs dieser Person zulässig?
    * @key p84/abs3/satz2
    * @key p81/abs4/satz5 -/
def rekurs : Aufsichtsbeschluss → Person → Ausgang
  | .sachverstaendige, _ => .ausgeschlossen
  | .zustimmung, _ => .offen
  | .weisung, .verwalter => .besteht
  | .beschwerdeentscheidung, .verwalter => .offen
  | .weisung, _ | .beschwerdeentscheidung, _ => .ausgeschlossen

/-- Beschweren kann sich jeder Gläubiger; gegen die Antwort des Gerichts gibt es für ihn kein Rechtsmittel. -/
theorem io_verwalter_aufsicht_rekurs :
    beschwerde .glaeubiger = .besteht ∧ beschwerde .ausschussmitglied = .besteht ∧ beschwerde .schuldner = .besteht ∧ beschwerde .anderer = .nichtGeregelt ∧ beschwerde .verwalter = .nichtGeregelt ∧
    rekurs .beschwerdeentscheidung .glaeubiger = .ausgeschlossen ∧ rekurs .beschwerdeentscheidung .schuldner = .ausgeschlossen ∧ rekurs .beschwerdeentscheidung .verwalter = .offen ∧ rekurs .weisung .verwalter = .besteht ∧ rekurs .weisung .glaeubiger = .ausgeschlossen ∧ rekurs .weisung .schuldner = .ausgeschlossen ∧ rekurs .sachverstaendige .verwalter = .ausgeschlossen ∧ rekurs .zustimmung .glaeubiger = .offen := by
  decide

end AustrianLawLean.IO.Verwalterpflichten
