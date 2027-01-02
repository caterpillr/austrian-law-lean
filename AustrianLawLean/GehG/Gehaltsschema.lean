import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte, Allgemeiner Verwaltungsdienst: Gehaltsstufen, Vorrückung, Vordienstzeiten, Gehaltsansätze (§§ 3 Abs 4, 8, 10, 12, 28, 29 GehG 1956)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`)
§ 3 (`NOR40172388`), § 8 (`NOR40206466`), § 10 (`NOR40172392`), § 12 (`NOR40265630`), § 28 (`NOR40274359`, Fassungsbeginn 1. Juli 2026),
§ 29 (`NOR40274360`, Fassungsbeginn 1. Juli 2026). Für § 28 und § 29 gibt es im RIS keine Fassung mit Wirkung ab 1. Jänner 2027 oder später
(Abfragen mit den Fassungsdaten 2. 1. 2027, 1. 7. 2027 und 1. 1. 2028 liefern dieselbe Dokumentnummer und denselben Text): **Ein Gehaltsabschluss
für 2027 ist im RIS (Stand 9. 12. 2026) nicht kundgemacht, das Modell enthält keinen.** Der Referenzbetrag nach § 3 Abs 4 und die Beträge nach
dem Pensionsgesetz werden jährlich kundgemacht (BGBl. II Nr. 2/2026 für 2026).

Zitate:
* **§ 3 Abs 4 GehG:** „Der besoldungsrechtliche Referenzbetrag (Anm. 1) ist mit 105,06% des vollen Gehalts einer Beamtin oder eines Beamten der
  Verwendungsgruppe A 2 in der Gehaltsstufe 8 festgesetzt und kaufmännisch auf ganze Cent gerundet.“ Die Anmerkung nennt für 2025 und bis 30. Juni 2026
  3 409,83 Euro und „ab 1.7.2026: 3 522,35 Euro“.
* **§ 8 Abs 1 und 2 GehG:** „Das Gehalt beginnt in der Gehaltsstufe 1. […] Für die Einstufung und die weitere Vorrückung ist das Besoldungsdienstalter
  maßgebend. (2) Die Vorrückung in die nächsthöhere Gehaltsstufe erfolgt mit dem ersten Tag jenes Monats, der auf den Tag folgt, an dem die Beamtin oder
  der Beamte weitere zwei Jahre ihres oder seines Besoldungsdienstalters vollendet (Vorrückungstermin). Ebenso werden Maßnahmen und Ansprüche, die sich
  aus der Vollendung eines bestimmten Besoldungsdienstalters ergeben, mit dem ersten Tag des auf die Vollendung folgenden Monats wirksam. Jede Änderung
  des Besoldungsdienstalters, ob durch tatsächlichen Zeitablauf oder durch rechtliche Anordnung, wird unmittelbar für die Einstufung und für die
  Verweildauer in der sich aus dem Besoldungsdienstalter ergebenden Gehaltsstufe wirksam.“
* **§ 10 Abs 1 Z 3 und Abs 2 GehG:** „Die Vorrückung wird gehemmt […] 3. durch Antritt eines Karenzurlaubes, soweit nicht gemäß § 75a des
  Beamten-Dienstrechtsgesetzes 1979, BGBl. Nr. 333, oder gemäß § 75a des Richter- und Staatsanwaltschaftsdienstgesetzes (RStDG), BGBl. Nr. 305/1961,
  etwas anderes verfügt wurde; eine Hemmung tritt jedoch während einer Karenz nach dem Mutterschutzgesetz - MSchG 1979, BGBl. Nr. 221, oder nach dem
  Väter-Karenzgesetz - VKG, BGBl. Nr. 651/1989, nicht ein; […] (2) Die Zeit der Hemmung ist für das Anwachsen des Besoldungsdienstalters nicht zu
  berücksichtigen.“
* **§ 10 Abs 4 GehG (Satz 1, Z 1 lit a):** „Der im Abs. 1 Z 3 angeführte Hemmungszeitraum wird für folgende Karenzurlaube mit dem Tag des Wiederantrittes des
  Dienstes zur Hälfte für die Vorrückung wirksam: 1. Karenzurlaub, der zur Betreuung a) eines eigenen Kindes […] bis längstens zum Beginn der
  Schulpflicht des betreffenden Kindes gewährt worden ist“.
* **§ 12 Abs 1 GehG:** „Das Besoldungsdienstalter umfasst die Dauer der im Dienstverhältnis verbrachten für die Vorrückung wirksamen Zeiten zuzüglich
  der Dauer der anrechenbaren Vordienstzeiten, soweit die Dauer all dieser Zeiten das Ausmaß eines allfälligen Vorbildungsausgleichs übersteigt.“
* **§ 12 Abs 2 Z 1a GehG:** „Als Vordienstzeiten auf das Besoldungsdienstalter anzurechnen sind die zurückgelegten Zeiten […] 1a. einer gleichwertigen
  Berufstätigkeit oder eines gleichwertigen Verwaltungspraktikums; eine Berufstätigkeit oder ein Verwaltungspraktikum ist gleichwertig, wenn […] c) die
  mit der Berufstätigkeit oder dem Verwaltungspraktikum verbundenen Aufgaben aa) zu mindestens 75% den Aufgaben entsprechen, mit denen die Beamtin oder
  der Beamte betraut ist, und bb) für die Besorgung dieser entsprechenden Aufgaben eine Ausbildung auf gleicher fachlicher Ebene erforderlich ist“.
* **§ 12 Abs 3 Satz 1 GehG:** „Über die in Abs. 2 angeführten Zeiten hinaus sind Zeiten der Ausübung einer nützlichen Berufstätigkeit oder eines nützlichen
  Verwaltungspraktikums bis zum Ausmaß von insgesamt höchstens zehn Jahren als Vordienstzeiten anrechenbar.“
* **§ 12 Abs 6 Satz 1 und 2 GehG:** „Teilt die Beamtin oder der Beamte eine Vordienstzeit nicht innerhalb von drei Monaten nach der gemäß Abs. 5 erfolgten
  Belehrung mit, ist ein späterer Antrag auf Anrechnung dieser Vordienstzeit unzulässig. Der Nachweis über eine Vordienstzeit ist spätestens bis zum
  Ablauf eines Jahres nach dem Tag der Belehrung zu erbringen.“
* **§ 12 Abs 8 GehG:** „Die mehrfache Anrechnung ein und desselben Zeitraumes ist nicht zulässig.“
* **§ 28 Abs 1 GehG (Auszug):** „Das Gehalt des Beamten des Allgemeinen Verwaltungsdienstes wird durch die Verwendungsgruppe und in ihr durch die
  Gehaltsstufe bestimmt und beträgt in der Gehaltsstufe in der Verwendungsgruppe A 1 A 2 A 3 A 4 A 5 A 6 A 7 Euro 1 3 405,6 2 669,2 2 428,6 2 390,3 2 355,4 2 319,5
  2 283,8 […] 8 5 031,1 3 352,7 2 797,4 2 645,5 2 584,2 2 490,8 2 411,1 […] 16 7 195,9 4 839,1 3 480,4 3 054,6 2 985,6 2 718,9 2 577,5“ (die Stufen 17 bis 19, in denen A 1 keinen Betrag hat, im RIS-Text mit zwei Bindestrichen bezeichnet, stehen mit allen anderen Stufen und allen sieben
  Verwendungsgruppen als `gehaltstabelle` im Modell; die Beträge stammen aus dem RIS-Text vom 9. 12. 2026).
* **§ 28 Abs 3 GehG (Auszug):** „An die Stelle der in Abs. 1 vorgesehenen Beträge treten bei Beamtinnen und Beamten der Verwendungsgruppe A 1, die das
  Ernennungserfordernis der Hochschulbildung ausschließlich gemäß Z 1.12a der Anlage 1 zum BDG 1979 erfüllen, folgende Beträge: in der Gehaltsstufe Euro 1 3 101,9
  2 3 198,0 3 3 299,5“ (alle 17 Stufen als `gehaltstabelle .a1Bachelor`).
* **§ 29 Abs 1 und 2 GehG (Auszug):** „Der Beamtin oder dem Beamten gebührt nach zwei Jahren, die sie oder er in der jeweils höchsten Gehaltsstufe verbracht hat,
  eine ruhegenussfähige Dienstalterszulage („kleine Daz“). Die Dienstalterszulage erhöht sich nach vier in der jeweils höchsten Gehaltsstufe verbrachten Jahren
  („große Daz“). (2) Die Dienstalterszulage beträgt: in der Verwendungsgruppe A 1 (§ 28 Abs. 1) A 1 (§ 28 Abs. 3) A 2 A 3 A 4 A 5 A 6 A 7 Euro kleine Daz 140,3 131,6
  352,5 140,3 52,1 52,1 42,0 31,7 große Daz 559,1 527,2 468,1 225,4 80,7 85,3 68,0 48,9 (3) Die §§ 8 und 10 sind auf die Zeiträume von vier und zwei Jahren
  anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG 1956 §12" --gericht Vwgh --text` (636 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2025/12/0064 (ECLI:AT:VWGH:2026:RA2025120064.L01):** »Die Frage des prozentuellen Ausmaßes der Übereinstimmung der Vortätigkeit mit dem Arbeitsplatz,
  mit dem der Bedienstete in den ersten sechs Monaten seines öffentlich-rechtlichen Dienstverhältnisses betraut war, ist für eine Anrechnung gemäß § 12 Abs. 2 Z 1a
  lit c GehG maßgeblich.« Das Modell hat deshalb den Parameter `prozentUebereinstimmung` in `gleichwertigNachLitC`.
* **VwGH Ro 2025/12/0010 (ECLI:AT:VWGH:2025:RO2025120010.J06) und Ra 2024/12/0085 (ECLI:AT:VWGH:2026:RA2024120085.L01, Stammrechtssatz):** § 169g Abs 4 GehG
  unterscheidet danach, ob der Beamte vor oder ab dem 1. Mai 1995 eingetreten ist; das Unionsrecht steht dem nach EuGH 20. 4. 2023, C-650/21, nicht entgegen. Das Modell
  gilt für die heutige Fassung des § 12; die Anrechnung für vor 1995 Eingetretene und die Überleitung nach § 169c sind nicht modelliert.
* Zur Rechenregel der Vorrückung selbst (zwei Jahre, Monatserster) wurde keine Entscheidung gelesen.

## Befunde

* **Die Tabelle steigt in jeder Verwendungsgruppe (`gehaltstabelle_steigend`):** Je höher die Gehaltsstufe, desto höher das Gehalt, in allen acht Spalten
  (A 1 mit und ohne Bachelor-Regel, A 2 bis A 7). In der ersten Stufe liegt A 1 über A 2 über A 3 bis A 7 (`erste_stufe_nach_gruppe`).
* **Der Referenzbetrag folgt aus der Tabelle (`referenzbetrag_2026`):** 105,06 % des Gehalts A 2 Stufe 8 (3 352,70 Euro), kaufmännisch gerundet, ergeben die kundgemachten
  3 522,35 Euro ab 1. Juli 2026.
* **Vorrückung alle zwei Jahre (`vorrueckungstermin_beispiele`, `stufeAm_hoechstens_hoechste`, `stufeAm_mono`):** Beginnt das Besoldungsdienstalter am 15. 1. 2024, erfolgt die erste
  Vorrückung am 1. 2. 2026, beginnt es am 1. 1. 2024, am 1. 1. 2026. Die Stufe sinkt mit dem Zeitablauf nie und übersteigt nie die höchste Stufe der Gruppe.
* **Hemmung (`hemmungsMonate_beispiele`):** Ein Karenzurlaub nach MSchG oder VKG hemmt nie; ein Karenzurlaub zur Kinderbetreuung nur zur Hälfte (**Lesart** der Rundung, siehe unten); ein sonstiger voll.
* **Vordienstzeiten (`anrechenbar_nuetzlich_hoechstens_zehn_jahre`):** Nützliche Berufstätigkeit wird nur bis zu zehn Jahren (120 Monaten) angerechnet, gleichwertige Zeiten (75 %) voll.
* **Dienstalterszulage (`daz_beispiele`):** Nach zwei Jahren in der höchsten Stufe gebührt die kleine, nach vier die große Dienstalterszulage; in A 2 sind es 352,50 Euro und 468,10 Euro.

**Annahmen:** Alle Zeiten in ganzen Monaten; das Besoldungsdienstalter beginnt am `bdaBeginn` (Dienstantritt, vermindert um angerechnete Vordienstzeiten, vermehrt um Vorbildungsausgleich
und Hemmung); die Vollendung zweier Jahre fällt auf den Vortag des Jahrestages (Konvention des Repositories, wie `BDG.Ruhestand.vollendungstag`) und die Vorrückung auf den Ersten des
darauf folgenden Monats. **Lesart:** Fällt die Vollendung selbst auf einen Monatsersten, wird der folgende Monatserste genommen (wörtlich „jenes Monats, der auf den Tag folgt, an dem“); keine Entscheidung dazu
gelesen. Die Hälfte, die bei Karenzurlaub nach § 10 Abs 4 für die Vorrückung wirkt, rundet das Modell bei ungeraden Monaten ab (die Hemmung also auf, zulasten der Beamtin; im Wortlaut steht dazu nichts, keine Entscheidung gelesen).
Die Dienstalterszulage nimmt das Modell als gesamten Betrag der Zulage (nicht zum Gehalt zusätzlicher Zuwachs).

## Nicht modelliert

@nicht-modelliert p3/abs1: die Gebührlichkeit von Monatsbezügen ist der Rahmen der Rechnung, ohne eigene Rechnung
@nicht-modelliert p3/abs2: die Zusammensetzung aus Gehalt und Zulagen ist nur für Gehalt und Dienstalterszulage gerechnet, die übrigen Zulagen fehlen
@nicht-modelliert p3/abs4/satz2: die Anmerkung mit den kundgemachten Beträgen der Vorjahre ist kein Normsatz
* Alle anderen Abschnitte des GehG: die Gehaltsansätze der übrigen Verwendungsgruppen und Dienstzweige (Exekutivdienst, Lehrer, Richter, Militär, Krankenpflege, Hochschullehrer; § 28 betrifft nur
  den Allgemeinen Verwaltungsdienst), Dienstzulagen, Funktionszulagen und Verwaltungsdienstzulage (§§ 30, 31, 34), Nebengebühren, Jubiläumszuwendung, Zulagen im Einzelnen.
* Hemmung nach § 10 Abs 1 Z 1, 2, 4 bis 6, Anrechnung des Hemmungszeitraums (Abs 3), Karenzurlaub vor und nach dem Wiederantritt samt Verfügung nach
  § 75a BDG (Abs 4), Ausschlüsse, Belehrung und Vorbildungsausgleich (§§ 12, 12a), Deckelung bei Aufschub über 65 und Stufen ohne Betrag (§ 8) rechnet
  `GehG.Einstufung`, die Überstellung `GehG.Ueberstellung`.
* Die Anrechnung nach § 12 Abs 2 Z 1 bis 4 im Einzelnen, Abs 7 (Anrechnung wie im vorigen Dienstverhältnis) und die Überleitung für Beamte vor 2015 (§ 169c).
* Die Anpassung der Gehälter nach 2026 (Gehaltsabschlüsse): im RIS nicht kundgemacht, daher nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 4, 8, 10, 12, 28, 29 GehG 1956 (Gehaltstabelle A 1 bis A 7, Vorrückung, Hemmung, Vordienstzeiten, Dienstalterszulage) | `gehaltstabelle_steigend`, `referenzbetrag_2026`, `vorrueckungstermin_beispiele`, `stufeAm_hoechstens_hoechste`, `stufeAm_mono`, `hemmung_kind_hoechstens_voll`, `hemmung_verschiebt_vorrueckung`, `anrechenbar_nuetzlich_hoechstens_zehn_jahre`, `daz_beispiele`

namespace AustrianLawLean.GehG.Gehaltsschema

open Grundlagen
open Grundlagen.Datum
open GehG.Bezuege

/-! ## Gehaltsansätze (§ 28) -/

/-- Verwendungsgruppen des Allgemeinen Verwaltungsdienstes (§ 28). -/
inductive Verwendungsgruppe where
  /-- A 1 (Master oder gleichwertig). -/
  | a1
  /-- A 1, wenn das Ernennungserfordernis der Hochschulbildung ausschließlich nach Z 1.12a der Anlage 1 zum BDG 1979 erfüllt ist (§ 28 Abs 3). -/
  | a1Bachelor
  | a2
  | a3
  | a4
  | a5
  | a6
  | a7
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 3 GehG: Das Gehalt in Cent je Gehaltsstufe 1, 2, … (Stufen ohne Betrag fehlen am Ende der Liste). Beträge aus dem RIS-Text vom 9. 12. 2026
    (Fassung seit 1. Juli 2026).
    @key p28/abs1 @key p28/abs3 -/
def gehaltstabelle : Verwendungsgruppe → List Nat
  | .a1 => [340560, 352760, 371120, 397330, 423700, 450210, 476600, 503110, 529770, 556460, 582960, 609490, 636160, 662680, 692070, 719590]
  | .a1Bachelor => [310190, 319800, 329950, 344300, 367800, 397630, 413400, 437740, 461990, 486510, 511580, 535960, 558160, 580540, 602610, 627990, 654070]
  | .a2 => [266920, 273070, 279220, 285360, 291520, 297830, 314910, 335270, 355330, 375690, 395610, 417560, 439640, 455680, 469730, 483910, 498100, 524620, 532380]
  | .a3 => [242860, 247570, 252390, 257370, 262470, 267320, 273210, 279740, 286420, 293070, 299840, 307900, 316770, 326380, 337140, 348040, 359360, 370370, 381560]
  | .a4 => [239030, 242370, 245800, 249460, 253190, 256950, 260640, 264550, 268340, 272540, 276480, 280670, 284710, 288910, 295560, 305460, 315500, 322510, 326660]
  | .a5 => [235540, 238460, 241560, 244470, 247820, 251100, 254860, 258420, 261950, 265750, 269280, 273070, 277000, 281440, 288500, 298560, 309590, 317040, 321070]
  | .a6 => [231950, 234390, 236710, 239140, 241560, 243880, 246440, 249080, 251730, 254490, 257370, 260230, 263140, 265860, 268750, 271890, 274760, 277900, 280920]
  | .a7 => [228380, 230100, 231950, 233700, 235660, 237530, 239250, 241110, 242960, 244820, 246810, 249080, 251100, 253310, 255670, 257750, 259960, 262220, 264430]

/-- Die höchste Gehaltsstufe mit Betrag in der Gruppe (A 1: 16, A 1 nach Abs 3: 17, sonst 19). -/
def hoechsteStufe (g : Verwendungsgruppe) : Nat := (gehaltstabelle g).length

/-- § 28 Abs 1 und 3 GehG: Das Gehalt in Cent in der Gehaltsstufe `stufe` (ab 1); `none`, wenn für die Stufe kein Betrag angeführt ist. -/
def gehalt (g : Verwendungsgruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (gehaltstabelle g)[stufe - 1]?

/-- Befund: Je höher die Gehaltsstufe, desto höher das Gehalt, in jeder Verwendungsgruppe (jeder Eintrag der Liste ist kleiner als sein Nachfolger). -/
theorem gehaltstabelle_steigend (g : Verwendungsgruppe) :
    ((gehaltstabelle g).zip (gehaltstabelle g).tail).all (fun p => decide (p.1 < p.2)) = true := by
  cases g <;> decide

/-- Befund: In der ersten Gehaltsstufe verdient A 1 mehr als A 2, A 2 mehr als A 3 und so fort bis A 7; A 1 nach Abs 3 liegt unter A 1 nach Abs 1, aber über A 2. -/
theorem erste_stufe_nach_gruppe :
    gehalt .a1 1 = some 340560 ∧ gehalt .a2 1 = some 266920 ∧ gehalt .a3 1 = some 242860 ∧ gehalt .a4 1 = some 239030 ∧
    gehalt .a5 1 = some 235540 ∧ gehalt .a6 1 = some 231950 ∧ gehalt .a7 1 = some 228380 ∧ gehalt .a1Bachelor 1 = some 310190 := by
  decide

/-- Beispiele (alle Ausgänge): Stufe 0 und Stufe 17 in A 1 haben keinen Betrag; A 2 Stufe 8 und A 1 Stufe 16 haben einen. -/
example : gehalt .a1 0 = none ∧ gehalt .a1 17 = none ∧ gehalt .a2 8 = some 335270 ∧ gehalt .a1 16 = some 719590 ∧ gehalt .a1Bachelor 17 = some 654070 := by
  decide

/-- § 3 Abs 4 GehG: Der besoldungsrechtliche Referenzbetrag in Cent aus dem vollen Gehalt von A 2 in der Gehaltsstufe 8: 105,06 %, kaufmännisch gerundet.
    @key p3/abs4/satz1 -/
def referenzbetrag (a2Stufe8 : Nat) : Nat := rundeKaufm (a2Stufe8 * 10506) 10000

/-- Befund: Die kundgemachten 3 522,35 Euro ab 1. Juli 2026 ergeben sich aus dem Gehalt A 2 Stufe 8 der Tabelle (3 352,70 Euro). Der Wert bis 30. Juni 2026 (3 409,83 Euro) war niedriger. -/
theorem referenzbetrag_2026 : referenzbetrag 335270 = 352235 ∧ gehalt .a2 8 = some 335270 ∧ 340983 < 352235 := by decide

/-! ## Vorrückung (§ 8) -/

/-- Das Datum `n` Monate vor `d` mit Klemmregel (fehlt der Tag, der letzte Tag des Zielmonats); ab dem Jahr 0. -/
def minusMonate (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (tageImMonat j m)⟩

/-- § 12 Abs 1 und § 10 Abs 2 GehG: Der Tag, an dem das Besoldungsdienstalter (fiktiv) begonnen hat: Dienstantritt, vermindert um die angerechneten `vordienst`-Monate,
    vermehrt um die Monate des Vorbildungsausgleichs (`ausgleich`) und der Hemmung (`hemmung`). -/
def bdaBeginn (antritt : Datum) (vordienst ausgleich hemmung : Nat) : Datum :=
  if vordienst ≤ ausgleich + hemmung then plusMonate antritt (ausgleich + hemmung - vordienst)
  else minusMonate antritt (vordienst - (ausgleich + hemmung))

/-- § 8 Abs 2 GehG: Der `k`-te Vorrückungstermin (k ≥ 1): der Erste des Monats nach dem Tag, an dem `2 k` Jahre des Besoldungsdienstalters vollendet sind (Vortag des Jahrestages).
    @key p8/abs2/satz1 -/
def vorrueckungstermin (beginn : Datum) (k : Nat) : Datum := folgemonatserster (vortag (plusMonate beginn (24 * k)))

/-- § 8 Abs 1 und 2 GehG: Die Gehaltsstufe am `tag` bei Beginn des Besoldungsdienstalters am `beginn`: Stufe 1 plus die Zahl der erreichten Vorrückungstermine, höchstens die `hoechst`e Stufe der Gruppe.
    @key p8/abs1/satz3 @key p8/abs2/satz3 -/
def stufeAm (beginn tag : Datum) (hoechst : Nat) : Nat :=
  1 + ((List.range (hoechst - 1)).filter (fun i => le (vorrueckungstermin beginn (i + 1)) tag)).length

/-- Beispiele: Beginn am 15. 1. 2024: erste Vorrückung am 1. 2. 2026, zweite am 1. 2. 2028; Beginn am 1. 1. 2024: am 1. 1. 2026; Beginn am 31. 1. 2024: am 1. 2. 2026 (Vollendung am 30. 1. 2026);
    Beginn am 29. 2. 2024: Vollendung mit Ablauf des 27. 2. 2026 (der Jahrestag 28. 2. 2026 liegt nach der Klemmregel), Vorrückung am 1. 3. 2026. -/
theorem vorrueckungstermin_beispiele :
    vorrueckungstermin ⟨2024, 1, 15⟩ 1 = ⟨2026, 2, 1⟩ ∧ vorrueckungstermin ⟨2024, 1, 15⟩ 2 = ⟨2028, 2, 1⟩ ∧
    vorrueckungstermin ⟨2024, 1, 1⟩ 1 = ⟨2026, 1, 1⟩ ∧ vorrueckungstermin ⟨2024, 1, 31⟩ 1 = ⟨2026, 2, 1⟩ ∧
    vorrueckungstermin ⟨2024, 2, 29⟩ 1 = ⟨2026, 3, 1⟩ := by
  decide

/-- Beispiele für die Stufe: Beginn 17. 3. 2020: erste Vorrückung 1. 4. 2022, zweite 1. 4. 2024, dritte 1. 4. 2026, vierte 1. 4. 2028: Am 9. 12. 2026 ist die Stufe 4, am 31. 3. 2026 die Stufe 3, am 1. 4. 2026 die Stufe 4;
    zu Beginn selbst die Stufe 1; weit danach die höchste Stufe der Gruppe (A 2: 19). -/
theorem stufeAm_beispiele :
    stufeAm ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ 19 = 4 ∧ stufeAm ⟨2020, 3, 17⟩ ⟨2026, 3, 31⟩ 19 = 3 ∧ stufeAm ⟨2020, 3, 17⟩ ⟨2026, 4, 1⟩ 19 = 4 ∧
    stufeAm ⟨2020, 3, 17⟩ ⟨2020, 3, 17⟩ 19 = 1 ∧ stufeAm ⟨2020, 3, 17⟩ ⟨2090, 1, 1⟩ 19 = 19 := by
  decide

/-- Befund: Die Stufe übersteigt nie die höchste Stufe der Gruppe (für eine Gruppe mit mindestens einer Stufe). -/
theorem stufeAm_hoechstens_hoechste (b t : Datum) (h : Nat) (hh : 1 ≤ h) : stufeAm b t h ≤ h := by
  unfold stufeAm
  have h1 := List.length_filter_le (fun i => le (vorrueckungstermin b (i + 1)) t) (List.range (h - 1))
  rw [List.length_range] at h1
  omega

/-- `le` ist transitiv (für beliebige Werte). -/
theorem le_trans' (a b c : Datum) (h1 : le a b = true) (h2 : le b c = true) : le a c = true := by
  simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Befund: Mit der Zeit sinkt die Stufe nie: Liegt `t` nicht nach `t'`, so ist die Stufe an `t` nicht höher als an `t'`. -/
theorem stufeAm_mono (b t t' : Datum) (h : Nat) (ht : le t t' = true) : stufeAm b t h ≤ stufeAm b t' h := by
  unfold stufeAm
  have h1 : ((List.range (h - 1)).filter (fun i => le (vorrueckungstermin b (i + 1)) t)).length ≤
      ((List.range (h - 1)).filter (fun i => le (vorrueckungstermin b (i + 1)) t')).length := by
    rw [← List.countP_eq_length_filter, ← List.countP_eq_length_filter]
    apply List.countP_mono_left
    intro i _ hi
    exact le_trans' _ _ _ hi ht
  omega

/-! ## Hemmung (§ 10) -/

/-- Art des Zeitraums, der die Vorrückung hemmen kann (§ 10 Abs 1, 4 und 5). -/
inductive Hemmungsgrund where
  /-- Karenz nach MSchG oder VKG: keine Hemmung (Abs 1 Z 3 zweiter Halbsatz). -/
  | karenzMschgVkg
  /-- Karenzurlaub zur Betreuung eines Kindes bis zum Beginn der Schulpflicht: Hemmung, aber zur Hälfte für die Vorrückung wirksam (Abs 4 Z 1). -/
  | karenzurlaubKindBisSchulpflicht
  /-- Sonstiger Karenzurlaub (Abs 1 Z 3): volle Hemmung. -/
  | karenzurlaubSonstiger
  /-- Eigenmächtiges Fernbleiben ohne Entschuldigungsgrund (Abs 1 Z 4): volle Hemmung. -/
  | fernbleiben
  /-- Verbüßung einer Freiheitsstrafe wegen vorsätzlicher Tat (Abs 1 Z 5): volle Hemmung. -/
  | freiheitsstrafe
  /-- Freiheitsstrafe im elektronisch überwachten Hausarrest: keine Hemmung (Abs 5). -/
  | hausarrest
  deriving DecidableEq, Repr

/-- § 10 GehG: Die Monate, um die das Besoldungsdienstalter wegen eines Zeitraums von `dauer` Monaten nicht wächst. Bei Karenzurlaub zur Kinderbetreuung wirkt die Hälfte für die
    Vorrückung (**Lesart**: bei ungerader Zahl wird die Hemmung aufgerundet, die Hälfte abgerundet). Das ist der Stand **nach** dem Wiederantritt und ohne
    Verfügung nach § 75a BDG; vor dem Wiederantritt und mit einer Verfügung rechnet `GehG.Einstufung.karenzHemmung`. -/
def hemmungsMonate (grund : Hemmungsgrund) (dauer : Nat) : Nat :=
  match grund with
  | .karenzMschgVkg => 0
  | .hausarrest => 0
  | .karenzurlaubKindBisSchulpflicht => dauer - dauer / 2
  | .karenzurlaubSonstiger => dauer
  | .fernbleiben => dauer
  | .freiheitsstrafe => dauer

/-- Befund: Ein Karenzurlaub zur Kinderbetreuung hemmt nie mehr als der volle Zeitraum und nie weniger als dessen Hälfte (bei geraden Monaten genau die Hälfte). Ein
    Karenzurlaub nach MSchG oder VKG hemmt nie. -/
theorem hemmung_kind_hoechstens_voll (d : Nat) :
    hemmungsMonate .karenzurlaubKindBisSchulpflicht d ≤ hemmungsMonate .karenzurlaubSonstiger d ∧
    d ≤ 2 * hemmungsMonate .karenzurlaubKindBisSchulpflicht d ∧ hemmungsMonate .karenzMschgVkg d = 0 := by
  refine ⟨?_, ?_, rfl⟩
  · show d - d / 2 ≤ d
    omega
  · show d ≤ 2 * (d - d / 2)
    omega

/-- Beispiele (alle Gründe): Zwölf Monate Karenz nach MSchG hemmen nichts, zwölf Monate Karenzurlaub zur Betreuung eines Kindes sechs Monate, ein sonstiger Karenzurlaub zwölf; elf Monate Kinderbetreuung
    ergeben sechs; Hausarrest nichts; Fernbleiben und Freiheitsstrafe voll. -/
theorem hemmungsMonate_beispiele :
    hemmungsMonate .karenzMschgVkg 12 = 0 ∧ hemmungsMonate .karenzurlaubKindBisSchulpflicht 12 = 6 ∧
    hemmungsMonate .karenzurlaubSonstiger 12 = 12 ∧ hemmungsMonate .karenzurlaubKindBisSchulpflicht 11 = 6 ∧
    hemmungsMonate .hausarrest 5 = 0 ∧ hemmungsMonate .fernbleiben 3 = 3 ∧ hemmungsMonate .freiheitsstrafe 8 = 8 := by
  decide

/-- Beispiel: Ein Karenzurlaub zur Kinderbetreuung von zwölf Monaten (sechs Monate Hemmung) verschiebt den Beginn des Besoldungsdienstalters von 17. 3. 2020 auf 17. 9. 2020:
    Die dritte Vorrückung erfolgt statt am 1. 4. 2026 am 1. 10. 2026, am 9. 12. 2026 ist die Stufe 4 immer noch erreicht, am 1. 7. 2026 aber nur Stufe 3 (ohne Karenzurlaub Stufe 4). -/
theorem hemmung_verschiebt_vorrueckung :
    bdaBeginn ⟨2020, 3, 17⟩ 0 0 6 = ⟨2020, 9, 17⟩ ∧
    stufeAm (bdaBeginn ⟨2020, 3, 17⟩ 0 0 6) ⟨2026, 7, 1⟩ 19 = 3 ∧ stufeAm ⟨2020, 3, 17⟩ ⟨2026, 7, 1⟩ 19 = 4 ∧
    stufeAm (bdaBeginn ⟨2020, 3, 17⟩ 0 0 6) ⟨2026, 12, 9⟩ 19 = 4 := by
  decide

/-! ## Vordienstzeiten (§ 12) -/

/-- § 12 Abs 2 Z 1a lit c GehG: Eine Berufstätigkeit ist wegen der übereinstimmenden Aufgaben gleichwertig, wenn die Aufgaben zu mindestens 75 % übereinstimmen
    (`prozentUebereinstimmung`, nach VwGH Ra 2025/12/0064 maßgeblich) und eine Ausbildung auf gleicher fachlicher Ebene erforderlich ist.
    @key p12/abs2/z1a/litc/satz1 @key p12/abs2/z1a/litc/litaa @key p12/abs2/z1a/litc/litbb -/
def gleichwertigNachLitC (prozentUebereinstimmung : Nat) (ausbildungGleicheEbene : Bool) : Bool :=
  decide (75 ≤ prozentUebereinstimmung) && ausbildungGleicheEbene

/-- Beispiele (alle Ausgänge): 75 % und gleiche Ebene genügt, 74 % nicht, 100 % ohne Ausbildung auf gleicher Ebene nicht. -/
example : gleichwertigNachLitC 75 true = true ∧ gleichwertigNachLitC 74 true = false ∧ gleichwertigNachLitC 100 false = false := by decide

/-- § 12 Abs 2 und 3 GehG: Die anrechenbaren Vordienstzeiten in Monaten: die voll anrechenbaren Zeiten nach Abs 2 (`vollMonate`) und die nützliche Berufstätigkeit nach Abs 3
    (`nuetzlichMonate`) höchstens bis zu insgesamt zehn Jahren (120 Monate).
    @key p12/abs3/satz1 -/
def anrechenbareVordienstMonate (vollMonate nuetzlichMonate : Nat) : Nat := vollMonate + min nuetzlichMonate 120

/-- Befund: Die nützliche Berufstätigkeit trägt nie mehr als zehn Jahre bei; die voll anrechenbaren Zeiten tragen immer voll bei. -/
theorem anrechenbar_nuetzlich_hoechstens_zehn_jahre (v n : Nat) :
    anrechenbareVordienstMonate v n ≤ v + 120 ∧ v ≤ anrechenbareVordienstMonate v n := by
  unfold anrechenbareVordienstMonate
  omega

/-- § 12 Abs 1 GehG: Das Besoldungsdienstalter in Monaten: wirksame Zeit im Dienstverhältnis plus anrechenbare Vordienstzeiten, soweit sie den Vorbildungsausgleich übersteigen (nie negativ).
    @key p12/abs1 -/
def besoldungsdienstalterMonate (wirksameDienstzeit vordienst ausgleich : Nat) : Nat := wirksameDienstzeit + vordienst - ausgleich

/-- Beispiele: 18 Monate Dienst und 60 Monate Vordienst bei 24 Monaten Ausgleich: 54 Monate; nützliche Berufstätigkeit von 15 Jahren zählt nur mit 120 Monaten; fehlen Vordienstzeiten und überwiegt der Ausgleich: 0. -/
example : besoldungsdienstalterMonate 18 60 24 = 54 ∧ anrechenbareVordienstMonate 24 180 = 144 ∧ besoldungsdienstalterMonate 6 0 24 = 0 := by decide

/-- § 12 Abs 6 GehG Satz 1: Die Vordienstzeit ist rechtzeitig mitgeteilt, wenn die Mitteilung binnen drei Monaten nach der Belehrung erfolgt. Fällt der
    letzte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, endet die Frist am nächsten Werktag (§ 33 Abs 2 AVG, **Lesart**: über
    § 1 DVG gilt das AVG auch im Dienstrechtsverfahren).
    @key p12/abs6/satz1 -/
def mitteilungRechtzeitig (belehrung mitteilung : Datum) : Bool :=
  le mitteilung (Grundlagen.Fristende.fristendeAvg33 (plusMonate belehrung 3))

/-- § 12 Abs 6 GehG Satz 2 und 3: Der Nachweis ist rechtzeitig, wenn er spätestens bis zum Ablauf eines Jahres nach dem Tag der Belehrung erbracht wird
    (Verschiebung des letzten Tages wie bei der Mitteilung).
    @key p12/abs6/satz2 @key p12/abs6/satz3 -/
def nachweisRechtzeitig (belehrung nachweis : Datum) : Bool := le nachweis (Grundlagen.Fristende.fristendeAvg33 (plusMonate belehrung 12))

/-- Beispiele (beide Ausgänge): Belehrung am 1. 9. 2026: Mitteilung am 1. 12. 2026 noch rechtzeitig, am 2. 12. 2026 nicht; Nachweis am 1. 9. 2027 rechtzeitig, am 2. 9. 2027 nicht.
    Belehrung am 30. 11. 2026: der 28. 2. 2027 (Klemmregel) ist ein Sonntag, das Fristende ist der 1. 3. 2027. -/
theorem mitteilung_nachweis_beispiele :
    mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = false ∧
    nachweisRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = true ∧ nachweisRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = false ∧
    mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = false := by
  decide +kernel

/-! ## Dienstalterszulage (§ 29) und Monatsbezug -/

/-- § 29 Abs 2 GehG: Die kleine Dienstalterszulage in Cent je Verwendungsgruppe.
    @key p29/abs2 -/
def kleineDaz : Verwendungsgruppe → Nat
  | .a1 => 14030 | .a1Bachelor => 13160 | .a2 => 35250 | .a3 => 14030 | .a4 => 5210 | .a5 => 5210 | .a6 => 4200 | .a7 => 3170

/-- § 29 Abs 2 GehG: Die große Dienstalterszulage in Cent je Verwendungsgruppe. -/
def grosseDaz : Verwendungsgruppe → Nat
  | .a1 => 55910 | .a1Bachelor => 52720 | .a2 => 46810 | .a3 => 22540 | .a4 => 8070 | .a5 => 8530 | .a6 => 6800 | .a7 => 4890

/-- § 29 Abs 1 und 3 GehG: Die Dienstalterszulage am `tag`: Die höchste Gehaltsstufe wird mit dem `hoechst`-ten Vorrückungstermin erreicht (`k = hoechst - 1`), die kleine Zulage gebührt nach zwei weiteren Jahren (Termin
    `hoechst`), die große nach vier (Termin `hoechst + 1`). Die Zulage ist der ganze Betrag laut Tabelle, nicht ein Zuwachs.
    @key p29/abs1/satz1 @key p29/abs1/satz2 @key p29/abs3 -/
def dienstalterszulage (g : Verwendungsgruppe) (beginn tag : Datum) : Nat :=
  if le (vorrueckungstermin beginn (hoechsteStufe g + 1)) tag then grosseDaz g
  else if le (vorrueckungstermin beginn (hoechsteStufe g)) tag then kleineDaz g
  else 0

/-- § 3 Abs 2, § 28 und § 29 GehG: Gehalt plus Dienstalterszulage am `tag` in Cent (weitere Zulagen sind nicht modelliert). `none` nur, wenn die Tabelle für die Stufe keinen Betrag hat (kommt bei stufenbegrenzter Stufe nicht vor). -/
def monatsbezug (g : Verwendungsgruppe) (beginn tag : Datum) : Option Nat :=
  (gehalt g (stufeAm beginn tag (hoechsteStufe g))).map (· + dienstalterszulage g beginn tag)

/-- Befund (alle Ausgänge): Ein Beamter der Gruppe A 2, dessen Besoldungsdienstalter am 1. 1. 1990 begann, erreicht die Stufe 19 mit dem 18. Vorrückungstermin am 1. 1. 2026 (36 Jahre). Bis zum
    31. 12. 2027 gibt es keine Dienstalterszulage, ab 1. 1. 2028 die kleine (352,50 Euro), ab 1. 1. 2030 die große (468,10 Euro). Wer am 17. 3. 2020 begonnen hat, ist am 9. 12. 2026 in Stufe 4 ohne Zulage. -/
theorem daz_beispiele :
    dienstalterszulage .a2 ⟨1990, 1, 1⟩ ⟨2027, 12, 31⟩ = 0 ∧ dienstalterszulage .a2 ⟨1990, 1, 1⟩ ⟨2028, 1, 1⟩ = 35250 ∧
    dienstalterszulage .a2 ⟨1990, 1, 1⟩ ⟨2029, 12, 31⟩ = 35250 ∧ dienstalterszulage .a2 ⟨1990, 1, 1⟩ ⟨2030, 1, 1⟩ = 46810 ∧
    monatsbezug .a2 ⟨1990, 1, 1⟩ ⟨2027, 12, 31⟩ = some 532380 ∧ monatsbezug .a2 ⟨1990, 1, 1⟩ ⟨2028, 1, 1⟩ = some (532380 + 35250) ∧
    monatsbezug .a2 ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ = some 285360 := by
  decide

end AustrianLawLean.GehG.Gehaltsschema
