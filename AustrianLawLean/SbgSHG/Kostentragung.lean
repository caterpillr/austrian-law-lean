import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Wer trägt die Kosten der Sozialhilfe? (§§ 40, 41 Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer `10000242`).
Dokumentnummern: § 40 `LSB40029211` (ab 1. Jänner 2025), § 41 `LSB40029212` (1. Jänner 2025 bis 31. Dezember 2027).

Zitate (wörtlich, Auszüge):
* **§ 40 Abs 5 Satz 1:** „Zu den vom Land zu tragenden Kosten der sozialen Dienste haben die Gemeinden des politischen Bezirkes, in
  dem sie angefallen sind, dem Land jährlich einen Beitrag von 50 vH zu leisten.“
* **§ 40 Abs 8 Satz 2:** „Zur Berechnung dieses Beitrages sind die gesamten Personalkosten des Landes für seine bei den
  Bezirkshauptmannschaften mit der Sozialhilfe befaßten Bediensteten mit dem Faktor 0,525 zu vervielfachen.“
* **§ 40 Abs 10 Sätze 2 bis 4:** „Dies gilt für 75 vH des vorgeschriebenen oder mitgeteilten Beitrages auch dann, wenn der
  bescheidmäßige Ausspruch verlangt wird.“ „Ab dem vierten Werktag nach Fälligkeit sind Verzugszinsen in der Höhe von 4 % zu
  entrichten.“
* **§ 41 Satz 1:** „Auf Verlangen haben die Gemeinden dem Land jeweils zum 15. Februar, 15. Mai, 15. August und 15. November
  Vorschüsse von je 22,5 vH der für das laufende Kalenderjahr zu erwartenden Beitragsanteile zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Beitragssätze des § 40 Abs 4 stehen mit ihren Jahren im Gesetz; die Abs 4, 5 und 8 gelten seit 1. Jänner 1995 (Art II Abs 6
LGBl. Nr. 28/1995), für frühere Jahre ist das Ergebnis `none`. Nach § 61 Abs 18 betrug der Gemeindebeitrag zu den Kosten der
Tageszentren des Jahres 2023 nur 25 vH. Die Regeln zu Verzugszinsen und Aufteilung gelten in der
Fassung ab 1. Jänner 2025; davor (`LSB40027686`) galt dieselbe 4-vH-Regel ohne die Werktagsfrist, `verzugszinsenProzent` gibt dort `none`. § 41 gilt in
dieser Fassung vom 1. Jänner 2025 an; der Satz über die Teilung in zwei Hälften tritt mit Ablauf des 31. Dezember 2027 außer Kraft. Lesart: § 61 Abs 21 nennt dafür
den ‚vorletzten Satz‘ des § 41; im konsolidierten Text ist der vorletzte Satz nicht die Hälfteregel. Gelesen wird die Hälfteregel.

## Rechtsprechung

Abgefragt am 27. 12. 2026, `judikatur "SHG Slbg 1975 §40" --gericht Vwgh`: 2 Treffer, keiner zu den hier gerechneten Sätzen.

## Befunde

* **Halbierter Ausgleich 2025 bis 2027 (`halbe_verrechnung_offen`):** ‚Für den Zeitraum 1. Jänner 2025 bis 31. Dezember 2027‘ kann
  das Jahr des Voranschlags oder das Jahr der Verrechnung meinen. Beide Lesarten stimmen für die Haushaltsjahre 2025 und 2026 überein,
  für 2024 und 2027 nicht; dort sagt das Modell `none`.
* **Vorschüsse (`vorschuesse_neunzig`):** Vier Raten zu 22,5 vH ergeben 90 vH; der Rest kommt mit der Verrechnung.

## Nicht modelliert

* @nicht-modelliert p40/abs1: Kostentragung nach Maßgabe der folgenden Bestimmungen (Verweis).
* @nicht-modelliert p40/abs2: Begriff der Kosten.
* @nicht-modelliert p40/abs3: Anrechnung von Ersatzleistungen, Strafgeldern und sonstigen Einnahmen auf die Landeskosten.
* @nicht-modelliert p40/abs6: entfallen.
* @nicht-modelliert p40/abs7: ungedeckte Kosten eigener Heime trägt ihr Träger.
* @nicht-modelliert p40/abs9: Vorschreibung und Bescheidverlangen binnen sechs Wochen ab Zustellung.
* @nicht-modelliert p41/t1/satz2-3: Ermittlung der Vorschüsse aus dem Voranschlag und Mitteilung der Differenzen.
* @nicht-modelliert p41/t1/satz5: Verweis auf § 40 Abs 10.
* Die Aufteilung auf Bezirke und Gemeinden nach Bevölkerungszahl (FAG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41 S.SHG (Beitrag der Gemeinden, Verzugszinsen, Vorschüsse, Verrechnung 2025 bis 2027) | `beitrag_stufen`, `vorschuesse_neunzig`, `halbe_verrechnung_offen`

namespace AustrianLawLean.SbgSHG.Kostentragung

open AustrianLawLean.Grundlagen (Datum)

/-- § 40 Abs 4 Satz 1: Beitrag der Gemeinden zu den Kosten der Hilfe zur Sicherung des Lebensbedarfes in Promille nach dem Jahr, in
    dem die Kosten angefallen sind; vor 1995 `none` (Art II Abs 6 LGBl. Nr. 28/1995). Dieselben Sätze gelten nach Abs 4a für den
    Aufwand nach § 14 Abs 3 (dort zum Pauschalbetrag).
    @key 10000242/p40/abs4
    @key 10000242/p40/abs4a -/
def promille (jahr : Nat) : Option Nat :=
  if jahr < 1995 then none
  else some (if jahr ≤ 2005 then 650
    else if jahr = 2006 then 610
    else if jahr = 2007 then 580
    else if jahr = 2008 then 550
    else if jahr = 2009 then 525
    else 500)

/-- Die Stufen: 65, 61, 58, 55, 52,5 und ab 2010 50 vH; vor 1995 nichts. -/
theorem beitrag_stufen :
    promille 1994 = none ∧ promille 1995 = some 650 ∧ promille 2005 = some 650 ∧ promille 2006 = some 610 ∧
    promille 2007 = some 580 ∧ promille 2008 = some 550 ∧ promille 2009 = some 525 ∧ promille 2010 = some 500 ∧
    promille 2026 = some 500 := by decide

/-- Der Satz sinkt nie mit späterem Jahr. -/
theorem promille_faellt (j k a b : Nat) (h : j ≤ k) (ha : promille j = some a) (hb : promille k = some b) : b ≤ a := by
  unfold promille at ha hb
  split at ha
  · cases ha
  split at hb
  · cases hb
  injection ha with ha
  injection hb with hb
  subst ha hb
  repeat' split
  all_goals omega

/-- Beispiel zum Satz. -/
example : (500 : Nat) ≤ 650 := promille_faellt 2004 2020 650 500 (by omega) (by decide) (by decide)

/-- § 61 Abs 18: Satz zu den Kosten der Tageszentren (soziale Dienste nach § 22 Abs 3, die in den Beitrag nach Abs 4 eingehen): 2023 nur
    25 vH. -/
def promilleTageszentren (jahr : Nat) : Option Nat := if jahr = 2023 then some 250 else promille jahr

/-- Die Ausnahme gilt nur für 2023. -/
theorem tageszentren_2023 :
    promilleTageszentren 2022 = some 500 ∧ promilleTageszentren 2023 = some 250 ∧ promilleTageszentren 2024 = some 500 := by decide

/-- § 40 Abs 4: Beitrag in Cent (nicht gerundet, der Text nennt keine Rundung). Die Kosten sind ohne die Aufwände nach § 14 Abs 3 und
    § 17 Abs 7a. -/
def beitrag (jahr : Nat) (kosten : Nat) : Option Rat := (promille jahr).map (fun p => (p : Rat) * kosten / 1000)

/-- § 40 Abs 5 Satz 1: Beitrag zu den sozialen Diensten: 50 vH (ab 1995).
    @key 10000242/p40/abs5 -/
def beitragDienste (jahr kosten : Nat) : Option Rat := if jahr < 1995 then none else some ((kosten : Rat) / 2)

/-- § 40 Abs 8 Satz 2: Beitrag des Landes zum Personal der Stadt Salzburg: Personalkosten der Bezirkshauptmannschaften mal 0,525 (ab
    1995).
    @key 10000242/p40/abs8 -/
def beitragPersonalStadt (jahr personalkostenBH : Nat) : Option Rat :=
  if jahr < 1995 then none else some ((personalkostenBH : Rat) * 525 / 1000)

/-- Zahlenbeispiele. -/
theorem beitrag_beispiele_sbgshg :
    beitrag 2009 100000 = some 52500 ∧ beitrag 2026 100000 = some 50000 ∧ beitragDienste 2026 100000 = some 50000 ∧
    beitragPersonalStadt 2026 100000 = some 52500 ∧ beitrag 1994 100000 = none ∧ beitragDienste 1994 1 = none ∧
    beitragPersonalStadt 1994 1 = none := by decide +kernel

/-- § 40 Abs 10 Satz 2: Teil des vorgeschriebenen Beitrags (Cent), der sechs Wochen nach Zustellung fällig wird: alles, bei
    Verlangen eines Bescheides 75 vH.
    @key 10000242/p40/abs10/satz1-2 -/
def faellig (vorgeschrieben : Nat) (bescheidVerlangt : Bool) : Rat :=
  if bescheidVerlangt then (vorgeschrieben : Rat) * 3 / 4 else vorgeschrieben

/-- Mit und ohne Bescheidverlangen. -/
theorem faellig_beispiele_sbgshg : faellig 100000 false = 100000 ∧ faellig 100000 true = 75000 := by decide +kernel

/-- § 40 Abs 10 Sätze 3 und 4: Werden Verzugszinsen (4 vH) fällig, wenn das Geld am `werktag`-ten Werktag nach der Fälligkeit
    eingeht (Samstag zählt nicht)? Vor 2025 `none`.
    @key 10000242/p40/abs10/satz3-4 -/
def verzugszinsenProzent (stichtag : Datum) (werktag : Nat) : Option Nat :=
  if stichtag.lt ⟨2025, 1, 1⟩ then none else some (if werktag ≤ 3 then 0 else 4)

/-- Dritter Werktag zinsfrei, vierter nicht. -/
theorem zinsen_grenze :
    verzugszinsenProzent ⟨2026, 1, 1⟩ 3 = some 0 ∧ verzugszinsenProzent ⟨2026, 1, 1⟩ 4 = some 4 ∧
    verzugszinsenProzent ⟨2024, 12, 31⟩ 4 = none ∧ verzugszinsenProzent ⟨2025, 1, 1⟩ 0 = some 0 := by decide

/-- § 41 Satz 1: Vorschusstermine (Monat, Tag).
    @key 10000242/p41/t1/satz1 -/
def termine : List (Nat × Nat) := [(2, 15), (5, 15), (8, 15), (11, 15)]

/-- § 41 Satz 1: Ist der Tag ein Vorschusstermin? Nur auf Verlangen. -/
def vorschussFaellig (verlangt : Bool) (d : Datum) : Bool := verlangt && termine.any (fun t => t.1 == d.monat && t.2 == d.tag)

/-- Höhe einer Rate in Cent: 22,5 vH der erwarteten Beitragsanteile. -/
def rate (erwartet : Nat) : Rat := (erwartet : Rat) * 225 / 1000

/-- Die Termine sind vier Tage; ohne Verlangen keiner. -/
theorem termine_grenzen :
    vorschussFaellig true ⟨2026, 2, 15⟩ = true ∧ vorschussFaellig true ⟨2026, 11, 15⟩ = true ∧
    vorschussFaellig true ⟨2026, 2, 16⟩ = false ∧ vorschussFaellig false ⟨2026, 2, 15⟩ = false := by decide

/-- Vier Raten sind 90 vH. -/
theorem vorschuesse_neunzig : (termine.map (fun _ => rate 100000)).foldl (· + ·) 0 = 90000 := by decide +kernel

/-- § 41 Satz 4: Wird die Differenz für das Haushaltsjahr `jahr` je zur Hälfte am 15. Februar und 15. November des Folgejahres
    verrechnet? `none`, wo die Lesarten (Haushaltsjahr oder Verrechnungsjahr) verschieden ausgehen.
    @key 10000242/p41/t1/satz4 -/
def haelftig (jahr : Nat) : Option Bool :=
  let haushalt := decide (2025 ≤ jahr ∧ jahr ≤ 2027)
  let verrechnung := decide (2025 ≤ jahr + 1 ∧ jahr + 1 ≤ 2027)
  if haushalt = verrechnung then some haushalt else none

/-- 2025 und 2026 gelten beide Lesarten; 2024 und 2027 gehen sie auseinander; davor und danach gilt die Teilung nicht. -/
theorem halbe_verrechnung_offen :
    haelftig 2023 = some false ∧ haelftig 2024 = none ∧ haelftig 2025 = some true ∧ haelftig 2026 = some true ∧
    haelftig 2027 = none ∧ haelftig 2028 = some false := by decide

end AustrianLawLean.SbgSHG.Kostentragung
