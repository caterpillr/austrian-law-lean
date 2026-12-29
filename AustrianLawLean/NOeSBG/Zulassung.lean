import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Sozialbetreuungsberufegesetz 2007 (NÖ SBBG 2007): Stufen, Mindestalter, Ausbildungsumfang, Fortbildung, Vertrauenswürdigkeit, Strafen

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20000958. Modelliert wird die Fassung seit dem
22. August 2017 (`geltungsbeginn`). Dokumentnummern dieser Fassung: § 2 LNO40025362, § 10a LNO40025387,
§ 14 LNO40025374, § 17 LNO40025377, § 18 LNO40020046 (seit 8. Juni 2016), Anlage 4 LNO40025388. Seit 1. Jänner 2015
unverändert (§ 11 LNO40009728, § 12 LNO40009729, § 13 LNO40009730, § 19 LNO40009736, Anlage 1 LNO40009740).

§ 17 Abs 1 NÖ SBBG 2007 (Ausschnitt): „Die Berufsbezeichnung „Heimhelferin“ oder „Heimhelfer“ darf nur von Personen
geführt werden, die 1. das 18. Lebensjahr vollendet haben, 2. für die Erfüllung der Aufgaben erforderliche gesundheitliche
Eignung und Vertrauenswürdigkeit (§ 18) besitzen, 3. die Ausbildung gemäß § 11 absolviert haben oder deren
Ausbildungsnachweis nach § 16 anerkannt wurde, […]“

§ 18 Abs 4 NÖ SBBG 2007 (Ausschnitt): „Nicht vertrauenswürdig ist, 1. wer wegen einer oder mehrerer mit Vorsatz begangener strafbaren Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist, und 2. wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit der verurteilten Person die Begehung der gleichen oder einer ähnlichen strafbaren Handlung bei Ausübung eines Sozialbetreuungsberufes zu befürchten ist.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Funktionen rechnen nur für Stichtage ab dem 22. August 2017. Davor steht `offen` bzw. `none`, weil die Fassungen
von § 2, § 10a, § 14, § 17 und Anlage 4 vorher andere waren (die früheren Dokumentnummern stehen in `stand/`, nicht
gelesen).

## Ausbildung und Fortbildung (Zahlen)

Die Stunden stehen in §§ 10a, 11, 12, 13 (theoretisch in Unterrichtseinheiten, praktisch in Stunden) und § 14. Anlage 1
(Heimhelferin) und Anlage 4 (Alltagsbegleiterin) sind im Gesetz als Liste mit Stundenzahlen angegeben; diese Summen
werden mit dem Gesetzestext gleichgesetzt. Anlage 2 und 3 stehen im RIS-Text in einem Layout, aus dem die Zuordnung je
Schwerpunkt nicht sicher hervorgeht; hier bleibt es bei den Gesamtzahlen aus §§ 12 und 13.

## Befunde

* **Mindestalter nach Stufe (§ 17):** Heimhelferin und Alltagsbegleiterin 18, Fach-Sozialbetreuerin 19, Diplom-Sozialbetreuerin
  20 Jahre. Ob das Lebensjahr am Geburtstag oder erst mit dem Ablauf des Vortags vollendet ist, gibt der Text nicht
  her (VwGH 95/08/0240 und 84/03/0354 führen zu verschiedenen Tagen); dort, wo beide Lesarten auseinanderfallen, gibt
  die Funktion `offen` (`altersErfuellt`, Beispiel am Vortag des Geburtstags).
* **Eine Bedingung der Berufsbezeichnung ist keine Erlaubnis:** Das Gesetz nennt nur, wer das Führen der Bezeichnung
  nicht darf. `darfFuehren` gibt deshalb nie `ja`; `darfFuehren_nie_ja` beweist das für alle Eingaben.
* **Vorbestraft ist nicht gleich untauglich:** Die Vertrauenswürdigkeit verlangt beide Teile von § 18 Abs 4 („und“).
  Ist die Verurteilung nicht fest (oder getilgt), steht die Prognose nicht von selbst entgegen (`nichtVertrauenswuerdig`).
* **Fortbildung:** Heimhelferinnen und Alltagsbegleiterinnen 16 Stunden, Fach- und Diplom-Sozialbetreuerinnen 32 Stunden
  je zwei Jahre (§ 14). Die Hälfte für Heimhelferinnen ist ein Beispiel für die Stufen (`fortbildung_halb`).
* **Strafen (§ 19 Abs 2):** Führen der Bezeichnung ohne Berechtigung oder Verwechslungsgefahr bis 5 000 €, Betrieb einer
  Ausbildungseinrichtung ohne Berechtigung bis 10 000 €. Die Strafe der Verwaltungsübertretung unterliegt § 22 VStG
  (`offen` bei Zuständigkeitsfragen; nicht modelliert).

## Rechtsprechung

* LVwG Niederösterreich, 4. 6. 2021, LVwG-AV-160/001-2021, ECLI:AT:LVWGNI:2021:LVwG.AV.160.001.2021 (§§ 17, 18 Abs 1
  und 5): Der Rechtssatz betrifft nur das Gleichheitsrecht bei einer Untersagung (VfSlg 10516/1985, VwGH 2013/09/0057).
  Er sagt nichts über Altersgrenze, Ausbildungsumfang oder den Begriff der Vertrauenswürdigkeit.
* LVwG Niederösterreich, 4. 6. 2021, LVwG-AV-161/001-2021 (§ 10a): nur die Fundstelle im RIS gelesen, der Volltext
  nicht. Eine Auswirkung auf die Modelle ist nicht bekannt.
* Suche (Stand 29. 12. 2026): VwGH, VfGH, OGH ohne Treffer zu ‚SozialbetreuungsberufeG NÖ 2007‘.

## Nicht modelliert

* § 2 (Berufsbezeichnungen und Schwerpunkte, nur als Stufen modelliert), §§ 3 bis 10 (Berufsbilder und Tätigkeitsbereiche).
* § 16 (Anerkennung ausländischer Qualifikationen) und § 15 (gleichwertige Ausbildungen): nur der Rahmen, keine Wertung.
* § 17 Abs 1 Z 4 (Einrichtung mit Qualitätssicherung) und § 17 Abs 4 Z 4 (Tätigkeit nach Anordnung); Eingaben fehlen.
* § 18 Abs 2 (Nachweise nicht älter als drei Monate) und § 18 Abs 3 (Nachweis aus dem Herkunftsstaat): Verfahrensfragen.
* § 18 Abs 1 und Abs 5 (Nachweisverlangen und Untersagung mit Auflagen): Verwaltungsverfahren.
* § 20 (Umsetzung von Richtlinien und EAP-G) und § 21 (Übergangsbestimmungen; Familienhelfer und Altenfachbetreuer).
* Anlagen 2 und 3 (Module der Fach- und Diplomausbildung): Lehrinhalt, Katalog.

-/
-- Modultabelle: § 17 NÖ SBBG 2007 (Mindestalter, Vertrauenswürdigkeit, Berufsbezeichnung), §§ 10a bis 14 (Ausbildung, Fortbildung), § 19 (Strafen), Anlagen 1 und 4 | `anlage1_deckt_theorie`, `darfFuehren_nie_ja`, `altersErfuellt`

namespace AustrianLawLean.NOeSBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Geltungsbeginn der modellierten Fassung (Änderung von § 2, § 10a, § 14, § 17 und Anlage 4 am 22. August 2017). -/
def geltungsbeginn : Datum := { jahr := 2017, monat := 8, tag := 22 }

/-- Die vier Stufen des Gesetzes (§ 2 Z 1 bis 4; die Schwerpunkte nach § 2 Z 2 und 3 sind hier nicht getrennt). -/
inductive Stufe where
  | heimhelfer
  | fach
  | diplom
  | alltagsbegleiter
  deriving DecidableEq, Repr

/-- Mindestalter für das Führen der Berufsbezeichnung (§ 17 Abs 1 Z 1, Abs 2 Z 1, Abs 3 Z 1, Abs 4 Z 1). -/
def mindestalter : Stufe → Nat
  | .heimhelfer => 18
  | .fach => 19
  | .diplom => 20
  | .alltagsbegleiter => 18

/-- Theoretische Ausbildung in Unterrichtseinheiten (§ 10a Abs 1, § 11 Abs 1, § 12 Abs 1, § 13 Abs 1). -/
def theorieUE : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800
  | .alltagsbegleiter => 100

/-- Praktische Ausbildung in Stunden (dieselben Stellen). -/
def praxisStunden : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800
  | .alltagsbegleiter => 40

/-- Fortbildungspflicht in Stunden innerhalb von zwei Jahren (§ 14 Abs 1 und 2). -/
def fortbildungStunden : Stufe → Nat
  | .heimhelfer => 16
  | .fach => 32
  | .diplom => 32
  | .alltagsbegleiter => 16

/-- Anlage 1, theoretische Ausbildung Heimhelferin: die Module in Unterrichtseinheiten, in der Reihenfolge des Gesetzes. -/
def anlage1 : List Nat := [4, 8, 20, 6, 60, 20, 8, 20, 12, 10, 26, 6]

/-- Anlage 4, theoretische Ausbildung Soziale Alltagsbegleiterin: die Module in Unterrichtseinheiten. -/
def anlage4 : List Nat := [4, 4, 4, 50, 20, 14, 4]

/-- Summe einer Liste von Stundenzahlen. -/
def summe (xs : List Nat) : Nat := xs.foldl (· + ·) 0

theorem anlage1_deckt_theorie : summe anlage1 = theorieUE .heimhelfer := by decide

theorem anlage4_deckt_theorie : summe anlage4 = theorieUE .alltagsbegleiter := by decide

/-- Ist das Mindestalter am `stichtag` vollendet? Lesart nach `Grundlagen/Vollendung`: Stimmen die beiden Lesarten
(Vollendung am Geburtstag oder mit Ablauf des Vortags) überein, `ja` oder `nein`, sonst `offen`. -/
def altersErfuellt (s : Stufe) (geburt stichtag : Datum) : Wertung :=
  Vollendung.einig (fun l => match l with
    | .ablaufVortag => Datum.vollendetBisAblauf geburt stichtag (mindestalter s)
    | .geburtstag => Datum.vollendetAmAnfang geburt stichtag (mindestalter s))

/-- Tatsachen aus dem Strafregister (Pflichtfelder, keine Voreinstellung; § 18 Abs 4 Z 1). -/
structure Strafakte where
  /-- Die Verurteilung betrifft eine mit Vorsatz begangene Tat. -/
  vorsaetzlich : Bool
  /-- Die Verurteilung lautet auf mehr als ein Jahr Freiheitsstrafe. -/
  mehrAlsEinJahr : Bool
  /-- Die Verurteilung ist getilgt. -/
  getilgt : Bool

/-- Der Tatbestand des § 18 Abs 4 Z 1 als feststehende Tatsache. -/
def verurteilungTatbestand (a : Strafakte) : Bool :=
  a.vorsaetzlich && a.mehrAlsEinJahr && !a.getilgt

/-- Nicht vertrauenswürdig nach § 18 Abs 4 („und“: Z 1 und Z 2). Fehlt Z 1 fest, ist das Ergebnis `nein`; sonst
entscheidet die Prognose nach Z 2. -/
def nichtVertrauenswuerdig (a : Strafakte) (prognose : Wertung) : Wertung :=
  if verurteilungTatbestand a then prognose else .nein

/-- Darf die Berufsbezeichnung geführt werden (§ 17)? Der Text nennt nur notwendige Bedingungen („darf nur von
Personen geführt werden, die …“). Darum gibt die Funktion `nein` (eine Bedingung fehlt) oder `offen` (keine fehlt;
ob das Führen dann zulässig ist, sagt der Text damit nicht). `ja` kommt nie vor (`darfFuehren_nie_ja`). Vor dem
`geltungsbeginn` steht `offen`. Eingaben: Ausbildungsnachweis (§ 17 Z 3), gesundheitliche Eignung (§ 17 Z 2,
Nachweis nach § 18 Abs 2). -/
def darfFuehren (s : Stufe) (geburt stichtag : Datum) (ausbildung gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if !ausbildung || !gesundheit then .nein
  else if altersErfuellt s geburt stichtag = .nein then .nein
  else if nichtVertrauenswuerdig a prognose = .ja then .nein
  else .offen

theorem darfFuehren_nie_ja (s : Stufe) (geburt stichtag : Datum) (ausbildung gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) :
    darfFuehren s geburt stichtag ausbildung gesundheit a prognose ≠ .ja := by
  unfold darfFuehren
  repeat (first | decide | split)

/-- Fortbildungspflicht am `stichtag` (§ 14): nur ab dem `geltungsbeginn`. -/
def fortbildungPflicht (s : Stufe) (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (fortbildungStunden s) else none

theorem fortbildung_halb : 2 * fortbildungStunden .heimhelfer = fortbildungStunden .fach := by decide

/-- Die Tat nach § 19 Abs 1: Berufsbezeichnung ohne Berechtigung (Z 1, 2) oder Ausbildungseinrichtung ohne
Berechtigung (Z 3). -/
inductive Tat where
  | bezeichnung
  | einrichtung
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 19 Abs 2 Satz 1: 5 000 €; Satz 2: 10 000 €). -/
def hoechstbetragCent : Tat → Nat
  | .bezeichnung => 500000
  | .einrichtung => 1000000

theorem strafe_einrichtung_hoeher : hoechstbetragCent .bezeichnung < hoechstbetragCent .einrichtung := by decide

/-! ## Beispiele (nicht leer) -/

/-- Am Geburtstag ist das Mindestalter der Heimhelferin erreicht (Lesarten einig). -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- Am Vortag des 18. Geburtstags ist es nach der einen Lesart erreicht, nach der anderen nicht: `offen`. -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ = .offen := by decide

/-- Am 27. Februar 2026 (Geburtstag am 1. März): nach beiden Lesarten nicht erreicht. -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 2, 27⟩ = .nein := by decide

/-- Eine Fach-Sozialbetreuerin braucht 19 Jahre: mit 18 am Geburtstag nicht genug. -/
example : altersErfuellt .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .nein := by decide

/-- Eine Fach-Sozialbetreuerin mit 19 am Geburtstag: ja. -/
example : altersErfuellt .fach ⟨2007, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- Eine Verurteilung ist getilgt: § 18 Abs 4 Z 1 fehlt fest, also nicht „nicht vertrauenswürdig“. -/
example : nichtVertrauenswuerdig ⟨true, true, true⟩ .ja = .nein := by decide

/-- Nicht getilgt und Prognose ja: nicht vertrauenswürdig. -/
example : nichtVertrauenswuerdig ⟨true, true, false⟩ .ja = .ja := by decide

/-- Nicht getilgt, Prognose offen: offen. -/
example : nichtVertrauenswuerdig ⟨true, true, false⟩ .offen = .offen := by decide

/-- Eine Strafe von höchstens einem Jahr erfüllt Z 1 nicht. -/
example : nichtVertrauenswuerdig ⟨true, false, false⟩ .ja = .nein := by decide

/-- Alle Bedingungen erfüllt, die Prognose offen: nicht `ja`, sondern `offen`. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Ohne Ausbildungsnachweis: nein. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ false true ⟨false, false, true⟩ .offen = .nein := by decide

/-- Vor dem Geltungsbeginn: offen. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2017, 8, 21⟩ true true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Verurteilung nicht getilgt und Prognose ja: nein. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ⟨true, true, false⟩ .ja = .nein := by decide

/-- Die Fortbildung der Fach-Sozialbetreuerin ab dem Geltungsbeginn: 32 Stunden. -/
example : fortbildungPflicht .fach ⟨2026, 3, 1⟩ = some 32 := by decide

end AustrianLawLean.NOeSBG
