import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol: Sonderzahlung, Monatsentgelt, Jubiläum, Treueabgeltung, Sterbegeld

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Abfrage vom 27. Dezember 2026. Gilt für
Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Beträge in Cent. Die Höhe von Monatsentgelt, Kinderzulage und
Gehalt ist Eingabe.

**§ 38 (LTI40032224).** Für jedes Kalendervierteljahr „eine Sonderzahlung in der Höhe von 50 v. H. des Monatsentgelts und der
Kinderzulage“ des Auszahlungsmonats; ohne ununterbrochenen Anspruch auf das volle Entgelt „nur der entsprechende Teil“; bei
Beendigung im Monat des Ausscheidens fällig.
**§ 50 (LTI40032236).** Abs 1: Anspruch ab „dem Tag des Dienstantrittes“. Abs 3: endet mit dem Dienstverhältnis; bei Verschulden
des Dienstgebers am Austritt Fortzahlung bis zum Ablauf der Zeit; für die ersten drei Monate „hat die Einrechnung zu unterbleiben“.
Abs 4: für einen Teil des Monats „auf jeden Kalendertag der verhältnismäßige Teil“. Abs 5: gilt für die Kinderzulage.
**§ 65 (LTI40055645, seit 1. September 2026).** „kann“ aus Anlass der Vollendung von 25, 35 und 45 Dienstjahren gewährt werden:
„200 v. H.“, „400 v. H.“ und „100 v. H.“ des Monatsentgelts und der Kinderzulage; die für 45 Jahre auch beim Ausscheiden „nach
einer Dienstzeit von mindestens 40 Jahren“; bei Teilzeit nach dem durchschnittlichen Beschäftigungsausmaß. Die frühere Fassung
(LTI40045377, LTI40041547) hat dieselben Hundertsätze; sie unterscheidet sich in den anrechenbaren Zeiten.
**§ 65a (LTI40053710, seit 1. Jänner 2026).** Wer die Alterspension „nicht zum frühest möglichen Zeitpunkt zur Gänze“ in Anspruch
nimmt und „ein Jahr länger“ bleibt, erhält bei Kündigung durch den Bediensteten oder einvernehmlicher Auflösung 150 v. H. des
Gehalts eines Beamten der Gehaltsstufe 2 der Dienstklasse V, je weiterem Monat 5 v. H. mehr, höchstens 300 v. H.
**§ 99 (LTI40051663, seit 1. Jänner 2025).** Endet das Dienstverhältnis durch Tod, gebührt dem Ehegatten, eingetragenen Partner
oder Lebensgefährten „bzw.“ den Vollwaisen, für deren Unterhalt zu sorgen war, ein Restbetrag auf Monatsentgelt, Kinderzulage und
Sonderzahlung als Sterbegeld. **Frühere Fassung (LTI40032286):** nur Ehegatte und Vollwaisen; nicht modelliert.

**Besondere Gruppen.** Für das Schema Gesundheit und Sozialbetreuung (§ 115) gelten §§ 38, 50, 65, 65a und 99; bei § 65 zählen
nach § 137 die Zeiten bei der Gemeinde (Eingabe `jahre`).

## Geltungsbeginn

§§ 38 und 50 sind seit 1. Jänner 2012 unverändert (`stichtag` davor: `none`). § 65: gelesen sind die Fassungen ab dem Stand
1. Juni 2019; `jubilaeumsProzent` gibt davor `none`. Die Anrechnung der Zeiten nach § 65 Abs 2 ist Eingabe `jahre`; für
Dienstverhältnisse ab dem 1. September 2026 gilt die neue Anrechnung (§ 157 Abs 9). § 65a: `none` vor 2026. § 99: `none` vor 2025.

## Lesarten

* **Ganze Cent:** § 51 Abs 4 (LTI40055644; gleichlautend seit 2012, LTI40032237): Beträge sind „nötigenfalls auf ganze Cent kaufmännisch zu runden“ (`cent`).
* **Basis der Jubiläumszuwendung:** Die Hundertsätze werden auf die Summe aus Monatsentgelt und Kinderzulage angewendet.
* **Anteil nach § 38 Satz 2:** im Verhältnis des zustehenden zum vollen Entgelt (bei ganzen Ausfallstagen nach Kalendertagen).
* **§ 50 Abs 4:** Nenner sind die Kalendertage des Monats.
* **§ 65a, Teilzeit:** § 49 Satz 2; welche Wochendienstzeit maßgeblich ist, ist Eingabe.
* **§ 65a, weitere Monate:** Sie zählen ab dem zwölften Monat nach dem frühestmöglichen Zeitpunkt; unter zwölf Monaten besteht
  kein Anspruch.
* **§ 99, „bzw.“:** Gibt es eine Person der ersten Gruppe und Vollwaisen, ist offen, ob sie nebeneinander stehen.

## Rechtsprechung

* OGH 27. 11. 2012, 8 ObA 67/12d (ECLI:AT:OGH0002:2012:008OBA00067.12D.1127.000), zu § 65 G-VBG 2012 und § 17 G-VBG 2001
  (35-jähriges Dienstjubiläum): Der Dienstgeber darf die Zuwendung trotz „kann“ grundsätzlich nur verweigern, wenn objektive Gründe einen
  Vertrauensverlust rechtfertigen, der den Bediensteten einer Belohnung für treue Dienste unwürdig macht; »Die Gewährung fällt
  daher nicht in das freie Ermessen des Dienstgebers.« (Entscheidungstext, Punkt 5.1).
* RS0038209 (zuletzt 8 ObA 67/12d): »Die Nebengebühren der Jubiläumszuwendung sind nach freiem Ermessen zu gewähren ("Kann").«
  Der Rechtssatz nennt auch den Anspruch aus Gleichbehandlung. Zu § 65 G-VBG folgt das Modell dem jüngeren Entscheidungstext.
* Zu §§ 38, 50, 65a und 99: Suche in den Entscheidungstexten (27. 12. 2026) ohne einschlägigen Treffer.

## Spannungen

### „kann“ gewährt werden, aber kein freies Ermessen
**Art:** Höchstgericht

**Wortlaut:** § 65 Abs 1 G-VBG: „Dem Vertragsbediensteten kann aus Anlass der Vollendung einer Dienstzeit von 25, 35 und 45
Jahren eine Jubiläumszuwendung für treue Dienste gewährt werden.“

**Rechtsprechung:** OGH 8 ObA 67/12d (27. 11. 2012): »Die Gewährung fällt daher nicht in das freie Ermessen des Dienstgebers.«;
RS0038209 nennt dagegen freies Ermessen mit Anspruch nur aus Gleichbehandlung.

**Modell:** `jubilaeumsAnspruch` folgt 8 ObA 67/12d für die Jubiläen 25, 35 und 45 (die Anwendung auf 25 und 45 ist
**Analogie**); für das Ausscheiden nach 40 bis 44 Jahren ist das Ergebnis `offen`, solange keine Unwürdigkeit feststeht.

## Befunde

* **Deckel bei 42 Monaten (`treue_deckel_grenze`):** Ab 42 Monaten späterer Inanspruchnahme steigt die Treueabgeltung nicht mehr (im Beispiel).
* **45 Jahre schon nach 40 (`tir_jubilaeum_45_bei_ausscheiden`).**
* **„kann“ ist kein freies Ermessen (`tir_jubilaeum_anspruch`):** Nach 8 ObA 67/12d darf die Zuwendung zum 35. Jubiläum
  grundsätzlich nur verweigert werden, wenn der Bedienstete ihrer unwürdig ist.

## Nicht modelliert

* Die Höhe des Sterbegelds (der „Restbetrag“ ist nicht näher bestimmt), die Einrechnung anderweitigen Erwerbs der Höhe nach.
* Welche Zeiten vorrückungswirksam oder angerechnet sind (§§ 44 ff; Eingaben von `dienstzeit`).
* § 66 (einmalige Sonderzahlung durch Verordnung der Gemeinde).
-/

-- Modultabelle: §§ 38, 50, 65, 65a, 99 G-VBG 2012 (Tirol), OGH 8 ObA 67/12d | `tir_jubilaeum_anspruch`, `treue_deckel_grenze`, `tir_jubilaeum_45_bei_ausscheiden`

namespace AustrianLawLean.TirGVBG.Zuwendungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 51 Abs 4: `zaehler / nenner` Cent, kaufmännisch auf ganze Cent gerundet. -/
def cent (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-! ## § 38 -/

/-- § 38 Satz 1 und 2: Sonderzahlung für ein Vierteljahr. `bezogen` und `voll`: das für das Vierteljahr zustehende Entgelt und das
bei ununterbrochenem vollem Anspruch zustehende (gleiche Einheit, etwa Cent oder Kalendertage); so zählen auch Zeiten mit
gekürztem Entgelt anteilig. `none` vor 2012.
@key 20000488/p38 -/
def sonderzahlung (stichtag : Datum) (monatsentgelt kinderzulage bezogen voll : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2012, 1, 1⟩ then none
  else some (cent ((monatsentgelt + kinderzulage) * min bezogen voll) (2 * voll))

/-- § 38 Satz 3: Fälligkeitsmonat bei Beendigung ist der Monat des Ausscheidens. -/
def faelligBeiEnde (austritt : Datum) : Nat × Nat := (austritt.jahr, austritt.monat)

/-! ## § 50 -/

/-- § 50 Abs 1, 3, 4: Monatsentgelt für den Monat (`jahr`, `monat`) bei Dienstantritt `antritt`; `ende` ist der letzte
Tag des Anspruchs: das Ende des Dienstverhältnisses, bei Verschulden des Dienstgebers am Austritt (Abs 3 Satz 2) der Tag, bis zu
dem es durch Zeitablauf oder Kündigung hätte dauern müssen. `monatsentgelt` ist bei Teilzeit schon der Teil nach § 49; beim Ersatzanspruch nach Abs 3 Satz 2 nach einem Ende während der
Wiedereingliederungsteilzeit aber das Entgelt ohne diese Vereinbarung (§ 32b Abs 7). Nach Abs 5 gilt dasselbe für die
Kinderzulage (dann ist ihr Betrag einzusetzen). `none`
vor 2012.
@key 20000488/p50/abs1
@key 20000488/p50/abs4
@key 20000488/p50/abs5 -/
def monatsanteil (monatsentgelt jahr monat : Nat) (antritt ende : Datum) : Option Nat :=
  if jahr < 2012 ∨ monat < 1 ∨ 12 < monat then none
  else
    let n := Datum.tageImMonat jahr monat
    let von := if Datum.le antritt ⟨jahr, monat, 1⟩ then 1
      else if antritt.jahr = jahr ∧ antritt.monat = monat then antritt.tag else n + 1
    let bis := if Datum.le ⟨jahr, monat, n⟩ ende then n
      else if ende.jahr = jahr ∧ ende.monat = monat then ende.tag else 0
    some (cent (monatsentgelt * (bis + 1 - von)) n)

/-- § 50 Abs 3 Satz 2 bis 4: Wird anderweitiger Erwerb vom Tag `erwerb` eingerechnet? Nur wenn den Dienstgeber am Austritt ein
Verschulden trifft (`verschulden`) und im Zeitraum der Fortzahlung (nach `austritt` bis `zeitraumEnde`), dort aber nicht in den
ersten drei Monaten. Außerhalb davon regelt der Absatz nichts (`none`). Lesart: Die drei Monate enden mit `austritt` plus drei
Monaten (bei Austritt am 28. Februar also am 28., nicht am 31. Mai).
@key 20000488/p50/abs3 -/
def einrechnung (verschulden : Bool) (austritt zeitraumEnde erwerb : Datum) : Option Bool :=
  if !verschulden || Datum.le erwerb austritt || Datum.lt zeitraumEnde erwerb then none
  else some (Datum.lt (Datum.plusMonate austritt 3) erwerb)

/-- § 50 Abs 2 und 4: Monatsentgelt eines vollen Monats, in dem sich die Höhe am Tag `wirksam` (Tag im Monat) von `alt` auf `neu`
ändert: je Kalendertag der verhältnismäßige Teil. `none` vor 2012 oder wenn `wirksam` nicht in den Monat fällt.
@key 20000488/p50/abs2 -/
def monatMitAenderung (alt neu : Nat) (wirksam : Datum) : Option Nat :=
  let n := Datum.tageImMonat wirksam.jahr wirksam.monat
  if Datum.lt wirksam ⟨2012, 1, 1⟩ ∨ wirksam.tag < 1 ∨ n < wirksam.tag then none
  else some (cent (alt * (wirksam.tag - 1) + neu * (n + 1 - wirksam.tag)) n)

/-! ## § 65 -/

/-- § 65 Abs 1: Hundertsatz der Jubiläumszuwendung bei `jahre` vollendeten Dienstjahren (Zeiten nach Abs 2); `ausscheiden`: Der
Bedienstete scheidet aus dem Dienststand aus. `some 0`: kein Jubiläum. `none` auch beim Ausscheiden mit mehr als 45 Jahren: Ob
dann noch etwas offen ist, wenn zum 45. Jubiläum nicht gezahlt wurde, sagt das Modell nicht. Die Zuwendung „kann“ gewährt werden.
@key 20000488/p65/abs1 -/
def jubilaeumsProzent (monat : Datum) (jahre : Nat) (ausscheiden : Bool) : Option Nat :=
  if Datum.lt monat ⟨2019, 6, 1⟩ || (ausscheiden && decide (45 < jahre)) then none
  else some <|
    if jahre = 25 then 200
    else if jahre = 35 then 400
    else if jahre = 45 then 100
    else if ausscheiden && decide (40 ≤ jahre) && decide (jahre < 45) then 100
    else 0

/-- § 65 Abs 1: Betrag aus Hundertsatz, Monatsentgelt, Kinderzulage und dem Beschäftigungsausmaß in v. H.
(Teilzeit: Durchschnitt des bisherigen Dienstverhältnisses; Vollzeit 100). -/
def jubilaeumsBetrag (prozent monatsentgelt kinderzulage ausmass : Nat) : Nat :=
  cent (prozent * (monatsentgelt + kinderzulage) * ausmass) 10000

/-- § 65 Abs 1 mit OGH 8 ObA 67/12d: Besteht ein Anspruch? `unwuerdig`: objektive Gründe eines Vertrauensverlusts, die den
Bediensteten einer Belohnung für treue Dienste unwürdig machen. `ja` für die Jubiläen 25, 35, 45, wenn das feststehend nicht so
ist (Lesart: die vom OGH mit »grundsätzlich« vorbehaltenen Ausnahmen liegen nicht vor); beim Ausscheiden nach 40 bis 44 Jahren entscheidet die Rechtsprechung nicht. -/
def jubilaeumsAnspruch (monat : Datum) (jahre : Nat) (ausscheiden : Bool) (unwuerdig : Wertung) : Option Wertung :=
  (jubilaeumsProzent monat jahre ausscheiden).map fun p =>
    if p = 0 then .nein
    else if jahre = 25 ∨ jahre = 35 ∨ jahre = 45 then unwuerdig.nicht
    else if unwuerdig = .ja then .nein else .offen

/-- § 65 Abs 2 und 3: Dienstzeit in Monaten aus der vorrückungswirksamen Zeit im Dienstverhältnis (`bestehend`, lit a), den
angerechneten Zeiten nach § 44 Abs 2 (`angerechnet`, lit b) und der Zeit in einem übernommenen Unternehmen (lit c). Besteht
gleichzeitig ein weiteres solches Dienstverhältnis, bleibt von lit b weg, was dort schon für eine Zuwendung zählt
(`dortBeruecksichtigt`). `none` für Dienstverhältnisse vor dem 1. September 2026 (§ 157 Abs 9). Nicht für das Schema
Gesundheit und Sozialbetreuung (§ 115): § 137 schließt § 65 Abs 2 und 3 dort aus.
@key 20000488/p65/abs2
@key 20000488/p65/abs3 -/
def dienstzeit (dienstBeginn : Datum) (bestehend angerechnet uebernommen dortBeruecksichtigt : Nat) (gleichzeitig : Bool) :
    Option Nat :=
  if Datum.lt dienstBeginn ⟨2026, 9, 1⟩ then none
  else some (bestehend + (if gleichzeitig then angerechnet - dortBeruecksichtigt else angerechnet) + uebernommen)

/-- § 65 Abs 4: Ist der Bedienstete nach Erfüllung der Voraussetzung und vor der Auszahlung gestorben, „kann“ an die
versorgungsberechtigten Hinterbliebenen gezahlt werden (`offen`: Ermessen). Sonst regelt Abs 4 nichts (`none`).
@key 20000488/p65/abs4 -/
def anHinterbliebene (erfuellt vorAuszahlungGestorben : Bool) : Option Wertung :=
  if erfuellt && vorAuszahlungGestorben then some .offen else none

/-! ## § 65a -/

/-- § 65a: Hundertsatz der Treueabgeltung: `monate` späterer Inanspruchnahme nach dem frühestmöglichen Zeitpunkt, `verbleib`
Monate längeren Verbleibs im Dienstverhältnis (mindestens ein Jahr),
`durchVbOderEinvernehmen`: Ende durch Kündigung des Bediensteten oder einvernehmliche Auflösung. `none` vor 2026.
@key 20000488/p65a -/
def treueProzent (ende : Datum) (monate verbleib : Nat) (durchVbOderEinvernehmen : Bool) : Option Nat :=
  if Datum.lt ende ⟨2026, 1, 1⟩ then none
  else some (if durchVbOderEinvernehmen && decide (12 ≤ monate) && decide (12 ≤ verbleib) then min 300 (150 + 5 * (monate - 12)) else 0)

/-- § 65a mit § 49 Satz 2: Betrag; `gehaltV2` ist das Gehalt der Gehaltsstufe 2 der Dienstklasse V, bei Teilzeit
gebührt der der Wochendienstzeit (`stunden` von `voll`) entsprechende Teil.
@key 20000488/p49 -/
def treueBetrag (prozent gehaltV2 stunden voll : Nat) : Nat := cent (prozent * gehaltV2 * stunden) (100 * voll)

example : treueBetrag 300 300000 40 40 = 900000 ∧ treueBetrag 300 300000 20 40 = 450000 := by decide

/-! ## § 99 -/

/-- Wer Anspruch auf das Sterbegeld hat. -/
inductive Empfaenger where
  | partner | vollwaisen | offen | niemand
  deriving DecidableEq, Repr

/-- § 99: Empfänger beim Tod. `partner`: Ehegatte, eingetragener Partner oder Lebensgefährte; `waisen`: Vollwaisen, für deren
Unterhalt zu sorgen war. `none` vor 2025.
@key 20000488/p99 -/
def sterbegeld (tod : Datum) (partner waisen : Bool) : Option Empfaenger :=
  if Datum.lt tod ⟨2025, 1, 1⟩ then none
  else some (match partner, waisen with
    | true, false => .partner
    | false, true => .vollwaisen
    | true, true => .offen
    | false, false => .niemand)

/-! ## Sätze -/

/-- Mit durchgehendem Anspruch ist die Sonderzahlung die Hälfte von Monatsentgelt und Kinderzulage. -/
theorem sonderzahlung_voll (s : Datum) (hs : Datum.lt s ⟨2012, 1, 1⟩ = false) (m k t : Nat) (ht : 0 < t) :
    sonderzahlung s m k t t = some ((m + k + 1) / 2) := by
  simp only [sonderzahlung, cent, hs, Bool.false_eq_true, ite_false, Nat.min_self, Option.some.injEq]
  have h1 : 2 * ((m + k) * t) + 2 * t = (m + k + 1) * (2 * t) := by
    rw [Nat.add_mul (m + k) 1 (2 * t), Nat.one_mul, Nat.mul_left_comm]
  rw [h1]
  exact Nat.mul_div_mul_right (m + k + 1) 2 (by omega)

example : sonderzahlung ⟨2026, 12, 1⟩ 300000 20000 92 92 = some 160000 :=
  sonderzahlung_voll _ (by decide) 300000 20000 92 (by decide)
example : sonderzahlung ⟨2026, 9, 1⟩ 300000 20000 46 92 = some 80000 ∧
    sonderzahlung ⟨2026, 9, 1⟩ 300000 20000 100 92 = some 160000 ∧
    sonderzahlung ⟨2011, 12, 1⟩ 300000 20000 92 92 = none := by decide

/-- Dienstantritt am 16. September: die Hälfte des Monats; am 1.: alles; Ende am 15.: die Hälfte. -/
theorem monatsanteil_grenze :
    monatsanteil 300000 2026 9 ⟨2026, 9, 16⟩ ⟨2030, 1, 1⟩ = some 150000 ∧
      monatsanteil 300000 2026 9 ⟨2026, 9, 1⟩ ⟨2030, 1, 1⟩ = some 300000 ∧
      monatsanteil 300000 2026 9 ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ = some 150000 ∧
      monatsanteil 300000 2026 10 ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ = some 0 ∧
      monatsanteil 300000 2026 8 ⟨2026, 9, 1⟩ ⟨2030, 1, 1⟩ = some 0 := by decide +kernel

theorem tir_einrechnung_und_aenderung :
    einrechnung true ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 6, 30⟩ = some false ∧
      einrechnung true ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 7, 1⟩ = some true ∧
      einrechnung false ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 7, 1⟩ = none ∧
      einrechnung true ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = none ∧ cent 5 2 = 3 ∧ cent 7 3 = 2 ∧
      monatMitAenderung 300000 330000 ⟨2026, 9, 16⟩ = some 315000 ∧ monatMitAenderung 300000 330000 ⟨2026, 9, 1⟩ = some 330000 ∧
      monatMitAenderung 300000 330000 ⟨2026, 9, 31⟩ = none ∧ monatMitAenderung 300000 330000 ⟨2011, 9, 1⟩ = none := by
  decide +kernel

theorem tir_dienstzeit_nicht_doppelt :
    dienstzeit ⟨2026, 9, 1⟩ 240 60 12 24 true = some 288 ∧ dienstzeit ⟨2026, 9, 1⟩ 240 60 12 24 false = some 312 ∧
      dienstzeit ⟨2026, 8, 31⟩ 240 60 12 24 true = none ∧ anHinterbliebene true true = some .offen ∧
      anHinterbliebene true false = none ∧ anHinterbliebene false true = none := by decide

/-- Vor 40 Jahren gibt es beim Ausscheiden nichts, ab 40 die Zuwendung für 45 Jahre (ausgewiesen: Werte der Definition). -/
theorem tir_jubilaeum_45_bei_ausscheiden :
    jubilaeumsProzent ⟨2026, 9, 1⟩ 39 true = some 0 ∧ jubilaeumsProzent ⟨2026, 9, 1⟩ 40 true = some 100 ∧
      jubilaeumsProzent ⟨2026, 9, 1⟩ 40 false = some 0 ∧ jubilaeumsProzent ⟨2026, 9, 1⟩ 25 false = some 200 ∧
      jubilaeumsProzent ⟨2026, 9, 1⟩ 35 false = some 400 ∧ jubilaeumsProzent ⟨2026, 9, 1⟩ 45 false = some 100 ∧
      jubilaeumsProzent ⟨2026, 9, 1⟩ 46 true = none ∧ jubilaeumsProzent ⟨2019, 5, 31⟩ 25 false = none := by decide

example : jubilaeumsBetrag 200 300000 20000 100 = 640000 ∧ jubilaeumsBetrag 200 300000 20000 50 = 320000 := by decide

/-- Bei Kündigung durch den Bediensteten: 150 v. H. ab zwölf Monaten, 300 v. H. ab 42. -/
theorem treue_deckel_grenze :
    treueProzent ⟨2026, 1, 1⟩ 11 12 true = some 0 ∧ treueProzent ⟨2026, 1, 1⟩ 12 12 true = some 150 ∧
      treueProzent ⟨2026, 1, 1⟩ 13 12 true = some 155 ∧ treueProzent ⟨2026, 1, 1⟩ 41 41 true = some 295 ∧
      treueProzent ⟨2026, 1, 1⟩ 42 42 true = some 300 ∧ treueProzent ⟨2026, 1, 1⟩ 43 43 true = some 300 ∧
      treueProzent ⟨2026, 1, 1⟩ 50 11 true = some 0 ∧
      treueProzent ⟨2026, 1, 1⟩ 42 42 false = some 0 ∧ treueProzent ⟨2025, 12, 31⟩ 42 42 true = none := by decide

/-- Mehr Monate bringen nie weniger. -/
theorem treue_monoton (e : Datum) (b : Bool) (v m n x y : Nat) (h : m ≤ n) (hx : treueProzent e m v b = some x)
    (hy : treueProzent e n v b = some y) : x ≤ y := by
  unfold treueProzent at hx hy
  split at hx
  · simp at hx
  · rename_i he
    rw [ite_eq_right he] at hy
    simp only [Option.some.injEq] at hx hy
    subst hx hy
    cases b
    · simp
    · simp only [Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
      split <;> split <;> omega

example : 155 ≤ 300 :=
  treue_monoton ⟨2026, 1, 1⟩ true 12 13 50 155 300 (by omega) (by decide) (by decide)

/-- Ohne Unwürdigkeit besteht zum 35. Jubiläum ein Anspruch, mit ihr keiner; beim Ausscheiden nach 40 Jahren ist es offen (ausgewiesen: folgt aus
der Definition). -/
theorem tir_jubilaeum_anspruch :
    jubilaeumsAnspruch ⟨2026, 9, 1⟩ 35 false .nein = some .ja ∧ jubilaeumsAnspruch ⟨2026, 9, 1⟩ 35 false .ja = some .nein ∧
      jubilaeumsAnspruch ⟨2026, 9, 1⟩ 35 false .offen = some .offen ∧ jubilaeumsAnspruch ⟨2026, 9, 1⟩ 40 true .nein = some .offen ∧
      jubilaeumsAnspruch ⟨2026, 9, 1⟩ 40 true .ja = some .nein ∧ jubilaeumsAnspruch ⟨2026, 9, 1⟩ 30 false .nein = some .nein ∧
      jubilaeumsAnspruch ⟨2019, 5, 31⟩ 25 false .nein = none := by decide

theorem sterbegeld_faelle :
    sterbegeld ⟨2025, 1, 1⟩ true false = some .partner ∧ sterbegeld ⟨2025, 1, 1⟩ false true = some .vollwaisen ∧
      sterbegeld ⟨2025, 1, 1⟩ true true = some .offen ∧ sterbegeld ⟨2025, 1, 1⟩ false false = some .niemand ∧
      sterbegeld ⟨2024, 12, 31⟩ true false = none ∧ faelligBeiEnde ⟨2026, 3, 15⟩ = (2026, 3) := by decide

end AustrianLawLean.TirGVBG.Zuwendungen
