import AustrianLawLean.TirGVBG.Arbeitszeit

/-!
# G-VBG 2012 Tirol: Dienstzeit und Ferien der pädagogischen Fachkräfte (§§ 102 bis 104)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung zum
31. Dezember 2026, gelesen am 30. Dezember 2026. Fassung: § 103 (`LTI40049413`, seit 19. August 2023), § 104 (`LTI40051664`, seit 1. Jänner 2025).

**§ 103 G-VBG:** Abs 1: „Die regelmäßige Wochendienstzeit der pädagogischen Fachkräfte beträgt für die Kinderbetreuung und
für die Vor- und Nachbereitung insgesamt 40 Wochenstunden.“ Abs 2: „Hierfür sind fünf Stunden der regelmäßigen
Wochendienstzeit zu verwenden.“ Abs 3: für Leitungsaufgaben „unbeschadet des Abs. 2 für die Leitung von a) bis zu drei
Kinderbetreuungsgruppen drei Stunden und b) mehr als drei Kinderbetreuungsgruppen fünf Stunden der regelmäßigen
Wochendienstzeit zu verwenden.“ Abs 4: bei nicht Vollbeschäftigten verringern sich die Zeiten „auf das der Beschäftigung
entsprechende Ausmaß.“

**§ 104 Abs 3 G-VBG:** Pädagogische Fachkräfte mit Ferien (§ 102 Abs. 2) „sind bei Bestehen eines
dienstlichen Interesses zu Beginn und am Ende der Hauptferien bis zum Höchstausmaß von insgesamt sechs Tagen zur
Anwesenheit und zur Dienstleistung in der Kinderbetreuungseinrichtung verpflichtet.“ Abs 4: Heranziehung außerhalb des
Kindergartenjahres; soweit die regelmäßige Wochendienstzeit nach § 103 nicht überschritten wird, Ausgleich durch Freizeit
1:1 „bis spätestens zum Ende des nächstfolgenden Kinderbetreuungsjahres“ oder Abgeltung mit der Grundvergütung für
Überstunden.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 30. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG § 103‘ und ‚§ 104‘ bei VwGH und Justiz, ‚GVBG Tir 2012 § 103‘ beim
LVwG) gesucht: keine Treffer. Die Entscheidungstexte sind nicht durchsucht.

## Lesarten

* **Aufteilung:** Die fünf Stunden Vor- und Nachbereitung und die Leitungsstunden liegen in den 40 Stunden; die
  Kinderbetreuung ist der Rest. „unbeschadet des Abs. 2“ heißt, dass die Leitungsstunden zu den fünf Stunden hinzukommen.
* **Grenze bei Teilzeit (§ 104 Abs 4):** ‚Regelmäßige Wochendienstzeit nach § 103‘ kann die 40 Stunden oder die nach Abs 4
  verringerte eigene Zeit meinen; die Stunden dazwischen sind `offen`.
* **Teilzeit:** Alle drei Anteile werden im selben Verhältnis gekürzt, ohne Rundung.

## Geltungsbeginn

Die Funktionen rechnen § 103 in der Fassung ab 19. August 2023; davor `none`. § 104 ab 1. Jänner 2025 (`LTI40051664`);
frühere Fassungen sind nicht gelesen.

**Übergang (§ 152):** Wer vor dem 1. Jänner 2017 als pädagogische Fachkraft begonnen hat, gilt als Fachkraft mit Ferien
(§ 102 Abs 2, Eingabe `ferien`). Für Dienstverhältnisse von vor dem 20. September 2006 gelten die §§ 21, 23 und 29 in einer
älteren Fassung weiter; für sie gibt `ausgleich` `none`, und `aufteilung` ist für sie nicht anzuwenden.

## Befunde

* **Bei Vollbeschäftigung bleiben von den 40 Stunden 35 für die Kinderbetreuung, mit Leitung 32 oder 30
  (`betreuungszeit_ohne_leitung`, `betreuung_mit_leitung`).**

## Nicht modelliert

* @nicht-modelliert 20000488/p103/abs2/satz1: Katalog der Aufgaben der Vor- und Nachbereitung.
* @nicht-modelliert 20000488/p104/abs1: Urlaubsregeln nach Kinderbetreuungsjahr (ohne Ferien).
* @nicht-modelliert 20000488/p104/abs2: Urlaubsregeln nach Kinderbetreuungsjahr (mit Ferien).
* @nicht-modelliert 20000488/p104/abs4/litb/satz2: Grundvergütung nur für tatsächlich geleistete Stunden (Höhe nicht gerechnet).
* @nicht-modelliert 20000488/p104/abs4/s1: § 29 Abs 3 gilt sinngemäß.
* @nicht-modelliert 20000488/p104/abs5: Pflegefreistellung nach Kinderbetreuungsjahr (§ 89).
* Die Höhe der Grundvergütung (§ 109).
-/

-- Modultabelle: §§ 103, 104 Abs 3 und 4 G-VBG 2012 (Tirol): pädagogische Fachkräfte | `betreuung_mit_leitung`, `teile_ergeben_wochenzeit`

namespace AustrianLawLean.TirGVBG.Paedagogik

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 103 gerechnet ab 19. August 2023. -/
def giltAbTag : Datum := ⟨2023, 8, 19⟩

/-- Ab diesem Tag rechnet das Modell. -/
def giltAb (tag : Datum) : Bool := Datum.le giltAbTag tag

/-- Volle Wochendienstzeit in Minuten (§ 103 Abs 1). -/
def vollzeit : Nat := 2400

/-- § 103 Abs 3: Leitungsstunden in Minuten bei Vollbeschäftigung; `gruppen = 0` heißt keine Leitung. -/
def leitungVoll (gruppen : Nat) : Nat :=
  if gruppen == 0 then 0 else if gruppen ≤ 3 then 180 else 300

/-- Die drei Anteile der Wochendienstzeit in Minuten. -/
structure Aufteilung where
  betreuung : Rat
  vorbereitung : Rat
  leitung : Rat

/-- § 103: die Aufteilung der Wochendienstzeit bei einer Beschäftigung von `minuten` je Woche, `gruppen` geleitet. Mehr als
    40 Stunden: `none`.
    @key 20000488/p103/abs1
    @key 20000488/p103/abs2/satz2
    @key 20000488/p103/abs3
    @key 20000488/p103/abs4 -/
def aufteilung (tag : Datum) (minuten gruppen : Nat) : Option Aufteilung :=
  if !giltAb tag || decide (vollzeit < minuten) then none
  else
    let q : Rat := (minuten : Rat) / (vollzeit : Rat)
    let l := leitungVoll gruppen
    some ⟨((vollzeit - 300 - l : Nat) : Rat) * q, 300 * q, (l : Rat) * q⟩

/-- § 104 Abs 3: Sind `tage` Anwesenheitstage zu Beginn und am Ende der Hauptferien (zusammen) Pflicht? `ferien`: Fachkraft mit
    Ferien (§ 102 Abs 2). Über sechs Tage gibt Abs 3 keine Pflicht (`.nein`; Abs 4 erlaubt Heranziehung).
    @key 20000488/p104/abs3 -/
def anwesenheitspflicht (tag : Datum) (ferien : Bool) (interesse : Wertung) (tage : Nat) : Option Wertung :=
  if Datum.lt tag ⟨2025, 1, 1⟩ then none
  else some (und (ofBool (ferien && decide (tage ≤ 6))) interesse)

/-- § 104 Abs 4 Satz 1: Darf eine Fachkraft mit Ferien außerhalb des Kindergartenjahres herangezogen werden? `.ja` heißt
    ‚kann‘.
    @key 20000488/p104/abs4/satz1 -/
def heranziehungZulaessig (tag : Datum) (ferien : Bool) (interesse : Wertung) : Option Wertung :=
  if Datum.lt tag ⟨2025, 1, 1⟩ then none else some (und (ofBool ferien) interesse)

/-- § 104 Abs 4: die Stunden einer Woche außerhalb des Kindergartenjahres in Minuten, geteilt nach ihrer Behandlung. -/
structure Ausgleich where
  /-- Freizeit 1:1 bis zum Ende des nächsten Kinderbetreuungsjahres oder Grundvergütung für Überstunden (Wahl). -/
  nachAbsatz4 : Nat
  /-- Zwischen der eigenen Teilzeit und 40 Stunden: offen, ob Abs 4 gilt. -/
  offen : Nat
  /-- Über 40 Stunden: nicht nach Abs 4. -/
  nichtNachAbsatz4 : Nat
  deriving DecidableEq, Repr

/-- § 104 Abs 4 Satz 2: ‚soweit‘ die Wochendienstzeit nach § 103 nicht überschritten wird. `beschaeftigung`: die eigene
    Wochendienstzeit, `wochenMinuten`: die in dieser Woche herangezogenen Stunden. Für Dienstverhältnisse von vor dem
    20. September 2006 (§ 152 Abs 2: andere Überstundenregel): `none`.
    @key 20000488/p104/abs4/satz2
    @key 20000488/p104/abs4/lita
    @key 20000488/p104/abs4/litb/satz1 -/
def ausgleich (tag dienstbeginn : Datum) (ferien : Bool) (beschaeftigung wochenMinuten : Nat) : Option Ausgleich :=
  if Datum.lt tag ⟨2025, 1, 1⟩ || Datum.lt dienstbeginn ⟨2006, 9, 20⟩ || !ferien || decide (vollzeit < beschaeftigung)
  then none
  else some ⟨min wochenMinuten beschaeftigung, min wochenMinuten vollzeit - beschaeftigung, wochenMinuten - vollzeit⟩

/-! ## Sätze -/

/-- Die drei Anteile ergeben zusammen die Beschäftigung (für gültige Tage). -/
theorem teile_ergeben_wochenzeit (t : Datum) (h : giltAb t = true) (m g : Nat) (hm : m ≤ 2400) (a : Aufteilung)
    (ha : aufteilung t m g = some a) : a.betreuung + a.vorbereitung + a.leitung = (m : Rat) := by
  have hm' : decide (vollzeit < m) = false := decide_eq_false (by unfold vollzeit; omega)
  have hl : leitungVoll g ≤ 2100 := by
    unfold leitungVoll
    split
    · omega
    · split <;> omega
  simp only [aufteilung, h, hm', Bool.not_true, Bool.false_or, Bool.false_eq_true, ite_false, Option.some.injEq] at ha
  subst ha
  have hc : ((vollzeit - 300 - leitungVoll g : Nat) : Rat) + 300 + (leitungVoll g : Rat) = 2400 := by
    have : vollzeit - 300 - leitungVoll g + 300 + leitungVoll g = 2400 := by unfold vollzeit; omega
    exact_mod_cast this
  have hq : (vollzeit : Rat) = 2400 := rfl
  simp only [hq]
  rw [← Rat.add_mul, ← Rat.add_mul, hc, Rat.mul_comm, Rat.div_mul_cancel (by decide)]

/-- Ohne Leitung: 35 Stunden Kinderbetreuung bei Vollbeschäftigung. -/
theorem betreuungszeit_ohne_leitung : (aufteilung ⟨2026, 9, 1⟩ 2400 0).map (·.betreuung) = some 2100 := by decide +kernel

/-- Mit Leitung von bis zu drei Gruppen 32 Stunden, ab vier 30 Stunden. -/
theorem betreuung_mit_leitung : (aufteilung ⟨2026, 9, 1⟩ 2400 3).map (·.betreuung) = some 1920 ∧
    (aufteilung ⟨2026, 9, 1⟩ 2400 4).map (·.betreuung) = some 1800 := by decide +kernel

example : (aufteilung ⟨2026, 9, 1⟩ 1200 1).map (fun a => (a.betreuung, a.vorbereitung, a.leitung)) = some (960, 150, 90) ∧
    (aufteilung ⟨2026, 9, 1⟩ 2401 0).map (·.betreuung) = none ∧ (aufteilung ⟨2023, 8, 18⟩ 2400 0).map (·.betreuung) = none := by
  decide +kernel

/-- Die Wochenzeit ist dieselbe wie beim Normaldienstplan der übrigen Vertragsbediensteten (§ 22 Abs 2): 40 Stunden. -/
example : vollzeit = 40 * 60 := by decide

example : anwesenheitspflicht ⟨2027, 7, 5⟩ true .ja 6 = some .ja ∧ anwesenheitspflicht ⟨2027, 7, 5⟩ true .ja 7 = some .nein ∧
    anwesenheitspflicht ⟨2027, 7, 5⟩ false .ja 3 = some .nein ∧ anwesenheitspflicht ⟨2027, 7, 5⟩ true .offen 6 = some .offen ∧
    heranziehungZulaessig ⟨2027, 8, 1⟩ true .ja = some .ja ∧ heranziehungZulaessig ⟨2027, 8, 1⟩ true .offen = some .offen ∧
    heranziehungZulaessig ⟨2027, 8, 1⟩ false .ja = some .nein := by
  decide +kernel

/-- Vollzeit mit 42 Stunden: 40 nach Abs 4, 2 nicht. Teilzeit 20 Stunden mit 30 Stunden: 20 nach Abs 4, 10 offen. -/
example : ausgleich ⟨2027, 8, 1⟩ ⟨2020, 9, 1⟩ true 2400 2520 = some ⟨2400, 0, 120⟩ ∧
    ausgleich ⟨2027, 8, 1⟩ ⟨2020, 9, 1⟩ true 1200 1800 = some ⟨1200, 600, 0⟩ ∧
    ausgleich ⟨2027, 8, 1⟩ ⟨2006, 9, 19⟩ true 2400 100 = none ∧ ausgleich ⟨2027, 8, 1⟩ ⟨2020, 9, 1⟩ false 2400 100 = none := by
  decide +kernel

end AustrianLawLean.TirGVBG.Paedagogik
