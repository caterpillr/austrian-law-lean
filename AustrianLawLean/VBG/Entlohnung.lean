import AustrianLawLean.GehG.Gehaltsschema

/-!
# Vertragsbedienstete des Bundes: Monatsentgelt im Entlohnungsschema v, Vorrückung, Teilzeit, besonderer Vorbildungsausgleich (§§ 19, 21, 71, 77 VBG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer 10008115)
§ 19 (`NOR40172464`), § 21 (`NOR40133907`), § 71 (`NOR40274556`, Fassungsbeginn 1. Juli 2026), § 77 (`NOR40172501`). Eine Fassung dieser Paragraphen mit Wirkung
ab 1. Jänner 2027 oder später ist im RIS nicht kundgemacht (Abfrage mit Fassungsdatum 1. 6. 2027: dieselben Dokumentnummern); ein Abschluss für 2027 ist nicht
bekannt und nicht modelliert. Die Beendigung des Dienstverhältnisses steht im Modul `VBG.Beendigung`.

Zitate:
* **§ 19 Abs 1 Satz 4 und Abs 2 Satz 1 VBG:** „Für die Einstufung und die weitere Vorrückung ist das Besoldungsdienstalter maßgebend. (2) Die Vorrückung in die
  nächsthöhere Entlohnungsstufe erfolgt mit dem ersten Tag jenes Monats, der auf den Tag folgt, an dem die oder der Vertragsbedienstete weitere zwei Jahre ihres oder seines
  Besoldungsdienstalters vollendet (Vorrückungstermin).“ Das ist, bis auf die Bezeichnung der Personen und der Stufe, der Wortlaut von § 8 Abs 2 Satz 1 GehG; das Modell verwendet dieselbe
  Rechnung (`GehG.Gehaltsschema.stufeAm`).
* **§ 21 Abs 1 VBG:** „Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil des Monatsentgelts.“
* **§ 71 Abs 1 VBG (Auszug):** „Das Monatsentgelt des vollbeschäftigten Vertragsbediensteten des Entlohnungsschemas v wird durch die Entlohnungsgruppe und in ihr durch die
  Entlohnungsstufe bestimmt und beträgt in der Entlohnungsstufe in der Entlohnungsgruppe v1 v2 v3 v4 v5 Euro 1 3 635,2 2 845,8 2 560,6 2 419,3 2 325,3 2 4 029,1 2 906,0 2 603,9 2 449,2 2 345,1 […]
  18 5 922,9 4 422,1 3 355,5 3 021,4 2 637,7“ (alle 21 Stufen als `monatsentgeltTabelle`, mit den Stufen 19 bis 21, in denen v1 und v2 keinen Betrag haben (im RIS-Text zwei Bindestriche); die Beträge stammen aus
  dem RIS-Text vom 9. 12. 2026).
* **§ 71 Abs 1a Satz 1 VBG:** „Wird eine Vertragsbedienstete oder ein Vertragsbediensteter gemäß Abs. 1 vorübergehend, aber für einen sechs Monate überschreitenden Zeitraum mit einem Arbeitsplatz betraut,
  der einer höheren Entlohnungsgruppe des Entlohnungsschemas v zugeordnet ist, gebührt für die Dauer dieser Verwendung das Monatsentgelt dieser Entlohnungsgruppe.“
* **§ 77 Abs 1 und 2 VBG:** „Wird eine Vertragsbedienstete oder ein Vertragsbediensteter in die Entlohnungsgruppe v1 erstmalig eingereiht oder überstellt, vermindert sich ihr oder sein Besoldungsdienstalter
  zusätzlich zu einem allfälligen Vorbildungsausgleich nach § 15 um zwei Jahre, solange sie oder er keine abgeschlossene Hochschulbildung gemäß Anlage 1 Z 1.12 oder Z 1.12a BDG 1979 aufweist (besonderer
  Vorbildungsausgleich). (2) Schließt eine Vertragsbedienstete oder ein Vertragsbediensteter nach Abs. 1 später eine Hochschulbildung gemäß Anlage 1 Z 1.12 oder Z 1.12a BDG 1979 ab oder wird sie oder er in
  eine andere Entlohnungsgruppe überstellt, ist ihr oder sein Besoldungsdienstalter um zwei Jahre zu verbessern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §19" --gericht Justiz`, ebenso `VBG §21`, `VBG §71` und `VBG §77` (OGH als Gericht der Vertragsbediensteten); für §§ 21, 71 und 77 gibt es keinen Rechtssatz. Zu § 19 gibt es einen Rechtssatz, der die Anrechnung von Vordienstzeiten betrifft (nicht modelliert):
* **OGH RS0115874 (9 ObA 175/01b u. a.):** „Auch die in der Dienstrechts-Novelle 1999 geschaffene Übergangsregelung, die die weitere Anwendung der bisherigen (gemeinschaftsrechtswidrigen), die Anrechenbarkeit von Vordienstzeiten beschränkenden Bestimmungen des VBG auf vor dem 17. 6. 1998 eingetretene Vertragsbedienstete bewirken soll, ist selbst gemeinschaftsrechtswidrig und unanwendbar.“
Zur Rechnung mit zwei Jahren und dem Monatsersten (§ 19 Abs 2) und zu den Beträgen der Tabelle wurde keine Entscheidung gefunden; die Tabelle ist Gesetzeswortlaut (siehe auch `GehG.Gehaltsschema` für das Beamtenrecht).

## Befunde

* **Die Tabelle steigt in jeder Entlohnungsgruppe (`monatsentgeltTabelle_steigend`):** In v1 bis v5 ist das Monatsentgelt in jeder höheren Stufe höher; in der ersten Stufe liegt v1 über v2 über v3 bis v5.
* **Vorrückung wie im Beamtenrecht (`vbg_stufe_wie_beamte`):** Dasselbe Besoldungsdienstalter führt in v2 zur Stufe 4 am 9. 12. 2026, wenn es am 17. 3. 2020 begann; die Stufe zählt wie bei der Beamtin alle zwei Jahre.
* **Der besondere Vorbildungsausgleich in v1 kostet eine Entlohnungsstufe (`ohne_hochschulbildung_eine_stufe_weniger`):** Wer ohne abgeschlossene Hochschulbildung in v1 eingereiht wird, hat zwei Jahre weniger Besoldungsdienstalter
  und damit (ohne Höchststufe) genau eine Entlohnungsstufe weniger; ein späterer Abschluss holt sie wieder auf. Bei 48 Monaten Besoldungsdienstalter sind das in v1 monatlich 249,60 Euro (Stufe 3 gegen Stufe 2) (`v1_stufe3_gegen_stufe2`).
* **Höhere Verwendung (`hoehereVerwendungEntgelt_beispiele`):** Erst eine Verwendung auf einem Arbeitsplatz der höheren Gruppe über **mehr als** sechs Monate führt zum höheren Entgelt, nach genau sechs Monaten noch nicht.

**Annahmen:** Wie bei `GehG.Gehaltsschema`: Alle Zeiten in ganzen Monaten, Besoldungsdienstalter als Beginn `bdaBeginn`. Die Rundung des Teilentgelts (§ 21 Abs 1 sagt nichts) nimmt das Modell wie § 7 Abs 3 GehG kaufmännisch (**Lesart**).
Die Stufe im besonderen Vorbildungsausgleich wird nur für eine nicht gedeckelte Stufe verglichen.

## Nicht modelliert

* Die Entlohnungsstufe in der höheren Gruppe bei vorübergehender Verwendung (§ 71 Abs 1a Satz 2 mit §§ 15, 77: Parameter), die Entlohnungsschemata I, II (§§ 11, 14), h (§ 71 Abs 2) und die fixen Monatsentgelte (§ 74), Funktionszulagen, Verwaltungsdienstzulage, Leistungsprämie, Ergänzungszulage und andere Zulagen.
* Der Vorbildungsausgleich nach § 15 (fester und individueller Ausgleich, Master- und Bachelorbereich) und die Anrechnung von Vordienstzeiten (§§ 26 ff. VBG), die Einstufung in die Entlohnungsgruppe selbst.
* Die Hemmung der Vorrückung für Vertragsbedienstete (§ 19 Abs 3 und folgende, sinngemäß GehG § 10), das Ruhen und die Sonderzahlung des Vertragsbediensteten, die Pensionsversicherung (ASVG, nicht PG 1965).
* Die Anpassung der Entgelte nach 2026 (Gehaltsabschlüsse): im RIS nicht kundgemacht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VBG.Entlohnung

open Grundlagen
open Grundlagen.Datum
open GehG.Bezuege
open GehG.Gehaltsschema

/-! ## Tabelle des Monatsentgelts (§ 71 Abs 1) -/

/-- Entlohnungsgruppen des Entlohnungsschemas v (§ 71 Abs 1). -/
inductive Entlohnungsgruppe where
  | v1
  | v2
  | v3
  | v4
  | v5
  deriving DecidableEq, Repr

/-- § 71 Abs 1 VBG: Das Monatsentgelt des vollbeschäftigten Vertragsbediensteten in Cent je Entlohnungsstufe 1, 2, … (Stufen ohne Betrag fehlen am Ende der Liste). Beträge aus dem RIS-Text vom
    9. 12. 2026 (Fassung seit 1. Juli 2026). -/
def monatsentgeltTabelle : Entlohnungsgruppe → List Nat
  | .v1 => [363520, 402910, 427870, 449070, 471450, 492670, 506850, 518580, 526200, 533780, 541400, 549000, 556460, 564030, 571520, 579110, 586700, 592290]
  | .v2 => [284580, 290600, 302310, 316200, 330230, 344000, 358490, 367680, 375090, 382440, 389860, 397330, 404940, 412370, 419860, 427270, 434740, 442210, 449660, 451790]
  | .v3 => [256060, 260390, 265620, 270050, 274250, 278680, 283010, 287460, 291770, 296360, 301160, 306010, 311050, 315770, 320790, 325640, 330540, 335550, 340280, 345280, 347720]
  | .v4 => [241930, 244920, 248460, 251730, 255260, 258810, 262220, 265750, 269280, 272790, 276350, 280000, 283410, 287060, 290600, 294270, 297980, 302140, 306310, 312750, 316900]
  | .v5 => [232530, 234510, 236460, 238320, 240300, 242270, 244230, 246040, 247820, 249460, 251250, 252920, 254860, 256580, 258420, 260130, 261950, 263770, 265490, 267320, 268230]

/-- Die höchste Entlohnungsstufe mit Betrag in der Gruppe (v1: 18, v2: 20, v3 bis v5: 21). -/
def hoechsteEntlohnungsstufe (g : Entlohnungsgruppe) : Nat := (monatsentgeltTabelle g).length

/-- § 71 Abs 1 VBG: Das Monatsentgelt in Cent in der Entlohnungsstufe `stufe` (ab 1); `none`, wenn kein Betrag angeführt ist. -/
def monatsentgelt (g : Entlohnungsgruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (monatsentgeltTabelle g)[stufe - 1]?

/-- Befund: Je höher die Entlohnungsstufe, desto höher das Monatsentgelt, in jeder Entlohnungsgruppe. -/
theorem monatsentgeltTabelle_steigend (g : Entlohnungsgruppe) :
    ((monatsentgeltTabelle g).zip (monatsentgeltTabelle g).tail).all (fun p => decide (p.1 < p.2)) = true := by
  cases g <;> decide

/-- Befund: In der ersten Entlohnungsstufe verdient v1 mehr als v2, v2 mehr als v3, v3 mehr als v4, v4 mehr als v5. -/
theorem erste_stufe_nach_gruppe :
    monatsentgelt .v1 1 = some 363520 ∧ monatsentgelt .v2 1 = some 284580 ∧ monatsentgelt .v3 1 = some 256060 ∧
    monatsentgelt .v4 1 = some 241930 ∧ monatsentgelt .v5 1 = some 232530 := by
  decide

/-- Beispiele (alle Ausgänge): Stufe 0 und Stufe 19 in v1 haben keinen Betrag, v1 Stufe 18 und v3 Stufe 21 haben einen. -/
example : monatsentgelt .v1 0 = none ∧ monatsentgelt .v1 19 = none ∧ monatsentgelt .v1 18 = some 592290 ∧ monatsentgelt .v3 21 = some 347720 := by decide

/-! ## Vorrückung (§ 19) -/

/-- Befund: Die Vorrückung der Vertragsbediensteten rechnet wie die der Beamten (§ 19 Abs 2 VBG gleich § 8 Abs 2 GehG): Beginn des Besoldungsdienstalters am 17. 3. 2020 ergibt am 9. 12. 2026 in v2 die Stufe 4 mit dem
    Monatsentgelt 3 162,00 Euro. -/
theorem vbg_stufe_wie_beamte :
    stufeAm ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ (hoechsteEntlohnungsstufe .v2) = 4 ∧
    monatsentgelt .v2 (stufeAm ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ (hoechsteEntlohnungsstufe .v2)) = some 316200 := by
  decide

/-- § 21 Abs 1 VBG: Das Monatsentgelt eines nicht vollbeschäftigten Vertragsbediensteten in Cent: der Teil `teil` von `voll` (gleiche Einheit); kaufmännisch gerundet (**Lesart**, § 7 Abs 3 GehG). -/
def teilentgelt (monatsentgelt teil voll : Nat) : Nat := teilbezug monatsentgelt teil voll

/-- Befund: Das Teilentgelt ist nie höher als das volle Monatsentgelt. -/
theorem teilentgelt_nie_mehr_als_voll (e t v : Nat) (hv : 0 < v) (ht : t ≤ v) : teilentgelt e t v ≤ e :=
  teilbezug_nie_mehr_als_voll e t v hv ht

/-- Beispiel: Halbe Arbeitszeit in v2 Stufe 4 ergibt 1 581,00 Euro. -/
example : teilentgelt 316200 20 40 = 158100 := by decide

/-- § 71 Abs 1a VBG: Das Monatsentgelt bei vorübergehender Betrauung mit einem Arbeitsplatz der höheren Entlohnungsgruppe: erst nach **mehr als** sechs Monaten das der höheren Gruppe (`hoeher`), davor das eigene (`eigenes`).
    Die Entlohnungsstufe in der höheren Gruppe ist nach § 71 Abs 1a Satz 2 „nach Maßgabe der §§ 15 und 77 zu ermitteln“ (nicht modelliert, `hoeher` ist ein Parameter). -/
def hoehereVerwendungEntgelt (eigenes hoeher dauerMonate : Nat) : Nat := if 6 < dauerMonate then hoeher else eigenes

/-- Beispiele (beide Ausgänge): Wer in v2 Stufe 4 (3 162,00 Euro) mit einem Arbeitsplatz der Gruppe v1 betraut ist, hat nach genau sechs Monaten noch das eigene Entgelt, nach sieben das der höheren Gruppe (hier v1 Stufe 4: 4 490,70 Euro; die Stufe ist
    nach Abs 1a Satz 2 zu ermitteln, hier zur Veranschaulichung dieselbe). -/
theorem hoehereVerwendungEntgelt_beispiele :
    hoehereVerwendungEntgelt 316200 449070 6 = 316200 ∧ hoehereVerwendungEntgelt 316200 449070 7 = 449070 ∧
    monatsentgelt .v2 4 = some 316200 ∧ monatsentgelt .v1 4 = some 449070 := by decide

/-! ## Besonderer Vorbildungsausgleich (§ 77) -/

/-- Die Entlohnungsstufe aus dem Besoldungsdienstalter in Monaten: 1 plus die vollen zwei Jahre (ohne Höchststufe). -/
def stufeAusBda (bdaMonate : Nat) : Nat := 1 + bdaMonate / 24

/-- § 77 Abs 1 und 2 VBG: Das Besoldungsdienstalter in Monaten in der Entlohnungsgruppe v1: ohne abgeschlossene Hochschulbildung zwei Jahre (24 Monate) weniger, sonst unverändert (der Abschluss verbessert es um zwei Jahre). -/
def bdaMonateV1 (bdaMonate : Nat) (hochschulbildung : Bool) : Nat := if hochschulbildung then bdaMonate else bdaMonate - 24

/-- Befund: Wer in v1 ohne abgeschlossene Hochschulbildung eingereiht ist und mindestens zwei Jahre Besoldungsdienstalter hat, hat genau eine Entlohnungsstufe weniger als mit Hochschulbildung
    (ohne die Höchststufe zu berücksichtigen). -/
theorem ohne_hochschulbildung_eine_stufe_weniger (bda : Nat) (h : 24 ≤ bda) :
    stufeAusBda (bdaMonateV1 bda false) + 1 = stufeAusBda (bdaMonateV1 bda true) := by
  unfold stufeAusBda bdaMonateV1
  simp only [Bool.false_eq_true, ite_false, ite_true]
  omega

/-- Befund: Hat jemand weniger als zwei Jahre, bleibt es bei Stufe 1 und es gibt keine negative Zeit. -/
theorem v1_unter_zwei_jahren_stufe_eins (bda : Nat) (h : bda < 24) : stufeAusBda (bdaMonateV1 bda false) = 1 := by
  unfold stufeAusBda bdaMonateV1
  simp only [Bool.false_eq_true, ite_false]
  omega

/-- Beispiel: 48 Monate Besoldungsdienstalter: mit Hochschulbildung Stufe 3 (monatlich 4 278,70 Euro), ohne Stufe 2 (4 029,10 Euro); der Unterschied sind 249,60 Euro im Monat. -/
theorem v1_stufe3_gegen_stufe2 :
    stufeAusBda (bdaMonateV1 48 true) = 3 ∧ stufeAusBda (bdaMonateV1 48 false) = 2 ∧
    monatsentgelt .v1 3 = some 427870 ∧ monatsentgelt .v1 2 = some 402910 ∧
    (427870 - 402910 : Nat) = 24960 := by
  decide

end AustrianLawLean.VBG.Entlohnung
