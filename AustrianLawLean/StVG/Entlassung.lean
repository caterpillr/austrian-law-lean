import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.BedingteEntlassung

/-!
# Entlassungskonferenz, Vorbereitung der Entlassung, Entlassung, Berufsausbildung (§§ 144a, 146, 149, 150a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 144a (`NOR40235961`), § 146 (`NOR40281238`), seit 1. November 2026, davor `NOR12028308`, § 149 (`NOR40180956`), § 150a (`NOR12037154`), § 156 (`NOR40269745`).

§ 144a gilt seit 1. Jänner 2022 (§ 181 Abs 30), § 149 Abs 5 seit 1. Juni 2016 (§ 181 Abs 28). § 146 Abs 2 erhielt zum 1. November 2026 den Satz über die Datenübermittlung (§ 181 Abs 34); der ältere Wortlaut ist ab 1. Jänner 2011 gelesen. Davor gibt das Modul zu diesen Regeln keine Antwort. Bei Strafzeit bis 18 Monate gelten die §§ 147 bis 152b dem Sinne nach (§ 153 Abs 1); § 149 Abs 1 gilt nach § 153 Abs 1 also auch bis 18 Monate ohne Untergrenze. § 146 gilt bei Strafzeit über drei Monaten (§ 154, `StVG.Vollzugsformen.vorbereitungPflicht`); die Funktionen dazu nehmen diese Strafzeit nicht entgegen. Bis zu einem Monat Strafzeit schränkt § 156 Abs 2 Satz 2 die ärztliche Untersuchung vor der Entlassung ein (`vorEntlassungUntersuchen`).

Zitate:
* **§ 144a StVG:**
  * § 144a Abs 1 Satz 1: „Der Anstaltsleiter kann im Rahmen der Vorbereitung der bedingten Entlassung (§§ 144, 145 Abs. 2) einen Leiter einer Geschäftsstelle für Bewährungshilfe mit der Ausrichtung einer Sozialnetzkonferenz (§ 29e BewHG) betrauen, um die Voraussetzungen einer bedingten Entlassung zu beurteilen und jene Maßnahmen festzulegen, die dazu dienen, den Verurteilten von der Begehung strafbarer Handlungen abzuhalten.“
  * § 144a Abs 1 Satz 2: „Dem Vollzugsgericht und der Staatsanwaltschaft ist Gelegenheit zur Mitwirkung zu geben.“
  * § 144a Abs 2 Satz 1: „Eine Entlassungskonferenz ist so rechtzeitig durchzuführen, dass eine Entlassung nach Verbüßung der Hälfte der Freiheitsstrafe, spätestens aber nach zwei Dritteln, möglich wird.“
  * § 144a Abs 2 Satz 2: „Über das Ergebnis einer solchen Konferenz hat die Bewährungshilfe dem Vollzugsgericht, gegebenenfalls mit Empfehlungen für Weisungen zu berichten.“
  * § 144a Abs 3: „Entlassungskonferenzen bedürfen der Zustimmung des Verurteilten.“
* **§ 146 StVG:**
  * § 146 Abs 1: „Die Strafgefangenen sind durch eine rechtskundige Person darüber zu belehren, welche nach der Entlassung fortdauernden Rechtsnachteile ihnen aus der Verurteilung erwachsen sind und welche rechtlichen Möglichkeiten bestehen, diese Nachteile wieder zu beseitigen.“
  * § 146 Abs 2 Satz 1: „Den Strafgefangenen ist erforderlichenfalls nahezulegen, rechtzeitig Vorsorge dafür zu treffen, daß sie nach ihrer Entlassung eine geeignete Unterkunft sowie einen redlichen Erwerb finden und bei der Entlassung über eine ordentliche Bekleidung und über die Mittel verfügen, die für die Zureise zu ihrem künftigen Aufenthaltsort und ihren Unterhalt in der ersten Zeit nach der Entlassung notwendig sind.“
  * § 146 Abs 2 Satz 2: „Kranken, verletzten oder schwangeren Strafgefangenen ist nahezulegen, für ihre ärztliche Betreuung nach der Entlassung Vorsorge zu treffen.“
  * § 146 Abs 2 Satz 3: „Die Bemühungen der Strafgefangenen sind im Zusammenwirken mit den Landesarbeitsämtern sowie mit den öffentlichen und privaten Fürsorgestellen mit Rat und Tat zu unterstützen.“
  * § 146 Abs 2 Satz 4: „Zu diesem Zweck können die Vollzugsbehörden die erforderlichen (§ 38 DSG) oder unbedingt erforderlichen (§ 39 DSG) personenbezogenen Daten der Strafgefangenen an die genannten Behörden und Stellen übermitteln, soweit diese berechtigt sind, die Daten zu verarbeiten.“
  * § 146 Abs 3 Satz 1: „Soweit davon eine Förderung der Wiedereingliederung in das Leben in Freiheit, insbesondere der Aussichten auf ein redliches Fortkommen, zu erwarten ist, kann Strafgefangenen im Rahmen der Grundsätze des Strafvollzuges die Benützung von Einrichtungen und die Teilnahme an Veranstaltungen gestattet werden, die andere Rechtsträger als der Bund für vergleichbare Zwecke betreiben oder durchführen.“
  * § 146 Abs 3 Satz 2: „Werden die Kosten dafür nicht von anderer Seite getragen, so kann sie der Bund bis zu dem Ausmaß übernehmen, das für vergleichbare Einrichtungen oder Veranstaltungen des Bundes aufgewendet werden müßte.“
* **§ 149 StVG:**
  * § 149 Abs 1 Satz 1: „Vor der Entlassung hat der Anstaltsleiter mit dem Strafgefangenen ein abschließendes Gespräch zu führen.“
  * § 149 Abs 1 Satz 2: „Der Strafgefangene ist über die Entlassung zu belehren.“
  * § 149 Abs 1 Satz 3: „Es ist ihm ein Merkblatt zu übergeben, das kurz und in einfachen Worten die auch nach der Entlassung fortdauernden Rechtsnachteile, die ihm aus der Verurteilung erwachsen sind, sowie die Verpflichtungen, die ihm auferlegt sind, und im Falle einer bedingten Entlassung auch die Gründe angibt, aus denen die Entlassung widerrufen werden kann.“
  * § 149 Abs 2 Satz 1: „Die Entlassung ist in den dafür besonders vorgesehenen Räumen durchzuführen.“
  * § 149 Abs 2 Satz 2: „Die Strafgefangenen haben sich zu entkleiden und sind körperlich zu durchsuchen; die Bestimmungen des § 102 Abs. 2 über Durchsuchungen sind dem Sinne nach anzuwenden.“
  * § 149 Abs 2 Satz 3: „Die Strafgefangenen haben ein Bad (§ 42 Abs. 3) zu nehmen.“
  * § 149 Abs 2 Satz 4: „Die Anstaltskleidung und die übrigen den Strafgefangenen zum Gebrauche überlassenen Anstaltssachen sind ihnen abzunehmen.“
  * § 149 Abs 3: „Die Strafgefangenen sind vor der Entlassung ärztlich zu untersuchen.“
  * § 149 Abs 4: „Von der Entlassung ist die Sicherheitsbehörde des künftigen Aufenthaltsortes des Strafgefangenen zu verständigen.“
  * § 149 Abs 5 Satz 1: „Soweit ein Opfer (§ 65 Z 1 StPO) dies beantragt hat, ist es unverzüglich vom ersten unbewachten Verlassen und der bevorstehenden oder erfolgten Entlassung des Strafgefangenen einschließlich allfälliger ihm zum Schutz des Opfers erteilter Weisungen zu verständigen.“
  * § 149 Abs 5 Satz 2: „Die Verständigung hat der Anstaltsleiter zu veranlassen.“
* **§ 150a StVG:**
  * § 150a: „Verurteilten, die in einer in der Haft begonnenen oder fortgesetzten Berufsausbildung (§ 48) einen zufriedenstellenden Fortschritt erzielt haben, kann nach ihrer Entlassung Gelegenheit gegeben werden, die Berufsausbildung bis zum vorgesehenen Abschluß in der Anstalt fortzusetzen.“
* **§ 156 StVG:**
  * § 156 Abs 1 Satz 1: „Die Entlassung von Strafgefangenen, deren Strafzeit zwei Wochen nicht übersteigt, darf nicht gemäß § 148 Abs. 2 vor dem Ende der Strafzeit vorgenommen werden.“
  * § 156 Abs 1 Satz 2: „Wäre darnach ein Strafgefangener in der Zeit zwischen achtzehn und acht Uhr zu entlassen, so ist ihm auf sein Verlangen zu gestatten, bis acht Uhr in der Anstalt zu bleiben.“
  * § 156 Abs 2 Satz 1: „Auf Strafgefangene, an denen Freiheitsstrafen vollzogen werden, deren Strafzeit nicht mehr als einen Monat beträgt, ist § 148 Abs. 2 letzter Satz nicht anzuwenden.“
  * § 156 Abs 2 Satz 2: „Sie sind im Übrigen vor der Entlassung nur dann ärztlich zu untersuchen, wenn sie offenbar krank, verletzt oder schwanger sind.“
  * § 156 Abs 3: „Strafgefangenen, an denen Freiheitsstrafen vollzogen werden, deren Strafzeit drei Monate übersteigt, ist unter den im § 150 Abs. 3 bezeichneten Voraussetzungen ein Zuschuß bis zur Höhe eines Viertels des dort genannten Geldbetrages zu gewähren, übersteigt die Strafzeit aber sechs Monate, bis zur Höhe der Hälfte dieses Betrages, und übersteigt die Strafzeit neun Monate, bis zur Höhe von drei Vierteln. Strafgefangenen, deren Strafzeit nicht mehr als drei Monate beträgt, ist ein Zuschuß nicht zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): §§ 144a, 146, 149, 150a je 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Landesarbeitsämter‘ (§ 146 Abs 2 Satz 3):** Der Satz nennt Behörden, deren Name der Bezeichnung des heutigen Arbeitsmarktservice nicht entspricht; welche Stelle das Gesetz damit heute meint, wurde nicht geprüft. Der Satz ist als Unterstützungsauftrag ohne eigene Rechtsfolge nicht gerechnet.
* **Zeitpunkt der Entlassungskonferenz (§ 144a Abs 2):** ‚Nach Verbüßung der Hälfte … spätestens aber nach zwei Dritteln‘ sagt nicht, wie viel Vorlauf die Konferenz braucht. Das Modell schließt nur eine Konferenz aus, die nach dem Tag liegt, an dem zwei Drittel erreicht sind.

## Befunde

* **Opfer nur auf Antrag (`stvgOpferVerstaendigung`):** Verständigt wird vom ersten unbewachten Verlassen und von der Entlassung nur ein Opfer, das das beantragt hat (seit 1. Juni 2016).
* **Konferenz nur mit Zustimmung (`stvgEntlassungskonferenz`).**

**Annahmen:** Tatfragen sind Eingaben. Die Stufen der Strafzeit rechnet `StVG.BedingteEntlassung.stufe`. Die Opfereigenschaft (§ 65 Z 1 StPO) ist Eingabe. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p146/abs2/satz3: Auftrag zur Unterstützung ‚mit Rat und Tat‘ im Zusammenwirken mit Stellen; keine Voraussetzung und keine Rechtsfolge
* @nicht-modelliert p149/abs2/satz1: Ort der Entlassung (besonders vorgesehene Räume); Ordnungsvorschrift ohne Voraussetzung
* @nicht-modelliert p149/abs2/satz3: Bad bei der Entlassung; unbedingte Folge der Entlassung ohne Voraussetzung, nichts zu berechnen
* @nicht-modelliert p149/abs2/satz4: Abnahme der Anstaltskleidung und Anstaltssachen; unbedingte Folge ohne Voraussetzung
* Die Durchsuchung nach § 102 Abs 2 (`StVG.Durchsuchung`) und die Sozialnetzkonferenz nach § 29e BewHG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 144a, 146, 149, 150a StVG (Entlassungskonferenz, Entlassungsvorbereitung, Entlassung, Opferverständigung) | `stvgEntlassungskonferenz`, `stvgKonferenzZeitpunkt`, `stvgOpferVerstaendigung`, `stvgEntlassungMerkblatt`

namespace AustrianLawLean.StVG.Entlassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit Vollzug)
open AustrianLawLean.StVG.BedingteEntlassung (Stufe stufe)

def standP144a : Datum := ⟨2022, 1, 1⟩
def standP146 : Datum := ⟨2011, 1, 1⟩
def standP149Abs5 : Datum := ⟨2016, 6, 1⟩

/-- Ein Ergebnis nur ab dem Stichtag. -/
def abStand (stand tag : Datum) (f : Folge) : Option Folge := (fassungAb stand stand tag).map fun _ => f

/-! ## § 144a -/

/-- § 144a Abs 1 Satz 1 und Abs 3: Der Anstaltsleiter kann bei der Vorbereitung der bedingten Entlassung eine Stelle der Bewährungshilfe mit einer Sozialnetzkonferenz betrauen;
    die Konferenz braucht die Zustimmung des Verurteilten (‚besteht‘: Befugnis).
@key p144a/abs1/satz1
@key p144a/abs3 -/
def konferenzBetrauen (tag : Datum) (imRahmenDerVorbereitung zustimmungDesVerurteilten : Bool) : Option Folge :=
  abStand standP144a tag (if !zustimmungDesVerurteilten then .ausgeschlossen else Folge.angeordnet (Wertung.ofBool imRahmenDerVorbereitung))

/-- § 144a Abs 1 Satz 2: Dem Vollzugsgericht und der Staatsanwaltschaft ist Gelegenheit zur Mitwirkung zu geben.
@key p144a/abs1/satz2 -/
def mitwirkungErmoeglichen (tag : Datum) (betraut : Bool) : Option Folge := abStand standP144a tag (Folge.angeordnet (Wertung.ofBool betraut))

/-- § 144a Abs 2 Satz 1: Ist die Konferenz so rechtzeitig, dass eine Entlassung nach der Hälfte, spätestens nach zwei Dritteln, möglich wird? Vor der Hälfte: nicht
    ausgeschlossen (ob der Vorlauf reicht, ist offen nach den Umständen); zwischen Hälfte und zwei Dritteln offen; sind zwei Drittel schon am Vortag erreicht: verfehlt.
@key p144a/abs2/satz1 -/
def konferenzRechtzeitig (tag : Datum) (v : Vollzug) (konferenz : Tag) : Option Folge :=
  if !tageRechenbar [v.antritt] then none
  else abStand standP144a tag (
    match stufe v (konferenz - 1) with
    | .zweiDrittel => .ausgeschlossen
    | _ => match stufe v konferenz with
      | .nochNicht => .nichtAusgeschlossen
      | _ => .offen)

/-- § 144a Abs 2 Satz 2: Die Bewährungshilfe berichtet dem Vollzugsgericht über das Ergebnis, gegebenenfalls mit Empfehlungen für Weisungen.
@key p144a/abs2/satz2 -/
def berichtAnVollzugsgericht (tag : Datum) (konferenzDurchgefuehrt : Bool) : Option Folge :=
  abStand standP144a tag (Folge.angeordnet (Wertung.ofBool konferenzDurchgefuehrt))

/-! ## § 146 -/

/-- § 146 Abs 1: Vor der Entlassung durch eine rechtskundige Person über fortdauernde Rechtsnachteile und ihre Beseitigung belehren.
@key p146/abs1 -/
def rechtsbelehrungVorEntlassung (vorDerEntlassung : Bool) : Folge := Folge.angeordnet (Wertung.ofBool vorDerEntlassung)

/-- § 146 Abs 2 Satz 1: Erforderlichenfalls nahelegen, für Unterkunft, Erwerb, Kleidung und Mittel vorzusorgen.
@key p146/abs2/satz1 -/
def vorsorgeNahelegen (erforderlich : Wertung) : Folge := Folge.angeordnet erforderlich

/-- § 146 Abs 2 Satz 2: Kranken, verletzten oder schwangeren Gefangenen ärztliche Vorsorge nahelegen.
@key p146/abs2/satz2 -/
def aerztlicheVorsorgeNahelegen (krank verletzt schwanger : Bool) : Folge := Folge.angeordnet (Wertung.ofBool (krank || verletzt || schwanger))

/-- § 146 Abs 2 Satz 4 (seit 1. November 2026): Personenbezogene Daten an die genannten Stellen, soweit diese berechtigt sind: erforderliche Daten (§ 38 DSG), besondere
    Kategorien nur, wenn unbedingt erforderlich (§ 39 DSG). Davor enthielt § 146 keinen solchen Satz.
@key p146/abs2/satz4 -/
def datenUebermitteln (tag : Datum) (besondereKategorie : Bool) (erforderlich unbedingtErforderlich : Wertung) (empfaengerBerechtigt : Bool) : Option Folge :=
  (fassung standP146 tag).map fun f =>
    match f with
    | .alt => .nichtGeregelt
    | .neu => Folge.wenn (Wertung.und (Wertung.ofBool empfaengerBerechtigt) (if besondereKategorie then unbedingtErforderlich else erforderlich))

/-- § 146 Abs 3 Satz 1: Einrichtungen und Veranstaltungen anderer Rechtsträger kann gestattet werden, soweit eine Förderung der Wiedereingliederung zu erwarten ist.
@key p146/abs3/satz1 -/
def teilnahmeGestatten (foerderungZuErwarten : Wertung) : Folge := Folge.angeordnet foerderungZuErwarten

/-- § 146 Abs 3 Satz 2: Trägt niemand anderer die Kosten, kann der Bund sie bis zu dem Ausmaß übernehmen, das für vergleichbare Einrichtungen des Bundes aufzuwenden wäre
    (Höchstbetrag in Cent); sonst trifft die Regel nicht zu.
@key p146/abs3/satz2 -/
def bundesuebernahmeHoechstensCent (kostenVonAndererSeiteGetragen : Bool) (kostenCent vergleichbarCent : Nat) : Option Nat :=
  if kostenVonAndererSeiteGetragen then none else some (min kostenCent vergleichbarCent)

/-! ## § 149 -/

/-- § 149 Abs 1 Satz 1: Abschließendes Gespräch vor der Entlassung.
@key p149/abs1/satz1 -/
def abschliessendesGespraech (vorDerEntlassung : Bool) : Folge := Folge.angeordnet (Wertung.ofBool vorDerEntlassung)

/-- § 149 Abs 1 Satz 2: Über die Entlassung belehren.
@key p149/abs1/satz2 -/
def entlassungsbelehrung (vorDerEntlassung : Bool) : Folge := abschliessendesGespraech vorDerEntlassung

/-- Inhalte des Merkblatts nach § 149 Abs 1 Satz 3. -/
inductive Merkblattinhalt where
  | fortdauerndeRechtsnachteile
  | verpflichtungen
  | widerrufsgruende
  deriving DecidableEq, Repr

/-- § 149 Abs 1 Satz 3: Welche Inhalte muss das Merkblatt haben? Bei bedingter Entlassung auch die Widerrufsgründe.
@key p149/abs1/satz3 -/
def merkblattInhalte (bedingteEntlassung : Bool) : List Merkblattinhalt :=
  [Merkblattinhalt.fortdauerndeRechtsnachteile, .verpflichtungen] ++ (if bedingteEntlassung then [.widerrufsgruende] else [])

/-- § 149 Abs 2 Satz 2: Entkleiden und körperlich durchsuchen; § 102 Abs 2 gilt dem Sinne nach (`StVG.Durchsuchung`).
@key p149/abs2/satz2 -/
def beiEntlassungDurchsuchen (entlassung : Bool) : Folge := Folge.angeordnet (Wertung.ofBool entlassung)

/-- § 149 Abs 3: Vor der Entlassung ärztlich untersuchen. Beträgt die Strafzeit nicht mehr als einen Monat, nur wer offenbar krank, verletzt oder schwanger ist (§ 156 Abs 2 Satz 2).
@key p149/abs3
@key p156/abs2/satz2 -/
def vorEntlassungUntersuchen (strafzeit : Strafzeit) (vorDerEntlassung : Bool) (offenbarKrankVerletztOderSchwanger : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.ofBool vorDerEntlassung)
    (if strafzeit.uebersteigt 1 then .ja else offenbarKrankVerletztOderSchwanger))

/-- Warum die Entlassung nach § 148 Abs 2 auf den letzten Tag mit Amtsstunden vorverlegt würde. -/
inductive Vorverlegungsgrund where
  /-- Satz 2: Am Ende der Strafzeit werden keine Amtsstunden abgehalten. -/
  | keineAmtsstunden
  /-- Satz 3: Karfreitag, 2. November an einem Freitag, 24. oder 31. Dezember. -/
  | besondererTag
  deriving DecidableEq, Repr

/-- § 156 Abs 1: Die Strafzeit übersteigt zwei Wochen nicht. -/
def hoechstensZweiWochen (s : Strafzeit) : Bool := s.monate == 0 && decide (s.tage ≤ 14)

/-- § 156 Abs 1 Satz 1 und Abs 2 Satz 1 zu § 148 Abs 2: Bis zwei Wochen Strafzeit wird nie vorverlegt. Bis zu einem Monat gilt Satz 3 (besondere Tage) nicht;
    werden an einem solchen Tag keine Amtsstunden abgehalten, bleibt Satz 2. Den Tag selbst rechnet `StVG.Strafzeit.entlassungstag` (Strafzeit über einem Monat).
@key p156/abs1/satz1
@key p156/abs2/satz1 -/
def entlassungVorverlegen (s : Strafzeit) (grund : Vorverlegungsgrund) : Folge :=
  if hoechstensZweiWochen s then .ausgeschlossen
  else match grund with
    | .keineAmtsstunden => .besteht
    | .besondererTag => if s.uebersteigt 1 then .besteht else .nichtGeregelt

/-- § 156 Abs 1 Satz 2: Fällt die Entlassung bei einer Strafzeit bis zwei Wochen in die Zeit zwischen 18 und 8 Uhr, darf man auf Verlangen bis 8 Uhr bleiben.
    `stunde` ist die volle Stunde der Entlassung (0 bis 23).
@key p156/abs1/satz2 -/
def bisAchtUhrBleiben (s : Strafzeit) (stunde : Nat) (verlangt : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (hoechstensZweiWochen s && (decide (18 ≤ stunde) || decide (stunde < 8)) && verlangt))

/-- § 156 Abs 3: Zuschuss bei der Entlassung, Höchstbetrag in Cent: nichts bis drei Monate Strafzeit, darüber ein bis drei Viertel des Betrages nach § 150 Abs 3
    (gerechnet in `StVG.BedingteEntlassung.zuschussHoechstCent`).
@key p156/abs3/satz1
@key p156/abs3/satz2 -/
def zuschussKurzeStrafeCent (betrag150 : Nat) (s : Strafzeit) : Nat := StVG.BedingteEntlassung.zuschussHoechstCent betrag150 s

/-- § 149 Abs 4: Die Sicherheitsbehörde des künftigen Aufenthaltsortes verständigen.
@key p149/abs4 -/
def sicherheitsbehoerdeVerstaendigen (entlassung : Bool) : Folge := Folge.angeordnet (Wertung.ofBool entlassung)

/-- Ereignisse, von denen ein Opfer verständigt wird. -/
inductive Ereignis where
  | erstesUnbewachtesVerlassen
  | bevorstehendeEntlassung
  | erfolgteEntlassung
  | anderesEreignis
  deriving DecidableEq, Repr

/-- § 149 Abs 5 Satz 1: Ein Opfer (§ 65 Z 1 StPO), das es beantragt hat, ist unverzüglich vom ersten unbewachten Verlassen und von der bevorstehenden oder erfolgten
    Entlassung (mit zu seinem Schutz erteilten Weisungen) zu verständigen.
@key p149/abs5/satz1 -/
def opferVerstaendigen (tag : Datum) (istOpfer beantragt : Bool) (e : Ereignis) : Option Folge :=
  abStand standP149Abs5 tag (
    if e == .anderesEreignis then .nichtGeregelt else Folge.angeordnet (Wertung.ofBool (istOpfer && beantragt)))

/-- § 149 Abs 5 Satz 2: Die Verständigung veranlasst der Anstaltsleiter.
@key p149/abs5/satz2 -/
def anstaltsleiterVeranlasst (tag : Datum) (verstaendigungGeschuldet : Bool) : Option Folge :=
  abStand standP149Abs5 tag (Folge.angeordnet (Wertung.ofBool verstaendigungGeschuldet))

/-! ## § 150a -/

/-- § 150a: Wer in der Haft eine Berufsausbildung (§ 48) begonnen oder fortgesetzt und zufriedenstellende Fortschritte erzielt hat, dem kann nach der Entlassung die
    Fortsetzung in der Anstalt ermöglicht werden (‚besteht‘: Befugnis).
@key p150a/t1 -/
def ausbildungFortsetzen (ausbildungInDerHaftBegonnenOderFortgesetzt entlassen : Bool) (zufriedenstellenderFortschritt : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.ofBool (ausbildungInDerHaftBegonnenOderFortgesetzt && entlassen)) zufriedenstellenderFortschritt)

/-! ## Grenzfälle -/

/-- § 144a: Zustimmung, Mitwirkung und Bericht; Stichtag 2022. -/
theorem stvgEntlassungskonferenz :
    konferenzBetrauen ⟨2022, 1, 1⟩ true true = some .besteht ∧ konferenzBetrauen ⟨2022, 1, 1⟩ true false = some .ausgeschlossen
      ∧ konferenzBetrauen ⟨2022, 1, 1⟩ false true = some .nichtGeregelt ∧ konferenzBetrauen ⟨2021, 12, 31⟩ true true = none
      ∧ mitwirkungErmoeglichen ⟨2026, 12, 23⟩ true = some .besteht ∧ mitwirkungErmoeglichen ⟨2026, 12, 23⟩ false = some .nichtGeregelt
      ∧ berichtAnVollzugsgericht ⟨2026, 12, 23⟩ true = some .besteht ∧ berichtAnVollzugsgericht ⟨2026, 12, 23⟩ false = some .nichtGeregelt := by decide

/-- § 144a Abs 2: 12 Monate ab 1. Jänner 2026 (365 Tage): Hälfte nach 183, zwei Drittel nach 244 Tagen. -/
theorem stvgKonferenzZeitpunkt :
    let v : Vollzug := { antritt := ⟨2026, 1, 1⟩, strafzeit := ⟨12, 0⟩ }
    konferenzRechtzeitig ⟨2026, 3, 1⟩ v (Datum.toTag ⟨2026, 3, 1⟩) = some .nichtAusgeschlossen
      ∧ konferenzRechtzeitig ⟨2026, 8, 1⟩ v (Datum.toTag ⟨2026, 8, 1⟩) = some .offen
      ∧ konferenzRechtzeitig ⟨2026, 8, 31⟩ v (Datum.toTag ⟨2026, 9, 1⟩) = some .offen
      ∧ konferenzRechtzeitig ⟨2026, 9, 2⟩ v (Datum.toTag ⟨2026, 9, 3⟩) = some .ausgeschlossen
      ∧ konferenzRechtzeitig ⟨2021, 1, 1⟩ v (Datum.toTag ⟨2026, 3, 1⟩) = none := by decide

/-- § 146 Abs 1 und 2. -/
theorem stvgEntlassungVorbereitung :
    rechtsbelehrungVorEntlassung true = .besteht ∧ rechtsbelehrungVorEntlassung false = .nichtGeregelt
      ∧ vorsorgeNahelegen .ja = .besteht ∧ vorsorgeNahelegen .nein = .nichtGeregelt
      ∧ aerztlicheVorsorgeNahelegen true false false = .besteht ∧ aerztlicheVorsorgeNahelegen false true false = .besteht
      ∧ aerztlicheVorsorgeNahelegen false false true = .besteht ∧ aerztlicheVorsorgeNahelegen false false false = .nichtGeregelt
      ∧ datenUebermitteln ⟨2026, 11, 1⟩ false .ja .nein true = some .besteht ∧ datenUebermitteln ⟨2026, 11, 1⟩ true .ja .nein true = some .ausgeschlossen
      ∧ datenUebermitteln ⟨2026, 11, 1⟩ true .nein .ja true = some .besteht ∧ datenUebermitteln ⟨2026, 11, 1⟩ false .ja .ja false = some .ausgeschlossen
      ∧ datenUebermitteln ⟨2026, 10, 31⟩ false .ja .ja true = some .nichtGeregelt ∧ datenUebermitteln ⟨2010, 12, 31⟩ false .ja .ja true = none
      ∧ teilnahmeGestatten .ja = .besteht ∧ teilnahmeGestatten .nein = .nichtGeregelt
      ∧ bundesuebernahmeHoechstensCent false 500 300 = some 300 ∧ bundesuebernahmeHoechstensCent false 200 300 = some 200
      ∧ bundesuebernahmeHoechstensCent true 200 300 = none := by decide

/-- § 149 Abs 1 bis 4. -/
theorem stvgEntlassungMerkblatt :
    abschliessendesGespraech true = .besteht ∧ abschliessendesGespraech false = .nichtGeregelt ∧ entlassungsbelehrung true = .besteht
      ∧ merkblattInhalte false = [.fortdauerndeRechtsnachteile, .verpflichtungen]
      ∧ merkblattInhalte true = [.fortdauerndeRechtsnachteile, .verpflichtungen, .widerrufsgruende]
      ∧ beiEntlassungDurchsuchen true = .besteht ∧ beiEntlassungDurchsuchen false = .nichtGeregelt
      ∧ sicherheitsbehoerdeVerstaendigen true = .besteht ∧ sicherheitsbehoerdeVerstaendigen false = .nichtGeregelt := by decide

/-- § 149 Abs 3 mit § 156 Abs 2 Satz 2: Bei genau einem Monat Strafzeit nur bei offenbarem Anlass, ab einem Tag mehr immer. -/
theorem stvgUntersuchungVorEntlassung :
    vorEntlassungUntersuchen ⟨1, 1⟩ true .nein = .besteht ∧ vorEntlassungUntersuchen ⟨1, 0⟩ true .nein = .nichtGeregelt
      ∧ vorEntlassungUntersuchen ⟨1, 0⟩ true .ja = .besteht ∧ vorEntlassungUntersuchen ⟨0, 14⟩ true .offen = .offen
      ∧ vorEntlassungUntersuchen ⟨12, 0⟩ false .ja = .nichtGeregelt := by decide

/-- § 156 Abs 1 und 2: Grenzen zwei Wochen und ein Monat. -/
theorem stvgEntlassungKurzeStrafe :
    entlassungVorverlegen ⟨0, 14⟩ .keineAmtsstunden = .ausgeschlossen ∧ entlassungVorverlegen ⟨0, 15⟩ .keineAmtsstunden = .besteht
      ∧ entlassungVorverlegen ⟨0, 14⟩ .besondererTag = .ausgeschlossen ∧ entlassungVorverlegen ⟨1, 0⟩ .besondererTag = .nichtGeregelt
      ∧ entlassungVorverlegen ⟨1, 1⟩ .besondererTag = .besteht ∧ entlassungVorverlegen ⟨1, 0⟩ .keineAmtsstunden = .besteht
      ∧ bisAchtUhrBleiben ⟨0, 14⟩ 18 true = .besteht ∧ bisAchtUhrBleiben ⟨0, 14⟩ 7 true = .besteht
      ∧ bisAchtUhrBleiben ⟨0, 14⟩ 17 true = .nichtGeregelt ∧ bisAchtUhrBleiben ⟨0, 14⟩ 8 true = .nichtGeregelt
      ∧ bisAchtUhrBleiben ⟨0, 14⟩ 18 false = .nichtGeregelt ∧ bisAchtUhrBleiben ⟨0, 15⟩ 18 true = .nichtGeregelt
      ∧ zuschussKurzeStrafeCent 60000 ⟨3, 0⟩ = 0 ∧ zuschussKurzeStrafeCent 60000 ⟨3, 1⟩ = 15000 := by decide

/-- § 149 Abs 5 und § 150a. -/
theorem stvgOpferVerstaendigung :
    opferVerstaendigen ⟨2026, 12, 23⟩ true true .erfolgteEntlassung = some .besteht ∧ opferVerstaendigen ⟨2026, 12, 23⟩ true true .bevorstehendeEntlassung = some .besteht
      ∧ opferVerstaendigen ⟨2026, 12, 23⟩ true true .erstesUnbewachtesVerlassen = some .besteht
      ∧ opferVerstaendigen ⟨2026, 12, 23⟩ true false .erfolgteEntlassung = some .nichtGeregelt
      ∧ opferVerstaendigen ⟨2026, 12, 23⟩ false true .erfolgteEntlassung = some .nichtGeregelt
      ∧ opferVerstaendigen ⟨2026, 12, 23⟩ true true .anderesEreignis = some .nichtGeregelt
      ∧ opferVerstaendigen ⟨2016, 5, 31⟩ true true .erfolgteEntlassung = none
      ∧ anstaltsleiterVeranlasst ⟨2016, 6, 1⟩ true = some .besteht ∧ anstaltsleiterVeranlasst ⟨2016, 6, 1⟩ false = some .nichtGeregelt
      ∧ ausbildungFortsetzen true true .ja = .besteht ∧ ausbildungFortsetzen false true .ja = .nichtGeregelt
      ∧ ausbildungFortsetzen true false .ja = .nichtGeregelt ∧ ausbildungFortsetzen true true .nein = .nichtGeregelt := by decide

/-- Die ersten Tage der Geltung; der Tag, an dem zwei Drittel erreicht werden. -/
theorem stvgEntlassungStichtage :
    mitwirkungErmoeglichen ⟨2022, 1, 1⟩ true = some .besteht
      ∧ mitwirkungErmoeglichen ⟨2021, 12, 31⟩ true = none
      ∧ berichtAnVollzugsgericht ⟨2022, 1, 1⟩ true = some .besteht
      ∧ berichtAnVollzugsgericht ⟨2021, 12, 31⟩ true = none
      ∧ datenUebermitteln ⟨2011, 1, 1⟩ false .ja .ja true = some .nichtGeregelt
      ∧ opferVerstaendigen ⟨2016, 6, 1⟩ true true .erfolgteEntlassung = some .besteht
      ∧ konferenzRechtzeitig ⟨2026, 9, 2⟩ { antritt := ⟨2026, 1, 1⟩, strafzeit := ⟨12, 0⟩ } (Datum.toTag ⟨2026, 9, 2⟩) = some .offen := by decide

/-- Strafantritt vor dem 1. Jänner 2000: keine Antwort. -/
theorem stvgKonferenzVorZweitausend :
    konferenzRechtzeitig ⟨2026, 3, 1⟩ { antritt := ⟨1999, 12, 31⟩, strafzeit := ⟨360, 0⟩ } 0 = none
      ∧ konferenzRechtzeitig ⟨2026, 3, 1⟩ { antritt := ⟨2000, 1, 1⟩, strafzeit := ⟨12, 0⟩ } 0 = some .nichtAusgeschlossen := by decide

end AustrianLawLean.StVG.Entlassung
