import AustrianLawLean.Raumordnung.Plan
import AustrianLawLean.Grundlagen.Datum

/-!
# Befristung von Bauland und Bebauungsfrist (Tabelle je Land)

Wer Bauland nicht bebaut, kann es verlieren: Mehrere Länder lassen die Gemeinde die Baulandwidmung befristen
(Folgewidmung, meist Grünland) oder verlangen sie. Dieses Modul legt die Regeln von sieben Ländern in eine
Tabelle (`regel`), rechnet das Fristende und den Stand einer Befristung (`fristEnde`, `stand`) und prüft eine
Verlängerung (`verlaengerung`). Oberösterreich und Tirol: in den gelesenen Bestimmungen keine Befristung gefunden.

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die Fassung vom 1. Jänner 2027
ist in allen gelesenen Gesetzen gleich (`ris.py gesetz ... --datum 2027-01-01`: dieselben Dokumentnummern).

| Land | Bestimmung | RIS-Dokument |
|---|---|---|
| Wien | Bauordnung für Wien § 4 Abs 4 | `LWI40013164` |
| Niederösterreich | NÖ Raumordnungsgesetz 2014 § 17 Abs 1, 2 | `LNO40070656` |
| Salzburg | Salzburger Raumordnungsgesetz 2009 § 29 Abs 2, 3 (§ 27 Abs 7) | `LSB40019978`, `LSB40019977` |
| Steiermark | Steiermärkisches Raumordnungsgesetz 2010 §§ 34 Abs 1, 36 Abs 1 bis 4 | `LST40029416`, `LST40029418` |
| Vorarlberg | Raumplanungsgesetz § 12 Abs 5, § 17 Abs 1 | `LVB40043680`, `LVB40043687` |
| Kärnten | Kärntner Raumordnungsgesetz 2021 § 35 Abs 1, 2 | `LKT40015843` |
| Burgenland | Burgenländisches Raumplanungsgesetz 2019 § 24 Abs 2a, 3 | `LBG40029737` |

Zitate (Wortlaut RIS):
* **Niederösterreich, § 17 (`LNO40070656`):** Abs 1: „Die Gemeinden haben bei Erstwidmungen von Bauland durch geeignete Maßnahmen, wie insbesondere durch Festlegung einer Befristung nach Abs. 2 oder Abschluss von Verträgen nach Abs. 3 eine rasche Bebauung durch Hauptgebäude sicherzustellen.“ Abs 2: „Bei der Erstwidmung von Bauland darf eine Befristung von maximal sieben Jahren sowie eine Folgewidmung mit der Wirkung festgelegt werden, dass nach Ablauf der Frist die Folgewidmung eintritt, wenn bis dahin mit keiner der Widmung entsprechenden Bebauung begonnen worden ist, wobei ein allfälliger Entschädigungsanspruch nach § 27 nicht entsteht.“ „Die Frist beginnt dabei mit dem Tag des Beschlusses des Gemeinderates über die Erlassung der Verordnung über die entsprechende Änderung des örtlichen Raumordnungsprogrammes“ […]. „Eine einmalige Verlängerung der Frist um höchstens drei Jahre ist auf Anregung des Grundeigentümers durch Beschluss des Gemeinderates möglich, wenn ein rechtzeitiger Baubeginn aus nicht vom Grundeigentümer zu vertretenden Gründen nicht möglich oder unzumutbar war. Solche Anregungen auf Fristerstreckung können bis sechs Monate vor Fristende bei der Gemeinde eingebracht werden.“
* **Salzburg, § 29 (`LSB40019978`):** Abs 2: „Baulandneuwidmungen von unverbauten Grundflächen sind, soweit keine Kennzeichnung als Aufschließungsgebiet oder -zone erfolgt, in ihrer zeitlichen Geltung dahin zu beschränken, dass mit Ablauf des zehnten Jahres ab Rechtswirksamkeit ihrer Ausweisung eine Folgewidmung eintritt, wenn bis dahin keine der Widmung entsprechende Bebauung begonnen worden ist.“ Abs 3: „Die Zehnjahresfrist gemäß Abs 2 kann von der Gemeindevertretung im Interesse einer zweckmäßigen und geordneten Bebauung auf Anregung der betreffenden Grundeigentümer vor ihrem Ablauf einmalig um bis zu fünf Jahre verlängert werden, wenn ein rechtzeitiger Baubeginn aus nicht von den Grundeigentümern zu vertretenden Gründen unmöglich war. Solche Anregungen auf Fristerstreckung können bis sechs Monate vor Fristende eingebracht werden.“ § 27 Abs 7 (`LSB40019977`): „Widmungen können in gesetzlich bestimmten Fällen zeitlich befristet werden.“
* **Steiermark, §§ 34, 36 (`LST40029416`, `LST40029418`):** § 34 Abs 1: „Anlässlich einer Revision oder Änderung des Flächenwidmungsplanes hat jede Gemeinde für unbebaute Grundstücke gemäß § 29 Abs. 2 oder 3 eines Grundeigentümers mit einer zusammenhängenden Fläche von mindestens 1.000 m² in Baugebieten gemäß § 30 Abs. 1 Z 1 bis 3 sowie 7 bis 10 entweder 1. privatwirtschaftliche Maßnahmen gemäß § 35 zu treffen oder 2. Bebauungsfristen gemäß § 36 festzulegen.“ § 36 Abs 1: „Zur Sicherung einer Bebauung von unbebauten Baulandgrundstücken kann die Gemeinde im Flächenwidmungsplan eine Bebauungsfrist von fünf Jahren festlegen.“ Abs 2: „Die Bebauungsfrist für Bauland gemäß § 29 Abs. 2 beginnt ab Rechtskraft des Flächenwidmungsplanes oder Bebauungsplanes zu laufen.“ Abs 3: „Zugleich mit der Festlegung der Bebauungsfrist ist für den Zeitpunkt des fruchtlosen Fristablaufes festzulegen, dass das Grundstück entweder 1. für die Leistung einer Raumordnungsabgabe durch den Grundeigentümer herangezogen wird oder 2. entgegen § 44 entschädigungslos als Freiland ausgewiesen wird, sofern dies mit dem örtlichen Entwicklungskonzept vereinbar ist.“
* **Vorarlberg, § 12 Abs 5 (`LVB40043680`):** „Die Gemeindevertretung hat gleichzeitig mit der Widmung eine vorerst lediglich ersichtlich zu machende Befristung und Folgewidmung festzulegen, wenn a) es sich um eine Neuwidmung als Baufläche oder Sondergebiet handelt, keine diese Fläche betreffende Vereinbarung nach § 38a Abs. 2 lit. a vorliegt und im Falle einer Neuwidmung als Baufläche die Fläche für sich genommen aufgrund ihrer Größe, Form und Lage zu einer geordneten Bebauung geeignet ist; die Frist beträgt sieben Jahre;“. **§ 17 Abs 1 (`LVB40043687`):** „Bauerwartungsflächen dürfen nur als Folgewidmung nach § 12 Abs. 5 oder bei Umwidmungen nach § 23 Abs. 2 lit. a festgelegt werden.“
* **Kärnten, § 35 (`LKT40015843`):** Abs 1: „Bei der Änderung des Flächenwidmungsplanes darf für als Bauland festgelegte Grundflächen, 1. die seit mindestens zehn Jahren als Bauland festgelegt sind, 2. auf denen mit einer widmungsgemäßen Bebauung nicht begonnen worden ist, 3. für die keine privatwirtschaftliche Vereinbarung mit der Gemeinde abgeschlossen oder keine Vorbehaltsfläche festgelegt wurden und 4. die zusammenhängend mindestens 500 m² umfassen, eine Bebauungsfrist von mindestens zehn Jahren ab Rechtswirksamkeit der Änderung des Flächenwidmungsplanes festgelegt werden.“ Abs 2: „Nach Ablauf der Bebauungsfrist darf eine neue Widmung festgelegt werden, wenn keine widmungsgemäße Bebauung begonnen wurde.“
* **Burgenland, § 24 (`LBG40029737`):** Abs 3: „Bei der Widmung von Bauland kann die Gemeinde eine Befristung von fünf bis zehn Jahren festlegen.“ „Sofern damit nicht den Zielsetzungen dieses Gesetzes oder eines Entwicklungsprogrammes widersprochen wird, hat die Gemeinde für Grundstücke, die bei Ablauf der Frist der Baulandwidmung keine in Art und Umfang dem Zweck der Widmung entsprechende Bebauung oder eine mit einer Bebauung in funktionellem Zusammenhang stehenden Nutzung aufweisen, innerhalb eines Jahres die Widmung zu ändern, wobei ein allfälliger Entschädigungsanspruch gemäß § 53 nicht entsteht.“ Abs 2a: „Die Neuwidmung von Bauland im Sinne des § 33 ist nur zulässig, wenn geeignete Maßnahmen zur Mobilisierung, wie eine Befristung gemäß Abs. 3 oder privatwirtschaftliche Maßnahmen gemäß Abs. 4, getroffen werden.“
* **Wien, § 4 Abs 4 (`LWI40013164`):** „Die Flächenwidmungspläne können die Widmung Bauland befristet ausweisen, wenn dies der Erreichung der gesetzlichen Ziele der Stadtplanung (§ 1 Abs. 2) dient.“

## Rechtsprechung

* **VwGH Ro 2025/13/0042 (26. 2. 2026), Rechtssatz 4 (`ECLI:AT:VWGH:2026:RO2025130042.J04`), zu § 29 und § 77b ROG 2009 (Salzburg):** „Demnach sind Baulandneuwidmungen von unverbauten Grundflächen nunmehr in ihrer zeitlichen Geltung grundsätzlich auf zehn Jahre zu beschränken, wobei diese Frist einmalig um bis zu fünf Jahre verlängert werden kann. Mit Ablauf dieser Frist tritt die Folgewidmung (in der Regel: Widmung vor der Baulandneuausweisung) ein, wenn bis zu diesem Zeitpunkt keine der Widmung entsprechende Bebauung begonnen wurde.“ Das bestätigt den Wortlaut des § 29 Abs 2 und 3 (Quelle, kein Rechtsprechungssatz des Modells). Abfrage zu § 77b: `ris.py judikatur "ROG 2009 §77b" --gericht Vwgh --text` (19 Treffer, die ersten zehn gelesen). Zu den übrigen Ländern wurde keine Rechtsprechung abgefragt (Lücke; `ris.py judikatur "ROG NÖ 2014 §22"` ergab keine Treffer, § 17 NÖ ROG nicht abgefragt).

## Befunde

* **Die Länder liegen weit auseinander (`hoechstdauer_noe_sbg`, `dauer_zulaessig_beispiele`):** Niederösterreich lässt eine Befristung bis zu sieben Jahren zu, Vorarlberg verlangt sieben, Salzburg zehn, das Burgenland fünf bis zehn, die Steiermark fünf, Kärnten mindestens zehn. Mit der Verlängerung kann Salzburg bis fünfzehn Jahre erreichen (10 + 5), Niederösterreich bis zehn (7 + 3).
* **Nur Salzburg verpflichtet die Gemeinde zur Befristung, ohne dass ein Vertrag sie ersetzen kann (`pflicht_muss_nur_salzburg`):** In Niederösterreich, dem Burgenland und der Steiermark genügt eine privatwirtschaftliche Maßnahme (Vertrag) statt der Befristung, in Vorarlberg entfällt die Pflicht, wenn eine Vereinbarung nach § 38a Abs 2 lit. a besteht (Pflicht `alternativ`; Vorarlberg: sonst zwingend, wenn die Fläche geeignet ist); in Kärnten und Wien darf die Gemeinde befristen (`kann`). Salzburgs Pflicht gilt ohne Kennzeichnung als Aufschließungsgebiet (§ 29 Abs 2).
* **Die Folge des Fristablaufs ist verschieden (`folge_tabelle`):** In Niederösterreich und Salzburg tritt die Folgewidmung kraft Plan ein; im Burgenland muss die Gemeinde binnen eines Jahres umwidmen (sofern das den Zielen des Gesetzes nicht widerspricht); in Kärnten darf sie neu widmen; in der Steiermark gibt es nach der Festlegung entweder die Raumordnungsabgabe (siehe `Raumordnung.Mobilisierung`) oder die entschädigungslose Rückwidmung in Freiland; Vorarlberg legt die Befristung zunächst nur ersichtlich fest, die Folgewidmung ist nach dem Wortlaut nicht näher bestimmt; die Bauerwartungsfläche darf nur als Folgewidmung festgelegt werden (§ 17 Abs 1), und das Modell nimmt sie als vorgesehene Folgewidmung an (Lesart).
* **Eine rechtzeitig begonnene Bebauung beendet die Befristung folgenlos (`stand_bebaut_rechtzeitig`);** eine Verlängerung gibt es nur in Niederösterreich (höchstens drei Jahre) und Salzburg (bis zu fünf), der Antrag muss bis sechs Monate vor Fristende gestellt werden, und der Baubeginn muss aus nicht vom Grundeigentümer zu vertretenden Gründen unmöglich gewesen sein (`verlaengerung_nie_ueber_hoechstmass`, `verlaengerung_beispiele`; das Modell prüft die Gründe nicht, sie sind Sache der Gemeinde).

**Annahmen:** (1) Die Dauer ist in ganzen Jahren; Beginn ist der Tag, den der Wortlaut nennt (Beschluss des Gemeinderates in Niederösterreich, Rechtswirksamkeit in Salzburg, Rechtskraft in der Steiermark, Rechtswirksamkeit der Änderung in Kärnten): Der Zeitpunkt ist Eingabe. (2) **Fristende (Lesart):** In Niederösterreich sagt das Gesetz, die Frist „beginnt dabei mit dem Tag des Beschlusses“, der Beginntag zählt also mit (`Zaehlung.tagZaehltMit`: Ende am Tag vor dem Jahrestag). Für die übrigen Länder nennt der Wortlaut den Beginn „ab“ einem Ereignis; das Modell rechnet das Ende am Jahrestag (`Zaehlung.tagZaehltNicht`); das Gesetz ordnet keine Fristenberechnung an, es ist eine Lesart (siehe `fristEnde`). (3) „Bis sechs Monate vor Fristende“ liest `verlaengerung` als: Antragstag plus sechs Monate (mit Klemmregel) nicht nach dem Fristende. (4) Eine Bebauung gilt als begonnen, wenn der Beginn nicht nach dem Fristende liegt; was „keine der Widmung entsprechende Bebauung begonnen“ heißt, ist Eingabe (Kärnten § 35 Abs 3: Bewilligung rechtskräftig und tatsächlicher Beginn). (5) Die Verlängerung (`verlaengerung`) prüft nur die Zeitgrenzen (zulässige Ausgangsdauer, Höchstmaß, Antragsfrist); dass der rechtzeitige Baubeginn aus nicht vom Grundeigentümer zu vertretenden Gründen nicht möglich war (Niederösterreich: „nicht möglich oder unzumutbar“, Salzburg: „unmöglich“), und der Beschluss der Gemeinde sind nicht Teil des Modells. (6) Die Zahl der Jahre gilt für den Regelfall; Ausnahmen (Salzburg § 29 Abs 4: bis zu fünf Jahre bei Handelsgroßbetrieben, Beherbergungsgroßbetrieben und Sonderflächen) sind nicht modelliert.

## Nicht modelliert

* Die Voraussetzungen der Festlegung (Kärnten § 35 Abs 1 Z 1 bis 4, Vorarlberg § 12 Abs 5 lit. a, Steiermark § 34 Abs 1: Fläche mindestens 1.000 m² und Baugebiete), Zeiten, die in die Frist nicht einzurechnen sind (Kärnten § 35 Abs 2 Satz 2), Löschung der Befristung, Entschädigung.
* Die Folgewidmung im Einzelnen (welche Widmung), das Verfahren der Rückwidmung, privatwirtschaftliche Maßnahmen (Verträge: Fristen von höchstens sieben Jahren in Niederösterreich § 17 Abs 3 Z 1 und fünf Jahren im Burgenland § 24 Abs 4c), Wien (§ 4 Abs 4: Dauer und Folge nicht geregelt), die Verlängerung im Burgenland (§ 24 Abs 7: Bebauungs- und Optionsfrist bis zu drei Jahren).
* Oberösterreich und Tirol: keine Befristung gelesen (Oberösterreich §§ 15, 16, 18 bis 37; Tirol §§ 27 bis 62); weitere Bestimmungen dieser Gesetze sind nicht durchsucht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Raumordnung.Befristung

open Grundlagen Plan

/-- Die zulässige Dauer der Befristung in Jahren nach dem Gesetz des Landes. -/
inductive Dauer
  /-- Höchstens `n` Jahre (Niederösterreich: „maximal sieben Jahren“). -/
  | hoechstens (n : Nat)
  /-- Genau `n` Jahre (Salzburg zehn, Vorarlberg sieben, Steiermark fünf). -/
  | genau (n : Nat)
  /-- Mindestens `n` Jahre (Kärnten: „mindestens zehn Jahren“). -/
  | mindestens (n : Nat)
  /-- Zwischen `a` und `b` Jahren (Burgenland: „fünf bis zehn Jahren“). -/
  | zwischen (a b : Nat)
  /-- Das Gesetz nennt keine Dauer (Wien § 4 Abs 4). -/
  | offen
  deriving DecidableEq, Repr

/-- Ist die Dauer `j` (ganze Jahre, mindestens 1) nach der Regel zulässig? -/
def Dauer.zulaessig : Dauer → Nat → Bool
  | .hoechstens n, j => decide (1 ≤ j ∧ j ≤ n)
  | .genau n, j => decide (j = n)
  | .mindestens n, j => decide (n ≤ j)
  | .zwischen a b, j => decide (a ≤ j ∧ j ≤ b)
  | .offen, j => decide (1 ≤ j)

/-- Muss oder darf die Gemeinde befristen? -/
inductive Pflicht
  /-- Die Gemeinde darf befristen (Kärnten, Wien). -/
  | kann
  /-- Die Gemeinde muss eine Mobilisierungsmaßnahme treffen; die Befristung ist eine von mehreren (Niederösterreich § 17 Abs 1, Burgenland § 24 Abs 2a, Steiermark § 34 Abs 1, Vorarlberg § 12 Abs 5: nur ohne Vereinbarung). -/
  | alternativ
  /-- Die Gemeinde muss befristen (Salzburg § 29 Abs 2). -/
  | muss
  deriving DecidableEq, Repr

/-- Was nach Fristablauf ohne Bebauung folgt. -/
inductive Folge
  /-- Die Folgewidmung tritt mit Ablauf der Frist ein (Niederösterreich § 17 Abs 2, Salzburg § 29 Abs 2). -/
  | folgewidmungTritt
  /-- Befristung und Folgewidmung sind vorerst nur ersichtlich zu machen; als Folgewidmung kommt die Bauerwartungsfläche in Betracht, die nur als Folgewidmung festgelegt werden darf (Vorarlberg § 12 Abs 5, § 17 Abs 1; Lesart: das Gesetz nennt die Folgewidmung nicht ausdrücklich). -/
  | nurErsichtlich
  /-- Die Gemeinde darf eine neue Widmung festlegen (Kärnten § 35 Abs 2). -/
  | neueWidmungDarf
  /-- Die Gemeinde muss binnen eines Jahres die Widmung ändern, soweit das den Zielen nicht widerspricht (Burgenland § 24 Abs 3). -/
  | gemeindeMussUmwidmen
  /-- Raumordnungsabgabe oder entschädigungslose Rückwidmung in Freiland, je nach Festlegung bei der Fristsetzung (Steiermark § 36 Abs 3). -/
  | abgabeOderRueckwidmung
  /-- Das Gesetz nennt die Folge nicht (Wien § 4 Abs 4). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wie das Fristende gerechnet wird (Lesart; siehe Dateikopf). -/
inductive Zaehlung
  /-- Der Beginntag zählt mit; die Frist endet am Tag vor dem Jahrestag (Niederösterreich: „beginnt […] mit dem Tag des Beschlusses“). -/
  | tagZaehltMit
  /-- Der Beginntag zählt nicht; die Frist endet am Jahrestag (Lesart für „ab Rechtswirksamkeit“ und „ab Rechtskraft“). -/
  | tagZaehltNicht
  deriving DecidableEq, Repr

/-- Die Regel eines Landes über die Befristung von Bauland. -/
structure Regel where
  /-- Muss oder darf die Gemeinde befristen? -/
  pflicht : Pflicht
  /-- Zulässige Dauer in Jahren. -/
  dauer : Dauer
  /-- Höchstmaß der einmaligen Verlängerung in Jahren, wenn das Gesetz eine vorsieht. -/
  verlaengerung : Option Nat
  /-- Folge des Fristablaufs. -/
  folge : Folge
  /-- Zählung des Fristendes. -/
  zaehlung : Zaehlung
  deriving DecidableEq, Repr

/-- Die Befristungsregel des Landes; `none`: in den gelesenen Bestimmungen keine Befristung gefunden (Oberösterreich, Tirol). Wien § 4 Abs 4, Niederösterreich § 17 Abs 1, 2, Salzburg § 29 Abs 2 bis 3, Steiermark §§ 34, 36, Vorarlberg § 12 Abs 5, Kärnten § 35, Burgenland § 24 Abs 3. -/
def regel : Bundesland → Option Regel
  | .wien => some ⟨.kann, .offen, none, .nichtGeregelt, .tagZaehltNicht⟩
  | .niederoesterreich => some ⟨.alternativ, .hoechstens 7, some 3, .folgewidmungTritt, .tagZaehltMit⟩
  | .salzburg => some ⟨.muss, .genau 10, some 5, .folgewidmungTritt, .tagZaehltNicht⟩
  | .steiermark => some ⟨.alternativ, .genau 5, none, .abgabeOderRueckwidmung, .tagZaehltNicht⟩
  | .vorarlberg => some ⟨.alternativ, .genau 7, none, .nurErsichtlich, .tagZaehltNicht⟩
  | .kaernten => some ⟨.kann, .mindestens 10, none, .neueWidmungDarf, .tagZaehltNicht⟩
  | .burgenland => some ⟨.alternativ, .zwischen 5 10, none, .gemeindeMussUmwidmen, .tagZaehltNicht⟩
  | .oberoesterreich => none
  | .tirol => none

/-- Der letzte Tag einer Frist von `jahre` Jahren ab `beginn` (Lesart, siehe `Zaehlung`): mit `tagZaehltMit` der Tag vor dem Jahrestag, mit `tagZaehltNicht` der Jahrestag (mit Klemmregel für den 29. Februar). Beginnt die Frist am 29. Februar und fehlt dieser Tag im Zieljahr, ist bei `tagZaehltMit` der Tag vor dem fehlenden Jahrestag der 28. Februar (nicht der 27.). -/
def fristEnde (z : Zaehlung) (beginn : Datum) (jahre : Nat) : Datum :=
  match z with
  | .tagZaehltMit =>
    (if beginn.monat = 2 ∧ beginn.tag = 29 ∧ (beginn.plusJahre jahre).tag = 28 then
      beginn.plusJahre jahre
    else (beginn.plusJahre jahre).vortag)
  | .tagZaehltNicht => beginn.plusJahre jahre

/-- Der Stand einer Befristung. -/
inductive Stand
  /-- Die gewählte Dauer ist nach dem Gesetz des Landes nicht zulässig. -/
  | dauerUnzulaessig
  /-- Die Frist läuft noch (die Bebauung hat nicht rechtzeitig begonnen, das Fristende ist nicht überschritten). -/
  | laeuft
  /-- Die Bebauung hat bis zum Fristende begonnen: die Befristung bleibt ohne Folge. -/
  | bebaut
  /-- Die Frist ist ohne rechtzeitigen Bebauungsbeginn abgelaufen; die Folge nennt das Land. -/
  | abgelaufen (folge : Folge)
  deriving DecidableEq, Repr

/-- Der Stand einer Befristung am Tag `heute`: Frist ab `beginn` über `jahre` Jahre, `bebauungsbeginn` der Tag, an dem mit einer widmungsentsprechenden Bebauung begonnen wurde (falls schon). `none`: Das Land hat in den gelesenen Bestimmungen keine Befristung. -/
def stand (land : Bundesland) (beginn heute : Datum) (jahre : Nat) (bebauungsbeginn : Option Datum) :
    Option Stand :=
  match regel land with
  | none => none
  | some r =>
    if r.dauer.zulaessig jahre = false then some .dauerUnzulaessig
    else
      let ende := fristEnde r.zaehlung beginn jahre
      let rechtzeitig := match bebauungsbeginn with
        | some b => Datum.le b ende
        | none => false
      if rechtzeitig then some .bebaut
      else if Datum.le heute ende then some .laeuft
      else some (.abgelaufen r.folge)

/-- Ergebnis eines Antrags auf Verlängerung der Frist. -/
inductive Verlaengerung
  /-- Die Zeitgrenzen des Gesetzes sind eingehalten (Höchstmaß, Antrag bis sechs Monate vor Fristende); neues Fristende. Ob die Gründe vorliegen (der rechtzeitige Baubeginn war aus nicht vom Grundeigentümer zu vertretenden Gründen nicht möglich beziehungsweise unmöglich) und ob die Gemeinde die Verlängerung beschließt, prüft das Modell nicht. -/
  | gewaehrbar (neuesEnde : Datum)
  /-- Die beantragte Verlängerung ist länger als das Gesetz zulässt. -/
  | zuLang
  /-- Die Ausgangsdauer ist nach dem Gesetz des Landes nicht zulässig; eine Verlängerung setzt eine zulässige Frist voraus. -/
  | dauerUnzulaessig
  /-- Der Antrag ist später als sechs Monate vor Fristende gestellt. -/
  | zuSpaet
  /-- Das Land sieht im gelesenen Wortlaut keine Verlängerung vor. -/
  | keineRegelGelesen
  deriving DecidableEq, Repr

/-- Verlängerung (Niederösterreich § 17 Abs 2: um höchstens drei Jahre; Salzburg § 29 Abs 3: um bis zu fünf Jahre): einmalig, auf Anregung, bis sechs Monate vor Fristende, und nur, wenn der rechtzeitige Baubeginn aus nicht vom Grundeigentümer zu vertretenden Gründen nicht möglich war. Die Gemeinde entscheidet; hier steht nur, ob die Zeitgrenzen des Gesetzes (Ausgangsdauer zulässig, Höchstmaß, Antragsfrist) eingehalten sind; die Gründe sind Eingabe der Gemeinde und nicht geprüft. -/
def verlaengerung (land : Bundesland) (beginn : Datum) (jahre zusatz : Nat) (antrag : Datum) :
    Option Verlaengerung :=
  match regel land with
  | none => none
  | some r =>
    match r.verlaengerung with
    | none => some .keineRegelGelesen
    | some m =>
      if r.dauer.zulaessig jahre = false then some .dauerUnzulaessig
      else if m < zusatz then some .zuLang
      else if Datum.le (antrag.plusMonate 6) (fristEnde r.zaehlung beginn jahre) then
        some (.gewaehrbar (fristEnde r.zaehlung beginn (jahre + zusatz)))
      else some .zuSpaet

/-- Befund: Die höchste Dauer einer Befristung: Niederösterreich sieben Jahre, mit Verlängerung zehn; Salzburg zehn, mit Verlängerung fünfzehn (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem hoechstdauer_noe_sbg :
    (∀ j, ((regel .niederoesterreich).map (fun r => r.dauer.zulaessig j) = some true) → j ≤ 7) ∧
    (∀ j, ((regel .salzburg).map (fun r => r.dauer.zulaessig j) = some true) → j = 10) ∧
    (regel .niederoesterreich).bind (·.verlaengerung) = some 3 ∧
    (regel .salzburg).bind (·.verlaengerung) = some 5 := by
  refine ⟨?_, ?_, rfl, rfl⟩
  · intro j h
    simp [regel, Dauer.zulaessig] at h
    omega
  · intro j h
    simp [regel, Dauer.zulaessig] at h
    exact h

/-- Befund: Zulässig sind in Niederösterreich 1 bis 7 Jahre, in Salzburg nur 10, in Vorarlberg nur 7, in der Steiermark nur 5, im Burgenland 5 bis 10, in Kärnten mindestens 10 Jahre (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem dauer_zulaessig_beispiele :
    (regel .niederoesterreich).map (·.dauer.zulaessig 7) = some true ∧
    (regel .niederoesterreich).map (·.dauer.zulaessig 8) = some false ∧
    (regel .niederoesterreich).map (·.dauer.zulaessig 0) = some false ∧
    (regel .salzburg).map (·.dauer.zulaessig 10) = some true ∧
    (regel .salzburg).map (·.dauer.zulaessig 7) = some false ∧
    (regel .vorarlberg).map (·.dauer.zulaessig 7) = some true ∧
    (regel .steiermark).map (·.dauer.zulaessig 5) = some true ∧
    (regel .steiermark).map (·.dauer.zulaessig 6) = some false ∧
    (regel .burgenland).map (·.dauer.zulaessig 4) = some false ∧
    (regel .burgenland).map (·.dauer.zulaessig 10) = some true ∧
    (regel .burgenland).map (·.dauer.zulaessig 11) = some false ∧
    (regel .kaernten).map (·.dauer.zulaessig 9) = some false ∧
    (regel .kaernten).map (·.dauer.zulaessig 25) = some true := by
  decide

/-- Befund: Die Pflicht zur Befristung ohne Vertragsalternative trifft nur Salzburg; Oberösterreich und Tirol haben (in den gelesenen Bestimmungen) keine Regel (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem pflicht_muss_nur_salzburg (land : Bundesland) :
    (regel land).map (·.pflicht) = some .muss ↔ land = .salzburg := by
  cases land <;> decide

/-- Befund: Die Folge des Fristablaufs je Land (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem folge_tabelle :
    (regel .niederoesterreich).map (·.folge) = some .folgewidmungTritt ∧
    (regel .salzburg).map (·.folge) = some .folgewidmungTritt ∧
    (regel .burgenland).map (·.folge) = some .gemeindeMussUmwidmen ∧
    (regel .kaernten).map (·.folge) = some .neueWidmungDarf ∧
    (regel .steiermark).map (·.folge) = some .abgabeOderRueckwidmung ∧
    (regel .vorarlberg).map (·.folge) = some .nurErsichtlich ∧
    (regel .wien).map (·.folge) = some .nichtGeregelt ∧
    regel .oberoesterreich = none ∧ regel .tirol = none := by
  decide

/-- Befund: Eine Verlängerung sieht der gelesene Wortlaut nur in Niederösterreich und Salzburg vor (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem verlaengerung_nur_noe_sbg (land : Bundesland) :
    ((regel land).bind (·.verlaengerung)).isSome = true ↔
      (land = .niederoesterreich ∨ land = .salzburg) := by
  cases land <;> decide

/-- Befund: Beginnt die Bebauung bis zum Fristende, ist die Befristung ohne Folge (`Stand.bebaut`), gleichgültig wann das Ende liegt, sofern die Dauer zulässig ist. -/
theorem stand_bebaut_rechtzeitig (land : Bundesland) (r : Regel) (beginn heute b : Datum) (jahre : Nat)
    (hr : regel land = some r) (hd : r.dauer.zulaessig jahre = true)
    (hb : Datum.le b (fristEnde r.zaehlung beginn jahre) = true) :
    stand land beginn heute jahre (some b) = some .bebaut := by
  simp [stand, hr, hd, hb]

/-- Befund: `Stand.abgelaufen` gibt es nur, wenn das Fristende vor dem heutigen Tag liegt und die Dauer zulässig war. -/
theorem abgelaufen_nur_nach_fristende (land : Bundesland) (beginn heute : Datum) (jahre : Nat)
    (b : Option Datum) (f : Folge) (h : stand land beginn heute jahre b = some (.abgelaufen f)) :
    ∃ r, regel land = some r ∧ r.dauer.zulaessig jahre = true ∧
      Datum.le heute (fristEnde r.zaehlung beginn jahre) = false := by
  unfold stand at h
  cases hr : regel land with
  | none => simp [hr] at h
  | some r =>
    simp only [hr] at h
    cases hz : r.dauer.zulaessig jahre
    · simp [hz] at h
    · refine ⟨r, rfl, hz, ?_⟩
      by_cases hle : Datum.le heute (fristEnde r.zaehlung beginn jahre) = true
      · exfalso
        cases b with
        | none => simp [hz, hle] at h
        | some d =>
          by_cases hd : Datum.le d (fristEnde r.zaehlung beginn jahre) = true
          · simp [hz, hd] at h
          · simp [hz, hd, hle] at h
      · simpa using hle

/-- Befund: Eine Verlängerung ist nie länger als das Höchstmaß des Gesetzes, setzt eine zulässige Ausgangsdauer voraus und ist nur möglich, wenn der Antrag bis sechs Monate vor dem Fristende gestellt ist (Lesart des Modells). -/
theorem verlaengerung_nie_ueber_hoechstmass (land : Bundesland) (beginn antrag e : Datum) (jahre zusatz : Nat)
    (h : verlaengerung land beginn jahre zusatz antrag = some (.gewaehrbar e)) :
    ∃ r m, regel land = some r ∧ r.verlaengerung = some m ∧ zusatz ≤ m ∧
      r.dauer.zulaessig jahre = true ∧
      Datum.le (antrag.plusMonate 6) (fristEnde r.zaehlung beginn jahre) = true := by
  unfold verlaengerung at h
  cases hr : regel land with
  | none => simp [hr] at h
  | some r =>
    simp only [hr] at h
    cases hv : r.verlaengerung with
    | none => simp [hv] at h
    | some m =>
      simp only [hv] at h
      by_cases h0 : r.dauer.zulaessig jahre = false
      · simp [h0] at h
      · have h0' : r.dauer.zulaessig jahre = true := by
          cases hz : r.dauer.zulaessig jahre
          · exact absurd hz h0
          · rfl
        by_cases h1 : m < zusatz
        · simp [h0, h1] at h
        · by_cases h2 : Datum.le (antrag.plusMonate 6) (fristEnde r.zaehlung beginn jahre) = true
          · exact ⟨r, m, rfl, hv, by omega, h0', h2⟩
          · simp [h0, h1, h2] at h

/-- Beispiel: Erstwidmung als Bauland mit Gemeinderatsbeschluss am 15. 3. 2021: In Niederösterreich endet eine siebenjährige Frist am 14. 3. 2028 (der Beschlusstag zählt mit), in Salzburg eine zehnjährige am 15. 3. 2031 (Lesart: Jahrestag). Beginnt die Frist am 29. 2. 2020, endet eine siebenjährige (Tag zählt mit) am 28. 2. 2027, eine achtjährige am 28. 2. 2028 (Tag vor dem 29. 2. 2028). -/
example :
    fristEnde .tagZaehltMit ⟨2021, 3, 15⟩ 7 = ⟨2028, 3, 14⟩ ∧
    fristEnde .tagZaehltNicht ⟨2021, 3, 15⟩ 10 = ⟨2031, 3, 15⟩ ∧
    fristEnde .tagZaehltMit ⟨2020, 2, 29⟩ 7 = ⟨2027, 2, 28⟩ ∧
    fristEnde .tagZaehltMit ⟨2020, 2, 29⟩ 8 = ⟨2028, 2, 28⟩ := by
  decide

/-- Beispiele für alle Ausgänge von `stand` (Nicht-Leerheit): Salzburg, Rechtswirksamkeit 15. 3. 2021, zehn Jahre, Fristende 15. 3. 2031: am 1. 12. 2026 läuft die Frist; mit Bebauungsbeginn am 1. 6. 2025 ist die Befristung ohne Folge; am 16. 3. 2031 ohne Bebauung ist sie abgelaufen (Folgewidmung); sieben Jahre sind in Salzburg unzulässig; Oberösterreich hat keine Regel. -/
theorem stand_beispiele :
    stand .salzburg ⟨2021, 3, 15⟩ ⟨2026, 12, 1⟩ 10 none = some .laeuft ∧
    stand .salzburg ⟨2021, 3, 15⟩ ⟨2026, 12, 1⟩ 10 (some ⟨2025, 6, 1⟩) = some .bebaut ∧
    stand .salzburg ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ 10 none = some (.abgelaufen .folgewidmungTritt) ∧
    stand .salzburg ⟨2021, 3, 15⟩ ⟨2031, 3, 15⟩ 10 none = some .laeuft ∧
    stand .salzburg ⟨2021, 3, 15⟩ ⟨2026, 12, 1⟩ 7 none = some .dauerUnzulaessig ∧
    stand .niederoesterreich ⟨2021, 3, 15⟩ ⟨2028, 3, 14⟩ 7 none = some .laeuft ∧
    stand .niederoesterreich ⟨2021, 3, 15⟩ ⟨2028, 3, 15⟩ 7 none = some (.abgelaufen .folgewidmungTritt) ∧
    stand .burgenland ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ 8 none = some (.abgelaufen .gemeindeMussUmwidmen) ∧
    stand .oberoesterreich ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ 8 none = none := by
  decide

/-- Beispiele für alle Ausgänge von `verlaengerung` (Nicht-Leerheit): Salzburg, Frist 10 Jahre ab 15. 3. 2021: Ein Antrag am 15. 9. 2030 (genau sechs Monate vor dem Fristende 15. 3. 2031) ist rechtzeitig, die Frist endet dann am 15. 3. 2036; am 16. 9. 2030 ist er zu spät; sechs Jahre sind zu lang; das Burgenland sieht keine Verlängerung vor (im gelesenen Wortlaut); Oberösterreich hat keine Regel. In Niederösterreich (7 Jahre ab 15. 3. 2021, Ende 14. 3. 2028) sind drei Jahre möglich, vier zu lang; war schon die Ausgangsdauer (neun Jahre) unzulässig, gibt es keine Verlängerung. -/
theorem verlaengerung_beispiele :
    verlaengerung .salzburg ⟨2021, 3, 15⟩ 10 5 ⟨2030, 9, 15⟩ = some (.gewaehrbar ⟨2036, 3, 15⟩) ∧
    verlaengerung .salzburg ⟨2021, 3, 15⟩ 10 5 ⟨2030, 9, 16⟩ = some .zuSpaet ∧
    verlaengerung .salzburg ⟨2021, 3, 15⟩ 10 6 ⟨2030, 9, 15⟩ = some .zuLang ∧
    verlaengerung .burgenland ⟨2021, 3, 15⟩ 10 1 ⟨2030, 9, 15⟩ = some .keineRegelGelesen ∧
    verlaengerung .oberoesterreich ⟨2021, 3, 15⟩ 10 1 ⟨2030, 9, 15⟩ = none ∧
    verlaengerung .niederoesterreich ⟨2021, 3, 15⟩ 7 3 ⟨2027, 9, 14⟩ = some (.gewaehrbar ⟨2031, 3, 14⟩) ∧
    verlaengerung .niederoesterreich ⟨2021, 3, 15⟩ 7 4 ⟨2027, 9, 14⟩ = some .zuLang ∧
    verlaengerung .niederoesterreich ⟨2021, 3, 15⟩ 9 3 ⟨2027, 9, 14⟩ = some .dauerUnzulaessig := by
  decide

end AustrianLawLean.Raumordnung.Befristung
