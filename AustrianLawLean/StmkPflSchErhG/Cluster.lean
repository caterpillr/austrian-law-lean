import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Pflichtschulcluster

/-!
# Steiermärkisches Pflichtschulerhaltungsgesetz 2004: Cluster, Zuschuss, Bauvorhaben, Ausschüsse (§§ 10a, 33, 37a, 46)

Keine Rechtsauskunft. Siehe README.

Fassung: § 10a (`LST40031290`), § 33 (`LST40031285`), § 37a (`LST40022925`), § 46 (`LST40024410`), Gesetzesnummer `20000173`.
Zu den Tagen siehe „Geltungsbeginn“.

§ 10a Abs 2 bis 4 entspricht § 27b Oö. Pflichtschulorganisationsgesetz 1992; die Regel steht in `Grundlagen.Pflichtschulcluster`.
§ 37a: „30 Euro pro Schülerin/Schüler und Öffnungstag“, „zumindest in der Höhe von 600 Euro und höchstens von 3000 Euro pro
Gruppe“.

## Lesarten (nicht im Wortlaut entschieden)

* **‚Öffnungstag‘ (§ 37a).** Der Text sagt nicht, ob die Öffnungstage einer Woche oder eines Schuljahres zählen. Das Modell nimmt
  die Zahl als Eingabe. Bei Tagen im Schuljahr ist der Höchstbetrag schon bei 100 Schüler-Tagen erreicht (`ab100_hoechstbetrag`).
* **§ 33 Abs 1.** „1,5 Prozent der Sachanlagen … oder die Summe von 400.000 Euro übersteigen“: Liegt der Betrag nur über einer der
  beiden Grenzen, ist die Antwort `offen`; über beiden `ja`, unter oder auf beiden `nein`.
* **§ 46 Abs 9.** Die Zweidrittelmehrheit rechnet von den abgegebenen Stimmen.

## Geltungsbeginn

§ 10a in der geltenden Fassung seit 5. Oktober 2023 (geändert wurde nur Abs 5, § 57 Abs 18 Z 1; § 10a selbst gilt seit
1. September 2018, § 57 Abs 14 Z 1), § 33 seit 5. Oktober 2023, § 37a seit 1. September 2018 (§ 57 Abs 14 Z 1), § 46
seit 1. September 2020 (§ 57 Abs 15). Vorher geben die Funktionen `none`; die Vorfassungen sind nicht gelesen.

## Rechtsprechung

Unter den gelesenen Rechtssätzen zum Gesetz (Stand 30. Dezember 2026) keiner zu diesen Paragraphen.

## Befunde

* **Der Zuschuss ist je Gruppe auf 600 bis 3000 Euro begrenzt** (`zuschuss_in_grenzen`).
* **Wird nach Tagen des Schuljahres gerechnet, ist der Höchstbetrag praktisch immer erreicht:** 100 Schüler-Tage genügen.

## Nicht modelliert

* § 10a Abs 1 (Zuständigkeit) und Abs 5 bis 7 (Leitung und Personal), § 33 Abs 1 Z 1 bis 5 (Aufzählung der Kostenarten mit
  ‚insbesondere‘), § 46 Abs 5 (Ausschuss der Polytechnischen Schulen), Abs 6 bis 8 und 11 (Wahlrecht, Entsendung, Einberufung, Ersatzmitglieder).
* § 37a Satz 2 und 3: Der Aufwand ist mit dem Antrag bis spätestens Ende des Unterrichtsjahres nachzuweisen, ausgezahlt wird
  bis Ende des laufenden Kalenderjahres; eine Folge der Verspätung nennt der Text nicht. `zuschussCent` setzt den Antrag eines
  Schulerhalters einer öffentlichen allgemein bildenden Pflichtschule voraus.
* Schulcluster mit Bundesschulen richten sich nach dem Schulorganisationsgesetz (§ 10b Z 2). Praxisschulen sind vom Gesetz
  ausgenommen (§ 1 Abs 2).
-/

-- Modultabelle: §§ 10a, 33, 37a, 46 StPEG 2004: Cluster, Zweckzuschuss, Schulinfrastruktur, Schulausschüsse | `zuschuss_in_grenzen`, `ab100_hoechstbetrag`

namespace AustrianLawLean.StmkPflSchErhG.Cluster

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassungen der vier Paragraphen. -/
def clusterGiltAb : Datum := ⟨2023, 10, 5⟩
def bauvorhabenGiltAb : Datum := ⟨2023, 10, 5⟩
def zuschussGiltAb : Datum := ⟨2018, 9, 1⟩
def ausschussGiltAb : Datum := ⟨2020, 9, 1⟩

/-- § 10a Abs 2: Größe des Schulclusters. -/
def clusterGroesse (stichtag : Datum) (v : Pflichtschulcluster.Vorhaben) : Option Wertung :=
  if Datum.lt stichtag clusterGiltAb then none else Pflichtschulcluster.groesseErfuellt v

/-- § 10a Abs 3: jedenfalls anzustreben. -/
def clusterAnzustreben (stichtag : Datum) (l : Pflichtschulcluster.Lage) : Option Wertung :=
  if Datum.lt stichtag clusterGiltAb then none else some (Pflichtschulcluster.anzustreben l)

/-- § 37a: Zweckzuschuss einer Gruppe in Cent. `none`, wenn die Gruppe keine Schüler-Tage hat. -/
def zuschussCent (stichtag : Datum) (schueler oeffnungstage : Nat) : Option Nat :=
  if Datum.lt stichtag zuschussGiltAb ∨ schueler = 0 ∨ oeffnungstage = 0 then none
  else some (max 60000 (min 300000 (3000 * schueler * oeffnungstage)))

/-- § 33 Abs 1: Sind Auszahlungen (Cent) solche eines Schulinfrastrukturvorhabens, gemessen an den Sachanlagen (Cent)
    des zweitvorangegangenen Haushaltsjahres? Vorausgesetzt ist, dass die Auszahlung ein Schulinfrastrukturvorhaben betrifft. -/
def infrastrukturSchwelle (stichtag : Datum) (auszahlung sachanlagen : Nat) : Option Wertung :=
  if Datum.lt stichtag bauvorhabenGiltAb then none
  else some <|
    let proz := decide (sachanlagen * 15 < auszahlung * 1000)
    let fix := decide (40000000 < auszahlung)
    if proz && fix then .ja else if proz || fix then .offen else .nein

/-- § 33 Abs 2: Gehören Zinsen und Nebenaufwendungen eines Darlehens der Schulsitzgemeinde zu den Schulerhaltungskosten?
    Nur soweit das Darlehen auch für Gemeinden nach § 29 Abs 1 aufgenommen wurde. -/
def zinsenAlsSchulerhaltungskosten (zinsenCent anteilAndereGemeindenCent : Nat) : Option Nat :=
  if zinsenCent < anteilAndereGemeindenCent then none else some anteilAndereGemeindenCent

/-- § 46 Abs 1 bis 4: die Art des Schulausschusses. -/
inductive Ausschuss where
  | volksschule
  | mittelschule
  | sonderschule
  | gemeinsam
deriving DecidableEq, Repr

/-- § 46 Abs 1 bis 4 lit a: Zahl der Gemeindevertreter und wie viele davon Eltern sein sollen. Für den gemeinsamen Ausschuss
    der Stadt Graz gilt § 47 Abs 1 lit f: neun Mitglieder, ohne Elternzahl. -/
def gemeindeVertreter (graz : Bool) : Ausschuss → Nat × Option Nat
  | .volksschule => (5, some 3)
  | .mittelschule => (7, some 4)
  | .sonderschule => (5, some 3)
  | .gemeinsam => if graz then (9, none) else (7, some 4)

/-- § 46 Abs 1 lit b: Kommt ein Volksschullehrer hinzu? Bei mehr als fünf Klassen oder mehreren Volksschulen. -/
def zusaetzlicheLehrkraft (stichtag : Datum) (klassen schulen : Nat) : Option Bool :=
  if Datum.lt stichtag ausschussGiltAb then none else some (decide (5 < klassen ∨ 1 < schulen))

/-- § 46 Abs 4 lit b: Ist die Zahl der Leiterinnen und Leiter im gemeinsamen Ausschuss zulässig? `kategorien` ist die Zahl
    der betroffenen Schulkategorien, `vertreten` die der vertretenen. -/
def leiterZahlEingehalten (graz : Bool) (leiter kategorien vertreten : Nat) : Option Bool :=
  if graz then none else some (decide (leiter ≤ 5 ∧ vertreten = kategorien))

/-- § 46 Abs 9: Ist der Beschluss auf vorzeitige Selbstauflösung gültig? `none` bei unmöglichen Zahlen. -/
def aufloesungsbeschluss (stichtag : Datum) (mitglieder anwesend abgegeben ja : Nat) : Option Bool :=
  if Datum.lt stichtag ausschussGiltAb ∨ mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else some (decide (mitglieder < 2 * anwesend ∧ 0 < abgegeben ∧ 2 * abgegeben ≤ 3 * ja))

/-- Der Zuschuss liegt immer zwischen 600 und 3000 Euro. -/
theorem zuschuss_in_grenzen (s : Datum) (a b c : Nat) (h : zuschussCent s a b = some c) : 60000 ≤ c ∧ c ≤ 300000 := by
  unfold zuschussCent at h
  split at h
  · cases h
  · cases h; omega

/-- Ab 100 Schüler-Tagen ist der Höchstbetrag erreicht. -/
theorem ab100_hoechstbetrag (s : Datum) (a b : Nat) (hs : Datum.lt s zuschussGiltAb = false) (h : 100 ≤ a * b) :
    zuschussCent s a b = some 300000 := by
  have ha : a ≠ 0 := by intro h0; simp [h0] at h
  have hb : b ≠ 0 := by intro h0; simp [h0] at h
  unfold zuschussCent
  rw [ite_eq_right (by simp [hs, ha, hb]), Nat.mul_assoc]
  congr 1
  omega

example : zuschussCent ⟨2027, 1, 1⟩ 20 180 = some 300000 :=
  ab100_hoechstbetrag _ _ _ (by decide) (by decide)
example : 60000 ≤ 90000 ∧ 90000 ≤ 300000 := zuschuss_in_grenzen ⟨2027, 1, 1⟩ 10 3 90000 (by decide)
example : zuschussCent ⟨2027, 1, 1⟩ 2 1 = some 60000 ∧ zuschussCent ⟨2027, 1, 1⟩ 7 3 = some 63000 ∧
    zuschussCent ⟨2027, 1, 1⟩ 20 5 = some 300000 ∧ zuschussCent ⟨2027, 1, 1⟩ 0 5 = none ∧
    zuschussCent ⟨2018, 8, 31⟩ 10 3 = none := by decide
example : infrastrukturSchwelle ⟨2027, 1, 1⟩ 40000001 1000000000 = some .ja ∧
    infrastrukturSchwelle ⟨2027, 1, 1⟩ 20000000 1000000000 = some .offen ∧
    infrastrukturSchwelle ⟨2027, 1, 1⟩ 50000000 10000000000 = some .offen ∧
    infrastrukturSchwelle ⟨2027, 1, 1⟩ 15000000 1000000000 = some .nein ∧
    infrastrukturSchwelle ⟨2027, 1, 1⟩ 40000000 2666666667 = some .nein ∧
    infrastrukturSchwelle ⟨2023, 10, 4⟩ 50000000 1 = none := by decide
example : zinsenAlsSchulerhaltungskosten 10000 0 = some 0 ∧ zinsenAlsSchulerhaltungskosten 10000 4000 = some 4000 ∧
    zinsenAlsSchulerhaltungskosten 10000 10001 = none := by decide
example : gemeindeVertreter false .volksschule = (5, some 3) ∧ gemeindeVertreter false .mittelschule = (7, some 4) ∧
    gemeindeVertreter false .sonderschule = (5, some 3) ∧ gemeindeVertreter false .gemeinsam = (7, some 4) ∧
    gemeindeVertreter true .gemeinsam = (9, none) := by decide
example : zusaetzlicheLehrkraft ⟨2027, 1, 1⟩ 5 1 = some false ∧ zusaetzlicheLehrkraft ⟨2027, 1, 1⟩ 6 1 = some true ∧
    zusaetzlicheLehrkraft ⟨2027, 1, 1⟩ 4 2 = some true ∧ zusaetzlicheLehrkraft ⟨2020, 8, 31⟩ 6 1 = none := by decide
example : leiterZahlEingehalten false 5 3 3 = some true ∧ leiterZahlEingehalten false 6 3 3 = some false ∧
    leiterZahlEingehalten false 4 3 2 = some false ∧ leiterZahlEingehalten true 4 3 3 = none := by decide
example : aufloesungsbeschluss ⟨2027, 1, 1⟩ 10 6 6 4 = some true ∧ aufloesungsbeschluss ⟨2027, 1, 1⟩ 10 5 5 5 = some false ∧
    aufloesungsbeschluss ⟨2027, 1, 1⟩ 10 6 6 3 = some false ∧ aufloesungsbeschluss ⟨2027, 1, 1⟩ 10 11 6 4 = none ∧
    aufloesungsbeschluss ⟨2027, 1, 1⟩ 10 6 0 0 = some false := by decide
example : clusterGroesse ⟨2027, 1, 1⟩ ⟨8, 2500, .offen, .offen⟩ = some .ja ∧
    clusterGroesse ⟨2023, 10, 4⟩ ⟨8, 2500, .offen, .offen⟩ = none ∧
    clusterAnzustreben ⟨2027, 1, 1⟩ ⟨6000, 60, .ja, false, .offen, .offen, .offen⟩ = some .nein ∧
    clusterAnzustreben ⟨2023, 10, 4⟩ ⟨6000, 60, .ja, false, .offen, .offen, .offen⟩ = none := by decide

end AustrianLawLean.StmkPflSchErhG.Cluster
