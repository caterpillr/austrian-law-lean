import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Uebergang1980

/-!
# Seeversicherung: Abandon, Verschollenheit und Fristen (§§ 861 bis 865 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 861 (`NOR12022398`), § 862 (`NOR12022399`), § 863 (`NOR12022400`), § 864 (`NOR12022401`), § 865 (`NOR12022402`).

Weiter zitiert: § 818 (`NOR12022355`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Fünfter Titel ‚Umfang des Schadens‘. Laut RIS in Kraft seit 1. März 1939; je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

**Fristen.** Die Anhaltungs- und die Verschollenheitsfrist sind bloßer Zeitablauf; ein freier Tag verschiebt nichts (Lesart, weil daran keine Handlung hängt). Am letzten Tag ist die Frist noch nicht abgelaufen. Die Abandonfrist ist eine Erklärungsfrist: Ein freier letzter Tag rückt auf den nächsten Werktag (`Regel.zivilrecht`, Art 5 EuFrÜb; von 1980 bis 1999 mit dem Kalender ab 1980). Endet die Frist vor 1980, ist kein Feiertagskalender hinterlegt: Ein Zugang bis zum rechnerischen Ende ist rechtzeitig, ein späterer offen. Monatsfristen mit `Datum.plusMonate`.

Zitate:
* **§ 861 UGB:**
  * § 861 Abs 1 Satz 1: „Der Versicherte ist befugt, die Zahlung der Versicherungssumme zum vollen Betrage gegen Abtretung der in Ansehung des versicherten Gegenstandes ihm zustehenden Rechte in folgenden Fällen zu verlangen (Abandon):“
  * § 861 Abs 1 Z 1: „wenn das Schiff verschollen ist;“
  * § 861 Abs 1 Z 2 Satz 1: „wenn der Gegenstand der Versicherung dadurch bedroht ist, daß das Schiff oder die Güter unter Embargo gelegt, von einer kriegführenden Macht aufgebracht, auf andere Weise durch Verfügung von hoher Hand angehalten oder durch Seeräuber genommen und während einer Frist von sechs, neun oder zwölf Monaten nicht freigegeben sind, je nachdem die Aufbringung, Anhaltung oder Nehmung geschehen ist:“
  * § 861 Abs 1 Z 2 lit a: „in einem europäischen Hafen oder in einem europäischen Meere einschließlich aller Häfen oder Teile des Mittelländischen, Schwarzen und Asowschen Meeres oder“
  * § 861 Abs 1 Z 2 lit b: „in einem anderen Gewässer, jedoch diesseits des Vorgebirgs der Guten Hoffnung und des Kap Horn, oder“
  * § 861 Abs 1 Z 2 lit c: „in einem Gewässer jenseits des einen jener Vorgebirge.“
  * § 861 Abs 2: „Die Fristen werden von dem Tage an berechnet, an welchem dem Versicherer der Unfall durch den Versicherten angezeigt wird (§ 818).“
* **§ 862 UGB:**
  * § 862 Abs 1: „Ein Schiff, welches eine Reise angetreten hat, ist als verschollen anzusehen, wenn es innerhalb der Verschollenheitsfrist den Bestimmungshafen nicht erreicht hat, auch innerhalb dieser Frist den Beteiligten keine Nachrichten über das Schiff zugegangen sind.“
  * § 862 Abs 2 Satz 1: „Die Verschollenheitsfrist beträgt:“
  * § 862 Abs 2 Z 1: „wenn sowohl der Abgangshafen als der Bestimmungshafen ein europäischer Hafen ist, bei Segelschiffen sechs, bei Dampfschiffen vier Monate;“
  * § 862 Abs 2 Z 2: „wenn entweder nur der Abgangshafen oder nur der Bestimmungshafen ein außereuropäischer Hafen ist, falls er diesseits des Vorgebirgs der Guten Hoffnung und des Kap Horn belegen ist, bei Segel- und Dampfschiffen neun Monate, falls er jenseits des einen jener Vorgebirge belegen ist, bei Segel- und Dampfschiffen zwölf Monate;“
  * § 862 Abs 2 Z 3: „wenn sowohl der Abgangs- als der Bestimmungshafen ein außereuropäischer Hafen ist, bei Segel- und Dampfschiffen sechs, neun oder zwölf Monate, je nachdem die Durchschnittsdauer der Reise nicht über zwei oder nicht über drei oder mehr als drei Monate beträgt.“
  * § 862 Abs 3: „Im Zweifel ist die längere Frist abzuwarten.“
* **§ 863 UGB:**
  * § 863 Satz 1: „Die Verschollenheitsfrist wird von dem Tage an berechnet, an welchem das Schiff die Reise angetreten hat.“
  * § 863 Satz 2: „Sind jedoch seit dessen Abgange Nachrichten von ihm angelangt, so wird von dem Tage an, bis zu welchem die letzte Nachricht reicht, diejenige Frist berechnet, welche maßgebend sein würde, wenn das Schiff von dem Punkte, an welchem es sich nach sicherer Nachricht zuletzt befunden hat, abgegangen wäre.“
* **§ 864 UGB:**
  * § 864 Abs 1: „Die Abandonerklärung muß dem Versicherer innerhalb der Abandonfrist zugegangen sein.“
  * § 864 Abs 2 Satz 1: „Die Abandonfrist beträgt sechs Monate, wenn im Falle der Verschollenheit (§ 861, Abs. 1, Nr. 1) der Bestimmungshafen ein europäischer Hafen ist und wenn im Falle der Aufbringung, Anhaltung oder Nehmung (§ 861, Abs. 1, Nr. 2) der Unfall sich in einem europäischen Hafen oder in einem europäischen Meere einschließlich aller Häfen oder Teile des Mittelländischen, Schwarzen und Asowschen Meeres zugetragen hat.“
  * § 864 Abs 2 Satz 2: „In den übrigen Fällen beträgt die Abandonfrist neun Monate.“
  * § 864 Abs 2 Satz 3: „Die Abandonfrist beginnt mit dem Ablaufe der in den §§ 861, 862 bezeichneten Fristen.“
  * § 864 Abs 3: „Bei der Rückversicherung beginnt die Abandonfrist mit dem Ablaufe des Tages, an welchem dem Rückversicherten von dem Versicherten der Abandon erklärt worden ist.“
* **§ 865 UGB:**
  * § 865 Abs 1: „Nach dem Ablaufe der Abandonfrist ist der Abandon unstatthaft, unbeschadet des Rechtes des Versicherten, nach Maßgabe der sonstigen Grundsätze Vergütung eines Schadens in Anspruch zu nehmen.“
  * § 865 Abs 2: „Ist im Falle der Verschollenheit des Schiffes die Abandonfrist versäumt, so kann der Versicherte zwar den Ersatz eines Totalschadens fordern; er hat jedoch, wenn die versicherte Sache wieder zum Vorscheine kommt und sich dabei ergibt, daß ein Totalverlust nicht vorliegt, auf Verlangen des Versicherers gegen Verzicht des letzteren auf die infolge der Zahlung der Versicherungssumme nach § 859 ihm zustehenden Rechte die Versicherungssumme zu erstatten und sich mit dem Ersatz eines etwa erlittenen teilweisen Schadens zu begnügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden. Die vier Rechtssätze zu ‚Abandon‘ (RS0004149, RS0033711, RS0080747, RS0033833) betreffen die Haftpflichtversicherung (Hinterlegung der Deckungssumme, § 156 VersVG), nicht den Abandon des UGB.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 861 Abs 1 Z 2 lit b und c teilen nach den Vorgebirgen; die Zuordnung eines Gewässers ist eine Eingabe.
* Die Häfen ‚einschließlich‘ des Mittelländischen, Schwarzen und Asowschen Meeres nennen nur § 861 und die Anhaltung in § 864 Abs 2; ob zum Beispiel ein nordafrikanischer Hafen am Mittelmeer auch für § 862 und den Bestimmungshafen in § 864 europäisch ist, sagt der Wortlaut nicht. Auch das gibt der Aufrufer an.
* § 862 nennt Segel- und Dampfschiffe; für andere Antriebe sagt er nichts, das Modell kennt nur diese beiden.
* § 862 Abs 3 gilt ‚im Zweifel‘: Das Modell nimmt die längste der bei den zweifelhaften Angaben möglichen Fristen.
* § 864 Abs 3 sagt nur, wann die Frist bei der Rückversicherung beginnt; die Länge richtet sich nach Abs 2. Die Frist beginnt erst mit dem Ablauf des Tages, an dem dem Rückversicherten der Abandon erklärt wurde; ein Zugang beim Rückversicherer noch an diesem Tag wahrt sie nach dieser Lesart nicht (`abandonfristGewahrt`).
* § 865 Abs 2 verlangt ‚gegen Verzicht‘; das Modell nimmt den Verzicht als Voraussetzung der Erstattung.

## Befunde

* **Befund:** Der Versicherte darf die volle Summe gegen Überlassung der Rechte verlangen (Abandon), wenn das Schiff verschollen ist oder festgehalten wird und nach sechs, neun oder zwölf Monaten (je nach Weltgegend, gerechnet ab der Anzeige) nicht frei ist (`anhaltung_861`).
* **Befund:** Verschollen ist ein Schiff, das nach einer Frist von vier bis zwölf Monaten weder angekommen ist noch Nachricht gegeben hat; kam eine Nachricht, zählt die Frist ab diesem letzten Punkt neu (`tabelle_862`, `beginn_863`).
* **Befund:** Die Erklärung muss binnen sechs oder neun Monaten beim Versicherer sein; danach ist der Abandon ausgeschlossen, bei Verschollenheit kann aber noch der Totalschaden verlangt werden (`abandonfrist_864`, `versaeumnis_865`).

## Nicht modelliert

* Ob eine Anhaltung oder Nehmung vorliegt, ist Eingabe.
* Die sonstigen Grundsätze über die Vergütung eines Schadens (§ 865 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 861 bis 865 UGB (Seeversicherung: Abandon, Anhaltungs-, Verschollenheits- und Abandonfrist) | `anhaltung_861`, `tabelle_862`, `beginn_863`, `abandonfrist_864`, `versaeumnis_865`

namespace AustrianLawLean.UGB.SeeversicherungAbandonFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## Wo etwas geschah -/

/-- Die drei Gebiete des § 861 Abs 1 Z 2 lit a bis c. § 862 teilt die Häfen in europäische und außereuropäische und diese nach den Vorgebirgen; ob dabei ein Hafen am Mittelmeer europäisch ist, sagt er nicht (der Aufrufer gibt es an). -/
inductive Gewaesser where
  /-- Europäischer Hafen oder europäisches Meer; nach § 861 (und § 864 Abs 2 bei Anhaltung) mit allen Häfen und Teilen des Mittelländischen, Schwarzen und Asowschen Meeres. -/
  | europaeisch
  /-- Anderes Gewässer, diesseits des Vorgebirgs der Guten Hoffnung und des Kap Horn. -/
  | diesseitsDerVorgebirge
  /-- Jenseits eines dieser Vorgebirge. -/
  | jenseitsEinesVorgebirges
  deriving DecidableEq, Repr

inductive Antrieb where
  | segel
  | dampf
  deriving DecidableEq, Repr

/-! ## Die Anhaltungsfrist (§ 861) -/

/-- § 861 Abs 1 Z 2 lit a bis c: sechs, neun oder zwölf Monate.

@key 10001702/p861/abs1/z2/lita
@key 10001702/p861/abs1/z2/litb
@key 10001702/p861/abs1/z2/litc -/
def anhaltungsMonate : Gewaesser → Nat
  | .europaeisch => 6
  | .diesseitsDerVorgebirge => 9
  | .jenseitsEinesVorgebirges => 12

/-- § 861 Abs 2: Die Frist läuft ab dem Tag, an dem der Versicherte dem Versicherer den Unfall anzeigt (§ 818). Sie ist ein bloßer Zeitablauf: kein Vorrücken bei freien Tagen (Lesart).

@key 10001702/p861/abs2 -/
def anhaltungsEnde (anzeige : Datum) (g : Gewaesser) : Datum := Datum.plusMonate anzeige (anhaltungsMonate g)

/-- Grund des Abandons (Überlassung der Rechte am Gegenstand gegen die volle Summe). -/
inductive Grund861 where
  /-- Z 1: das Schiff ist verschollen (§ 862). -/
  | verschollen (festgestellt : Wertung)
  /-- Z 2: Schiff oder Güter unter Embargo, von einer kriegführenden Macht aufgebracht, durch hoheitliche Verfügung angehalten oder durch Seeräuber genommen. -/
  | angehalten (bedroht : Wertung) (anzeige : Option Datum) (gebiet : Gewaesser) (innerhalbDerFristFreigegeben : Wertung)

/-- § 861 Abs 1: Darf der Versicherte die volle Summe gegen Abtretung verlangen? ‚nein‘: In diesem Fall (noch) kein Recht, weil eine Voraussetzung fehlt oder die Frist nicht abgelaufen ist. Ohne Anzeige läuft die Frist nicht; am letzten Tag ist sie noch nicht abgelaufen.

@key 10001702/p861/abs1/satz1
@key 10001702/p861/abs1/z1
@key 10001702/p861/abs1/z2/satz1 -/
def abandonRecht861 (grund : Grund861) (tag : Datum) : Wertung :=
  match grund with
  | .verschollen f => f
  | .angehalten _ none _ _ => .nein
  | .angehalten bedroht (some a) g frei =>
    Wertung.und bedroht (Wertung.und (Wertung.ofBool (Datum.lt (anhaltungsEnde a g) tag)) frei.nicht)

/-! ## Die Verschollenheitsfrist (§§ 862, 863) -/

/-- ‚Nicht über zwei Monate‘ (auch genau zwei). -/
def hoechstensMonate (n : Nat) (dauer : Nat × Nat) : Bool := decide (dauer.1 < n) || (decide (dauer.1 = n) && decide (dauer.2 = 0))

/-- § 862 Abs 2 bei bekannten Umständen. Beide Häfen europäisch: Segelschiff sechs, Dampfschiff vier Monate. Nur einer außereuropäisch: nach seiner Lage neun oder zwölf. Beide außereuropäisch: nach der durchschnittlichen Dauer der Reise (Monate, restliche Tage) sechs (höchstens zwei), neun (höchstens drei) oder zwölf.

@key 10001702/p862/abs2/satz1
@key 10001702/p862/abs2/z1
@key 10001702/p862/abs2/z2
@key 10001702/p862/abs2/z3 -/
def fristMonateBestimmt (abgang ziel : Gewaesser) (s : Antrieb) (dauer : Nat × Nat) : Nat :=
  match abgang, ziel with
  | .europaeisch, .europaeisch => if s = .segel then 6 else 4
  | .europaeisch, x | x, .europaeisch => if x = .diesseitsDerVorgebirge then 9 else 12
  | _, _ => if hoechstensMonate 2 dauer then 6 else if hoechstensMonate 3 dauer then 9 else 12

/-- Die möglichen Werte einer unbekannten Angabe. -/
def moeglich {α : Type} (alle : List α) : Option α → List α
  | some a => [a]
  | none => alle

/-- § 862 Abs 3: Ist eine Angabe zweifelhaft, ist die längste der in Betracht kommenden Fristen abzuwarten.

@key 10001702/p862/abs3 -/
def verschollenheitsMonate (abgang ziel : Option Gewaesser) (s : Option Antrieb) (dauer : Option (Nat × Nat)) : Nat :=
  let gebiete := [Gewaesser.europaeisch, .diesseitsDerVorgebirge, .jenseitsEinesVorgebirges]
  ((moeglich gebiete abgang).flatMap fun a =>
    (moeglich gebiete ziel).flatMap fun z =>
      (moeglich [Antrieb.segel, .dampf] s).flatMap fun an =>
        (moeglich [(1, 0), (2, 1), (4, 0)] dauer).map fun d => fristMonateBestimmt a z an d).foldl max 0

/-- § 863: Die Frist läuft ab dem Antritt der Reise; sind seit dem Abgang Nachrichten eingelangt, ab dem Tag, bis zu dem die letzte reicht. -/
def fristBeginn (reiseantritt : Datum) (letzteNachrichtBis : Option Datum) : Datum := letzteNachrichtBis.getD reiseantritt

/-- Das Ende der Verschollenheitsfrist. Liegt eine Nachricht vor, sind die Angaben (Lage des Abgangs, Antrieb, Dauer) die des Punktes, an dem das Schiff nach sicherer Nachricht zuletzt war, als wäre es von dort abgegangen. Bloßer Zeitablauf, kein Vorrücken.

@key 10001702/p863/t1/satz1
@key 10001702/p863/t1/satz2 -/
def verschollenheitsEnde (reiseantritt : Datum) (letzteNachrichtBis : Option Datum) (abgangOderLetzterPunkt ziel : Option Gewaesser)
    (s : Option Antrieb) (dauer : Option (Nat × Nat)) : Datum :=
  Datum.plusMonate (fristBeginn reiseantritt letzteNachrichtBis) (verschollenheitsMonate abgangOderLetzterPunkt ziel s dauer)

/-- § 862 Abs 1: Verschollen ist ein Schiff, das die Reise angetreten hat, innerhalb der Frist den Bestimmungshafen nicht erreicht hat und über das innerhalb der Frist den Beteiligten auch keine Nachrichten zugegangen sind. `nachrichtInDerFrist`: Ist in der nach § 863 berechneten Frist eine Nachricht über das Schiff zugegangen? (Eine Nachricht vom Schiff, die den Beginn nach § 863 Satz 2 verlegt hat, liegt vor der neu berechneten Frist und zählt hier nicht.) Vor Ablauf ‚nein‘.

@key 10001702/p862/abs1 -/
def verschollen862 (reiseAngetreten innerhalbDerFristAngekommen nachrichtInDerFrist : Wertung) (fristEnde tag : Datum) : Wertung :=
  Wertung.und reiseAngetreten
    (Wertung.und (Wertung.ofBool (Datum.lt fristEnde tag))
      (Wertung.und innerhalbDerFristAngekommen.nicht nachrichtInDerFrist.nicht))

/-! ## Die Abandonfrist (§ 864) -/

/-- Worauf der Abandon gestützt wird. `none`: die Lage ist unbekannt. -/
inductive AbandonFall where
  | verschollenheit (bestimmungshafen : Option Gewaesser)
  | anhaltung (unfallOrt : Option Gewaesser)
  deriving DecidableEq, Repr

/-- § 864 Abs 2 Satz 1 und 2: sechs Monate bei europäischem Bestimmungshafen (Verschollenheit) oder europäischem Ort des Unfalls (Anhaltung), sonst neun. ‚none‘: unbekannt.

@key 10001702/p864/abs2/satz1
@key 10001702/p864/abs2/satz2 -/
def abandonMonate : AbandonFall → Option Nat
  | .verschollenheit o | .anhaltung o => o.map fun g => if g = .europaeisch then 6 else 9

/-- Ist eine Erklärung am Tag `tag` noch bis zum Ende `ende` rechtzeitig, wenn ein freier letzter Tag auf den nächsten Werktag verschoben wird (Erklärungsfrist, `Regel.zivilrecht`)? Von 1980 bis 1999 mit dem Kalender `GmbHG.Uebergang1980.kalender1980`. Vor 1980 ist kein Kalender hinterlegt: ‚ja‘ bis zum rechnerischen Ende (eine Verschiebung verlängert nur), danach ‚offen‘. -/
def bisEnde (ende tag : Datum) (karfreitag : Wertung) : Wertung :=
  if ende.jahr < 1980 then
    if Datum.lt ende tag then .offen else .ja
  else if ende.jahr < 2000 then
    (Regel.zivilrecht.ende AustrianLawLean.GmbHG.Uebergang1980.kalender1980
      (AustrianLawLean.GmbHG.Uebergang1980.tag1980 ende)).rechtzeitig (AustrianLawLean.GmbHG.Uebergang1980.tag1980 tag)
  else
    (Regel.zivilrecht.ende (argKalender karfreitag) ende.toTag).rechtzeitig tag.toTag

/-- § 864 Abs 1, Abs 2 Satz 3 und Abs 3: Die Erklärung muss dem Versicherer innerhalb der Frist zugegangen sein. Die Frist beginnt mit dem Ablauf der Fristen der §§ 861, 862 (`vorfristEnde`), bei der Rückversicherung mit dem Ablauf des Tages, an dem dem Rückversicherten der Abandon erklärt wurde. ‚nein‘ auch für Zugang bis zum Ende der Vorfrist (noch nicht begonnen) und ohne Zugang. ‚offen‘: Dauer unbekannt oder Karfreitag strittig.

@key 10001702/p864/abs1
@key 10001702/p864/abs2/satz3
@key 10001702/p864/abs3 -/
def abandonfristGewahrt (fall : AbandonFall) (vorfristEnde : Datum) (zugang : Option Datum) (karfreitag : Wertung := .offen) :
    Wertung :=
  match zugang with
  | none => .nein
  | some z =>
    if Datum.lt vorfristEnde z then
      match abandonMonate fall with
      | some n => bisEnde (Datum.plusMonate vorfristEnde n) z karfreitag
      | none =>
        let a := bisEnde (Datum.plusMonate vorfristEnde 6) z karfreitag
        let b := bisEnde (Datum.plusMonate vorfristEnde 9) z karfreitag
        if a = b then a else .offen
    else .nein

/-! ## Folgen der Versäumung (§ 865) -/

/-- Was nach Ablauf der Abandonfrist gilt. -/
structure Folge865 where
  abandonStatthaft : Wertung
  /-- Ersatz eines Totalschadens (bei Verschollenheit auch ohne Abandon). -/
  totalschadenForderbar : Wertung
  deriving DecidableEq, Repr

/-- § 865 Abs 1 und Abs 2 erster Halbsatz: Nach Fristablauf ist der Abandon unstatthaft; der Anspruch auf Vergütung eines Schadens nach sonstigen Grundsätzen bleibt. Bei Verschollenheit kann trotzdem der Totalschaden verlangt werden. ‚fristVersaeumt = .nein‘ oder ‚offen‘: § 865 greift nicht oder ist offen.

@key 10001702/p865/abs1
@key 10001702/p865/abs2 -/
def nachFristversaeumnis865 (fristVersaeumt : Wertung) (verschollenheit : Bool) : Folge865 :=
  match fristVersaeumt with
  | .ja => ⟨.nein, if verschollenheit then .ja else .offen⟩
  | .nein => ⟨.offen, .offen⟩
  | .offen => ⟨.offen, .offen⟩

/-- § 865 Abs 2 zweiter Halbsatz: Der Versicherte muss die gezahlte Summe erstatten und sich mit dem Ersatz eines Teilschadens begnügen, wenn die Sache wieder auftaucht, kein Totalverlust vorliegt, der Versicherer es verlangt und gegen Zug auf seine Rechte aus § 859 verzichtet. ‚nein‘: eine dieser Voraussetzungen fehlt. Bedingung ist auch, dass die Versäumung bei Verschollenheit vorliegt.

@key 10001702/p865/abs2 -/
def rueckerstattung865 (verschollenheitMitVersaeumterFrist summeGezahlt wiederZumVorschein keinTotalverlust versichererVerlangt
    verzichtAufRechteAus859 : Wertung) : Wertung :=
  Wertung.und verschollenheitMitVersaeumterFrist (Wertung.und summeGezahlt (Wertung.und wiederZumVorschein
    (Wertung.und keinTotalverlust (Wertung.und versichererVerlangt verzichtAufRechteAus859))))

/-! ## Sätze -/

/-- **Befund (§ 861):** Anhaltungsfrist ab Anzeige, je nach Gebiet 6, 9 oder 12 Monate; am letzten Tag noch nicht, danach schon. -/
theorem anhaltung_861 :
    anhaltungsEnde ⟨2026, 1, 15⟩ .europaeisch = ⟨2026, 7, 15⟩ ∧ anhaltungsEnde ⟨2026, 1, 15⟩ .diesseitsDerVorgebirge = ⟨2026, 10, 15⟩ ∧
      anhaltungsEnde ⟨2026, 1, 15⟩ .jenseitsEinesVorgebirges = ⟨2027, 1, 15⟩ ∧
      abandonRecht861 (.angehalten .ja (some ⟨2026, 1, 15⟩) .europaeisch .nein) ⟨2026, 7, 14⟩ = .nein ∧
      abandonRecht861 (.angehalten .ja (some ⟨2026, 1, 15⟩) .europaeisch .nein) ⟨2026, 7, 15⟩ = .nein ∧
      abandonRecht861 (.angehalten .ja (some ⟨2026, 1, 15⟩) .europaeisch .nein) ⟨2026, 7, 16⟩ = .ja ∧
      abandonRecht861 (.angehalten .ja (some ⟨2026, 1, 15⟩) .europaeisch .ja) ⟨2026, 7, 16⟩ = .nein ∧
      abandonRecht861 (.angehalten .ja none .europaeisch .nein) ⟨2030, 1, 1⟩ = .nein ∧
      abandonRecht861 (.verschollen .offen) ⟨2026, 1, 1⟩ = .offen := by decide

/-- **Befund (§ 862 Abs 2):** Die Tabelle für die bekannten Fälle, mit genau zwei und genau drei Monaten Durchschnittsdauer. -/
theorem tabelle_862 :
    fristMonateBestimmt .europaeisch .europaeisch .segel (1, 0) = 6 ∧ fristMonateBestimmt .europaeisch .europaeisch .dampf (1, 0) = 4 ∧
      fristMonateBestimmt .europaeisch .diesseitsDerVorgebirge .dampf (1, 0) = 9 ∧
      fristMonateBestimmt .diesseitsDerVorgebirge .europaeisch .segel (1, 0) = 9 ∧
      fristMonateBestimmt .europaeisch .jenseitsEinesVorgebirges .segel (1, 0) = 12 ∧
      fristMonateBestimmt .jenseitsEinesVorgebirges .europaeisch .dampf (1, 0) = 12 ∧
      fristMonateBestimmt .diesseitsDerVorgebirge .jenseitsEinesVorgebirges .segel (2, 0) = 6 ∧
      fristMonateBestimmt .diesseitsDerVorgebirge .diesseitsDerVorgebirge .dampf (2, 1) = 9 ∧
      fristMonateBestimmt .jenseitsEinesVorgebirges .jenseitsEinesVorgebirges .dampf (3, 0) = 9 ∧
      fristMonateBestimmt .jenseitsEinesVorgebirges .diesseitsDerVorgebirge .segel (3, 1) = 12 := by decide

/-- **Befund (§ 862 Abs 3):** Im Zweifel die längere Frist. -/
theorem zweifel_862 :
    verschollenheitsMonate (some .europaeisch) (some .europaeisch) none none = 6 ∧
      verschollenheitsMonate (some .europaeisch) none (some .dampf) none = 12 ∧
      verschollenheitsMonate (some .diesseitsDerVorgebirge) (some .diesseitsDerVorgebirge) none none = 12 ∧
      verschollenheitsMonate none none none none = 12 ∧
      verschollenheitsMonate (some .europaeisch) (some .europaeisch) (some .dampf) none = 4 ∧
      verschollenheitsMonate none (some .diesseitsDerVorgebirge) none (some (1, 0)) = 9 ∧
      verschollenheitsMonate (some .diesseitsDerVorgebirge) none none (some (1, 0)) = 9 := by decide

/-- **Befund (§ 863):** Ohne Nachricht ab dem Antritt, mit Nachricht ab ihrem Tag mit den Angaben des letzten Punktes. -/
theorem beginn_863 :
    verschollenheitsEnde ⟨2026, 1, 10⟩ none (some .europaeisch) (some .europaeisch) (some .segel) none = ⟨2026, 7, 10⟩ ∧
      verschollenheitsEnde ⟨2026, 1, 10⟩ (some ⟨2026, 3, 31⟩) (some .europaeisch) (some .europaeisch) (some .segel) none = ⟨2026, 9, 30⟩ ∧
      verschollen862 .ja .nein .nein ⟨2026, 7, 10⟩ ⟨2026, 7, 10⟩ = .nein ∧ verschollen862 .ja .nein .nein ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ = .ja ∧
      verschollen862 .ja .ja .nein ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ = .nein ∧ verschollen862 .nein .nein .nein ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ = .nein ∧
      verschollen862 .ja .nein .ja ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ = .nein ∧ verschollen862 .ja .nein .offen ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ = .offen := by
  decide

/-- **Befund (§ 864):** Sechs Monate nach Ablauf der Vorfrist (15. Juli 2026): Zugang am 15. Jänner 2027 rechtzeitig, am 16. nicht; Zugang am Tag des Ablaufs der Vorfrist oder davor nicht. -/
theorem abandonfrist_864 :
    abandonfristGewahrt (.verschollenheit (some .europaeisch)) ⟨2026, 7, 15⟩ (some ⟨2027, 1, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.verschollenheit (some .europaeisch)) ⟨2026, 7, 15⟩ (some ⟨2027, 1, 16⟩) .ja = .nein ∧
      abandonfristGewahrt (.anhaltung (some .diesseitsDerVorgebirge)) ⟨2026, 7, 15⟩ (some ⟨2027, 1, 16⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2026, 7, 15⟩ (some ⟨2026, 7, 15⟩) .ja = .nein ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2026, 7, 15⟩ (some ⟨2026, 7, 16⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2026, 7, 15⟩ none .ja = .nein ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2027, 3, 1⟩) .ja = .offen ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2026, 10, 1⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .diesseitsDerVorgebirge)) ⟨2026, 7, 15⟩ (some ⟨2027, 4, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .diesseitsDerVorgebirge)) ⟨2026, 7, 15⟩ (some ⟨2027, 4, 16⟩) .ja = .nein ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2027, 1, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2027, 1, 16⟩) .ja = .offen ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2027, 4, 15⟩) .ja = .offen ∧
      abandonfristGewahrt (.verschollenheit none) ⟨2026, 7, 15⟩ (some ⟨2027, 4, 16⟩) .ja = .nein := by decide

/-- **Befund (§ 864, freier letzter Tag):** Das Ende am Samstag, dem 9. Mai 2026, rückt auf Montag, den 11. Mai. -/
theorem abandonfrist_freier_tag_864 :
    abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2025, 11, 9⟩ (some ⟨2026, 5, 11⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2025, 11, 9⟩ (some ⟨2026, 5, 12⟩) .ja = .nein ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨2025, 10, 3⟩ (some ⟨2026, 4, 7⟩) = .offen := by decide

/-- **Befund (§ 864 vor 2000):** Frist bis 15. Jänner 1997. -/
theorem abandonfrist_vor_2000 :
    abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1996, 7, 15⟩ (some ⟨1997, 1, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1996, 7, 15⟩ (some ⟨1997, 1, 16⟩) .ja = .nein ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1999, 1, 15⟩ (some ⟨1999, 7, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1999, 1, 15⟩ (some ⟨1999, 7, 16⟩) .ja = .nein := by decide

/-- **Befund (§ 864 vor 1980):** Bis zum rechnerischen Ende rechtzeitig, danach offen. -/
theorem abandonfrist_vor_1980 :
    bisEnde ⟨1979, 12, 30⟩ ⟨1979, 12, 30⟩ .ja = .ja ∧ bisEnde ⟨1979, 12, 30⟩ ⟨1979, 12, 31⟩ .ja = .offen ∧
      bisEnde ⟨1980, 1, 15⟩ ⟨1980, 1, 16⟩ .ja = .nein ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1979, 1, 15⟩ (some ⟨1979, 7, 15⟩) .ja = .ja ∧
      abandonfristGewahrt (.anhaltung (some .europaeisch)) ⟨1979, 1, 15⟩ (some ⟨1979, 7, 16⟩) .ja = .offen := by decide

/-- **Befund (§ 865):** Nach Fristversäumnis kein Abandon; bei Verschollenheit dennoch Totalschaden. -/
theorem versaeumnis_865 (w : Bool) :
    (nachFristversaeumnis865 .ja w).abandonStatthaft = .nein ∧ (nachFristversaeumnis865 .ja true).totalschadenForderbar = .ja ∧
      (nachFristversaeumnis865 .ja false).totalschadenForderbar = .offen ∧
      nachFristversaeumnis865 .nein w = ⟨.offen, .offen⟩ ∧ nachFristversaeumnis865 .offen w = ⟨.offen, .offen⟩ := by
  cases w <;> decide

/-- **Befund (§ 865 Abs 2):** Erstattet wird nur auf Verlangen und gegen Verzicht, und nur wenn alles erfüllt ist. -/
theorem rueckerstattung_865 :
    rueckerstattung865 .ja .ja .ja .ja .ja .ja = .ja ∧ rueckerstattung865 .ja .ja .ja .ja .nein .ja = .nein ∧
      rueckerstattung865 .ja .ja .ja .ja .ja .nein = .nein ∧ rueckerstattung865 .ja .ja .ja .nein .ja .ja = .nein ∧
      rueckerstattung865 .ja .nein .ja .ja .ja .ja = .nein ∧ rueckerstattung865 .nein .ja .ja .ja .ja .ja = .nein ∧
      rueckerstattung865 .ja .ja .offen .ja .ja .ja = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungAbandonFristen
