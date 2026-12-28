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

Die Funktionen nehmen den Zuschlagszeitraum als Jahr und Monat und antworten mit `none`, wo die modellierte Fassung nicht gilt: Winterfeiertage ab Dezember 2020 (Fassung des § 13k), Überbrückungsgeld ab April 2021 (modellierte Fassung `NOR40232190`; frühere Zeiträume sind nicht geprüft), Schichturlaub ab 2015, Abfertigung ab 2022 (Fassung des § 5 der Verordnung). Für frühere Zeiträume gelten andere Faktoren.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur` bei Justiz zu §§ 13i, 13j, 13l, 13m, 13n und 13q: kein Treffer. Zu §§ 13k und 13o nicht abgefragt; das Modell wertet keine Entscheidung aus.

## Annahmen (Lesart)

* **Rundung:** Jeder Zuschlag einer Woche wird kaufmännisch auf ganze Cent gerundet.
* **Teilzeit (§ 13o Abs 1 Satz 3 und 4; § 21a Abs 4 für die übrigen Zuschläge):** Der Faktor wird mit den vereinbarten Wochenstunden multipliziert und durch die der übrigen Arbeitnehmer geteilt; übersteigen die tatsächlich geleisteten Stunden das vereinbarte Ausmaß, sind sie maßgeblich. Die Regel des Satzes 4 gilt nach ihrer Stellung für die Teilzeit.
* **Monatsgrenze:** April bis November sind die Monate 4 bis 11 des Zuschlagszeitraums.
* **Verordnungen nach § 13k Abs 4 und § 13o Abs 2:** Die Zuschlagsverordnung nennt für die Winterfeiertage denselben Faktor wie das Gesetz; eine Verordnung zu § 13o Abs 2 wurde in der Titelsuche nicht gefunden.

## Befunde

* Der Zuschlag für die Winterfeiertage fällt nur von April bis November an, der für das Überbrückungsgeld das ganze Jahr, im Winter mit gut einem Viertel des Sommersatzes (`winter_kein_feiertagszuschlag`, `beispiel_zuschlaege`).
* Der Zuschlag nach § 13o rechnet mit dem Stundenlohn ohne die 20%, die §§ 13k, 3a und 5 aufschlagen.

## Nicht modelliert

* Die Ausnahmen des § 21a Abs 2 bei Schichturlaub (Urlaub, Urlaubsersatzleistung) und Abfertigung (Grundwehr-,
  Ausbildungs- oder ordentlicher Zivildienst, Urlaubsersatzleistung): Die Funktionen setzen voraus, dass keine vorliegt.
* Fallweise Beschäftigte (§ 21a Abs 4a: je Tag ein Fünftel), Teile einer Woche und Lehrlinge.
* Die Zuschläge, die die Kasse selbst entrichtet (§ 13k Abs 2 Satz 2, § 13o Abs 1a), § 13k Abs 3 (Verweis auf die Regeln über Berechnung und Einhebung), § 13k Abs 5 (Geschäftsjahr des Sachbereichs), § 13o Abs 2 (Verordnung).
* Der Urlaubszuschlag (Verordnung § 1) steht in `BUAG.Urlaubsentgelt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13k, 13o BUAG, BUAG-Zuschlagsverordnung §§ 3a, 4, 5 (Zuschläge für Winterfeiertage, Überbrückungsgeld, Schichturlaub, Abfertigung) | `winter_kein_feiertagszuschlag`, `ueberbrueckung_sommer_nicht_niedriger`, `wochenzuschlag_monoton`

namespace AustrianLawLean.BUAG.Zuschlaege

/-- Ein Zuschlagszeitraum: Jahr und Kalendermonat. -/
structure Zeitraum where
  /-- Jahr. -/
  jahr : Nat
  /-- Monat 1 bis 12. -/
  monat : Nat
  deriving DecidableEq, Repr

/-- Liegt `z` nicht vor dem Monat `m` des Jahres `j`? -/
def giltAb (z : Zeitraum) (j m : Nat) : Bool := j < z.jahr || (z.jahr == j && m ≤ z.monat)

/-- § 13k Abs 1, § 13o Abs 1: April bis November. -/
def sommer (z : Zeitraum) : Bool := 4 ≤ z.monat && z.monat ≤ 11

/-- Kaufmännisch gerundeter Bruch. -/
def runde (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- § 21a Abs 4 (für Winterfeiertage über § 13k Abs 3, in der Verordnung §§ 3a und 5 genannt) und § 13o Abs 1: die maßgeblichen Wochenstunden: bei Teilzeit die vereinbarten, bei Mehrleistung die tatsächlich geleisteten, sonst die der übrigen. -/
def massgeblicheStunden (eigene uebrige geleistet : Nat) : Nat :=
  if eigene < uebrige then max eigene geleistet else uebrige

/-- Ein Wochenzuschlag: `hundertstel` mal Stundenlohn, mal maßgebliche durch übrige Wochenstunden, kaufmännisch gerundet. -/
def wochenzuschlag (hundertstel stundenlohnCent eigene uebrige geleistet : Nat) : Nat :=
  runde (hundertstel * stundenlohnCent * massgeblicheStunden eigene uebrige geleistet) (100 * uebrige)

/-- § 13k Abs 4, Verordnung § 4: Zuschlag je Anwartschaftswoche für die Winterfeiertage: 1,3 mal 1,2 mal Stundenlohn (= 156/100), bei Teilzeit anteilig, von April bis November, sonst 0; `none` vor Dezember 2020 oder ohne Stundenzahl der übrigen. -/
def feiertagszuschlagCent (z : Zeitraum) (stundenlohnCent eigene uebrige geleistet : Nat) : Option Nat :=
  if !giltAb z 2020 12 || uebrige = 0 then none
  else some (if sommer z then wochenzuschlag 156 stundenlohnCent eigene uebrige geleistet else 0)

/-- § 13o Abs 1: Zuschlag je Beschäftigungswoche für das Überbrückungsgeld in Cent, `eigene` und `uebrige` Wochenstunden (Vollzeit: beide gleich), `geleistet` die tatsächlich geleisteten Wochenstunden; 1,5 (April bis November) oder 0,4 mal Stundenlohn;
    Für Zeiten des Urlaubs und Zeiten, für die eine Urlaubsersatzleistung gebührt (`urlaubOderErsatz`), entrichtet nach
    § 13o Abs 1a die Kasse den Zuschlag, nicht der Arbeitgeber. `none` vor April 2021 oder ohne Stundenzahl der übrigen. -/
def ueberbrueckungsZuschlagCent (z : Zeitraum) (stundenlohnCent eigene uebrige geleistet : Nat) (urlaubOderErsatz : Bool) : Option Nat :=
  if !giltAb z 2021 4 || uebrige = 0 then none
  else some (if urlaubOderErsatz then 0 else wochenzuschlag (if sommer z then 150 else 40) stundenlohnCent eigene uebrige geleistet)

/-- Angenommen ist: keine Zeit des Urlaubs oder mit Urlaubsersatzleistung (§ 21a Abs 2 BUAG, für diese nicht zu entrichten).
    Verordnung § 3a Abs 1: Zuschlag je Anwartschaftswoche für den Schichturlaub: 2,8 mal 1,2 mal Stundenlohn (= 336/100), bei Teilzeit anteilig; `none` vor 2015. -/
def schichtzuschlagCent (z : Zeitraum) (stundenlohnCent eigene uebrige geleistet : Nat) : Option Nat :=
  if !giltAb z 2015 1 || uebrige = 0 then none else some (wochenzuschlag 336 stundenlohnCent eigene uebrige geleistet)

/-- Angenommen ist: keine Zeit des Grundwehr-, Ausbildungs- oder ordentlichen Zivildienstes und keine mit
    Urlaubsersatzleistung (§ 21a Abs 2 BUAG, für diese nicht zu entrichten).
    Verordnung § 5: Zuschlag je Beschäftigungswoche für die Abfertigung: 1,5 mal 1,2 mal Stundenlohn (= 180/100), bei Teilzeit anteilig; `none` vor 2022. -/
def abfertigungszuschlagCent (z : Zeitraum) (stundenlohnCent eigene uebrige geleistet : Nat) : Option Nat :=
  if !giltAb z 2022 1 || uebrige = 0 then none else some (wochenzuschlag 180 stundenlohnCent eigene uebrige geleistet)

/-- Befund (§ 13k Abs 1): Von Dezember bis März gibt es keinen Zuschlag für die Winterfeiertage. -/
theorem winter_kein_feiertagszuschlag (z : Zeitraum) (s e u g : Nat) (h : giltAb z 2020 12 = true) (hw : sommer z = false) (hu : u ≠ 0) :
    feiertagszuschlagCent z s e u g = some 0 := by
  simp [feiertagszuschlagCent, h, hw, hu]

/-- § 13k Abs 4: Höherer Stundenlohn, nie kleinerer Wochenzuschlag. -/
theorem wochenzuschlag_monoton (h e u g : Nat) {s s' : Nat} (hs : s ≤ s') : wochenzuschlag h s e u g ≤ wochenzuschlag h s' e u g := by
  unfold wochenzuschlag runde
  apply Nat.div_le_div_right
  have h1 : h * s * massgeblicheStunden e u g ≤ h * s' * massgeblicheStunden e u g :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
  omega

/-- § 13o Abs 1: Mit dem Sommersatz (150 Hundertstel) kommt nie weniger heraus als mit dem Wintersatz (40). -/
theorem ueberbrueckung_sommer_nicht_niedriger (s e u g : Nat) : wochenzuschlag 40 s e u g ≤ wochenzuschlag 150 s e u g := by
  unfold wochenzuschlag runde
  apply Nat.div_le_div_right
  have h1 : 40 * s * massgeblicheStunden e u g ≤ 150 * s * massgeblicheStunden e u g :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega))
  omega

/-- Beispiele (Nicht-Leerheit und Grenzen der Monate): 18 Euro, Vollzeit 39 Stunden: Feiertagszuschlag 28,08 Euro im April und November, nichts im März und Dezember, bei 20 von 39 Stunden 14,40; Überbrückung 27 Euro im Sommer, 7,20 im Winter, im Urlaub nichts;
    Teilzeit 20 von 39 Stunden 13,85 Euro, mit 25 geleisteten Stunden 17,31; Schichturlaub 60,48; Abfertigung 32,40. -/
theorem beispiel_zuschlaege :
    feiertagszuschlagCent ⟨2026, 4⟩ 1800 39 39 39 = some 2808 ∧ feiertagszuschlagCent ⟨2026, 11⟩ 1800 39 39 39 = some 2808 ∧ feiertagszuschlagCent ⟨2026, 3⟩ 1800 39 39 39 = some 0 ∧ feiertagszuschlagCent ⟨2026, 12⟩ 1800 39 39 39 = some 0 ∧
    feiertagszuschlagCent ⟨2020, 11⟩ 1800 39 39 39 = none ∧ feiertagszuschlagCent ⟨2026, 6⟩ 1800 20 39 20 = some 1440 ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 39 39 39 false = some 2700 ∧ ueberbrueckungsZuschlagCent ⟨2026, 1⟩ 1800 39 39 39 false = some 720 ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 39 39 39 true = some 0 ∧ ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 39 20 false = some 1385 ∧
    ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 39 25 false = some 1731 ∧ ueberbrueckungsZuschlagCent ⟨2021, 3⟩ 1800 39 39 39 false = none ∧ ueberbrueckungsZuschlagCent ⟨2026, 6⟩ 1800 20 0 20 false = none ∧
    schichtzuschlagCent ⟨2026, 6⟩ 1800 39 39 39 = some 6048 ∧ schichtzuschlagCent ⟨2014, 12⟩ 1800 39 39 39 = none ∧
    abfertigungszuschlagCent ⟨2022, 1⟩ 1800 39 39 39 = some 3240 ∧ abfertigungszuschlagCent ⟨2021, 12⟩ 1800 39 39 39 = none := by
  decide

end AustrianLawLean.BUAG.Zuschlaege
