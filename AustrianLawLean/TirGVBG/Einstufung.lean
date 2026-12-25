import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Vorrückung, Auszahlung, Jubiläum (§§ 43, 51, 65, 65a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. § 43 `LTI40041585` (seit 1. Jänner 2020), § 51 `LTI40055644` (seit 1. September 2026), § 65
`LTI40055645` (seit 1. September 2026), § 65a `LTI40053710` (seit 1. Jänner 2026). Frühere Fassungen (nur zum Vergleich
gelesen): § 51 `LTI40032237` (bis 31. August 2026: fiel der Zahltag auf keinen Arbeitstag, wurde am vorhergehenden
Arbeitstag gezahlt), § 65 `LTI40045377` (bis 31. August 2026, gleiche Hundertsätze), § 65a `LTI40036087` (bis 31. Dezember
2025, Pensionsbezug ohne „zur Gänze“).

**§ 43 G-VBG:** Abs 1 „beträgt der für die Vorrückung in die zweite bis 19. Entlohnungsstufe erforderliche Zeitraum jeweils
zwei Jahre und jener für die Vorrückung in die 20. Entlohnungsstufe sechs Jahre.“ Abs 2 „Die Vorrückung findet an dem auf
die Vollendung des zwei- oder sechsjährigen Zeitraumes folgenden 1. Jänner oder 1. Juli statt (Vorrückungstermin). Die
zwei- oder sechsjährige Frist gilt auch dann als am Vorrückungstermin vollstreckt, wenn sie vor dem Ablauf des dem
Vorrückungstermin folgenden 31. März bzw. 30. September endet.“ Abs 3 (Entlohnungsgruppe b ohne Reifeprüfung) „rückt nach
zwei Jahren in der Entlohnungsstufe 3 in die Entlohnungsstufe 3a und nach einem Jahr in dieser Entlohnungsstufe in die
Entlohnungsstufe 4 vor.“

**§ 51 G-VBG:** Abs 1 „am 15. eines jeden Monats für den laufenden Kalendermonat, spätestens aber am Ende des
Dienstverhältnisses, auszuzahlen.“ Abs 2 Sonderzahlung „am 15. März“, „am 15. Juni“, „am 15. September“ und „am
15. November“; „so ist die Sonderzahlung binnen einem Monat nach der Beendigung des Dienstverhältnisses auszuzahlen.“

**§ 65 Abs 1 G-VBG:** „Die Jubiläumszuwendung beträgt bei einer Dienstzeit von 25 Jahren 200 v. H., bei einer Dienstzeit von
35 Jahren 400 v. H. und bei einer Dienstzeit von 45 Jahren 100 v. H. des Monatsentgeltes“; 45 Jahre auch nach „einer
Dienstzeit von mindestens 40 Jahren“ beim Ausscheiden. Die Gemeinde „kann“ gewähren: kein Anspruch.

**§ 65a G-VBG:** „eine Treueabgeltung in der Höhe von 150 v. H. des Gehaltes eines Beamten der allgemeinen Verwaltung der
Gehaltsstufe 2 der Dienstklasse V. Für jeden weiteren Monat der späteren Inanspruchnahme erhöht sich die Treueabgeltung um
5 v. H.“, „darf jedoch insgesamt 300 v. H. dieses Gehaltes nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 25. Dezember 2026 in den Rechtssätzen (Norm) und in den Entscheidungstexten (Volltext ‚Gemeinde-Vertragsbedienstetengesetz‘
und Tirol) von Justiz, VwGH, VfGH und LVwG. OGH 9 ObA 38/18f (2018) betraf den Vorrückungsstichtag nach § 44 und dem Übergangsrecht; eine Auslegung der
hier modellierten Sätze der §§ 43, 51, 65 und 65a wurde nicht gefunden.

## Persönlicher Geltungsbereich

Für Gesundheits- und Sozialbetreuungsberufe nach § 115 gilt § 43 nicht (§ 121 lit c), und § 65 gilt mit anderer
Dienstzeit und ohne Abs 2 und 3 (§ 137). `vorrueckungstermin` und `wartejahre` gelten für sie nicht.

## Übergangsrecht

Für Dienstverhältnisse, die vor dem 1. September 2026 begonnen haben, gilt § 65 in der Fassung vom 31. August 2026 weiter
(§ 149 Abs 4, § 157 Abs 9). Die Hundertsätze sind in beiden Fassungen gleich; die Unterschiede betreffen die Dienstzeit,
die hier Eingabe ist.

## Geltungsbeginn

`vorrueckungstermin` gibt vor dem 1. Jänner 2020 `none`, `zahltag`, `sonderzahlungSpaetestens` und `jubilaeumProzent` vor
dem 1. September 2026, `treueProzent` vor dem 1. Jänner 2026. `wartejahre` und `sonderzahlungTag` nennen nur die Zahlen
der geltenden Fassung.

## Befunde

* **Die Vorrückung kann vor der Vollendung liegen (`vorrueckung_rand`):** Wer am 31. März vollendet, rückt mit dem
  1. Jänner desselben Jahres vor.
* **Die Treueabgeltung ist ab 42 Monaten späterer Inanspruchnahme ausgeschöpft (`treue_ausgeschoepft`):** Es bleibt bei
  300 vom Hundert.

## Nicht modelliert

* § 44 (Vorrückungsstichtag) und § 45 (Überstellung): eigene Regeln, nicht modelliert; § 43 Abs 3 letzter Satz
  (Überstellung).
* § 65 Abs 2 bis 4 (welche Zeiten zur Dienstzeit zählen, Hinterbliebene): die Dienstzeit ist Eingabe in Jahren.
* Die Höhe der Gehälter und Monatsentgelte (Anlagen 2a und 2b) sind Eingaben in Cent.
-/

-- Modultabelle: §§ 43 Abs 1 bis 3, 51 Abs 1 und 2, 65 Abs 1, 65a G-VBG 2012 (Tirol) | `vorrueckung_rand`, `treue_ausgeschoepft`, `jubilaeum_stufen`

namespace AustrianLawLean.TirGVBG.Einstufung

open AustrianLawLean.Grundlagen

/-! ## § 43: Vorrückung -/

/-- § 43 Abs 1: Jahre in der bisherigen Stufe, um in die Stufe `ziel` (2 bis 20) zu kommen; `none` für andere Ziele. -/
def wartejahre (ziel : Nat) : Option Nat :=
  if 2 ≤ ziel ∧ ziel ≤ 19 then some 2 else if ziel = 20 then some 6 else none

/-- § 43 Abs 2: Vorrückungstermin, wenn der Zeitraum am Tag `vollendet` (letzter Tag der Frist, **Lesart**) endet: bis
31. März der 1. Jänner desselben Jahres (Fiktion), bis 30. September der 1. Juli desselben Jahres, danach der 1. Jänner des
Folgejahres. `none` vor dem 1. Jänner 2020. -/
def vorrueckungstermin (vollendet : Datum) : Option Datum :=
  if Datum.lt vollendet ⟨2020, 1, 1⟩ then none
  else some (if vollendet.monat ≤ 3 then ⟨vollendet.jahr, 1, 1⟩
    else if vollendet.monat ≤ 9 then ⟨vollendet.jahr, 7, 1⟩
    else ⟨vollendet.jahr + 1, 1, 1⟩)

/-! ## § 51: Zahltage -/

/-- § 51 Abs 1: Zahltag des Monatsentgelts im Monat `monat`; `ende`: Ende des Dienstverhältnisses, spätestens dann. Das
Gesetz verschiebt den 15. nicht mehr auf einen Arbeitstag. `none` vor dem 1. September 2026. -/
def zahltag (jahr monat : Nat) (ende : Option Datum) : Option Datum :=
  let t : Datum := ⟨jahr, monat, 15⟩
  if Datum.lt t ⟨2026, 9, 1⟩ then none
  else some (match ende with
    | none => t
    | some e => if Datum.lt e t then e else t)

/-- § 51 Abs 2: Zahltag der Sonderzahlung für das Kalendervierteljahr `quartal` (1 bis 4). -/
def sonderzahlungTag (jahr quartal : Nat) : Option Datum :=
  if quartal = 1 then some ⟨jahr, 3, 15⟩ else if quartal = 2 then some ⟨jahr, 6, 15⟩
  else if quartal = 3 then some ⟨jahr, 9, 15⟩ else if quartal = 4 then some ⟨jahr, 11, 15⟩ else none

/-- § 51 Abs 2 letzter Satz: Endet das Dienstverhältnis vor Ablauf eines Vierteljahres, ist die Sonderzahlung binnen einem
Monat nach der Beendigung zu zahlen: spätestens an diesem Tag (ohne Verschiebung, eine Verschiebung ist nicht geregelt). -/
def sonderzahlungSpaetestens (ende : Datum) : Option Datum :=
  if Datum.lt ende ⟨2026, 9, 1⟩ then none else some (Datum.plusMonate ende 1)

/-! ## § 65 und § 65a -/

/-- § 65 Abs 1: Höchste Zuwendung in vom Hundert von Monatsentgelt und Kinderzulage nach `dienstjahre` (25, 35, 45; oder
45er-Stufe beim Ausscheiden nach mindestens 40). Die Gemeinde kann gewähren. Sonst 0. `none` vor dem 1. September 2026. -/
def jubilaeumProzent (stichtag : Datum) (dienstjahre : Nat) (scheidetAus : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 9, 1⟩ then none
  else some (if dienstjahre = 25 then 200 else if dienstjahre = 35 then 400
    else if dienstjahre = 45 ∨ (scheidetAus ∧ 40 ≤ dienstjahre ∧ dienstjahre < 45) then 100 else 0)

/-- § 65a: Treueabgeltung in vom Hundert des Gehalts V/2. `monate`: Monate der späteren Inanspruchnahme der Alterspension
gegenüber dem frühestmöglichen Zeitpunkt (mindestens zwölf für den Anspruch: ein Jahr länger im Dienst); `ende`:
Beendigung durch Kündigung der Vertragsbediensteten oder einvernehmlich. `none` vor dem 1. Jänner 2026. -/
def treueProzent (stichtag : Datum) (monate : Nat) (ende : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none
  else some (if ende ∧ 12 ≤ monate then min 300 (150 + 5 * (monate - 12)) else 0)

/-! ## Sätze -/

/-- Jede Vorrückung ist am 1. Jänner oder 1. Juli im Jahr der Vollendung oder im Folgejahr. -/
theorem vorrueckung_termine (v t : Datum) (h : vorrueckungstermin v = some t) :
    t.tag = 1 ∧ (t.monat = 1 ∨ t.monat = 7) ∧ t.jahr ≤ v.jahr + 1 ∧ v.jahr ≤ t.jahr := by
  unfold vorrueckungstermin at h
  split at h
  · simp at h
  · injection h with h
    split at h
    · subst h; refine ⟨rfl, Or.inl rfl, by simp, by simp⟩
    · split at h
      · subst h; refine ⟨rfl, Or.inr rfl, by simp, by simp⟩
      · subst h; refine ⟨rfl, Or.inl rfl, by simp, by simp⟩

example : (⟨2026, 7, 1⟩ : Datum).tag = 1 :=
  (vorrueckung_termine ⟨2026, 8, 20⟩ ⟨2026, 7, 1⟩ (by decide)).1

/-- Die Randtage: 31. März noch 1. Jänner, 1. April schon 1. Juli, 1. Oktober erst der nächste 1. Jänner. -/
theorem vorrueckung_rand :
    vorrueckungstermin ⟨2026, 3, 31⟩ = some ⟨2026, 1, 1⟩ ∧ vorrueckungstermin ⟨2026, 4, 1⟩ = some ⟨2026, 7, 1⟩ ∧
      vorrueckungstermin ⟨2026, 9, 30⟩ = some ⟨2026, 7, 1⟩ ∧ vorrueckungstermin ⟨2026, 10, 1⟩ = some ⟨2027, 1, 1⟩ ∧
      vorrueckungstermin ⟨2019, 12, 31⟩ = none := by decide

example : wartejahre 2 = some 2 ∧ wartejahre 19 = some 2 ∧ wartejahre 20 = some 6 ∧ wartejahre 1 = none ∧
    wartejahre 21 = none := by decide

/-- § 51: Der 15. bleibt auch am Samstag der Zahltag (15. August 2027 ist ein Sonntag), das Ende zieht ihn vor. -/
theorem zahltag_grenzen :
    zahltag 2027 8 none = some ⟨2027, 8, 15⟩ ∧ zahltag 2027 8 (some ⟨2027, 8, 10⟩) = some ⟨2027, 8, 10⟩ ∧
      zahltag 2027 8 (some ⟨2027, 8, 20⟩) = some ⟨2027, 8, 15⟩ ∧ zahltag 2026 8 none = none ∧
      sonderzahlungTag 2027 4 = some ⟨2027, 11, 15⟩ ∧ sonderzahlungTag 2027 5 = none ∧
      sonderzahlungSpaetestens ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ := by decide

/-- Die Stufen 25, 35 und 45; vor 40 Jahren gibt das Ausscheiden nichts. -/
theorem jubilaeum_stufen :
    jubilaeumProzent ⟨2026, 9, 1⟩ 25 false = some 200 ∧ jubilaeumProzent ⟨2026, 9, 1⟩ 35 false = some 400 ∧
      jubilaeumProzent ⟨2026, 9, 1⟩ 45 false = some 100 ∧ jubilaeumProzent ⟨2026, 9, 1⟩ 40 true = some 100 ∧
      jubilaeumProzent ⟨2026, 9, 1⟩ 39 true = some 0 ∧ jubilaeumProzent ⟨2026, 9, 1⟩ 40 false = some 0 ∧
      jubilaeumProzent ⟨2026, 9, 1⟩ 26 false = some 0 ∧ jubilaeumProzent ⟨2026, 8, 31⟩ 25 false = none := by decide

/-- Nie mehr als 300 vom Hundert. -/
theorem treue_deckel (s : Datum) (m p : Nat) (b : Bool) (h : treueProzent s m b = some p) : p ≤ 300 := by
  unfold treueProzent at h
  split at h
  · simp at h
  · injection h with h
    split at h <;> omega

/-- Ab 42 Monaten späterer Inanspruchnahme genau 300 vom Hundert. -/
theorem treue_ausgeschoepft (s : Datum) (m : Nat) (h : Datum.lt s ⟨2026, 1, 1⟩ = false) (hm : 42 ≤ m) :
    treueProzent s m true = some 300 := by
  have h12 : 12 ≤ m := by omega
  have h300 : 300 ≤ 150 + 5 * (m - 12) := by omega
  simp [treueProzent, h, h12, Nat.min_eq_left h300]

example : treueProzent ⟨2026, 1, 1⟩ 60 true = some 300 := treue_ausgeschoepft _ 60 (by decide) (by decide)

example : (200 : Nat) ≤ 300 := treue_deckel ⟨2026, 1, 1⟩ 22 200 true (by decide)

example : treueProzent ⟨2026, 1, 1⟩ 11 true = some 0 ∧ treueProzent ⟨2026, 1, 1⟩ 12 true = some 150 ∧
    treueProzent ⟨2026, 1, 1⟩ 13 true = some 155 ∧ treueProzent ⟨2026, 1, 1⟩ 42 true = some 300 ∧
    treueProzent ⟨2026, 1, 1⟩ 100 true = some 300 ∧ treueProzent ⟨2026, 1, 1⟩ 24 false = some 0 ∧
    treueProzent ⟨2025, 12, 31⟩ 24 true = none := by decide

end AustrianLawLean.TirGVBG.Einstufung
