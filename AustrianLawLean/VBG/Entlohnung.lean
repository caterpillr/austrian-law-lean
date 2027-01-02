import AustrianLawLean.GehG.Gehaltsschema

/-!
# Vertragsbedienstete des Bundes: Monatsentgelt im Entlohnungsschema v, Vorrückung, Teilzeit, besonderer Vorbildungsausgleich (§§ 19, 21, 71, 77 VBG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0, am Text der Fassung vom 1. Jänner 2027 wieder gelesen (dieselben Dokumentnummern, die Beträge stimmen überein). Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 19 (`NOR40172464`), § 21 (`NOR40133907`), § 71 (`NOR40274556`, Fassungsbeginn 1. Juli 2026), § 77 (`NOR40172501`), § 84c (`NOR40274562`). Eine Fassung dieser Paragraphen mit Wirkung
ab 1. Jänner 2027 oder später ist im RIS nicht kundgemacht (Abfrage mit Fassungsdatum 1. 6. 2027: dieselben Dokumentnummern); ein Abschluss für 2027 ist nicht
bekannt und nicht modelliert. Personenkreis: Vertragsbedienstete des Bundes; die §§ 71 und 77 betreffen die Entlohnungsschemata v und h (§ 64). Beamtinnen und Beamte sowie Landes- und Gemeindebedienstete fallen nicht darunter.

Die Beendigung des Dienstverhältnisses steht im Modul `VBG.Beendigung`, die Entlohnungsschemata I und II in `VBG.Entgeltschemata`, der Vorbildungsausgleich
und die Überstellung in `VBG.Einstufung`, Anfall, Auszahlung und Verjährung in `VBG.Bezuege`.

Zitate:
* **§ 19 Abs 1 Satz 4 und Abs 2 Satz 1 VBG:** „Für die Einstufung und die weitere Vorrückung ist das Besoldungsdienstalter maßgebend. (2) Die Vorrückung in die
  nächsthöhere Entlohnungsstufe erfolgt mit dem ersten Tag jenes Monats, der auf den Tag folgt, an dem die oder der Vertragsbedienstete weitere zwei Jahre ihres oder seines
  Besoldungsdienstalters vollendet (Vorrückungstermin).“ Das ist, bis auf die Bezeichnung der Personen und der Stufe, der Wortlaut von § 8 Abs 2 Satz 1 GehG; das Modell verwendet dieselbe
  Rechnung (`GehG.Gehaltsschema.stufeAm`).
* **§ 19 Abs 1 Satz 1 und 2 VBG:** „Das Monatsentgelt beginnt in der Entlohnungsstufe 1. Wenn für die Entlohnungsstufe der oder des Vertragsbediensteten kein Betrag angeführt ist, gebührt ihr oder ihm das Monatsentgelt der niedrigsten Entlohnungsstufe derselben Entlohnungsgruppe, für die ein Betrag angeführt ist.“
* **§ 19 Abs 2 Satz 2 und 3 VBG:** „Ebenso werden Maßnahmen und Ansprüche, die sich aus der Vollendung eines bestimmten Besoldungsdienstalters ergeben, mit dem ersten Tag des auf die Vollendung folgenden Monats wirksam. Jede Änderung des Besoldungsdienstalters, ob durch tatsächlichen Zeitablauf oder durch rechtliche Anordnung, wird unmittelbar für die Einstufung und für die Verweildauer in der sich aus dem Besoldungsdienstalter ergebenden Entlohnungsstufe wirksam.“
* **§ 21 Abs 1 VBG:** „Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil des Monatsentgelts.“
* **§ 21 Abs 2 VBG:** „§ 12f GehG ist sinngemäß anzuwenden.“ (§ 12f GehG, `NOR40133915`: Vertretungsabgeltung für die ständige Stellvertretung teilbeschäftigter Vorgesetzter mit abgegoltenen Mehrleistungen.)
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

* **§ 71 Abs 2 VBG (Auszug):** „Das Monatsentgelt des vollbeschäftigten Vertragsbediensteten des Entlohnungsschemas h wird durch die Entlohnungsgruppe und in ihr durch die Entlohnungsstufe bestimmt“ (alle 21 Stufen als `monatsentgeltTabelleH`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §19" --gericht Justiz`, ebenso `VBG §21`, `VBG §71` und `VBG §77` (OGH als Gericht der Vertragsbediensteten); für §§ 21, 71 und 77 gibt es keinen Rechtssatz. Zu § 19 gibt es einen Rechtssatz, der die Anrechnung von Vordienstzeiten betrifft (nicht modelliert):
* **OGH RS0115874 (9 ObA 175/01b u. a.):** »Auch die in der Dienstrechts-Novelle 1999 geschaffene Übergangsregelung, die die weitere Anwendung der bisherigen (gemeinschaftsrechtswidrigen), die Anrechenbarkeit von Vordienstzeiten beschränkenden Bestimmungen des VBG auf vor dem 17. 6. 1998 eingetretene Vertragsbedienstete bewirken soll, ist selbst gemeinschaftsrechtswidrig und unanwendbar.«
Zur Rechnung mit zwei Jahren und dem Monatsersten (§ 19 Abs 2) und zu den Beträgen der Tabelle wurde keine Entscheidung gefunden; die Tabelle ist Gesetzeswortlaut (siehe auch `GehG.Gehaltsschema` für das Beamtenrecht).

## Befunde

* **Die Tabelle steigt in jeder Entlohnungsgruppe (`monatsentgeltTabelle_steigend`):** In v1 bis v5 ist das Monatsentgelt in jeder höheren Stufe höher; in der ersten Stufe liegt v1 über v2 über v3 bis v5.
* **Vorrückung wie im Beamtenrecht (`vbg_stufe_wie_beamte`):** Dasselbe Besoldungsdienstalter führt in v2 zur Stufe 4 am 9. 12. 2026, wenn es am 17. 3. 2020 begann; die Stufe zählt wie bei der Beamtin alle zwei Jahre.
* **Der besondere Vorbildungsausgleich in v1 kostet eine Entlohnungsstufe (`ohne_hochschulbildung_eine_stufe_weniger`):** Wer ohne abgeschlossene Hochschulbildung in v1 eingereiht wird, hat zwei Jahre weniger Besoldungsdienstalter
  und damit (ohne Höchststufe) genau eine Entlohnungsstufe weniger; ein späterer Abschluss holt sie wieder auf. Bei 48 Monaten Besoldungsdienstalter sind das in v1 monatlich 249,60 Euro (Stufe 3 gegen Stufe 2) (`v1_stufe3_gegen_stufe2`).
* **Höhere Verwendung (`hoehereVerwendungEntgelt_beispiele`):** Erst eine Verwendung auf einem Arbeitsplatz der höheren Gruppe über **mehr als** sechs Monate führt zum höheren Entgelt, nach genau sechs Monaten noch nicht.

## Spannungen

### § 19 Abs 1 Satz 2 VBG: Stufen über dem letzten Betrag
**Art:** Wortlaut
**Wortlaut:** Fehlt für die Stufe ein Betrag, gebührt das Entgelt „der niedrigsten Entlohnungsstufe“, für die ein Betrag angeführt ist. Nach dem Wortlaut erhielte jemand über der letzten Stufe mit Betrag (v1 ab Stufe 19) das Anfangsentgelt.
**Rechtsprechung:** keine gefunden.
**Modell:** Fehlt der Betrag oberhalb der letzten Stufe, ist die Höhe offen; zwei Lesarten (`lesartNiedrigste`, `lesartHoechste`) sind benannt. Fehlen Beträge am Anfang einer Tabelle, gilt die niedrigste Stufe mit Betrag.

**Annahmen:** Wie bei `GehG.Gehaltsschema`: Alle Zeiten in ganzen Monaten, Besoldungsdienstalter als Beginn `bdaBeginn`. Das Teilentgelt ist kaufmännisch auf ganze Cent gerundet (§ 18 Abs 3 VBG, `VBG.Bezuege`).
Die Stufe im besonderen Vorbildungsausgleich wird nur für eine nicht gedeckelte Stufe verglichen.

## Nicht modelliert

@nicht-modelliert 10008115/p71/abs1a/satz2: Die Stufe in der höheren Gruppe nach §§ 15 und 77 ist Eingabe (höherer Betrag als Parameter)

* Die Entlohnungsstufe in der höheren Gruppe bei vorübergehender Verwendung (§ 71 Abs 1a Satz 2 mit §§ 15, 77: Parameter), und die Vorrückung im Entlohnungsschema h, die wie in Schema v über `stufeAm` läuft. Die fixen Monatsentgelte (§ 74), die Funktionszulage (§ 73) und andere Zulagen stehen in
  `VBG.VerwaltungBezuege`.
* Die Anrechnung von Vordienstzeiten (§ 26 VBG), die Einstufung in die Entlohnungsgruppe selbst.
* Die Pensionsversicherung (ASVG, nicht PG 1965).
* Die Anpassung der Entgelte nach 2026 (Gehaltsabschlüsse): im RIS nicht kundgemacht.

Mutation: Die Überlebenden an `monatsentgeltTabelle` sind einzelne Beträge, die keine Beispiele festhalten; die an `vertretungMuster` sind
Beispieldaten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 21, 71, 77 VBG (Monatsentgelt der Entlohnungsschemata v und h, Vorrückung, Teilentgelt, besonderer Vorbildungsausgleich) | `vbg_teilzeit_vertretung_nur_ohne_eigene_abgeltung`, `vbg_stufe_ueber_letztem_betrag_offen`, `monatsentgeltTabelle_steigend`, `vbg_stufe_wie_beamte`, `teilentgelt_nie_mehr_als_voll`, `hoehereVerwendungEntgelt_beispiele`, `ohne_hochschulbildung_eine_stufe_weniger`, `v1_unter_zwei_jahren_stufe_eins`, `v1_stufe3_gegen_stufe2`, `vbg_schema_h_spaltensummen`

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
    9. 12. 2026 (Fassung seit 1. Juli 2026). @key 10008115/p71/abs1 -/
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

/-- § 71 Abs 1 mit § 84c Abs 2: Das Monatsentgelt in Cent. Abweichend von § 71 Abs 1 gebührt in v1 Stufe 1, wer die Ausbildungsphase bis zum Ablauf des
    31. Dezember 2022 abgeschlossen hat, 3 814,00 Euro, bis die Stufe 2 erreicht ist.
    @key 10008115/p84c/abs2 -/
def monatsentgeltMit84c (g : Entlohnungsgruppe) (stufe : Nat) (ausbildungsphaseBis2022Abgeschlossen : Bool) : Option Nat :=
  if g == .v1 && stufe == 1 && ausbildungsphaseBis2022Abgeschlossen then some 381400 else monatsentgelt g stufe

example : monatsentgeltMit84c .v1 1 true = some 381400 ∧ monatsentgeltMit84c .v1 1 false = some 363520 ∧
    monatsentgeltMit84c .v1 2 true = some 402910 ∧ monatsentgeltMit84c .v2 1 true = some 284580 ∧ monatsentgeltMit84c .v1 0 true = none := by decide

/-- Befund: Die Spaltensummen stimmen mit einer getrennten Auslesung der Tabelle des § 71 Abs 1 im RIS überein. -/
theorem vbg_schema_v_spaltensummen :
    (monatsentgeltTabelle .v1).sum = 9233410 ∧ (monatsentgeltTabelle .v2).sum = 7581650 ∧ (monatsentgeltTabelle .v3).sum = 6343440 ∧
    (monatsentgeltTabelle .v4).sum = 5818920 ∧ (monatsentgeltTabelle .v5).sum = 5272860 := by decide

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

/-- § 21 Abs 1 VBG: Das Monatsentgelt eines nicht vollbeschäftigten Vertragsbediensteten in Cent: der Teil `teil` von `voll` (gleiche Einheit); kaufmännisch gerundet (§ 18 Abs 3).
    @key 10008115/p21/abs1 -/
def teilentgelt (monatsentgelt teil voll : Nat) : Nat := teilbezug monatsentgelt teil voll

/-- Befund: Das Teilentgelt ist nie höher als das volle Monatsentgelt. -/
theorem teilentgelt_nie_mehr_als_voll (e t v : Nat) (hv : 0 < v) (ht : t ≤ v) : teilentgelt e t v ≤ e :=
  teilbezug_nie_mehr_als_voll e t v hv ht

/-- Beispiel: Halbe Arbeitszeit in v2 Stufe 4 ergibt 1 581,00 Euro. -/
example : teilentgelt 316200 20 40 = 158100 := by decide

/-- § 71 Abs 1a VBG: Das Monatsentgelt bei vorübergehender Betrauung mit einem Arbeitsplatz der höheren Entlohnungsgruppe: erst nach **mehr als** sechs Monaten das der höheren Gruppe (`hoeher`), davor das eigene (`eigenes`).
    Die Entlohnungsstufe in der höheren Gruppe ist nach § 71 Abs 1a Satz 2 „nach Maßgabe der §§ 15 und 77 zu ermitteln“ (nicht modelliert, `hoeher` ist ein Parameter).
    @key 10008115/p71/abs1a/satz1 -/
def hoehereVerwendungEntgelt (eigenes hoeher dauerMonate : Nat) : Nat := if 6 < dauerMonate then hoeher else eigenes

/-- Beispiele (beide Ausgänge): Wer in v2 Stufe 4 (3 162,00 Euro) mit einem Arbeitsplatz der Gruppe v1 betraut ist, hat nach genau sechs Monaten noch das eigene Entgelt, nach sieben das der höheren Gruppe (hier v1 Stufe 4: 4 490,70 Euro; die Stufe ist
    nach Abs 1a Satz 2 zu ermitteln, hier zur Veranschaulichung dieselbe). -/
theorem hoehereVerwendungEntgelt_beispiele :
    hoehereVerwendungEntgelt 316200 449070 6 = 316200 ∧ hoehereVerwendungEntgelt 316200 449070 7 = 449070 ∧
    monatsentgelt .v2 4 = some 316200 ∧ monatsentgelt .v1 4 = some 449070 := by decide

/-! ## Besonderer Vorbildungsausgleich (§ 77) -/

/-- Die Entlohnungsstufe aus dem Besoldungsdienstalter in Monaten: 1 plus die vollen zwei Jahre (ohne Höchststufe). -/
def stufeAusBda (bdaMonate : Nat) : Nat := 1 + bdaMonate / 24

/-- § 77 Abs 1 und 2 VBG, @key 10008115/p77/abs1 @key 10008115/p77/abs2 : Das Besoldungsdienstalter in Monaten in der Entlohnungsgruppe v1: ohne abgeschlossene Hochschulbildung zwei Jahre (24 Monate) weniger, sonst unverändert (der Abschluss verbessert es um zwei Jahre). -/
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

/-- § 77 Abs 2 VBG: Um wie viele Monate ist das Besoldungsdienstalter zu verbessern? Nur wer unter dem Abzug nach Abs 1 steht (`unterAbzug`), bei einem
    späteren Abschluss einer Hochschulbildung oder bei der Überstellung in eine andere Entlohnungsgruppe.
    @key 10008115/p77/abs2 -/
def besondererAusgleichVerbesserungMonate (unterAbzug hochschulabschlussNachtraeglich ueberstelltInAndereGruppe : Bool) : Nat :=
  if unterAbzug && (hochschulabschlussNachtraeglich || ueberstelltInAndereGruppe) then 24 else 0

/-- Beispiele (alle Ausgänge): Abschluss oder Überstellung verbessern um zwei Jahre, ohne Abzug nichts. -/
example : besondererAusgleichVerbesserungMonate true true false = 24 ∧ besondererAusgleichVerbesserungMonate true false true = 24 ∧
    besondererAusgleichVerbesserungMonate true false false = 0 ∧ besondererAusgleichVerbesserungMonate false true true = 0 := by decide

/-! ## Entlohnungsschema h (§ 71 Abs 2) -/

/-- Entlohnungsgruppen des Entlohnungsschemas h (handwerklicher Dienst, § 65 Abs 1). -/
inductive EntlohnungsgruppeH where
  | h1
  | h2
  | h3
  | h4
  | h5
  deriving DecidableEq, Repr

/-- § 71 Abs 2 VBG: Das Monatsentgelt des vollbeschäftigten Vertragsbediensteten des Entlohnungsschemas h in Cent je Entlohnungsstufe 1 bis 21.
    Beträge aus dem RIS-Text vom 1. 1. 2027. @key 10008115/p71/abs2 -/
def monatsentgeltTabelleH : EntlohnungsgruppeH → List Nat
  | .h1 => [257500, 261800, 267200, 271500, 275810, 280280, 284580, 289160, 293600, 298130, 303140, 308010, 313030, 317930, 322800, 327800, 332670, 337710, 342730, 347560, 350150]
  | .h2 => [247690, 251100, 254490, 258160, 261560, 265230, 268610, 272290, 275810, 279480, 283010, 286680, 290480, 294790, 299260, 304300, 309310, 314190, 319210, 324070, 326660]
  | .h3 => [243060, 246170, 249720, 253190, 256710, 260230, 263770, 267320, 270840, 274380, 278040, 281580, 285230, 288760, 292310, 296090, 299840, 304160, 308310, 314740, 319050]
  | .h4 => [238320, 241010, 243430, 246040, 248830, 251620, 254360, 257250, 259850, 262610, 265230, 267820, 270720, 273330, 275930, 278680, 281320, 284060, 287060, 290720, 293220]
  | .h5 => [233590, 235660, 237530, 239500, 241560, 243430, 245420, 247330, 249080, 250850, 252530, 254360, 256330, 258020, 259720, 261560, 263510, 265230, 267040, 268750, 269660]

/-- § 71 Abs 2 VBG: Das Monatsentgelt in Cent im Schema h in der Stufe `stufe` (ab 1); `none`, wenn kein Betrag angeführt ist. -/
def monatsentgeltH (g : EntlohnungsgruppeH) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (monatsentgeltTabelleH g)[stufe - 1]?

/-- Befund: Die Spaltensummen und Längen stimmen mit einer getrennten Auslesung der Tabelle des § 71 Abs 2 im RIS überein. -/
theorem vbg_schema_h_spaltensummen :
    (monatsentgeltTabelleH .h1).sum = 6383090 ∧ (monatsentgeltTabelleH .h2).sum = 5986380 ∧ (monatsentgeltTabelleH .h3).sum = 5853500 ∧
    (monatsentgeltTabelleH .h4).sum = 5571410 ∧ (monatsentgeltTabelleH .h5).sum = 5300660 := by decide

/-- Beispiele (alle Ausgänge): Stufe 0 und 22 haben keinen Betrag; erste und letzte Stufen. -/
example : monatsentgeltH .h1 0 = none ∧ monatsentgeltH .h1 22 = none ∧ monatsentgeltH .h1 1 = some 257500 ∧ monatsentgeltH .h1 21 = some 350150 ∧
    monatsentgeltH .h2 1 = some 247690 ∧ monatsentgeltH .h3 1 = some 243060 ∧ monatsentgeltH .h4 1 = some 238320 ∧ monatsentgeltH .h5 21 = some 269660 := by decide

/-! ## Stufe ohne Betrag (§ 19 Abs 1) und Wirksamkeit (§ 19 Abs 2) -/

/-- § 19 Abs 1 Satz 1 VBG: Die Entlohnungsstufe am Beginn. @key 10008115/p19/abs1/satz1 -/
def anfangsstufe : Nat := 1

/-- § 19 Abs 1 Satz 2 VBG: Entgelt in der Stufe `stufe` einer Tabelle, deren Einträge `none` für Stufen ohne Betrag sind (Stufe 1 zuerst). Nennt die
    Tabelle einen Betrag, gilt er. Fehlt er, gilt der Betrag der niedrigsten Stufe mit Betrag, wenn die Lücke vor dieser liegt; liegt sie oberhalb der
    letzten Stufe mit Betrag, ist die Höhe offen (`none`). Die Einstufung und die Vorrückung bleiben unberührt (Satz 2 des Abs 1: nur der Betrag).
    @key 10008115/p19/abs1/satz1 @key 10008115/p19/abs1/satz2 -/
def entgeltInStufe (tabelle : List (Option Nat)) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none
  else match tabelle[stufe - 1]? with
    | some (some b) => some b
    | _ =>
      if (tabelle.drop stufe).any Option.isSome then (tabelle.filterMap id).head? else none

/-- Lesart 1 (Wortlaut): auch oberhalb der letzten Stufe gilt der Betrag der niedrigsten Stufe mit Betrag. -/
def lesartNiedrigste (tabelle : List (Option Nat)) : Option Nat := (tabelle.filterMap id).head?

/-- Lesart 2 (Zweck): oberhalb der letzten Stufe bleibt es beim letzten Betrag. -/
def lesartHoechste (tabelle : List (Option Nat)) : Option Nat := (tabelle.filterMap id).getLast?

/-- Beispiele (alle Zweige, mit verschiedenen Beträgen): Betrag vorhanden, Lücke am Anfang, Lücke in der Mitte, über dem Ende, Stufe 0. Die beiden
    Lesarten geben über dem Ende Verschiedenes. -/
example : entgeltInStufe [none, some 500, some 700] 3 = some 700 ∧ entgeltInStufe [none, some 500, some 700] 1 = some 500 ∧
    entgeltInStufe [some 500, none, some 700] 2 = some 500 ∧ entgeltInStufe [some 500, some 700, none] 3 = none ∧
    entgeltInStufe [some 500, some 700] 4 = none ∧ entgeltInStufe [some 500, some 700] 0 = none ∧
    lesartNiedrigste [some 500, some 700] = some 500 ∧ lesartHoechste [some 500, some 700] = some 700 := by decide

/-- Befund: Oberhalb der letzten Stufe mit Betrag sagt der Wortlaut Anfangsentgelt, der Zweck das letzte Entgelt; die Höhe bleibt offen. -/
theorem vbg_stufe_ueber_letztem_betrag_offen :
    entgeltInStufe [some 500, some 700] 4 = none ∧ lesartNiedrigste [some 500, some 700] = some 500 ∧
    lesartHoechste [some 500, some 700] = some 700 := by decide

/-- § 19 Abs 2 Satz 2 und 3 VBG: Ansprüche aus der Vollendung eines Besoldungsdienstalters von `monate` Monaten, dessen Lauf am `beginn`
    (`bdaBeginn`) anfing, werden mit dem ersten Tag des auf die Vollendung folgenden Monats wirksam. Jede Änderung des Besoldungsdienstalters
    wirkt unmittelbar (ein neues `beginn` wird sofort verwendet). @key 10008115/p19/abs2/satz2 @key 10008115/p19/abs2/satz3 -/
def wirksamNachVollendung (beginn : Datum) (monate : Nat) : Datum := folgemonatserster (vortag (plusMonate beginn monate))

/-- § 19 Abs 1 Satz 3 und Abs 2 Satz 1 VBG: Die Entlohnungsstufe am `tag` bei Besoldungsdienstalter seit `beginn`, höchstens `hoechst`.
    @key 10008115/p19/abs1/satz3 @key 10008115/p19/abs2/satz1 -/
def entlohnungsstufe (beginn tag : Datum) (hoechst : Nat) : Nat := stufeAm beginn tag hoechst

/-- Beispiele: Beginn 17. 3. 2020, sechs Jahre: wirksam 1. 4. 2026; Beginn am 1. März: die Vollendung am 28. Februar, wirksam 1. März; Stufe 4 am 9. 12. 2026 und
    Anfangsstufe am Tag des Beginns. -/
example : wirksamNachVollendung ⟨2020, 3, 17⟩ 72 = ⟨2026, 4, 1⟩ ∧ wirksamNachVollendung ⟨2020, 3, 1⟩ 72 = ⟨2026, 3, 1⟩ ∧
    entlohnungsstufe ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ 18 = 4 ∧ entlohnungsstufe ⟨2026, 3, 17⟩ ⟨2026, 3, 17⟩ 18 = anfangsstufe := by decide

/-! ## Vertretungsabgeltung (§ 21 Abs 2 mit § 12f GehG) -/

/-- Angaben zur Vertretung einer teilbeschäftigten Vorgesetzten oder eines teilbeschäftigten Vorgesetzten (§ 12f GehG, sinngemäß). -/
structure Vertretung where
  /-- Die vertretene Person hat Vorgesetztenfunktion, ist teilbeschäftigt oder teilfreigestellt und ihre Mehrleistungen gelten als abgegolten. -/
  vertreteneAbgegoltenTeilbeschaeftigt : Bool
  /-- Die Stellvertretung ist ständig. -/
  staendig : Bool
  /-- Die Stellvertreterin oder der Stellvertreter bezieht Besoldungsbestandteile, mit denen alle Mehrleistungen abgegolten sind. -/
  stellvertretungBereitsAbgegolten : Bool
  /-- Bemessungsbasis in Cent: die Besoldungsbestandteile, die der Stellvertretung als Vorgesetzter gebührten. -/
  bemessungsbasis : Nat
  /-- Kürzung der vertretenen Person nach § 12e Abs 1 GehG in Prozent. -/
  kuerzungProzent : Nat
  /-- Zahl der ständigen Stellvertreterinnen und Stellvertreter. -/
  anzahl : Nat
  /-- Die Abgeltung ruht: der Monatsbezug entfällt (§ 12f Abs 3 Satz 3 GehG) oder § 15 Abs 5 GehG greift sinngemäß (§ 12f Abs 3 Satz 2 GehG:
      Abwesenheit von mehr als einem Monat). -/
  ruht : Bool

/-- § 12f GehG, auf Vertragsbedienstete nach § 21 Abs 2 VBG sinngemäß: Vertretungsabgeltung in Cent je Stellvertreterin und Monat (kaufmännisch
    gerundet); bei mehreren anteilig (hier gleiche Anteile, **Annahme**). Nichts ohne die Voraussetzungen, wenn die Stellvertretung schon abgegolten ist
    oder solange sie ruht.
    @key 10008115/p21/abs2 -/
def vertretungsabgeltung (v : Vertretung) : Nat :=
  if !v.vertreteneAbgegoltenTeilbeschaeftigt || !v.staendig || v.stellvertretungBereitsAbgegolten || v.anzahl = 0 || v.ruht then 0
  else rundeKaufm (v.bemessungsbasis * v.kuerzungProzent) (100 * v.anzahl)

/-- Muster: eine Stellvertretung, Basis 40 000 Cent, Kürzung 25 Prozent. -/
def vertretungMuster : Vertretung :=
  { vertreteneAbgegoltenTeilbeschaeftigt := true, staendig := true, stellvertretungBereitsAbgegolten := false, bemessungsbasis := 40000,
    kuerzungProzent := 25, anzahl := 1, ruht := false }

/-- Befund: Wer schon Bestandteile bezieht, mit denen alle Mehrleistungen abgegolten sind, bekommt keine Vertretungsabgeltung. -/
theorem vbg_teilzeit_vertretung_nur_ohne_eigene_abgeltung (v : Vertretung) (h : v.stellvertretungBereitsAbgegolten = true) :
    vertretungsabgeltung v = 0 := by
  simp [vertretungsabgeltung, h]

/-- Beispiele (alle Zweige): ein Viertel der Basis, zwei Stellvertretungen teilen, sonst nichts. -/
example : vertretungsabgeltung vertretungMuster = 10000 ∧ vertretungsabgeltung { vertretungMuster with anzahl := 2 } = 5000 ∧
    vertretungsabgeltung { vertretungMuster with staendig := false } = 0 ∧
    vertretungsabgeltung { vertretungMuster with vertreteneAbgegoltenTeilbeschaeftigt := false } = 0 ∧
    vertretungsabgeltung { vertretungMuster with ruht := true } = 0 ∧
    vertretungsabgeltung { vertretungMuster with stellvertretungBereitsAbgegolten := true } = 0 ∧
    vertretungsabgeltung { vertretungMuster with anzahl := 0 } = 0 := by decide

end AustrianLawLean.VBG.Entlohnung
