import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Herabsetzung der Wochendienstzeit (§§ 31 bis 34)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Abfrage vom 27. Dezember 2026. Gilt für
Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Stunden sind ganze Wochenstunden; `voll` ist das Ausmaß der
Vollbeschäftigung.

**§ 31 (LTI40051645, seit 1. Jänner 2025).** „bis auf 30 v. H. des für die Vollbeschäftigung vorgesehenen
Beschäftigungsausmaßes“ (Abs 1), nur wenn „keine wichtigen dienstlichen Interessen entgegenstehen“; für nicht Vollbeschäftigte nur,
wenn das Ausmaß „nicht erhöht wird“. Abs 2: „ein ganzzahliges Stundenausmaß“. Abs 3: „für die Dauer eines Jahres oder eines
Vielfachen eines Jahres“, insgesamt „fünf Jahre nicht überschreiten“. Abs 4: nicht an einer Dienststelle im Ausland (lit a), während
einer Entsendung (lit b) oder wenn eine Verwendung aus wichtigen dienstlichen Gründen nicht möglich wäre (lit c).
**Frühere Fassungen (LTI40046314, LTI40032217):** 2019 „die Hälfte“ statt 30 v. H.; nicht modelliert.

**§ 32 (LTI40051646, seit 1. Jänner 2025).** Betreuung eines eigenen, Wahl-, Pflege- oder überwiegend unterhaltenen Kindes (Abs 1);
„mindestens drei Monaten, längstens bis zum Ablauf des achten Lebensjahres“ (Abs 2); Kind im Haushalt und Wille zur Selbstbetreuung
(Abs 3); „frühestens drei Monate nach der Stellung des Ansuchens“ (Abs 4); während des Kinderbetreuungsgeldes „auch unter 30 v. H.“
(Abs 5); behindertes Kind mit erhöhter Familienbeihilfe auch über das achte Lebensjahr hinaus (Abs 6); Abs 7: § 31 Abs 1 Satz 2 und
3, Abs 2 und 4 gelten.

**§ 32a (LTI40053706, seit 1. Jänner 2026).** Altersteilzeit „für längstens drei Jahre“ (Abs 1); Abs 1a: „viereinhalb Jahre“ bei Beginn
2026, „vier Jahre“ bei Beginn 2027, „dreieinhalb Jahre“ bei Beginn 2028, wenn mit dem Ende das Regelpensionsalter vollendet wird;
lit c: im Vorjahr voll beschäftigt „oder um nicht mehr als 40 v. H. verringert“. Abs 3: vorzeitiges Ende.
**§ 32b (LTI40043540, seit 4. Jänner 2020).** Wiedereingliederung nach „mindestens sechswöchige ununterbrochene
Dienstverhinderung“: Herabsetzung „um mindestens 25 v. H. und höchstens 50 v. H.“ für ein bis sechs Monate; Dienstverhältnis
ununterbrochen drei Monate; Rest nicht unter 30 v. H.; Rückkehr „frühestens drei Wochen nach der schriftlichen Bekanntgabe“.
**§ 32c (LTI40047869, seit 1. August 2022).** Pflegeteilzeit: Pflegegeld „zumindest der Stufe 3“, bei Demenz oder Minderjährigkeit jede
Stufe; „mindestens einem Monat und längstens drei Monaten“, je Person einmal, nach Erhöhung „um zumindest eine Pflegegeldstufe“ noch
einmal; Rest mindestens 30 v. H.
**§ 32d (LTI40055641, seit 1. September 2026).** Bildungsteilzeit „um mindestens ein Viertel und höchstens die Hälfte“ für vier Monate
bis zwei Jahre nach einem Jahr Dienstverhältnis; in Teilen zu je mindestens vier Monaten innerhalb von vier Jahren; eine neuerliche
„frühestens nach dem Ablauf von vier Jahren ab dem Antritt der letzten“; Wechsel zum Bildungskarenzurlaub mindestens zwei Monate,
höchstens halb so lang wie der nicht ausgeschöpfte Teil.
**§ 32e (LTI40053737, seit 1. Jänner 2026).** Pensionsteilzeit „um mindestens 25 v.H. und höchstens 70 v.H.“; wirksam nur mit Anspruch
auf Teilpension; daneben keine Herabsetzung nach § 32a oder § 32d (Abs 6).
**§ 33 (LTI40041539).** Abs 3: Über die herabgesetzte Zeit hinaus nur, wenn „zur Vermeidung eines Schadens unverzüglich notwendig“ und
niemand mit voller Zeit „zur Verfügung steht“.
**§ 34 (LTI40041540).** Abs 2: Eine Teilzeit nach Mutterschutz- oder Karenzrecht beendet die Herabsetzung nach §§ 31, 32 und 32a.

**Besondere Gruppen.** Für das Schema Gesundheit und Sozialbetreuung (§ 115) ändert § 120 nur, wann nach § 31 Abs 4 lit c ein
Arbeitsplatz der Stellung entspricht (Wertung `verwendbar`).

## Geltungsbeginn

Die Funktionen mit `stichtag` oder `beginn` geben vor dem Beginn der gelesenen Fassung `none` (§ 33, LTI40041539: seit 1. Jänner 2019).
`abweichendZulaessig`, `verlaengerungZulaessig`, `pflegeBeendbar`, `bildungUnwirksam` und `aenderungVereinbar` rechnen ohne Datum
die geltende Fassung. Frühere
Fassungen sind nicht modelliert. § 155: Auf vor dem 1. Jänner 2026 begonnene
Altersteilzeit ist § 32a Abs 1 und 3 in der alten Fassung weiter anzuwenden (`none`). Art. 9 Abs 3 LGBl. Nr. 62/2025 (Entgeltausgleich)
und § 157 Abs 8 betreffen ältere Vereinbarungen.

## Lesarten

* **Grenzen:** „bis auf 30 v. H.“ und „nicht unterschritten“ heißt: genau 30 v. H. ist zulässig. Die Grenzen der §§ 32b, 32d und
  32e („mindestens“, „höchstens“) sind einschließlich und beziehen sich auf das Ausmaß vor der Herabsetzung (§ 32b: „seiner“
  Wochendienstzeit), bei § 32d ebenso, bei § 32e auf die Vollbeschäftigung (so der Text).
* **§ 32 Abs 2:** Der Ablauf des achten Lebensjahres ist der Ablauf des Tages vor dem achten Geburtstag.
* **§ 32 Abs 6:** Er weicht von Abs 2 und 3 ab. Ob beim behinderten Kind die Mindestdauer von drei Monaten und der Wille zur
  Selbstbetreuung entfallen, ist `offen`.
* **§ 32a Abs 3 letzter Satz:** „spätestens ein Jahr nach Erfüllung … bzw. mit der Erfüllung“ der Korridorpension: der frühere Tag.
* **Drei Monate Dienstverhältnis (§ 32b), ein Jahr (§ 32d):** bis zum Tag vor dem Beginn vollendet.

## Rechtsprechung

Suche in den Entscheidungstexten der Justiz (RIS, 27. 12. 2026): ‚G-VBG 2012 Teilzeit Herabsetzung Wochendienstzeit‘ und
‚G-VBG 2012 Altersteilzeit‘ je 0 Treffer.

## Befunde

* **Herabsetzung zur Kinderbetreuung unter 30 v. H. nur mit Kinderbetreuungsgeld (`tir_unter_30_nur_mit_kbg`).**
* **Altersteilzeit wird jährlich kürzer (`atz_hoechstdauer_faellt`):** Die verlängerte Höchstdauer sinkt von 54 Monaten (Beginn
  2026) auf 36 (ab 2029).

## Nicht modelliert

* § 30a Abs 2 und § 31 Abs 1 Satz 3 (Verhältnis zu sonstiger Teilzeit), § 31 Abs 3 Satz 3 (welche früheren Zeiten zählen: in
  `bisherMonate`); die Berechnung des nach § 34 Abs 3 gewahrten Rests (Eingaben
  `bruchteil`, `bisherMonate`).
* Inhalt der Vereinbarungen (§ 32a Abs 2, § 32b Abs 2 Satz 1, § 32d Abs 2, § 32e Abs 2), Lage der Dienstzeit (§ 32b Abs 2 Satz 2,
  3 und 5, § 33 Abs 1), § 32b Abs 7, § 33 Abs 2.
* Ob wichtige dienstliche Interessen entgegenstehen, ob eine Maßnahme zur Verwendung passt: Wertungen.
-/

-- Modultabelle: §§ 31 bis 34 G-VBG 2012 (Tirol) | `tir_unter_30_nur_mit_kbg`, `atz_hoechstdauer_faellt`, `pflege_grenze`

namespace AustrianLawLean.TirGVBG.Herabsetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Die verbleibende Wochendienstzeit beträgt mindestens 30 v. H. der Vollbeschäftigung. -/
def mindestens30 (voll neu : Nat) : Bool := decide (30 * voll ≤ 100 * neu)

/-! ## § 31: aus beliebigem Anlass -/

/-- Angaben zum Ansuchen nach § 31. -/
structure Beliebig where
  voll : Nat
  bisher : Nat
  neu : Nat
  /-- Beantragte Dauer in Monaten. -/
  monate : Nat
  /-- Bisher verbrauchte Monate der Herabsetzung nach § 31 (Abs 3, auch aus früheren Dienstverhältnissen). -/
  bisherMonate : Nat
  /-- § 34 Abs 3: gewahrter Bruchteil eines Jahres in Monaten aus einer verkürzten Herabsetzung; 0, wenn keiner. -/
  bruchteil : Nat
  /-- Abs 4 lit a oder b. -/
  ausland : Bool
  /-- Abs 1: Wichtige dienstliche Interessen stehen nicht entgegen. -/
  keinInteresse : Wertung := .offen
  /-- Abs 4 lit c: Eine Verwendung bleibt möglich. -/
  verwendbar : Wertung := .offen

/-- § 31: Besteht der Anspruch auf die Vereinbarung? `none` vor 2025.
@key 20000488/p31/abs1
@key 20000488/p31/abs2
@key 20000488/p31/abs3
@key 20000488/p31/abs4
@key 20000488/p34/abs3 -/
def beliebig (stichtag : Datum) (b : Beliebig) : Option Wertung :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else
    let fest := decide (b.neu < b.bisher) && mindestens30 b.voll b.neu && decide (0 < b.monate) &&
      (decide (b.monate % 12 = 0) || decide (b.monate % 12 = b.bruchteil)) &&
      decide (b.bisherMonate + b.monate ≤ 60) && !b.ausland
    some (Wertung.und (Wertung.ofBool fest) (Wertung.und b.keinInteresse b.verwendbar))

/-! ## § 32: Betreuung eines Kindes -/

/-- Angaben zum Ansuchen nach § 32. `kindart`: § 32 Abs 1 lit a bis c liegt vor. -/
structure Kind where
  voll : Nat
  bisher : Nat
  neu : Nat
  kindart : Bool
  imHaushalt : Bool
  selbstBetreuen : Bool
  /-- Anspruch auf Kinderbetreuungsgeld während der beantragten Dauer. -/
  kbg : Bool
  /-- Behindertes Kind mit erhöhter Familienbeihilfe. -/
  behindert : Bool
  geburt : Datum
  antrag : Datum
  /-- Letzter Tag der Herabsetzung. -/
  ende : Datum
  /-- § 31 Abs 4 lit a oder b (über § 32 Abs 7). -/
  ausland : Bool
  /-- § 31 Abs 4 lit c: Eine Verwendung bleibt möglich. -/
  verwendbar : Wertung := .offen

/-- § 32 Abs 2: letzter Tag des achten Lebensjahres. -/
def letzterTag8 (geburt : Datum) : Datum := Datum.vortag (Datum.plusJahre geburt 8)

/-- § 32: Anspruch auf die Herabsetzung mit Beginn `stichtag`. `none` vor 2025. Die wichtigen Interessen des § 31 Abs 1 Satz 1 stehen
nicht im Verweis des Abs 7; es gilt § 31 Abs 4 (`ausland`; lit c als Wertung `verwendbar`). Abs 5 weicht nur von Abs 1 und 2 ab,
die Bedingungen des Abs 3 gelten auch während des Kinderbetreuungsgeldes.
@key 20000488/p32/abs1
@key 20000488/p32/abs2
@key 20000488/p32/abs3
@key 20000488/p32/abs4
@key 20000488/p32/abs5
@key 20000488/p32/abs6
@key 20000488/p32/abs7 -/
def kind (stichtag : Datum) (k : Kind) : Option Wertung :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else
    let grund := k.kindart && k.imHaushalt && decide (k.neu < k.bisher) && !k.ausland &&
      Datum.le (Datum.plusMonate k.antrag 3) stichtag && Datum.le stichtag k.ende
    let hoehe := k.kbg || mindestens30 k.voll k.neu
    let dauerKurz := Datum.lt k.ende (Datum.vortag (Datum.plusMonate stichtag 3))
    let zuLang := Datum.lt (letzterTag8 k.geburt) k.ende
    let dauer : Wertung :=
      if k.behindert then
        if !k.selbstBetreuen then .offen else if !k.kbg && dauerKurz then .offen else .ja
      else Wertung.ofBool (k.selbstBetreuen && (k.kbg || (!dauerKurz && !zuLang)))
    some (Wertung.und (Wertung.ofBool (grund && hoehe)) (Wertung.und dauer k.verwendbar))

/-! ## § 32a: Altersteilzeit -/

/-- § 32a Abs 1 und 1a: Höchstdauer in Monaten bei Beginn `beginn`. `regelalter`: Mit dem Ende wird das Regelpensionsalter
vollendet (Voraussetzung des Abs 1a). `none` vor 2026.
@key 20000488/p32a/abs1/lita
@key 20000488/p32a/abs1a
@nicht-modelliert 20000488/p32a/abs2: Inhalt der Vereinbarung; der Text nennt keine Folge eines fehlenden Punkts. -/
def hoechstdauerMonate (beginn : Datum) (regelalter : Bool) : Option Nat :=
  if Datum.lt beginn ⟨2026, 1, 1⟩ then none
  else some <|
    if regelalter = false then 36
    else if beginn.jahr = 2026 then 54
    else if beginn.jahr = 2027 then 48
    else if beginn.jahr = 2028 then 42
    else 36

/-- § 32a Abs 1 lit a bis e. -/
structure Alter where
  voll : Nat
  neu : Nat
  /-- Wochenstunden im Jahr vor dem Beginn. -/
  vorjahr : Nat
  monate : Nat
  /-- lit a: Mit dem beabsichtigten Ende sind die Voraussetzungen der Korridorpension erfüllt. -/
  korridor : Bool
  /-- Mit dem beabsichtigten Ende wird das Regelpensionsalter vollendet. -/
  regelalter : Bool
  /-- lit b: Voraussetzungen nach § 27 Abs 2 Z 1 und 2 iVm § 82 Abs 8 AlVG. -/
  alvg : Bool
  /-- lit d: Die Gemeinde hat Anspruch auf Altersteilzeitgeld. -/
  atzGeld : Bool
  /-- § 32e Abs 6: Es läuft eine Pensionsteilzeit. -/
  pensionsteilzeit : Bool
  keinInteresse : Wertung := .offen

/-- § 32a Abs 1, 1a: Kann die Altersteilzeit vereinbart werden? Abs 1a gilt nur mit Regelpensionsalter; die Korridorpension allein
reicht für längstens 36 Monate. `none` vor 2026.
@key 20000488/p32a/abs1 -/
def altersteilzeit (beginn : Datum) (a : Alter) : Option Wertung :=
  (hoechstdauerMonate beginn a.regelalter).map fun max =>
    let fest := decide (a.neu < a.vorjahr) && mindestens30 a.voll a.neu && decide (60 * a.voll ≤ 100 * a.vorjahr) &&
      decide (0 < a.monate) && decide (a.monate ≤ max) && (a.korridor || a.regelalter) && a.alvg && a.atzGeld && !a.pensionsteilzeit
    Wertung.und (Wertung.ofBool fest) a.keinInteresse

/-- § 32a Abs 3 Satz 1: Endet die Altersteilzeit vorzeitig? `bezug`: Bezug einer Alterspension oder eines Ruhegenusses (lit a),
`anspruch`: Anspruchsvoraussetzungen dafür erfüllt (lit b), aber nicht für die vorzeitige Alterspension wegen langer
Versicherungsdauer (die Satz 2 aufschiebt), `regelalter` (lit c). `verlaengert`: Vereinbarung nach Abs 1a; sie endet
nicht wegen lit b. Für die vorzeitige Alterspension wegen langer Versicherungsdauer siehe `spaetestensEnde`; wie sich Satz 2 zu
Abs 1a verhält, sagt der Text nicht. `beginn`: Beginn der Altersteilzeit; `none` vor 2026 (§ 155: alte Fassung).
@key 20000488/p32a/abs3 -/
def endetVorzeitig (beginn : Datum) (bezug anspruch regelalter verlaengert : Bool) : Option Bool :=
  if Datum.lt beginn ⟨2026, 1, 1⟩ then none
  else some (bezug || regelalter || (anspruch && !verlaengert))

/-- § 32a Abs 3 Satz 2: letzter Zeitpunkt des Endes, wenn die vorzeitige Alterspension wegen langer Versicherungsdauer an
`erfuellt` offensteht und die Korridorpension an `korridor` (Lesart: der frühere Tag). `none` für vor 2026 begonnene
Altersteilzeit (§ 155). -/
def spaetestensEnde (beginn erfuellt korridor : Datum) : Option Datum :=
  if Datum.lt beginn ⟨2026, 1, 1⟩ then none
  else
    let jahr := Datum.plusJahre erfuellt 1
    some (if Datum.lt korridor jahr then korridor else jahr)

/-! ## § 32b: Wiedereingliederungsteilzeit -/

/-- Angaben zu § 32b Abs 1. -/
structure Wiedereingliederung where
  voll : Nat
  bisher : Nat
  neu : Nat
  monate : Nat
  /-- Kalendertage der ununterbrochenen Dienstverhinderung. -/
  verhinderungTage : Nat
  dienstBeginn : Datum
  /-- lit b bis d: Bestätigung, Beratung (oder Zustimmung der Arbeitsmedizin) und Wiedereingliederungsplan. -/
  unterlagen : Bool
  /-- lit f: Entgelt über der Geringfügigkeitsgrenze. -/
  ueberGeringfuegig : Bool
  /-- lit g: keine aufrechte Altersteilzeit. -/
  ohneAtz : Bool
  /-- Abs 1: Die Vereinbarung wird schriftlich getroffen. -/
  schriftlich : Bool

/-- § 32b Abs 1: Kann die Wiedereingliederungsteilzeit ab `beginn` vereinbart werden? `none` vor dem 4. Jänner 2020.
@key 20000488/p32b/abs1 -/
def wiedereingliederung (beginn : Datum) (w : Wiedereingliederung) : Option Bool :=
  if Datum.lt beginn ⟨2020, 1, 4⟩ then none
  else some (decide (42 ≤ w.verhinderungTage) && Datum.le (Datum.plusMonate w.dienstBeginn 3) beginn &&
    decide (25 * w.bisher ≤ 100 * (w.bisher - w.neu)) && decide (100 * (w.bisher - w.neu) ≤ 50 * w.bisher) &&
    mindestens30 w.voll w.neu && decide (1 ≤ w.monate) && decide (w.monate ≤ 6) && w.unterlagen && w.ueberGeringfuegig &&
    w.ohneAtz && w.schriftlich)

/-- § 32b Abs 3, nur die Wochengrenze: In einer Woche weicht die Dienstzeit höchstens um zehn Prozent vom vereinbarten Ausmaß ab.
Den Durchschnitt prüft `verteilungZulaessig`.
@nicht-modelliert 20000488/p32b/abs2/satz1: Inhalt der Vereinbarung ohne genannte Rechtsfolge.
@nicht-modelliert 20000488/p32b/abs2/satz2-3: Abwägung der Interessen und unveränderter Arbeitsplatz; Vorgaben ohne genannte Folge.
@nicht-modelliert 20000488/p32b/abs2/satz5: ausnahmsloses Verbot ohne Voraussetzungen (keine Änderung der Lage auf Verlangen). -/
def wocheZulaessig (vereinbart woche : Nat) : Bool :=
  decide (10 * woche ≤ 11 * vereinbart) && decide (9 * vereinbart ≤ 10 * woche)

/-- § 32b Abs 3: Ist die ungleichmäßige Verteilung der vereinbarten Dienstzeit zulässig? `wochen` sind die Wochenstunden des
mehrwöchigen Durchrechnungszeitraums innerhalb des Kalendermonats (Lesart: die eingegebenen Wochen sind dieser Zeitraum). Jede
Woche hält `wocheZulaessig` ein, und der Durchschnitt ist genau das vereinbarte Ausmaß. `false` heißt: Abs 3 erlaubt diese
Verteilung nicht (Lesart: Abs 3 ist die Ausnahme von der gleichmäßigen Verteilung). `none` bei weniger als zwei Wochen.
@key 20000488/p32b/abs3 -/
def verteilungZulaessig (vereinbart : Nat) (wochen : List Nat) : Option Bool :=
  if wochen.length < 2 then none
  else some (wochen.all (wocheZulaessig vereinbart) && decide (wochen.foldl (· + ·) 0 = wochen.length * vereinbart))

/-- § 32b Abs 5 Satz 3: Verlängerung nur nach ausgeschöpfter Höchstdauer, wenn aus ärztlicher Sicht weiterhin zweckmäßig
(`zweckmaessig`), einmal, für ein bis drei Monate und schriftlich.
@key 20000488/p32b/abs5/satz3 -/
def verlaengerungZulaessig (ausgeschoepft bereitsVerlaengert schriftlich : Bool) (monate : Nat) (zweckmaessig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (ausgeschoepft && !bereitsVerlaengert && schriftlich && decide (1 ≤ monate) && decide (monate ≤ 3)))
    zweckmaessig

/-- § 32b Abs 4: Abweichende Monate. `stunden` sind die Wochenstunden je Monat. Kein Monat unter 30 v. H. (ob der eigenen Zeit
`bisher` oder der Vollbeschäftigung `voll`, ist eine Lesart: dazwischen `offen`); der Durchschnitt nicht unter der Hälfte von
`bisher`, sonst `nein`; liegt er über drei Vierteln, ist offen, ob er den „Rahmen für die Herabsetzung“ unterschreitet.
@key 20000488/p32b/abs4/satz1 -/
def abweichendZulaessig (voll bisher : Nat) (stunden : List Nat) : Wertung :=
  let summe := stunden.foldl (· + ·) 0
  let n := stunden.length
  let monat : Wertung := if stunden.all (fun h => decide (30 * voll ≤ 100 * h)) then .ja
    else if stunden.all (fun h => decide (30 * bisher ≤ 100 * h)) then .offen else .nein
  let schnitt : Wertung := if n = 0 ∨ 2 * summe < n * bisher then .nein
    else if 3 * n * bisher < 4 * summe then .offen else .ja
  Wertung.und monat schnitt

/-- § 32b Abs 4 Satz 2: Monatsentgelt bei abweichenden Monaten nach dem durchschnittlich vereinbarten Ausmaß; `entgelt` gehört zu
`bisher` Wochenstunden; auf ganze Cent kaufmännisch gerundet (§ 51 Abs 4). `none` ohne Monate.
@key 20000488/p32b/abs4/satz2 -/
def durchschnittsEntgelt (entgelt bisher : Nat) (stunden : List Nat) : Option Nat :=
  let nenner := stunden.length * bisher
  if nenner = 0 then none else some ((2 * (entgelt * stunden.foldl (· + ·) 0) + nenner) / (2 * nenner))

/-- § 32b Abs 4 Satz 3: Übergenüsse aus einer vorzeitigen Beendigung „können nicht zurückgefordert werden“. Zu anderen Übergenüssen
sagt der Satz nichts (`none`).
@key 20000488/p32b/abs4/satz3 -/
def uebergenussRueckforderbar (ausVorzeitigerBeendigung : Bool) : Option Bool :=
  if ausVorzeitigerBeendigung then some false else none

/-- § 32b Abs 5 Satz 1: Kann am `antritt` begonnen werden? Frühestens am Tag nach Zustellung der Mitteilung über das
Wiedereingliederungsgeld, spätestens ein Monat nach Ende des Anlassfalls. Ob sich dieses Höchstende wie nach § 903 ABGB verschiebt, ist offen: zwischen dem
rechnerischen und dem verschobenen Tag `offen`. `none` vor dem 4. Jänner 2020.
@key 20000488/p32b/abs5/satz1 -/
def antrittZulaessig (antritt zustellung anlassEnde : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt antritt ⟨2020, 1, 4⟩ then none
  else
    let ende := Datum.plusMonate anlassEnde 1
    let rechtzeitig : Wertung := if Datum.le antritt ende then .ja
      else Wertung.und .offen ((Regel.ende Regel.zivilrecht k ende.toTag).rechtzeitig antritt.toTag)
    some (Wertung.und (Wertung.ofBool (Datum.lt zustellung antritt)) rechtzeitig)

/-- § 32b Abs 5 Satz 2: Nach dem Antritt darf die Vereinbarung höchstens zweimal geändert werden.
@key 20000488/p32b/abs5/satz2
@nicht-modelliert 20000488/p32b/abs7: Bemessungsgrundlage des Ersatzanspruchs nach § 50 Abs 3 ist das Entgelt ohne die
Vereinbarung; welcher Betrag einzusetzen ist, steckt in der Eingabe `monatsentgelt` dort. -/
def weitereAenderung (bisherige : Nat) : Bool := decide (bisherige < 2)

/-- § 32b Abs 6 Satz 2: frühester Tag der Rückkehr nach der schriftlichen Bekanntgabe.
@key 20000488/p32b/abs6 -/
def fruehesteRueckkehr (bekanntgabe : Datum) : Datum := Datum.plusTage bekanntgabe 21

/-! ## § 32c: Pflegeteilzeit -/

/-- Angaben zu § 32c. `stufe` 0: kein Pflegegeld. -/
structure Pflege where
  voll : Nat
  /-- Wochenstunden vor der Herabsetzung. -/
  bisher : Nat
  neu : Nat
  nahAngehoerig : Bool
  stufe : Nat
  /-- Demenziell erkrankt oder minderjährig. -/
  dementOderMinderjaehrig : Bool
  monate : Nat
  /-- Bisherige Pflegeteilzeiten für diese Person. -/
  schonMal : Nat
  /-- Pflegestufe beim letzten Antrag. -/
  stufeDamals : Nat
  keinInteresse : Wertung := .offen

/-- § 32c Abs 1 bis 3: Anspruch auf Pflegeteilzeit ab `stichtag`. `none` vor dem 1. August 2022.
@key 20000488/p32c/abs1
@key 20000488/p32c/abs2
@key 20000488/p32c/abs3 -/
def pflege (stichtag : Datum) (p : Pflege) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 8, 1⟩ then none
  else
    let person := p.nahAngehoerig && (decide (3 ≤ p.stufe) || (p.dementOderMinderjaehrig && decide (1 ≤ p.stufe)))
    let einmal := decide (p.schonMal = 0) || (decide (p.schonMal = 1) && decide (p.stufeDamals + 1 ≤ p.stufe))
    let fest := person && einmal && decide (1 ≤ p.monate) && decide (p.monate ≤ 3) && mindestens30 p.voll p.neu &&
      decide (p.neu < p.bisher)
    some (Wertung.und (Wertung.ofBool fest) p.keinInteresse)

/-- § 32c Abs 5: Auf Ansuchen kann die Pflegeteilzeit vorzeitig beendet werden, wenn die Person stationär aufgenommen wird (lit a),
nicht nur vorübergehend von anderen betreut wird (lit b) oder stirbt (lit c). Ohne diese Gründe regelt Abs 5 nichts (`none`).
@key 20000488/p32c/abs5 -/
def pflegeBeendbar (stationaer anderePerson tod : Bool) : Option Bool :=
  if stationaer || anderePerson || tod then some true else none

/-! ## § 32d: Bildungsteilzeit -/

/-- Angaben zu § 32d. -/
structure Bildung where
  voll : Nat
  bisher : Nat
  neu : Nat
  monate : Nat
  dienstBeginn : Datum
  /-- lit c: Ausmaß in den sechs Monaten davor unverändert. -/
  unveraendert : Bool
  /-- lit d: Bezüge davor und währenddessen über der Geringfügigkeitsgrenze. -/
  ueberGeringfuegig : Bool
  /-- Antritt der letzten Bildungsteilzeit, falls es eine gab. -/
  letzterAntritt : Option Datum
  /-- § 32e Abs 6: Es läuft eine Pensionsteilzeit. -/
  pensionsteilzeit : Bool
  /-- Abs 1: Die Vereinbarung wird schriftlich getroffen. -/
  schriftlich : Bool
  /-- lit b: Die Weiterbildung passt zur Tätigkeit oder zu einem besonderen Bedarf. -/
  passend : Wertung := .offen
  keinInteresse : Wertung := .offen

/-- § 32d Abs 1, 3 und 6: Kann eine neue Bildungsteilzeit ab `beginn` vereinbart werden? Abs 6 stellt auf das Vereinbaren ab;
das Modell prüft den Beginn (Lesart: Vereinbarung und Beginn fallen zusammen). Vier Jahre ab Antritt am 1. September 2026
lässt das Modell einen neuen Beginn ab dem 1. September 2030 zu (Lesart; bei Ende erst mit dem gleichbezeichneten Tag wäre es
der 2. September). Teile einer laufenden Rahmenfrist rechnet
`teileZulaessig`. `none` vor dem 1. September 2026.
@key 20000488/p32d/abs1
@key 20000488/p32d/abs3
@key 20000488/p32d/abs6
@nicht-modelliert 20000488/p32d/abs2: Inhalt der Vereinbarung ohne genannte Rechtsfolge. -/
def bildungsteilzeit (beginn : Datum) (b : Bildung) : Option Wertung :=
  if Datum.lt beginn ⟨2026, 9, 1⟩ then none
  else
    let neueErst := match b.letzterAntritt with
      | none => true
      | some l => Datum.le (Datum.plusJahre l 4) beginn
    let fest := neueErst && decide (25 * b.bisher ≤ 100 * (b.bisher - b.neu)) &&
      decide (100 * (b.bisher - b.neu) ≤ 50 * b.bisher) && mindestens30 b.voll b.neu && decide (4 ≤ b.monate) &&
      decide (b.monate ≤ 24) && Datum.le (Datum.plusJahre b.dienstBeginn 1) beginn && b.unveraendert && b.ueberGeringfuegig &&
      !b.pensionsteilzeit && b.schriftlich
    some (Wertung.und (Wertung.ofBool fest) (Wertung.und b.passend b.keinInteresse))

/-- § 32d Abs 5: Teile (Monate) mit je mindestens vier Monaten, zusammen höchstens 24, der letzte endet binnen vier Jahren ab dem
Antritt des ersten (`letztesEnde` ist sein letzter Tag).
@key 20000488/p32d/abs5 -/
def teileZulaessig (teile : List Nat) (erster letztesEnde : Datum) : Bool :=
  teile.all (decide <| 4 ≤ ·) && decide (teile.foldl (· + ·) 0 ≤ 24) &&
    Datum.lt letztesEnde (Datum.plusJahre erster 4)

/-- § 32d Abs 7: Wechsel zum Bildungskarenzurlaub für `karenz` Monate, wenn `genutzt` Monate Bildungsteilzeit verbraucht sind;
nur einmal (`schonGewechselt`) und innerhalb der restlichen Rahmenfrist (`rahmenRest` Monate).
@key 20000488/p32d/abs7 -/
def karenzWechselZulaessig (genutzt karenz rahmenRest : Nat) (schonGewechselt : Bool) : Bool :=
  decide (genutzt < 24) && decide (2 ≤ karenz) && decide (2 * karenz ≤ 24 - genutzt) && decide (karenz ≤ rahmenRest) &&
    !schonGewechselt

/-- § 32d Abs 8 mit § 85 Abs 2: Für die Dauer eines Beschäftigungsverbots oder Karenzurlaubs nach Mutterschutz- oder
Elternkarenzrecht, eines Präsenz-, Ausbildungs- oder Zivildienstes ist die Vereinbarung unwirksam.
@key 20000488/p32d/abs8 -/
def bildungUnwirksam (beschaeftigungsverbot karenz wehrdienst zivildienst : Bool) : Bool :=
  beschaeftigungsverbot || karenz || wehrdienst || zivildienst

/-! ## § 32e: Pensionsteilzeit, § 34 Abs 2 -/

/-- § 32e Abs 1, 3, 4 und 6. `anderes`: Es läuft eine Herabsetzung nach § 32a oder § 32d. `none` vor 2026.
@key 20000488/p32e/abs1
@key 20000488/p32e/abs3
@key 20000488/p32e/abs4
@key 20000488/p32e/abs6
@nicht-modelliert 20000488/p32e/abs2: Inhalt der Vereinbarung ohne genannte Rechtsfolge. -/
def pensionsteilzeit (beginn : Datum) (voll bisher neu : Nat) (teilpension anderes : Bool) (keinInteresse : Wertung) :
    Option Wertung :=
  if Datum.lt beginn ⟨2026, 1, 1⟩ then none
  else
    let fest := decide (0 < neu) && decide (25 * voll ≤ 100 * (bisher - neu)) && decide (100 * (bisher - neu) ≤ 70 * voll) &&
      teilpension && !anderes
    some (Wertung.und (Wertung.ofBool fest) keinInteresse)

/-- Die Arten der Herabsetzung nach § 30a Abs 1. -/
inductive Art where
  | beliebig | kind | alter | wiedereingliederung | pflege | bildung | pension
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Die Elternteilzeit beendet die Herabsetzung nach §§ 31, 32 und 32a; zu den anderen sagt der Text nichts (`none`).
@key 20000488/p34/abs2 -/
def durchElternteilzeitBeendet : Art → Option Bool
  | .beliebig | .kind | .alter => some true
  | .wiedereingliederung | .pflege | .bildung | .pension => none

/-- Darf über die herabgesetzte Zeit hinaus zum Dienst herangezogen werden? Wiedereingliederung: nie (§ 32b Abs 2 Satz 4). Sonst nur,
wenn die Leistung zur Vermeidung eines Schadens unverzüglich notwendig ist (`schaden`) und niemand mit voller Zeit zur Verfügung
steht (`vollerVerfuegbar`): §§ 32c Abs 4, 32d Abs 4, 32e Abs 5, für §§ 31, 32, 32a § 33 Abs 3. „Nur“ nennt eine notwendige
Bedingung: Fehlt sie, `nein`; ist sie erfüllt, `offen`, nicht `ja`. `ganzeStunden`: Es geht um das
Überschreiten nach § 33 Abs 2, um das ganze Stundenausmaß nicht zu unterschreiten; für §§ 31, 32, 32a geht das vor („Abgesehen
vom Fall des Abs. 2“), für die anderen ist das Verhältnis offen. `none` vor der gelesenen Fassung: § 33 ab 2019, sonst ab dem Beginn der
jeweiligen Bestimmung (§§ 32b bis 32e).
@key 20000488/p32b/abs2/satz4
@key 20000488/p32c/abs4
@key 20000488/p32d/abs4
@key 20000488/p32e/abs5
@key 20000488/p33/abs3
@nicht-modelliert 20000488/p33/abs1: Rücksicht bei der Lage der Dienstzeit; Abwägung ohne genannte Folge.
@key 20000488/p33/abs2 -/
def mehrdienstZulaessig (stichtag : Datum) (art : Art) (ganzeStunden schaden vollerVerfuegbar : Wertung) :
    Option Wertung :=
  let ab : Datum := match art with
    | .beliebig | .kind | .alter => ⟨2019, 1, 1⟩
    | .wiedereingliederung => ⟨2020, 1, 4⟩
    | .pflege => ⟨2022, 8, 1⟩
    | .bildung => ⟨2026, 9, 1⟩
    | .pension => ⟨2026, 1, 1⟩
  if Datum.lt stichtag ab then none
  else
    let grund : Wertung := match art with
      | .wiedereingliederung => .nein
      | _ => Wertung.und schaden vollerVerfuegbar.nicht
    let grenze : Wertung := if grund = .nein then .nein else .offen
    some (match art with
      | .beliebig | .kind | .alter => Wertung.oder ganzeStunden grenze
      | _ => if ganzeStunden = .nein then grenze else .offen)

/-- § 34 Abs 1: Kann die Änderung des Ausmaßes oder die vorzeitige Beendigung vereinbart werden? Nur für §§ 31, 32 und 32a und nur,
wenn keine wichtigen dienstlichen Interessen entgegenstehen; `ja` heißt: Sie „kann“ vereinbart werden, ein Anspruch ist es nicht.
@key 20000488/p34/abs1 -/
def aenderungVereinbar (art : Art) (keinInteresse : Wertung) : Option Wertung :=
  match art with
  | .beliebig | .kind | .alter => some keinInteresse
  | .wiedereingliederung | .pflege | .bildung | .pension => none

/-! ## Sätze -/

/-- Ohne Kinderbetreuungsgeld führt eine Herabsetzung unter 30 v. H. nie zu einem Anspruch (ausgewiesen: folgt aus der
Definition). -/
theorem tir_unter_30_nur_mit_kbg (s : Datum) (k : Kind) (w : Wertung) (hk : k.kbg = false)
    (h30 : mindestens30 k.voll k.neu = false) (h : kind s k = some w) : w = .nein := by
  unfold kind at h
  split at h
  · simp at h
  · simp only [hk, h30, Bool.false_or, Bool.and_false, Option.some.injEq, Wertung.ofBool] at h
    rw [← h]
    simp [Wertung.und]
    <;> cases k.verwendbar <;> rfl

/-- Die verlängerte Höchstdauer wird von Jahr zu Jahr kürzer und endet bei der Grundregel (ausgewiesen: Werte der
Definition). -/
theorem atz_hoechstdauer_faellt :
    hoechstdauerMonate ⟨2025, 12, 31⟩ true = none ∧ hoechstdauerMonate ⟨2026, 1, 1⟩ true = some 54 ∧
      hoechstdauerMonate ⟨2026, 12, 31⟩ true = some 54 ∧ hoechstdauerMonate ⟨2027, 1, 1⟩ true = some 48 ∧
      hoechstdauerMonate ⟨2028, 12, 31⟩ true = some 42 ∧ hoechstdauerMonate ⟨2029, 1, 1⟩ true = some 36 ∧
      hoechstdauerMonate ⟨2026, 6, 1⟩ false = some 36 := by decide

/-- Ohne Regelpensionsalter bleibt es ab 2026 bei 36 Monaten. -/
theorem atz_ohne_regelalter (b : Datum) (h : Datum.lt b ⟨2026, 1, 1⟩ = false) : hoechstdauerMonate b false = some 36 := by
  simp [hoechstdauerMonate, h]

/-- Die Höchstdauer liegt nie unter 36 Monaten und nie über 54. -/
theorem atz_rahmen (b : Datum) (r : Bool) (m : Nat) (h : hoechstdauerMonate b r = some m) : 36 ≤ m ∧ m ≤ 54 := by
  unfold hoechstdauerMonate at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    subst h
    split <;> (try split) <;> (try split) <;> (try split) <;> omega

example : hoechstdauerMonate ⟨2027, 3, 1⟩ false = some 36 := atz_ohne_regelalter _ (by decide)
example : 36 ≤ 48 ∧ 48 ≤ 54 := atz_rahmen ⟨2027, 3, 1⟩ true 48 (by decide)

/-- Stufe 3 genügt, Stufe 2 nur bei Demenz oder Minderjährigkeit. -/
def musterPflege : Pflege :=
  { voll := 40, bisher := 40, neu := 20, nahAngehoerig := true, stufe := 3, dementOderMinderjaehrig := false, monate := 3, schonMal := 0,
    stufeDamals := 0, keinInteresse := .ja }

theorem pflege_grenze :
    pflege ⟨2026, 1, 1⟩ musterPflege = some .ja ∧ pflege ⟨2026, 1, 1⟩ { musterPflege with stufe := 2 } = some .nein ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with stufe := 2, dementOderMinderjaehrig := true } = some .ja ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with monate := 4 } = some .nein ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with neu := 12 } = some .ja ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with neu := 11 } = some .nein ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with schonMal := 1, stufeDamals := 3 } = some .nein ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with schonMal := 1, stufeDamals := 3, stufe := 4 } = some .ja ∧
      pflege ⟨2026, 1, 1⟩ { musterPflege with bisher := 20 } = some .nein ∧
      pflege ⟨2022, 7, 31⟩ musterPflege = none := by decide

def musterBeliebig : Beliebig :=
  { voll := 40, bisher := 40, neu := 12, monate := 12, bisherMonate := 48, bruchteil := 0, ausland := false, keinInteresse := .ja,
    verwendbar := .ja }

/-- 12 von 40 Stunden sind 30 v. H.; nach vier Jahren ist noch ein Jahr offen. -/
theorem beliebig_grenze :
    beliebig ⟨2025, 1, 1⟩ musterBeliebig = some .ja ∧ beliebig ⟨2025, 1, 1⟩ { musterBeliebig with neu := 11 } = some .nein ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with monate := 24 } = some .nein ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with monate := 6 } = some .nein ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with monate := 6, bruchteil := 6 } = some .ja ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with keinInteresse := .offen } = some .offen ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with bisherMonate := 42, bruchteil := 6, monate := 24 } = some .nein ∧
      beliebig ⟨2025, 1, 1⟩ { musterBeliebig with bisherMonate := 42, bruchteil := 6, monate := 18 } = some .ja ∧
      beliebig ⟨2024, 12, 31⟩ musterBeliebig = none := by decide

def musterKind : Kind :=
  { voll := 40, bisher := 40, neu := 20, kindart := true, imHaushalt := true, selbstBetreuen := true, kbg := false,
    behindert := false, geburt := ⟨2020, 5, 10⟩, antrag := ⟨2026, 1, 1⟩, ende := ⟨2028, 5, 9⟩, ausland := false, verwendbar := .ja }

/-- Bis zum Tag vor dem achten Geburtstag, frühestens drei Monate nach dem Ansuchen. -/
theorem tir_kind_grenze :
    letzterTag8 ⟨2020, 5, 10⟩ = ⟨2028, 5, 9⟩ ∧ kind ⟨2026, 4, 1⟩ musterKind = some .ja ∧
      kind ⟨2026, 3, 31⟩ musterKind = some .nein ∧ kind ⟨2026, 4, 1⟩ { musterKind with ende := ⟨2028, 5, 10⟩ } = some .nein ∧
      kind ⟨2026, 4, 1⟩ { musterKind with ende := ⟨2026, 6, 30⟩ } = some .ja ∧
      kind ⟨2026, 4, 1⟩ { musterKind with ende := ⟨2026, 6, 29⟩ } = some .nein ∧
      kind ⟨2026, 4, 1⟩ { musterKind with neu := 8 } = some .nein ∧
      kind ⟨2026, 4, 1⟩ { musterKind with neu := 8, kbg := true } = some .ja ∧
      kind ⟨2026, 4, 1⟩ { musterKind with behindert := true, ende := ⟨2032, 1, 1⟩ } = some .ja ∧
      kind ⟨2026, 4, 1⟩ { musterKind with behindert := true, selbstBetreuen := false } = some .offen ∧
      kind ⟨2026, 4, 1⟩ { musterKind with kbg := true, selbstBetreuen := false } = some .nein ∧
      kind ⟨2026, 4, 1⟩ { musterKind with kbg := true, ende := ⟨2029, 1, 1⟩ } = some .ja ∧
      kind ⟨2026, 4, 1⟩ { musterKind with ausland := true } = some .nein := by decide +kernel

def musterAlter : Alter :=
  { voll := 40, neu := 20, vorjahr := 40, monate := 54, korridor := false, regelalter := true, alvg := true, atzGeld := true,
    pensionsteilzeit := false, keinInteresse := .ja }

theorem atz_grenze :
    altersteilzeit ⟨2026, 3, 1⟩ musterAlter = some .ja ∧ altersteilzeit ⟨2027, 3, 1⟩ musterAlter = some .nein ∧
      altersteilzeit ⟨2026, 3, 1⟩ { musterAlter with regelalter := false, korridor := true } = some .nein ∧
      altersteilzeit ⟨2026, 3, 1⟩ { musterAlter with regelalter := false, korridor := true, monate := 36 } = some .ja ∧
      altersteilzeit ⟨2026, 3, 1⟩ { musterAlter with vorjahr := 24 } = some .ja ∧
      altersteilzeit ⟨2026, 3, 1⟩ { musterAlter with vorjahr := 23 } = some .nein ∧
      altersteilzeit ⟨2025, 3, 1⟩ musterAlter = none ∧
      altersteilzeit ⟨2026, 3, 1⟩ { musterAlter with pensionsteilzeit := true } = some .nein := by decide

theorem atz_ende :
    endetVorzeitig ⟨2026, 1, 1⟩ false true false false = some true ∧
      endetVorzeitig ⟨2026, 1, 1⟩ false true false true = some false ∧
      endetVorzeitig ⟨2026, 1, 1⟩ false false true true = some true ∧
      endetVorzeitig ⟨2026, 1, 1⟩ false false false false = some false ∧
      endetVorzeitig ⟨2025, 12, 31⟩ false true false false = none ∧
      spaetestensEnde ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = some ⟨2027, 1, 1⟩ ∧
      spaetestensEnde ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ = some ⟨2027, 3, 1⟩ ∧
      spaetestensEnde ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ = none := by decide

def musterWieder : Wiedereingliederung :=
  { voll := 40, bisher := 40, neu := 20, monate := 6, verhinderungTage := 42, dienstBeginn := ⟨2026, 1, 1⟩, unterlagen := true,
    ueberGeringfuegig := true, ohneAtz := true, schriftlich := true }

theorem wiedereingliederung_grenze :
    wiedereingliederung ⟨2026, 4, 1⟩ musterWieder = some true ∧ wiedereingliederung ⟨2026, 3, 31⟩ musterWieder = some false ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with verhinderungTage := 41 } = some false ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with neu := 30 } = some true ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with neu := 31 } = some false ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with neu := 19 } = some false ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with monate := 7 } = some false ∧
      wocheZulaessig 20 22 = true ∧ wocheZulaessig 20 23 = false ∧ wocheZulaessig 20 18 = true ∧ wocheZulaessig 20 17 = false ∧
      wiedereingliederung ⟨2026, 4, 1⟩ { musterWieder with schriftlich := false } = some false ∧
      verteilungZulaessig 20 [22, 18] = some true ∧ verteilungZulaessig 20 [22, 22] = some false ∧
      verteilungZulaessig 20 [23, 17] = some false ∧ verteilungZulaessig 20 [20] = none ∧
      verlaengerungZulaessig true false true 3 .ja = .ja ∧ verlaengerungZulaessig true false true 4 .ja = .nein ∧
      verlaengerungZulaessig true false true 1 .ja = .ja ∧ verlaengerungZulaessig true false true 0 .ja = .nein ∧
      verlaengerungZulaessig false false true 2 .ja = .nein ∧ verlaengerungZulaessig true false false 2 .ja = .nein ∧
      verlaengerungZulaessig true false true 2 .offen = .offen ∧ fruehesteRueckkehr ⟨2026, 3, 1⟩ = ⟨2026, 3, 22⟩ := by decide +kernel

def musterBildung : Bildung :=
  { voll := 40, bisher := 40, neu := 30, monate := 24, dienstBeginn := ⟨2025, 9, 1⟩, unveraendert := true,
    ueberGeringfuegig := true, letzterAntritt := none, pensionsteilzeit := false, schriftlich := true, passend := .ja,
    keinInteresse := .ja }

theorem bildung_grenze :
    bildungsteilzeit ⟨2026, 9, 1⟩ musterBildung = some .ja ∧ bildungsteilzeit ⟨2026, 8, 31⟩ musterBildung = none ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with pensionsteilzeit := true } = some .nein ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with schriftlich := false } = some .nein ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with neu := 31 } = some .nein ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with neu := 20 } = some .ja ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with neu := 19 } = some .nein ∧
      bildungsteilzeit ⟨2026, 9, 1⟩ { musterBildung with dienstBeginn := ⟨2025, 9, 2⟩ } = some .nein ∧
      bildungsteilzeit ⟨2030, 9, 1⟩ { musterBildung with letzterAntritt := some ⟨2026, 9, 1⟩ } = some .ja ∧
      bildungsteilzeit ⟨2030, 8, 31⟩ { musterBildung with letzterAntritt := some ⟨2026, 9, 1⟩ } = some .nein ∧
      teileZulaessig [4, 20] ⟨2026, 9, 1⟩ ⟨2030, 8, 31⟩ = true ∧ teileZulaessig [4, 21] ⟨2026, 9, 1⟩ ⟨2030, 8, 31⟩ = false ∧
      teileZulaessig [3] ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ = false ∧ teileZulaessig [4] ⟨2026, 9, 1⟩ ⟨2030, 9, 1⟩ = false ∧
      karenzWechselZulaessig 20 2 24 false = true ∧ karenzWechselZulaessig 20 3 24 false = false ∧
      karenzWechselZulaessig 22 1 24 false = false ∧ karenzWechselZulaessig 20 2 1 false = false ∧
      karenzWechselZulaessig 20 2 24 true = false := by
  decide +kernel

theorem pension_grenze :
    pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 30 true false .ja = some .ja ∧
      pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 31 true false .ja = some .nein ∧
      pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 12 true false .ja = some .ja ∧
      pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 11 true false .ja = some .nein ∧
      pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 20 false false .ja = some .nein ∧
      pensionsteilzeit ⟨2026, 1, 1⟩ 40 40 20 true true .ja = some .nein ∧
      pensionsteilzeit ⟨2025, 12, 31⟩ 40 40 20 true false .ja = none ∧
      durchElternteilzeitBeendet .kind = some true ∧ durchElternteilzeitBeendet .pflege = none := by decide

theorem tir_mehrdienst :
    mehrdienstZulaessig ⟨2026, 1, 1⟩ .wiedereingliederung .nein .ja .nein = some .nein ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .pflege .nein .ja .nein = some .offen ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .pflege .nein .nein .nein = some .nein ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .kind .nein .ja .ja = some .nein ∧
      mehrdienstZulaessig ⟨2026, 9, 1⟩ .bildung .nein .nein .nein = some .nein ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .alter .nein .offen .nein = some .offen ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .alter .ja .nein .ja = some .ja ∧
      mehrdienstZulaessig ⟨2026, 1, 1⟩ .pflege .ja .nein .ja = some .offen ∧
      mehrdienstZulaessig ⟨2018, 12, 31⟩ .alter .nein .ja .nein = none ∧
      mehrdienstZulaessig ⟨2026, 8, 31⟩ .bildung .nein .ja .nein = none ∧
      mehrdienstZulaessig ⟨2025, 12, 31⟩ .pension .nein .ja .nein = none := by decide

theorem tir_wiedereingliederung_monate :
    abweichendZulaessig 40 40 [20, 28, 30] = .ja ∧ abweichendZulaessig 40 40 [12, 28, 30] = .ja ∧
      abweichendZulaessig 40 40 [11, 30, 30] = .nein ∧ abweichendZulaessig 40 20 [8, 14, 14] = .offen ∧
      abweichendZulaessig 40 40 [19, 20, 20] = .nein ∧ abweichendZulaessig 40 40 [30, 31, 30] = .offen ∧
      abweichendZulaessig 40 40 [] = .nein ∧ durchschnittsEntgelt 300000 40 [20, 30] = some 187500 ∧ durchschnittsEntgelt 300000 40 [] = none ∧
      uebergenussRueckforderbar true = some false ∧ uebergenussRueckforderbar false = none ∧
      weitereAenderung 1 = true ∧ weitereAenderung 2 = false := by decide

theorem tir_antritt_und_enden :
    antrittZulaessig ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ = some .ja ∧
      antrittZulaessig ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ = some .nein ∧
      antrittZulaessig ⟨2026, 4, 2⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ = some .nein ∧
      antrittZulaessig ⟨2026, 4, 7⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 5⟩ = some .offen ∧
      antrittZulaessig ⟨2019, 4, 2⟩ ⟨2019, 3, 10⟩ ⟨2019, 3, 1⟩ = none ∧
      pflegeBeendbar false false true = some true ∧ pflegeBeendbar false false false = none ∧
      bildungUnwirksam false false false true = true ∧ bildungUnwirksam false false false false = false ∧
      aenderungVereinbar .kind .ja = some .ja ∧ aenderungVereinbar .kind .offen = some .offen ∧ aenderungVereinbar .alter .nein = some .nein ∧
      aenderungVereinbar .pflege .ja = none := by decide +kernel

end AustrianLawLean.TirGVBG.Herabsetzung
