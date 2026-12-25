import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Fristen in Insolvenzverfahren im Frühjahr 2020 (§ 7 Abs 1 2. COVID-19-JuBG)

Die Tagesfristen der Parteien und Beteiligten in Insolvenzverfahren. Anders als in den übrigen Verfahren (§ 1 1. COVID-19-JuBG, Neubeginn am 1. Mai)
gilt hier die Unterbrechung nicht: Die bereits unterbrochenen Fristen beginnen mit der Kundmachung des 2. COVID-19-JuBG neu zu laufen.

Fassung: RIS, Fassung vom 10. April 2020 (§ 7 in der Fassung vom 28. Juni 2021 unverändert), CC BY 4.0. 2. COVID-19-Justiz-Begleitgesetz § 7 (`NOR40222511`).

Geltung: § 17 des Gesetzes (`NOR40222521`, seit 2021 `NOR40235191`: §§ 6, 7 und 11 außer Kraft mit 30. Juni 2021). Kundgemacht mit BGBl. I Nr. 24/2020 am 4. April 2020. Das Gesetz ist außer Kraft; für Fristen aus dem Frühjahr 2020 bleibt die Regel maßgebend.

* **§ 7 Abs 1:** „In Insolvenzverfahren ist § 1 1. COVID-19-JuBG, BGBl. I Nr. 16/2020 nicht anzuwenden. Durch diese Bestimmung bereits unterbrochene Fristen
  beginnen neu zu laufen; bei Berechnung einer Frist nach § 125 Abs. 1 ZPO wird der Tag nicht mitgerechnet, an dem das Bundesgesetzblatt, das die
  Verlautbarung dieses Bundesgesetzes enthält, herausgegeben und versendet wird.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Befund:** War eine Tagesfrist in einem Insolvenzverfahren schon unterbrochen, beginnt sie am 4. April 2020 von vorne und wartet nicht bis Mai (`insolvenzfrist_2020_beispiele`).

## Annahmen

* Die Frist läuft nach Tagen (§ 125 Abs 1 ZPO) und ist eine verfahrensrechtliche Frist in einem Insolvenzverfahren; Leistungsfristen und Klagefristen
  (§ 2 1. COVID-19-JuBG) sind nicht hier.
* Das Gericht hat die Frist nicht nach § 7 Abs 2 verlängert.
* Wer die Unterbrechung nach § 1 betraf (ein Ereignis bis zum 4. April mit einem letzten Tag ab dem 22. März), dessen Frist beginnt neu; die Fassung von
  § 1, die am 22. März in Kraft trat, hatte auch Ereignisse nach ihrem Inkrafttreten erfasst.

## Nicht modelliert

* @nicht-modelliert 20011115/p7/abs2: Die Verlängerung durch das Gericht (höchstens um 90 Tage) ist eine Entscheidung im einzelnen Verfahren.
* @nicht-modelliert 20011115/p7/abs3: Die Voraussetzungen der Verlängerung der Fristen der §§ 11 Abs 2, 25a und 26a IO.
* @nicht-modelliert 20011115/p7/abs5: Die Einvernahme vor der Verlängerung.
* @nicht-modelliert 20011115/p7/abs6: Bekanntmachung und Anfechtbarkeit des Beschlusses.
* § 5 1. COVID-19-JuBG (Mahnung nach § 156a IO) und § 11 2. COVID-19-JuBG (Stundung der Zahlungsplanraten) sind keine Fristenregeln und nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1 2. COVID-19-JuBG (Fristen in Insolvenzverfahren beginnen am Tag der Kundmachung neu) | `insolvenzfrist_2020_beispiele`, `tagesfristEnde_nach_der_kundmachung`

namespace AustrianLawLean.IO.FristenFruehjahr2020

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (inKraft)

/-- § 7 Abs 1: der Tag, an dem das Bundesgesetzblatt herausgegeben wurde (BGBl. I Nr. 24/2020), 4. April 2020. Er wird nicht mitgerechnet. -/
def kundmachung : Tag := tagNr 2020 4 4

/-- **§ 7 Abs 1 mit § 126 Abs 2 ZPO:** Letzter Tag einer Tagesfrist in einem Insolvenzverfahren. War die Frist von § 1 1. COVID-19-JuBG erfasst (Ereignis
    bis zur Kundmachung, rechnerisches Ende ab dem 22. März 2020), läuft sie ab der Kundmachung neu; sonst gewöhnlich.
    * @key 20011115/p7/abs1 -/
def tagesfristEnde (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Tag :=
  let gewoehnlich := AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k ereignis tage
  if decide (ereignis ≤ kundmachung) && decide (inKraft ≤ gewoehnlich) then
    AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k kundmachung tage
  else gewoehnlich

/-- Ein Ereignis nach der Kundmachung lässt die Rechnung unberührt. -/
theorem tagesfristEnde_nach_der_kundmachung (k : Fristkalender) (ereignis : Tag) (tage : Nat) (h : kundmachung < ereignis) :
    tagesfristEnde k ereignis tage = AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k ereignis tage := by
  simp [tagesfristEnde, Nat.not_le.mpr h]

/-- **§ 7 Abs 1, Grenztage an einer 14-tägigen Frist:** Zustellung am 6. März 2020: Ende 20. März, vor dem Inkrafttreten, bleibt. Am 7. März: rechnerisch
    Samstag, 21. März, also noch offen (23. März), neu ab dem 4. April, 18. April ist ein Samstag, daher 20. April. Zustellung am 4. und am 5. April:
    20. April (Ende Samstag, 18. April, bzw. Sonntag, 19. April). -/
theorem insolvenzfrist_2020_beispiele :
    tagesfristEnde (argKalender .offen) (tagNr 2020 3 6) 14 = tagNr 2020 3 20 ∧
    tagesfristEnde (argKalender .offen) (tagNr 2020 3 7) 14 = tagNr 2020 4 20 ∧
    tagesfristEnde (argKalender .offen) (tagNr 2020 4 4) 14 = tagNr 2020 4 20 ∧
    tagesfristEnde (argKalender .offen) (tagNr 2020 4 5) 14 = tagNr 2020 4 20 := by decide +kernel

end AustrianLawLean.IO.FristenFruehjahr2020
