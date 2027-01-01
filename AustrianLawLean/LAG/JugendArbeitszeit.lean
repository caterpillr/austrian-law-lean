import AustrianLawLean.LAG.KinderUndJugendschutz

/-!
# Landarbeitsgesetz 2021: Arbeitszeit der Jugendlichen (§ 182 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 182 (`NOR40232801`).

Zitate:
* **§ 182 Abs 2 Satz 1 LAG:** „Die Wochenarbeitszeit der Jugendlichen darf 40 Stunden, die Tagesarbeitszeit acht Stunden nicht überschreiten.“
* **§ 182 Abs 11 Satz 3 LAG** (gekürzt): Bei Samstagsbeschäftigung beginnt die Wochenfreizeit „am Samstag spätestens um 13 Uhr“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt.

## Vergleich mit dem KJBG

Das LAG verbietet die Nachtarbeit Jugendlicher zwischen 19 und 5 Uhr (KJBG: 20 bis 6 Uhr, mit Ausnahmen) und erlaubt dem Kollektivvertrag für über 16-Jährige bis 22 Uhr. Die Ruhepause ab mehr als viereinhalb Stunden ist wie im KJBG.

## Annahmen und Lesarten

1. Zeiten sind Minuten seit Mitternacht, Dauern Stunden.
2. Die Arbeitszeiten bei mehreren Arbeitgebern werden zusammengerechnet (Abs 5).
3. Abs 9 Satz 2 („über 16 Jahre“): Ab 17 ist die Voraussetzung erfüllt, unter 16 nicht. Ob sie schon ab dem 16. Geburtstag oder erst ab dem 17. erfüllt ist, ist offen; Abs 7 sagt an anderer Stelle „ab Vollendung des 16. Lebensjahres“.
4. Überstunden sind Jugendlichen immer verboten (Abs 9 Satz 1); dafür gibt es keine eigene Funktion.
5. Abs 11: Bei Samstagsarbeit ersetzt der freie Montag den zweiten ganzen Kalendertag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 182 LAG (Arbeitszeit, Ruhe, Nacht und Wochenfreizeit der Jugendlichen) | `lag_jugend_tag_grenzen`, `lag_jugend_nacht_grenzen`, `lag_wochenfreizeit_grenzen`

namespace AustrianLawLean.LAG.JugendArbeitszeit

open Grundlagen.Wertung (Wertung)

/-- § 182 Abs 2 bis 4: Die Durchrechnung braucht alle drei Voraussetzungen und den Durchschnitt.
    @key 20011524/p182/abs3/satz1, 20011524/p182/abs3/z1, 20011524/p182/abs3/z2, 20011524/p182/abs3/z3 -/
def lag_durchrechnungJugendZulaessig (kvZulaesst erwachseneSoEingeteilt abweichungUnzumutbar : Bool) (durchschnitt40 : Bool) : Bool :=
  kvZulaesst && erwachseneSoEingeteilt && abweichungUnzumutbar && durchschnitt40

/-- § 182 Abs 2, 4 und 5: Ist die Arbeitszeit zulässig? `sonst`: Stunden bei anderen Arbeitgebern (werden zusammengerechnet). Acht und 40 Stunden, bei Durchrechnung neun und 45.
    @key 20011524/p182/abs2/satz1, 20011524/p182/abs4, 20011524/p182/abs5 -/
def lag_jugendArbeitszeitZulaessig (durchrechnung : Bool) (tag woche tagSonst wocheSonst : Nat) : Bool :=
  decide (tag + tagSonst ≤ (if durchrechnung then 9 else 8)) && decide (woche + wocheSonst ≤ (if durchrechnung then 45 else 40))

/-- § 182 Abs 2 Satz 2 mit § 155 Abs 1: In Arbeitsspitzen darf die Woche um drei Stunden auf 43 verlängert werden, wenn die Arbeitszeit im Jahresdurchschnitt nicht über 40 Stunden liegt (`jahresausgleich`).
    @key 20011524/p182/abs2/satz2 -/
def lag_jugendSpitzeWocheZulaessig (woche : Nat) (jahresausgleich : Bool) : Bool :=
  decide (woche ≤ 40) || (decide (woche ≤ 43) && jahresausgleich)

/-- § 182 Abs 6: Unter 15-Jährige im Pflicht- oder Ferialpraktikum während Ferien oder schulfreier Zeit von mehr als einer Woche: höchstens sieben und 35 Stunden.
    @key 20011524/p182/abs6/satz1, 20011524/p182/abs6/satz2 -/
def lag_praktikumFerienZulaessig (tag woche : Nat) : Bool := decide (tag ≤ 7) && decide (woche ≤ 35)

/-- § 182 Abs 6 Satz 3 und 4: Wie viele Stunden im Betrieb sind am Schultag möglich? Bei sieben oder mehr Unterrichtsstunden keine, sonst höchstens zwei.
    @key 20011524/p182/abs6/satz3, 20011524/p182/abs6/satz4 -/
def lag_praktikumSchultagBetriebStunden (unterricht : Nat) : Nat := if 7 ≤ unterricht then 0 else 2

/-- § 182 Abs 7: Mindestruhe in Stunden: unter 15 sind es 14, sonst zwölf; ab 16 kann sie bei Stallarbeit auf elf sinken, wenn binnen drei Wochen ausgeglichen wird.
    @key 20011524/p182/abs7/satz1, 20011524/p182/abs7/z1, 20011524/p182/abs7/z2, 20011524/p182/abs7/s1 -/
def lag_mindestruheStunden (alter : Nat) (stallarbeit ausgleichInDreiWochen : Bool) : Nat :=
  if alter < 15 then 14 else if decide (16 ≤ alter) && stallarbeit && ausgleichInDreiWochen then 11 else 12

/-- § 182 Abs 8: Ist die Pause ausreichend? Über viereinhalb Stunden (270 Minuten) braucht es 30 Minuten.
    @key 20011524/p182/abs8 -/
def lag_jugendPauseGenuegt (arbeitsMinuten pauseMinuten : Nat) : Bool := decide (arbeitsMinuten ≤ 270) || decide (30 ≤ pauseMinuten)

/-- § 182 Abs 9: Ist Beschäftigung zu dieser Minute verboten? Zwischen 19 und 5 Uhr; der Kollektivvertrag kann sie für über 16-Jährige bis 22 Uhr zulassen, wenn die Art der Tätigkeit es erfordert (`kvBis22`, `erforderlich`). Mit 16 Jahren ist offen, ob die Ausnahme gilt (Annahme 3).
    @key 20011524/p182/abs9/satz1, 20011524/p182/abs9/satz2 -/
def lag_jugendNachtVerboten (alter minute : Nat) (kvBis22 erforderlich : Bool) : Wertung :=
  if minute < 300 || 1320 ≤ minute then .ja
  else if minute < 1140 then .nein
  else if !kvBis22 || !erforderlich || alter < 16 then .ja
  else if alter = 16 then .offen
  else .nein

/-- § 182 Abs 10: Darf vor 6 Uhr gearbeitet werden? Unter 15 nie; regelmäßig sonst nur mit der Erst- und jährlichen Untersuchung.
    @key 20011524/p182/abs10/satz1, 20011524/p182/abs10/satz2 -/
def lag_vorSechsZulaessig (alter : Nat) (regelmaessig untersuchungen : Bool) : Bool :=
  if alter < 15 then false else !regelmaessig || untersuchungen

/-- § 182 Abs 11: Ist die Wochenfreizeit gewahrt? Zwei Kalendertage mit dem Sonntag. Nach Arbeit am Samstag beginnt sie spätestens um 13 Uhr, und der folgende Montag ist frei (Annahme 5).
    @key 20011524/p182/abs11/satz1, 20011524/p182/abs11/satz2, 20011524/p182/abs11/satz3, 20011524/p182/abs11/satz4, 20011524/p182/abs11/z1 -/
def lag_wochenfreizeitGewahrt (freieKalendertage : Nat) (sonntagFrei samstagBeschaeftigt : Bool) (samstagEndeMinute : Nat) (montagFrei : Bool) : Bool :=
  sonntagFrei && if samstagBeschaeftigt then decide (samstagEndeMinute ≤ 780) && montagFrei else decide (2 ≤ freieKalendertage)

/-- § 182 Abs 11 Z 2: Höchste Tagesarbeitszeit von Dienstag bis Freitag: nach Samstagsarbeit neun Stunden, sonst acht (Abs 2).
    @key 20011524/p182/abs11/z2 -/
def lag_tagesgrenzeDienstagBisFreitag (samstagDavorBeschaeftigt : Bool) : Nat := if samstagDavorBeschaeftigt then 9 else 8

/-- § 182 Abs 11 letzter Satz: Ist der Montag Berufsschultag, darf am Samstag davor nicht gearbeitet werden.
    @key 20011524/p182/abs11/s1 -/
def lag_samstagsarbeitZulaessig (montagBerufsschule : Bool) : Bool := !montagBerufsschule

/-- § 182 Abs 12: In Arbeitsspitzen mindestens 41 Stunden Wochenfreizeit mit Sonntag.
    @key 20011524/p182/abs12/satz1 -/
def lag_spitzenFreizeitOk (stunden : Nat) (sonntagEnthalten : Bool) : Bool := decide (41 ≤ stunden) && sonntagEnthalten

/-- § 182 Abs 13: Ersatzfreizeit in der Folgewoche in Stunden: Samstag einfach, Sonntag doppelt, beide zusammen 48 Stunden ununterbrochen.
    @key 20011524/p182/abs13/satz1, 20011524/p182/abs13/z1, 20011524/p182/abs13/z2, 20011524/p182/abs13/z3 -/
def lag_ersatzfreizeitStunden (samstagStunden sonntagStunden : Nat) : Nat :=
  if 0 < samstagStunden && 0 < sonntagStunden then 48 else samstagStunden + 2 * sonntagStunden

/-- § 182 Abs 12 Satz 2 und Abs 13 letzte Sätze: Darf in den Arbeitsspitzen während der Wochenfreizeit gearbeitet werden? Nur in besonders dringlichen Fällen (§ 164 Abs 2: etwa rasche Einbringung der Ernte wegen der Witterung), wenn das vorige Wochenende frei war und höchstens an 15 Wochenenden im Kalenderjahr.
    @key 20011524/p182/abs12/satz2, 20011524/p182/abs13/s1/satz1, 20011524/p182/abs13/s1/satz2 -/
def lag_wochenendarbeitZulaessig (besondersDringlich vorigesWochenendeFrei : Bool) (bisherImJahr : Nat) : Bool :=
  besondersDringlich && vorigesWochenendeFrei && decide (bisherImJahr < 15)

/-- **Tag und Woche:** acht und 40, bei Durchrechnung neun und 45; andere Arbeitgeber zählen mit. -/
theorem lag_jugend_tag_grenzen :
    lag_jugendArbeitszeitZulaessig false 8 40 0 0 = true ∧ lag_jugendArbeitszeitZulaessig false 9 40 0 0 = false ∧
      lag_jugendArbeitszeitZulaessig true 9 45 0 0 = true ∧ lag_jugendArbeitszeitZulaessig true 9 46 0 0 = false ∧
      lag_jugendArbeitszeitZulaessig false 5 30 4 0 = false ∧ lag_jugendArbeitszeitZulaessig false 8 35 0 6 = false ∧
      lag_praktikumFerienZulaessig 7 35 = true ∧ lag_praktikumFerienZulaessig 8 35 = false ∧
      lag_praktikumFerienZulaessig 7 36 = false ∧ lag_praktikumSchultagBetriebStunden 7 = 0 ∧
      lag_praktikumSchultagBetriebStunden 6 = 2 ∧ lag_jugendSpitzeWocheZulaessig 43 true = true ∧ lag_jugendSpitzeWocheZulaessig 41 false = false ∧
      lag_jugendSpitzeWocheZulaessig 40 false = true ∧ lag_jugendSpitzeWocheZulaessig 44 true = false ∧ lag_durchrechnungJugendZulaessig true true true true = true ∧
      lag_durchrechnungJugendZulaessig true false true true = false := by decide

/-- **Nacht, Ruhe, Pause:** 19 und 5 Uhr, mit Kollektivvertrag 22 Uhr; Ruhe 14, zwölf oder elf Stunden. -/
theorem lag_jugend_nacht_grenzen :
    lag_jugendNachtVerboten 17 1139 false false = .nein ∧ lag_jugendNachtVerboten 17 1140 false true = .ja ∧
      lag_jugendNachtVerboten 17 1140 true false = .ja ∧
      lag_jugendNachtVerboten 17 1319 true true = .nein ∧ lag_jugendNachtVerboten 17 1320 true true = .ja ∧
      lag_jugendNachtVerboten 16 1140 true true = .offen ∧ lag_jugendNachtVerboten 15 1140 true true = .ja ∧
      lag_jugendNachtVerboten 17 299 true true = .ja ∧ lag_jugendNachtVerboten 17 300 false false = .nein ∧
      lag_vorSechsZulaessig 14 false true = false ∧
      lag_vorSechsZulaessig 16 true false = false ∧ lag_vorSechsZulaessig 16 true true = true ∧
      lag_vorSechsZulaessig 16 false false = true ∧ lag_mindestruheStunden 14 true true = 14 ∧
      lag_mindestruheStunden 15 true true = 12 ∧ lag_mindestruheStunden 16 true true = 11 ∧
      lag_mindestruheStunden 16 true false = 12 ∧ lag_jugendPauseGenuegt 270 0 = true ∧
      lag_jugendPauseGenuegt 271 29 = false ∧ lag_jugendPauseGenuegt 271 30 = true := by decide

/-- **Wochenfreizeit und Ersatz:** Ende am Samstag um 13 Uhr, 41 Stunden in der Spitze, höchstens 15 Wochenenden. -/
theorem lag_wochenfreizeit_grenzen :
    lag_wochenfreizeitGewahrt 1 true true 780 true = true ∧ lag_wochenfreizeitGewahrt 1 true true 781 true = false ∧
      lag_wochenfreizeitGewahrt 1 true true 780 false = false ∧ lag_wochenfreizeitGewahrt 2 true false 0 false = true ∧
      lag_wochenfreizeitGewahrt 1 true false 0 true = false ∧ lag_wochenfreizeitGewahrt 2 false false 0 true = false ∧
      lag_tagesgrenzeDienstagBisFreitag true = 9 ∧ lag_tagesgrenzeDienstagBisFreitag false = 8 ∧ lag_samstagsarbeitZulaessig false = true ∧
      lag_samstagsarbeitZulaessig true = false ∧ lag_spitzenFreizeitOk 41 true = true ∧
      lag_spitzenFreizeitOk 40 true = false ∧ lag_ersatzfreizeitStunden 5 0 = 5 ∧ lag_ersatzfreizeitStunden 0 5 = 10 ∧
      lag_ersatzfreizeitStunden 3 3 = 48 ∧ lag_wochenendarbeitZulaessig true true 14 = true ∧
      lag_wochenendarbeitZulaessig true true 15 = false ∧ lag_wochenendarbeitZulaessig true false 0 = false ∧
      lag_wochenendarbeitZulaessig false true 0 = false := by decide

/-- Neun Stunden bei Durchrechnung, Frühbeginn ab 15 und Ersatzfreizeit schon bei je einer Stunde. -/
theorem lag_jugendzeit_grenzen :
    lag_jugendArbeitszeitZulaessig true 10 40 0 0 = false ∧
      lag_vorSechsZulaessig 15 false false = true ∧
      lag_ersatzfreizeitStunden 1 1 = 48 := by decide

end AustrianLawLean.LAG.JugendArbeitszeit
