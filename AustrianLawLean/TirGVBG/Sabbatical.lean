import AustrianLawLean.TirGVBG.Anfall

/-!
# G-VBG 2012 Tirol: Sabbatical (§ 92a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung zum
31. Dezember 2026, gelesen am 30. Dezember 2026. Fassung: § 92a (`LTI40038525`, seit 1. September 2016).

**§ 92a Abs 1 G-VBG:** „Mit dem Vertragsbediensteten kann auf sein Ansuchen eine Dienstfreistellung für die Dauer von
einem Jahr gegen Kürzung der Bezüge auf 80 v. H. für die Dauer einer Rahmenzeit von fünf Jahren vereinbart werden
(Sabbatical), wenn a) das Dienstverhältnis mindestens fünf Jahre ununterbrochen gedauert hat und b) keine wichtigen
dienstlichen Gründe entgegenstehen.“ „kann erst nach Ableistung einer vierjährigen Dienstleistungszeit angetreten
werden.“

**§ 92a Abs 2:** „Das Sabbatical kann auf Ansuchen des Vertragsbediensteten vorzeitig beendet werden, wenn keine
wichtigen dienstlichen Gründe entgegenstehen.“ „Das Sabbatical endet jedenfalls bei“ Karenzurlaub oder Karenz,
gänzlicher Dienstfreistellung oder Außerdienststellung, Präsenz-, Ausbildungs- oder Zivildienst, unentschuldigter
Abwesenheit, Beschäftigungsverbot oder Änderung des Beschäftigungsausmaßes, „sobald feststeht, dass der jeweilige Anlass
die Dauer eines Monats überschreitet.“

**§ 92a Abs 3:** Eine Betriebsvereinbarung kann „eine Dienstfreistellung in der Dauer von mindestens drei und höchstens
60 Monaten gegen anteilige Kürzung der Bezüge innerhalb einer Rahmenzeit von einem Jahr bis zehn vollen Jahren sowie eine
Freistellung vor Ableistung der gesamten Dienstleistungszeit“ vorsehen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 30. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG § 92a‘ bei VwGH und Justiz, ‚GVBG Tir 2012 § 92a‘ beim LVwG)
gesucht: keine Treffer. Die Entscheidungstexte sind nicht durchsucht.

## Lesarten

* **Zeitpunkt der fünf Jahre:** Abs 1 sagt, wann vereinbart werden kann. Geprüft wird darum der Tag der Vereinbarung, nicht
  der Beginn der Rahmenzeit. Am letzten Tag des fünften Jahres selbst ist das Ergebnis `offen`.
* **Antritt ohne Betriebsvereinbarung:** Die Freistellung dauert ein Jahr, liegt in der Rahmenzeit von fünf Jahren und kann
  erst nach vier Jahren Dienstleistung angetreten werden. Für ununterbrochene Dienstleistung folgt daraus genau der Beginn
  des fünften Jahres; ein späterer Antritt ragt über die Rahmenzeit hinaus. Das ist gefolgert, nicht angeordnet.
* **„Anteilige Kürzung“ (Abs 3):** Anteil der Dienstleistungszeit an der Rahmenzeit. Bei einem Jahr in fünf Jahren sind das
  die 80 v. H. des Abs 1.
* **‚Vollen Jahren‘ (Abs 3):** Ob auch eine Rahmenzeit von zweieinhalb Jahren vereinbart werden darf, sagt der Wortlaut nicht
  deutlich: `offen`.
* **Monatsgrenze (Abs 2):** Endet der Anlass spätestens am Tag vor dem gleichbezeichneten Tag des Folgemonats, so
  überschreitet er einen Monat nicht; endet er nach diesem Tag, so überschreitet er ihn; am gleichbezeichneten Tag selbst
  ist das Ergebnis `offen`.

## Geltungsbeginn

Die Funktionen rechnen die Fassung ab 1. September 2016 (`LTI40038525`); für frühere Tage geben sie `none`. Frühere
Fassungen sind nicht gelesen. Die Fassung wurde nach ihrem ersten Geltungstag kundgemacht (LGBl. Nr. 83/2016) und gilt
rückwirkend; das RIS führt keine frühere Fassung des Paragraphen.

## Befunde

* **Ohne Betriebsvereinbarung sind es vier Jahre Arbeit und dann ein freies Jahr, bei 80 v. H. des Monatsentgelts samt Sonderzahlungen (§ 49b Abs 1)
  (`basis_antritt_genau`, `anteil_basis`).** Voraussetzung ist außerdem, dass das Dienstverhältnis schon fünf Jahre
  ununterbrochen gedauert hat und keine wichtigen dienstlichen Gründe entgegenstehen; einen Anspruch gibt das Gesetz nicht
  („kann“).
* **Zum Beispiel beendet ein Anlass vom 1. bis 31. März 2028, also genau ein Monat, das Sabbatical noch nicht
  (`ein_monat_beendet_nicht`).**

## Nicht modelliert

* Die Bezüge während des Sabbatical stehen in § 49b (`TirGVBG.Anfall`); Urlaubsausmaß und Karenz nach anderen Vorschriften.
-/

-- Modultabelle: § 92a G-VBG 2012 (Tirol): Sabbatical | `basis_antritt_genau`, `anteil_basis`, `ein_monat_beendet_nicht`

namespace AustrianLawLean.TirGVBG.Sabbatical

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab 1. September 2016 rechnet das Modell; davor `none`. -/
def giltAbTag : Datum := ⟨2016, 9, 1⟩

/-- Ab diesem Tag rechnet das Modell. -/
def giltAb (tag : Datum) : Bool := Datum.le giltAbTag tag

/-- § 92a Abs 1 lit a und b: die Voraussetzungen einer Vereinbarung am Tag `tag` bei einem seit `beginn` ununterbrochenen
    Dienstverhältnis. `gruende`: wichtige dienstliche Gründe stehen entgegen. `.ja` heißt nur, dass vereinbart werden
    *kann*; ein Anspruch besteht nicht. Ohne Ansuchen `.nein`.
    @key 20000488/p92a/abs1/satz1
    @key 20000488/p92a/abs1/lita
    @key 20000488/p92a/abs1/litb -/
def voraussetzungen (ansuchen : Bool) (gruende : Wertung) (beginn tag : Datum) : Option Wertung :=
  if !giltAb tag then none
  else
    let fuenf := beginn.plusJahre 5
    let dauer : Wertung :=
      if Datum.le fuenf tag then .ja
      else if Datum.lt tag (Datum.vortag fuenf) then .nein
      else .offen
    some (und (ofBool ansuchen) (und dauer (nicht gruende)))

/-- § 92a Abs 1 letzter Satz ohne Betriebsvereinbarung: Darf die einjährige Freistellung am Tag `antritt` beginnen, wenn die
    fünfjährige Rahmenzeit am `rahmenBeginn` beginnt und durchgehend Dienst geleistet wurde? (Lesart, siehe Kopf.)
    @key 20000488/p92a/abs1/s1 -/
def antrittZulaessig (rahmenBeginn antritt : Datum) : Option Bool :=
  if !giltAb rahmenBeginn then none
  else some (antritt == rahmenBeginn.plusJahre 4)

/-- § 92a Abs 1 und 3: Liegen Freistellung und Rahmenzeit im gesetzlichen Rahmen? `freiBeginn` ist der erste freie Tag,
    `freiNach` der erste Tag nach der Freistellung; ebenso `rahmenBeginn` und `rahmenNach`. `betriebsvereinbarung`: eine
    Betriebsvereinbarung sieht Abweichungen vor; dann nennt das Gesetz nur die Außengrenzen (mindestens 3 und höchstens 60
    Monate frei, Rahmenzeit von einem bis zu zehn vollen Jahren), was sie wirklich erlaubt, steht in ihr. Unmögliche Eingaben
    (Freistellung außerhalb der Rahmenzeit): `none`. Ohne Betriebsvereinbarung beginnt das freie Jahr im fünften Jahr (Abs 1,
    Lesart wie bei `antrittZulaessig`). Eine Rahmenzeit zwischen einem und zehn Jahren, die nicht aus vollen Jahren besteht:
    `.offen`.
    @key 20000488/p92a/abs3 -/
def imGesetzlichenRahmen (betriebsvereinbarung : Bool) (freiBeginn freiNach rahmenBeginn rahmenNach : Datum) :
    Option Wertung :=
  if !giltAb rahmenBeginn || Datum.lt freiBeginn rahmenBeginn || Datum.lt rahmenNach freiNach || Datum.le freiNach freiBeginn
  then none
  else if betriebsvereinbarung then
    let frei := Datum.le (freiBeginn.plusMonate 3) freiNach && Datum.le freiNach (freiBeginn.plusMonate 60)
    let rahmen : Wertung :=
      if (List.range 10).any (fun k => rahmenNach == rahmenBeginn.plusJahre (k + 1)) then .ja
      else if Datum.le (rahmenBeginn.plusJahre 1) rahmenNach && Datum.le rahmenNach (rahmenBeginn.plusJahre 10) then .offen
      else .nein
    some (und (ofBool frei) rahmen)
  else some (ofBool (freiBeginn == rahmenBeginn.plusJahre 4 && freiNach == freiBeginn.plusJahre 1 &&
    rahmenNach == rahmenBeginn.plusJahre 5))

/-- § 92a Abs 1 und 3: der Anteil der Bezüge in der Rahmenzeit (‚anteilige Kürzung‘, Lesart). `frei` und `rahmen` sind die
    Dauer der Freistellung und der Rahmenzeit in derselben Einheit. -/
def bezugsanteil (frei rahmen : Nat) : Option Rat :=
  if rahmen = 0 || rahmen < frei then none
  else some (((rahmen - frei : Nat) : Rat) / (rahmen : Rat))

/-- Die Anlässe des § 92a Abs 2 lit a bis f. -/
inductive Anlass where
  /-- lit a. -/
  | karenzurlaubOderKarenz
  /-- lit b. -/
  | dienstfreistellungOderAusserdienststellung
  /-- lit c. -/
  | praesenzAusbildungZivildienst
  /-- lit d. -/
  | unentschuldigteAbwesenheit
  /-- lit e. -/
  | beschaeftigungsverbot
  /-- lit f. -/
  | aenderungBeschaeftigungsausmass
  deriving DecidableEq, Repr

/-- § 92a Abs 2 Satz 2: Endet das Sabbatical wegen eines Anlasses, der am `beginn` anfängt und voraussichtlich bis
    einschließlich `letzter` dauert? `feststeht`: die Dauer steht fest. Vorher endet es (noch) nicht. Welcher der sechs
    Anlässe vorliegt, ändert nichts: Der Schlussteil gilt für alle.
    @key 20000488/p92a/abs2/satz2
    @key 20000488/p92a/abs2/lita
    @key 20000488/p92a/abs2/litb
    @key 20000488/p92a/abs2/litc
    @key 20000488/p92a/abs2/litd
    @key 20000488/p92a/abs2/lite
    @key 20000488/p92a/abs2/litf
    @key 20000488/p92a/abs2/s1/satz1 -/
def endetWegen (_anlass : Anlass) (feststeht : Bool) (beginn letzter : Datum) : Option Wertung :=
  if !giltAb beginn then none
  else if !feststeht then some .nein
  else
    let gleich := beginn.plusMonate 1
    some (if Datum.lt letzter gleich then .nein else if Datum.lt gleich letzter then .ja else .offen)

/-- § 92a Abs 2 Satz 1: vorzeitige Beendigung auf Ansuchen. `.ja`: sie ist zulässig („kann“), kein Anspruch.
    @key 20000488/p92a/abs2/satz1 -/
def vorzeitigZulaessig (tag : Datum) (ansuchen : Bool) (gruende : Wertung) : Option Wertung :=
  if !giltAb tag then none else some (und (ofBool ansuchen) (nicht gruende))

/-- § 92a Abs 2 letzter Satz: Bleibt die Vereinbarung aufrecht, wenn das privatrechtliche Dienstverhältnis endet?
    Aufgenommen ist nur der genannte Fall (unmittelbar anschließend öffentlich-rechtliches Dienstverhältnis); sonst `none`,
    weil das Gesetz dazu nichts sagt.
    @key 20000488/p92a/abs2/s1/satz2 -/
def bleibtAufrecht (unmittelbarOeffentlichRechtlich : Bool) : Option Bool :=
  if unmittelbarOeffentlichRechtlich then some true else none

/-! ## Sätze -/

/-- Ohne Betriebsvereinbarung kommt bei durchgehendem Dienst nur der Beginn des fünften Jahres als Antritt in Frage. -/
theorem basis_antritt_genau (r a : Datum) (h : giltAb r = true) :
    antrittZulaessig r a = some true ↔ a = r.plusJahre 4 := by
  simp [antrittZulaessig, h]

/-- Zum Beispiel: Rahmenzeit ab 1. Jänner 2027, Freistellung ab 1. Jänner 2031, einen Tag früher nicht. -/
example : antrittZulaessig ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ = some true ∧
    antrittZulaessig ⟨2027, 1, 1⟩ ⟨2030, 12, 31⟩ = some false := by decide +kernel

/-- Die 80 v. H. des Abs 1 sind die anteilige Kürzung bei einem freien Jahr in fünf Jahren. -/
theorem anteil_basis : bezugsanteil 12 60 = some (80 / 100) := by decide +kernel

/-- Derselbe Anteil wie in § 49b Abs 1 (`Anfall.sabbaticalEntgelt`). -/
theorem anteil_wie_paragraph49b (cent : Nat) (t : Datum) (h : Datum.lt t ⟨2019, 1, 1⟩ = false) :
    Anfall.sabbaticalEntgelt t cent = (bezugsanteil 12 60).map (fun a => (cent : Rat) * a) := by
  rw [anteil_basis]
  simp only [Anfall.sabbaticalEntgelt, h, Bool.false_eq_true, ite_false, Option.map_some, Option.some.injEq]
  rw [Rat.div_def, Rat.div_def, Rat.mul_assoc]

example : Anfall.sabbaticalEntgelt ⟨2027, 1, 1⟩ 300000 = some 240000 := by decide +kernel

/-- Die Außengrenzen der Betriebsvereinbarung enthalten den Grundfall: vier Jahre Dienst und ein freies Jahr ab 2031. -/
theorem basis_im_rahmen_der_bv :
    imGesetzlichenRahmen true ⟨2031, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = some .ja ∧
      imGesetzlichenRahmen false ⟨2031, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = some .ja := by decide +kernel

/-- Ein Anlass von genau einem Monat (bis zum Vortag des gleichbezeichneten Tages) beendet das Sabbatical nicht. -/
theorem ein_monat_beendet_nicht : ∀ a : Anlass, endetWegen a true ⟨2028, 3, 1⟩ ⟨2028, 3, 31⟩ = some .nein := by
  intro a; cases a <;> decide +kernel

/-- Grenzfälle der Monatsfrist: ein Tag mehr ist offen, zwei Tage mehr beenden. -/
example : endetWegen .karenzurlaubOderKarenz true ⟨2028, 3, 1⟩ ⟨2028, 4, 1⟩ = some .offen ∧
    endetWegen .karenzurlaubOderKarenz true ⟨2028, 3, 1⟩ ⟨2028, 4, 2⟩ = some .ja ∧
    endetWegen .beschaeftigungsverbot false ⟨2028, 3, 1⟩ ⟨2028, 8, 1⟩ = some .nein := by decide +kernel

/-- Die fünf Jahre Dienstzeit: einen Tag davor offen, zwei Tage davor nein, am Jahrestag ja. -/
example : voraussetzungen true .nein ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    voraussetzungen true .nein ⟨2022, 1, 1⟩ ⟨2026, 12, 31⟩ = some .offen ∧
    voraussetzungen true .nein ⟨2022, 1, 1⟩ ⟨2026, 12, 30⟩ = some .nein ∧
    voraussetzungen false .nein ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    voraussetzungen true .ja ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    voraussetzungen true .nein ⟨2010, 1, 1⟩ ⟨2016, 8, 31⟩ = none := by decide +kernel

example : vorzeitigZulaessig ⟨2028, 1, 1⟩ true .nein = some .ja ∧ vorzeitigZulaessig ⟨2028, 1, 1⟩ true .offen = some .offen ∧
    vorzeitigZulaessig ⟨2028, 1, 1⟩ false .nein = some .nein ∧ bleibtAufrecht true = some true ∧ bleibtAufrecht false = none := by
  decide +kernel

/-- Grenzen mit Betriebsvereinbarung: drei Monate ja, ein Tag weniger nein; 60 Monate ja, ein Tag mehr nein; zehn volle Jahre
    ja, elf nein, zweieinhalb offen. Ohne Betriebsvereinbarung sind sechs Monate und ein freies Jahr gleich zu Beginn nicht
    vorgesehen. -/
example : imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = some .ja ∧
    imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = some .nein ∧
    imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = some .ja ∧
    imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2032, 1, 2⟩ ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = some .nein ∧
    imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2038, 1, 1⟩ = some .nein ∧
    imGesetzlichenRahmen true ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2029, 7, 1⟩ = some .offen ∧
    imGesetzlichenRahmen false ⟨2031, 1, 1⟩ ⟨2031, 7, 1⟩ ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = some .nein ∧
    imGesetzlichenRahmen false ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = some .nein ∧
    imGesetzlichenRahmen false ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = none ∧
    bezugsanteil 6 24 = some (3 / 4) ∧ bezugsanteil 12 0 = none ∧ bezugsanteil 61 60 = none := by decide +kernel

end AustrianLawLean.TirGVBG.Sabbatical
