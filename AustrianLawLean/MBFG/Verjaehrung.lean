import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Militärberufsförderungsgesetz 2004: Verjährung von Ansprüchen und Rückforderung (§ 13a MBFG 2004)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20003064. § 13a samt Überschrift tritt mit 30. Juni 2015 in Kraft (§ 14 Abs 4 Z 1 MBFG 2004, eingefügt durch
BGBl. I Nr. 65/2015); Dokumentnummer der Fassung `NOR40172098`. Eine Vorfassung ohne § 13a ist im Themenbestand nicht abgefragt.

## Geltungsbeginn

Lesart: § 13a gilt für Ansprüche, die am oder nach dem 30. Juni 2015 entstanden sind (`geltungsbeginn`). Für frühere Ansprüche und
für Entrichtungen vor diesem Tag antwortet das Modell `offen`: das Gesetz regelt Übergangsfälle nicht ausdrücklich, und die
Verjährung nach allgemeinem Recht ist nicht gerechnet.

## Zitate

* **§ 13a Abs 1 MBFG 2004:** „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem
  die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Tatbestand entstanden ist.“
* **§ 13a Abs 2 MBFG 2004:** „Das Recht auf Rückforderung zu Unrecht entrichteter Leistungen verjährt nach drei Jahren ab ihrer Entrichtung.“
* **§ 13a Abs 4 MBFG 2004:** „Die Bestimmungen des bürgerlichen Rechtes über die Hemmung und Unterbrechung der Verjährung sind mit der
  Maßgabe anzuwenden, dass die Geltendmachung eines Anspruches im Verwaltungsverfahren einer Klage gleichzuhalten ist.“

## Rechtsprechung

Keine Entscheidung zu § 13a MBFG 2004 ist abgefragt; die Regel ist nach dem Wortlaut modelliert.

## Befunde

* **Lesart der Auslösung:** § 13a nennt Leistung und Tatbestand ohne Reihenfolge („nachdem … erbracht … oder … entstanden ist“). Die
  Eingabe `entstanden` ist das frühere der beiden Daten. Ist die Geltendmachung innerhalb von drei Jahren nach dem früheren Datum, ist
  sie auch innerhalb von drei Jahren nach dem späteren Ereignis; daher ist ‚ja‘ sicher. Welches Ereignis zählt, fragt das Modell nicht.
* Eine Geltendmachung vor dem Entstehen oder eine Rückforderung vor der Entrichtung ist unmöglich; das Modell antwortet `offen`, nicht
  `ja`.
* Ist die Frist verstrichen, bleibt das Ergebnis `offen`: Hemmung und Unterbrechung nach § 13a Abs 4 und dem bürgerlichen Recht
  (§§ 1494 ff ABGB) sind nicht gerechnet.
* Die Dreijahresfrist endet mit dem Tag gleicher Zahl drei Jahre später; am 29. Februar zählt der 28. Februar (Lesart; das Gesetz
  regelt die Zählweise nicht, `Datum.plusJahre` mit Klemmregel).

## Nicht modelliert

* @nicht-modelliert 20003064/p13a/abs3: keine Rückforderung des trotz Verjährung Geleisteten (kein ‚verjährt‘ im Modell)
* @nicht-modelliert 20003064/p13a/abs4: Hemmung und Unterbrechung nach bürgerlichem Recht (Eingaben fehlen, Ergebnis `offen`)
* **Hemmung und Unterbrechung (§ 13a Abs 4 MBFG, §§ 1494 ff ABGB):** Eingabe fehlt; Ergebnis bei Verstreichen `offen`.
* **Feststellung des ‚anspruchsbegründenden Tatbestandes‘ und der Leistungserbringung:** Eingabe.
* **§ 13a Abs 3 MBFG** (keine Rückforderung dessen, was trotz Verjährung geleistet worden ist): nicht als Ausgang modelliert.
  Das Modell rechnet nie ‚verjährt sicher‘, daher greift Abs 3 hier nicht.
* **Verjährung nach allgemeinem Recht vor dem 30. Juni 2015:** nicht gerechnet.

## Fassung und Rechnung

Datumsangaben als `Datum` (Jahr, Monat, Tag). Dreijahresfrist mit `Datum.plusJahre`.
-/

-- Modultabelle: § 13a MBFG 2004 (Verjährung, Rückforderung) | `anspruch_nie_nein`

namespace AustrianLawLean.MBFG.Verjaehrung

open AustrianLawLean.Grundlagen

/-- Beginn des § 13a MBFG 2004: 30. Juni 2015 (§ 14 Abs 4 Z 1). -/
def geltungsbeginn : Datum := ⟨2015, 6, 30⟩

/-- Die Dreijahresfrist nach § 13a Abs 1 und 2 (Lesart der Zählweise: `plusJahre`). -/
def dreijahresfristEnde (ereignis : Datum) : Datum := Datum.plusJahre ereignis 3

/-- Anspruch nach § 13a Abs 1 MBFG 2004: geltend gemacht innerhalb von drei Jahren nach dem früheren der beiden Ereignisse (Leistung
    oder Tatbestand, Eingabe `entstanden`). `ja`, wenn rechtzeitig; sonst `offen` (Hemmung nicht gerechnet). Vor dem 30. Juni 2015 `offen`.
    @key 20003064/p13a/abs1 -/
def anspruchGeltendGemacht (entstanden geltendGemacht : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.le entstanden geltendGemacht && Datum.le geltungsbeginn entstanden &&
      Datum.le geltendGemacht (dreijahresfristEnde entstanden) then .ja
  else .offen

/-- Rückforderung nach § 13a Abs 2 MBFG 2004: innerhalb von drei Jahren ab Entrichtung.
    @key 20003064/p13a/abs2 -/
def rueckforderungRechtzeitig (entrichtet verlangt : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.le entrichtet verlangt && Datum.le geltungsbeginn entrichtet &&
      Datum.le verlangt (dreijahresfristEnde entrichtet) then .ja
  else .offen

/-! ## Beispiele -/

/-- Beispiel: entstanden am 30. Juni 2015, geltend gemacht am 30. Juni 2018 (letzter Tag der Frist). -/
example : anspruchGeltendGemacht ⟨2015, 6, 30⟩ ⟨2018, 6, 30⟩ = .ja := by decide

/-- Beispiel: einen Tag später verstrichen: `offen`, nicht `nein` (Hemmung und Unterbrechung nach Abs 4 nicht gerechnet). -/
example : anspruchGeltendGemacht ⟨2015, 6, 30⟩ ⟨2018, 7, 1⟩ = .offen := by decide

/-- Beispiel Klemmregel: entstanden am 29. Februar 2016, Frist endet am 28. Februar 2019. -/
example : anspruchGeltendGemacht ⟨2016, 2, 29⟩ ⟨2019, 2, 28⟩ = .ja ∧ anspruchGeltendGemacht ⟨2016, 2, 29⟩ ⟨2019, 3, 1⟩ = .offen := by
  decide

/-- Beispiel vor dem Geltungsbeginn: entstanden am 29. Juni 2015 ergibt `offen`, auch wenn die Frist noch laufen würde. -/
example : anspruchGeltendGemacht ⟨2015, 6, 29⟩ ⟨2015, 7, 1⟩ = .offen := by decide

/-- Beispiel Rückforderung: entrichtet am 1. Februar 2017, Rückforderung am 1. Februar 2020 ist rechtzeitig. -/
example : rueckforderungRechtzeitig ⟨2017, 2, 1⟩ ⟨2020, 2, 1⟩ = .ja := by decide

/-! ## Satz -/

/-- Ausgewiesen (entfaltet die Definition): Liegt das frühere der beiden Ereignisse in der Fassung, die Geltendmachung danach und innerhalb von drei
    Jahren nach ihm, so antwortet das Modell `ja`. -/
theorem anspruch_ja_in_frist (entstanden geltend : Datum) (h0 : Datum.le entstanden geltend = true)
    (h1 : Datum.le geltungsbeginn entstanden = true)
    (h2 : Datum.le geltend (dreijahresfristEnde entstanden) = true) :
    anspruchGeltendGemacht entstanden geltend = .ja := by
  unfold anspruchGeltendGemacht
  simp [h0, h1, h2]

/-- **Satz:** Die Frist des § 13a Abs 1 führt im Modell nie zu `nein`, weil Hemmung und Unterbrechung (Abs 4) nicht gerechnet sind. -/
theorem anspruch_nie_nein (entstanden geltend : Datum) : anspruchGeltendGemacht entstanden geltend ≠ .nein := by
  unfold anspruchGeltendGemacht
  split <;> simp

end AustrianLawLean.MBFG.Verjaehrung
