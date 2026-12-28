import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Ruhezeiten, Nachtarbeit, Bereitschaft (§§ 33 bis 36)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026. Die Dokumentnummern stehen in `stand/`.

Fassung: § 28 (`LSB40026938`), Gesetzesnummer 20000153.

**§ 33 Gem-VBG (LSB40003601, in Kraft seit 1. Jänner 2002).** Abs 1: „Nach Beendigung der Tagesdienstzeit ist den
Vertragsbediensteten eine ununterbrochene Ruhezeit von mindestens elf Stunden zu gewähren.“ Abs 2: „eine ununterbrochene wöchentliche
Ruhezeit (Wochenruhezeit) von mindestens 35 Stunden einschließlich der täglichen Ruhezeit“. Abs 3: „Wird die Wochenruhezeit während
einer Kalenderwoche unterschritten, ist sie in der nächstfolgenden Kalenderwoche um jenes Ausmaß zu verlängern, um das sie
unterschritten wurde.“

**§ 34 Gem-VBG.** Abs 1: „Die Dienstzeit der Vertragsbediensteten, die regelmäßig in der Zeit zwischen 22:00 und 6:00 Uhr mindestens
drei Stunden Dienst zu versehen haben (Nachtarbeit), darf je 24-Stunden-Zeitraum im Durchschnitt von 14 Kalendertagen acht Stunden
nicht überschreiten.“ Abs 2: Nachtschwerarbeit „darf in einem 24-Stunden-Zeitraum, während dessen sie Nachtarbeit verrichten, acht
Stunden nicht überschreiten.“

**§ 35 Gem-VBG (LSB40013213, in Kraft seit 1. Jänner 2012).** Abs 1: „Die §§ 31 bis 33 und 34 Abs. 1 und 2 sind auf die Gemeinde- oder Stadtamtsleiterinnen und -leiter nicht
anzuwenden.“ Abs 2: nicht bei unaufschiebbaren spezifischen staatlichen Tätigkeiten, „soweit“ deren Besonderheiten der Anwendung
zwingend entgegenstehen. Abs 4: nicht für Betriebe und wo „sonst das Krankenanstalten-Arbeitszeitgesetzes Anwendung findet.“

**§ 28 Gem-VBG (Gesamtfassung vom 28. Dezember 2026).** Abs 1 Z 1: Zur ‚Dienstzeit‘ gehören neben den Dienststunden auch die Zeit
einer Dienststellenbereitschaft (lit b) und eines Journaldienstes (lit c). Diese Fassung gilt seit dem 1. Jänner 2012 (§ 130).

**§ 36 Gem-VBG.** Abs 3 letzter Satz: „Rufbereitschaft gilt nicht als Dienstzeit.“

## Geltungsbeginn

Von den §§ 33 (LSB40003601), 34 (LSB40003602) und 36 (LSB40003604) führt das RIS nur die Fassung seit dem 1. Jänner 2002. § 35
ist in der geltenden Fassung gerechnet; seine früheren Fassungen sind nicht verglichen (Abs 4 wurde laut § 130 mit 1. Jänner 2012
geändert). Die Funktionen nehmen den Tag als `stichtag`: §§ 33, 34 und 35 geben vor dem 1. Jänner 2012 `offen` bzw. `none`, § 36
vor dem 1. Jänner 2002 `none`, für die
Dienststellenbereitschaft (§ 28) vor dem 1. Jänner 2012 `none`.

## Lesarten

* **Durchschnitt (§ 34 Abs 1):** Die Dienstminuten der 14 Kalendertage, geteilt durch 14; ein Tag entspricht einem 24-Stunden-Zeitraum.
* **§ 35 Abs 2:** Ob die Besonderheiten einer Tätigkeit der Anwendung zwingend entgegenstehen, ist eine Wertung des Aufrufers.
* **Bereitschaft:** Dienststellenbereitschaft und Journaldienst sind nach § 28 Abs 1 Z 1 Dienstzeit. Für die Wohnungsbereitschaft
  sagen weder § 28 noch § 36 etwas: `none`.

## Rechtsprechung

Zu „Gem-VBG“ fand die Suche am 28. Dezember 2026 keinen Treffer (Justiz, VwGH, LVwG).

## Befunde

* Eine Amtsleiterin hat nach diesem Abschnitt keine Mindestruhezeit von elf Stunden (`amtsleiter_ohne_ruhezeit`).

## Nicht modelliert

* § 31 und § 32; § 33 Abs 2 Satz 2 (die Wochenruhe schließt grundsätzlich den Sonntag ein); für welche Personen das Gesetz nicht gilt (§ 1, darunter die Stadt Salzburg), § 34 Abs 3 und 4 (ärztliche Untersuchung, Arbeitsplatz ohne Nachtarbeit), § 35 Abs 3
  (Schutzziel). Unionsrecht (Richtlinie 2003/88/EG), das neben den Ausnahmen gilt.
-/

-- Modultabelle: §§ 33 bis 36 Gem-VBG (Salzburg): Ruhezeiten, Nachtarbeit, Bereitschaft | `amtsleiter_ohne_ruhezeit`, `verlaengerung_fuellt`

namespace AustrianLawLean.SbgGVBG.Ruhezeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Wer im Dienst steht, für die Ausnahmen des § 35. -/
structure Stellung where
  /-- § 35 Abs 1: Gemeinde- oder Stadtamtsleitung. -/
  amtsleitung : Bool
  /-- § 35 Abs 4: in einem Betrieb beschäftigt oder dem Krankenanstalten-Arbeitszeitgesetz unterliegend. -/
  betriebOderKaAzg : Bool
  /-- § 35 Abs 2: Stehen Besonderheiten einer unaufschiebbaren staatlichen Tätigkeit zwingend entgegen? -/
  zwingendEntgegen : Wertung := .offen
  deriving Repr, DecidableEq

/-- Muster: gewöhnliche Vertragsbedienstete ohne Ausnahme. -/
def musterStellung : Stellung := { amtsleitung := false, betriebOderKaAzg := false, zwingendEntgegen := .nein }

/-- § 35 Abs 1, 2 und 4 (Fassung seit 2012, davor `offen`): Ist § 33 (tägliche und wöchentliche Ruhezeit) anzuwenden? -/
def paragraph33Anwendbar (stichtag : Datum) (s : Stellung) : Wertung :=
  if Datum.lt stichtag ⟨2012, 1, 1⟩ then .offen else
  if s.amtsleitung || s.betriebOderKaAzg then .nein else s.zwingendEntgegen.nicht

example : paragraph33Anwendbar ⟨2027, 1, 1⟩ musterStellung = .ja := by decide +kernel
example : paragraph33Anwendbar ⟨2027, 1, 1⟩ { musterStellung with amtsleitung := true } = .nein := by decide +kernel
example : paragraph33Anwendbar ⟨2027, 1, 1⟩ { musterStellung with betriebOderKaAzg := true } = .nein := by decide +kernel
example : paragraph33Anwendbar ⟨2027, 1, 1⟩ { musterStellung with zwingendEntgegen := .offen } = .offen := by decide +kernel
example : paragraph33Anwendbar ⟨2027, 1, 1⟩ { musterStellung with zwingendEntgegen := .ja } = .nein := by decide +kernel

/-- § 33 Abs 1: Ist die tägliche Ruhezeit (in Minuten) ausreichend? `none`, wenn § 33 nicht (oder nicht sicher) gilt. -/
def tagesruheGenuegt (stichtag : Datum) (s : Stellung) (minuten : Nat) : Option Bool :=
  if paragraph33Anwendbar stichtag s = .ja then some (660 ≤ minuten) else none

/-- § 33 Abs 2: Ist die Wochenruhezeit (in Minuten, einschließlich der täglichen) ausreichend? -/
def wochenruheGenuegt (stichtag : Datum) (s : Stellung) (minuten : Nat) : Option Bool :=
  if paragraph33Anwendbar stichtag s = .ja then some (2100 ≤ minuten) else none

/-- § 33 Abs 3: Minuten, um die die Wochenruhezeit der nächsten Woche zu verlängern ist. -/
def verlaengerungMinuten (stichtag : Datum) (s : Stellung) (minuten : Nat) : Option Nat :=
  if paragraph33Anwendbar stichtag s = .ja then some (2100 - minuten) else none

example : tagesruheGenuegt ⟨2027, 1, 1⟩ musterStellung 660 = some true := by decide +kernel
example : tagesruheGenuegt ⟨2027, 1, 1⟩ musterStellung 659 = some false := by decide +kernel
example : wochenruheGenuegt ⟨2027, 1, 1⟩ musterStellung 2100 = some true := by decide +kernel
example : wochenruheGenuegt ⟨2027, 1, 1⟩ musterStellung 2099 = some false := by decide +kernel
example : verlaengerungMinuten ⟨2027, 1, 1⟩ musterStellung 1800 = some 300 := by decide +kernel
example : verlaengerungMinuten ⟨2027, 1, 1⟩ musterStellung 2400 = some 0 := by decide +kernel

theorem amtsleiter_ohne_ruhezeit (stichtag : Datum) (s : Stellung) (h : s.amtsleitung = true) (m : Nat) :
    tagesruheGenuegt stichtag s m = none ∧ wochenruheGenuegt stichtag s m = none := by
  simp only [tagesruheGenuegt, wochenruheGenuegt, paragraph33Anwendbar, h]
  split <;> simp

example : tagesruheGenuegt ⟨2027, 1, 1⟩ { musterStellung with amtsleitung := true } 0 = none :=
  (amtsleiter_ohne_ruhezeit _ _ rfl 0).1

/-- Die nachgeholte Zeit füllt genau die fehlenden Minuten auf. -/
theorem verlaengerung_fuellt (stichtag : Datum) (s : Stellung) (m v : Nat) (h : verlaengerungMinuten stichtag s m = some v) (hm : m ≤ 2100) : m + v = 2100 := by
  unfold verlaengerungMinuten at h
  split at h
  · simp only [Option.some.injEq] at h
    omega
  · simp at h

example : 1800 + 300 = 2100 := verlaengerung_fuellt ⟨2027, 1, 1⟩ musterStellung 1800 300 (by decide) (by decide)

/-- § 34 Abs 1: Nachtarbeit liegt vor, wenn regelmäßig mindestens drei Stunden zwischen 22 und 6 Uhr zu dienen ist
(`minutenRegelmaessig`). -/
def istNachtarbeit (minutenRegelmaessig : Nat) : Bool := 180 ≤ minutenRegelmaessig

/-- § 34 Abs 1 mit § 35 Abs 1 und 4: Wird der Durchschnitt von acht Stunden je Tag über 14 Kalendertage eingehalten?
`minutenRegelmaessig`: regelmäßiger Dienst zwischen 22 und 6 Uhr; `tage`: die 14 Dienstzeiten in Minuten. `none`, wenn keine
Nachtarbeit vorliegt (dann gilt die Grenze nicht) oder die Liste nicht 14 Tage hat. -/
def nachtdurchschnittEingehalten (stichtag : Datum) (s : Stellung) (minutenRegelmaessig : Nat) (tage : List Nat) : Option Bool :=
  if paragraph33Anwendbar stichtag s = .ja ∧ istNachtarbeit minutenRegelmaessig ∧ tage.length = 14 then
    some (tage.sum ≤ 14 * 480) else none

/-- § 34 Abs 2: Nachtschwerarbeit: in keinem 24-Stunden-Zeitraum mit Nachtarbeit mehr als acht Stunden. `nachtschwer`: Die
Tätigkeit ist nach der Verordnung der Landesregierung Nachtschwerarbeit; `zeitraeume`: die Zeiträume mit Nachtarbeit. `none`,
wenn keine Nachtschwerarbeit vorliegt (dann gilt die Grenze nicht) oder die Ausnahme nicht ausscheidet. -/
def nachtschwerEingehalten (stichtag : Datum) (s : Stellung) (minutenRegelmaessig : Nat) (nachtschwer : Bool) (zeitraeume : List Nat) : Option Bool :=
  if paragraph33Anwendbar stichtag s = .ja ∧ istNachtarbeit minutenRegelmaessig ∧ nachtschwer then
    some (zeitraeume.all (· ≤ 480)) else none

example : istNachtarbeit 180 = true := by decide
example : istNachtarbeit 179 = false := by decide
example : nachtdurchschnittEingehalten ⟨2027, 1, 1⟩ musterStellung 180 (List.replicate 14 480) = some true := by decide +kernel
example : nachtdurchschnittEingehalten ⟨2027, 1, 1⟩ musterStellung 180 (600 :: List.replicate 13 480) = some false := by decide +kernel
/-- Ein Tag mit zehn Stunden ist erlaubt, wenn der Durchschnitt stimmt. -/
example : nachtdurchschnittEingehalten ⟨2027, 1, 1⟩ musterStellung 180 (600 :: 360 :: List.replicate 12 480) = some true := by decide +kernel
example : nachtdurchschnittEingehalten ⟨2027, 1, 1⟩ musterStellung 180 (List.replicate 13 480) = none := by decide +kernel
example : nachtdurchschnittEingehalten ⟨2027, 1, 1⟩ musterStellung 179 (List.replicate 14 600) = none := by decide +kernel
example : nachtschwerEingehalten ⟨2027, 1, 1⟩ musterStellung 180 true [480, 480] = some true := by decide +kernel
example : nachtschwerEingehalten ⟨2027, 1, 1⟩ musterStellung 180 true [481] = some false := by decide +kernel
example : nachtschwerEingehalten ⟨2027, 1, 1⟩ musterStellung 180 false [600] = none := by decide +kernel
example : nachtschwerEingehalten ⟨2027, 1, 1⟩ musterStellung 179 true [600] = none := by decide +kernel

/-- § 36 Abs 1 bis 3: die Arten der Bereitschaft. -/
inductive Bereitschaft where
  | dienststelle | wohnung | rufbereitschaft
  deriving DecidableEq, Repr

/-- § 36 Abs 3 und § 28 Abs 1 Z 1: Zählt die Bereitschaft als Dienstzeit? `dienststelle` umfasst den Journaldienst (§ 36 Abs 1).
Für die Wohnungsbereitschaft sagt der Text nichts. -/
def zaehltAlsDienstzeit (stichtag : Datum) (b : Bereitschaft) : Option Bool :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none else
  match b with
  | .rufbereitschaft => some false
  | .dienststelle => if Datum.lt stichtag ⟨2012, 1, 1⟩ then none else some true
  | .wohnung => none

example : zaehltAlsDienstzeit ⟨2027, 1, 1⟩ .rufbereitschaft = some false := by decide +kernel
example : zaehltAlsDienstzeit ⟨2027, 1, 1⟩ .wohnung = none := by decide +kernel
example : zaehltAlsDienstzeit ⟨2012, 1, 1⟩ .dienststelle = some true := by decide +kernel
example : zaehltAlsDienstzeit ⟨2011, 12, 31⟩ .dienststelle = none := by decide +kernel

example : paragraph33Anwendbar ⟨2012, 1, 1⟩ musterStellung = .ja := by decide +kernel
example : paragraph33Anwendbar ⟨2011, 12, 31⟩ musterStellung = .offen := by decide +kernel
example : zaehltAlsDienstzeit ⟨2001, 12, 31⟩ .rufbereitschaft = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Ruhezeit
