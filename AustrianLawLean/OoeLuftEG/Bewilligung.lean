import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Wann braucht eine Anlage eine Bewilligung, wann eine Anzeige?

§ 19 Abs 1 und 2, § 21 Abs 1, § 42 Abs 1, 2 und 3. Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208):
§ 19 `LOO40026794` (seit 1. Mai 2026), § 21 `LOO40019063` (seit 1. September 2018), § 42 `LOO40021779` (seit 11. Dezember 2020).

Zitate (wörtlich, gekürzt mit […]):
* **§ 19 Abs 1** (`LOO40026794`): „Die Errichtung, der Betrieb und die wesentliche Änderung von Feuerungsanlagen für gasförmige Brennstoffe mit einer Lagerkapazität von mehr als“ 35 kg verflüssigter Gase, 150 l verdichteter Gase oder zwei Kubikmetern Deponie- oder Biogase, „sofern dafür nicht eine Bewilligung gemäß § 38 erforderlich ist, bedürfen einer behördlichen Bewilligung nach den Bestimmungen dieses Landesgesetzes.“
* **§ 19 Abs 2** (`LOO40026794`, gekürzt): „Wesentlich ist eine Änderung im Sinn des Abs. 1 dann, wenn die Betriebssicherheit, die Leistung oder die Abgasführung verändert, die bewilligte Brennstofflagermenge oder die von der Anlage ausgehenden schädlichen Umwelteinwirkungen (§ 1 Abs. 2) vergrößert werden oder ein nicht von einer bestehenden Bewilligung erfasster Brennstoff verwendet wird.“
* **§ 21 Abs 1** (`LOO40019063`, gekürzt): „von Feuerungsanlagen für feste und flüssige Brennstoffe mit einer Nennwärmeleistung von mindestens 50 kW oder einer Lagerkapazität von mehr als 5.000 l flüssiger Brennstoffe,“ und „von Feuerungsanlagen für gasförmige Brennstoffe mit einer Brennstoffwärmeleistung von mindestens 1 MW, sofern dafür nicht eine Bewilligung gemäß § 19 oder § 38 erforderlich ist,“ „ist der Behörde vor ihrer Ausführung anzuzeigen.“
* **§ 42 Abs 2** (`LOO40021779`): „Bei gemeinsamer Lagerung von mehr als 50 l brennbarer Flüssigkeiten der Gefahrenkategorie 2 oder 3 gemeinsam mit mehr als 300 l brennbarer Flüssigkeiten der Gefahrenkategorie 4 in einer Lagerstätte besteht eine Anzeigepflicht nach Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 19 Abs 1 und 2 stimmen mit der Fassung ab 1. August 2014 (`LOO40015427`, abgerufen) überein: `bewilligung19` rechnet ab diesem Tag. § 21 gilt in der geprüften Fassung seit 1. September 2018, § 42 seit 11. Dezember 2020. Für frühere Tage ist das Ergebnis `none` (ältere Fassung nicht geprüft). Übergangsrecht: § 52 Abs 3 und 4 lassen bei Inkrafttreten (1. Jänner 2003) bestehende Anlagen und erteilte Bewilligungen weitergelten; diese Fälle sind nicht modelliert. Die Novelle LGBl. Nr. 30/2026 tritt nach ihrem Art II Abs 1 (Ende der Gesamtfassung) am zweitfolgenden Monatsersten nach der Kundmachung in Kraft, wirkt also nicht zurück; Art II Abs 3 bis 6 betreffen Datenblätter und das spätere Entfallen von Sätzen (Abs 5: § 29a Abs 7 nach sechs Jahren).

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (Normabkürzung ‚LuftREnTG OÖ 2002‘ und je Paragraph, Gerichte Vwgh und Lvwg, sowie eine Suche in den Entscheidungstexten): 0 Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Zwei Maßstäbe für dieselbe Anzeige.** Feste und flüssige Brennstoffe werden nach der Nennwärmeleistung (mindestens 50 kW) oder der Lagermenge angezeigt, gasförmige nach der Brennstoffwärmeleistung (mindestens 1 MW, `gas_anzeige_ab_1MW`).
* **Bewilligung § 38 verdrängt.** Braucht eine Gasfeuerung eine Bewilligung nach § 38 (sonstige Gasanlagen), entfällt die nach § 19 auch bei großer Lagerkapazität (`bewilligung38_verdraengt`).

## Nicht modelliert

* § 19 Abs 3 bis 9 (Projektunterlagen, Nachbarzustimmung nach Abs 7, Erteilung), § 19 Abs 2 zweiter Satz (Verordnung zur Wesentlichkeit).
* § 21 Abs 2 (sinngemäße Geltung des § 19), § 38 und § 43 bis § 44.
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 19 Abs 1 und 2, 21 Abs 1, 42 Abs 1 bis 3 Oö. LuftEG 2002 (Bewilligung, Anzeige) | `bewilligung38_verdraengt`, `gas_anzeige_ab_1MW`, `lager_grenzen`

namespace AustrianLawLean.OoeLuftEG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art des gelagerten gasförmigen Brennstoffs mit der Menge in der Einheit des § 19 Abs 1: Flüssiggas in Gramm, verdichtetes Gas in Litern, Deponie- und Biogas in Litern im Normzustand. -/
inductive Gaslager where
  | verfluessigt (gramm : Nat)
  | verdichtet (liter : Nat)
  | biogas (liter : Nat)
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Die Lagerkapazität übersteigt die Schwelle („mehr als“): 35 kg, 150 l, zwei Kubikmeter. -/
def ueberSchwelle : Gaslager → Bool
  | .verfluessigt g => decide (35000 < g)
  | .verdichtet l => decide (150 < l)
  | .biogas l => decide (2000 < l)

/-- Beginn der geprüften Fassung des § 19 Abs 1 und 2. -/
def inkraft19 : Datum := ⟨2014, 8, 1⟩

/-- § 19 Abs 1: Bewilligung nach diesem Landesgesetz erforderlich. `bewilligung38`: für die Anlage ist eine Bewilligung nach § 38 erforderlich (dann entfällt die nach § 19). `none` vor dem 1. August 2014. -/
def bewilligung19 (tag : Datum) (lager : Gaslager) (bewilligung38 : Bool) : Option Bool :=
  if Datum.lt tag inkraft19 then none
  else some (ueberSchwelle lager && !bewilligung38)

/-- § 19 Abs 1: Die Schwellen sind „mehr als“: genau 35 kg, 150 l oder 2 m³ brauchen keine Bewilligung, ein Gramm bzw. Liter mehr schon. -/
theorem lager_grenzen :
    ueberSchwelle (.verfluessigt 35000) = false ∧ ueberSchwelle (.verfluessigt 35001) = true ∧
    ueberSchwelle (.verdichtet 150) = false ∧ ueberSchwelle (.verdichtet 151) = true ∧
    ueberSchwelle (.biogas 2000) = false ∧ ueberSchwelle (.biogas 2001) = true := by
  decide

/-- § 19 Abs 1 Schlussteil: Mit einer Bewilligungspflicht nach § 38 gibt es nie eine zusätzliche Bewilligung nach § 19, gleich wie groß das Lager ist. -/
theorem bewilligung38_verdraengt (tag : Datum) (l : Gaslager) (h : Datum.lt tag inkraft19 = false) :
    bewilligung19 tag l true = some false := by
  simp [bewilligung19, h]

example : bewilligung19 ⟨2026, 12, 30⟩ (.verfluessigt 40000) false = some true := by decide
example : bewilligung19 ⟨2026, 12, 30⟩ (.verfluessigt 40000) true = some false :=
  bewilligung38_verdraengt _ _ (by decide)
example : bewilligung19 ⟨2014, 7, 31⟩ (.verfluessigt 40000) false = none := by decide

/-- Merkmale einer Änderung nach § 19 Abs 2, alle Tatsachen. -/
structure Aenderung where
  betriebssicherheit : Bool
  leistung : Bool
  abgasfuehrung : Bool
  lagermengeVergroessert : Bool
  umwelteinwirkungenVergroessert : Bool
  neuerBrennstoff : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 2 erster Satz: wesentlich ist die Änderung, wenn eines der sechs Merkmale vorliegt. Betriebssicherheit, Leistung und Abgasführung zählen bei jeder Veränderung, Lagermenge und Umwelteinwirkungen nur bei Vergrößerung. -/
def wesentlich (a : Aenderung) : Bool :=
  a.betriebssicherheit || a.leistung || a.abgasfuehrung || a.lagermengeVergroessert
    || a.umwelteinwirkungenVergroessert || a.neuerBrennstoff

/-- Änderung, bei der sich nichts von dem ändert, was § 19 Abs 2 nennt (etwa eine Verkleinerung der Lagermenge). -/
def musterKeine : Aenderung := ⟨false, false, false, false, false, false⟩

/-- § 19 Abs 2: Ohne eines der Merkmale ist die Änderung unwesentlich; jedes Merkmal allein macht sie wesentlich. -/
theorem jedes_merkmal_genuegt :
    wesentlich musterKeine = false ∧
    wesentlich { musterKeine with betriebssicherheit := true } = true ∧
    wesentlich { musterKeine with leistung := true } = true ∧
    wesentlich { musterKeine with abgasfuehrung := true } = true ∧
    wesentlich { musterKeine with lagermengeVergroessert := true } = true ∧
    wesentlich { musterKeine with umwelteinwirkungenVergroessert := true } = true ∧
    wesentlich { musterKeine with neuerBrennstoff := true } = true := by
  decide

/-- Beginn der geprüften Fassung des § 21. -/
def inkraft21 : Datum := ⟨2018, 9, 1⟩

/-- § 21 Abs 1 Z 1: feste oder flüssige Brennstoffe, Nennwärmeleistung in Watt, Lagermenge flüssiger Brennstoffe in Litern. -/
def anzeigeFestFluessig (nennW lagerL : Nat) : Bool :=
  decide (50000 ≤ nennW) || decide (5000 < lagerL)

/-- Art der Feuerungsanlage für § 21 Abs 1. -/
inductive Brennstoffart where
  | festOderFluessig (nennW lagerL : Nat)
  | gasfoermig (brennstoffW : Nat) (bewilligung19oder38 : Bool)
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Anzeigepflicht vor der Ausführung. Gasanlagen mit Bewilligung nach § 19 oder § 38 sind nicht anzeigepflichtig. `none` vor dem 1. September 2018. -/
def anzeigepflichtig (tag : Datum) : Brennstoffart → Option Bool
  | a => if Datum.lt tag inkraft21 then none else some (match a with
    | .festOderFluessig n l => anzeigeFestFluessig n l
    | .gasfoermig w b => decide (1000000 ≤ w) && !b)

/-- § 21 Abs 1 Z 1: 50 kW sind eingeschlossen („mindestens“), 5.000 l nicht („mehr als“). -/
theorem festfluessig_grenzen :
    anzeigeFestFluessig 49999 0 = false ∧ anzeigeFestFluessig 50000 0 = true ∧
    anzeigeFestFluessig 0 5000 = false ∧ anzeigeFestFluessig 0 5001 = true := by
  decide

/-- § 21 Abs 1 Z 2: Die Gasfeuerung wird ab 1 MW Brennstoffwärmeleistung angezeigt, darunter nicht. -/
theorem gas_anzeige_ab_1MW :
    anzeigepflichtig ⟨2026, 12, 30⟩ (.gasfoermig 999999 false) = some false ∧
    anzeigepflichtig ⟨2026, 12, 30⟩ (.gasfoermig 1000000 false) = some true ∧
    anzeigepflichtig ⟨2026, 12, 30⟩ (.gasfoermig 1000000 true) = some false := by
  decide

example : anzeigepflichtig ⟨2018, 8, 31⟩ (.gasfoermig 2000000 false) = none := by decide
example : anzeigepflichtig ⟨2018, 9, 1⟩ (.festOderFluessig 60000 0) = some true := by decide

/-- Beginn der geprüften Fassung des § 42. -/
def inkraft42 : Datum := ⟨2020, 12, 11⟩

/-- Liter brennbarer Flüssigkeit je Gefahrenkategorie in einer Lagerstätte. -/
structure Lagerstaette where
  kat1 : Nat
  kat2 : Nat
  kat3 : Nat
  kat4 : Nat
  deriving DecidableEq, Repr

/-- § 42 Abs 1: eine der vier Mengenschwellen ist überschritten (Kategorie 1: jede Menge). -/
def abs1Schwelle (s : Lagerstaette) : Bool :=
  decide (0 < s.kat1) || decide (100 < s.kat2) || decide (600 < s.kat3) || decide (1000 < s.kat4)

/-- § 42 Abs 2: mehr als 50 l der Kategorie 2 oder 3 zusammen mit mehr als 300 l der Kategorie 4. Liegen die Kategorien 2 und 3 nur gemeinsam über 50 l, lässt der Wortlaut („2 oder 3“) offen, ob zusammengerechnet wird. -/
def gemeinsamLagerung (s : Lagerstaette) : Wertung :=
  if 300 < s.kat4 then
    if 50 < s.kat2 ∨ 50 < s.kat3 then .ja
    else if 50 < s.kat2 + s.kat3 then .offen else .nein
  else .nein

/-- Umstände, bei denen der X. Abschnitt nicht greift. `mitFeuerungsanlage`: mit einer Feuerungsanlage verbunden, also keine Lagerstätte (§ 3 Z 24); `bundesGenehmigung`: genehmigungspflichtig nach Gewerbe- oder Abfallrecht des Bundes (§ 2 Abs 3 Satz 1); `anderesLandesrecht`: die Einhaltung des X. Abschnitts ist durch anderes Landesrecht sichergestellt (§ 2 Abs 3 Satz 2). -/
structure Ausnahmen where
  mitFeuerungsanlage : Bool
  bundesGenehmigung : Bool
  anderesLandesrecht : Bool
  deriving DecidableEq, Repr

/-- Keiner der Ausnahmegründe liegt vor. -/
def musterKeineAusnahme : Ausnahmen := ⟨false, false, false⟩

/-- § 42 Abs 1 und 2: Anzeige vor der Ausführung. `none` vor dem 11. Dezember 2020. -/
def lagerAnzeige (tag : Datum) (a : Ausnahmen) (s : Lagerstaette) : Option Wertung :=
  if Datum.lt tag inkraft42 then none
  else if a.mitFeuerungsanlage || a.bundesGenehmigung || a.anderesLandesrecht then some .nein
  else some (if abs1Schwelle s then .ja else gemeinsamLagerung s)

/-- § 42 Abs 2: 300 l Kategorie 4 reichen nicht („mehr als“), 301 l mit 51 l Kategorie 2 ja; 26 l Kategorie 2 und 26 l Kategorie 3 sind offen. -/
theorem ooelufteg_abs2_grenzen :
    gemeinsamLagerung ⟨0, 51, 0, 300⟩ = .nein ∧ gemeinsamLagerung ⟨0, 51, 0, 301⟩ = .ja ∧
    gemeinsamLagerung ⟨0, 0, 51, 301⟩ = .ja ∧ gemeinsamLagerung ⟨0, 50, 0, 301⟩ = .nein ∧
    gemeinsamLagerung ⟨0, 26, 26, 301⟩ = .offen := by
  decide

/-- § 42 Abs 1: Die Schwellen 100, 600 und 1.000 Liter sind „mehr als“, Kategorie 1 ist schon ab dem ersten Liter anzeigepflichtig. -/
theorem ooelufteg_abs1_grenzen :
    abs1Schwelle ⟨0, 100, 600, 1000⟩ = false ∧ abs1Schwelle ⟨1, 0, 0, 0⟩ = true ∧
    abs1Schwelle ⟨0, 101, 0, 0⟩ = true ∧ abs1Schwelle ⟨0, 0, 601, 0⟩ = true ∧
    abs1Schwelle ⟨0, 0, 0, 1001⟩ = true := by
  decide

/-- Frist, innerhalb der die Behörde eine angezeigte Lagerstätte untersagen kann. -/
inductive Lagerfrist where
  | achtWochen
  | dreiMonate
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Liegt die Menge einer Kategorie in einem der drei Bereiche des § 42 Abs 3 Z 1 bis 3? -/
def imBereich (s : Lagerstaette) : Bool :=
  decide (100 < s.kat2 ∧ s.kat2 ≤ 200) || decide (600 < s.kat3 ∧ s.kat3 ≤ 750) || decide (1000 < s.kat4 ∧ s.kat4 ≤ 5000)

/-- § 42 Abs 3: acht Wochen für eine Lagerstätte mit nur einer Kategorie im genannten Bereich; fällt keine Kategorie in einen Bereich, sind es drei Monate („alle anderen übrigen“). Liegt eine Menge im Bereich und es lagern weitere Kategorien, sagt der Text nicht, welche Menge zählt: offen. `keine` ohne Anzeigepflicht nach Abs 1 oder 2; ist die Anzeigepflicht nach Abs 2 offen, ist auch die Frist offen. Vorausgesetzt ist, dass keine Ausnahme nach § 2 Abs 3 oder § 3 Z 24 greift (siehe `lagerAnzeige`). -/
def lagerEntscheidungsfrist (s : Lagerstaette) : Lagerfrist :=
  if !abs1Schwelle s && gemeinsamLagerung s == .nein then .keine
  else if !abs1Schwelle s && gemeinsamLagerung s == .offen then .offen
  else if !imBereich s then .dreiMonate
  else if (if 0 < s.kat1 then 1 else 0) + (if 0 < s.kat2 then 1 else 0) + (if 0 < s.kat3 then 1 else 0)
      + (if 0 < s.kat4 then 1 else 0) = 1 then .achtWochen
  else .offen

/-- § 42 Abs 3: die oberen Grenzen 200, 750 und 5.000 Liter sind eingeschlossen („bis zu“). -/
theorem ooelufteg_abs3_grenzen :
    lagerEntscheidungsfrist ⟨0, 200, 0, 0⟩ = .achtWochen ∧ lagerEntscheidungsfrist ⟨0, 201, 0, 0⟩ = .dreiMonate ∧
    lagerEntscheidungsfrist ⟨0, 0, 750, 0⟩ = .achtWochen ∧ lagerEntscheidungsfrist ⟨0, 0, 751, 0⟩ = .dreiMonate ∧
    lagerEntscheidungsfrist ⟨0, 0, 0, 5000⟩ = .achtWochen ∧ lagerEntscheidungsfrist ⟨0, 0, 0, 5001⟩ = .dreiMonate ∧
    lagerEntscheidungsfrist ⟨5, 0, 0, 0⟩ = .dreiMonate ∧ lagerEntscheidungsfrist ⟨0, 150, 700, 0⟩ = .offen ∧
    lagerEntscheidungsfrist ⟨0, 80, 0, 400⟩ = .dreiMonate ∧ lagerEntscheidungsfrist ⟨0, 100, 0, 0⟩ = .keine ∧
    lagerEntscheidungsfrist ⟨0, 26, 26, 301⟩ = .offen := by
  decide

example : lagerAnzeige ⟨2026, 12, 30⟩ musterKeineAusnahme ⟨0, 101, 0, 0⟩ = some .ja := by decide
example : lagerAnzeige ⟨2020, 12, 10⟩ musterKeineAusnahme ⟨0, 101, 0, 0⟩ = none := by decide

end AustrianLawLean.OoeLuftEG.Bewilligung
