import AustrianLawLean.KrntHeizG.Verordnung

/-!
# Kärntner Heizungsanlagenverordnung (K-HeizVO): Emissionsgrenzwerte und Abgasverluste (§§ 9, 10, 11 und 11a Abs 5 und 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagenverordnung – K-HeizVO (Gesetzesnummer 20000402), Fassung vom
2. Jänner 2027: § 9 (`LKT40016445`), § 11 (`LKT40016447`), seit 1. Dezember 2019; § 11a (`LKT40016461`), seit 1. Februar 2022;
dazu § 10 K-HeizVO (`LKT40016446`) (Verweis auf die Feuerungsanlagen-Verordnung, nach § 23a die FAV 2019, BGBl. II Nr. 293/2019). Abgerufen am 2. Jänner 2027.

Zitate (wörtlich, Auszug):
* § 9 Abs 1: „Feuerungsanlagen mit einer Brennstoffwärmeleistung unter 100 kW dürfen je nach Art des Brennstoffes folgende Emissionsgrenzwerte und Abgasverluste nicht überschreiten“
* § 9 Abs 2: „Für Feuerungsanlagen, die mit nicht standardisierten biogenen Brennstoffen betrieben werden, gelten für die erstmalige Überprüfung folgende Grenzwerte“
* § 9 Abs 2, Fußnote: „Bei Teillastbetrieb kleiner 50 % der Nennwärmeleistung darf der Grenzwert um bis zu 50 % überschritten werden.“
* § 10 Abs 1: „Feuerungsanlagen mit einer Brennstoffwärmeleistung ab 100 kW dürfen die Emissionsgrenzwerte der Feuerungsanlagen-Verordnung – FAV nicht überschreiten.“
* § 11 Abs 1: „Blockheizkraftwerke mit einer Brennstoffwärmeleistung unter 1 MW dürfen je nach Art des Brennstoffes folgende Emissionsgrenzwerte nicht überschreiten“
* § 11 Abs 1, Fußnote: „Für mit Holzgas betriebene Blockheizkraftwerke gilt ein CO-Wert von 560 mg/m³.“
* § 11a Abs 5: „Die Behörde kann auf Antrag des Betreibers bestehende mittelgroße Feuerungsanlagen, die im gleitenden Durchschnitt über einen Zeitraum von fünf Jahren nicht mehr als 500 Betriebsstunden pro Jahr in Betrieb sind, von der Einhaltung der gesetzlich festgelegten Emissionsgrenzwerte befreien.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 9 und 11 gelten in der gelesenen Fassung seit 1. Dezember 2019. Die frühere Fassung (`LKT40016408`, `LKT40016410`, 1. April 2015
bis 30. November 2019) hatte andere Schwellen und Werte (§ 9 damals unter 50 kW Nennwärmeleistung); das Modell antwortet davor `none`.
§ 11a gilt in der gelesenen Fassung seit 1. Februar 2022; davor antwortet `befreiungMoeglich` `none`.

## Betriebsvorschriften des Bundes

§ 5a nimmt Anlagen unter Gewerbe-, Abfallwirtschafts- und Elektrizitätsrecht des Bundes aus, § 2 Abs 3 K-HeizG für seinen
6. Abschnitt auch solche unter Kesselrecht. Die Eingabe `bundesrecht` erfasst alle vier.

## Kundmachung nach dem gelesenen Text

LGBl Nr. 72/2026 (19. November 2026) ändert unter anderem das Kärntner Heizungsanlagengesetz, nach seinem Titel nicht die K-HeizVO. Sein
Text wurde nicht gelesen. Die am 2. Jänner 2027 abgerufene konsolidierte Fassung des Gesetzes weist noch keine Fassung daraus aus.

## Lesarten

* **Einheiten:** Leistungen in Kilowatt, Abgasverluste in Prozent, Konzentrationen in mg/m³ beim genannten Sauerstoffgehalt.
* **Warmwasserbereiter mit Gas unter 26 kW:** Die Spalte der Tabelle nennt „Warmwasserbereiter ab 26 kW Nennwärmeleistung“; was darunter
  gilt, sagt sie nicht: `nichtGeregelt` (von der Überprüfung sind sie nach § 14 Abs 1 Z 5 ausgenommen). Für flüssige und feste Brennstoffe
  unterscheidet die Tabelle nicht; dort gelten die Werte auch für Warmwasserbereiter.
* **Nicht standardisierte biogene Brennstoffe:** § 9 Abs 2 nennt Werte „für die erstmalige Überprüfung“. Für die wiederkehrende sagt er
  nichts: `offen`. Abs 2 steht in § 9 und gilt daher wie dieser unter 100 kW.
* **Messwerte:** Die Eingaben sind die nach § 15 Abs 3 und § 16 Abs 3 maßgeblichen Werte (gerundetes Messergebnis, Beurteilungswert,
  Halbstundenmittelwert unter Berücksichtigung der Messunsicherheit).
* **Entstickungsanlage:** Der Ammoniakwert steht am Ende des Abs 1 und wird nur unter 1 MW angewendet. Der Text nennt den
  stationären Verbrennungsmotor; die Eingabe `entstickung` meint nur diesen Fall, nicht die Gasturbine.

## Rechtsprechung

Keine Entscheidung gefunden (abgefragt am 2. Jänner 2027): Die Suchen nach ‚K-HeizVO‘ und ‚Heizungsanlagenverordnung‘ in den Rechtssätzen
und Entscheidungstexten von VwGH, LVwG und VfGH ergaben nichts; beim OGH wurden nur die Rechtssätze abgefragt, ebenfalls ohne Treffer.

## Befunde

* **Wiederkehrende Messung bei Stroh oder Hackschnitzeln aus Holzresten:** Für nicht standardisierte biogene Brennstoffe nennt § 9 Abs 2
  nur Werte für die erstmalige Überprüfung (`wiederkehrend_nicht_standardisiert_offen`).
* **Holzgas-Blockheizkraftwerke:** Der CO-Wert der Fußnote (560 mg/m³) ersetzt die Werte der Spalte in beiden Leistungsklassen unter 1 MW
  (`holzgas_co`).

## Nicht modelliert

* Die Emissionsgrenzwerte der Feuerungsanlagen-Verordnung (FAV 2019), auf die § 10 und § 11 Abs 2 verweisen.
* § 11a Abs 1 bis 4: Mischregel (Anlage 4), Überwachung, An- und Abfahrzeiten, Messanforderungen.
* Messunsicherheit, Rundung, Probenahmedauer und Normbedingungen (§§ 8, 15, 16); das Modell vergleicht die maßgeblichen Werte.
* Ob eine Anlage unter eine Ausnahme nach § 5a fällt, ist Tatsache und Eingabe (`bundesrecht`).

@nicht-modelliert 20000402/p8: Mittelwerte, Normbedingungen und Sauerstoffbezug; Messtechnik ohne eigene Rechtsfolge.
@nicht-modelliert 20000402/p10/abs2: wechselnde Brennstoffe nach den Werten der FAV 2019.
@nicht-modelliert 20000402/p11a/abs1: Mischregel nach Anlage 4.
@nicht-modelliert 20000402/p11a/abs2: Überwachung bei mehreren Brennstoffen.
@nicht-modelliert 20000402/p11a/abs3: An- und Abfahrzeiten und Meldung bei Nichteinhaltung; ohne Zahl und Frist.
@nicht-modelliert 20000402/p11a/abs4: Messanforderungen der FAV 2019.
-/

-- Modultabelle: §§ 9 bis 11 und 11a Abs 5 und 6 K-HeizVO (Emissionsgrenzwerte und Abgasverluste für Heizkessel und Blockheizkraftwerke, Befreiung bei wenigen Betriebsstunden) | `kessel_werte`, `bhkw_werte`, `befreiung_grenze`

namespace AustrianLawLean.KrntHeizG.Grenzwerte

open AustrianLawLean.Grundlagen
open AustrianLawLean.KrntHeizG.Begriffe

/-- Brennstoffklasse der Tabellen des § 9. -/
inductive Stoff where
  /-- Fester standardisierter biogener Brennstoff (Stückholz, Hackgut, Pellets). -/
  | biogenFest
  /-- Fester fossiler Brennstoff (Kohle, Koks, Torf). -/
  | fossilFest
  /-- Flüssiger Brennstoff (Heizöl). -/
  | fluessig
  /-- Gasförmiger Brennstoff (Erdgas, Flüssiggas). -/
  | gas
  /-- Nicht standardisierter biogener fester Brennstoff (§ 9 Abs 2). -/
  | nsBiogenFest
  /-- Nicht standardisierter biogener flüssiger Brennstoff (§ 9 Abs 2). -/
  | nsBiogenFluessig
  /-- Nicht standardisierter biogener gasförmiger Brennstoff (§ 9 Abs 2). -/
  | nsBiogenGas
  deriving DecidableEq, Repr

/-- Grenzwerte einer Tabellenspalte. `none` bei einem Parameter: Er ist nicht begrenzt. -/
structure Werte where
  /-- Höchster Abgasverlust in Prozent. -/
  abgasverlust : Option Nat
  /-- Kohlenstoffmonoxid, mg/m³. -/
  co : Nat
  /-- Rußzahl. -/
  russzahl : Option Nat
  /-- Staub, mg/m³. -/
  staub : Option Nat
  /-- Organisch gebundener Kohlenstoff (OGC), mg/m³. -/
  ogc : Option Nat
  /-- Stickoxide, mg/m³. -/
  nox : Option Nat
  /-- Schwefeldioxid, mg/m³. -/
  so2 : Option Nat
  /-- Sauerstoffgehalt in Prozent, auf den die Werte bezogen sind. -/
  sauerstoff : Nat
  deriving DecidableEq, Repr

/-- Antwort des § 9 für eine Feuerungsanlage. -/
inductive Antwort where
  /-- Betriebsvorschriften des Bundes: Der Abschnitt gilt nicht (§ 5a). -/
  | abschnittGiltNicht
  /-- Ab 100 kW Brennstoffwärmeleistung: die Werte der Feuerungsanlagen-Verordnung (§ 10 Abs 1). -/
  | fav
  /-- Die Tabelle nennt für diesen Fall nichts. -/
  | nichtGeregelt
  /-- Ob und welche Werte gelten, sagt der Wortlaut nicht. -/
  | offen
  /-- Die Werte des § 9. -/
  | werte (w : Werte)
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 1: feste standardisierte Brennstoffe (Sauerstoff 6 %). -/
def festWerte (biogen automatisch : Bool) : Werte :=
  { abgasverlust := some (if automatisch then 19 else 20)
    co := if automatisch then (if biogen then 1800 else 1500) else (if biogen then 4500 else 3500)
    russzahl := none, staub := none, ogc := none, nox := none, so2 := none, sauerstoff := 6 }

/-- § 9 Abs 1 Z 2: flüssige Brennstoffe (Sauerstoff 3 %); die Rußzahl gilt nicht für Ölbrennwertgeräte. -/
def fluessigWerte (oelBrennwert : Bool) : Werte :=
  { abgasverlust := some 10, co := 100, russzahl := if oelBrennwert then none else some 1
    staub := none, ogc := none, nox := none, so2 := none, sauerstoff := 3 }

/-- § 9 Abs 1 Z 3: gasförmige Brennstoffe (Sauerstoff 3 %), Feuerungsanlagen oder Warmwasserbereiter ab 26 kW. -/
def gasWerte (warmwasserbereiter : Bool) : Werte :=
  { abgasverlust := some (if warmwasserbereiter then 14 else 10), co := if warmwasserbereiter then 200 else 100
    russzahl := none, staub := none, ogc := none, nox := none, so2 := none, sauerstoff := 3 }

/-- § 9 Abs 2: nicht standardisierte biogene Brennstoffe bei der erstmaligen Überprüfung. `teillast`: Betrieb unter 50 % der
Nennwärmeleistung (nur für feste Brennstoffe genannt: CO um bis zu 50 % höher). -/
def nichtStandardisiertWerte (s : Stoff) (teillast : Bool) : Werte :=
  if s = .nsBiogenFest then
    { abgasverlust := some 19, co := if teillast then 1200 else 800, russzahl := none, staub := some 150, ogc := some 50
      nox := some 500, so2 := none, sauerstoff := 11 }
  else if s = .nsBiogenFluessig then
    { abgasverlust := some 10, co := 100, russzahl := some 1, staub := none, ogc := none, nox := some 450, so2 := some 170
      sauerstoff := 3 }
  else
    { abgasverlust := some 10, co := 100, russzahl := none, staub := none, ogc := none, nox := some 200, so2 := some 350
      sauerstoff := 3 }

/-- Merkmale einer Feuerungsanlage bei der Messung. Alle Felder sind Tatsachen. -/
structure Anlage where
  /-- Brennstoffwärmeleistung in kW. -/
  brennstoffwaerme : Nat
  /-- Nennwärmeleistung in kW. -/
  nennwaerme : Nat
  /-- Brennstoff. -/
  stoff : Stoff
  /-- Warmwasserbereiter (statt Heizkessel). -/
  warmwasserbereiter : Bool
  /-- Automatisch beschickt (bei festen Brennstoffen). -/
  automatisch : Bool
  /-- Ölbrennwertgerät. -/
  oelBrennwert : Bool
  /-- Betrieb unter 50 % der Nennwärmeleistung. -/
  teillast : Bool
  /-- Erstmalige Überprüfung (statt einer wiederkehrenden). -/
  erstmalig : Bool
  /-- Betriebsvorschriften des Bundes nach Gewerbe-, Abfallwirtschafts- oder Elektrizitätsrecht (§ 5a) oder Kesselrecht (§ 2 Abs 3
  K-HeizG). -/
  bundesrecht : Bool
  deriving DecidableEq, Repr

/-- §§ 9 und 10: die Grenzwerte einer Feuerungsanlage am Tag `tag`; `none` vor dem 1. Dezember 2019.
@key 20000402/p9/abs1
@key 20000402/p9/abs2
@key 20000402/p10/abs1 -/
def grenzwerte (tag : Datum) (a : Anlage) : Option Antwort :=
  if Datum.lt tag Verordnung.giltAb then none else
  some (if a.bundesrecht then .abschnittGiltNicht
    else if 100 ≤ a.brennstoffwaerme then .fav
    else match a.stoff with
      | .biogenFest => .werte (festWerte true a.automatisch)
      | .fossilFest => .werte (festWerte false a.automatisch)
      | .fluessig => .werte (fluessigWerte a.oelBrennwert)
      | .gas =>
        if a.warmwasserbereiter && decide (a.nennwaerme < 26) then .nichtGeregelt
        else .werte (gasWerte a.warmwasserbereiter)
      | s => if a.erstmalig then .werte (nichtStandardisiertWerte s a.teillast) else .offen)

/-- Messergebnis einer Feuerungsanlage, in den Einheiten der Tabellen. -/
structure Messung where
  /-- Abgasverlust in Prozent. -/
  abgasverlust : Nat
  /-- CO, mg/m³. -/
  co : Nat
  deriving DecidableEq, Repr

/-- § 9: Abgasverlust und CO „nicht überschreiten“: Der Wert selbst ist noch zulässig.
@key 20000402/p9/abs1 -/
def verlustUndCoEingehalten (w : Werte) (m : Messung) : Bool :=
  decide (m.co ≤ w.co) && (match w.abgasverlust with | some v => decide (m.abgasverlust ≤ v) | none => true)

/-! ## Blockheizkraftwerke (§ 11) -/

/-- Kraftstoff eines Blockheizkraftwerks. -/
inductive Kraftstoff where
  | fluessig
  | erdgasFluessiggas
  | biogas
  | holzgas
  deriving DecidableEq, Repr

/-- Grenzwerte eines Blockheizkraftwerks (Sauerstoff 15 %). `none`: kein Wert. -/
structure BhkwWerte where
  boschzahl : Option Nat
  staub : Option Nat
  co : Nat
  nox : Option Nat
  nmhc : Option Nat
  /-- Ammoniak bei Betrieb mit Entstickungsanlage, mg/m³. -/
  ammoniak : Option Nat
  /-- Daneben gelten die Werte der Feuerungsanlagen-Verordnung für Motoren und Gasturbinen (§ 11 Abs 2). -/
  nebenFav : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Werte unter 1 MW Brennstoffwärmeleistung; `klein` heißt unter 0,25 MW.
@key 20000402/p11/abs1 -/
def bhkwUnter1MW (k : Kraftstoff) (klein entstickung : Bool) : BhkwWerte :=
  let nh3 : Option Nat := if entstickung then some 10 else none
  match k with
  | .fluessig =>
    { boschzahl := if klein then some 3 else none, staub := if klein then none else some 20, co := if klein then 245 else 95
      nox := some (if klein then 450 else 150), nmhc := none, ammoniak := nh3, nebenFav := false }
  | .erdgasFluessiggas =>
    { boschzahl := none, staub := none, co := 75, nox := some 95, nmhc := some 60, ammoniak := nh3, nebenFav := false }
  | .biogas =>
    { boschzahl := none, staub := none, co := if klein then 375 else 250, nox := some (if klein then 375 else 200)
      nmhc := if klein then none else some 56, ammoniak := nh3, nebenFav := false }
  | .holzgas =>
    { boschzahl := none, staub := none, co := 560, nox := some (if klein then 375 else 200)
      nmhc := if klein then none else some 56, ammoniak := nh3, nebenFav := false }

/-- § 11 Abs 2: Werte ab 1 MW Brennstoffwärmeleistung, neben denen der Feuerungsanlagen-Verordnung.
@key 20000402/p11/abs2 -/
def bhkwAb1MW (k : Kraftstoff) : BhkwWerte :=
  let co : Nat := match k with | .fluessig => 100 | .erdgasFluessiggas => 120 | .biogas => 250 | .holzgas => 250
  let nmhc : Option Nat := match k with | .fluessig => none | .erdgasFluessiggas => some 20 | .biogas => some 20 | .holzgas => some 20
  { boschzahl := none, staub := none, co := co, nox := none, nmhc := nmhc, ammoniak := none, nebenFav := true }

/-- § 11: die Grenzwerte eines Blockheizkraftwerks am Tag `tag` (Brennstoffwärmeleistung in kW); `none` vor dem 1. Dezember 2019
und bei Betriebsvorschriften des Bundes (§ 5a, dann gilt der Abschnitt nicht).
@key 20000402/p11/abs1
@key 20000402/p11/abs2 -/
def bhkwGrenzwerte (tag : Datum) (bundesrecht : Bool) (k : Kraftstoff) (brennstoffwaerme : Nat) (entstickung : Bool) :
    Option BhkwWerte :=
  if Datum.lt tag Verordnung.giltAb || bundesrecht then none else
  some (if brennstoffwaerme < 1000 then bhkwUnter1MW k (decide (brennstoffwaerme < 250)) entstickung else bhkwAb1MW k)

/-! ## Befreiung bei wenigen Betriebsstunden (§ 11a Abs 5 und 6) -/

/-- Seit wann § 11a in der gelesenen Fassung gilt. -/
def giltAb11a : Datum := ⟨2022, 2, 1⟩

/-- § 11a Abs 5 und 6: Darf die Behörde eine mittelgroße Feuerungsanlage auf Antrag befreien? `bestehend`: bestehende Anlage (fünf
Jahre), sonst neue (drei Jahre); `stunden`: Betriebsstunden der Jahre des Zeitraums. Der gleitende Durchschnitt darf 500 Stunden
nicht übersteigen. `none`: vor dem 1. Februar 2022, keine mittelgroße Anlage, oder die Zahl der Jahre passt nicht. Die Behörde
„kann“ befreien; ob sie es tut, ist nicht entschieden. Auch `none` bei Betriebsvorschriften des Bundes (§ 5a).
@key 20000402/p11a/abs5
@key 20000402/p11a/abs6 Gilt für Feuerungsanlagen, nicht für Blockheizkraftwerke. -/
def befreiungMoeglich (tag : Datum) (bundesrecht : Bool) (brennstoffwaerme : Nat) (bestehend : Bool) (stunden : List Nat) : Option Bool :=
  if bundesrecht || Datum.lt tag giltAb11a || !mittelgross brennstoffwaerme || stunden.length != (if bestehend then 5 else 3) then none else
  some (decide (stunden.foldl (· + ·) 0 ≤ 500 * stunden.length))

/-- § 11a Abs 5 und 6, jeweils Satz 2: Staubwert in mg/Nm³, der bei festen Brennstoffen auch nach der Befreiung gilt.
@key 20000402/p11a/abs5
@key 20000402/p11a/abs6 -/
def staubTrotzBefreiung (bestehend festeBrennstoffe : Bool) : Option Nat :=
  if festeBrennstoffe then some (if bestehend then 200 else 100) else none

/-! ## Sätze -/

/-- Muster: automatisch beschickter Pelletkessel mit 30 kW Brennstoffwärmeleistung, wiederkehrende Messung. -/
def musterPellet : Anlage :=
  { brennstoffwaerme := 30, nennwaerme := 28, stoff := .biogenFest, warmwasserbereiter := false, automatisch := true
    oelBrennwert := false, teillast := false, erstmalig := false, bundesrecht := false }

/-- Die Werte der Tabellen an Beispielen: Pellets automatisch CO 1800 und Verlust 19 %, händisch 4500 und 20 %, Kohle händisch 3500,
Heizöl CO 100 mit Rußzahl 1 (Brennwertgerät ohne), Gas 10 % und 100, Warmwasserbereiter 14 % und 200. -/
theorem kessel_werte :
    grenzwerte ⟨2027, 3, 1⟩ musterPellet = some (.werte (festWerte true true)) ∧
      (festWerte true true).co = 1800 ∧ (festWerte true true).abgasverlust = some 19 ∧
      (festWerte true false).co = 4500 ∧ (festWerte true false).abgasverlust = some 20 ∧
      (festWerte false false).co = 3500 ∧ (festWerte false true).co = 1500 ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .fluessig } = some (.werte (fluessigWerte false)) ∧
      (fluessigWerte false).russzahl = some 1 ∧ (fluessigWerte true).russzahl = none ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .gas } = some (.werte (gasWerte false)) ∧
      (gasWerte false).co = 100 ∧ (gasWerte true).co = 200 ∧ (gasWerte true).abgasverlust = some 14 := by
  decide +kernel

/-- Grenzen: 99 kW noch § 9, 100 kW die Feuerungsanlagen-Verordnung; Gas-Warmwasserbereiter mit 25 kW nicht geregelt, mit 26 kW
14 %; Betriebsvorschriften des Bundes; vor dem 1. Dezember 2019 keine Antwort. -/
theorem kessel_grenzen :
    grenzwerte ⟨2027, 3, 1⟩ { musterPellet with brennstoffwaerme := 99 } = some (.werte (festWerte true true)) ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with brennstoffwaerme := 100 } = some .fav ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .gas, warmwasserbereiter := true, nennwaerme := 25 }
        = some .nichtGeregelt ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .gas, warmwasserbereiter := true, nennwaerme := 26 }
        = some (.werte (gasWerte true)) ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with bundesrecht := true } = some .abschnittGiltNicht ∧
      grenzwerte ⟨2019, 11, 30⟩ musterPellet = none ∧ grenzwerte ⟨2019, 12, 1⟩ musterPellet = some (.werte (festWerte true true)) := by
  decide +kernel

/-- Nicht standardisierte biogene Brennstoffe: bei der ersten Überprüfung Staub 150, CO 800 (in Teillast 1200), bei der
wiederkehrenden sagt § 9 Abs 2 nichts. -/
theorem wiederkehrend_nicht_standardisiert_offen :
    grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .nsBiogenFest } = some .offen ∧
      grenzwerte ⟨2027, 3, 1⟩ { musterPellet with stoff := .nsBiogenFest, erstmalig := true }
        = some (.werte (nichtStandardisiertWerte .nsBiogenFest false)) ∧
      (nichtStandardisiertWerte .nsBiogenFest false).co = 800 ∧ (nichtStandardisiertWerte .nsBiogenFest true).co = 1200 ∧
      (nichtStandardisiertWerte .nsBiogenFest false).staub = some 150 ∧
      (nichtStandardisiertWerte .nsBiogenFluessig false).so2 = some 170 ∧
      (nichtStandardisiertWerte .nsBiogenGas false).so2 = some 350 ∧
      (nichtStandardisiertWerte .nsBiogenGas false).nox = some 200 := by
  decide +kernel

/-- „Nicht überschreiten“: 1800 mg/m³ und 19 % Abgasverlust sind beim automatisch beschickten Pelletkessel noch in Ordnung,
1801 oder 20 % nicht mehr. -/
theorem pellet_grenzwert :
    verlustUndCoEingehalten (festWerte true true) ⟨19, 1800⟩ = true ∧
      verlustUndCoEingehalten (festWerte true true) ⟨19, 1801⟩ = false ∧
      verlustUndCoEingehalten (festWerte true true) ⟨20, 1800⟩ = false := by
  decide

/-- Blockheizkraftwerke an der Schwelle 0,25 MW und 1 MW: Flüssigkraftstoff CO 245 bzw. 95, ab 1 MW 100 neben der
Feuerungsanlagen-Verordnung; Erdgas 75 und ab 1 MW 120. -/
theorem bhkw_werte :
    (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .fluessig 249 false).map (·.co) = some 245 ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .fluessig 250 false).map (·.co) = some 95 ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .fluessig 250 false).map (·.staub) = some (some 20) ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .fluessig 999 false).map (·.co) = some 95 ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .fluessig 1000 false).map (fun w => (w.co, w.nebenFav)) = some (100, true) ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .erdgasFluessiggas 999 true).map (fun w => (w.co, w.nox, w.nmhc, w.ammoniak))
        = some (75, some 95, some 60, some 10) ∧
      (bhkwGrenzwerte ⟨2027, 3, 1⟩ false .erdgasFluessiggas 1000 true).map (fun w => (w.co, w.ammoniak)) = some (120, none) ∧
      bhkwGrenzwerte ⟨2027, 3, 1⟩ true .fluessig 100 false = none ∧ bhkwGrenzwerte ⟨2019, 11, 30⟩ false .fluessig 100 false = none := by
  decide +kernel

/-- Biogas und Holzgas: CO 375 oder 250 für Biogas, 560 für Holzgas in beiden Leistungsklassen; NMHC erst ab 0,25 MW (56). -/
theorem holzgas_co :
    (bhkwUnter1MW .biogas true false).co = 375 ∧ (bhkwUnter1MW .biogas false false).co = 250 ∧
      (bhkwUnter1MW .holzgas true false).co = 560 ∧ (bhkwUnter1MW .holzgas false false).co = 560 ∧
      (bhkwUnter1MW .biogas true false).nmhc = none ∧ (bhkwUnter1MW .biogas false false).nmhc = some 56 ∧
      (bhkwUnter1MW .holzgas false false).nox = some 200 ∧ (bhkwAb1MW .holzgas).co = 250 := by
  decide

/-- Befreiung: Bei einer bestehenden Anlage zählen fünf Jahre, zusammen höchstens 2500 Stunden; bei einer neuen drei Jahre,
zusammen höchstens 1500. Der Staubwert bleibt bei festen Brennstoffen 200 bzw. 100 mg/Nm³. -/
theorem befreiung_grenze :
    befreiungMoeglich ⟨2027, 3, 1⟩ false 2000 true [900, 400, 400, 400, 400] = some true ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ false 2000 true [901, 400, 400, 400, 400] = some false ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ false 2000 false [500, 500, 500] = some true ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ false 2000 false [500, 500, 501] = some false ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ false 999 false [1, 1, 1] = none ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ false 2000 false [1, 1, 1, 1, 1] = none ∧
      befreiungMoeglich ⟨2022, 1, 31⟩ false 2000 false [1, 1, 1] = none ∧
      befreiungMoeglich ⟨2027, 3, 1⟩ true 2000 false [1, 1, 1] = none ∧
      staubTrotzBefreiung true true = some 200 ∧ staubTrotzBefreiung false true = some 100 ∧
      staubTrotzBefreiung true false = none := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Grenzwerte
