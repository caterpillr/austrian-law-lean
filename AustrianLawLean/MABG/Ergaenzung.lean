import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Anerkennung, Operationstechnische Assistenz, Übergang und Strafen (Medizinische Assistenzberufe-Gesetz)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. Medizinische Assistenzberufe-Gesetz (MABG), Gesetzesnummer `20007997`.
Dokumentnummern: § 16 `NOR40179763`, § 26f `NOR40242703`, § 29h `NOR40264099`, § 36 `NOR40161785`, § 38 `NOR40150045`,
§ 40 `NOR40264089`, § 41 `NOR40264090`.

Zitate (am 30. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 22 Abs 1 VStG (`NOR40147707`):** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
* **§ 16 Abs 2 Z 2:** „dass er/sie drei Jahre den entsprechenden medizinischen Assistenzberuf im Hoheitsgebiet dieses Staates ausgeübt hat.“; **Abs 4:** „Nachweise gemäß Z 3 und 4 dürfen bei ihrer Vorlage nicht älter als drei Monate sein.“; **Abs 5:** „innerhalb eines Monats den Empfang der Unterlagen zu bestätigen“ und „innerhalb von vier Monaten nach vollständiger Vorlage“.
* **§ 26f Abs 1:** „Die Ausbildung in der Operationstechnischen Assistenz dauert drei Jahre und umfasst 4 600 Stunden, von denen 1 600 Stunden auf die theoretische Ausbildung und 3 000 Stunden auf die praktische Ausbildung entfallen.“
* **§ 29h Abs 1:** „innerhalb von jeweils fünf Jahren Fortbildungen im Ausmaß von mindestens 60 Stunden zu besuchen.“
* **§ 36 Abs 1 Z 2:** „in den letzten fünf Jahren vor Inkrafttreten dieses Bundesgesetzes mindestens 36 Monate vollbeschäftigt oder entsprechend länger bei Teilzeitbeschäftigung Tätigkeiten der Gipsassistenz ausgeübt haben,“; **Abs 3:** „sind bis spätestens 31. Dezember 2014, hinsichtlich Personen gemäß Abs. 1a bis spätestens 30. Juni 2015,“.
* **§ 38 Abs 1:** „in den letzten acht Jahren mindestens 36 Monate“, „nach ärztlicher Anordnung in einem Dienstverhältnis gemäß § 52 Abs. 3 MTF-SHD-G“ und „bis 31. Dezember 2014 weiterhin auszuüben.“; **Abs 3:** „in den letzten acht Jahren mindestens 30 Monate“ und „bis 31. Dezember 2016 weiterhin auszuüben.“; **Abs 6:** „bis spätestens 31. Dezember 2016 durchzuführen.“; **Abs 10:** „Das Mindestmaß dieser Fortbildungsverpflichtung beträgt 40 Stunden innerhalb von fünf Jahren.“
* **§ 40 Abs 3:** „Anträge gemäß Abs. 2 sind bis spätestens 30. Juni 2014“; **Abs 4:** „bis zum Ablauf des 31. Dezember 2015 weiterhin ausüben.“
* **§ 41 Abs 1:** „ist mit einer Geldstrafe bis zu 5 000 Euro zu bestrafen“; **Abs 3:** „Auch der Versuch gemäß Abs. 1 und 2 ist strafbar.“
* **§ 16 Abs 11:** „Sofern im Rahmen des Verfahrens festgestellt wird, dass der/die Antragsteller/in gefälschte Berufsqualifikationsnachweise verwendet hat“ und „binnen drei Tagen nach rechtskräftiger gerichtlicher Entscheidung“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz trat mit 1. 1. 2013 in Kraft (§ 42 Abs 1); § 40 gilt schon seit dem 26. 9. 2012 (`NOR40142513`). Die Funktionen mit `stichtag` geben für einen Tag vor dem Beginn der
gelesenen Fassung `offen` oder `none`: § 16 seit 18. 1. 2016, § 26f seit 1. 7. 2022, § 29h seit 1. 1. 2025, § 41 seit 1. 1. 2025.

## Rechtsprechung

Am 30. Dezember 2026 gesucht (`MABG §16`, `§36`, `§38`, `§40` bei VwGH, OGH, VfGH und BVwG; Lvwg nicht). Gelesen:
**VwGH 23. 3. 2017, Ro 2017/11/0002** (`JWT_2017110002_20170323J00`): Für die Berechtigungen nach § 38 richtet sich die
örtliche Zuständigkeit nach § 3 Z 2 AVG; die Zuständigkeit ist nicht modelliert. Die BVwG-Treffer betreffen andere Gesetze;
die beiden VfGH-Beschlüsse (G 76/2021, G 325/2021) wurden nicht gelesen.

## Lesarten

* **Fristenden am Wochenende:** Die Übergangsfristen beenden ein Recht zur Tätigkeit (etwa § 38 Abs 3: 31. 12. 2016, ein
  Samstag); sie werden nicht verschoben.
* **§ 38 Abs 2, 4 und 5:** Ob die ärztliche Anordnung und das Dienstverhältnis auch für die ausgestellte Berechtigung gelten,
  sagt der Text dort nicht; fehlt eines davon, ist das Ergebnis `offen`.

* **§ 38:** Abs 1 verlangt 36 Monate und erlaubt die Tätigkeiten bis 31. 12. 2014, Abs 3 verlangt 30 Monate und erlaubt sie bis
  31. 12. 2016. Wer 36 Monate hat, hat auch 30: Das Modell wendet Abs 3 auch auf sie an.
* **§ 36, § 40:** „entsprechend länger bei Teilzeitbeschäftigung“ wird als Eingabe in Monaten Vollzeit geführt (die Umrechnung ist
  nicht modelliert).
* **§ 16 Abs 5:** „innerhalb eines Monats“ und „innerhalb von vier Monaten“ sind Fristen der Behörde; die Funktion gibt nur den
  rechnerischen letzten Tag, keine Verschiebung.

* **Verwaltungsstrafe und Gericht:** § 41 nennt keinen Vorrang der gerichtlichen Strafbarkeit; er folgt aus § 22 Abs 1 VStG
  (`NOR40147707`), soweit die Verwaltungsvorschrift nicht anderes bestimmt.

## Befunde

* **36 Monate im Fachdienst reichten bis Ende 2016 (`fachdienst36_auch_bis_2016`):** Die kürzere Frist des Abs 1 (Ende 2014) hat
  für diese Personen nach dem Wortlaut keine eigene Wirkung, weil sie zugleich unter Abs 3 fallen.

## Nicht modelliert

* @nicht-modelliert 20007997/p16/abs6: Ausgleichsmaßnahme bei wesentlichen Unterschieden (Vergleich der Ausbildungen).
* @nicht-modelliert 20007997/p26f/abs4: Bewilligung der Ausbildungseinrichtung.
* @nicht-modelliert 20007997/p16/abs7: Begriff Anpassungslehrgang.
* @nicht-modelliert 20007997/p16/abs8: Begriff Eignungsprüfung.
* @nicht-modelliert 20007997/p16/abs9: Verordnungsermächtigung.
* @nicht-modelliert 20007997/p16/abs12: Zusammenarbeit und Amtshilfe der Behörden.
* @nicht-modelliert 20007997/p26f/abs3: Orte der Ausbildung (Schulen, Sonderausbildungen), Bewilligung ist Voraussetzung.
* @nicht-modelliert 20007997/p26f/abs5: Überprüfung und Rücknahme der Bewilligung nach angemessener Frist (Ermessen).
* @nicht-modelliert 20007997/p26f/abs6: Kooperation mit Studiengängen.
* @nicht-modelliert 20007997/p29h/abs2: Bestätigung über die Fortbildung.
* @nicht-modelliert 20007997/p36/abs2: Bestätigung des Landeshauptmanns; ob die Berechtigung nach Abs 1 auch ohne sie besteht, sagt der Text nicht.
* @nicht-modelliert 20007997/p38/abs5: Berechtigung nach Ausbildung und Prüfung: in `fachdienstTaetigW` die Eingabe `bewilligung`.
* @nicht-modelliert 20007997/p38/abs8: Tätigkeitsliste (Katalog).
* @nicht-modelliert 20007997/p38/abs7: Tätigkeitslisten (Abs 7 und 8).
* @nicht-modelliert 20007997/p38/abs9: Meldung der Landeshauptleute.
* @nicht-modelliert 20007997/p40/abs5: Abschluss anhängiger Akkreditierungsverfahren.
* @nicht-modelliert 20007997/p40/abs6: letzte Antragsfrist zur alten individuellen Akkreditierung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16, 26f, 29h, 36, 38, 40, 41 Medizinische Assistenzberufe-Gesetz | `fachdienst36_auch_bis_2016`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MABG.Ergaenzung

/-! ## Anerkennung aus dem EWR (§ 16) -/

/-- @key 20007997/p16/abs2

§ 16 Abs 2: Ein Drittlanddiplom ist gleichgestellt, wenn die Person in einem EWR-Staat oder der Schweiz zum Beruf berechtigt ist und
bescheinigt, dort drei Jahre ausgeübt zu haben. `von` und `bis` sind erster und letzter Tag der bescheinigten Ausübung; endet
sie am Vortag des dritten Jahrestags oder am Jahrestag, sind die drei Jahre je nach Zählweise voll, deshalb `offen` am Vortag
und `ja` ab dem Jahrestag. Vor dem 18. 1. 2016 `offen`. -/
def drittlandGleichgestelltW (stichtag : Datum) (berechtigt bescheinigt : Bool) (von bis : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen
  else if ¬ (berechtigt && bescheinigt) then nein
  else if Datum.le (von.plusJahre 3) bis then ja
  else if Datum.plusTage bis 1 = von.plusJahre 3 then offen
  else nein

example : drittlandGleichgestelltW ⟨2026, 12, 30⟩ true true ⟨2020, 1, 1⟩ ⟨2023, 1, 1⟩ = ja ∧
    drittlandGleichgestelltW ⟨2026, 12, 30⟩ true true ⟨2020, 1, 1⟩ ⟨2022, 12, 31⟩ = offen ∧
    drittlandGleichgestelltW ⟨2026, 12, 30⟩ true true ⟨2020, 1, 1⟩ ⟨2022, 12, 30⟩ = nein ∧
    drittlandGleichgestelltW ⟨2026, 12, 30⟩ false true ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = nein ∧
    drittlandGleichgestelltW ⟨2026, 12, 30⟩ true false ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = nein ∧
    drittlandGleichgestelltW ⟨2016, 1, 17⟩ true true ⟨2010, 1, 1⟩ ⟨2015, 1, 1⟩ = offen := by decide +kernel

/-- @key 20007997/p16/abs4

§ 16 Abs 4 letzter Satz: Nachweise der Gesundheit und Vertrauenswürdigkeit sind bei der Vorlage nicht älter als drei Monate. Vorlage vor dem 18. 1. 2016: `offen`. -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Wertung :=
  if Datum.lt vorlage ⟨2016, 1, 18⟩ then offen else ofBool (Datum.le vorlage (ausgestellt.plusMonate 3))

example : nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = ja ∧ nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = nein ∧
    nachweisAktuell ⟨2015, 12, 1⟩ ⟨2016, 1, 17⟩ = offen := by decide +kernel

/-- @key 20007997/p16/abs5

§ 16 Abs 5: rechnerisch letzter Tag der Empfangsbestätigung (ein Monat ab Empfang) und der Entscheidung (vier Monate ab der
vollständigen Vorlage). Vor dem 18. 1. 2016 `none`. -/
def bestaetigungBis (empfang : Datum) : Option Datum :=
  if Datum.lt empfang ⟨2016, 1, 18⟩ then none else some (empfang.plusMonate 1)

/-- Rechnerisch letzter Tag der Entscheidung. -/
def entscheidungBis (vollstaendig : Datum) : Option Datum :=
  if Datum.lt vollstaendig ⟨2016, 1, 18⟩ then none else some (vollstaendig.plusMonate 4)

example : bestaetigungBis ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ entscheidungBis ⟨2027, 1, 15⟩ = some ⟨2027, 5, 15⟩ ∧
    bestaetigungBis ⟨2016, 1, 17⟩ = none ∧ entscheidungBis ⟨2016, 1, 17⟩ = none := by decide +kernel

/-- @key 20007997/p16/abs1

§ 16 Abs 1: Die Anerkennung ist zu erteilen, sofern die erworbene Qualifikation gleichwertig ist (Wertung); ein Nachweis eines
EWR-Staats oder der Schweiz oder ein gleichgestelltes Drittlanddiplom ist vorausgesetzt. Vor dem 18. 1. 2016 `offen`. -/
def anerkennungW (stichtag : Datum) (nachweisEwrOderGleichgestellt : Bool) (gleichwertig : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen else und (ofBool nachweisEwrOderGleichgestellt) gleichwertig

example : anerkennungW ⟨2026, 12, 30⟩ true ja = ja ∧ anerkennungW ⟨2026, 12, 30⟩ true offen = offen ∧
    anerkennungW ⟨2026, 12, 30⟩ false ja = nein ∧ anerkennungW ⟨2016, 1, 17⟩ true ja = offen := by decide

/-- @key 20007997/p16/abs10

§ 16 Abs 10: Ist eine Ausgleichsmaßnahme vorgeschrieben, entsteht die Berechtigung erst mit der Eintragung ihrer Erfüllung.
Vor dem 18. 1. 2016 `offen`. -/
def berechtigungEntstanden (stichtag : Datum) (anerkannt ausgleichVorgeschrieben eingetragen : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen
  else ofBool (anerkannt && (!ausgleichVorgeschrieben || eingetragen))

example : berechtigungEntstanden ⟨2026, 12, 30⟩ true true false = nein ∧
    berechtigungEntstanden ⟨2026, 12, 30⟩ true true true = ja ∧
    berechtigungEntstanden ⟨2026, 12, 30⟩ true false false = ja ∧
    berechtigungEntstanden ⟨2026, 12, 30⟩ false false true = nein ∧
    berechtigungEntstanden ⟨2016, 1, 17⟩ true false false = offen := by decide

/-- Beginn der gelesenen Fassung des § 16 (`NOR40179763`). -/
def anerkennungFassungAb : Datum := ⟨2016, 1, 18⟩

/-- @key 20007997/p16/abs11

§ 16 Abs 11: Nur wenn gefälschte Berufsqualifikationsnachweise verwendet wurden, sind die anderen EWR-Staaten binnen drei
Tagen nach der rechtskräftigen gerichtlichen Entscheidung zu informieren (rechnerisch letzter Tag, ohne Verschiebung). `none`,
wenn keine Fälschung festgestellt ist oder die Entscheidung vor dem 18. 1. 2016 rechtskräftig wurde. -/
def imiMeldungBis (gefaelschtVerwendet : Bool) (rechtskraft : Datum) : Option Datum :=
  if gefaelschtVerwendet && !Datum.lt rechtskraft anerkennungFassungAb then some (rechtskraft.plusTage 3) else none

example : imiMeldungBis true ⟨2027, 2, 27⟩ = some ⟨2027, 3, 2⟩ ∧ imiMeldungBis false ⟨2027, 2, 27⟩ = none ∧
    imiMeldungBis true ⟨2016, 1, 17⟩ = none := by decide +kernel

/-- @key 20007997/p26f/abs2

§ 26f Abs 2: Auszubildende dürfen in der praktischen Ausbildung nach Anordnung und unter Anleitung und Aufsicht tätig sein;
`ja` heißt, dass Abs 2 nicht entgegensteht. Vor dem 1. 7. 2022 `offen`. -/
def otaAuszubildendeNichtEntgegen (stichtag : Datum) (praktischeAusbildung anordnung anleitungUndAufsicht : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2022, 7, 1⟩ then offen else ofBool (praktischeAusbildung && anordnung && anleitungUndAufsicht)

example : otaAuszubildendeNichtEntgegen ⟨2026, 12, 30⟩ true true true = ja ∧
    otaAuszubildendeNichtEntgegen ⟨2026, 12, 30⟩ true false true = nein ∧
    otaAuszubildendeNichtEntgegen ⟨2026, 12, 30⟩ true true false = nein ∧
    otaAuszubildendeNichtEntgegen ⟨2026, 12, 30⟩ false true true = nein ∧
    otaAuszubildendeNichtEntgegen ⟨2022, 6, 30⟩ true true true = offen := by decide

/-! ## Operationstechnische Assistenz (§ 26f) und Fortbildung (§§ 29h, 38 Abs 10) -/

/-- Beginn der gelesenen Fassung des § 26f (`NOR40242703`). -/
def otaFassungAb : Datum := ⟨2022, 7, 1⟩

/-- @key 20007997/p26f/abs1

§ 26f Abs 1: drei Jahre, 1 600 Stunden Theorie und 3 000 Stunden Praxis. Die Stunden werden als Mindestumfang gelesen. -/
def otaUmfangGenug (stichtag : Datum) (theorie praxis : Nat) : Wertung :=
  if Datum.lt stichtag otaFassungAb then offen
  else ofBool (decide (1600 ≤ theorie) && decide (3000 ≤ praxis))

example : otaUmfangGenug ⟨2026, 12, 30⟩ 1600 3000 = ja ∧ otaUmfangGenug ⟨2026, 12, 30⟩ 1599 3001 = nein ∧
    otaUmfangGenug ⟨2026, 12, 30⟩ 1600 2999 = nein ∧ otaUmfangGenug ⟨2022, 6, 30⟩ 1600 3000 = offen := by decide

/-- Wer den Umfang erreicht, hat mindestens die 4 600 Stunden. -/
theorem ota_4600 (d : Datum) (t p : Nat) (h : otaUmfangGenug d t p = ja) : 4600 ≤ t + p := by
  unfold otaUmfangGenug at h
  split at h
  · cases h
  · cases ht : decide (1600 ≤ t) <;> cases hp : decide (3000 ≤ p) <;> simp [ofBool, ht, hp] at h
    simp at ht hp; omega

example : 4600 ≤ 1600 + 3000 := ota_4600 ⟨2026, 12, 30⟩ 1600 3000 (by decide)

/-- Beginn der gelesenen Fassung des § 29h (`NOR40264099`). -/
def fortbildungFassungAb : Datum := ⟨2025, 1, 1⟩

/-- @key 20007997/p29h/abs1

§ 29h Abs 1: Trainingstherapeuten: mindestens 60 Stunden je fünf Jahre; beurteilt wird ein gegebener Zeitraum, der am
`ende` endet. -/
def trainingstherapieFortbildungW (ende : Datum) (stunden : Nat) : Wertung :=
  if Datum.lt ende fortbildungFassungAb then offen else ofBool (decide (60 ≤ stunden))

example : trainingstherapieFortbildungW ⟨2029, 12, 31⟩ 60 = ja ∧ trainingstherapieFortbildungW ⟨2029, 12, 31⟩ 59 = nein ∧
    trainingstherapieFortbildungW ⟨2024, 12, 31⟩ 60 = offen := by decide

/-- @key 20007997/p38/abs10

§ 38 Abs 10: Fachdienst mit Tätigkeiten nach Abs 7 oder 8: mindestens 40 Stunden je fünf Jahre. -/
def fachdienstFortbildungErfuellt (stunden : Nat) : Bool := decide (40 ≤ stunden)

example : fachdienstFortbildungErfuellt 39 = false ∧ fachdienstFortbildungErfuellt 40 = true := by decide

/-! ## Gipsassistenz aus früherer Tätigkeit (§ 36) -/

/-- Die Voraussetzungen des § 36 Abs 1 und 1a. -/
structure Gips where
  /-- Abs 1 Z 1: Operationsgehilfe nach MTF-SHD-G oder Pflegeberuf nach dem GuKG beim Inkrafttreten. -/
  operationsgehilfeOderPflege : Bool
  /-- Abs 1a: Operationsassistenz nach § 35b. -/
  nach35b : Bool
  /-- Abs 1 Z 2: Monate Vollzeit (Teilzeit entsprechend umgerechnet) in den letzten fünf Jahren vor dem 1. 1. 2013. -/
  monateGips : Nat

/-- Abs 1 Z 2 mit Z 1 oder Abs 1a. -/
def gipsVoraussetzungen (p : Gips) : Bool := (p.operationsgehilfeOderPflege || p.nach35b) && decide (36 ≤ p.monateGips)

/-- Letzter Tag der Antragstellung (§ 36 Abs 3): Personen nach Abs 1a bis 30. 6. 2015, sonst bis 31. 12. 2014. -/
def gipsAntragsEnde (p : Gips) : Datum := if p.nach35b then ⟨2015, 6, 30⟩ else ⟨2014, 12, 31⟩

/-- @key 20007997/p36/abs1
@key 20007997/p36/abs1a
@key 20007997/p36/abs3

Konnte am `stichtag` noch eine Bestätigung beantragt werden? Vor dem 1. 1. 2013 `offen`. -/
def gipsAntragW (stichtag : Datum) (p : Gips) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then offen
  else ofBool (gipsVoraussetzungen p && Datum.le stichtag (gipsAntragsEnde p))

def musterGips : Gips := { operationsgehilfeOderPflege := true, nach35b := false, monateGips := 36 }

example : gipsAntragW ⟨2014, 12, 31⟩ musterGips = ja ∧ gipsAntragW ⟨2015, 1, 1⟩ musterGips = nein ∧
    gipsAntragW ⟨2014, 12, 31⟩ { musterGips with monateGips := 35 } = nein ∧
    gipsAntragW ⟨2012, 12, 31⟩ musterGips = offen ∧
    gipsAntragW ⟨2015, 6, 30⟩ { musterGips with operationsgehilfeOderPflege := false, nach35b := true } = ja ∧
    gipsAntragW ⟨2015, 7, 1⟩ { musterGips with nach35b := true } = nein := by decide +kernel

/-! ## Fachdienst: Tätigkeiten des Labors und der Radiologie (§ 38) -/

/-- Die Voraussetzungen des § 38 Abs 1 bis 4. -/
structure Fachdienst where
  /-- Berufsberechtigung im medizinisch-technischen Fachdienst beim Inkrafttreten. -/
  berechtigt2013 : Bool
  /-- Monate in den letzten acht Jahren mit diesen Tätigkeiten oder ohne Aufsicht. -/
  monate : Nat
  /-- Abs 2 oder 4: ausgestellte Berechtigung des Landeshauptmanns für die Zeit danach. -/
  bewilligung : Bool
  /-- Abs 1 bis 4: Tätigkeit nach ärztlicher Anordnung. -/
  aerztlicheAnordnung : Bool
  /-- Abs 1 bis 4: in einem Dienstverhältnis nach § 52 Abs 3 MTF-SHD-G. -/
  dienstverhaeltnis : Bool

/-- @key 20007997/p38/abs1

§ 38 Abs 1: mindestens 36 Monate, weitere Ausübung bis 31. 12. 2014. -/
def nachAbs1 (p : Fachdienst) : Option Datum :=
  if p.berechtigt2013 ∧ 36 ≤ p.monate then some ⟨2014, 12, 31⟩ else none

/-- @key 20007997/p38/abs3

§ 38 Abs 3: mindestens 30 Monate, weitere Ausübung bis 31. 12. 2016. -/
def nachAbs3 (p : Fachdienst) : Option Datum :=
  if p.berechtigt2013 ∧ 30 ≤ p.monate then some ⟨2016, 12, 31⟩ else none

/-- Letzter Tag der weiteren Ausübung ohne Bewilligung: das spätere der Daten aus Abs 1 und Abs 3. -/
def weiterBis (p : Fachdienst) : Option Datum :=
  match nachAbs1 p, nachAbs3 p with
  | some a, some b => some (if Datum.le a b then b else a)
  | some a, none => some a
  | none, b => b

/-- @key 20007997/p38/abs2
@key 20007997/p38/abs4

Steht § 38 der Tätigkeit am `stichtag` nicht entgegen? Ohne ärztliche Anordnung oder außerhalb eines solchen
Dienstverhältnisses `nein`, mit Bewilligung (Abs 2, 4 oder 5) `offen`. Mit Bewilligung auch nach den Übergangsfristen; das
Modell prüft nur, dass sie ausgestellt wurde, nicht ihre Voraussetzungen. -/
def fachdienstTaetigW (stichtag : Datum) (p : Fachdienst) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then offen
  else if !(p.aerztlicheAnordnung && p.dienstverhaeltnis) then (if p.bewilligung then offen else nein)
  else if p.bewilligung then ja
  else match weiterBis p with
    | some e => ofBool (Datum.le stichtag e)
    | none => nein

/-- @key 20007997/p38/abs4/z2
@key 20007997/p38/abs6

§ 38 Abs 6: Die kommissionellen Prüfungen nach Abs 4 und 5 fanden bis 31. 12. 2016 statt. -/
def pruefungNochW (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then offen else ofBool (Datum.le stichtag ⟨2016, 12, 31⟩)

def musterFachdienst : Fachdienst :=
  { berechtigt2013 := true, monate := 36, bewilligung := false, aerztlicheAnordnung := true, dienstverhaeltnis := true }

example : fachdienstTaetigW ⟨2015, 1, 1⟩ musterFachdienst = ja ∧ fachdienstTaetigW ⟨2016, 12, 31⟩ musterFachdienst = ja ∧
    fachdienstTaetigW ⟨2017, 1, 1⟩ musterFachdienst = nein ∧
    fachdienstTaetigW ⟨2016, 12, 31⟩ { musterFachdienst with monate := 30 } = ja ∧
    fachdienstTaetigW ⟨2014, 6, 1⟩ { musterFachdienst with monate := 29 } = nein ∧
    fachdienstTaetigW ⟨2026, 12, 30⟩ { musterFachdienst with bewilligung := true } = ja ∧
    fachdienstTaetigW ⟨2012, 12, 31⟩ musterFachdienst = offen ∧
    fachdienstTaetigW ⟨2015, 1, 1⟩ { musterFachdienst with aerztlicheAnordnung := false } = nein ∧
    fachdienstTaetigW ⟨2015, 1, 1⟩ { musterFachdienst with dienstverhaeltnis := false } = nein ∧
    fachdienstTaetigW ⟨2026, 12, 30⟩ { musterFachdienst with bewilligung := true, dienstverhaeltnis := false } = offen ∧
    fachdienstTaetigW ⟨2015, 1, 1⟩ { musterFachdienst with berechtigt2013 := false } = nein := by decide +kernel

example : pruefungNochW ⟨2016, 12, 31⟩ = ja ∧ pruefungNochW ⟨2017, 1, 1⟩ = nein := by decide

/-- Wer nach Abs 1 weiterarbeiten darf (36 Monate), darf es wegen Abs 3 nicht nur bis Ende 2014, sondern bis Ende 2016. -/
theorem fachdienst36_auch_bis_2016 (p : Fachdienst) (h : nachAbs1 p ≠ none) : weiterBis p = some ⟨2016, 12, 31⟩ := by
  unfold nachAbs1 at h
  split at h
  next hc =>
    have h30 : 30 ≤ p.monate := by omega
    have e1 : nachAbs1 p = some ⟨2014, 12, 31⟩ := by simp [nachAbs1, hc]
    have e3 : nachAbs3 p = some ⟨2016, 12, 31⟩ := by simp [nachAbs3, hc.1, h30]
    simp only [weiterBis, e1, e3]
    rfl
  next => exact absurd rfl h

example : weiterBis musterFachdienst = some ⟨2016, 12, 31⟩ := fachdienst36_auch_bis_2016 _ (by decide)

/-! ## Trainingstherapie aus früherer Tätigkeit (§ 40) -/

/-- § 40 Abs 1: Studium der Sportwissenschaften und 36 Monate Vollzeit (oder entsprechend länger) als Hilfsperson in den letzten
fünf Jahren vor dem Inkrafttreten. -/
structure Sport where
  studium : Bool
  monate : Nat
  /-- Abs 4: übte beim Inkrafttreten Tätigkeiten in der Trainingstherapie aus. -/
  taetigBeimInkrafttreten : Bool

/-- @key 20007997/p40/abs1

Voraussetzungen des § 40 Abs 1. -/
def sportVoraussetzungen (p : Sport) : Bool := p.studium && decide (36 ≤ p.monate)

/-- @key 20007997/p40/abs2
@key 20007997/p40/abs3

Antrag auf Eintragung in die Liste: bis 30. 6. 2014. Vor dem 26. 9. 2012 `offen`. -/
def sportAntragW (stichtag : Datum) (p : Sport) : Wertung :=
  if Datum.lt stichtag ⟨2012, 9, 26⟩ then offen
  else ofBool (sportVoraussetzungen p && Datum.le stichtag ⟨2014, 6, 30⟩)

/-- @key 20007997/p40/abs4

Übergang für die übrigen: bis Ende 2015; wer Abs 1 erfüllt, braucht ihn nicht. -/
def sportUebergangW (stichtag : Datum) (p : Sport) : Wertung :=
  if Datum.lt stichtag ⟨2012, 9, 26⟩ then offen
  else ofBool (p.studium && p.taetigBeimInkrafttreten && !sportVoraussetzungen p && Datum.le stichtag ⟨2015, 12, 31⟩)

def musterSport : Sport := { studium := true, monate := 36, taetigBeimInkrafttreten := true }

example : sportAntragW ⟨2014, 6, 30⟩ musterSport = ja ∧ sportAntragW ⟨2014, 7, 1⟩ musterSport = nein ∧
    sportAntragW ⟨2014, 6, 30⟩ { musterSport with monate := 35 } = nein ∧
    sportUebergangW ⟨2015, 12, 31⟩ { musterSport with monate := 35 } = ja ∧
    sportUebergangW ⟨2016, 1, 1⟩ { musterSport with monate := 35 } = nein ∧
    sportUebergangW ⟨2015, 12, 31⟩ musterSport = nein ∧
    sportUebergangW ⟨2012, 9, 25⟩ musterSport = offen := by decide +kernel

/-! ## Strafen (§ 41) -/

/-- Die Taten des § 41 Abs 1 und 2. -/
inductive Tat where
  /-- Abs 1 Z 1: Tätigkeit ohne Berechtigung. -/
  | ohneBerechtigung
  /-- Abs 1 Z 2: Heranziehen Unberechtigter. -/
  | heranziehen
  /-- Abs 2 Z 1: unbefugte Berufsbezeichnung. -/
  | berufsbezeichnung
  /-- Abs 2 Z 2 und 3: Verstoß gegen genannte Gebote oder Verordnungen. -/
  | pflichtverletzung
  deriving DecidableEq, Repr

/-- Beginn der gelesenen Fassung des § 41 (`NOR40264090`). -/
def strafFassungAb : Datum := ⟨2025, 1, 1⟩

/-- @key 20007997/p41/abs1
@key 20007997/p41/abs2
@key 20007997/p41/abs3

Höchste Geldstrafe in Cent am `tattag`: 5 000 Euro, auch für den Versuch (`versuch` ändert den Rahmen nicht). `none` vor dem
1. 1. 2025 und wenn die Tat gerichtlich strafbar sein könnte (`gerichtlichStrafbar` nicht `nein`): § 41 sagt dazu nichts, aber
nach § 22 Abs 1 VStG (`NOR40147707`) ist sie dann keine Verwaltungsübertretung oder es steht offen. -/
def hoechststrafe (tattag : Datum) (gerichtlichStrafbar : Wertung) (_t : Tat) (_versuch : Bool) : Option Int :=
  if Datum.lt tattag strafFassungAb then none
  else if gerichtlichStrafbar = nein then some 500000 else none

example : hoechststrafe ⟨2026, 12, 30⟩ nein .ohneBerechtigung false = some 500000 ∧
    hoechststrafe ⟨2026, 12, 30⟩ nein .heranziehen true = some 500000 ∧
    hoechststrafe ⟨2026, 12, 30⟩ offen .ohneBerechtigung false = none ∧
    hoechststrafe ⟨2026, 12, 30⟩ ja .ohneBerechtigung false = none ∧
    hoechststrafe ⟨2024, 12, 31⟩ nein .berufsbezeichnung false = none ∧
    hoechststrafe ⟨2025, 1, 1⟩ nein .pflichtverletzung false = some 500000 := by decide

/-- Der Versuch hat denselben Strafrahmen wie die vollendete Tat. -/
theorem versuch_gleicher_rahmen_mab (d : Datum) (g : Wertung) (t : Tat) :
    hoechststrafe d g t true = hoechststrafe d g t false := rfl

example : hoechststrafe ⟨2026, 12, 30⟩ nein .heranziehen true = hoechststrafe ⟨2026, 12, 30⟩ nein .heranziehen false :=
  versuch_gleicher_rahmen_mab _ _ _

/-- Alle Taten des § 41 haben denselben Höchstbetrag. -/
theorem alle_taten_gleicher_rahmen_mab (d : Datum) (g : Wertung) (t u : Tat) (v : Bool) :
    hoechststrafe d g t v = hoechststrafe d g u v := rfl

example : hoechststrafe ⟨2026, 12, 30⟩ nein .heranziehen false = hoechststrafe ⟨2026, 12, 30⟩ nein .pflichtverletzung false :=
  alle_taten_gleicher_rahmen_mab _ _ _ _ _

end AustrianLawLean.MABG.Ergaenzung
