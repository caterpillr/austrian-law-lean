import AustrianLawLean.KfzStG.Steuerpflicht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VersStG.Kraftraeder

/-!
# Kraftfahrzeugsteuer: Wechselkennzeichen, Huckepack, überzählige Anhänger, Fälligkeit und Rundung (§ 1 Abs 2, § 2 Abs 2 und 3, § 6 Abs 3 KfzStG 1992; § 204 BAO)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. KfzStG 1992 § 1 (`NOR40268811`), § 2 (`NOR40268866`), § 6 (`NOR40258736`); BAO § 204 (`NOR40246305`).
Geld in Zehntausendstel Euro (ZE), wie in `KfzStG.Steuersatz`.

Zitate:
* **§ 1 Abs 2 Z 2 KfzStG** (überzählige Anhänger): „Übersteigt die Anzahl der Anhänger die Anzahl der ziehenden steuerpflichtigen Kraftfahrzeuge mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen desselben Steuerschuldners (überzählige Anhänger), sind jene Anhänger steuerfrei, die die niedrigere Bemessungsgrundlage aufweisen.“ Und: „Anhänger, die von einem Kraftfahrzeug eines anderen Steuerschuldners gezogen werden, sind bei der Feststellung, ob überzählige Anhänger vorhanden sind, nicht zu berücksichtigen; für sie ist die Steuer für den Kalendermonat, in dem die Verwendung erfolgt, zu erheben.“
* **§ 2 Abs 2 KfzStG** (Wechselkennzeichen): „Wird zwei oder drei Kraftfahrzeugen ein Wechselkennzeichen gemäß § 48 Abs. 2 des Kraftfahrgesetzes 1967 zugewiesen, so ist die Steuer nur für das Kraftfahrzeug zu entrichten, das der höchsten Steuer unterliegt. In die Berechnung sind auch Kraftfahrzeuge, die der motorbezogenen Versicherungssteuer (§ 6 VersStG 1953) unterliegen, einzubeziehen. Kraftfahrzeuge, die gemäß Abs. 1 von der Steuer befreit sind, sind nicht zu berücksichtigen. Wird für eines der unter Wechselkennzeichen zugelassenen Kraftfahrzeuge motorbezogene Versicherungssteuer entrichtet, so ist diese, soweit sie auf den Steuerberechnungszeitraum (§ 6 Abs. 3) entfällt, auf die Kraftfahrzeugsteuer anzurechnen.“
* **§ 2 Abs 3 Z 1 KfzStG** (Huckepack): „Wird ein in einem inländischen Zulassungsverfahren zugelassenes Kraftfahrzeug mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen leer oder beladen im Huckepackverkehr im Inland mit der Eisenbahn befördert, so ermäßigt sich die Steuer für dieses Fahrzeug auf Antrag für jede Bahnbeförderung um 15% der monatlich für dieses Fahrzeug zu entrichtenden Steuer, höchstens jedoch um den Betrag, der für das Fahrzeug im Kalenderjahr an Steuer zu entrichten ist. Kann für das mit der Bahn beförderte Kraftfahrzeug die Ermäßigung nicht in Anspruch genommen werden, weil dieses Fahrzeug gemäß Abs. 1 Z 14 steuerbefreit ist, ermäßigt sich die Steuer auf Antrag für jede Bahnbeförderung dieses Fahrzeuges um 15% der monatlich für ein anderes Kraftfahrzeug desselben Steuerschuldners zu entrichtenden Steuer, soweit dessen höchstes zulässiges Gesamtgewicht jenes des mit der Bahn beförderten Fahrzeuges nicht übersteigt, höchstens jedoch um den Betrag, der für das mit der Bahn beförderte Fahrzeug im Kalenderjahr an Steuer zu entrichten ist.“
* **§ 6 Abs 3 KfzStG** (Selbstberechnung und Fälligkeit): „Bei widerrechtlicher Verwendung (§ 1 Abs. 1 Z 3) hat der Steuerschuldner jeweils für einen Kalendermonat die Steuer selbst zu berechnen und bis zum 15. Tag (Fälligkeitstag) des auf den Kalendermonat zweitfolgenden Kalendermonats an das Finanzamt zu entrichten.“ Und: „In Fällen des § 1 Abs. 1 Z 1 hat der Steuerschuldner jeweils für ein Kalendervierteljahr die Steuer selbst zu berechnen und bis zum 15. Tag (Fälligkeitstag) des auf das Kalendervierteljahr zweitfolgenden Kalendermonats an das Finanzamt zu entrichten.“
* **§ 204 Abs 1 und 2 BAO** (Rundung): „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten Abgabenbeträge ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“ Und: „Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KfzStG 1992 §2 Abs2"`, `"§2 Abs3"`, `"§5"` und `"§6"` (Vwgh): jeweils 0 Treffer. Für § 1 Abs 2 (überzählige Anhänger) siehe `KfzStG.Steuerpflicht` (VwGH 2005/16/0282, 2010/16/0056): Die dort
beschriebene Auslegung („Kraftfahrzeug eines anderen Steuerschuldners“) wird hier als Eingabe `fremdGezogen` abgebildet.

## Befunde

* **Wechselkennzeichen: es wird nur die höchste Steuer entrichtet (`wechsel_hoechstens_einzeln`),** nie mehr als die Summe der Einzelsteuern; befreite Fahrzeuge zählen nicht (`wechsel_befreit_nicht_beruecksichtigt`). Die schon entrichtete
  motorbezogene Versicherungssteuer wird angerechnet, höchstens bis zur Steuer selbst (Lesart 1, unten). Beispiel: ein Pkw mit 7,20 Euro motorbezogener Versicherungssteuer je Monat (der Mindestbetrag eines Pkw mit WLTP-Wert: 5 kW und 5 g/km zu 0,72 Euro) und ein 12-t-Lkw mit 18,60 Euro je Monat auf einem Wechselkennzeichen:
  für das Quartal 55,80 Euro abzüglich 21,60 Euro schon bezahlter motorbezogener Versicherungssteuer, also 34,20 Euro Kraftfahrzeugsteuer.
* **Überzählige Anhänger: steuerfrei bleiben die mit der niedrigeren Bemessungsgrundlage (`anhaenger_ueberzaehlige_nie_mehr`),** es werden also die schwersten besteuert, soweit Zugfahrzeuge vorhanden sind. Anhänger, die ein fremdes Fahrzeug
  zieht, sind nicht überzählig, sondern voll steuerpflichtig.
* **Huckepack: 15 % der Monatssteuer je Bahnbeförderung, nie mehr als die Jahressteuer (`huckepack_hoechstens_jahressteuer`).** Bei einem nach Z 14 befreiten Fahrzeug zählt die Monatssteuer eines anderen Fahrzeugs desselben Steuerschuldners.
* **Fälligkeit: immer der 15. des zweitfolgenden Monats (`faelligkeit_15`)** nach dem Kalendermonat (widerrechtliche Verwendung) oder dem Kalendervierteljahr (zugelassene Fahrzeuge). Für das vierte Quartal 2026 ist das der 15. Februar 2027.
* **Gerundet wird die Summe, nicht jede Zeile (`rundung_summe_nicht_einzeln`):** Zwei Beträge zu je 0,004 Euro ergeben 0,008 Euro und damit einen Cent, jeder für sich aber keinen.

**Annahmen und Lesarten:** (1) Die Anrechnung der motorbezogenen Versicherungssteuer (§ 2 Abs 2) ist auf die Kraftfahrzeugsteuer des Zeitraums begrenzt; ein Guthaben entsteht nicht (abgezogen wird ohne Untergrenze unter 0).
Mehrere Fahrzeuge unter einem Wechselkennzeichen: die entrichteten Beträge werden zusammengezählt. (2) § 2 Abs 3 Z 1 zweiter Satz („soweit dessen höchstes zulässiges Gesamtgewicht jenes des mit der Bahn beförderten Fahrzeuges nicht übersteigt“):
Das Modell gewährt die Ermäßigung nur, wenn das andere Fahrzeug nicht schwerer ist; die Gegenlesart (Ermäßigung nach dem leichteren Fahrzeug) ist nicht abgebildet. Die Höchstgrenze ist die Jahressteuer des beförderten Fahrzeugs als Eingabe.
(3) „Niedrigere Bemessungsgrundlage“ (§ 1 Abs 2 Z 2) ist das höchste zulässige Gesamtgewicht (bei gleichem Gewicht ist die Reihenfolge gleichgültig). (4) Die Rundung des § 204 BAO wird auf die Summe des Berechnungszeitraums angewandt.

**Definitionssätze (ausgewiesen):** `wechsel_einzelnes_fahrzeug`, `wechsel_anrechnung_nie_ueber`, `huckepack_hoechstens_jahressteuer`, `huckepack_ohne_befoerderung`, `faelligkeit_15`, `rundung_summe_nicht_einzeln`, `krad_versst_kfzst_verhaeltnis` und `krad_alt_zehn_prozent_mehr` (Gegenüberstellung der beiden Tarife) entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* Fristverschiebung bei Samstag, Sonntag oder Feiertag (§ 108 Abs 3 BAO), die Rechtsfolgen verspäteter Zahlung, der Jahresbescheid; die Frage, welches Fahrzeug einen Anhänger „zieht“ im Einzelfall (§ 1 Abs 2 Z 2); die Feststellung der überzähligen Anhänger jeweils auf den 1. Tag eines Kalendermonats (§ 1 Abs 2 Z 2 Satz 2: das Modell rechnet je Monat mit einem Stand);
  der Antrag und der Nachweis der Bahnbeförderung (§ 2 Abs 3: das Modell setzt die Ermäßigung als beantragt und nachgewiesen voraus); die Zuständigkeit des Zollamts für ausländisch zugelassene Fahrzeuge (§ 6 Abs 5), für die `faelligkeit` nicht gilt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KfzStG.Berechnung

open Steuersatz

/-! ## Rundung (§ 204 BAO) -/

/-- § 204 Abs 1 und 2 BAO: Die Summe des Berechnungszeitraums wird auf volle Cent gerundet (Eingabe und Ausgabe in ZE bzw. Cent). Die Summe muss aus ungekürzten Teilen kommen: Teile aus Tagesanteilen mit `Steuersatz.tagesanteil30` addieren und mit `Steuersatz.inCentZE30` runden; abgeschnittene Teile (`tagesanteil`) dürfen nur einzeln gerundet werden (`Steuersatz.inCentZE_tagesanteil`). -/
def abgabeCent (summeZE : Nat) : Nat := inCentZE summeZE

/-! ## Wechselkennzeichen (§ 2 Abs 2) -/

/-- Ein Fahrzeug unter einem Wechselkennzeichen: die Monatssteuer (Kraftfahrzeugsteuer oder motorbezogene Versicherungssteuer, in ZE), ob es befreit ist und die für den Berechnungszeitraum bereits entrichtete motorbezogene
    Versicherungssteuer in ZE (null, wenn keine). Keine Vorgaben. -/
structure Eintrag where
  monatSteuer : Nat
  befreit : Bool
  versStEntrichtet : Nat
  deriving DecidableEq, Repr

/-- Das Höchste einer Liste (leer: null). -/
def hoechst : List Nat → Nat
  | [] => 0
  | x :: xs => max x (hoechst xs)

/-- § 2 Abs 2: Zahllast für `monate` Monate: die höchste Monatssteuer der nicht befreiten Fahrzeuge, vermindert um die entrichtete motorbezogene Versicherungssteuer (Lesart 1). -/
def wechselZahllast (xs : List Eintrag) (monate : Nat) : Nat :=
  hoechst ((xs.filter (fun e => !e.befreit)).map (fun e => e.monatSteuer)) * monate - (xs.map (fun e => e.versStEntrichtet)).sum

theorem hoechst_le_sum (xs : List Nat) : hoechst xs ≤ xs.sum := by
  induction xs with
  | nil => simp [hoechst]
  | cons x xs ih => simp only [hoechst, List.sum_cons]; omega

/-- Befund: Unter einem Wechselkennzeichen ist ohne Anrechnung nie mehr zu zahlen als die Summe der Einzelsteuern der nicht befreiten Fahrzeuge. -/
theorem wechsel_hoechstens_einzeln (xs : List Eintrag) (monate : Nat) (h : (xs.map (fun e => e.versStEntrichtet)).sum = 0) :
    wechselZahllast xs monate ≤ ((xs.filter (fun e => !e.befreit)).map (fun e => e.monatSteuer)).sum * monate := by
  unfold wechselZahllast
  rw [h]
  exact Nat.mul_le_mul_right monate (hoechst_le_sum _)

/-- Befund: Ein befreites Fahrzeug ohne entrichtete Versicherungssteuer ändert die Zahllast nicht. -/
theorem wechsel_befreit_nicht_beruecksichtigt (e : Eintrag) (xs : List Eintrag) (monate : Nat)
    (hb : e.befreit = true) (hv : e.versStEntrichtet = 0) :
    wechselZahllast (e :: xs) monate = wechselZahllast xs monate := by
  simp [wechselZahllast, hb, hv]

/-- Ein einziges Fahrzeug ohne Anrechnung: seine Monatssteuer mal Monate. -/
theorem wechsel_einzelnes_fahrzeug (m monate : Nat) :
    wechselZahllast [{ monatSteuer := m, befreit := false, versStEntrichtet := 0 }] monate = m * monate := by
  simp [wechselZahllast, hoechst]

/-- Befund: Die Anrechnung vermindert die Zahllast, nie darunter null. -/
theorem wechsel_anrechnung_nie_ueber (xs : List Eintrag) (monate : Nat) :
    wechselZahllast xs monate ≤ hoechst ((xs.filter (fun e => !e.befreit)).map (fun e => e.monatSteuer)) * monate := by
  unfold wechselZahllast
  omega

/-- Beispiel: Pkw (7,20 Euro motorbezogene Versicherungssteuer je Monat, 21,60 Euro bezahlt für das Quartal) und 12-t-Lkw (18,60 Euro je Monat) auf einem Wechselkennzeichen: 55,80 Euro minus 21,60 Euro. -/
example :
    wechselZahllast [{ monatSteuer := 72000, befreit := false, versStEntrichtet := 216000 },
                     { monatSteuer := schwerMonat 12000 false, befreit := false, versStEntrichtet := 0 }] 3 = 342000 := by
  decide

/-- Beispiel: Ist das befreite Fahrzeug das teuerste, bleibt es unberücksichtigt (Elektro-Lkw mit 20 Euro befreit; der Pkw mit 7,20 Euro zählt). -/
example :
    wechselZahllast [{ monatSteuer := 200000, befreit := true, versStEntrichtet := 0 },
                     { monatSteuer := 72000, befreit := false, versStEntrichtet := 0 }] 3 = 216000 := by
  decide

/-- Beispiel: Die entrichtete Versicherungssteuer deckt die ganze Steuer: nichts mehr zu zahlen. -/
example :
    wechselZahllast [{ monatSteuer := 72000, befreit := false, versStEntrichtet := 216000 }] 3 = 0 := by
  decide

/-! ## Überzählige Anhänger (§ 1 Abs 2 Z 2) -/

/-- Ein Anhänger über 3,5 t: höchstes zulässiges Gesamtgewicht in Kilogramm und ob er von einem Fahrzeug eines anderen Steuerschuldners gezogen wird. Keine Vorgaben. -/
structure Anhaenger where
  kg : Nat
  fremdGezogen : Bool
  deriving DecidableEq, Repr

/-- Einfügen in eine aufsteigend geordnete Liste (Einfügesortieren). -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: einfuegen x ys

/-- Aufsteigend sortieren. -/
def sortiere : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegen x (sortiere xs)

theorem einfuegen_summe (f : Nat → Nat) (x : Nat) (l : List Nat) :
    ((einfuegen x l).map f).sum = f x + (l.map f).sum := by
  induction l with
  | nil => simp [einfuegen]
  | cons y ys ih =>
    unfold einfuegen
    by_cases h : x ≤ y
    · simp [h]
    · simp only [h, ite_false, List.map_cons, List.sum_cons, ih]; omega

/-- Sortieren ändert die Summe nicht. -/
theorem sortiere_summe (f : Nat → Nat) (l : List Nat) : ((sortiere l).map f).sum = (l.map f).sum := by
  induction l with
  | nil => simp [sortiere]
  | cons x xs ih => simp only [sortiere, einfuegen_summe, ih, List.map_cons, List.sum_cons]

theorem einfuegen_laenge (x : Nat) (l : List Nat) : (einfuegen x l).length = l.length + 1 := by
  induction l with
  | nil => simp [einfuegen]
  | cons y ys ih => unfold einfuegen; by_cases h : x ≤ y <;> simp [h, ih]

theorem sortiere_laenge (l : List Nat) : (sortiere l).length = l.length := by
  induction l with
  | nil => simp [sortiere]
  | cons x xs ih => simp [sortiere, einfuegen_laenge, ih]

/-- Die Steuer der eigenen (nicht fremd gezogenen) Anhänger: von `n` Anhängern bleiben `n - zieher` mit dem niedrigsten Gewicht steuerfrei, die übrigen zahlen die Monatssteuer für Anhänger. -/
def eigeneSteuer (zieher : Nat) (kgs : List Nat) : Nat :=
  (((sortiere kgs).drop (kgs.length - zieher)).map (fun kg => schwerMonat kg true)).sum

/-- Die Steuer aller Anhänger je Monat (ZE): fremd gezogene voll, eigene nach Abzug der überzähligen. -/
def anhaengerSteuer (zieher : Nat) (as : List Anhaenger) : Nat :=
  ((as.filter (fun a => a.fremdGezogen)).map (fun a => schwerMonat a.kg true)).sum +
  eigeneSteuer zieher ((as.filter (fun a => !a.fremdGezogen)).map (fun a => a.kg))

theorem drop_summe_le (f : Nat → Nat) (k : Nat) (xs : List Nat) : ((xs.drop k).map f).sum ≤ (xs.map f).sum := by
  induction xs generalizing k with
  | nil => simp
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k => simp only [List.drop_succ_cons, List.map_cons, List.sum_cons]; have := ih k; omega

/-- Befund: Überzählige Anhänger machen die Steuer nie höher; besteuert wird höchstens die Summe aller eigenen Anhänger. -/
theorem anhaenger_ueberzaehlige_nie_mehr (zieher : Nat) (kgs : List Nat) :
    eigeneSteuer zieher kgs ≤ (kgs.map (fun kg => schwerMonat kg true)).sum := by
  unfold eigeneSteuer
  calc (((sortiere kgs).drop (kgs.length - zieher)).map (fun kg => schwerMonat kg true)).sum
      ≤ (((sortiere kgs)).map (fun kg => schwerMonat kg true)).sum := drop_summe_le _ _ _
    _ = (kgs.map (fun kg => schwerMonat kg true)).sum := sortiere_summe _ _

/-- Befund: Sind so viele Zugfahrzeuge wie Anhänger da, gibt es keine überzähligen: alle zahlen. -/
theorem anhaenger_ohne_ueberzaehlige (zieher : Nat) (kgs : List Nat) (h : kgs.length ≤ zieher) :
    eigeneSteuer zieher kgs = (kgs.map (fun kg => schwerMonat kg true)).sum := by
  unfold eigeneSteuer
  rw [show kgs.length - zieher = 0 by omega, List.drop_zero]
  exact sortiere_summe _ _

/-- Befund: Ohne Zugfahrzeug (Anzahl null) ist jeder eigene Anhänger überzählig: keine Steuer. -/
theorem anhaenger_ohne_zieher_steuerfrei (kgs : List Nat) : eigeneSteuer 0 kgs = 0 := by
  unfold eigeneSteuer
  rw [Nat.sub_zero, List.drop_of_length_le (by rw [sortiere_laenge]; exact Nat.le_refl _)]
  rfl

/-- Beispiel: Ein Zugfahrzeug, drei Anhänger (5, 20 und 12 Tonnen): zwei sind überzählig, nur der schwerste zahlt 380 000 ZE (1,90 Euro je Tonne mal 20 gleich 38 Euro, unter dem Höchstbetrag 66 Euro). -/
example : eigeneSteuer 1 [5000, 20000, 12000] = 380000 := by decide

/-- Beispiel: Zwei Zugfahrzeuge, drei Anhänger: die beiden schwersten zahlen. 12 t: 12 mal 15 500 = 186 000; 20 t: 380 000. -/
example : eigeneSteuer 2 [5000, 20000, 12000] = 380000 + 186000 := by decide

/-- Beispiel: Ein fremd gezogener Anhänger zahlt voll, auch ohne eigenes Zugfahrzeug (5 t: 5 mal 15 500 = 77 500, mindestens 150 000 für die Klasse bis 12 t). -/
example : anhaengerSteuer 0 [{ kg := 5000, fremdGezogen := true }, { kg := 20000, fremdGezogen := false }] = 150000 := by
  decide

/-! ## Huckepack (§ 2 Abs 3) -/

/-- § 2 Abs 3 Z 1 erster Satz: 15 % der Monatssteuer des beförderten Fahrzeugs je Bahnbeförderung, höchstens die Jahressteuer. -/
def huckepack (monatSteuer beforderungen jahresSteuer : Nat) : Nat :=
  min (15 * monatSteuer * beforderungen / 100) jahresSteuer

/-- § 2 Abs 3 Z 1 zweiter Satz (Lesart 2): ist das beförderte Fahrzeug nach § 2 Abs 1 Z 14 befreit, zählt die Monatssteuer eines anderen Fahrzeugs desselben Schuldners, wenn dieses nicht schwerer ist. -/
def huckepackBefreit (hzggBefoerdert hzggAnderes monatAnderes beforderungen jahresSteuerBefoerdert : Nat) : Nat :=
  if hzggAnderes ≤ hzggBefoerdert then huckepack monatAnderes beforderungen jahresSteuerBefoerdert else 0

/-- Befund: Die Ermäßigung übersteigt nie die Jahressteuer. -/
theorem huckepack_hoechstens_jahressteuer (m n j : Nat) : huckepack m n j ≤ j := by
  unfold huckepack; exact Nat.min_le_right _ _

/-- Befund: Ohne Bahnbeförderung keine Ermäßigung. -/
theorem huckepack_ohne_befoerderung (m j : Nat) : huckepack m 0 j = 0 := by
  simp [huckepack]

/-- Befund: Mehr Bahnbeförderungen ermäßigen nie weniger. -/
theorem huckepack_monoton (m j : Nat) {n n' : Nat} (h : n ≤ n') : huckepack m n j ≤ huckepack m n' j := by
  unfold huckepack
  exact Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.div_le_div_right (Nat.mul_le_mul_left _ h)), Nat.min_le_right _ _⟩

/-- Beispiel: 12-t-Lkw (186 000 ZE im Monat), zwei Bahnbeförderungen: 2 mal 15 % = 55 800 ZE; die Jahressteuer (2 232 000 ZE) wird nicht erreicht. Bei 80 Beförderungen greift die Jahressteuer. -/
example :
    huckepack 186000 2 2232000 = 55800 ∧ huckepack 186000 80 2232000 = 2232000 := by
  decide

/-- Beispiel Z 14: das befreite Fahrzeug wiegt 20 t; das andere Fahrzeug (12 t, 186 000 ZE) ist nicht schwerer: 15 %; wäre es schwerer, nichts (Lesart 2). -/
example :
    huckepackBefreit 20000 12000 186000 1 2232000 = 27900 ∧ huckepackBefreit 12000 20000 380000 1 2232000 = 0 := by
  decide

/-! ## Fälligkeit (§ 6 Abs 3) -/

open Grundlagen in
/-- § 6 Abs 3 Z 1 und 2: der 15. des zweitfolgenden Monats nach dem Monat `m` (widerrechtliche Verwendung) oder nach dem letzten Monat des Quartals. -/
def faelligkeit (jahr m : Nat) : Datum :=
  let d := (Datum.mk jahr m 1).plusMonate 2
  ⟨d.jahr, d.monat, 15⟩

/-- Fälligkeit für das Kalendervierteljahr `q` (1 bis 4) des Jahres: der 15. des zweitfolgenden Monats nach dem Quartalsende. -/
def faelligkeitQuartal (jahr q : Nat) : Grundlagen.Datum := faelligkeit jahr (3 * q)

/-- Befund: Der Fälligkeitstag ist immer der 15. -/
theorem faelligkeit_15 (jahr m : Nat) : (faelligkeit jahr m).tag = 15 := by
  simp [faelligkeit]

/-- Beispiele: widerrechtliche Verwendung im November 2026: 15. Jänner 2027; Dezember: 15. Februar 2027; viertes Quartal 2026: 15. Februar 2027; erstes Quartal 2027: 15. Mai 2027. -/
example :
    faelligkeit 2026 11 = ⟨2027, 1, 15⟩ ∧ faelligkeit 2026 12 = ⟨2027, 2, 15⟩ ∧
    faelligkeitQuartal 2026 4 = ⟨2027, 2, 15⟩ ∧ faelligkeitQuartal 2027 1 = ⟨2027, 5, 15⟩ := by
  decide

/-! ## Rundung -/

/-- Befund: Gerundet wird die Summe, nicht jede Zeile. Zwei Beträge zu je 40 ZE (0,004 Euro) ergeben 80 ZE und damit einen Cent; jeder für sich ergibt keinen. -/
theorem rundung_summe_nicht_einzeln :
    abgabeCent (40 + 40) = 1 ∧ abgabeCent 40 + abgabeCent 40 = 0 := by
  decide

/-- Rundung auf volle Cent: unter 0,5 Cent ab, ab 0,5 Cent auf. -/
example : abgabeCent 49 = 0 ∧ abgabeCent 50 = 1 ∧ abgabeCent 149 = 1 ∧ abgabeCent 150 = 2 := by decide

/-- Befund: Die Rundung ändert die Summe um höchstens einen halben Cent (50 ZE). -/
theorem rundung_hoechstens_halber_cent (z : Nat) : abgabeCent z * 100 ≤ z + 50 ∧ z ≤ abgabeCent z * 100 + 49 := by
  unfold abgabeCent inCentZE
  omega

/-! ## Verhältnis zur motorbezogenen Versicherungssteuer der Krafträder -/

/-- Befund: Das elektrische Kraftrad zahlt Kraftfahrzeugsteuer und motorbezogene Versicherungssteuer nach demselben Tarif (ZE gegen Tausendstel Euro, Faktor 10): bis 2026 ohne Gewicht, ab 2027 mit Gewicht und Deckel.
    Die Fassung der Versicherungssteuer hängt vom Abschlusstag des Vertrags ab (`VersStG.Kraftraeder.fassungFuerVertrag`), die der Kraftfahrzeugsteuer nur vom Kalenderjahr. Die Kraftfahrzeugsteuer trifft ein Kraftrad aber nur ohne
    Haftpflichtversicherung, bei ausländischer Zulassung oder widerrechtlicher Verwendung (`KfzStG.Steuerpflicht`); mit Haftpflichtversicherung zahlt es die motorbezogene Versicherungssteuer. -/
theorem krad_versst_kfzst_verhaeltnis (kw kg : Nat) :
    kradElektro .bis2026 kw kg = 10 * VersStG.Kraftraeder.elektroAlt kw ∧
    kradElektro .ab2027 kw kg = 10 * VersStG.Kraftraeder.elektroNeu kw kg ∧
    kradVerbrennerNeu kw kg = 10 * VersStG.Kraftraeder.verbrennerNeuKrad kw kg := by
  simp only [kradElektro, VersStG.Kraftraeder.elektroAlt, VersStG.Kraftraeder.elektroNeu,
    kradVerbrennerNeu, VersStG.Kraftraeder.verbrennerNeuKrad]
  refine ⟨by omega, by omega, by omega⟩

/-- Befund: Ein Kraftrad mit Verbrennungsmotor, vor Oktober 2020 zugelassen, zahlt Kraftfahrzeugsteuer mit 0,0275 Euro je Kubikzentimeter, also 10 % mehr als motorbezogene Versicherungssteuer (0,025 Euro). -/
theorem krad_alt_zehn_prozent_mehr (ccm : Nat) : kradVerbrennerAlt ccm = 11 * VersStG.Kraftraeder.verbrennerAltKrad ccm := by
  simp only [kradVerbrennerAlt, VersStG.Kraftraeder.verbrennerAltKrad]
  omega

end AustrianLawLean.KfzStG.Berechnung
