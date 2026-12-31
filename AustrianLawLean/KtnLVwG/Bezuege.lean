import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Kärntner Landesverwaltungsgerichtsgesetz: Bezüge der Landesverwaltungsrichter (§ 24 Abs 2 bis 4)

Fassung: RIS, geltende Fassung am 30. Dezember 2026: § 24 Abs 2 bis 4 in LKT40020699 (ab 1. Januar 2026;
keine spätere Fassung bekannt). Frühere Fassungen (bis 31. Dezember 2025) sind nicht modelliert; die Beträge hier gelten ab 1. Januar 2026. Beträge in ganzen Cent.

## Geltungsbeginn

Die Gehaltstabelle (§ 24 Abs 2) und die Zulagen (§ 24 Abs 3 bis 4) gelten in der Fassung ab 1. Januar 2026.
Ein Betrag für einen früheren Zeitpunkt ist nicht modelliert.

Suche am 31. Dezember 2026 im RIS (Landesrecht konsolidiert, Stand 15. Jänner 2027) nach Verordnungen und späteren Gesetzen, die an diesen Bezügen etwas ändern: nichts gefunden.

## Geltungsbereich (Übergangsrecht, nicht vollständig modelliert)

Nach Artikel II Abs 1 LGBl. Nr. 51/2025 tritt das Gesetz mit dem der Kundmachung folgenden Tag in Kraft, soweit die
folgenden Absätze nichts anderes bestimmen. § 24 in der Fassung des Art. I gilt für ab dann neu ernannte
Landesverwaltungsrichter (Abs 2). Bereits ernannte Richter behalten die alte Tabelle (Abs 3), es sei denn, sie geben eine
Optionserklärung ab (Abs 4 bis 7). Das Modell rechnet nur für neu ernannte Richter. Die alte Tabelle des Abs 3, die
Optionsregeln und der Fall einer Verschlechterung (Abs 6) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Quellen

§ 24 Abs 2: „Das Gehalt eines Landesverwaltungsrichters beträgt: […]“ (Gehaltsstufen 1 bis 11, Euro-Tabelle).

§ 24 Abs 3: „Dem Präsidenten und dem Vizepräsidenten gebührt eine Verwendungszulage in Prozentsätzen des
Gehaltes eines Landesverwaltungsrichters der Gehaltsstufe 1: 1. Präsident 25 % 2. Vizepräsident 15 %“.

§ 24 Abs 4: „Für die Vorrückung ist der Vorrückungsstichtag maßgebend. Der für die Vorrückung in die zweite
Gehaltsstufe erforderliche Zeitraum beträgt abweichend von § 143 Abs. 1 K-DRG sieben Jahre, ansonsten vier
Jahre. Einem Landesverwaltungsrichter, der die höchste Gehaltsstufe erreicht hat, gebührt nach vier Jahren
eine für die Bemessung des Ruhegenusses anrechenbare Dienstalterszulage im Ausmaß von 10 % des Gehalts eines
Landesverwaltungsrichters der Gehaltsstufe 1.“

## Lesarten

* **Vorrückungstermin.** § 24 Abs 4 weicht nur von § 143 Abs 1 K-DRG 1994 ab. § 143 Abs 2 (LKT40013535) gilt deshalb:
  Vorgerückt wird am 1. Jänner oder 1. Juli nach Vollendung des Zeitraums (`vorrueckungstermin`). Die Zeiträume werden
  zusammen ab dem Vorrückungsstichtag gerechnet (Lesart). Aufschub und Hemmung sind nicht modelliert.
* **Vollendete Jahre (Lesart).** Für die Dienstalterszulage zählt das Modell die vier Jahre wie das Lebensalter nach
  § 903 ABGB (`lebensalter`).
* **Rundung (Lesart, nicht geregelt).** Das Kärntner Gesetz enthält in § 24 keine Rundungsregel. Ergibt ein
  Prozentsatz keinen ganzen Cent, ist der Betrag `none` (‚nicht in ganzen Cent und keine Rundungsregel gelesen‘),
  nicht gerundet. Ob das K-DRG 1994 eine Rundung vorsieht, ist nicht geprüft.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Normsuche § 24 und Wortsuchen bei Vwgh, Lvwg, Vfgh): LVwG Kärnten,
18. 11. 2014, KLVwG-1470/38/2014, stellt die besoldungsrechtliche Stellung nach § 24 Abs 4 und 6 fest; VwGH Ro 2016/12/0019 und
Ro 2016/12/0029 betreffen den Vorrückungsstichtag, Ra 2015/12/0003 das Dienstrecht. Keine dieser Entscheidungen ist für die
Rechenregeln dieses Moduls ausgewertet.

## Befunde

* **Verwendungszulage des Vizepräsidenten (15 %):** Der Prozentsatz ergibt aus der Gehaltsstufe 1
  (6 620,68 Euro) 993,102 Euro, also keinen ganzen Cent. Der Präsident (25 %) erhält 1 655,17 Euro.
* **Dienstalterszulage (10 %):** 662,068 Euro, ebenfalls nicht in ganzen Cent. Das Modell gibt keinen Betrag an,
  sondern `anspruchBetragOffen`: ein Anspruch besteht nach vier Jahren in der höchsten Stufe, die Höhe ist ohne
  Rundungsregel nicht bestimmt.
* **Vorrückung:** Die erste Vorrückung (in Stufe 2) braucht sieben Jahre, jede weitere vier. Die höchste Stufe 11
  ist nach 43 vollendeten Jahren erreicht (7 + 9 mal 4), wirksam jeweils erst am Vorrückungstermin.

## Modell

`gehaltsstufe s` liefert den Betrag der Stufe in Cent. `stufeNachJahren n` ist die Stufe nach `n` vollendeten
Jahren seit dem Vorrückungsstichtag; `stufeAm start stichtag` rechnet mit den Vorrückungsterminen. `verwendungszulage p` rechnet `p` Prozent der Gehaltsstufe 1 und liefert `none`,
wenn kein ganzer Cent herauskommt. `dienstalterszulage seit stichtag` unterscheidet den fehlenden Anspruch vom Betrag, der
offen bleibt.

## Stellen

@nicht-modelliert 20000253/p24/abs1: Bestandteile der Bezüge; die Beträge stehen in Abs 2 bis 4.
@key 20000253/p24/abs2
@key 20000253/p24/abs3
@key 20000253/p24/abs4
@nicht-modelliert 20000253/p24/abs5: Abgeltung von Mehrleistungen; ohne Zahl.
@nicht-modelliert 20000253/p24/abs8: Verwendung nach Ende des Amtes; Dienstrecht.
@nicht-modelliert 20000253/p24/abs9: Verweis auf § 301 K-DRG 1994.

-/

namespace AustrianLawLean.KtnLVwG.Bezuege

/-- Ergebnis der Dienstalterszulage nach § 24 Abs 4 letzter Satz: kein Anspruch, Anspruch mit einem Betrag in
ganzen Cent, oder Anspruch ohne bestimmbaren Betrag (keine Rundungsregel gelesen). Eigene Konstruktoren, damit
„kein Anspruch“ nie wie ein Betrag von null wirkt. -/
inductive Dienstalterszulage where
  | keinAnspruch
  | anspruchBetragOffen
  | anspruch (cent : Nat)
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Gehaltstabelle in Cent (Gehaltsstufen 1 bis 11). Andere Stufen: `none`. -/
def gehaltsstufe : Nat → Option Nat
  | 1 => some 662068
  | 2 => some 696435
  | 3 => some 735856
  | 4 => some 770223
  | 5 => some 793471
  | 6 => some 825816
  | 7 => some 859172
  | 8 => some 891518
  | 9 => some 924873
  | 10 => some 957218
  | 11 => some 992597
  | _ => none

/-- § 24 Abs 4: Stufe nach `n` vollendeten Jahren seit dem Vorrückungsstichtag (Lesart: vollendete Jahre).
Stufe 1 bis 6 Jahre; die zweite Stufe nach sieben Jahren, jede weitere nach vier Jahren; höchstens Stufe 11. -/
def stufeNachJahren (n : Nat) : Nat :=
  if n < 7 then 1 else if 2 + (n - 7) / 4 ≤ 11 then 2 + (n - 7) / 4 else 11

/-- Vollendete Jahre vom Vorrückungsstichtag `start` bis zum Stichtag `stichtag` (Lesart wie das Lebensalter,
`Grundlagen.lebensalter`). -/
def vollendeteJahre (start stichtag : AustrianLawLean.Grundlagen.Datum) : Nat :=
  AustrianLawLean.Grundlagen.Datum.lebensalter start stichtag

/-- § 143 Abs 2 K-DRG 1994: der Vorrückungstermin zum Zeitraum von `jahre` Jahren ab `start`. Endet der Zeitraum bis zum
31. März, ist es der 1. Jänner dieses Jahres; bis zum 30. September der 1. Juli; danach der 1. Jänner des Folgejahres. Bei einem
Jahrestag am 1. April oder 1. Oktober hängt die Zuordnung daran, ob der Zeitraum am Tag davor endet: `none`. -/
def vorrueckungstermin (start : AustrianLawLean.Grundlagen.Datum) (jahre : Nat) : Option AustrianLawLean.Grundlagen.Datum :=
  if (start.monat = 4 || start.monat = 10) && start.tag = 1 then none
  else
    let j := start.jahr + jahre
    if start.monat ≤ 3 then some ⟨j, 1, 1⟩
    else if start.monat ≤ 9 then some ⟨j, 7, 1⟩
    else some ⟨j + 1, 1, 1⟩

/-- Stufe am Tag `stichtag` nach dem Vorrückungsstichtag `start` (§ 24 Abs 4 mit § 143 Abs 2 K-DRG): Vorgerückt wird erst am
Vorrückungstermin, nach sieben Jahren und dann alle vier Jahre. `none` bei einem Jahrestag am 1. April oder 1. Oktober.
Aufschub und Hemmung der Vorrückung sind nicht modelliert. -/
def stufeAm (start stichtag : AustrianLawLean.Grundlagen.Datum) : Option Nat :=
  if (start.monat = 4 || start.monat = 10) && start.tag = 1 then none
  else some (1 + (List.range 10).countP (fun i =>
    match vorrueckungstermin start (7 + 4 * i) with
    | some d => AustrianLawLean.Grundlagen.Datum.le d stichtag
    | none => false))

/-- Gehalt nach `n` vollendeten Jahren (Stufe aus `stufeNachJahren`). -/
def gehaltNachJahren (n : Nat) : Option Nat := gehaltsstufe (stufeNachJahren n)

/-- § 24 Abs 3: Verwendungszulage in `p` Prozent der Gehaltsstufe 1, in Cent. `none`, wenn `p` Prozent
der Gehaltsstufe 1 keinen ganzen Cent ergeben (keine Rundungsregel gelesen). Präsident: `p = 25`, Vizepräsident: `p = 15`. -/
def verwendungszulage (p : Nat) : Option Nat :=
  if (662068 * p) % 100 = 0 then some (662068 * p / 100) else none

/-- § 24 Abs 4 letzter Satz: Dienstalterszulage nach vier Jahren in der höchsten Stufe (10 % der Stufe 1).
`seit` ist der Tag, an dem die höchste Stufe erreicht wurde; die vollendeten Jahre bis `stichtag` zählen wie
bei der Vorrückung (`vollendeteJahre`). -/
def dienstalterszulage (seit stichtag : AustrianLawLean.Grundlagen.Datum) : Dienstalterszulage :=
  if vollendeteJahre seit stichtag < 4 then .keinAnspruch
  else if (662068 * 10) % 100 = 0 then .anspruch (662068 * 10 / 100)
  else .anspruchBetragOffen

/-! ## Sätze -/

/-- Vorrückungsstichtag 15. Juni 2019: Die sieben Jahre enden im Juni 2026, vorgerückt wird am 1. Juli 2026. Endet der
Zeitraum erst im Oktober, ist es der 1. Jänner danach. Bei einem Vorrückungsstichtag 1. April bleibt es unbestimmt. -/
theorem vorrueckung_datum :
    stufeAm ⟨2019, 6, 15⟩ ⟨2026, 6, 30⟩ = some 1 ∧ stufeAm ⟨2019, 6, 15⟩ ⟨2026, 7, 1⟩ = some 2 ∧
    stufeAm ⟨2019, 10, 15⟩ ⟨2026, 12, 31⟩ = some 1 ∧ stufeAm ⟨2019, 10, 15⟩ ⟨2027, 1, 1⟩ = some 2 ∧
    stufeAm ⟨2019, 2, 15⟩ ⟨2026, 1, 1⟩ = some 2 ∧ stufeAm ⟨2019, 4, 1⟩ ⟨2026, 7, 1⟩ = none := by
  decide +kernel

/-- Die Vorrückungsgrenzen: sieben vollendete Jahre bis Stufe 2, dann alle vier Jahre; Stufe 11 nach 43 Jahren. -/
theorem vorrueckung_grenzen :
    stufeNachJahren 6 = 1 ∧ stufeNachJahren 7 = 2 ∧ stufeNachJahren 10 = 2 ∧
    stufeNachJahren 11 = 3 ∧ stufeNachJahren 42 = 10 ∧ stufeNachJahren 43 = 11 := by
  decide

/-- Die Stufe steigt nie über 11 und nie unter 1. -/
theorem vorrueckung_beschraenkt (n : Nat) : 1 ≤ stufeNachJahren n ∧ stufeNachJahren n ≤ 11 := by
  unfold stufeNachJahren
  split <;> (try split) <;> omega

/-- Die Stufe wächst mit den Jahren (nie zurück). -/
theorem vorrueckung_monoton (n m : Nat) (h : n ≤ m) : stufeNachJahren n ≤ stufeNachJahren m := by
  unfold stufeNachJahren
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Beispiel: Nach sieben vollendeten Jahren steht der Betrag der Stufe 2 (6 964,35 Euro) an; zuvor noch Stufe 1. -/
theorem gehalt_beispiel :
    gehaltNachJahren 6 = some 662068 ∧ gehaltNachJahren 7 = some 696435 := by
  decide

/-- Die Gehaltstabelle hat die Stufen 1 bis 11; die Stufe 12 gibt es nicht. -/
theorem gehaltsstufe_grenzen : gehaltsstufe 11 = some 992597 ∧ gehaltsstufe 12 = none := by
  decide

/-- Verwendungszulage des Präsidenten: 25 % von 6 620,68 Euro sind 1 655,17 Euro, ein ganzer Cent-Betrag. -/
theorem verwendungszulage_praesident : verwendungszulage 25 = some 165517 := by
  decide

/-- Verwendungszulage des Vizepräsidenten: 15 % von 6 620,68 Euro sind 993,102 Euro. Kein ganzer Cent, keine
Rundungsregel: `none`. -/
theorem verwendungszulage_vizepraesident_offen : verwendungszulage 15 = none := by
  decide

/-- Dienstalterszulage: vor vier Jahren in der höchsten Stufe kein Anspruch; danach ein Anspruch, dessen Betrag
(662,068 Euro) nicht in ganzen Cent ist, also nicht als Betrag gilt. -/
theorem dienstalterszulage_beispiel :
    dienstalterszulage ⟨2022, 6, 15⟩ ⟨2026, 6, 14⟩ = .keinAnspruch ∧
    dienstalterszulage ⟨2022, 6, 15⟩ ⟨2026, 6, 15⟩ = .anspruchBetragOffen := by
  decide +kernel

end AustrianLawLean.KtnLVwG.Bezuege
