import AustrianLawLean.GutsAG.Abfertigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gutsangestelltengesetz: Abfertigung bei Selbstkündigung und Austritt (§ 22a Abs 1 bis 5 und 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummer: § 22a (`NOR40210104`) (seit 23. 12. 2018; die früheren Fassungen sind nicht gelesen). §§ 22 und 41 stehen in
`GutsAG.Abfertigung`.

Zitate (Wortlaut der Fassung):

* **§ 22a Abs 1 (Einleitung):** „Der Anspruch auf Abfertigung besteht auch dann, wenn das Dienstverhältnis“
* **§ 22a Abs 1 Z 1:** „mindestens zehn Jahre ununterbrochen gedauert hat und“ a) „bei Männern nach Vollendung des 65.
  Lebensjahres, bei Frauen nach Vollendung des 60. Lebensjahres oder“
* **§ 22a Abs 1 (Schlussteil):** „durch Kündigung seitens des Dienstnehmers endet.“
* **§ 22a Abs 2:** „Die Zahlung beginnt mit dem auf das Ende des Dienstverhältnisses folgenden Monatsersten. Eine Rate darf die
  Hälfte des der Bemessung der Abfertigung zugrundeliegenden Monatsentgeltes nicht unterschreiten.“
* **§ 22a Abs 3 (Auszug):** „sofern das Dienstverhältnis ununterbrochen fünf Jahre gedauert hat – die Hälfte der nach § 22 Abs. 1
  zustehenden Abfertigung, höchstens jedoch das Dreifache des monatlichen Entgelts“
* **§ 22a Abs 3 (Karenz):** „Bei Inanspruchnahme einer Karenz wegen der Geburt eines Kindes nach LAG ist der Austritt spätestens
  drei Monate vor Ende der Karenz zu erklären; bei Inanspruchnahme einer Karenz von weniger als drei Monaten ist der Austritt
  spätestens zwei Monate vor Ende der Karenz zu erklären.“
* **§ 22a Abs 5:** „Ein Abfertigungsanspruch gebührt nicht, wenn der männliche Dienstnehmer seinen Austritt im Sinne des Abs. 4
  erklärt, nachdem der gemeinsame Haushalt mit dem Kind aufgehoben oder die überwiegende Betreuung des Kindes beendet wurde.“
* **§ 22a Abs 7:** „Im übrigen gilt der § 22 sinngemäß.“

## Eingaben und Lesarten

* Die Altersfälle rechnen mit Geburtstag und Ende des Dienstverhältnisses. Endet es am letzten Tag des Lebensjahres, ist offen,
  ob es „nach Vollendung“ endet (`alterNachVollendung`). Die Altersgrenzen (65 und 60) sind die des Wortlauts.
* Nach Abs 7 gilt § 22 sinngemäß. Deshalb verlangt `anspruchAbs1` auch für die Fälle der Z 2 bis 4, die selbst keine Dauer
  nennen, die drei Jahre des § 22 Abs 1.
* Die Austrittsfrist wird rückwärts gezählt. Fällt der letzte Tag auf einen freien Tag, ist zwischen dem vorangehenden Werktag
  und ihm `offen` (`Fristende`, rückwärts). Ist das Ende der Karenz der letzte Tag seines Monats, ist auch zwischen dem gleichen
  Tag und dem letzten Tag des Zielmonats `offen`.

## Rechtsprechung

Abfrage im RIS (28. 12. 2026): Rechtssätze zum Gutsangestelltengesetz. Zu § 22a führt diese Liste keinen Rechtssatz; die
Rechtssätze zu § 22 sind in `GutsAG.Abfertigung` genannt.

## Geltungsbeginn

`NOR40210104` gilt seit 23. 12. 2018. Die Funktionen mit `stichtag` geben für ein früheres Ende `none` (die früheren Fassungen,
etwa die Fassung vom 1. 1. 2016 bis 22. 12. 2018, sind nicht gelesen). Für Dienstverhältnisse mit Beginn nach dem 31. 12. 2002 gilt
§ 22a nur nach § 41 Abs 2 (`GutsAG.Abfertigung.altesRechtAnwendbar`).

## COVID-19 (Frühjahr 2020)

Die Austrittsfristen sind Erklärungsfristen gegenüber dem Dienstgeber, keine Fristen vor einem Gericht oder einer Behörde; die
COVID-19-Hemmungen sind hier nicht gerechnet.

## Nicht modelliert

* § 22a Abs 3 Z 1: der Austritt innerhalb der Schutzfrist nach der Geburt (nur die Frist bei Karenz und die acht Wochen nach der
  Übernahme sind gerechnet).
* § 22a Abs 3 Z 2: das Höchstalter des Kindes ist keine Eingabe.
* § 22a Abs 4a (Austritt während Teilzeit; Entgelt aus dem Durchschnitt der letzten fünf Jahre): die Bemessung des Entgelts ist
  eine Eingabe.
* § 22a Abs 6 (Anrechnung von Versorgungsleistungen nach Vereinbarungen) und Abs 3 letzter Satz (geringfügige Zeiten): Die Dauer
  ist ohne diese Zeiten einzugeben.
* § 22a Abs 1 Z 4 (Leistungsstreitverfahren): die Voraussetzungen sind eine Eingabe (`Grund.leistungsstreit`).

## Stellen

@nicht-modelliert 10008073/p22a/abs4a: Austritt während Teilzeit; das Entgelt aus dem Durchschnitt ist eine Eingabe.
@nicht-modelliert 10008073/p22a/abs6: Anrechnung von Versorgungsleistungen nach Vereinbarungen, deren Inhalt offen ist.

## Befunde

* **Der Deckel von drei Monatsentgelten bindet ab zwanzig Jahren (`halbe_deckel`):** Bei 180 Monaten ist die Hälfte genau das
  Dreifache; ab 240 Monaten wäre die Hälfte höher.
* **Ratenzahlung in höchstens vierundzwanzig Raten (`maxRaten_hoechstens_24`):** Die Abfertigung beträgt höchstens das
  Zwölffache, die Rate mindestens die Hälfte eines Monatsentgelts.
-/

-- Modultabelle: § 22a GutsAG (Abfertigung bei Selbstkündigung und Austritt) | `anspruchAbs1`, `halbeCent`, `maxRaten_hoechstens_24`, `austrittRechtzeitig`, `mannAbfertigungBeiAustritt`

namespace AustrianLawLean.GutsAG.Selbstkuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)
open AustrianLawLean.GutsAG.Abfertigung (faktor)

/-- Ab wann die Fassung des § 22a gilt. -/
def vorFassung (stichtag : Datum) : Bool := Datum.lt stichtag ⟨2018, 12, 23⟩

/-- Die Fälle des Abs 1. -/
inductive Grund where
  /-- Z 1 lit a: Alter. -/
  | alter
  /-- Z 1 lit b: vorzeitige Alterspension bei langer Versicherungsdauer. -/
  | vorzeitigLangeVersicherung
  /-- Z 1 lit c und d: Alterspension nach § 4 Abs 2 oder 3 APG. -/
  | apgPension
  /-- Z 2: Pension aus dem Versicherungsfall der geminderten Arbeitsfähigkeit. -/
  | gemindertePension
  /-- Z 3: festgestellte Berufsunfähigkeit oder Invalidität von voraussichtlich mindestens sechs Monaten. -/
  | berufsunfaehigkeit
  /-- Z 4: Arbeitsverhinderung nach Ende der Entgeltfortzahlung und des Krankengeldes während eines Leistungsstreits. -/
  | leistungsstreit
  deriving DecidableEq, Repr

/-- Z 1 verlangt zehn Jahre Dauer. -/
def Grund.istZ1 : Grund → Bool
  | .alter | .vorzeitigLangeVersicherung | .apgPension => true
  | .gemindertePension | .berufsunfaehigkeit | .leistungsstreit => false

/-- **§ 22a Abs 1 Z 1 lit a:** endet das Dienstverhältnis „nach Vollendung“ des `jahre`-ten Lebensjahres? Am letzten Tag des
    Lebensjahres `offen`. Bei einem Geburtstag am 29. Februar ist in Gemeinjahren der 28. Februar der letzte Tag des Jahres.
    * @key 10008073/p22a/abs1/z1 -/
def alterNachVollendung (geburt ende : Datum) (jahre : Nat) : Wertung :=
  let tag := Datum.plusJahre geburt jahre
  let letzter := if geburt.monat = 2 && geburt.tag = 29 && tag.tag = 28 then tag else Datum.vortag tag
  if Datum.lt letzter ende then .ja
  else if ende = letzter then .offen
  else .nein

/-- **§ 22a Abs 1 lit a** mit der Altersgrenze nach dem Geschlecht (Männer 65, Frauen 60).
    * @key 10008073/p22a/abs1/z1 -/
def altersfall (maennlich : Bool) (geburt ende : Datum) : Wertung :=
  alterNachVollendung geburt ende (if maennlich then 65 else 60)

/-- **§ 22a Abs 1 und 7:** besteht der Anspruch bei einer Kündigung durch den Dienstnehmer? `alterErfuellt` wird nur beim Grund
    `alter` gelesen (`altersfall`), die anderen Gründe sind als Tatsachen eingegeben. `none` für ein Ende vor dem 23. 12. 2018.
    Ob das alte Recht gilt (§ 41 Abs 2), steht in `GutsAG.Abfertigung.altesRechtAnwendbar`.
    * @key 10008073/p22a/abs1
    * @key 10008073/p22a/abs7 -/
def anspruchAbs1 (ende : Datum) (kuendigungNehmer : Bool) (grund : Grund) (dauerMonate : Nat) (alterErfuellt : Wertung) :
    Option Wertung :=
  if vorFassung ende then none
  else some <|
    if !kuendigungNehmer || (grund.istZ1 && dauerMonate < 120) || dauerMonate < 36 then .nein
    else if grund = .alter then alterErfuellt else .ja

/-- **§ 22a Abs 2:** höchste Zahl der Teilbeträge: Eine Rate unterschreitet die Hälfte des Monatsentgelts nicht.
    `none` bei einem Monatsentgelt von null.
    * @key 10008073/p22a/abs2 -/
def maxRaten (betragCent monatsentgeltCent : Nat) : Option Nat :=
  if monatsentgeltCent = 0 then none else some (2 * betragCent / monatsentgeltCent)

/-- **§ 22a Abs 2:** die Zahlung beginnt am Monatsersten nach dem Ende.
    * @key 10008073/p22a/abs2 -/
def ratenBeginn (ende : Datum) : Datum :=
  if ende.monat = 12 then ⟨ende.jahr + 1, 1, 1⟩ else ⟨ende.jahr, ende.monat + 1, 1⟩

/-- **§ 22a Abs 3 und 4:** nur der Betrag: die Hälfte der Abfertigung nach § 22 Abs 1, höchstens das Dreifache des Monatsentgelts. Ob der
    Austritt berechtigt und rechtzeitig ist, steht nicht darin (`austrittRechtzeitig`, `mannAbfertigungBeiAustritt`). `none` vor dem
    23. 12. 2018, unter fünf Jahren (60 Monaten), oder wenn die Hälfte keine ganzen Cent ergibt (das Gesetz rundet nicht).
    * @key 10008073/p22a/abs3 -/
def halbeCent (ende : Datum) (dauerMonate monatsentgeltCent : Nat) : Option Nat :=
  if vorFassung ende || dauerMonate < 60 then none
  else (faktor dauerMonate).bind fun k =>
    if 6 ≤ k then some (3 * monatsentgeltCent)
    else if k * monatsentgeltCent % 2 = 0 then some (k * monatsentgeltCent / 2)
    else none

/-- Ergebnis der Frage, auf welchen Monat man von `ende` um `n` Monate zurückgeht: Jahr und Monat. -/
def monateZurueck (ende : Datum) (n : Nat) : Nat × Nat :=
  let t := ende.jahr * 12 + (ende.monat - 1) - n
  (t / 12, t % 12 + 1)

/-- **§ 22a Abs 3 und 4:** letzter Tag nach gleicher Zahl im Zielmonat (höchstens dessen letzter Tag).
    * @key 10008073/p22a/abs3 -/
def austrittTag (karenzEnde : Datum) (n : Nat) : Datum :=
  let (j, m) := monateZurueck karenzEnde n
  ⟨j, m, min karenzEnde.tag (Datum.tageImMonat j m)⟩

/-- Der spätere vertretbare Tag: endet die Karenz am Monatsletzten, der letzte Tag des Zielmonats. -/
def austrittTagSpaet (karenzEnde : Datum) (n : Nat) : Datum :=
  let (j, m) := monateZurueck karenzEnde n
  if karenzEnde.tag = Datum.tageImMonat karenzEnde.jahr karenzEnde.monat then ⟨j, m, Datum.tageImMonat j m⟩
  else austrittTag karenzEnde n

/-- **§ 22a Abs 3 und 4:** ist der Austritt bei einer Karenz rechtzeitig erklärt (Zugang am `zugang`)? `stichtag` ist das Ende der Karenz (`none` vor dem
    23. 12. 2018). Bei einer Karenz von weniger
    als drei Monaten zwei Monate vor deren Ende, sonst drei.
    * @key 10008073/p22a/abs3
    * @key 10008073/p22a/abs4 -/
def austrittRechtzeitig (stichtag : Datum) (karenzUnterDreiMonaten : Bool) (zugang : Datum) : Option Wertung :=
  if vorFassung stichtag then none else some <|
  let karenzEnde := stichtag
  let n := if karenzUnterDreiMonaten then 2 else 3
  let e := Fristfunktion.rueckwaerts.ende (argKalender .offen) (austrittTag karenzEnde n).toTag
  if zugang.toTag ≤ e.frueh then .ja
  else if (austrittTagSpaet karenzEnde n).toTag < zugang.toTag && e.spaet < zugang.toTag then .nein
  else .offen

/-- **§ 22a Abs 3 Z 2:** acht Wochen nach der Annahme oder Übernahme des Kindes (unter zwei Jahre) für den Austritt.
    * @key 10008073/p22a/abs3/z2 -/
def adoptionsfristEnde (stichtag : Datum) : Option Ende :=
  if vorFassung stichtag then none else some
    (AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende (argKalender .offen) (Datum.plusTage stichtag 56).toTag)

/-- **§ 22a Abs 3 bis 5:** der Austritt eines männlichen Dienstnehmers mit Anspruch auf die halbe Abfertigung. Verlangt sind eine
    Karenz, fünf Jahre Dauer (60 Monate), der aufrechte gemeinsame Haushalt mit dem Kind und die überwiegende Betreuung (Abs 5) sowie
    die Erklärung in der Frist (`austrittRechtzeitig`). `stichtag` ist das Ende der Karenz; `none` vor dem 23. 12. 2018. Ein `ja` setzt
    voraus, dass das alte Recht gilt (§ 41 Abs 2, `GutsAG.Abfertigung.altesRechtAnwendbar`); die Höhe steht in `halbeCent`.
    * @key 10008073/p22a/abs4
    * @key 10008073/p22a/abs5 -/
def mannAbfertigungBeiAustritt (stichtag : Datum) (dauerMonate : Nat)
    (karenz haushaltAufrecht betreuungUeberwiegend karenzUnterDreiMonaten : Bool) (zugang : Datum) : Option Wertung :=
  if vorFassung stichtag then none
  else if !karenz || decide (dauerMonate < 60) || !haushaltAufrecht || !betreuungUeberwiegend then some .nein
  else austrittRechtzeitig stichtag karenzUnterDreiMonaten zugang

/-! ## Sätze -/

/-- Ohne Kündigung durch den Dienstnehmer gibt Abs 1 nie einen Anspruch. -/
theorem ohne_kuendigung_nein (e : Datum) (g : Grund) (d : Nat) (a : Wertung) (h : vorFassung e = false) :
    anspruchAbs1 e false g d a = some .nein := by
  simp [anspruchAbs1, h]

/-- Unter zehn Jahren gibt Z 1 nie einen Anspruch. -/
theorem z1_unter_zehn_jahren (e : Datum) (k : Bool) (g : Grund) (d : Nat) (a : Wertung) (h : vorFassung e = false)
    (hz : g.istZ1 = true) (hd : d < 120) : anspruchAbs1 e k g d a = some .nein := by
  simp [anspruchAbs1, h, hz, hd]

/-- Die Abfertigung des Abs 3 ist nie höher als das Dreifache eines Monatsentgelts. -/
theorem halbe_deckel (e : Datum) (d m b : Nat) (h : halbeCent e d m = some b) : b ≤ 3 * m := by
  unfold halbeCent at h
  split at h
  · cases h
  · cases hf : faktor d with
    | none => simp [hf] at h
    | some k =>
      simp only [hf, Option.bind_some] at h
      split at h
      · injection h with h; omega
      · split at h
        · injection h with h
          rename_i h6 _
          have : k * m ≤ 6 * m := Nat.mul_le_mul_right m (by omega)
          omega
        · cases h

/-- **Höchstens 24 Raten:** Für eine Abfertigung, die höchstens das Zwölffache ist, ist die Zahl der Teilbeträge höchstens 24. -/
theorem maxRaten_hoechstens_24 (b m n : Nat) (hb : b ≤ 12 * m) (h : maxRaten b m = some n) : n ≤ 24 := by
  unfold maxRaten at h
  split at h
  · cases h
  · rename_i hm
    injection h with h
    subst h
    have hm' : 0 < m := Nat.pos_of_ne_zero hm
    exact Nat.div_le_of_le_mul (by omega)

/-! ## Beispiele an den Grenzen -/

/-- Geburt am 15. 3. 1962: die Vollendung des 65. Lebensjahres ist mit Ablauf des 14. 3. 2027. -/
example : altersfall true ⟨1962, 3, 15⟩ ⟨2027, 3, 13⟩ = .nein := by decide +kernel
example : altersfall true ⟨1962, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen := by decide +kernel
example : altersfall true ⟨1962, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel
example : altersfall false ⟨1962, 3, 15⟩ ⟨2022, 3, 15⟩ = .ja := by decide +kernel
/-- Geburt am 29. 2. 1964, Gemeinjahr 2029: der 28. 2. ist der letzte Tag des Lebensjahres. -/
example : alterNachVollendung ⟨1964, 2, 29⟩ ⟨2029, 2, 27⟩ 65 = .nein := by decide +kernel
example : alterNachVollendung ⟨1964, 2, 29⟩ ⟨2029, 2, 28⟩ 65 = .offen := by decide +kernel
example : alterNachVollendung ⟨1964, 2, 29⟩ ⟨2029, 3, 1⟩ 65 = .ja := by decide +kernel

example : anspruchAbs1 ⟨2027, 3, 31⟩ true .alter 120 .ja = some .ja := by decide +kernel
example : anspruchAbs1 ⟨2027, 3, 31⟩ true .alter 119 .ja = some .nein := by decide +kernel
example : anspruchAbs1 ⟨2027, 3, 31⟩ true .alter 120 .offen = some .offen := by decide +kernel
example : anspruchAbs1 ⟨2027, 3, 31⟩ true .berufsunfaehigkeit 36 .nein = some .ja := by decide +kernel
example : anspruchAbs1 ⟨2027, 3, 31⟩ true .berufsunfaehigkeit 35 .nein = some .nein := by decide +kernel
example : anspruchAbs1 ⟨2018, 12, 22⟩ true .alter 200 .ja = none := by decide +kernel
example : anspruchAbs1 ⟨2018, 12, 23⟩ true .alter 200 .ja = some .ja := by decide +kernel
example : anspruchAbs1 ⟨2027, 3, 31⟩ false .gemindertePension 200 .ja = some .nein :=
  ohne_kuendigung_nein ⟨2027, 3, 31⟩ .gemindertePension 200 .ja (by decide)
example : anspruchAbs1 ⟨2027, 3, 31⟩ true .apgPension 100 .ja = some .nein :=
  z1_unter_zehn_jahren ⟨2027, 3, 31⟩ true .apgPension 100 .ja (by decide) (by decide) (by decide)

example : maxRaten 3600000 300000 = some 24 := by decide
example : maxRaten 900000 300000 = some 6 := by decide
example : maxRaten 100 0 = none := by decide
example : ratenBeginn ⟨2027, 3, 15⟩ = ⟨2027, 4, 1⟩ := by decide
example : ratenBeginn ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide
example : (24 : Nat) ≤ 24 := maxRaten_hoechstens_24 3600000 300000 24 (by decide) (by decide)

example : halbeCent ⟨2027, 3, 31⟩ 59 300000 = none := by decide +kernel
example : halbeCent ⟨2027, 3, 31⟩ 60 300000 = some 450000 := by decide +kernel
example : halbeCent ⟨2027, 3, 31⟩ 180 300000 = some 900000 := by decide +kernel
example : halbeCent ⟨2027, 3, 31⟩ 240 300000 = some 900000 := by decide +kernel
example : halbeCent ⟨2027, 3, 31⟩ 60 300001 = none := by decide +kernel
example : halbeCent ⟨2018, 12, 22⟩ 60 300000 = none := by decide +kernel
example : (900000 : Nat) ≤ 3 * 300000 := halbe_deckel ⟨2027, 3, 31⟩ 240 300000 900000 (by decide +kernel)

/-- Karenz endet am Dienstag, 15. September 2026: drei Monate davor ist Montag, der 15. Juni. -/
example : austrittRechtzeitig ⟨2026, 9, 15⟩ false ⟨2026, 6, 15⟩ = some .ja := by decide +kernel
example : austrittRechtzeitig ⟨2026, 9, 15⟩ false ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
example : austrittRechtzeitig ⟨2026, 9, 15⟩ true ⟨2026, 7, 15⟩ = some .ja := by decide +kernel
example : austrittRechtzeitig ⟨2026, 9, 15⟩ true ⟨2026, 7, 16⟩ = some .nein := by decide +kernel
/-- Ende am 30. April 2027: drei Monate davor kann der 30. (Samstag) oder der 31. Jänner sein. -/
example : austrittRechtzeitig ⟨2027, 4, 30⟩ false ⟨2027, 1, 29⟩ = some .ja := by decide +kernel
example : austrittRechtzeitig ⟨2027, 4, 30⟩ false ⟨2027, 1, 30⟩ = some .ja := by decide +kernel
example : austrittRechtzeitig ⟨2027, 4, 30⟩ false ⟨2027, 1, 31⟩ = some .offen := by decide +kernel
example : austrittRechtzeitig ⟨2027, 4, 30⟩ false ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- Karenz endet am 14. September 2026: drei Monate davor ist Sonntag, der 14. Juni. Bis Freitag, 12. Juni, rechtzeitig; am
Wochenende offen (rückwärts gezählte Frist). -/
example : austrittRechtzeitig ⟨2026, 9, 14⟩ false ⟨2026, 6, 12⟩ = some .ja := by decide +kernel
example : austrittRechtzeitig ⟨2026, 9, 14⟩ false ⟨2026, 6, 14⟩ = some .offen := by decide +kernel
example : austrittRechtzeitig ⟨2026, 9, 14⟩ false ⟨2026, 6, 15⟩ = some .nein := by decide +kernel

/-- Übernahme am Montag, 2. März 2026: acht Wochen enden am Montag, 27. April. -/
example : adoptionsfristEnde ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 4, 27⟩)) := by decide +kernel
example : adoptionsfristEnde ⟨2018, 12, 22⟩ = none := by decide
example : austrittRechtzeitig ⟨2018, 12, 22⟩ false ⟨2018, 6, 1⟩ = none := by decide

/- Karenz endet am 15. September 2026, der Austritt geht am 15. Juni zu. Reihenfolge: Karenz, Haushalt, Betreuung, unter drei Monaten. -/
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 true true true false ⟨2026, 6, 15⟩ = some .ja := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 59 true true true false ⟨2026, 6, 15⟩ = some .nein := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 false true true false ⟨2026, 6, 15⟩ = some .nein := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 true false true false ⟨2026, 6, 15⟩ = some .nein := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 true true false false ⟨2026, 6, 15⟩ = some .nein := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 true true true false ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2026, 9, 15⟩ 60 true true true true ⟨2026, 7, 15⟩ = some .ja := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2018, 12, 22⟩ 60 true true true false ⟨2018, 6, 1⟩ = none := by decide +kernel
example : mannAbfertigungBeiAustritt ⟨2018, 12, 23⟩ 60 true true true false ⟨2018, 6, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.GutsAG.Selbstkuendigung
