import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländische Heizungs- und Klimaanlagenverordnung 2019: Überprüfung von Klimaanlagen und Wärmepumpen, Inspektion von Heizungs- und Klimaanlagen

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20001228). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 39 Abs 1** (`LBG40024018`, in Kraft seit dem 13. Oktober 2021): „Klimaanlagen und Wärmepumpen mit einer Nennleistung ab 12 kW sind von der Betreiberin oder vom Betreiber spätestens vier Wochen nach Inbetriebnahme einer erstmaligen Überprüfung und danach alle drei Jahre einer wiederkehrenden Überprüfung […] zu unterziehen.“
* **§ 39 Abs 1 in der früheren Fassung** (`LBG40021257`, 12. September 2019 bis 12. Oktober 2021): „Klimaanlagen mit einer Nennleistung von mehr als 12 kW“; Wärmepumpen werden dort nicht genannt.
* **§ 42a Abs 1** (`LBG40024059`, in Kraft seit dem 13. Oktober 2021; eine frühere Fassung gibt es nicht): „Heizungsanlagen und Klimaanlagen mit einer Nennleistung von mehr als 70 kW sind von der Betreiberin oder vom Betreiber regelmäßig alle zwölf Jahre einer Inspektion […] zu unterziehen.“

* **§ 36a Abs 1 Bgld. HKG** (`LBG40029805`, LGBl. Nr. 79/2026, seit 25. November 2026, gekürzt): „… mit einer Nennleistung von mehr als 70 kW sind von der Betreiberin oder dem Betreiber alle fünf Jahre, gerechnet vom Baujahr an, einer Inspektion nach dem Stand der Technik zu unterziehen. Anlagen mit einer Nennleistung von mehr als 290 kW sind davon abweichend alle drei Jahre einer Inspektion zu unterziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung ab dem Stichtag 13. Oktober 2021, dem Fassungsdatum laut RIS für `LBG40024018` und `LBG40024059`; die Änderungsverordnung selbst ist nicht nachgelesen. Vor dem Stichtag liefert `klimaWaermepumpePruefung` mit `vorStichtag = true` `offen` über 12 000 W und nichts anderes. § 42a gilt seit dem Stichtag; eine frühere Fassung gibt es nicht.

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur "Burgenländische Heizungs- und Klimaanlagenverordnung" --gericht Lvwg --text` (0 Treffer) und `ris.py judikatur --suchworte "Burgenland Heizungsanlage Klimaanlage Überprüfung" --gericht Vwgh --entscheidungstexte --text` (0 Treffer); bei den Landesverwaltungsgerichten zusätzlich mit den Suchworten ‚Heizungsanlage Überprüfung Burgenland Klimaanlage‘ in den Entscheidungstexten (0 Treffer). Zu § 39 Abs 1 und § 42a Abs 1 ist keine Entscheidung verzeichnet. Der Justizbereich ist nicht abgefragt. Dieses Modul trifft keine Rechtsprechungsaussage.

## Fristen (§ 39 Abs 1)

Die Verordnung sagt nicht, ob ein Ende an einem freien Tag rückt: bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen
`offen`. Am Monatsletzten sind beim Zeitfenster beide Zählweisen offen.

## Befunde

* **Die Fassung hat sich am 13. Oktober 2021 geändert.** Bis dahin erfasste § 39 Abs 1 nur Klimaanlagen „mit einer Nennleistung von mehr als 12 kW“, Wärmepumpen nicht; seither gelten Klimaanlagen und Wärmepumpen „ab 12 kW“. Für Sachverhalte vor dem Stichtag liefert die Funktion deshalb `offen` über 12 000 W (`klimaWaermepumpePruefung`, Parameter `vorStichtag`; Satz `fassungsgrenze_offen`); bis 12 000 W bleibt es nicht geregelt. Die Übergangsbestimmungen am Ende der Verordnung enthalten keine Regel zu dieser Schwelle.
* **Verordnung und Gesetz nennen über 70 kW verschiedene Fristen.** § 42a Abs 1 der Verordnung sagt zwölf Jahre und verweist auf den 6a. Abschnitt des Bgld. HKG; dessen § 36a sagt fünf Jahre ab Baujahr, über 290 kW drei Jahre, und § 36b enthält Ausnahmen, die hier nicht gelesen sind. Welche Frist gilt, sagt die Verordnung nicht: `inspektionPflicht` gibt über 70 kW `offen` aus, `inspektionVerordnung` und `inspektionGesetz` zeigen beide Wortlaute (`verordnung_gegen_gesetz`).
* **Zwei Pflichten für dieselbe Anlage.** Eine Klimaanlage über 70 kW unterliegt der dreijährigen Überprüfung nach § 39 Abs 1 und der Inspektion nach § 42a Abs 1 zugleich (`ueber_70kw_beides`). Die Verordnung sagt nicht, dass eine Pflicht die andere ersetzt.
* **‚Ab 12 kW‘ und ‚mehr als 70 kW‘ sind verschiedene Grenzen.** Die Grenze der Überprüfung liegt bei 12 000 W (eingeschlossen), die der Inspektion bei 70 000 W (ausgeschlossen); beide Grenzen sind je mit einem Satz am letzten und am ersten Wert abgesichert.

## Nicht modelliert

* Die Höchstentgelte der Anlage 10. LGBl. Nr. 102/2026 (ausgegeben am 28. Dezember 2026) ersetzt sie ab 1. Jänner 2027 (§ 74 Abs 11); an
  den modellierten Fristen ändert die Verordnung nichts.
* § 39 Abs 1: welcher der späteste Zeitpunkt einer wiederkehrenden Überprüfung ist (Eingabe).
* § 39 Abs 2 bis 5 (Anlagendatenblatt, Prüfbericht, Datenbank, Meldung an die Kontrollstelle) und § 42a Abs 2 bis 4 (Inspektionsbericht, Anlage 2.6, vier Wochen für die Datenbank).
* § 32 Abs 1 (Prüfbericht binnen 14 Tagen) betrifft Feuerungsanlagen, nicht dieses Modul.
* Das Ergebnis der Überprüfung, Prüfberechtigte nach § 37 des Gesetzes und die Frage, ob eine Anlage „zugänglich“ oder eine Wärmepumpe „Klimaanlage“ im Sinn des Gesetzes ist; die Nennleistung ist hier als Zahl in Watt eingegeben.
* Inspektion und Überprüfung nach dem Gesetz (Bgld. HKG) selbst, außer den Fristen des § 36a Abs 1: insbesondere die Ausnahmen des § 36b.
* § 14 Abs 8 (brandschutztechnische Sicherheitseinrichtungen mindestens einmal jährlich prüfen lassen) und § 21 Abs 3 (Prüfungen bei erdverlegten Lagerbehältern alle sechs Jahre).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 39 Abs 1, 42a Abs 1 Bgld. HKV 2019 | `zwoelf_kw_grenze`, `fassungsgrenze_offen`, `verordnung_gegen_gesetz`

namespace AustrianLawLean.BgldHKV.Ueberpruefung

/-- Ergebnis einer Pflicht nach einer Bestimmung dieser Verordnung: ein Intervall in Jahren, „nicht geregelt“ (die Bestimmung verlangt für diesen Fall nichts) oder „offen“ (eine Lesart oder ein Stichtag ist ungeklärt). -/
inductive Intervall where
  | jahre (n : Nat)
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 1 (Fassung ab dem Stichtag 13. Oktober 2021): Klimaanlagen und Wärmepumpen ab 12 kW, das sind 12 000 W, alle drei Jahre wiederkehrend überprüfen.
Eingaben: `leistungW` ist die Nennleistung in Watt (ganze Zahl, damit 12 kW exakt getroffen werden); `vorStichtag` sagt, ob der Sachverhalt vor dem Stichtag 13. Oktober 2021 liegt. Davor galt nur „mehr als 12 kW“ für Klimaanlagen: bis 12 000 W nicht geregelt, darüber `offen`. Das ist eine Vergröberung: Die Anlagenart ist keine Eingabe (eine Klimaanlage über 12 kW war damals erfasst, eine Wärmepumpe nicht genannt). -/
def klimaWaermepumpePruefung (leistungW : Nat) (vorStichtag : Bool) : Intervall :=
  if vorStichtag then (if leistungW ≤ 12000 then .nichtGeregelt else .offen)
  else if leistungW < 12000 then .nichtGeregelt
  else .jahre 3

/-- § 42a Abs 1 der Verordnung allein: Heizungs- und Klimaanlagen mit mehr als 70 kW, das sind 70 000 W, alle zwölf Jahre einer Inspektion unterziehen. Die Fassung gilt seit dem 13. Oktober 2021. -/
def inspektionVerordnung (leistungW : Nat) : Intervall :=
  if 70000 < leistungW then .jahre 12 else .nichtGeregelt

/-- § 36a Abs 1 und 2 Bgld. HKG (seit 25. November 2026), ohne die nicht gelesenen Ausnahmen des § 36b: über 70 kW alle fünf, über 290 kW alle drei Jahre. -/
def inspektionGesetz (leistungW : Nat) : Intervall :=
  if 290000 < leistungW then .jahre 3
  else if 70000 < leistungW then .jahre 5
  else .nichtGeregelt

/-- Die Antwort des Modells zu § 42a: über 70 kW `offen`, weil Verordnung (zwölf Jahre) und Gesetz (fünf bzw. drei Jahre, mit Ausnahmen) verschiedene Fristen nennen. -/
def inspektionPflicht (leistungW : Nat) : Intervall :=
  if 70000 < leistungW then .offen else .nichtGeregelt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 39 Abs 1 Satz 1: erstmalige Überprüfung spätestens vier Wochen nach Inbetriebnahme. `none`, wenn die Anlage unter 12 kW hat.
Für Inbetriebnahmen vor dem 13. Oktober 2021 oder eine Prüfung vor der Inbetriebnahme `offen`. -/
def erstpruefungRechtzeitig (leistungW : Nat) (inbetriebnahme pruefung : Datum) : Option Wertung :=
  if leistungW < 12000 then none
  else some (
    if Datum.lt inbetriebnahme ⟨2021, 10, 13⟩ || Datum.lt pruefung inbetriebnahme then .offen
    else rechtzeitigMitOderOhneVerschiebung (inbetriebnahme.plusTage 28) pruefung)

/-- Der Tag drei Monate vor `e` (am Monatsletzten der gleiche Tag oder der Monatsletzte: frühere bzw. spätere Zählweise). -/
def dreiMonateVor (e : Datum) : Datum × Datum :=
  let gm := e.jahr * 12 + (e.monat - 1) - 3
  let j := gm / 12
  let m := gm % 12 + 1
  let a : Datum := ⟨j, m, min e.tag (Datum.tageImMonat j m)⟩
  (a, if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨j, m, Datum.tageImMonat j m⟩ else a)

/-- Der Tag einen Monat nach `e`, in beiden Zählweisen. -/
def einMonatNach (e : Datum) : Datum × Datum :=
  let a := e.plusMonate 1
  (a, if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨a.jahr, a.monat, Datum.tageImMonat a.jahr a.monat⟩ else a)

/-- § 39 Abs 1 Satz 4: Liegt die wiederkehrende Überprüfung am `tag` im Zeitfenster von drei Monaten vor bis einem Monat nach dem
spätesten Zeitpunkt? Zwischen den Zählweisen am Rand `offen`, am Ende auch die Frage des freien Tages. -/
def wiederkehrendeImFenster (spaetester tag : Datum) : Wertung :=
  let (a1, a2) := dreiMonateVor spaetester
  let (b1, b2) := einMonatNach spaetester
  if Datum.lt tag a1 then .nein
  else if Datum.lt tag a2 then .offen
  else if Datum.le tag b1 then .ja
  else if rechtzeitigMitOderOhneVerschiebung b2 tag = .nein then .nein else .offen

/-- Inbetriebnahme am 1. März 2027: vier Wochen später ist Montag, der 29. März (Ostermontag): offen bis zum Dienstag danach. -/
theorem erstpruefung_grenze :
    erstpruefungRechtzeitig 12000 ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = some .ja ∧
    erstpruefungRechtzeitig 12000 ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = some .nein ∧
    erstpruefungRechtzeitig 11999 ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = none ∧
    erstpruefungRechtzeitig 12000 ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = some .offen := by
  decide +kernel

/-- Spätester Zeitpunkt 15. Juni 2027: vom 15. März bis 15. Juli. -/
example : wiederkehrendeImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ = .nein ∧ wiederkehrendeImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    wiederkehrendeImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧ wiederkehrendeImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧
    wiederkehrendeImFenster ⟨2027, 4, 30⟩ ⟨2027, 1, 30⟩ = .offen := by decide +kernel

/-- Grenze der Überprüfung nach § 39 Abs 1: genau 12 000 W (seit 13. Oktober 2021) ist erfasst, 11 999 W nicht. -/
theorem zwoelf_kw_grenze :
    klimaWaermepumpePruefung 12000 false = .jahre 3 ∧
    klimaWaermepumpePruefung 11999 false = .nichtGeregelt := by
  decide

/-- Stichtag 13. Oktober 2021: vor dem Stichtag ist über 12 000 W offen, bis 12 000 W nicht geregelt. -/
theorem fassungsgrenze_offen :
    klimaWaermepumpePruefung 11999 true = .nichtGeregelt ∧
    klimaWaermepumpePruefung 12000 true = .nichtGeregelt ∧
    klimaWaermepumpePruefung 12001 true = .offen := by
  decide

/-- Grenze der Inspektion nach § 42a Abs 1: genau 70 000 W ist nicht erfasst, 70 001 W ist offen. -/
theorem siebzig_kw_grenze :
    inspektionPflicht 70000 = .nichtGeregelt ∧
    inspektionPflicht 70001 = .offen := by
  decide

/-- Verordnung und Gesetz gehen über 70 kW auseinander; bei 290 000 W gelten nach dem Gesetz noch fünf, darüber drei Jahre. -/
theorem verordnung_gegen_gesetz :
    inspektionVerordnung 70001 = .jahre 12 ∧ inspektionGesetz 70001 = .jahre 5 ∧
    inspektionGesetz 290000 = .jahre 5 ∧ inspektionGesetz 290001 = .jahre 3 ∧
    inspektionGesetz 70000 = .nichtGeregelt := by
  decide

/-- Über 70 kW treffen die dreijährige Überprüfung nach § 39 Abs 1 und die Inspektion nach § 42a Abs 1 dieselbe Anlage. -/
theorem ueber_70kw_beides (w : Nat) (h : 70000 < w) :
    klimaWaermepumpePruefung w false = .jahre 3 ∧ inspektionPflicht w = .offen := by
  have h1 : ¬ (w < 12000) := by omega
  constructor
  · unfold klimaWaermepumpePruefung
    simp [h1]
  · unfold inspektionPflicht
    simp [h]

/-- Nicht-Leerheit: jeder Ausgang der Überprüfung kommt in einem Beispiel vor. -/
example : klimaWaermepumpePruefung 15000 false = .jahre 3 := by decide
example : klimaWaermepumpePruefung 5000 false = .nichtGeregelt := by decide
example : klimaWaermepumpePruefung 15000 true = .offen := by decide

/-- Nicht-Leerheit der Inspektion: unter und über der Grenze von 70 000 W. -/
example : inspektionPflicht 90000 = .offen := by decide
example : inspektionPflicht 50000 = .nichtGeregelt := by decide

/-- Ränder: Stichtag 13. Oktober 2021, Prüfung am Tag der Inbetriebnahme; Ende des Zeitfensters am Monatsletzten und an einem
    freien Tag `offen`. -/
theorem ueberpruefung_raender :
    erstpruefungRechtzeitig 12000 ⟨2021, 10, 12⟩ ⟨2021, 10, 20⟩ = some .offen ∧
    erstpruefungRechtzeitig 12000 ⟨2021, 10, 13⟩ ⟨2021, 10, 13⟩ = some .ja ∧
    wiederkehrendeImFenster ⟨2027, 4, 30⟩ ⟨2027, 5, 31⟩ = .offen ∧
    wiederkehrendeImFenster ⟨2027, 4, 29⟩ ⟨2027, 5, 31⟩ = .offen ∧
    wiederkehrendeImFenster ⟨2027, 5, 31⟩ ⟨2027, 7, 1⟩ = .nein ∧
    wiederkehrendeImFenster ⟨2027, 6, 30⟩ ⟨2027, 7, 31⟩ = .offen := by decide +kernel

end AustrianLawLean.BgldHKV.Ueberpruefung
