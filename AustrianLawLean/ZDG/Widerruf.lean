import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zivildienstpflicht wieder los: Widerruf und Aufhebung (§ 6 ZDG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Gesetzesnummer `10005603`: § 6 (`NOR40211696`, gilt seit 1. Jänner 2019).

Zitate:
* **§ 6 Abs 1:** „Der Zivildienstpflichtige kann die Zivildiensterklärung widerrufen. Hiezu muss er erklären, dass er die Erfüllung der
  Wehrpflicht nicht mehr aus den in § 1 Abs. 1 genannten Gründen verweigere. Die Widerrufserklärung ist schriftlich oder mündlich bei der
  Zivildienstserviceagentur oder beim Militärkommando einzubringen. Das Recht, die Widerrufserklärung abzugeben ruht ab dem 15. Tag nach
  Zustellung eines Zuweisungsbescheides zum Zivildienst bis zu dessen vorzeitiger Beendigung und ist nach vollständiger Ableistung des
  ordentlichen Zivildienstes ausgeschlossen.“
* **§ 6 Abs 2 Satz 1:** „Mit Einbringung einer Widerrufserklärung gemäß Abs. 1 erlischt die Zivildienstpflicht.“
* **§ 6 Abs 3:** „Die Zivildienstserviceagentur hat die Zivildienstpflicht aufzuheben, wenn ein Zivildienstpflichtiger 1. wegen einer in
  § 5a Abs. 1 Z 1 genannten strafbaren Handlung rechtskräftig verurteilt worden ist, oder 2. einem Wachkörper des Bundes oder einer
  Gemeinde angehört, oder 3. dem Verbot, verbotene Waffen, Kriegsmaterial und genehmigungspflichtigen Schusswaffen zu erwerben oder zu
  besitzen oder Schusswaffen zu führen, zuwidergehandelt hat. Gemäß Z 3 ist die Zivildienstpflicht nicht aufzuheben, wenn der Erwerb oder
  Besitz einer verbotenen Waffe, von Kriegsmaterial oder einer genehmigungspflichtigen Schusswaffe den §§ 42 Abs. 2 und 4 sowie 43 Abs. 1
  des Waffengesetzes 1996 entsprochen hat.“
* **§ 6 Abs 5:** „Zeiten des abgeleisteten ordentlichen Zivildienstes sind in den Grundwehrdienst einzurechnen. Vom Wehrpflichtigen gemäß
  Abs. 4 ist jedoch mindestens ein Grundwehrdienst in der Dauer von vier Monaten zu leisten.“
* **§ 6 Abs 6** (Verfassungsbestimmung): „Das Recht, eine Zivildiensterklärung abzugeben, ruht für die Dauer eines Jahres nach Einbringung
  einer Widerrufserklärung (Abs. 2) oder nach Aufhebung der Zivildienstpflicht (Abs. 3).“

Frühere Fassungen: Bis 31. Dezember 2018 (`NOR40202747`) verlangte Abs 3 Z 1 eine Verurteilung zu einer Freiheitsstrafe von mehr als sechs
Monaten; bis zur Novelle 2005 (`NOR12067040`) war der Widerruf schon zwei Wochen nach der Zustellung eines Zuweisungsbescheides
ausgeschlossen. Die Funktionen geben für einen Stichtag vor dem 1. Jänner 2019 `none`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "ZDG §6" --gericht Vwgh --text` (9 Treffer).
* **VwGH 26. 1. 2010, 2009/11/0196** (Rechtssatz, `ECLI:AT:VWGH:2010:2009110196.X01`): »Auch die nunmehrige Formulierung bedeutet nur, dass
  ab dem 15. Tag nach der Zustellung des Zuweisungsbescheides bis zu einer vorzeitigen Beendigung des Zivildienstes eine
  Widerrufserklärung nicht wirksam abgegeben und ein Erlöschen der Zivildienstpflicht nicht bewirkt werden kann.« (zur Fassung nach der
  Novelle 2005).
* **VwGH 20. 3. 2001, 99/11/0219** (Rechtssatz, `ECLI:AT:VWGH:2001:1999110219.X01`): »Von sich aus kann der Zivildienstpflichtige nur die
  Zivildiensterklärung widerrufen«; die Aufhebung nach Abs 3 erfolgt von Amts wegen (zur damaligen Zuständigkeit des Zivildienstrates).

## Geltungsbeginn

Modelliert ist § 6 in der seit 1. Jänner 2019 geltenden Fassung (BGBl. I Nr. 107/2018; § 76c Abs 37 ZDG, gelesen in `NOR40270926`); Abs 1
und Abs 3 Z 3 stammen aus der Novelle BGBl. I Nr. 106/2005 (§ 76c Abs 21). Für frühere Stichtage geben `widerrufMoeglich`,
`aufhebungGeboten` und `neueErklaerungRuht` `none`. Die übrigen Funktionen sind Bausteine dieser Fassung ohne eigenen Stichtag.

## Befunde

* **Vierzehn Tage zum Umdenken** (`widerruf_bis_vierzehnten_tag`, `widerruf_spaet_nein`): Nach Zustellung eines Zuweisungsbescheides ist
  der Widerruf bis zum vierzehnten Tag möglich; fällt dieser auf ein Wochenende oder einen Feiertag, sind die Tage bis zum nächsten
  Werktag offen (Lesart zu § 33 Abs 2 AVG), danach ist er ausgeschlossen, bis die Zuweisung vorzeitig endet.
* **Die Ausnahme des Abs 3 deckt das Führen nicht** (`fuehren_hebt_auf`): Wer entgegen dem Verbot des § 5 Abs 5 eine Schusswaffe führt,
  dem hilft die Ausnahme nicht; sie nennt nur Erwerb und Besitz. Kein Verstoß liegt vor, wo § 5 Abs 5 nichts verbietet: nach 15 Jahren ab
  Eintritt der Zivildienstpflicht und im Rahmen eines Ausnahmebescheids (Jagd, Schützen, Sportschützen).
* **Nie weniger als vier Monate** (`grundwehrdienst_mindestens_vier`): Auch wer den Zivildienst schon ganz geleistet hat und dessen
  Pflicht danach aufgehoben wird, muss nach dem Wortlaut mindestens vier Monate Grundwehrdienst leisten.

## Annahmen und Lesarten

* Das Ruhen beginnt am fünfzehnten Tag nach der Zustellung (Tag der Zustellung nicht mitgezählt). Am Tag der vorzeitigen Beendigung selbst
  ist offen, ob die Erklärung schon wieder abgegeben werden kann.
* Der Stichtag des Widerrufs ist der Tag, an dem die Erklärung einlangt oder mündlich abgegeben wird. Ob bei Postaufgabe der Aufgabetag
  genügt (§ 33 Abs 3 AVG), sagt § 6 nicht: `widerrufPostalisch` gibt `offen`, wenn die Aufgabe noch rechtzeitig war und das Einlangen nicht.
* „für die Dauer eines Jahres nach“: Das Recht ruht vom Einbringungstag bis einschließlich des gleich bezeichneten Tages im Folgejahr
  (Lesart, § 32 Abs 2 AVG sinngemäß).
* „mindestens ein Grundwehrdienst in der Dauer von vier Monaten zu leisten“: vier Monate sind noch zu leisten, unabhängig von der schon
  geleisteten Zeit. Die Dauer des Grundwehrdienstes ist Eingabe.

## Nicht modelliert

* Ob überhaupt ein Verstoß gegen § 5 Abs 5 vorliegt (15 Jahre, Ausnahmebescheid, Feststellung nach dem 30. September 2005): Eingabe.
* Spätere Änderungen der Zuweisung und die neue Zuweisung nach einer Unterbrechung (§ 19 Abs 3): Die Eingabe `zustellung` ist die erste
  Zustellung des laufenden Dienstes.
* Teile eines Monats beim Anrechnen des Zivildienstes (`grundwehrdienstRest` rechnet ganze Monate).
* @nicht-modelliert 10005603/p6/abs4: Unterliegen der Wehrpflicht und Verständigung des Militärkommandos, ohne Zahl oder Frist.
* @nicht-modelliert 10005603/p6/abs2/satz2: Feststellungsbescheid der Zivildienstserviceagentur über das Erlöschen (er stellt nur fest), Verfahren.
* Die Verständigung des Militärkommandos (Abs 4).
* Ob die Zivildienstserviceagentur eine bei einer anderen Stelle eingebrachte Erklärung weiterleiten muss (§ 6 AVG): eine andere Stelle
  ergibt `offen`.
* Die Altersgrenzen der Wehrpflicht; das Erlöschen nach § 6b steht in `AustrianLawLean.ZDG.Erloeschen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 ZDG (Widerruf und Aufhebung der Zivildienstpflicht) | `widerruf_bis_vierzehnten_tag`, `fuehren_hebt_auf`, `grundwehrdienst_mindestens_vier`

namespace AustrianLawLean.ZDG.Widerruf

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)

/-- Die Fassung von § 6 (`NOR40211696`) gilt seit 1. Jänner 2019. -/
def abNovelle2019 : Datum := ⟨2019, 1, 1⟩

/-! ## Wann kann man widerrufen? (Abs 1 letzter Satz) -/

/-- Was § 6 Abs 1 letzter Satz über die Lage wissen muss. -/
structure Lage where
  /-- Tag der Zustellung des ersten Zuweisungsbescheides des laufenden oder vorzeitig beendeten Dienstes: Das Recht ruht ab dem 15. Tag
      nach der Zustellung ‚eines‘ Zuweisungsbescheides bis zur vorzeitigen Beendigung, eine spätere Zuweisung im laufenden Dienst beginnt
      keine neue Frist; `none`: keiner zugestellt. -/
  zustellung : Option Datum
  /-- Tag der vorzeitigen Beendigung des Zivildienstes aufgrund dieser Zuweisung (nicht vor der Zustellung); `none`: nicht vorzeitig
      beendet. -/
  beendet : Option Datum
  /-- Der ordentliche Zivildienst wurde vollständig geleistet. -/
  vollstaendigGeleistet : Bool

/-- § 6 Abs 1 letzter Satz: Kann am Tag `stichtag` (Tag des Einlangens oder der mündlichen Erklärung) wirksam widerrufen werden? `none` vor
    2019 und bei einer Beendigung vor der Zustellung (unmögliche Eingabe).
    @key 10005603/p6/abs1/satz4

    @key 10005603/p6/abs1/satz1 -/
def widerrufMoeglich (l : Lage) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2019 then none
  else if l.vollstaendigGeleistet then some .nein
  else match l.zustellung with
    | none => some .ja
    | some z =>
      match l.beendet with
      | some e =>
        if Datum.lt e z then none
        else if Datum.lt e stichtag then some .ja
        else if e = stichtag then some ((rechtzeitigMitOderOhneVerschiebung (z.plusTage 14) stichtag).oder .offen)
        else some (rechtzeitigMitOderOhneVerschiebung (z.plusTage 14) stichtag)
      | none => some (rechtzeitigMitOderOhneVerschiebung (z.plusTage 14) stichtag)

/-- Befund: Nach vollständiger Ableistung ist der Widerruf ausgeschlossen, gleich wann. -/
theorem nach_ableistung_nein (l : Lage) (t : Datum) (h : l.vollstaendigGeleistet = true) (ht : Datum.lt t abNovelle2019 = false) :
    widerrufMoeglich l t = some .nein := by
  simp [widerrufMoeglich, h, ht]

example : widerrufMoeglich ⟨none, none, true⟩ ⟨2027, 1, 10⟩ = some .nein :=
  nach_ableistung_nein _ _ rfl (by decide)

/-- Befund: Ohne Zuweisungsbescheid ist der Widerruf jederzeit möglich. -/
theorem ohne_zuweisung_ja (l : Lage) (t : Datum) (hz : l.zustellung = none) (hv : l.vollstaendigGeleistet = false)
    (ht : Datum.lt t abNovelle2019 = false) : widerrufMoeglich l t = some .ja := by
  simp [widerrufMoeglich, hz, hv, ht]

example : widerrufMoeglich ⟨none, none, false⟩ ⟨2027, 1, 10⟩ = some .ja :=
  ohne_zuweisung_ja _ _ rfl rfl (by decide)

/-- Befund: Bis zum vierzehnten Tag nach der Zustellung (rechnerisch) ist der Widerruf möglich. -/
theorem widerruf_bis_vierzehnten_tag (z t : Datum) (h : t.toTag ≤ (z.plusTage 14).toTag) (ht : Datum.lt t abNovelle2019 = false) :
    widerrufMoeglich ⟨some z, none, false⟩ t = some .ja := by
  simp only [widerrufMoeglich, ht, Bool.false_eq_true, ite_false]
  unfold rechtzeitigMitOderOhneVerschiebung Ende.aus
  split
  · simp [Ende.rechtzeitig, Wertung.ofBool, h]
  · simp [Ende.rechtzeitig, h]

/-- Befund: Nach dem verschobenen vierzehnten Tag ist der Widerruf bei laufender Zuweisung ausgeschlossen. -/
theorem widerruf_spaet_nein (z t : Datum) (h1 : (z.plusTage 14).toTag ≤ (fristendeAvg33 (z.plusTage 14)).toTag)
    (h : (fristendeAvg33 (z.plusTage 14)).toTag < t.toTag) (ht : Datum.lt t abNovelle2019 = false) :
    widerrufMoeglich ⟨some z, none, false⟩ t = some .nein := by
  have h0 : ¬ t.toTag ≤ (z.plusTage 14).toTag := by omega
  have h2 : ¬ t.toTag ≤ (fristendeAvg33 (z.plusTage 14)).toTag := by omega
  simp only [widerrufMoeglich, ht, Bool.false_eq_true, ite_false]
  unfold rechtzeitigMitOderOhneVerschiebung Ende.aus
  split
  · simp [Ende.rechtzeitig, Wertung.ofBool, h0]
  · simp [Ende.rechtzeitig, h0, h]

example : widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein :=
  widerruf_spaet_nein _ _ (by decide +kernel) (by decide +kernel) (by decide)

/-- Beispiel: Wird schon innerhalb der vierzehn Tage vorzeitig beendet, ist der Widerruf am Tag der Beendigung möglich. -/
example : widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 3, 5⟩, false⟩ ⟨2027, 3, 5⟩ = some .ja := by
  decide +kernel

/-- Beispiel: Zustellung am Montag, 1. März 2027: Der 15. März ist der vierzehnte Tag, am 16. März ist es zu spät. -/
example :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

/-- Beispiel zur Lesart: Zustellung am Samstag, 27. Februar 2027: Der vierzehnte Tag ist Samstag, der 13. März; Sonntag und Montag sind offen,
    Dienstag ist es zu spät. -/
example :
    widerrufMoeglich ⟨some ⟨2027, 2, 27⟩, none, false⟩ ⟨2027, 3, 13⟩ = some .ja ∧
    widerrufMoeglich ⟨some ⟨2027, 2, 27⟩, none, false⟩ ⟨2027, 3, 15⟩ = some .offen ∧
    widerrufMoeglich ⟨some ⟨2027, 2, 27⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

/-- Befund: Wird die Zuweisung vorzeitig beendet, lebt das Recht wieder auf. -/
theorem nach_beendigung_wieder (z e t : Datum) (hz : Datum.lt e z = false) (h : Datum.lt e t = true) (ht : Datum.lt t abNovelle2019 = false) :
    widerrufMoeglich ⟨some z, some e, false⟩ t = some .ja := by
  simp [widerrufMoeglich, hz, h, ht]

example : widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2027, 7, 1⟩ = some .ja :=
  nach_beendigung_wieder _ _ _ (by decide) (by decide) (by decide)

/-- Beispiel: Eine Beendigung vor der Zustellung gibt es nicht; das Modell antwortet nicht. -/
example : widerrufMoeglich ⟨some ⟨2027, 3, 10⟩, some ⟨2027, 3, 1⟩, false⟩ ⟨2027, 4, 1⟩ = none ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 3, 1⟩, false⟩ ⟨2027, 4, 1⟩ = some .ja := by
  decide +kernel

/-- Vorzeitiges Ende am Tag des Widerrufs, Zustellung am 1. März 2027: am 15. März (14. Tag) ja, am 16. März offen. -/
example : widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 3, 15⟩, false⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 3, 16⟩, false⟩ ⟨2027, 3, 16⟩ = some .offen := by decide +kernel

/-- § 6 Abs 1 letzter Satz bei Übermittlung mit der Post: Am Tag des Einlangens rechtzeitig: `ja`. Nur am Aufgabetag noch möglich: `offen`
    (ob § 33 Abs 3 AVG gilt, sagt § 6 nicht). `none`, wenn das Einlangen vor der Aufgabe liegt oder `widerrufMoeglich` nicht antwortet. -/
def widerrufPostalisch (l : Lage) (aufgabe einlangen : Datum) : Option Wertung :=
  if Datum.lt einlangen aufgabe then none
  else match widerrufMoeglich l einlangen, widerrufMoeglich l aufgabe with
    | some .ja, _ => some .ja
    | some e, some a => some (if a = .nein then e else .offen)
    | _, _ => none

/-- Beispiel: Zustellung am 1. März 2027: am 15. März zur Post, am 17. März eingelangt: offen. Am 16. März aufgegeben: nicht mehr. Am
    15. März eingelangt: ja. -/
theorem widerruf_postlauf_offen :
    widerrufPostalisch ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 17⟩ = some .offen ∧
    widerrufPostalisch ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    widerrufPostalisch ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    widerrufPostalisch ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    widerrufPostalisch ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 17⟩ ⟨2027, 3, 15⟩ = none := by
  decide +kernel

/-- Beispiel: Vor der Beendigung bleibt es beim Ruhen, am Tag der Beendigung selbst ist es offen. -/
example :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2027, 6, 29⟩ = some .nein ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2027, 6, 30⟩ = some .offen ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2018, 12, 31⟩ = none := by
  decide +kernel

/-- Befund: Vor 2019 gibt das Modell keine Antwort. -/
theorem vor_2019_none (l : Lage) (t : Datum) (h : Datum.lt t abNovelle2019 = true) : widerrufMoeglich l t = none := by
  simp [widerrufMoeglich, h]

example : widerrufMoeglich ⟨none, none, false⟩ ⟨2010, 1, 1⟩ = none := vor_2019_none _ _ (by decide)

/-! ## Die Erklärung selbst (Abs 1 und 2) -/

/-- Wo die Erklärung eingebracht wird. -/
inductive Stelle where
  | zivildienstserviceagentur
  | militaerkommando
  | andere
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2: Erlischt die Zivildienstpflicht mit dieser Erklärung? `moeglich` ist das Ergebnis von `widerrufMoeglich`;
    `erklaertNichtMehr`: Sie erklärt, die Wehrpflicht nicht mehr aus den Gründen des § 1 Abs 1 zu verweigern; `schriftlichOderMuendlich`:
    die Form (etwa nicht bloß schlüssiges Verhalten).
    @key 10005603/p6/abs1/satz2
    @key 10005603/p6/abs1/satz3
    @key 10005603/p6/abs2/satz1 -/
def widerrufWirkt (moeglich : Wertung) (erklaertNichtMehr schriftlichOderMuendlich : Bool) (stelle : Stelle) : Wertung :=
  if !erklaertNichtMehr || !schriftlichOderMuendlich then .nein
  else match stelle with
    | .andere => moeglich.und .offen
    | _ => moeglich

/-- Befund: Ohne die Erklärung, nicht mehr zu verweigern, erlischt nichts. -/
theorem ohne_erklaerung_nein (m : Wertung) (f : Bool) (s : Stelle) : widerrufWirkt m false f s = .nein := by
  simp [widerrufWirkt]

example : widerrufWirkt .ja false true .militaerkommando = .nein := ohne_erklaerung_nein _ _ _

example : widerrufWirkt .ja true true .zivildienstserviceagentur = .ja ∧ widerrufWirkt .ja true true .militaerkommando = .ja ∧
    widerrufWirkt .ja true true .andere = .offen ∧ widerrufWirkt .nein true true .andere = .nein ∧
    widerrufWirkt .ja true false .militaerkommando = .nein := by decide

/-! ## Aufhebung von Amts wegen (Abs 3) -/

/-- Ein Verstoß gegen das Waffenverbot des § 5 Abs 5. Handlungen, die das Verbot nicht erfasst (Ablauf der 15 Jahre, Ausnahmebescheid),
    sind `keiner`. -/
inductive Waffenverstoss where
  | keiner
  /-- Erwerb oder Besitz entgegen dem Verbot; `gesetzeskonform`: nach §§ 42 Abs 2 und 4 oder 43 Abs 1 WaffG 1996 rechtmäßig. -/
  | erwerbOderBesitz (gesetzeskonform : Bool)
  /-- Führen einer Schusswaffe entgegen dem Verbot. -/
  | fuehren
  deriving DecidableEq, Repr

/-- Was § 6 Abs 3 nennt. -/
structure Aufhebungslage where
  /-- Z 1: rechtskräftige Verurteilung wegen einer Tat nach § 5a Abs 1 Z 1. -/
  verurteilt : Bool
  /-- Z 2: gehört einem Wachkörper des Bundes oder einer Gemeinde an. -/
  wachkoerper : Bool
  /-- Z 3. -/
  waffen : Waffenverstoss

/-- § 6 Abs 3 Z 3 samt Ausnahme. -/
def verstossZaehlt : Waffenverstoss → Bool
  | .keiner => false
  | .erwerbOderBesitz konform => !konform
  | .fuehren => true

/-- § 6 Abs 3: Ist die Zivildienstpflicht am Tag `stichtag` aufzuheben? `none` vor 2019 (damals engere Z 1).
    @key 10005603/p6/abs3/z1
    @key 10005603/p6/abs3/z2
    @key 10005603/p6/abs3/z3
    @key 10005603/p6/abs3/s1

    @key 10005603/p6/abs3/satz1 -/
def aufhebungGeboten (l : Aufhebungslage) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag abNovelle2019 then none
  else some (l.verurteilt || l.wachkoerper || verstossZaehlt l.waffen)

/-- Befund: Wer entgegen dem Verbot eine Schusswaffe führt, dessen Zivildienstpflicht ist aufzuheben; die Ausnahme hilft ihm nicht. -/
theorem fuehren_hebt_auf (v w : Bool) (t : Datum) (ht : Datum.lt t abNovelle2019 = false) :
    aufhebungGeboten ⟨v, w, .fuehren⟩ t = some true := by
  simp [aufhebungGeboten, ht, verstossZaehlt]

example : aufhebungGeboten ⟨false, false, .fuehren⟩ ⟨2027, 1, 1⟩ = some true := fuehren_hebt_auf _ _ _ (by decide)

/-- Befund: Allein der rechtmäßige Erwerb oder Besitz (etwa als Fund oder Erbschaft) hebt nichts auf. -/
theorem konformer_besitz_hebt_nicht_auf (t : Datum) (ht : Datum.lt t abNovelle2019 = false) :
    aufhebungGeboten ⟨false, false, .erwerbOderBesitz true⟩ t = some false := by
  simp [aufhebungGeboten, ht, verstossZaehlt]

example : aufhebungGeboten ⟨false, false, .erwerbOderBesitz true⟩ ⟨2027, 1, 1⟩ = some false :=
  konformer_besitz_hebt_nicht_auf _ (by decide)

example :
    aufhebungGeboten ⟨true, false, .keiner⟩ ⟨2027, 1, 1⟩ = some true ∧
    aufhebungGeboten ⟨false, true, .keiner⟩ ⟨2027, 1, 1⟩ = some true ∧
    aufhebungGeboten ⟨false, false, .erwerbOderBesitz false⟩ ⟨2027, 1, 1⟩ = some true ∧
    aufhebungGeboten ⟨false, false, .keiner⟩ ⟨2027, 1, 1⟩ = some false ∧
    aufhebungGeboten ⟨true, false, .keiner⟩ ⟨2018, 12, 31⟩ = none := by decide

/-! ## Danach: Grundwehrdienst und ruhendes Recht (Abs 5 und 6) -/

/-- § 6 Abs 5: Wie viele Monate Grundwehrdienst sind nach Widerruf oder Aufhebung noch zu leisten? `grundwehrdienst`: Dauer in Monaten;
    `geleistet`: abgeleisteter ordentlicher Zivildienst in Monaten.
    @key 10005603/p6/abs5/satz1
    @key 10005603/p6/abs5/satz2 -/
def grundwehrdienstRest (grundwehrdienst geleistet : Nat) : Nat := max 4 (grundwehrdienst - geleistet)

/-- Befund: Immer mindestens vier Monate. -/
theorem grundwehrdienst_mindestens_vier (g z : Nat) : 4 ≤ grundwehrdienstRest g z := by
  unfold grundwehrdienstRest
  exact Nat.le_max_left _ _

example : 4 ≤ grundwehrdienstRest 6 9 := grundwehrdienst_mindestens_vier 6 9

/-- Befund: Mehr geleisteter Zivildienst erhöht den Rest nie. -/
theorem grundwehrdienst_mono (g z₁ z₂ : Nat) (h : z₁ ≤ z₂) : grundwehrdienstRest g z₂ ≤ grundwehrdienstRest g z₁ := by
  unfold grundwehrdienstRest
  omega

example : grundwehrdienstRest 6 3 ≤ grundwehrdienstRest 6 1 := grundwehrdienst_mono 6 1 3 (by decide)

/-- Beispiele bei sechs Monaten Grundwehrdienst: ohne Zivildienst sechs Monate, nach einem Monat fünf, nach zwei, drei und neun vier. -/
example : grundwehrdienstRest 6 0 = 6 ∧ grundwehrdienstRest 6 1 = 5 ∧ grundwehrdienstRest 6 2 = 4 ∧ grundwehrdienstRest 6 3 = 4 ∧
    grundwehrdienstRest 6 9 = 4 := by decide

/-- § 6 Abs 6: Ruht am Tag `stichtag` das Recht, wieder eine Zivildiensterklärung abzugeben? `ab`: Tag der Einbringung der Widerrufserklärung oder
    der Aufhebung. `none` vor 2019.
    @key 10005603/p6/abs6 -/
def neueErklaerungRuht (ab stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag abNovelle2019 then none
  else some (Datum.le ab stichtag && Datum.le stichtag (ab.plusJahre 1))

/-- Beispiele: Widerruf am 10. Februar 2027: Das Recht ruht bis einschließlich 10. Februar 2028, am 11. Februar nicht mehr; vor dem
    Widerruf ruht es nach Abs 6 nicht. -/
example :
    neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 10⟩ = some true ∧ neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 11⟩ = some false ∧
    neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ = some false ∧ neueErklaerungRuht ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = some true ∧
    neueErklaerungRuht ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = some false ∧ neueErklaerungRuht ⟨2017, 1, 1⟩ ⟨2017, 6, 1⟩ = none := by
  decide

/-! ## Grenztage der Fassung und der Fristen -/

/-- Beispiel: Die geltende Fassung beginnt am 1. Jänner 2019. -/
example :
    widerrufMoeglich ⟨none, none, false⟩ ⟨2018, 12, 31⟩ = none ∧ widerrufMoeglich ⟨none, none, false⟩ ⟨2019, 1, 1⟩ = some .ja ∧
    neueErklaerungRuht ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ = some true ∧ neueErklaerungRuht ⟨2018, 1, 1⟩ ⟨2018, 12, 31⟩ = none := by
  decide +kernel

/-- Beispiel: Auch bei einer später beendeten Zuweisung endet die Möglichkeit mit dem vierzehnten Tag nach der Zustellung. -/
example :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 6, 30⟩, false⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.ZDG.Widerruf
