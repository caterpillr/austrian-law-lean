import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Anfall, Auszahlung und Verjährung des Bezugs (§§ 84, 86, 87)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026. Die Dokumentnummern stehen unten beim Geltungsbeginn.

**§ 84 Gem-VBG.** Abs 1: „Der Anspruch auf den Monatsbezug beginnt mit dem Tag des Dienstantritts.“ Abs 3: „Der Anspruch auf den
Monatsbezug endet mit der Beendigung des Dienstverhältnisses.“ Trifft die Gemeinde ein Verschulden am vorzeitigen Austritt, bleiben
die Ansprüche, „Für die ersten drei Monate dieses Zeitraums hat die Einrechnung zu unterbleiben.“ Abs 4: „Gebührt der Monatsbezug nur
für einen Teil des Monats oder ändert sich im Lauf des Monats die Höhe des Monatsbezugs, entfällt auf jeden Kalendertag ein
Dreißigstel des entsprechenden Monatsbezugs.“

**§ 86 Gem-VBG.** Abs 1: „am 15. jedes Monats oder, wenn dieser Tag kein Arbeitstag ist, am vorhergehenden Arbeitstag für den
laufenden Kalendermonat, spätestens aber am Ende des Dienstverhältnisses auszuzahlen.“ Abs 2: Sonderzahlungen am 15. März, 15. Juni, 15. September und 15. November. Abs 3: „Beträge ab
einschließlich 0,5 Cent aufzurunden“.

**§ 87 Gem-VBG.** Abs 1: „Der Anspruch auf Leistungen nach diesem Gesetz verjährt, wenn er nicht innerhalb von drei Jahren geltend
gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden ist.“
Abs 2: Rückforderung von Übergenüssen „nach drei Jahren ab ihrer Entrichtung“. Abs 5: Ohne Klage „innerhalb von drei Monaten“ nach
einer endgültigen abschlägigen Entscheidung oder, wenn die Gemeinde „binnen zwölf Monaten keine endgültige Entscheidung trifft“, nach
Ablauf dieser Frist „gilt die Unterbrechung als nicht eingetreten.“

## Geltungsbeginn

Das RIS führt von den §§ 84 (LSB40003652), 86 (LSB40003654) und 87 (LSB40003655) nur die Fassung seit dem 1. Jänner 2002. Die
Funktionen zum Austritt, zur Auszahlung und zur Verjährung geben für Tage vor diesem Tag `none`.

## Lesarten

* **Teilmonat (§ 84 Abs 4):** Ein voller Kalendermonat ist kein „Teil des Monats“; das Dreißigstel gilt nur für Teile. Ein Teil von
  30 oder 31 Tagen ergibt höchstens den vollen Monatsbezug.
* **Arbeitstag (§ 86 Abs 1):** Samstag, Sonntag und gesetzliche Feiertage sind keine Arbeitstage; ob der Karfreitag einer ist, ist
  offen (`auszahlungstag` gibt dann `none`).
* **Verjährung:** Das Ende einer Frist, bis zu der geltend gemacht werden muss, rückt nach dem Europäischen Fristenübereinkommen vom
  Samstag, Sonntag oder Feiertag auf den nächsten Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`); ob das bei dieser Verjährung
  gilt, sagt das Gesetz nicht. Hemmung und Unterbrechung nach §§ 1494, 1496, 1497 ABGB sind nicht gerechnet.

## Rechtsprechung

Zu „Gem-VBG“ fand die Suche am 28. Dezember 2026 keinen Treffer (Justiz, VwGH, LVwG).

## Befunde

* Wer im Februar ab dem 2. beschäftigt ist (27 Tage in 2027), bekommt 27 Dreißigstel, also weniger als 28/28 (`februar_dreissigstel`).
* Die Sonderzahlung für das vierte Quartal ist am 15. November fällig, nicht am 15. Dezember (`sonderzahlungstag`).

## Nicht modelliert

* Die vorzeitige Auszahlung aus organisatorischen Gründen (§ 86 Abs 1 Satz 2).
* Die Höhe des Monatsbezugs und der Sonderzahlung, § 84 Abs 2, § 86 Abs 2 letzter Satz und Abs 4, § 87 Abs 3 (was trotz Verjährung
  geleistet wurde, kann nicht zurückgefordert werden), Abs 4 (Hemmung), §§ 85 und 88.
-/

-- Modultabelle: §§ 84, 86, 87 Gem-VBG (Salzburg): Teilmonat, Auszahlungstag, Verjährung | `teilbezug_le`, `februar_dreissigstel`

namespace AustrianLawLean.SbgGVBG.Bezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender rueckVerschiebeP)
open AustrianLawLean.AVG.Fristen (maxVerschiebung)

/-- § 84 Abs 4 mit § 86 Abs 3: Bezug in Cent für `tage` Kalendertage eines Teilmonats, je Tag ein Dreißigstel, kaufmännisch
gerundet, höchstens der volle Monatsbezug. -/
def teilbezugCent (monatCent tage : Nat) : Nat := min monatCent ((monatCent * tage * 2 + 30) / 60)

example : teilbezugCent 300000 15 = 150000 := by decide
example : teilbezugCent 300000 30 = 300000 := by decide
example : teilbezugCent 300000 31 = 300000 := by decide
/-- Rundung: ein Dreißigstel von 1,00 € sind 3,33 Cent. -/
example : teilbezugCent 100 1 = 3 := by decide
example : teilbezugCent 45 1 = 2 := by decide

theorem februar_dreissigstel : teilbezugCent 300000 27 = 270000 ∧ teilbezugCent 300000 27 < 300000 := by decide

/-- Ein Teilmonat bringt nie mehr als den vollen Monatsbezug. -/
theorem teilbezug_le (monatCent tage : Nat) : teilbezugCent monatCent tage ≤ monatCent := Nat.min_le_left _ _

example : teilbezugCent 250000 31 ≤ 250000 := teilbezug_le 250000 31

/-- § 84 Abs 3: Bezug in Cent im `monatImZeitraum`-ten Monat (gezählt ab 1) nach einem vorzeitigen Austritt. `gemeindeVerschuldet`:
Trifft die Gemeinde ein Verschulden? `zeitraumMonate`: Monate bis zum
Ablauf der Vertragszeit oder bis zum Ende bei ordnungsmäßiger Kündigung; danach 0. `stichtag`: Tag des Austritts. `anrechnungCent`: was erspart, erworben oder absichtlich versäumt wurde. -/
def bezugNachAustritt (stichtag : Datum) (gemeindeVerschuldet : Wertung) (monatImZeitraum zeitraumMonate monatCent anrechnungCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ ∨ monatImZeitraum = 0 then none else
  if zeitraumMonate < monatImZeitraum then some 0 else
  match gemeindeVerschuldet with
  | .nein => some 0
  | .ja => some (if monatImZeitraum ≤ 3 then monatCent else monatCent - anrechnungCent)
  | .offen => none

example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 3 6 300000 100000 = some 300000 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 4 6 300000 100000 = some 200000 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 4 6 300000 400000 = some 0 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .nein 1 6 300000 0 = some 0 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .offen 1 6 300000 0 = none := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 6 6 300000 0 = some 300000 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 7 6 300000 0 = some 0 := by decide +kernel
example : bezugNachAustritt ⟨2027, 1, 1⟩ .ja 0 6 300000 0 = none := by decide +kernel

/-- § 86 Abs 1 und 2: Auszahlungstag für den Fälligkeitstag `soll`: der Tag selbst oder der vorhergehende Arbeitstag. `none`, wenn
es auf die Einordnung des Karfreitags ankommt. -/
def auszahlungstag (soll : Datum) : Option Datum :=
  let k := argKalender .offen
  let ohne := rueckVerschiebeP (Regel.art5.frei k false) maxVerschiebung soll.toTag
  let mit := rueckVerschiebeP (Regel.art5.frei k true) maxVerschiebung soll.toTag
  if ohne = mit then some (Datum.ofTag ohne) else none

/-- § 86 Abs 1: Der Monatsbezug ist am 15. fällig, spätestens aber am Ende des Dienstverhältnisses (`ende`, `none`: läuft). -/
def monatsauszahlung (jahr monat : Nat) (ende : Option Datum) : Option Datum :=
  if jahr < 2002 then none else
  (auszahlungstag ⟨jahr, monat, 15⟩).map fun t =>
    match ende with
    | some e => if Datum.lt e t then e else t
    | none => t

/-- § 86 Abs 2: Auszahlungstag der Sonderzahlung des `quartal`s (1 bis 4); `none` sonst. -/
def sonderzahlungstag (jahr quartal : Nat) : Option Datum :=
  if Datum.lt ⟨jahr, 12, 31⟩ ⟨2002, 1, 1⟩ then none else
  match quartal with
  | 1 => auszahlungstag ⟨jahr, 3, 15⟩
  | 2 => auszahlungstag ⟨jahr, 6, 15⟩
  | 3 => auszahlungstag ⟨jahr, 9, 15⟩
  | 4 => auszahlungstag ⟨jahr, 11, 15⟩
  | _ => none

/-- 15. Jänner 2027 (Freitag) und 15. Mai 2027 (Samstag: Freitag, 14.). -/
example : monatsauszahlung 2027 1 none = some ⟨2027, 1, 15⟩ := by decide +kernel
example : monatsauszahlung 2027 5 none = some ⟨2027, 5, 14⟩ := by decide +kernel
/-- 15. August 2027 ist ein Sonntag und Feiertag: Freitag, 13. -/
example : monatsauszahlung 2027 8 none = some ⟨2027, 8, 13⟩ := by decide +kernel
/-- Der 15. April 2022 war Karfreitag: offen. -/
example : monatsauszahlung 2022 4 none = none := by decide +kernel
example : monatsauszahlung 2027 1 (some ⟨2027, 1, 8⟩) = some ⟨2027, 1, 8⟩ := by decide +kernel
example : monatsauszahlung 2027 1 (some ⟨2027, 1, 31⟩) = some ⟨2027, 1, 15⟩ := by decide +kernel
/-- Die vierte Sonderzahlung ist im November. -/
example : sonderzahlungstag 2027 4 = some ⟨2027, 11, 15⟩ := by decide +kernel
example : sonderzahlungstag 2027 2 = some ⟨2027, 6, 15⟩ := by decide +kernel
example : sonderzahlungstag 2027 5 = none := by decide +kernel

/-- § 87 Abs 1 und 2: Ist ein am `geltend` geltend gemachter Anspruch (oder eine Rückforderung) noch nicht verjährt? `ereignis`
ist der Tag, an dem die Leistung erbracht wurde bzw. der Aufwand entstand oder der Übergenuss entrichtet wurde. Ohne Hemmung und
Unterbrechung; `none` vor dem 1. Jänner 2002. -/
def nichtVerjaehrt (ereignis geltend : Datum) : Option Wertung :=
  if Datum.lt ereignis ⟨2002, 1, 1⟩ then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (Datum.plusJahre ereignis 3).toTag).rechtzeitig geltend.toTag)

/-- Der 15. März 2030 ist ein Freitag. -/
example : nichtVerjaehrt ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩ = some .ja := by decide +kernel
example : nichtVerjaehrt ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ = some .nein := by decide +kernel
/-- Der 16. März 2030 ist ein Samstag: Das Ende rückt auf Montag, den 18. März. -/
example : nichtVerjaehrt ⟨2027, 3, 16⟩ ⟨2030, 3, 18⟩ = some .ja := by decide +kernel
example : nichtVerjaehrt ⟨2027, 3, 16⟩ ⟨2030, 3, 19⟩ = some .nein := by decide +kernel
example : nichtVerjaehrt ⟨2001, 3, 16⟩ ⟨2002, 3, 19⟩ = none := by decide +kernel

/-- § 87 Abs 5: Gilt die durch schriftliche Geltendmachung am `geltend` bewirkte Unterbrechung? `stichtag`: heute; ohne Klage ist
das Ergebnis `offen`, solange noch fristgerecht geklagt werden kann. `ablehnung`: Zugang einer
endgültigen abschlägigen Entscheidung (`none`: keine); `klage`: Tag der Klage (`none`: keine). Ergebnis: Unterbrechung gilt (`ja`)
oder gilt als nicht eingetreten (`nein`). Kommt die Entscheidung erst nach Ablauf der zwölf Monate, lässt der Text offen, ab wann
die drei Monate laufen: Beide Beginne werden gerechnet, `none`, wenn sie verschieden ausgehen. -/
def unterbrechungGilt (geltend : Datum) (ablehnung klage : Option Datum) (stichtag : Datum) : Option Wertung :=
  let zwoelf := Datum.plusMonate geltend 12
  if Datum.lt geltend ⟨2002, 1, 1⟩ then none else
  let frist := fun (b : Datum) => Regel.zivilrecht.ende (argKalender .offen) (Datum.plusMonate b 3).toTag
  match klage with
  | none =>
    -- der spätere mögliche Beginn: die Ablehnung, sonst der Ablauf der zwölf Monate
    let beginn := ablehnung.getD zwoelf
    some (if (frist beginn).rechtzeitig stichtag.toTag = .nein then .nein else .offen)
  | some t =>
    let ab := fun (b : Datum) => (frist b).rechtzeitig t.toTag
    match ablehnung with
    | some a =>
      if Datum.le a zwoelf then some (ab a)
      else if ab zwoelf = ab a then some (ab a) else none
    | none => some (ab zwoelf)

/-- Ablehnung am 15. Jänner 2027: Klage bis 15. April 2027 (Donnerstag). -/
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 1, 15⟩) (some ⟨2027, 4, 15⟩) ⟨2028, 12, 31⟩ = some .ja := by decide +kernel
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 1, 15⟩) (some ⟨2027, 4, 16⟩) ⟨2028, 12, 31⟩ = some .nein := by decide +kernel
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 1, 15⟩) none ⟨2028, 12, 31⟩ = some .nein := by decide +kernel
/-- Ohne Klage: solange die Frist läuft, offen; danach nicht eingetreten. -/
example : unterbrechungGilt ⟨2026, 9, 1⟩ none none ⟨2026, 12, 28⟩ = some .offen := by decide +kernel
example : unterbrechungGilt ⟨2026, 9, 1⟩ none none ⟨2027, 12, 2⟩ = some .nein := by decide +kernel
/-- Keine Entscheidung: zwölf Monate ab 1. September 2026, dann drei Monate bis 1. Dezember 2027 (Mittwoch). -/
example : unterbrechungGilt ⟨2026, 9, 1⟩ none (some ⟨2027, 12, 1⟩) ⟨2028, 12, 31⟩ = some .ja := by decide +kernel
example : unterbrechungGilt ⟨2026, 9, 1⟩ none (some ⟨2027, 12, 2⟩) ⟨2028, 12, 31⟩ = some .nein := by decide +kernel
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 12, 1⟩) (some ⟨2028, 1, 1⟩) ⟨2028, 12, 31⟩ = none := by decide +kernel
/-- Späte Ablehnung, die Klage liegt schon in den drei Monaten nach Ablauf der zwölf Monate: nach beiden Lesarten rechtzeitig. -/
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 12, 1⟩) (some ⟨2027, 11, 2⟩) ⟨2028, 12, 31⟩ = some .ja := by decide +kernel
/-- Auch nach dem späteren Beginn zu spät. -/
example : unterbrechungGilt ⟨2026, 9, 1⟩ (some ⟨2027, 12, 1⟩) (some ⟨2028, 6, 1⟩) ⟨2028, 12, 31⟩ = some .nein := by decide +kernel

example : bezugNachAustritt ⟨2001, 12, 31⟩ .ja 1 6 300000 0 = none := by decide +kernel
example : monatsauszahlung 2001 6 none = none := by decide +kernel
example : sonderzahlungstag 2001 1 = none := by decide +kernel
example : unterbrechungGilt ⟨2001, 12, 31⟩ none none ⟨2028, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Bezug
