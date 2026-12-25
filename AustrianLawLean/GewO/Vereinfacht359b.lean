import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.MuendlicheVerhandlung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Das vereinfachte Genehmigungsverfahren (§ 359b GewO 1994)

Für kleine oder besonders unbedenkliche Betriebsanlagen gibt es statt des normalen Verfahrens ein vereinfachtes: Die Behörde macht das Projekt bekannt, die Nachbarn dürfen sich äußern, und am Ende steht ein
Feststellungsbescheid, der als Genehmigung gilt. Die Nachbarn sind nur in einer Frage Partei: ob das vereinfachte Verfahren überhaupt zulässig ist. Die Grenzwerte sind 800 m² Fläche und 300 kW Anschlussleistung.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 359b (`NOR40254243`), seit 1. Juli 2024. Die Z 4 des Abs 1 (Spezialgenehmigung) hat der
Verfassungsgerichtshof aufgehoben (VfGH G166/2023, 29. Juni 2023; BGBl. I Nr. 75/2023), mit Ablauf des 30. Juni 2024. Die Vorfassung (`NOR40194306`, seit 18. Juli 2017) wird nur für die Z 4 gerechnet; für frühere
Tage gibt das Modul keine Antwort.

Zitate:
* **§ 359b GewO 1994:**
  * § 359b Abs 1 Satz 1: „Ein vereinfachtes Genehmigungsverfahren gemäß Abs. 2 bis 4 ist durchzuführen, wenn“
  * § 359b Abs 1 Z 1: „jene Maschinen, Geräte und Ausstattungen der Anlage, deren Verwendung die Genehmigungspflicht begründen könnte, ausschließlich solche sind, die in Verordnungen gemäß § 76 Abs. 1 oder Bescheiden gemäß § 76 Abs. 2 angeführt sind oder die nach ihrer Beschaffenheit und Wirkungsweise vornehmlich oder auch dazu bestimmt sind, in Privathaushalten verwendet zu werden, oder“
  * § 359b Abs 1 Z 2: „das Ausmaß der der Betriebsanlage zur Verfügung stehenden Räumlichkeiten und sonstigen Betriebsflächen insgesamt nicht mehr als 800 m² beträgt und die elektrische Anschlussleistung der zur Verwendung gelangenden Maschinen und Geräte 300 kW nicht übersteigt oder“
  * § 359b Abs 1 Z 3: „die Art der Betriebsanlage in einer Verordnung nach Abs. 5 genannt ist oder“
  * § 359b Abs 1 Z 5: „bei einer nach § 81 genehmigungspflichtigen Änderung hinsichtlich der Betriebsanlage einschließlich der geplanten Änderung einer der in Z 1 bis 4 festgelegten Tatbestände erfüllt ist.“
  * § 359b Abs 2 Satz 1: „Ergibt sich aus dem Genehmigungsansuchen und dessen Beilagen (§ 353), dass zumindest eine der Voraussetzungen des Abs. 1 erfüllt ist, so hat die Behörde das Projekt mit dem Hinweis bekanntzugeben, dass die Projektunterlagen innerhalb eines bestimmten, drei Wochen nicht überschreitenden Zeitraumes bei der Behörde zur Einsichtnahme aufliegen und die Nachbarn innerhalb dieses Zeitraumes von ihrem Anhörungsrecht Gebrauch machen können.“
  * § 359b Abs 2 Satz 2: „Für diese Bekanntgabe ist § 356 Abs. 1 sinngemäß anzuwenden.“
  * § 359b Abs 2 Satz 3: „Innerhalb dieser Frist können Nachbarn (§ 75 Abs. 2) einwenden, dass die Voraussetzungen für die Durchführung des vereinfachten Verfahrens nicht vorliegen.“
  * § 359b Abs 2 Satz 4: „Erheben sie innerhalb der gesetzten Frist keine diesbezüglichen Einwendungen, endet die Parteistellung.“
  * § 359b Abs 2 Satz 5: „Auf diese Rechtsfolge ist in der Bekanntmachung ausdrücklich hinzuweisen.“
  * § 359b Abs 2 Satz 6: „§ 42 Abs. 3 AVG gilt sinngemäß.“
  * § 359b Abs 2 Satz 7: „Darüber hinaus gehend steht den Nachbarn keine Parteistellung zu.“
  * § 359b Abs 3: „Nach Ablauf der in der Bekanntgabe angeführten Frist hat die Behörde unter Bedachtnahme auf die eingelangten Äußerungen der Nachbarn und, wenn nach dem Stand der Technik (§ 71a) und dem Stand der medizinischen und der sonst in Betracht kommenden Wissenschaften zu erwarten ist, dass überhaupt oder bei Einhaltung der erforderlichenfalls vorzuschreibenden bestimmten geeigneten Auflagen die nach den Umständen des Einzelfalles voraussehbaren Gefährdungen im Sinne des § 74 Abs. 2 Z 1 vermieden und Belästigungen, Beeinträchtigungen oder nachteilige Einwirkungen im Sinne des § 74 Abs. 2 Z 2 bis 5 auf ein zumutbares Maß beschränkt werden, die die Anwendung des vereinfachten Verfahrens begründende Beschaffenheit der Anlage mit Bescheid festzustellen und erforderlichenfalls Aufträge zum Schutz der gemäß § 74 Abs. 2 sowie der gemäß § 77 Abs. 3 und 4 wahrzunehmenden Interessen zu erteilen.“
  * § 359b Abs 4 Satz 1: „Der Bescheid gemäß Abs. 3 gilt als Genehmigungsbescheid für die Anlage.“
  * § 359b Abs 4 Satz 2: „Die Behörde hat binnen zwei Monaten nach Einlangen des Genehmigungsansuchens und dessen Beilagen (§ 353) zu entscheiden.“
  * § 359b Abs 4 Satz 3: „Die Verwaltungsgerichte der Länder haben spätestens zwei Monate nach Einlangen der Beschwerde gegen den Bescheid zu entscheiden.“
  * § 359b Abs 4 Satz 4: „IPPC-Anlagen und Betriebe im Sinne des § 84b Z 1 sind nicht dem vereinfachten Genehmigungsverfahren zu unterziehen.“
  * § 359b Abs 5: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat durch Verordnung Arten von Betriebsanlagen zu bezeichnen, die dem vereinfachten Verfahren gemäß Abs. 2 bis 4 zu unterziehen sind, weil auf Grund der vorgesehenen Ausführung der Anlagen (insbesondere der Beschaffenheit und Wirkungsweise der Maschinen, Geräte und Ausstattungen der Anlage, der elektrischen Anschlussleistung der eingesetzten Maschinen und Geräte, der Betriebsweise, der räumlichen Ausdehnung der Anlage, der Art und Menge der in der Anlage gelagerten, geleiteten, umgeschlagenen, verwendeten oder hergestellten Stoffe) nach Art, Ausmaß und Dauer der Emissionen dieser Anlagen zu erwarten ist, dass die gemäß § 74 Abs. 2 wahrzunehmenden Interessen hinreichend geschützt und Belastungen der Umwelt (§ 69a) vermieden werden.“
  * § 359b Abs 6: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat im Einvernehmen mit dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung jene Arten von Betriebsanlagen zu bezeichnen, die aus Gründen des vorsorgenden Umweltschutzes jedenfalls nicht dem vereinfachten Genehmigungsverfahren zu unterziehen sind, auch wenn im Einzelfall eine derartige Anlage die Voraussetzungen für die Anwendung des vereinfachten Genehmigungsverfahrens erfüllt.“

Zum Vergleich die Vorfassung (`NOR40194306`), § 359b Abs 1 Z 4: „das Verfahren eine Spezialgenehmigung (§ 356e) betrifft oder“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VfGH zu § 359b (10 Treffer, gelesen G166/2023), VwGH zu § 359b mit dem Suchwort ‚Parteistellung‘ (56 Treffer, vier gelesen; die übrigen nicht gelesen). Die VfGH-Treffer aus 1996 bis 2004 (etwa
G124/2003 zur Verordnung nach Abs 5) sind nicht gelesen.

* **Aufhebung der Z 4** (VfGH G166/2023, ECLI:AT:VFGH:2023:G166.2023): »Aufhebung des §359b Abs1 Z4 GewO 1994 idF BGBl I 96/2017. Fristsetzung: Inkrafttreten mit Ablauf des 30.06.2024.«
* **Parteistellung nur zur Zulässigkeit** (VwGH Ra 2023/04/0273, ECLI:AT:VWGH:2026:RA2023040273.L03): »Im Rahmen dieser eingeschränkten Parteistellung kommt ihnen nicht das Recht zu, die Schutzgüter des § 74 Abs. 2 GewO 1994 zu relevieren« (ebenso
  Ra 2017/04/0138, ECLI:AT:VWGH:2019:RA2017040138.L01, und Ra 2023/04/0277, ECLI:AT:VWGH:2024:RA2023040277.L01).
* **Verlust der Parteistellung zur alten Fassung** (VwGH Ra 2014/04/0014, ECLI:AT:VWGH:2015:RA2014040014.L03, vor der Neufassung 2017): »Ein Verlust dieser Parteistellung kann gemäß § 42 Abs. 1 AVG nur im Fall der Durchführung einer ordnungsgemäß kundgemachten
  Verhandlung (in Verbindung mit dem Unterlassen der Erhebung von Einwendungen) eintreten«. Seit 2017 ordnet § 359b Abs 2 Satz 4 das Ende selbst an.
* **Feststellungsbescheid von Amts wegen** (VwGH Ra 2020/04/0179, ECLI:AT:VWGH:2021:RA2020040179.L03): Ergibt ein den Anforderungen des § 353 entsprechendes Ansuchen, dass der Tatbestand des § 359b Abs 1 vorliegt,
  ist »von Amts wegen einen Feststellungsbescheid im Sinne dieser Gesetzesstelle zu erlassen«; die Parteistellung der Nachbarn beschränkt sich auf die Frage, ob ein solcher Fall vorliegt (ebenda, ECLI:AT:VWGH:2021:RA2020040179.L04).
* **800 m² ohne Außenmauern** (VwGH Ra 2019/04/0038, ECLI:AT:VWGH:2022:RA2019040038.L01): Der Wortlaut »gibt keinerlei Anlass dafür, die Außenmauern in die Betrachtung miteinzubeziehen.«

## Spannungen

**Wortlautfragen:**
* § 359b Abs 1 Z 5 verweist auf ‚Z 1 bis 4‘; die Z 4 ist aufgehoben. Gerechnet wird mit den Z 1 bis 3.
* § 359b Abs 2 Satz 5 verlangt den Hinweis auf das Ende der Parteistellung in der Bekanntmachung. Ob die Parteistellung auch ohne Hinweis endet, sagt der Text nicht; das Modell gibt ‚offen‘.
* § 359b Abs 4 Satz 4 schließt IPPC-Anlagen und Betriebe im Sinn des § 84b Z 1 aus, ‚nicht dem vereinfachten Genehmigungsverfahren zu unterziehen‘; § 359b Abs 6 nennt ‚Arten von Betriebsanlagen‘, die eine Verordnung bezeichnet.

## Befunde

* **Schon bei 800,01 m² oder 300,001 kW greift die Z 2 nicht mehr (`grenzen_800_und_300`).**
* **IPPC-Anlagen und Seveso-Betriebe kommen nie in das vereinfachte Verfahren (`vereinfacht_ausschluss_geht_vor`).**
* **Wer als Nachbar nicht in der Frist einwendet, verliert die Parteistellung, wenn auf die Folge hingewiesen wurde (`parteistellung_endet_ohne_einwendung`).**
* **Vor dem 1. Juli 2024 genügte auch eine Spezialgenehmigung (`spezialgenehmigung_bis_juni_2024`).**

## Annahmen

* Flächen sind in Quadratdezimetern (800 m² = 80 000), Leistungen in Watt (300 kW = 300 000) einzugeben.
* Die Fläche und die Leistung sind die der ganzen Anlage, bei Änderungen einschließlich der geplanten Änderung (Z 5).
* Die Frist der Bekanntmachung rechnet ab dem Tag der Bekanntgabe in Tagen; fällt das Ende auf einen freien Tag, rückt es nach § 33 Abs 2 AVG (die Frist trifft die Nachbarn).
* Verordnungen nach § 359b Abs 5 und 6 sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10007517/p359b/abs2/satz2: Verweis auf die Regeln des § 356 Abs 1 über die Bekanntmachung.
* @nicht-modelliert 10007517/p359b/abs5: Verordnungsermächtigung; was in der Verordnung steht, ist Eingabe.
* @nicht-modelliert 10007517/p359b/abs6: Verordnungsermächtigung; der Ausschluss durch Verordnung ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 359b GewO 1994 | `grenzen_800_und_300`, `vereinfacht_ausschluss_geht_vor`, `parteistellung_endet_ohne_einwendung`, `spezialgenehmigung_bis_juni_2024`

namespace AustrianLawLean.GewO.Vereinfacht359b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.AVG.MuendlicheVerhandlung (nachtragZulaessig)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 359b. -/
def fassung359b : Datum := ⟨2024, 7, 1⟩
/-- Beginn der Vorfassung mit der Z 4. -/
def fassungVor359b : Datum := ⟨2017, 7, 18⟩

/-- Die Anlage, wie sie sich aus dem Ansuchen ergibt (bei einer Änderung einschließlich der geplanten Änderung). -/
structure Anlage where
  /-- Z 1: die Maschinen, deren Verwendung die Genehmigungspflicht begründen könnte, sind ausschließlich solche der Verordnung oder Bescheide nach § 76 oder Haushaltsgeräte. -/
  nurGeraeteNachZ1 : Wertung
  /-- Z 2: Räumlichkeiten und Betriebsflächen insgesamt in Quadratdezimetern. -/
  flaecheQdm : Nat
  /-- Z 2: elektrische Anschlussleistung der verwendeten Maschinen und Geräte in Watt. -/
  leistungWatt : Nat
  /-- Z 3: die Art steht in einer Verordnung nach Abs 5. -/
  inVerordnungAbs5 : Bool
  /-- Abs 4 Satz 4: IPPC-Anlage. -/
  ippc : Bool
  /-- Abs 4 Satz 4: Betrieb im Sinn des § 84b Z 1 (Seveso). -/
  seveso : Bool
  /-- Abs 6: die Art ist durch Verordnung vom vereinfachten Verfahren ausgeschlossen. -/
  ausgeschlossenDurchVerordnung : Bool

/-- **§ 359b Abs 1 Z 2:** Fläche nicht mehr als 800 m² und Leistung nicht über 300 kW.
    * @key 10007517/p359b/abs1/z2 -/
def kleinUndSchwach (a : Anlage) : Bool := decide (a.flaecheQdm ≤ 80000) && decide (a.leistungWatt ≤ 300000)

/-- **§ 359b Abs 1 Z 1 bis 3:** Erfüllt die Anlage (mindestens) einen der Tatbestände?
    * @key 10007517/p359b/abs1/z1
    * @key 10007517/p359b/abs1/z3 -/
def tatbestandZ1bis3 (a : Anlage) : Wertung :=
  Wertung.oder a.nurGeraeteNachZ1 (Wertung.ofBool (kleinUndSchwach a || a.inVerordnungAbs5))

/-- Ist das Vorhaben eine neue Anlage oder eine Änderung? -/
inductive Vorhaben where
  | neueAnlage
  /-- Eine nach § 81 genehmigungspflichtige Änderung (Z 5). -/
  | aenderung81
  /-- Eine Änderung, die nicht nach § 81 genehmigungspflichtig ist: die Z 5 sagt nichts. -/
  | andereAenderung
  deriving DecidableEq, Repr

/-- **§ 359b Abs 1, Abs 4 Satz 4 und Abs 6:** Ist das vereinfachte Verfahren durchzuführen? Die Ausschlüsse gehen vor. Bei einer Änderung nach § 81 gelten dieselben Tatbestände für die Anlage samt Änderung.
    * @key 10007517/p359b/abs1/satz1
    * @key 10007517/p359b/abs1/z5
    * @key 10007517/p359b/abs4/satz4 -/
def durchzufuehren (tag : Datum) (v : Vorhaben) (a : Anlage) : Option (Aussage Wertung) :=
  seit fassung359b tag (
    if v == .andereAenderung then .nichtGeregelt
    else .gilt (if a.ippc || a.seveso || a.ausgeschlossenDurchVerordnung then .nein else tatbestandZ1bis3 a))

/-- **§ 359b Abs 1 Z 4 (aufgehoben):** Betrifft das Verfahren eine Spezialgenehmigung (§ 356e), genügte das vom 18. Juli 2017 bis 30. Juni 2024. Danach trägt es das vereinfachte Verfahren nicht mehr. Vorher keine Antwort. -/
def spezialgenehmigungTraegt (tag : Datum) (spezialgenehmigung : Bool) : Option Bool :=
  seit fassungVor359b tag (spezialgenehmigung && Datum.lt tag fassung359b)

/-! ## § 359b Abs 2: Bekanntmachung und Nachbarn -/

/-- **§ 359b Abs 2 Satz 1:** Bekanntgegeben wird nur, wenn sich aus dem Ansuchen ergibt, dass zumindest eine Voraussetzung des Abs 1 erfüllt ist (und keine Ausschlussregel greift); der Zeitraum zur
    Einsichtnahme darf drei Wochen nicht überschreiten.
    * @key 10007517/p359b/abs2/satz1 -/
def bekanntgabeZulaessig (tag : Datum) (anlage : Anlage) (tage : Nat) : Option Wertung :=
  seit fassung359b tag (Wertung.und
    (if anlage.ippc || anlage.seveso || anlage.ausgeschlossenDurchVerordnung then .nein else tatbestandZ1bis3 anlage)
    (Wertung.ofBool (decide (tage ≤ 21))))

/-- Der letzte Tag der Frist: die Tage ab der Bekanntgabe, an einem freien Tag verschoben nach § 33 Abs 2 AVG. -/
def fristEnde (bekanntgabe : Datum) (tage : Nat) : Datum := fristendeAvg33 (Datum.plusTage bekanntgabe tage)

/-- Der Stand der Parteistellung eines Nachbarn. -/
inductive Parteistellung where
  /-- Partei, aber nur zur Frage, ob das vereinfachte Verfahren zulässig ist (Abs 2 Sätze 3 und 7). -/
  | nurZurZulaessigkeit
  /-- Satz 4: ohne Einwendung in der Frist beendet. -/
  | beendet
  /-- Satz 5 nicht befolgt: ob die Rechtsfolge eintritt, sagt der Text nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Was der Nachbar getan hat. -/
structure Einwendung where
  /-- Der Tag der Einwendung, die die Zulässigkeit des vereinfachten Verfahrens betrifft; `none`: keine. -/
  am : Option Datum
  /-- § 42 Abs 3 AVG sinngemäß: nachträglich zulässig (Ergebnis von `AVG.MuendlicheVerhandlung.nachtragZulaessig`). -/
  nachtragZulaessig : Wertung

/-- **§ 359b Abs 2 Sätze 3 bis 7:** Die Parteistellung des Nachbarn am Tag `heute`: bis zum Fristablauf besteht sie; wer bis dahin Einwendungen zur Zulässigkeit erhebt (oder nachträglich nach § 42 Abs 3 AVG), behält
    sie, sonst endet sie, wenn auf die Folge hingewiesen wurde.
    * @key 10007517/p359b/abs2/satz3
    * @key 10007517/p359b/abs2/satz4
    * @key 10007517/p359b/abs2/satz5
    * @key 10007517/p359b/abs2/satz7 -/
def parteistellung (tag : Datum) (bekanntgabe : Datum) (tage : Nat) (hinweis : Bool) (e : Einwendung) (heute : Datum) : Option Parteistellung :=
  seit fassung359b tag (
    let ende := fristEnde bekanntgabe tage
    let rechtzeitig := match e.am with
      | some d => Datum.le d ende
      | none => false
    if rechtzeitig || e.nachtragZulaessig == .ja then .nurZurZulaessigkeit
    else if Datum.le heute ende then .nurZurZulaessigkeit
    else if e.nachtragZulaessig == .offen then .offen
    else if hinweis then .beendet else .offen)

/-- **§ 359b Abs 2 Satz 1 aE:** Die Nachbarn dürfen innerhalb des Zeitraums von ihrem Anhörungsrecht Gebrauch machen, unabhängig von der Parteistellung. -/
def anhoerungOffen (tag : Datum) (bekanntgabe : Datum) (tage : Nat) (heute : Datum) : Option Bool :=
  seit fassung359b tag (Datum.le heute (fristEnde bekanntgabe tage))

/-- **§ 359b Abs 2 Satz 6:** § 42 Abs 3 AVG gilt sinngemäß; die Rechnung ist die des AVG-Moduls.
    * @key 10007517/p359b/abs2/satz6 -/
def nachtrag (k : AustrianLawLean.AVG.Fristen.Kalender) (ereignis verschulden glaubhaft : Wertung) (wegfall einwendungTag : Datum) (rechtskraft : Option Datum) : Wertung :=
  nachtragZulaessig k ereignis verschulden glaubhaft wegfall.toTag einwendungTag.toTag (rechtskraft.map Datum.toTag)

/-! ## § 359b Abs 3 und 4: der Bescheid -/

/-- Der Ausgang nach Fristablauf. -/
inductive Abschluss where
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  /-- Feststellung mit Bescheid (erforderlichenfalls mit Aufträgen); er gilt als Genehmigungsbescheid (Abs 4 Satz 1). -/
  | feststellungGiltAlsGenehmigung
  /-- Die Prognose ist nicht erfüllt: Abs 3 sieht den Bescheid nicht vor, sagt aber nicht, was dann geschieht. -/
  | nichtNachAbs3
  | offen
  deriving DecidableEq, Repr

/-- **§ 359b Abs 3 und Abs 4 Satz 1:** Nach Ablauf der Frist stellt die Behörde die Beschaffenheit mit Bescheid fest, wenn nach dem Stand der Technik und der Wissenschaften zu erwarten ist, dass Gefährdungen vermieden und
    Belästigungen auf ein zumutbares Maß beschränkt werden.
    * @key 10007517/p359b/abs3
    * @key 10007517/p359b/abs4/satz1 -/
def abschluss (tag : Datum) (bekanntgabe : Datum) (tage : Nat) (prognose : Wertung) (heute : Datum) : Option Abschluss :=
  seit fassung359b tag (
    if Datum.le heute (fristEnde bekanntgabe tage) then .fristLaeuft
    else match prognose with
      | .ja => .feststellungGiltAlsGenehmigung
      | .nein => .nichtNachAbs3
      | .offen => .offen)

/-! ## Sätze -/

/-- Eine kleine Anlage ohne Verordnung und ohne Ausschluss. -/
def muster : Anlage :=
  { nurGeraeteNachZ1 := .nein, flaecheQdm := 80000, leistungWatt := 300000, inVerordnungAbs5 := false, ippc := false, seveso := false, ausgeschlossenDurchVerordnung := false }

/-- 800 m² und 300 kW genügen, ein Quadratdezimeter oder ein Watt mehr nicht; beide Werte müssen zugleich passen. -/
theorem grenzen_800_und_300 :
    let t := fassung359b
    durchzufuehren t .neueAnlage muster = some (.gilt .ja) ∧
    durchzufuehren t .neueAnlage { muster with flaecheQdm := 80001 } = some (.gilt .nein) ∧
    durchzufuehren t .neueAnlage { muster with leistungWatt := 300001 } = some (.gilt .nein) ∧
    durchzufuehren t .neueAnlage { muster with flaecheQdm := 80001, inVerordnungAbs5 := true } = some (.gilt .ja) ∧
    durchzufuehren t .neueAnlage { muster with flaecheQdm := 80001, nurGeraeteNachZ1 := .ja } = some (.gilt .ja) ∧
    durchzufuehren t .neueAnlage { muster with flaecheQdm := 80001, nurGeraeteNachZ1 := .offen } = some (.gilt .offen) ∧
    durchzufuehren t .aenderung81 muster = some (.gilt .ja) ∧
    durchzufuehren t .andereAenderung muster = some .nichtGeregelt ∧
    durchzufuehren ⟨2024, 6, 30⟩ .neueAnlage muster = none := by decide

/-- IPPC, Seveso und die Verordnung schließen aus, auch wenn ein Tatbestand erfüllt ist. -/
theorem vereinfacht_ausschluss_geht_vor :
    let t := fassung359b
    durchzufuehren t .neueAnlage { muster with ippc := true } = some (.gilt .nein) ∧
    durchzufuehren t .neueAnlage { muster with seveso := true } = some (.gilt .nein) ∧
    durchzufuehren t .neueAnlage { muster with ausgeschlossenDurchVerordnung := true } = some (.gilt .nein) ∧
    durchzufuehren t .neueAnlage { muster with seveso := true, nurGeraeteNachZ1 := .ja } = some (.gilt .nein) := by decide

/-- Die Spezialgenehmigung trug bis zum 30. Juni 2024, ab dem 1. Juli 2024 nicht mehr. -/
theorem spezialgenehmigung_bis_juni_2024 :
    spezialgenehmigungTraegt ⟨2024, 6, 30⟩ true = some true ∧ spezialgenehmigungTraegt ⟨2024, 7, 1⟩ true = some false ∧
    spezialgenehmigungTraegt ⟨2017, 7, 18⟩ true = some true ∧ spezialgenehmigungTraegt ⟨2017, 7, 17⟩ true = none ∧
    spezialgenehmigungTraegt ⟨2020, 1, 1⟩ false = some false := by decide

/-- Höchstens drei Wochen, und nur wenn eine Voraussetzung des Abs 1 erfüllt ist. -/
theorem bekanntgabe_hoechstens_drei_wochen :
    let t := fassung359b
    bekanntgabeZulaessig t muster 21 = some .ja ∧ bekanntgabeZulaessig t muster 22 = some .nein ∧
    bekanntgabeZulaessig t { muster with flaecheQdm := 80001 } 14 = some .nein ∧
    bekanntgabeZulaessig t { muster with flaecheQdm := 80001, nurGeraeteNachZ1 := .offen } 14 = some .offen ∧
    bekanntgabeZulaessig t { muster with ippc := true } 14 = some .nein ∧ bekanntgabeZulaessig t { muster with seveso := true } 14 = some .nein ∧
    bekanntgabeZulaessig t { muster with ausgeschlossenDurchVerordnung := true } 14 = some .nein ∧
    bekanntgabeZulaessig ⟨2024, 6, 30⟩ muster 14 = none := by decide

/-- Ohne Einwendung in der Frist endet die Parteistellung; ohne Hinweis bleibt es offen. Bekanntgabe Freitag, 8. 1. 2027, drei Wochen: Ende Freitag, 29. 1. -/
theorem parteistellung_endet_ohne_einwendung :
    let t : Datum := ⟨2027, 1, 1⟩
    let b : Datum := ⟨2027, 1, 8⟩
    let keine : Einwendung := { am := none, nachtragZulaessig := .nein }
    parteistellung t b 21 true keine ⟨2027, 1, 29⟩ = some .nurZurZulaessigkeit ∧
    parteistellung t b 21 true keine ⟨2027, 1, 30⟩ = some .beendet ∧
    parteistellung t b 21 false keine ⟨2027, 2, 1⟩ = some .offen ∧
    parteistellung t b 21 true { keine with am := some ⟨2027, 1, 29⟩ } ⟨2027, 2, 1⟩ = some .nurZurZulaessigkeit ∧
    parteistellung t b 21 true { keine with am := some ⟨2027, 1, 30⟩ } ⟨2027, 2, 1⟩ = some .beendet ∧
    parteistellung t b 21 true { keine with nachtragZulaessig := .ja } ⟨2027, 2, 1⟩ = some .nurZurZulaessigkeit ∧
    parteistellung t b 21 true { keine with nachtragZulaessig := .offen } ⟨2027, 2, 1⟩ = some .offen ∧
    parteistellung ⟨2024, 6, 30⟩ b 21 true keine t = none := by decide

set_option maxRecDepth 10000 in
/-- Endet die Frist an einem Samstag (Bekanntgabe 9. 1. 2027, drei Wochen), rückt sie auf Montag, 1. 2. -/
theorem frist_rueckt_auf_werktag :
    fristEnde ⟨2027, 1, 9⟩ 21 = ⟨2027, 2, 1⟩ ∧
    anhoerungOffen ⟨2027, 1, 1⟩ ⟨2027, 1, 9⟩ 21 ⟨2027, 2, 1⟩ = some true ∧
    anhoerungOffen ⟨2027, 1, 1⟩ ⟨2027, 1, 9⟩ 21 ⟨2027, 2, 2⟩ = some false ∧
    anhoerungOffen ⟨2024, 6, 30⟩ ⟨2027, 1, 9⟩ 21 ⟨2027, 2, 2⟩ = none := by decide

/-- Der Bescheid kommt erst nach Fristablauf und nur bei erfüllter Prognose. -/
theorem abschluss_nach_fristablauf :
    let t : Datum := ⟨2027, 1, 1⟩
    let b : Datum := ⟨2027, 1, 8⟩
    abschluss t b 21 .ja ⟨2027, 1, 29⟩ = some .fristLaeuft ∧ abschluss t b 21 .ja ⟨2027, 1, 30⟩ = some .feststellungGiltAlsGenehmigung ∧
    abschluss t b 21 .nein ⟨2027, 1, 30⟩ = some .nichtNachAbs3 ∧ abschluss t b 21 .offen ⟨2027, 1, 30⟩ = some .offen ∧
    abschluss ⟨2024, 6, 30⟩ b 21 .ja ⟨2027, 1, 30⟩ = none := by decide

/-- Die Nachholung nach § 42 Abs 3 AVG: zwei Wochen ab Wegfall des Hindernisses (Freitag, 5. 2. 2027 bis Freitag, 19. 2.). -/
theorem nachtrag_vereinfacht_zwei_wochen :
    let k := AustrianLawLean.AVG.Fristen.kalender2026
    nachtrag k .ja .ja .ja ⟨2027, 2, 5⟩ ⟨2027, 2, 19⟩ none = .ja ∧ nachtrag k .ja .ja .ja ⟨2027, 2, 5⟩ ⟨2027, 2, 20⟩ none = .nein ∧
    nachtrag k .ja .ja .ja ⟨2027, 2, 5⟩ ⟨2027, 2, 19⟩ (some ⟨2027, 2, 18⟩) = .nein ∧ nachtrag k .nein .ja .ja ⟨2027, 2, 5⟩ ⟨2027, 2, 19⟩ none = .nein := by decide

end AustrianLawLean.GewO.Vereinfacht359b
