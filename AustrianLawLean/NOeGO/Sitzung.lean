import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.NOeGO.Gemeinderat

/-!
# NÖ Gemeindeordnung 1973: Einberufung auf Verlangen, Tagesordnung, Befangenheit, Aufhebung und Protokoll

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 45 (`LNO40074404`), § 46 (`LNO40001716`), § 50 (`LNO40001720`), § 52 (`LNO40001722`), § 53 (`LNO40085225`).

Zitate (wörtlich, Auszüge):

* **§ 45 Abs 2:** „Der Bürgermeister hat den Gemeinderat innerhalb von acht Tagen einzuberufen, wenn es von mindestens einem
  Drittel der Mitglieder des Gemeinderates oder von der Aufsichtsbehörde verlangt wird. Diese Sitzung ist spätestens innerhalb
  von drei Wochen ab dem Einlangen des Verlangens abzuhalten.“
* **§ 46 Abs 1:** „Ein in den Wirkungskreis des Gemeinderates fallender Gegenstand ist vom Bürgermeister in die Tagesordnung der
  nächsten Gemeinderatssitzung aufzunehmen und vom Gemeinderat in dieser zu behandeln, wenn dies von mindestens einem Drittel
  der Mitglieder des Gemeinderates spätestens eine Woche vor der Gemeinderatssitzung beantragt wird.“
* **§ 46 Abs 3:** „Gegenstände, die nicht in die Tagesordnung aufgenommen sind, können nur dann behandelt werden, wenn der
  Gemeinderat hiezu seine Zustimmung gibt. Solche Anträge (Dringlichkeitsanträge) kann jedes Mitglied des Gemeinderates
  schriftlich und mit einer Begründung versehen vor Beginn der Sitzung einbringen.“
* **§ 50 Abs 1:** „Der Bürgermeister und die Mitglieder der Kollegialorgane sind von der Beratung und Beschlußfassung über einen
  Verhandlungsgegenstand wegen Befangenheit ausgeschlossen:“
* **§ 50 Abs 3:** „Eine Befangenheit liegt nicht vor, wenn die im Abs. 1 genannten Organe an einem Verhandlungsgegenstand
  lediglich als Angehörige einer Berufsgruppe oder einer Bevölkerungsgruppe beteiligt sind, deren gemeinsame Interessen durch
  den Verhandlungsgegenstand berührt werden und deren Interessen zu vertreten sie berufen sind.“
* **§ 50 Abs 4:** „Verursacht die Befangenheit in einem Verhandlungsgegenstand die Beschlußunfähigkeit des Gemeinderates, so
  entscheidet über den Verhandlungsgegenstand die Aufsichtsbehörde; im Falle der Beschlußunfähigkeit eines anderen
  Kollegialorganes wegen Befangenheit entscheidet über den Verhandlungsgegenstand der Gemeinderat.“
* **§ 52:** „Nach Ablauf von drei Jahren nach dem Tag des Beschlusses oder wenn der Beschluß vollzogen worden ist und ein Dritter
  bereits gutgläubig Rechte erworben hat, ist eine Aufhebung nach dieser Gesetzesstelle nicht mehr zulässig.“
* **§ 53 Abs 3:** „Das Sitzungsprotokoll ist längstens binnen zwei Wochen nach der Sitzung zu erstellen.“
* **§ 53 Abs 5:** „Den Mitgliedern des Gemeinderates steht es frei, gegen den Inhalt des Sitzungsprotokolls schriftlich
  spätestens in der nächsten Sitzung Einwendungen zu erheben, worüber in derselben Sitzung zu beschließen ist.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: § 45 ab 8. Jänner 2025 (die frühere Fassung `LNO40055185` kannte die
Heilung durch Kenntnisbekanntgabe nicht), § 46, § 50 und § 52 ab 1. Jänner 2015, § 53 ab 27. Jänner 2026 (früher `LNO40078820`:
Ausfertigung „danach umgehend“). Jede Funktion nimmt den Stichtag (Tag des Verlangens, der Sitzung oder des Beschlusses) und
antwortet für einen früheren Tag mit `none`. Ältere Sitzungen beurteilt das Modul nicht.

## Rechtsprechung

VwGH 22. September 1992, 92/05/0095 (ECLI:AT:VWGH:1992:1992050095.X01) zur Mitwirkung eines befangenen Gemeindeorgans an einem
Bescheid des Gemeinderates: Der wesentliche Verfahrensmangel hängt an Beschlussfähigkeit und Mehrheit ohne das befangene Organ.
VwGH 15. Mai 2012, 2009/05/0088 (ECLI:AT:VWGH:2012:2009050088.X02, zum Gemeindevorstand) sagt dasselbe und fügt an, dass die
Relevanz auch sonst gegeben sein kann. Beides betrifft das Berufungsverfahren; `aufzuhebenWegenBefangenheit` bildet nur die
Aufhebung nach § 52 lit c ab. Abfrage „GdO NÖ 1973 §46“ (VwGH): 0 Rechtssätze (25. Dezember 2026).

## Befunde

* Die Einberufung auf Verlangen hat zwei Fristen: acht Tage für die Einberufung, drei Wochen für die Sitzung. Wer am achten
  Tag für den zweiundzwanzigsten Tag einberuft, wahrt die erste und versäumt die zweite (`frist_getrennt`).
* Nach § 52 lit c zählt, was ohne das befangene Mitglied geschehen wäre: Bei klarer Mehrheit und genügender Anwesenheit ist der
  Beschluss trotz Mitwirkung nicht aufzuheben (`mitwirkung_ohne_folge`).

## Lesarten

* „Spätestens eine Woche vor der Gemeinderatssitzung“: sieben Tage vor dem Sitzungstag; fällt der rechnerische Tag auf keinen
  Werktag, ist die Zeit nach dem vorangehenden Werktag bis zu ihm offen.
* „Diese Sitzung ist spätestens innerhalb von drei Wochen“: 21 Tage nach dem Einlangen.
* „eine Person, die ... in Lebensgemeinschaft lebt, sowie ein Kind, ein Enkelkind und ein Urenkel einer dieser Personen“: die
  Nachkommen aller Genannten einschließlich der Lebensgefährtin. Ehegatten der Lebensgefährtin oder der Nachkommen kennt das
  Modell nicht.
* „ohne diese Stimme“: die eine Stimme des befangenen Mitglieds fällt aus Anwesenheit und, wenn sie zustimmte, aus den
  Zustimmungen weg.

## Nicht modelliert

* Die Gründe nach § 50 Abs 1 Z 5 (wichtige Gründe) sind eine Wertung des Aufrufers; § 50 Abs 2 (Beiziehung zur Auskunft).
* § 46 Abs 4 (Kundmachung der Tagesordnung) und § 49 (Sitzungspolizei).
* § 52: die Aufhebung durch die Aufsichtsbehörde selbst (§ 92) und die Kenntnis der Behörde.
* § 53 Abs 1, 2, 3 Satz 2 bis 4, 4, 6, 7: Inhalt, Abfassung, Unterfertigung, Ausfertigung und Einsicht.
-/

-- Modultabelle: §§ 45 Abs 2, 46, 50, 52, 53 NÖ GdO 1973 | `frist_getrennt`, `mitwirkung_ohne_folge`

namespace AustrianLawLean.NOeGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der modellierten Fassung des § 45. -/
def beginn45 : Datum := ⟨2025, 1, 8⟩

/-- Beginn der modellierten Fassung der §§ 46, 50 und 52. -/
def beginn46 : Datum := ⟨2015, 1, 1⟩

/-- Beginn der modellierten Fassung des § 53. -/
def beginn53 : Datum := ⟨2026, 1, 27⟩

/-! ## § 45 Abs 2: Fristen nach dem Verlangen -/

/-- § 45 Abs 2 Satz 1: Einberufung innerhalb von acht Tagen nach dem Verlangen. -/
def einberufungRechtzeitig (einlangen einberufen : Datum) : Option Wertung :=
  seit beginn45 einlangen (binnenTagen einlangen einberufen 8)

/-- § 45 Abs 2 Satz 2: Die Sitzung liegt innerhalb von drei Wochen ab dem Einlangen. -/
def sitzungRechtzeitig (einlangen sitzung : Datum) : Option Wertung :=
  seit beginn45 einlangen (binnenTagen einlangen sitzung 21)

/-! ## § 46: Tagesordnung und Dringlichkeit -/

/-- § 46 Abs 1: Der Gegenstand ist in die nächste Sitzung aufzunehmen, wenn er in den Wirkungskreis fällt und mindestens ein
Drittel der Mitglieder ihn spätestens eine Woche vor der Sitzung beantragt. -/
def aufzunehmen (imWirkungskreis : Bool) (antragsteller mitglieder : Nat) (antrag sitzung : Datum) : Option Wertung :=
  seit beginn46 sitzung <|
    Wertung.und (Wertung.ofBool imWirkungskreis)
      (Wertung.und (pruefeZahl antragsteller mitglieder (mindestensEinTeil 3 antragsteller mitglieder))
        (vorDemTagRueckwaerts sitzung antrag 7))

/-- § 46 Abs 2: Der Bürgermeister darf einen aufgenommenen Gegenstand zu Beginn der Sitzung absetzen, außer er ist nach Abs 1
beantragt. -/
def absetzbar (zuBeginn nachAbs1Beantragt : Bool) (stichtag : Datum) : Option Bool :=
  seit beginn46 stichtag (zuBeginn && !nachAbs1Beantragt)

/-- § 46 Abs 3: Ein nicht aufgenommener Gegenstand darf behandelt werden, wenn der Antrag schriftlich, begründet und vor Beginn
eingebracht ist und der Gemeinderat zustimmt (einfache Mehrheit nach § 51 Abs 1). -/
def dringlichkeit (schriftlich begruendet vorBeginn : Bool) (ja anwesend : Nat) (stichtag : Datum) : Option Ergebnis :=
  seit beginn46 stichtag <|
    if schriftlich && begruendet && vorBeginn then einfacheMehrheit ja anwesend else .abgelehnt

/-! ## § 50: Befangenheit -/

/-- § 50 Abs 1 Z 1: die aufgezählten Verwandten. `sie selbst` ist `selbst`; wer nicht in der Liste steht, ist `sonstige`. -/
inductive Person where
  | selbst | kind | enkel | urenkel | elternteil | grosselternteil | urgrosselternteil | geschwister | tanteOnkel
  | nichteNeffe | cousin
  | sonstige
  deriving DecidableEq, Repr

/-- Die Beziehung zur Person, die an der Sache beteiligt ist. -/
inductive Beteiligter where
  /-- Eine Person der Liste, `ueberEhe` sagt, ob es deren Ehegatte oder eingetragener Partner ist. -/
  | liste (p : Person) (ueberEhe : Bool)
  /-- Die Lebensgefährtin oder der Lebensgefährte. -/
  | lebensgefaehrte
  /-- Kind, Enkelkind oder Urenkel einer der genannten Personen. -/
  | nachkommeEinerGenannten
  deriving DecidableEq, Repr

/-- § 50 Abs 1 Z 1: Die Beteiligung dieser Person macht befangen. Der Ehegatte der Person selbst zählt, auch wenn `p = selbst`. -/
def z1 : Beteiligter → Bool
  | .liste .sonstige _ => false
  | .liste _ _ => true
  | .lebensgefaehrte => true
  | .nachkommeEinerGenannten => true

/-- Die Umstände eines Organs zu einem Gegenstand. -/
structure Lage where
  /-- Z 1: die beteiligte Person aus der Aufzählung, falls eine beteiligt ist. -/
  beteiligt : Option Beteiligter
  /-- Z 2: Sache der Wahl- oder Pflegeeltern, Wahl- oder Pflegekinder, des Mündels oder Pflegebefohlenen. -/
  wahlOderPflegeSache : Bool
  /-- Z 3: Bevollmächtigte einer Partei, früher oder noch. -/
  bevollmaechtigt : Bool
  /-- Z 4: Berufungsverfahren und Mitwirkung am angefochtenen Bescheid in unterer Instanz. -/
  mitgewirktUntereInstanz : Bool
  /-- Z 5: sonstige wichtige Gründe, die die volle Unbefangenheit in Zweifel setzen. -/
  wichtigeGruende : Wertung
  /-- Abs 3: nur als Angehöriger einer Berufs- oder Bevölkerungsgruppe beteiligt, deren Interessen zu vertreten sind. -/
  nurGruppeninteresse : Wertung

/-- § 50 Abs 1 und 3: befangen ist, wer unter eine Ziffer fällt und nicht nur ein Gruppeninteresse hat. Die Ausnahme des Abs 3
greift nicht für die Bevollmächtigung nach Z 3 (Lesart: wer eine Partei vertritt, ist nicht „lediglich“ als Gruppenangehöriger
beteiligt). -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  seit beginn46 stichtag <|
    Wertung.oder (Wertung.ofBool l.bevollmaechtigt)
      (Wertung.und (Wertung.nicht l.nurGruppeninteresse)
        (Wertung.oder
          (Wertung.ofBool ((l.beteiligt.map z1).getD false || l.wahlOderPflegeSache || l.mitgewirktUntereInstanz))
          l.wichtigeGruende))

/-- Wer über den Gegenstand entscheidet. -/
inductive Zustaendig where
  | organSelbst | aufsichtsbehoerde | gemeinderat
  deriving DecidableEq, Repr

/-- § 50 Abs 4: Macht die Befangenheit den Gemeinderat beschlussunfähig, entscheidet die Aufsichtsbehörde, bei einem anderen
Kollegialorgan der Gemeinderat. -/
def zustaendig (istGemeinderat unfaehigDurchBefangenheit : Bool) (stichtag : Datum) : Option Zustaendig :=
  seit beginn46 stichtag <|
    if !unfaehigDurchBefangenheit then .organSelbst
    else if istGemeinderat then .aufsichtsbehoerde else .gemeinderat

/-! ## § 52: Aufhebung von Beschlüssen -/

/-- § 52 lit c: Ein befangenes Mitglied hat mitgewirkt, und ohne es wäre der Gemeinderat nicht beschlussfähig gewesen (§ 48 Abs 1,
in der zweiten Sitzung § 48 Abs 2) oder die erforderliche Mehrheit nicht zustandegekommen (§ 51 Abs 1; `zweiDrittel` für Gegenstände,
die zwei Drittel verlangen). Die Zahlen sind die der Sitzung mit dem Mitglied. Ein Antrag, der auch mit ihm nicht angenommen war,
ergibt `offen`. -/
def aufzuhebenWegenBefangenheit (zweiteSitzung zweiDrittel : Bool) (anwesend mitglieder ja : Nat) (stimmteZu : Bool)
    (beschlusstag : Datum) : Option Wertung :=
  seit beginn46 beschlusstag <|
    let erreicht := fun (j a : Nat) => if zweiDrittel then decide (2 * a ≤ 3 * j) else mehrAlsHaelfte j a
    if anwesend = 0 ∨ anwesend < ja ∨ (stimmteZu ∧ ja = 0) ∨ (!stimmteZu ∧ ja = anwesend) ∨ !erreicht ja anwesend then .offen
    else
      let ohneJa := if stimmteZu then ja - 1 else ja
      let faehig :=
        if zweiteSitzung then AustrianLawLean.NOeGO.Gemeinderat.beschlussfaehigZweiteSitzung (anwesend - 1) mitglieder
        else AustrianLawLean.NOeGO.Gemeinderat.beschlussfaehig (anwesend - 1) mitglieder
      Wertung.oder (Wertung.nicht faehig) (Wertung.ofBool (!erreicht ohneJa (anwesend - 1)))

/-- § 52 letzter Satz: Die Aufhebung ist nicht mehr zulässig, wenn drei Jahre seit dem Beschluss abgelaufen sind oder er vollzogen
ist und ein Dritter gutgläubig Rechte erworben hat. -/
def aufhebungZulaessig (beschlusstag entscheidung : Datum) (vollzogen gutglaeubigerErwerb : Bool) : Option Wertung :=
  seit beginn46 beschlusstag <|
    Wertung.und (Wertung.ofBool (!(vollzogen && gutglaeubigerErwerb))) (binnenMonaten beschlusstag entscheidung 36)

/-! ## § 53: Sitzungsprotokoll -/

/-- § 53 Abs 3: Das Protokoll ist längstens binnen zwei Wochen nach der Sitzung zu erstellen. -/
def protokollRechtzeitig (sitzung erstellt : Datum) : Option Wertung :=
  seit beginn53 sitzung (binnenTagen sitzung erstellt 14)

/-- § 53 Abs 5: Einwendungen schriftlich, spätestens in der nächsten Sitzung. Sie richten sich gegen den Inhalt des Protokolls
der Sitzung; eine Einwendung vor dieser Sitzung oder eine nächste Sitzung davor ist unmöglich (`none`). -/
def einwendungZulaessig (schriftlich : Bool) (sitzung einwendung naechsteSitzung : Datum) : Option Bool :=
  if Datum.le sitzung einwendung && Datum.le sitzung naechsteSitzung then
    seit beginn53 sitzung (schriftlich && Datum.le einwendung naechsteSitzung)
  else none

/-! ## Sätze und Beispiele -/

/-- Die beiden Fristen des § 45 Abs 2 sind getrennt: am achten Tag einberufen ist rechtzeitig, die Sitzung am zweiundzwanzigsten
Tag nach dem Verlangen nicht. Ausgewiesen an festen Werten. -/
theorem frist_getrennt :
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- Grenzen: der 8. und der 9. Tag, der 21. und der 22. Tag nach Montag, dem 1. März 2027. -/
example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2025, 1, 7⟩ ⟨2025, 1, 8⟩ = none := by decide +kernel

/-- Sieben von 19 Mitgliedern sind ein Drittel, sechs nicht; acht Tage vorher reicht, sechs nicht. -/
example : aufzunehmen true 7 19 ⟨2027, 3, 8⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    aufzunehmen true 6 19 ⟨2027, 3, 8⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    aufzunehmen true 7 19 ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    absetzbar true true ⟨2027, 3, 16⟩ = some false ∧
    dringlichkeit true true true 11 19 ⟨2027, 3, 16⟩ = some .angenommen ∧
    dringlichkeit true false true 19 19 ⟨2027, 3, 16⟩ = some .abgelehnt := by decide +kernel

/-- Befangen ist der Gemeinderat in der Sache seiner Cousine und ihres Ehegatten, nicht in der einer entfernteren Person;
ein bloßes Gruppeninteresse nimmt die Befangenheit. -/
def beispielCousine : Lage := ⟨some (.liste .cousin true), false, false, false, .nein, .nein⟩

example : befangen beispielCousine ⟨2027, 3, 16⟩ = some .ja ∧
    befangen { beispielCousine with beteiligt := some (.liste .sonstige false) } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielCousine with nurGruppeninteresse := .ja } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielCousine with beteiligt := none, wichtigeGruende := .offen } ⟨2027, 3, 16⟩ = some .offen ∧
    zustaendig true true ⟨2027, 3, 16⟩ = some .aufsichtsbehoerde ∧
    zustaendig false true ⟨2027, 3, 16⟩ = some .gemeinderat ∧
    zustaendig true false ⟨2027, 3, 16⟩ = some .organSelbst := by decide +kernel

/-- Mitwirkung ohne Folge: Bei 19 Mitgliedern, 17 Anwesenden und 15 Zustimmungen bleibt auch ohne die befangene Stimme alles
gültig; bei 13 Anwesenden (ohne sie 12, zwei Drittel von 19 sind 13) oder bei 9 von 17 Zustimmungen ist aufzuheben.
Ausgewiesen an festen Werten. -/
theorem mitwirkung_ohne_folge :
    aufzuhebenWegenBefangenheit false false 17 19 15 true ⟨2027, 3, 16⟩ = some .nein ∧
    aufzuhebenWegenBefangenheit false false 13 19 13 true ⟨2027, 3, 16⟩ = some .ja ∧
    aufzuhebenWegenBefangenheit false false 17 19 9 true ⟨2027, 3, 16⟩ = some .ja ∧
    aufzuhebenWegenBefangenheit false false 17 19 10 false ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- In der zweiten Sitzung genügt mehr als die Hälfte (11 von 19); bei einem Gegenstand mit Zweidrittelerfordernis fällt die
Mehrheit ohne die befangene Stimme weg. -/
example : aufzuhebenWegenBefangenheit true false 12 19 12 true ⟨2027, 3, 16⟩ = some .nein ∧
    aufzuhebenWegenBefangenheit false false 12 19 12 true ⟨2027, 3, 16⟩ = some .ja ∧
    aufzuhebenWegenBefangenheit false true 15 19 10 true ⟨2027, 3, 16⟩ = some .ja ∧
    aufzuhebenWegenBefangenheit false false 15 19 10 true ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- Drei Jahre nach dem Beschluss vom 16. März 2027 (das Ende ist Samstag, der 16. März 2030): danach keine Aufhebung; vollzogen und gutgläubig erworben
sperrt sofort. -/
example : aufhebungZulaessig ⟨2027, 3, 16⟩ ⟨2030, 3, 15⟩ false false = some .ja ∧
    aufhebungZulaessig ⟨2027, 3, 16⟩ ⟨2030, 3, 19⟩ false false = some .nein ∧
    aufhebungZulaessig ⟨2027, 3, 16⟩ ⟨2027, 4, 1⟩ true true = some .nein := by decide +kernel

/-- Protokoll binnen zwei Wochen (Dienstag, 16. März bis 30. März 2027); Einwendungen nur schriftlich bis zur nächsten Sitzung. -/
example : protokollRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    protokollRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    einwendungZulaessig true ⟨2027, 3, 16⟩ ⟨2027, 5, 4⟩ ⟨2027, 5, 4⟩ = some true ∧
    einwendungZulaessig false ⟨2027, 3, 16⟩ ⟨2027, 5, 4⟩ ⟨2027, 5, 4⟩ = some false ∧
    einwendungZulaessig true ⟨2027, 3, 16⟩ ⟨2027, 3, 16⟩ ⟨2027, 5, 4⟩ = some true ∧
    einwendungZulaessig true ⟨2027, 3, 16⟩ ⟨2027, 3, 15⟩ ⟨2027, 5, 4⟩ = none ∧
    einwendungZulaessig true ⟨2027, 3, 16⟩ ⟨2027, 3, 16⟩ ⟨2027, 3, 15⟩ = none ∧
    einwendungZulaessig true ⟨2027, 3, 16⟩ ⟨2027, 3, 16⟩ ⟨2027, 3, 16⟩ = some true ∧
    einwendungZulaessig true ⟨2026, 1, 26⟩ ⟨2026, 1, 26⟩ ⟨2026, 3, 1⟩ = none ∧
    protokollRechtzeitig ⟨2026, 1, 26⟩ ⟨2026, 2, 1⟩ = none := by decide +kernel

/-- Grenztage: der siebte Tag vor der Sitzung; drei Jahre enden am Samstag, dem 16. März 2030. -/
example : aufzunehmen true 7 19 ⟨2027, 3, 9⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    aufhebungZulaessig ⟨2027, 3, 16⟩ ⟨2030, 3, 16⟩ false false = some .ja ∧
    aufhebungZulaessig ⟨2027, 3, 16⟩ ⟨2030, 3, 18⟩ false false = some .offen := by decide +kernel

end AustrianLawLean.NOeGO.Sitzung
