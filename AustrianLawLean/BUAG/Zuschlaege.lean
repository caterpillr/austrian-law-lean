import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Datum

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Zuschläge für Winterfeiertage, Überbrückungsgeld, Schichturlaub und Abfertigung (§§ 13k, 13o BUAG, BUAG-Zuschlagsverordnung §§ 3a, 4, 5)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. BUAG (Gesetzesnummer 10008275), § 13k (`NOR40225165`), § 13o (`NOR40232190`); BUAG-Zuschlagsverordnung (Gesetzesnummer 20007039), § 3a (`NOR40166700`), § 4 (`NOR40238367`), § 5 (`NOR40238368`).

Zitate:
* **§ 13k Abs 1 BUAG:** „in den Zuschlagszeiträumen von April bis November (§ 22 Abs. 4) einen Zuschlag zum Lohn für den Sachbereich der Winterfeiertagsregelung zu entrichten.“
* **§ 13k Abs 4 BUAG:** „beträgt für eine Anwartschaftswoche das 1,3-fache des um 20% erhöhten kollektivvertraglichen Stundenlohns gemäß § 21a Abs. 3 und 4.“
* **§ 13o Abs 1 BUAG:** „Dieser beträgt in den Zuschlagszeiträumen von April bis November für eine Kalenderwoche (Beschäftigungswoche) das 1,5-fache des kollektivvertraglichen Stundenlohns, in den Zuschlagszeiträumen von Dezember bis März für eine Kalenderwoche (Beschäftigungswoche) das 0,4-fache des kollektivvertraglichen Stundenlohns.“
* **§ 3a Abs 1 BUAG-Zuschlagsverordnung:** „beträgt für eine Anwartschaftswoche das 2,80fache des um 20% erhöhten kollektivvertraglichen Stundenlohnes“
* **§ 5 BUAG-Zuschlagsverordnung:** „beträgt für eine Kalenderwoche (Beschäftigungswoche) das 1,5fache des um 20% erhöhten kollektivvertraglichen Stundenlohnes“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Zuschlagszeitraum als Jahr und Monat und antworten mit `none`, wo die modellierte Fassung nicht gilt: Winterfeiertage ab Dezember 2020 (Fassung des § 13k), Überbrückungsgeld ab April 2021 (§ 13o mit der Teilzeitregel; § 40 Abs 46), Schichturlaub ab 2015, Abfertigung ab 2022 (Fassung des § 5 der Verordnung). Für frühere Zeiträume gelten andere Faktoren.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur` bei Justiz zu §§ 13i bis 13q: kein Treffer (zu §§ 13k und 13o nicht eigens abgefragt; das Modell wertet keine Entscheidung aus).

## Annahmen (Lesart)

* **Rundung:** Jeder Zuschlag einer Woche wird kaufmännisch auf ganze Cent gerundet.
* **Teilzeit (§ 13o Abs 1 Satz 3 und 4):** Der Faktor wird mit den vereinbarten Wochenstunden multipliziert und durch die der übrigen Arbeitnehmer geteilt; übersteigen die tatsächlich geleisteten Stunden das vereinbarte Ausmaß, sind sie maßgeblich. Die Regel des Satzes 4 gilt nach ihrer Stellung für die Teilzeit.
* **Monatsgrenze:** April bis November sind die Monate 4 bis 11 des Zuschlagszeitraums.
* **Verordnungen nach § 13k Abs 4 und § 13o Abs 2:** Die Zuschlagsverordnung nennt für die Winterfeiertage denselben Faktor wie das Gesetz; eine Verordnung zu § 13o Abs 2 wurde in der Titelsuche nicht gefunden.

## Befunde

* Der Zuschlag für die Winterfeiertage fällt nur von April bis November an, der für das Überbrückungsgeld das ganze Jahr, im Winter mit gut einem Viertel des Sommersatzes (`winter_kein_feiertagszuschlag`, `beispiel_zuschlaege`).
* Der Zuschlag nach § 13o rechnet mit dem Stundenlohn ohne die 20%, die §§ 13k, 3a und 5 aufschlagen.

## Nicht modelliert

* Die Zuschläge, die die Kasse selbst entrichtet (§ 13k Abs 2 Satz 2, § 13o Abs 1a), § 13k Abs 3 (Verweis auf die Regeln über Berechnung und Einhebung), § 13k Abs 5 (Geschäftsjahr des Sachbereichs), § 13o Abs 2 (Verordnung).
* Der Urlaubszuschlag (Verordnung § 1) steht in `BUAG.Urlaubsentgelt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13k, 13o BUAG, BUAG-Zuschlagsverordnung §§ 3a, 4, 5 (Zuschläge für Winterfeiertage, Überbrückungsgeld, Schichturlaub, Abfertigung) | `winter_kein_feiertagszuschlag`, `ueberbrueckung_sommer_hoeher`, `feiertagszuschlag_monoton`

namespace AustrianLawLean.BUAG.Zuschlaege

/-- Ein Zuschlagszeitraum: Jahr und Kalendermonat. -/
structure Zeitraum where
  /-- Jahr. -/
  jahr : Nat
  /-- Monat 1 bis 12. -/
  monat : Nat
  deriving DecidableEq, Repr

/-- Liegt `z` nicht vor dem Monat `m` des Jahres `j`? -/
def ab (z : Zeitraum) (j m : Nat) : Bool := j < z.jahr || (z.jahr == j && m ≤ z.monat)

/-- § 13k Abs 1, § 13o Abs 1: April bis November. -/
def sommer (z : Zeitraum) : Bool := 4 ≤ z.monat && z.monat ≤ 11

/-- Kaufmännisch gerundeter Bruch. -/
def runde (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- § 13k Abs 4, Verordnung § 4: Zuschlag je Anwartschaftswoche für die Winterfeiertage: 1,3 mal 1,2 mal Stundenlohn (= 156/100), von April bis November, sonst 0; `none` vor Dezember 2020. -/
def feiertagszuschlagCent (z : Zeitraum) (stundenlohnCent : Nat) : Option Nat :=
  if !ab z 2020 12 then none
  else some (if sommer z then runde (156 * stundenlohnCent) 100 else 0)

/-- § 13o Abs 1: Zuschlag je Beschäftigungswoche für das Überbrückungsgeld in Cent, `eigene` und `uebrige` Wochenstunden (Vollzeit: beide gleich), `geleistet` die tatsächlich geleisteten Wochenstunden; 1,5 (April bis November) oder 0,4 mal Stundenlohn;
    Zeiten des Urlaubs tragen keinen Zuschlag des Arbeitgebers. `none` vor April 2021 oder ohne Stundenzahl der übrigen. -/
def ueberbrueckungsZuschlagCent (z : Zeitraum) (stundenlohnCent eigene uebrige geleistet : Nat) (urlaub : Bool) : Option Nat :=
  if !ab z 2021 4 || uebrige = 0 then none
  else
    let zehntel := if sommer z then 15 else 4
    let stunden := if eigene < uebrige then max eigene geleistet else uebrige
    some (if urlaub then 0 else runde (zehntel * stundenlohnCent * stunden) (10 * uebrige))

/-- Verordnung § 3a Abs 1: Zuschlag je Anwartschaftswoche für den Schichturlaub: 2,8 mal 1,2 mal Stundenlohn (= 336/100); `none` vor 2015. -/
def schichtzuschlagCent (z : Zeitraum) (stundenlohnCent : Nat) : Option Nat :=
  if !ab z 2015 1 then none else some (runde (336 * stundenlohnCent) 100)

/-- Verordnung § 5: Zuschlag je Beschäftigungswoche für die Abfertigung: 1,5 mal 1,2 mal Stundenlohn (= 18/10); `none` vor 2022. -/
def abfertigungszuschlagCent (z : Zeitraum) (stundenlohnCent : Nat) : Option Nat :=
  if !ab z 2022 1 then none else some (runde (18 * stundenlohnCent) 10)

/-- Befund (§ 13k Abs 1): Von Dezember bis März gibt es keinen Zuschlag für die Winterfeiertage. -/
theorem winter_kein_feiertagszuschlag (z : Zeitraum) (s : Nat) (h : ab z 2020 12 = true) (hw : sommer z = false) :
    feiertagszuschlagCent z s = some 0 := by
  simp [feiertagszuschlagCent, h, hw]

/-- § 13k Abs 4: Höherer Stundenlohn, nie kleinerer Zuschlag. -/
theorem feiertagszuschlag_monoton (z : Zeitraum) {s s' x y : Nat} (hs : s ≤ s')
    (hx : feiertagszuschlagCent z s = some x) (hy : feiertagszuschlagCent z s' = some y) : x ≤ y := by
  unfold feiertagszuschlagCent runde at hx hy
  split at hx
  · simp at hx
  · split at hy
    · simp at hy
    · simp only [Option.some.injEq] at hx hy
      split at hx <;> split at hy <;> first | omega | contradiction

/-- § 13o Abs 1: In Vollzeit ist der Sommersatz höher als der Wintersatz (15 gegen 4 Zehntel). -/
theorem ueberbrueckung_sommer_hoeher (s h : Nat) (hh : 0 < h) :
    ∀ x y, ueberbrueckungsZuschlagCent ⟨2026, 6⟩ s h h h false = some x →
      ueberbrueckungsZuschlagCent ⟨2026, 1⟩ s h h h false = some y → y ≤ x := by
  intro x y hx hy
  have h0 : h ≠ 0 := by omega
  simp only [ueberbrueckungsZuschlagCent, ab, sommer, runde, h0] at hx hy
  simp at hx hy
  subst hx hy
  have h1 : 4 * s * h ≤ 15 * s * h := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega))
  exact Nat.div_le_div_right (by omega)

/-- Beispiele (Nicht-Leerheit und Grenzen der Monate): 18 Euro: Feiertagszuschlag 28,08 Euro im April und November, nichts im März und Dezember; Überbrückung in Vollzeit 27 Euro im Sommer, 7,20 im Winter, im Urlaub nichts;
    Teilzeit 20 von 39 Stunden 13,85 Euro, mit 25 geleisteten Stunden 17,31; Schichturlaub 60,48; Abfertigung 32,40. -/
theorem beispiel_zuschlaege :
    feiertagszuschlagCent ⟨2026, 4⟩ 1800 = some 2808 ∧ feiertagszuschlagCent ⟨2026, 11⟩ 1800 = some 2808 ∧ feiertagszuschlagCent ⟨2026, 3⟩ 1800 = some 0 ∧ feiertagszuschlagCent ⟨2026, 12⟩ 1800 = some 0 ∧
    feiertagszuschlagCent ⟨2020, 11⟩ 1800 = none ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 39 39 39 false = some 2700 ∧ ueberbrueckungsZuschlagCent ⟨2026, 1⟩ 1800 39 39 39 false = some 720 ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 39 39 39 true = some 0 ∧ ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 39 20 false = some 1385 ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 39 25 false = some 1731 ∧ ueberbrueckungsZuschlagCent ⟨2021, 3⟩ 1800 39 39 39 false = none ∧ ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 0 20 false = none ∧
    schichtzuschlagCent ⟨2026, 6⟩ 1800 = some 6048 ∧ schichtzuschlagCent ⟨2014, 12⟩ 1800 = none ∧
    abfertigungszuschlagCent ⟨2022, 1⟩ 1800 = some 3240 ∧ abfertigungszuschlagCent ⟨2021, 12⟩ 1800 = none := by
  decide

end AustrianLawLean.BUAG.Zuschlaege
