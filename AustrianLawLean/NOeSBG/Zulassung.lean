import AustrianLawLean.Grundlagen.Lebensalter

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

Die Funktionen mit Datum (`altersErfuellt`, `darfFuehren`, `fortbildungPflicht`) rechnen nur für Stichtage ab dem 22. August 2017; davor steht `offen` bzw. `none`, weil die Fassungen von § 2, § 10a, § 14, § 17 und Anlage 4 vorher andere waren (frühere Fassungen nicht gelesen). Die Tabellen (Stunden, Beträge) haben kein Datum: sie sind Werte der Fassung seit 2017 (§§ 10a, 14) bzw. seit 1. Jänner 2015 (§§ 11 bis 13, 19, Anlage 1).

## Ausbildung und Fortbildung (Zahlen)

Die Stunden stehen in §§ 10a, 11, 12, 13 (theoretisch in Unterrichtseinheiten, praktisch in Stunden) und § 14. Anlage 1
(Heimhelferin) und Anlage 4 (Alltagsbegleiterin) sind im Gesetz als Liste mit Stundenzahlen angegeben; diese Summen
werden mit dem Gesetzestext gleichgesetzt. Anlage 2 und 3 stehen im RIS-Text in einem Layout, aus dem die Zuordnung je
Schwerpunkt nicht sicher hervorgeht; hier bleibt es bei den Gesamtzahlen aus §§ 12 und 13.

## Befunde

* **Mindestalter nach Stufe (§ 17):** Heimhelferin und Alltagsbegleiterin 18, Fach-Sozialbetreuerin 19, Diplom-Sozialbetreuerin
  20 Jahre. Das Modell rechnet das Lebensjahr am Geburtstag als vollendet, am Vortag noch nicht (Konvention, VwGH 95/08/0240; VwGH 84/03/0354 nennt für die Strafmündigkeit erst den Tag danach).
* **Eine Bedingung der Berufsbezeichnung ist keine Erlaubnis:** Das Gesetz sagt „darf nur von Personen geführt werden, die …“: das nennt notwendige Bedingungen. `darfFuehren` gibt deshalb nie `ja` (`darfFuehren_nie_ja`). Steht fest, dass Alter, Eignung,
  Vertrauenswürdigkeit oder Ausbildung fehlt, gibt es `nein`; für eine Altausbildung nach § 21 Abs 1 bis 3, der diese Bedingungen
  nicht wiederholt, bleibt es außer beim Alter `offen`.
* **Vorbestraft ist nicht gleich untauglich:** Die Vertrauenswürdigkeit verlangt beide Teile von § 18 Abs 4 („und“).
  Ohne eine Verurteilung nach Z 1 (oder nach ihrer Tilgung) ist niemand „nicht vertrauenswürdig“ im Sinn dieses Absatzes (`nichtVertrauenswuerdig`).
* **Fortbildung:** Heimhelferinnen und Alltagsbegleiterinnen 16 Stunden, Fach- und Diplom-Sozialbetreuerinnen 32 Stunden
  mindestens, je zwei Jahre (§ 14). Das Doppelte der Heimhelferinnen-Stunden ergibt die Fach-Stunden (`fortbildung_halb`).
* **Strafen (§ 19 Abs 2):** Führen der Bezeichnung trotz Untersagung (Z 1) und eine verwechslungsfähige Bezeichnung ohne Berechtigung (Z 2) bis 5 000 €; Betrieb einer Ausbildungseinrichtung oder Ausstellen von Zeugnissen ohne Berechtigung (Z 3) bis 10 000 €. Das Ermessen innerhalb des Rahmens und die Verfahrensregeln des VStG sind nicht modelliert.

## Rechtsprechung

* LVwG Niederösterreich, 4. 6. 2021, LVwG-AV-160/001-2021, ECLI:AT:LVWGNI:2021:LVwG.AV.160.001.2021 (§§ 17, 18 Abs 1
  und 5): Der Rechtssatz betrifft nur das Gleichheitsrecht bei einer Untersagung (VfSlg 10516/1985, VwGH 2013/09/0057).
  Das Erkenntnis selbst sagt mehr: Ein Kurs an einer Einrichtung ohne Bewilligung für den Ausbildungsstandort, dessen
  Prüfungskommission ohne die nötige Zustimmung der Landesregierung ernannt wurde, ist keine Ausbildung nach § 11; die Untersagung
  der Bezeichnung war zulässig. Die Eingabe `ausbildung` setzt daher eine Ausbildung an einer bewilligten Einrichtung mit
  ordnungsgemäßer Abschlussprüfung voraus.
* LVwG Niederösterreich, 4. 6. 2021, LVwG-AV-161/001-2021 (§ 10a): nur die Fundstelle im RIS gelesen, der Volltext
  nicht. Eine Auswirkung auf die Modelle ist nicht bekannt.
* Suche (Stand 29. 12. 2026): VwGH, VfGH, OGH ohne Treffer zu ‚SozialbetreuungsberufeG NÖ 2007‘.

## Nicht modelliert

* § 2 (Berufsbezeichnungen und Schwerpunkte, nur als Stufen modelliert), §§ 3 bis 10 (Berufsbilder und Tätigkeitsbereiche).
* § 11 Abs 1 (Ausbildungsort), §§ 12 und 13 (Mindestjahre der Ausbildung), § 19 Abs 1 (Vorrang gerichtlicher Strafbarkeit),
  § 19 Abs 2 (Ersatzfreiheitsstrafe von zwei bzw. vier Wochen), § 19 Abs 3 (Versuch ist strafbar).
* § 21 (Übergangsrechte, zum Beispiel Familienhelferin und Altenfachbetreuer): ob ein Recht aus § 21 Abs 1 bis 3 besteht, wird nicht
  gerechnet; wer eine solche Altausbildung hat (Eingabe `altausbildung`), bekommt `offen`.
* § 16 (Anerkennung ausländischer Qualifikationen) und § 15 (gleichwertige Ausbildungen): nur der Rahmen, keine Wertung.
* § 17 Abs 1 Z 4 (Einrichtung mit Qualitätssicherung) und § 17 Abs 4 Z 4 (Tätigkeit nach Anordnung); Eingaben fehlen.
* § 18 Abs 2 (Nachweise nicht älter als drei Monate) und § 18 Abs 3 (Nachweis aus dem Herkunftsstaat): Verfahrensfragen.
* § 18 Abs 1 und Abs 5 (Nachweisverlangen und Untersagung mit Auflagen): Verwaltungsverfahren.
* § 20 (Umsetzung von Richtlinien und EAP-G) und § 21 (Übergangsbestimmungen; Familienhelfer und Altenfachbetreuer).
* Anlagen 2 und 3 (Module der Fach- und Diplomausbildung): Lehrinhalt, Katalog.

-/
-- Modultabelle: § 17 NÖ SBBG 2007 (Mindestalter, Vertrauenswürdigkeit, Berufsbezeichnung), §§ 10a bis 14 (Ausbildung, Fortbildung), § 19 (Strafen), Anlagen 1 und 4 | `anlage1_deckt_theorie`, `darfFuehren_nie_ja`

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

/-- Ist das Mindestalter am `stichtag` vollendet? Am Geburtstag `ja`, am Tag davor `nein` (Konvention `vollendetAmAnfang`, VwGH 95/08/0240; VwGH 84/03/0354 setzt für die Strafmündigkeit erst den Tag nach dem Geburtstag an, diese Lesart ist hier nicht geführt; am Vortag stimmen beide überein). Vor dem `geltungsbeginn` `offen`. -/
def altersErfuellt (s : Stufe) (geburt stichtag : Datum) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if Datum.vollendetAmAnfang geburt stichtag (mindestalter s) then .ja
  else .nein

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

/-- Darf die Berufsbezeichnung geführt werden (§ 17)? Der Text nennt nur notwendige Bedingungen („darf nur von Personen geführt
werden, die …“), daher nie `ja`. `ausbildung` ist die Ausbildung nach § 11 (auch gleichwertig nach § 15 oder § 21 Abs 5) oder die
Anerkennung nach § 16; `altausbildung` ist eine Ausbildung, für die § 21 Abs 1 bis 3 ein eigenes Recht gibt. Fehlt das Alter fest,
oder ohne Altausbildung die Eignung, die Vertrauenswürdigkeit oder die Ausbildung: `nein`. Sonst, und vor dem `geltungsbeginn`,
`offen` (§ 17 Z 4 und bei Abs 4 auch die Anordnung sind nicht modelliert). -/
def darfFuehren (s : Stufe) (geburt stichtag : Datum) (ausbildung altausbildung gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if altersErfuellt s geburt stichtag = .nein then .nein
  else if altausbildung then .offen
  else if !gesundheit || !ausbildung then .nein
  else if nichtVertrauenswuerdig a prognose = .ja then .nein
  else .offen

theorem darfFuehren_nie_ja (s : Stufe) (geburt stichtag : Datum) (ausbildung altausbildung gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) :
    darfFuehren s geburt stichtag ausbildung altausbildung gesundheit a prognose ≠ .ja := by
  unfold darfFuehren
  repeat (first | decide | split)

/-- Fortbildungspflicht am `stichtag` (§ 14): nur ab dem `geltungsbeginn`. -/
def fortbildungPflicht (s : Stufe) (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (fortbildungStunden s) else none

/-- Ausgewiesen (Vergleich der Tabellenwerte). -/
theorem fortbildung_halb : 2 * fortbildungStunden .heimhelfer = fortbildungStunden .fach := by decide

/-- Die Tat nach § 19 Abs 1: Führen trotz Untersagung (Z 1), verwechslungsfähige Bezeichnung (Z 2) oder Ausbildungseinrichtung ohne Berechtigung (Z 3). `bezeichnung` steht für Z 1 und 2, `einrichtung` für Z 3. -/
inductive Tat where
  | bezeichnung
  | einrichtung
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 19 Abs 2 Satz 1: 5 000 €; Satz 2: 10 000 €). -/
def hoechstbetragCent : Tat → Nat
  | .bezeichnung => 500000
  | .einrichtung => 1000000

/-- Ausgewiesen (Vergleich der Tabellenwerte). -/
theorem strafe_einrichtung_hoeher : hoechstbetragCent .bezeichnung < hoechstbetragCent .einrichtung := by decide

/-! ## Beispiele (nicht leer) -/

/-- Am Geburtstag ist das Mindestalter der Heimhelferin erreicht. -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- Am Vortag des 18. Geburtstags noch nicht erreicht: `nein`. -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein := by decide

/-- Am 27. Februar 2026 (Geburtstag am 1. März): nicht erreicht. -/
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

/-- Alle modellierten Bedingungen erfüllt: nicht `ja`, sondern `offen`. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Ohne Ausbildung und ohne Altausbildung: `nein`; mit Altausbildung nach § 21: `offen`. -/
example : darfFuehren .heimhelfer ⟨2000, 3, 1⟩ ⟨2026, 3, 1⟩ false false true ⟨false, false, true⟩ .offen = .nein := by decide
example : darfFuehren .heimhelfer ⟨1970, 3, 1⟩ ⟨2026, 3, 1⟩ false true true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Ohne gesundheitliche Eignung: `nein`. -/
example : darfFuehren .heimhelfer ⟨2000, 3, 1⟩ ⟨2026, 3, 1⟩ true false false ⟨false, false, true⟩ .offen = .nein := by decide

/-- Unter dem Mindestalter: `nein`, auch ohne Ausbildung. -/
example : darfFuehren .heimhelfer ⟨2011, 3, 1⟩ ⟨2026, 3, 1⟩ false false true ⟨false, false, true⟩ .offen = .nein := by decide

/-- Vor dem Geltungsbeginn: offen. -/
example : darfFuehren .heimhelfer ⟨1990, 3, 1⟩ ⟨2017, 8, 21⟩ true false true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Verurteilung nicht getilgt und Prognose ja: nein. -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨true, true, false⟩ .ja = .nein := by decide

/-- Die Fortbildung der Fach-Sozialbetreuerin ab dem Geltungsbeginn: 32 Stunden. -/
example : fortbildungPflicht .fach ⟨2026, 3, 1⟩ = some 32 := by decide

end AustrianLawLean.NOeSBG
