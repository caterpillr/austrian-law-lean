import AustrianLawLean.GebAG.Sachverstaendige
import AustrianLawLean.GebAG.SachverstaendigeAntrag

/-!
# Gebühren der Dolmetscher und Übersetzer (§§ 53 und 54 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 29. Dezember 2026. § 53 (`NOR40238970`), § 54
(`NOR40238971`, seit 1. 7. 2022), § 69a (`NOR40238972`). Verordnung BGBl. II Nr. 430/2023, § 1 Abs 2 (`NOR40259332`).

Zitate:
* **§ 53 Abs 1 Z 1 GebAG:** „soweit nicht anderes nachgewiesen wird (§ 34 Abs. 1), sind anstelle der in § 34 Abs. 3 Z 1 bis 3 für die dortigen
  Zwecke vorgesehenen Gebührenrahmen die Einkünfte, die Dolmetscherinnen und Dolmetscher im außergerichtlichen Erwerbsleben für ihre Tätigkeit
  üblicherweise beziehen, nach richterlichem Ermessen a) bei schriftlicher Übersetzung innerhalb eines Gebührenrahmens von 1,50 Euro bis 2,10
  Euro je Zeile, wobei als Zeile 55 Anschläge (einschließlich Leerzeichen) der Übersetzung gelten, und b) bei der Zuziehung zu einer Vernehmung
  oder gerichtlichen Verhandlung für jede, wenn auch nur begonnene Stunde innerhalb eines Gebührenrahmens von 50 Euro bis 150 Euro“.
* **§ 53 Abs 1 Z 3 GebAG:** „§ 31 Abs. 1a ist mit der Maßgabe anzuwenden, dass sich die danach vorgesehenen Gebührenbeträge im Fall der
  Übermittlung einer vom Dolmetscher auftragsgemäß angefertigten beglaubigten Übersetzung im Weg des elektronischen Rechtsverkehrs um jeweils
  3 Euro (Anm. 1) erhöhen.“ (Anm. 1: ab 1. 1. 2024: 3,30 Euro)
* **§ 54 Abs 1 Z 1 GebAG:** „a) bei schriftlicher Übersetzung 1,50 Euro je Zeile, wobei als Zeile 55 Anschläge (einschließlich Leerzeichen) der
  Übersetzung gelten; für eine oder mehrere Übersetzungen aufgrund desselben Auftrags besteht dabei Anspruch auf eine Gebühr im Gesamtbetrag von
  zumindest 20 Euro; b) für eine gesetzmäßige Beurkundung der genauen Übereinstimmung einer schriftlichen Übersetzung mit der Urschrift 4 Euro;“
* **§ 54 Abs 1 Z 2 GebAG:** „für die Zuziehung zu einer Vernehmung oder gerichtlichen Verhandlung a) für die erste, wenn auch nur begonnene halbe
  Stunde 40 Euro, b) für die zweite, wenn auch nur begonnene halbe Stunde 30 Euro, c) für jede weitere, wenn auch nur begonnene halbe Stunde 25
  Euro; übersetzt eine Dolmetscherin oder ein Dolmetscher während einer Vernehmung oder gerichtlichen Verhandlung ein Schriftstück, das im Rahmen
  derselben Vernehmung oder gerichtlichen Verhandlung angefertigt wurde (Rückübersetzung), so gebührt ihr oder ihm dafür ein zusätzlicher Betrag
  von 12 Euro.“
* **§ 54 Abs 2 GebAG:** „Wird eine allgemein beeidete und gerichtlich zertifizierte Dolmetscherin oder ein allgemein beeideter und gerichtlich
  zertifizierter Dolmetscher in einem gerichtlichen Verfahren oder einem Ermittlungsverfahren der Staatsanwaltschaft (§ 103 Abs. 2 StPO) zu einer
  Vernehmung oder gerichtlichen Verhandlung zugezogen, so gebührt ihr oder ihm ab der zweiten, wenn auch nur begonnenen halben Stunde ein Zuschlag
  von 25 vH zu den in Abs. 1 Z 2 lit. b und c angeführten Gebühren; davon ausgenommen ist die zusätzliche Gebühr für Rückübersetzung nach Abs. 1
  Z 2 letzter Halbsatz.“
* **§ 54 Abs 3 GebAG:** „Hat eine Tätigkeit nach Abs. 1 oder 2 über Anordnung in der Zeit von 20 Uhr bis 6 Uhr oder an einem Samstag, Sonntag oder
  gesetzlichen Feiertag zu erfolgen, so erhöhen sich die in Abs. 1 und Abs. 2 angeführten Gebühren um 30 vH, dies ausgenommen die zusätzliche Gebühr
  für Rückübersetzung nach Abs. 1 Z 2 letzter Halbsatz.“
* **§ 54 Abs 4 GebAG:** „Wird eine Dolmetscherin oder ein Dolmetscher außerhalb einer Vernehmung oder gerichtlichen Verhandlung mit der Überprüfung
  von Schriftstücken, von Aufzeichnungen der Überwachung von Nachrichten oder von vergleichbaren Unterlagen beauftragt, ohne dass insoweit eine
  schriftliche Übersetzung anzufertigen ist, so beträgt die Gebühr 25 Euro für jede, wenn auch nur begonnene halbe Stunde.“
* **§ 1 Abs 2 Satz 2 der Verordnung BGBl. II Nr. 430/2023:** „Von der Festsetzung eines Zuschlags ausgenommen sind die in § 54 GebAG angeführten
  Gebührenbeträge und die in § 53 Abs. 1 Z 1 GebAG angeführten Gebührenrahmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen: § 69a Abs 4 (§§ 53 Abs 1 und 54 in der Fassung BGBl. I Nr. 202/2021: Tätigkeiten nach dem 30. Juni 2022), § 2 der Verordnung BGBl. II
Nr. 430/2023. Frühere Fassungen des § 54 (ab 1. 7. 2014 und davor) sind nicht modelliert: davor `none`.

## Anwendungsbereich des § 54

Die festen Gebühren des § 54 gelten, wenn nach Tarif zu bestimmen ist (Eingabe `nachTarif`, etwa in Strafsachen). Sonst, etwa im Zivilprozess
ohne Verfahrenshilfe bei Verzicht auf Amtsgelder, gilt der Rahmen des § 53 Abs 1 Z 1.

Die Rahmenprüfungen (`zeilensatzImRahmen`, `stundensatzImRahmen`) nehmen dafür `nachTarif` (dann `none`) und `abschlag`: Wird in einem
Tarifverfahren eine nicht tarifierte Leistung bemessen, gilt der Rahmen zu 80 vH (§ 34 Abs 2 Satz 2 sinngemäß, § 53 Abs 1). Der Mindestsatz
des § 34 Abs 1 (29 Euro, vor 2024 20 Euro) bindet beim Stundensatz auch bei nachgewiesenen anderen Einkünften.

## Rechtsprechung

Abgefragt am 29. 12. 2026 (`ris.py judikatur "GebAG §54"`: beim VwGH 12 Treffer, die ersten zehn gelesen; beim OGH und den Gerichten zweiter
Instanz 8 Treffer, alle gelesen; sie ergingen überwiegend zu früheren Fassungen).

* VwGH Ra 2021/16/0084 (29. 2. 2024, `ECLI:AT:VWGH:2024:RA2021160084.L01`, zu § 54 Abs 1 Z 3 alter Fassung): »Ein Anspruch auf die Gebühr für
  Mühewaltung gemäß § 54 Abs. 1 Z 3 GebAG 1975 besteht nur für den tatsächlich aufgewendeten Zeitraum, in dem die Dolmetschleistung erbracht wird.«
  Die Funktionen nehmen die Minuten, in denen gedolmetscht wurde (**Analogie** zur heutigen Z 2).
* VwGH Ra 2022/16/0084 (20. 10. 2022, `ECLI:AT:VWGH:2022:RA2022160084.L01`): Ohne Übersetzertätigkeit wegen Fernbleibens der zu vernehmenden
  Person steht »eine Entschädigung für Zeitversäumnis - somit nicht eine Gebühr für Mühewaltung« zu.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rundung:** § 39 Abs 2 rundet „die Gebührenbeträge“ auf volle Euro; das Modell rundet den ganzen Betrag der Mühewaltung je Zuziehung, nicht
  jeden Zuschlag einzeln (**Lesart**, `rundung_unterscheidet`).
* **Rückübersetzung:** Der Betrag von 12 Euro wird je Schriftstück angesetzt (**Lesart**).

## Befunde

* **Beide Zuschläge wachsen ineinander (`zuschlaege_beide`):** Für eine zertifizierte Dolmetscherin am Sonntag erhöht sich auch der Zuschlag von
  25 vH um 30 vH: eine Stunde kostet 40 Euro mal 1,3 und 30 Euro mal 1,625, zusammen gerundet 101 Euro.
* **Warten ohne Dolmetschen ist keine Mühewaltung (`ohne_dolmetschen_nichts`):** Dafür bleibt die Entschädigung für Zeitversäumnis.
* **Die Verordnung von 2023 erhöht die Beträge des § 54 nicht:** 40, 30 und 25 Euro gelten unverändert.

## Nicht modelliert

* Die weiteren sinngemäß anwendbaren Bestimmungen der §§ 24 bis 30 und 37 Abs 2; die Gebühr für Aktenstudium (§ 54 Abs 5) ist
  `AustrianLawLean.GebAG.Sachverstaendige.aktenstudium`, die Entschädigung für Zeitversäumnis
  `AustrianLawLean.GebAG.Sachverstaendige.zeitversaeumnis`.
* Die Zeilenzählung aus Anschlägen (Teilzeilen), die Geltendmachung am Ende jedes Verhandlungstags (§ 53 Abs 1 Z 2, Möglichkeit neben § 38).
* Fassungen des § 54 vor dem 1. 7. 2022 und Tätigkeiten davor (`none`), ERV-Zuschlag nach § 53 Abs 1 Z 3 vor 2024 (`none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53, 54 GebAG (Dolmetscher und Übersetzer) | `zuschlaege_beide`, `ohne_dolmetschen_nichts`, `dolmetschen_monoton`

namespace AustrianLawLean.GebAG.Dolmetscher

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geltungsbeginn -/

/-- § 54 in dieser Fassung gilt für Tätigkeiten, die nach dem 30. 6. 2022 vorgenommen werden (§ 69a Abs 4). -/
def inkraftFassung : Tag := tagNr 2022 7 1

/-! ## § 54 Abs 1 Z 2, Abs 2 und 3: Vernehmung und Verhandlung -/

/-- Begonnene halbe Stunden. -/
def halbeStunden (minuten : Nat) : Nat := (minuten + 29) / 30

/-- Die Lage einer Zuziehung zu einer Vernehmung oder gerichtlichen Verhandlung. -/
structure Zuziehung where
  /-- Der Tag der Tätigkeit. -/
  tag : Tag
  /-- Die Minuten, in denen gedolmetscht wurde. -/
  minuten : Nat
  /-- Allgemein beeidet und gerichtlich zertifiziert, in einem gerichtlichen oder staatsanwaltschaftlichen Verfahren (Abs 2). -/
  zertifiziert : Bool
  /-- Über Anordnung zwischen 20 und 6 Uhr, an einem Samstag, Sonntag oder Feiertag (Abs 3). -/
  erschwerteZeit : Bool
  /-- Schriftstücke der Rückübersetzung. -/
  rueckuebersetzungen : Nat
  /-- Ist die Gebühr nach Tarif zu bestimmen (§ 53 Abs 1 mit § 34 Abs 2, `Sachverstaendige.nachTarif`)? -/
  nachTarif : Bool
  deriving Repr

/-- Die Grundgebühr der halben Stunden in Hundertstelcent: erste 40 Euro, zweite 30, jede weitere 25; die zweite und weitere mit dem Faktor
    `spaeter` (in Prozent). -/
def grundHundertstel (spaeter : Nat) : Nat → Nat
  | 0 => 0
  | 1 => 4000 * 100
  | n + 2 => 4000 * 100 + 3000 * spaeter + n * (2500 * spaeter)

/-- **§ 54 Abs 1 Z 2 bis Abs 3:** die Gebühr in Hundertstelcent ohne Rückübersetzung. Abs 2: 25 vH ab der zweiten halben Stunde; Abs 3: 30 vH auf
    die Beträge aus Abs 1 und 2. -/
def dolmetschHundertstel (z : Zuziehung) : Nat :=
  let h := grundHundertstel (if z.zertifiziert then 125 else 100) (halbeStunden z.minuten)
  if z.erschwerteZeit then h / 100 * 130 else h

/-- **Die Gebühr in Cent**, kaufmännisch auf volle Euro (§ 39 Abs 2), samt 12 Euro je Rückübersetzung ohne Zuschläge. `none` vor dem 1. 7. 2022 und wenn nicht nach Tarif
    zu bestimmen ist (dann der Rahmen des § 53 Abs 1 Z 1).

@key 10002337/p54/abs1/z2
@key 10002337/p54/abs2
@key 10002337/p54/abs3
@key 10002337/p69a/abs4
@nicht-modelliert 10002337/p54/abs5: Verweis auf die Gebühr für Aktenstudium des § 36, die im Modul der Sachverständigen berechnet wird
@nicht-modelliert 10002337/p53/abs1/satz1: Verweis auf die Bestimmungen für Sachverständige, die in den Modulen Sachverstaendige und SachverstaendigeAntrag stehen
@nicht-modelliert 10002337/p53/abs1/z2: der Anspruch kann auch schon am Ende jedes Verhandlungstages geltend gemacht werden: eine zusätzliche Möglichkeit ohne eigene Frist
@nicht-modelliert 10002337/p53/abs2: Begriffsbestimmung (Dolmetscher umfasst Übersetzer); Satz 2 ist die Anmerkung zum Betrag
@nicht-modelliert 10002337/p69a/abs1: Inkrafttreten der Änderungen von 2019; die Funktionen beginnen erst 2022 oder später
@nicht-modelliert 10002337/p69a/abs2: Übergang für die Änderungen von 2019; die Funktionen beginnen erst 2022 oder später
@nicht-modelliert 10002337/p69a/abs3: betrifft Gebühren nach § 43 (Ärzte), nicht diese Module -/
def dolmetschGebuehr (z : Zuziehung) : Option Nat :=
  if z.tag < inkraftFassung ∨ z.nachTarif = false then none
  else some ((dolmetschHundertstel z + 5000) / 10000 * 100 + z.rueckuebersetzungen * 1200)

/-- Eine Stunde am Werktag, nicht zertifiziert. -/
def beispielStunde : Zuziehung := ⟨tagNr 2026 6 1, 60, false, false, 0, true⟩

example : dolmetschGebuehr beispielStunde = some 7000 ∧ dolmetschGebuehr { beispielStunde with minuten := 61 } = some 9500 ∧
    dolmetschGebuehr { beispielStunde with minuten := 30 } = some 4000 ∧ dolmetschGebuehr { beispielStunde with minuten := 31 } = some 7000 ∧
    dolmetschGebuehr { beispielStunde with zertifiziert := true } = some 7800 ∧
    dolmetschGebuehr { beispielStunde with erschwerteZeit := true } = some 9100 ∧
    dolmetschGebuehr { beispielStunde with rueckuebersetzungen := 1 } = some 8200 ∧
    dolmetschGebuehr { beispielStunde with erschwerteZeit := true, rueckuebersetzungen := 1 } = some 10300 ∧
    dolmetschGebuehr { beispielStunde with tag := tagNr 2022 6 30 } = none ∧
    dolmetschGebuehr { beispielStunde with nachTarif := false } = none ∧
    dolmetschGebuehr { beispielStunde with tag := tagNr 2022 7 1 } = some 7000 := by decide

/-- **Beide Zuschläge:** zertifiziert, eine Stunde, erschwerte Zeit: (40 + 30 mal 1,25) mal 1,3 = 100,75 Euro, gerundet 101 Euro. -/
theorem zuschlaege_beide :
    dolmetschHundertstel { beispielStunde with zertifiziert := true, erschwerteZeit := true } = 1007500 ∧
    dolmetschGebuehr { beispielStunde with zertifiziert := true, erschwerteZeit := true } = some 10100 := by decide

/-- **Rundung je Zuziehung, nicht je Posten:** 90 Minuten, zertifiziert, erschwerte Zeit: 52 + 48,75 + 40,625 = 141,375 Euro, gerundet 141; jeden
    Posten einzeln gerundet wären es 52 + 49 + 41 = 142 Euro. -/
theorem rundung_unterscheidet :
    dolmetschGebuehr { beispielStunde with minuten := 90, zertifiziert := true, erschwerteZeit := true } = some 14100 ∧
    (AustrianLawLean.GebAG.SachverstaendigeAntrag.aufEuro 5200 + AustrianLawLean.GebAG.SachverstaendigeAntrag.aufEuro 4875 +
      AustrianLawLean.GebAG.SachverstaendigeAntrag.aufEuro 4062 = 14200) := by decide

/-- **Ohne Dolmetschen** (null Minuten) gibt es keine Mühewaltung. -/
theorem ohne_dolmetschen_nichts (z : Zuziehung) (h : z.minuten = 0) (hz : inkraftFassung ≤ z.tag) (hr : z.rueckuebersetzungen = 0)
    (ht : z.nachTarif = true) :
    dolmetschGebuehr z = some 0 := by
  unfold dolmetschGebuehr
  rw [ite_eq_right (show ¬(z.tag < inkraftFassung ∨ z.nachTarif = false) by rw [ht]; simp; omega), hr]
  have h0 : dolmetschHundertstel z = 0 := by
    unfold dolmetschHundertstel
    rw [h]
    simp [halbeStunden, grundHundertstel]
  rw [h0]

theorem grundHundertstel_mono (s : Nat) (hs : 100 ≤ s) : ∀ n, grundHundertstel s n ≤ grundHundertstel s (n + 1)
  | 0 => Nat.zero_le _
  | 1 => by simp only [grundHundertstel]; omega
  | n + 2 => by
      show grundHundertstel s (n + 2) ≤ grundHundertstel s (n + 1 + 2)
      simp only [grundHundertstel, Nat.add_mul]
      omega

/-- **Länger dolmetschen kostet nie weniger** (bei gleicher Lage). -/
theorem dolmetschen_monoton (z : Zuziehung) (n : Nat) :
    grundHundertstel (if z.zertifiziert then 125 else 100) n ≤ grundHundertstel (if z.zertifiziert then 125 else 100) (n + 1) :=
  grundHundertstel_mono _ (by split <;> omega) n

/-! ## § 54 Abs 1 Z 1, Abs 4: Übersetzung und Überprüfung -/

/-- **§ 54 Abs 1 Z 1 lit a und b, Abs 3:** 1,50 Euro je Zeile, mindestens 20 Euro je Auftrag, 4 Euro je Beurkundung, in erschwerter Zeit 30 vH
    mehr; in Cent, kaufmännisch auf volle Euro. Ohne Zeile keine Übersetzung. `none` vor dem 1. 7. 2022.

@key 10002337/p54/abs1/satz1
@key 10002337/p54/abs1/z1 -/
def uebersetzungsGebuehr (tag : Tag) (nachTarif : Bool) (zeilen beurkundungen : Nat) (erschwerteZeit : Bool) : Option Nat :=
  if tag < inkraftFassung ∨ nachTarif = false then none
  else
    let grund := (if zeilen = 0 then 0 else max 2000 (150 * zeilen)) + 400 * beurkundungen
    let cent10 := if erschwerteZeit then grund * 13 else grund * 10
    some ((cent10 + 500) / 1000 * 100)

example : uebersetzungsGebuehr (tagNr 2026 1 1) true 100 0 false = some 15000 ∧ uebersetzungsGebuehr (tagNr 2026 1 1) true 13 0 false = some 2000 ∧
    uebersetzungsGebuehr (tagNr 2026 1 1) true 14 0 false = some 2100 ∧ uebersetzungsGebuehr (tagNr 2026 1 1) true 100 1 false = some 15400 ∧
    uebersetzungsGebuehr (tagNr 2026 1 1) true 100 0 true = some 19500 ∧ uebersetzungsGebuehr (tagNr 2026 1 1) true 0 0 false = some 0 ∧
    uebersetzungsGebuehr (tagNr 2022 6 30) true 100 0 false = none ∧
    uebersetzungsGebuehr (tagNr 2026 1 1) false 100 0 false = none := by decide

/-- **§ 54 Abs 4:** Überprüfung von Unterlagen ohne schriftliche Übersetzung: 25 Euro je begonnene halbe Stunde.

@key 10002337/p54/abs4 -/
def ueberpruefungGebuehr (tag : Tag) (nachTarif : Bool) (minuten : Nat) : Option Nat :=
  if tag < inkraftFassung ∨ nachTarif = false then none else some (halbeStunden minuten * 2500)

example : ueberpruefungGebuehr (tagNr 2026 1 1) true 31 = some 5000 ∧ ueberpruefungGebuehr (tagNr 2026 1 1) true 30 = some 2500 ∧
    ueberpruefungGebuehr (tagNr 2022 6 30) true 30 = none ∧ ueberpruefungGebuehr (tagNr 2026 1 1) false 30 = none := by decide

/-! ## § 53 Abs 1: außerhalb des Tarifs und elektronischer Rechtsverkehr -/

/-- **§ 53 Abs 1 Z 1 lit a:** Ist der Satz je Zeile zulässig? `nachTarif`: die Leistung ist nach dem Tarif des § 54 zu entlohnen, dann gilt der
    Rahmen nicht (`none`). `abschlag`: In einem Tarifverfahren wird eine nicht tarifierte Leistung nach dem Rahmen bemessen und um 20 vH gekürzt
    (§ 34 Abs 2 Satz 2, sinngemäß); der Rahmen gilt dann zu 80 vH. Ein Satz außerhalb nur mit Nachweis (`offen`). Die Verordnung hat die Rahmen
    nicht erhöht. `none` vor dem 1. 7. 2022.

@key 10002337/p53/abs1/z1/lita -/
def zeilensatzImRahmen (stichtag : Tag) (nachTarif abschlag nachweisAnderes : Bool) (satzCent : Nat) : Option Wertung :=
  if stichtag < inkraftFassung ∨ nachTarif = true then none
  else
    let faktor := if abschlag then 4 else 5
    some (if 150 * faktor ≤ satzCent * 5 ∧ satzCent * 5 ≤ 210 * faktor then .ja else if nachweisAnderes then .offen else .nein)

/-- Mindestsatz je begonnene Stunde (§ 34 Abs 1 Satz 2, über § 53 Abs 1): 20 Euro, für Tätigkeiten ab dem 1. 1. 2024 29 Euro. -/
def mindestsatzStunde (stichtag : Tag) : Nat := if stichtag < Sachverstaendige.inkraftBetraege then 2000 else 2900

/-- **§ 53 Abs 1 Z 1 lit b:** Dasselbe für die begonnene Stunde bei Vernehmung oder Verhandlung: 50 bis 150 Euro. Der Mindestsatz des § 34
    Abs 1 gilt auch mit Nachweis; mit Abschlag gelten Rahmen und Mindestsatz zu 80 vH. `none` vor dem 1. 7. 2022 oder wenn nach Tarif.

@key 10002337/p53/abs1/z1/litb
@key 10002337/p53/abs1/z1/satz1

@nicht-modelliert 10002337/p53/abs1/z1/s1: Bemessung nach richterlichem Ermessen nach Zeit, Mühe, Schwierigkeit und Qualifikation; nur der Rahmen ist prüfbar -/
def stundensatzImRahmen (stichtag : Tag) (nachTarif abschlag nachweisAnderes : Bool) (satzCent : Nat) : Option Wertung :=
  if stichtag < inkraftFassung ∨ nachTarif = true then none
  else
    let faktor := if abschlag then 4 else 5
    if satzCent * 5 < mindestsatzStunde stichtag * faktor then some .nein
    else if 5000 * faktor ≤ satzCent * 5 ∧ satzCent * 5 ≤ 15000 * faktor then some .ja
    else some (if nachweisAnderes then .offen else .nein)

example : zeilensatzImRahmen (tagNr 2026 1 1) false false false 150 = some .ja ∧ zeilensatzImRahmen (tagNr 2026 1 1) false false false 210 = some .ja ∧
    zeilensatzImRahmen (tagNr 2026 1 1) false false false 149 = some .nein ∧ zeilensatzImRahmen (tagNr 2026 1 1) false false false 211 = some .nein ∧
    zeilensatzImRahmen (tagNr 2026 1 1) false false true 250 = some .offen ∧
    zeilensatzImRahmen (tagNr 2026 1 1) false true false 120 = some .ja ∧ zeilensatzImRahmen (tagNr 2026 1 1) false true false 168 = some .ja ∧
    zeilensatzImRahmen (tagNr 2026 1 1) false true false 119 = some .nein ∧ zeilensatzImRahmen (tagNr 2026 1 1) false true false 169 = some .nein ∧
    zeilensatzImRahmen (tagNr 2026 1 1) true false false 200 = none ∧ zeilensatzImRahmen (tagNr 2022 6 30) false false false 150 = none := by decide

example : zeilensatzImRahmen (tagNr 2022 7 1) false false false 150 = some .ja ∧
    stundensatzImRahmen (tagNr 2022 7 1) false false false 5000 = some .ja ∧ mindestsatzStunde (tagNr 2024 1 1) = 2900 := by decide

example : stundensatzImRahmen (tagNr 2026 1 1) false false false 5000 = some .ja ∧
    stundensatzImRahmen (tagNr 2026 1 1) false false false 15000 = some .ja ∧ stundensatzImRahmen (tagNr 2026 1 1) false false false 4999 = some .nein ∧
    stundensatzImRahmen (tagNr 2026 1 1) false false false 15001 = some .nein ∧ stundensatzImRahmen (tagNr 2026 1 1) false false true 20000 = some .offen ∧
    stundensatzImRahmen (tagNr 2026 1 1) false false true 2899 = some .nein ∧ stundensatzImRahmen (tagNr 2026 1 1) false false true 2900 = some .offen ∧
    stundensatzImRahmen (tagNr 2023 12 31) false false true 2000 = some .offen ∧ stundensatzImRahmen (tagNr 2023 12 31) false false true 1999 = some .nein ∧
    stundensatzImRahmen (tagNr 2026 1 1) false true false 4000 = some .ja ∧ stundensatzImRahmen (tagNr 2026 1 1) false true false 12000 = some .ja ∧
    stundensatzImRahmen (tagNr 2026 1 1) false true false 12001 = some .nein ∧ stundensatzImRahmen (tagNr 2026 1 1) false true true 2319 = some .nein ∧
    stundensatzImRahmen (tagNr 2026 1 1) false true true 2320 = some .offen ∧ stundensatzImRahmen (tagNr 2026 1 1) true false false 6000 = none ∧
    stundensatzImRahmen (tagNr 2022 6 30) false false false 5000 = none := by decide

/-- **Kein Widerspruch zum Mindestsatz der Sachverständigen:** Ohne Abschlag ist ein Stundensatz unter 29 Euro (ab 2024) auch mit Nachweis
    unzulässig, wie nach `Sachverstaendige.satzZulaessig`. -/
theorem stundensatz_wie_sachverstaendige (n : Bool) (s : Nat) (hs : s < 2900) (q : Sachverstaendige.Qualifikation) :
    stundensatzImRahmen (tagNr 2026 1 1) false false n s = Sachverstaendige.satzZulaessig (tagNr 2026 1 1) q false n s := by
  rw [Sachverstaendige.mindestsatz _ (by decide) q n s hs]
  unfold stundensatzImRahmen
  have h : s * 5 < mindestsatzStunde (tagNr 2026 1 1) * 5 := by
    have : mindestsatzStunde (tagNr 2026 1 1) = 2900 := by decide
    omega
  rw [ite_eq_right (by decide)]
  simp [h]

/-- **§ 53 Abs 1 Z 3** (ab 2024): 3,30 Euro Erhöhung der ERV-Gebühr je beglaubigter Übersetzung.

@key 10002337/p53/abs1/z3 -/
def ervZuschlagBeglaubigt (beginn : Tag) (uebersetzungen : Nat) : Option Nat :=
  if beginn < Sachverstaendige.inkraftBetraege then none else some (330 * uebersetzungen)

/-- Der erhöhte Betrag entspricht der Verordnung: 3 Euro mit 10 vH. -/
theorem erv_aus_verordnung : Zeuge.aufgewertet 300 10 = 330 ∧ ervZuschlagBeglaubigt (tagNr 2024 1 1) 2 = some 660 ∧
    ervZuschlagBeglaubigt (tagNr 2023 12 31) 2 = none := by decide

end AustrianLawLean.GebAG.Dolmetscher
