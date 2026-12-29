import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Außerordentliche jährliche Zuwendung (§ 138)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
18. Dezember 2026. Fassung: § 138 `LTI40045409` (seit 1. Jänner 2021). Frühere Fassung (nur zum Vergleich gelesen): `LTI40043537`
(4. Jänner bis 31. Dezember 2020); § 138 regelte damals eine ‚Leistungsbelohnung‘.

**§ 138 G-VBG:** Abs 1 „gebührt eine außerordentliche jährliche Zuwendung in der Höhe von 19,11 v. H. des Monatsentgelts
eines Vertragsbediensteten des Entlohnungsschemas Gesundheit und Sozialbetreuung der Entlohnungsklasse 12,
Entlohnungsstufe 9.“ „so gebührt ihm die außerordentliche jährliche Zuwendung entsprechend seinem durchschnittlichen
Beschäftigungsausmaß im jeweiligen Kalenderjahr.“ Abs 2 „gebührt für jeden Kalendertag, für den ein Anspruch auf das
Monatsentgelt besteht, der dreihundertsechzigste Teil der außerordentlichen jährlichen Zuwendung.“ Abs 3 „ist jeweils am
15. Dezember auszuzahlen.“ „binnen einem Monat nach der Beendigung des Dienstverhältnisses auszuzahlen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 29. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG Tir 2012‘ mit §§ 107, 108, 122, 123, 128, 130) der Justiz, für § 122 auch des
Landesverwaltungsgerichts, und mit den Wörtern ‚Modellstelle Rückstufung Vertragsbedienstete‘: keine Entscheidung zum G-VBG
2012.

## Geltungsbeginn

Die Zuwendung gibt es seit 2021. Für Kalenderjahre davor geben die Funktionen `none`: Damals gab es eine
Leistungsbelohnung nach der Leistungsbeurteilung, die nicht modelliert ist. Eine Zahlungsfrist aus dem Frühjahr 2020 kann es
deshalb nicht geben (COVID-19-Sonderregeln ohne Bedeutung).

## Befunde

* **Ab 361 Tagen ergibt die Tagesrechnung mehr als die ganze Zuwendung (`tageweise_ueber_voll`):** Abs 2 gibt je Kalendertag
  ein Dreihundertsechzigstel. Wer in einem Jahr mit 365 Tagen an einem einzigen Tag keinen Entgeltanspruch hat, käme
  rechnerisch auf 364/360. Das Modell antwortet dort `none` (offen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 138 Abs 2: Ein Dreihundertsechzigstel je Kalendertag passt zur Tageszählung mit 30 Tagen je Monat, der Text sagt aber
  „Kalendertag“. Ob die Rechnung nach oben mit der vollen Zuwendung gedeckelt ist, sagt er nicht.

## Nicht modelliert

* Die Höhe des Monatsentgelts der Entlohnungsklasse 12, Stufe 9 (Anlage 6): Eingabe in Cent.
* Die Rundung auf Cent: Die Beträge sind `Rat`.
-/

-- Modultabelle: § 138 G-VBG 2012 Tirol: außerordentliche jährliche Zuwendung | `tageweise_ueber_voll`, `voll_bei_vollzeit`

namespace AustrianLawLean.TirGVBG.Jahreszuwendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende

/-- § 138 Abs 1: 19,11 % des Monatsentgelts `basisCent` (Klasse 12, Stufe 9), mal dem durchschnittlichen
    Beschäftigungsausmaß `ausmass` (1 = Vollzeit). Für Kalenderjahre `stichtagJahr` vor 2021: `none`.
    @key 20000488/p138/abs1 -/
def zuwendungCent (stichtagJahr basisCent : Nat) (ausmass : Rat) : Option Rat :=
  if stichtagJahr < 2021 then none else some ((basisCent : Rat) * 1911 / 10000 * ausmass)

/-- § 138 Abs 2: bei Anspruch auf Monatsentgelt an nur `tage` Kalendertagen je ein Dreihundertsechzigstel der Zuwendung.
    Ab 361 Tagen ergäbe die Rechnung mehr als die ganze Zuwendung; ob sie dort gedeckelt ist, sagt der Text nicht: `none`.
    @key 20000488/p138/abs2 -/
def anteilCent (voll : Rat) (tage : Nat) : Option Rat :=
  if tage ≤ 360 then some (voll * tage / 360) else none

/-- § 138 Abs 3: der Auszahlungstag im Jahr `jahr`, wenn das Dienstverhältnis das ganze Jahr besteht. -/
def auszahlungstag (jahr : Nat) : Datum := ⟨jahr, 12, 15⟩

/-- § 138 Abs 3 Satz 2: Endet das Dienstverhältnis vor dem 15. Dezember, ist die anteilige Zuwendung binnen einem Monat nach
    der Beendigung auszuzahlen. Das Fristende verschiebt sich an einem freien Tag nach der Regel des Zivilrechts (**Lesart**).
    Ab dem 15. Dezember gilt der Satz nicht, ebenso nicht vor 2021: `none`.
    @key 20000488/p138/abs3 -/
def zahlungsfrist (ende : Datum) : Option Ende :=
  if decide (ende.jahr < 2021) || Datum.le (auszahlungstag ende.jahr) ende then none
  else some (Regel.zivilrecht.ende argKalender (ende.plusMonate 1).toTag)

/-! ## Sätze -/

/-- § 138 Abs 1: Bei Vollzeit und einem Basisentgelt von 4 000 Euro sind es 764,40 Euro. -/
theorem voll_bei_vollzeit : zuwendungCent 2026 400000 1 = some 76440 := by decide +kernel

/-- § 138 Abs 1: Bei halbem Beschäftigungsausmaß die Hälfte. -/
theorem halbzeit : zuwendungCent 2026 400000 (1 / 2) = some 38220 := by decide +kernel

/-- § 138: 2020 gab es die Zuwendung noch nicht, 2021 schon. -/
theorem ab_2021 : zuwendungCent 2020 400000 1 = none ∧ zuwendungCent 2021 400000 1 = some 76440 ∧
    zahlungsfrist ⟨2020, 6, 30⟩ = none := by decide +kernel

/-- § 138 Abs 2: 360 Tage geben die ganze Zuwendung, 180 die halbe. -/
theorem anteil_grenzen :
    anteilCent 76440 360 = some 76440 ∧ anteilCent 76440 180 = some 38220 ∧ anteilCent 76440 0 = some 0 := by
  decide +kernel

/-- § 138 Abs 2: Ab 361 Tagen läge die Tagesrechnung über der vollen Zuwendung. -/
theorem tageweise_ueber_voll (voll : Rat) (h : 0 < voll) (tage : Nat) (ht : 361 ≤ tage) :
    anteilCent voll tage = none ∧ voll < voll * tage / 360 := by
  have h360 : ¬ tage ≤ 360 := by omega
  refine ⟨by simp [anteilCent, h360], ?_⟩
  have hc : (360 : Rat) < (tage : Rat) := by
    have : (360 : Nat) < tage := by omega
    exact_mod_cast this
  have h3 : voll * 360 < voll * (tage : Rat) := Rat.mul_lt_mul_of_pos_left hc h
  rw [Rat.lt_div_iff (by decide)]
  exact h3

example : (76440 : Rat) < 76440 * (364 : Nat) / 360 := (tageweise_ueber_voll 76440 (by decide) 364 (by decide)).2

/-- § 138 Abs 3: Ende am 14. Dezember: Frist bis 14. Jänner; ab dem 15. Dezember gilt Satz 2 nicht. -/
theorem zahlungsfrist_grenze :
    zahlungsfrist ⟨2026, 12, 14⟩ = some (Regel.zivilrecht.ende argKalender (⟨2027, 1, 14⟩ : Datum).toTag) ∧
      zahlungsfrist ⟨2026, 12, 15⟩ = none := by decide +kernel

end AustrianLawLean.TirGVBG.Jahreszuwendung
