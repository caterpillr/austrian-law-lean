/-!
# Burgenländische Heizungs- und Klimaanlagenverordnung 2019: Überprüfung von Klimaanlagen und Wärmepumpen, Inspektion von Heizungs- und Klimaanlagen

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20001228). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 39 Abs 1** (`LBG40024018`, in Kraft seit dem 13. Oktober 2021): „Klimaanlagen und Wärmepumpen mit einer Nennleistung ab 12 kW sind von der Betreiberin oder vom Betreiber spätestens vier Wochen nach Inbetriebnahme einer erstmaligen Überprüfung und danach alle drei Jahre einer wiederkehrenden Überprüfung […] zu unterziehen.“
* **§ 39 Abs 1 in der früheren Fassung** (`LBG40021257`, 12. September 2019 bis 12. Oktober 2021): „Klimaanlagen mit einer Nennleistung von mehr als 12 kW“; Wärmepumpen werden dort nicht genannt.
* **§ 42a Abs 1** (`LBG40024059`, in Kraft seit dem 13. Oktober 2021; eine frühere Fassung gibt es nicht): „Heizungsanlagen und Klimaanlagen mit einer Nennleistung von mehr als 70 kW sind von der Betreiberin oder vom Betreiber regelmäßig alle zwölf Jahre einer Inspektion […] zu unterziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung ab dem Stichtag 13. Oktober 2021, dem Fassungsdatum laut RIS für `LBG40024018` und `LBG40024059`; die Änderungsverordnung selbst ist nicht nachgelesen. Vor dem Stichtag liefert `klimaWaermepumpePruefung` mit `vorStichtag = true` `offen` ab 12 000 W und nichts anderes. § 42a gilt seit dem Stichtag; eine frühere Fassung gibt es nicht.

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur "Burgenländische Heizungs- und Klimaanlagenverordnung" --gericht Lvwg --text` (0 Treffer) und `ris.py judikatur --suchworte "Burgenland Heizungsanlage Klimaanlage Überprüfung" --gericht Vwgh --entscheidungstexte --text` (0 Treffer); bei den Landesverwaltungsgerichten zusätzlich mit den Suchworten ‚Heizungsanlage Überprüfung Burgenland Klimaanlage‘ in den Entscheidungstexten (0 Treffer). Zu § 39 Abs 1 und § 42a Abs 1 ist keine Entscheidung verzeichnet. Der Justizbereich ist nicht abgefragt. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die Fassung hat sich am 13. Oktober 2021 geändert.** Bis dahin erfasste § 39 Abs 1 nur Klimaanlagen „mit einer Nennleistung von mehr als 12 kW“, Wärmepumpen nicht; seither gelten Klimaanlagen und Wärmepumpen „ab 12 kW“. Für Sachverhalte vor dem Stichtag liefert die Funktion deshalb `offen` ab 12 000 W (`klimaWaermepumpePruefung`, Parameter `vorStichtag`; Satz `fassungsgrenze_offen`); unter 12 000 W bleibt es nicht geregelt, weil beide Fassungen dort schweigen. Die Übergangsbestimmungen am Ende der Verordnung betreffen Prüfbefugnisse und Anlagendatenblätter, nicht diese Schwelle; eine Regel für Altanlagen habe ich dort nicht gefunden.
* **Spannung zum Gesetz.** Die Verordnung nennt für Anlagen über 70 kW zwölf Jahre und verweist auf den 6a. Abschnitt des Bgld. HKG. Dort (§ 36a, Gesetz 20001217) stehen für über 70 kW alle fünf Jahre ab Baujahr und für über 290 kW alle drei Jahre, mit Ausnahmen nach § 36b. Ob die Verordnung die kürzere Frist des Gesetzes ersetzt, sagt der Text nicht. Das Modell gibt nur den Wortlaut der Verordnung wieder; die Inspektion nach dem Gesetz ist nicht modelliert.
* **Zwei Pflichten für dieselbe Anlage.** Eine Klimaanlage über 70 kW unterliegt der dreijährigen Überprüfung nach § 39 Abs 1 und der zwölfjährigen Inspektion nach § 42a Abs 1 zugleich (`ueber_70kw_beides`). Die Verordnung sagt nicht, dass eine Pflicht die andere ersetzt.
* **„Ab 12 kW“ und „mehr als 70 kW“ sind verschiedene Grenzen.** Die Grenze der Überprüfung liegt bei 12 000 W (eingeschlossen), die der Inspektion bei 70 000 W (ausgeschlossen); beide Grenzen sind je mit einem Satz am letzten und am ersten Wert abgesichert.

## Nicht modelliert

* § 39 Abs 1 Fristen: die Frist „spätestens vier Wochen nach Inbetriebnahme“ und das Zeitfenster der wiederkehrenden Überprüfung (drei Monate vor bis ein Monat nach dem spätesten Zeitpunkt, ohne Verschiebung des nächsten Termins). Die Verschiebung eines Fristendes an einem Feiertag oder Wochenende regelt die Verordnung nicht; ohne Fristkalender ist dafür nichts gerechnet.
* § 39 Abs 2 bis 5 (Anlagendatenblatt, Prüfbericht, Datenbank, Meldung an die Kontrollstelle) und § 42a Abs 2 bis 4 (Inspektionsbericht, Anlage 2.6, vier Wochen für die Datenbank).
* § 32 Abs 1 (Prüfbericht binnen 14 Tagen) betrifft Feuerungsanlagen, nicht dieses Modul.
* Das Ergebnis der Überprüfung, Prüfberechtigte nach § 37 des Gesetzes und die Frage, ob eine Anlage „zugänglich“ oder eine Wärmepumpe „Klimaanlage“ im Sinn des Gesetzes ist; die Nennleistung ist hier als Zahl in Watt eingegeben.
* Inspektion und Überprüfung nach dem Gesetz (Bgld. HKG) selbst: die Verordnung verweist dorthin, das Gesetz ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 39 Abs 1, 42a Abs 1 Bgld. HKV 2019 | `zwoelf_kw_grenze`, `fassungsgrenze_offen`, `ueber_70kw_beides`

namespace AustrianLawLean.BgldHKV.Ueberpruefung

/-- Ergebnis einer Pflicht nach einer Bestimmung dieser Verordnung: ein Intervall in Jahren, „nicht geregelt“ (die Bestimmung verlangt für diesen Fall nichts) oder „offen“ (eine Lesart oder ein Stichtag ist ungeklärt). -/
inductive Intervall where
  | jahre (n : Nat)
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 1 (Fassung ab dem Stichtag 13. Oktober 2021): Klimaanlagen und Wärmepumpen ab 12 kW, das sind 12 000 W, alle drei Jahre wiederkehrend überprüfen.
Eingaben: `leistungW` ist die Nennleistung in Watt (ganze Zahl, damit 12 kW exakt getroffen werden); `vorStichtag` sagt, ob der Sachverhalt vor dem Stichtag 13. Oktober 2021 liegt. Davor galt nur „mehr als 12 kW“ für Klimaanlagen, deshalb ist das Ergebnis ab 12 000 W dort `offen`; unter 12 000 W nicht geregelt. -/
def klimaWaermepumpePruefung (leistungW : Nat) (vorStichtag : Bool) : Intervall :=
  if leistungW < 12000 then .nichtGeregelt
  else if vorStichtag then .offen
  else .jahre 3

/-- § 42a Abs 1: Heizungs- und Klimaanlagen mit mehr als 70 kW, das sind 70 000 W, alle zwölf Jahre einer Inspektion unterziehen. Die Fassung gilt seit dem Stichtag 13. Oktober 2021; eine frühere Fassung gibt es nicht. -/
def inspektionPflicht (leistungW : Nat) : Intervall :=
  if 70000 < leistungW then .jahre 12 else .nichtGeregelt

/-- Grenze der Überprüfung nach § 39 Abs 1: genau 12 000 W (seit 13. Oktober 2021) ist erfasst, 11 999 W nicht. -/
theorem zwoelf_kw_grenze :
    klimaWaermepumpePruefung 12000 false = .jahre 3 ∧
    klimaWaermepumpePruefung 11999 false = .nichtGeregelt := by
  decide

/-- Stichtag 13. Oktober 2021: vor dem Stichtag ist ab 12 000 W offen (Klimaanlage oder Wärmepumpe, alte Schwelle „mehr als 12 kW“), unter 12 000 W nicht geregelt. -/
theorem fassungsgrenze_offen :
    klimaWaermepumpePruefung 11999 true = .nichtGeregelt ∧
    klimaWaermepumpePruefung 12000 true = .offen ∧
    klimaWaermepumpePruefung 12001 true = .offen := by
  decide

/-- Grenze der Inspektion nach § 42a Abs 1: genau 70 000 W ist nicht erfasst, 70 001 W schon. -/
theorem siebzig_kw_grenze :
    inspektionPflicht 70000 = .nichtGeregelt ∧
    inspektionPflicht 70001 = .jahre 12 := by
  decide

/-- Über 70 kW gelten beide Pflichten nebeneinander: die dreijährige Überprüfung nach § 39 Abs 1 und die zwölfjährige Inspektion nach § 42a Abs 1. -/
theorem ueber_70kw_beides (w : Nat) (h : 70000 < w) :
    klimaWaermepumpePruefung w false = .jahre 3 ∧ inspektionPflicht w = .jahre 12 := by
  have h1 : ¬ (w < 12000) := by omega
  have h2 : inspektionPflicht w = .jahre 12 := by
    unfold inspektionPflicht
    simp [h]
  have h3 : klimaWaermepumpePruefung w false = .jahre 3 := by
    unfold klimaWaermepumpePruefung
    simp [h1]
  exact ⟨h3, h2⟩

/-- Nicht-Leerheit: jeder Ausgang der Überprüfung kommt in einem Beispiel vor. -/
example : klimaWaermepumpePruefung 15000 false = .jahre 3 := by decide
example : klimaWaermepumpePruefung 5000 false = .nichtGeregelt := by decide
example : klimaWaermepumpePruefung 12000 true = .offen := by decide

/-- Nicht-Leerheit der Inspektion: unter und über der Grenze von 70 000 W. -/
example : inspektionPflicht 90000 = .jahre 12 := by decide
example : inspektionPflicht 50000 = .nichtGeregelt := by decide

end AustrianLawLean.BgldHKV.Ueberpruefung
