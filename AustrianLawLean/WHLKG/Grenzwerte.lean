import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Abgasgrenzwerte im Betrieb (§§ 15 bis 18, § 22 Abs 3)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 16 (`LWI40010917`), § 17 (`LWI40010918`),
§ 18 (`LWI40010919`), § 22 (`LWI40010923`), alle seit 5. Juni 2016 in dieser Fassung.

Zitate (wörtlich, gekürzt mit […]):
* **§ 16 Abs 1** (`LWI40010917`): „Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW dürfen je nach Art des Brennstoffes
  folgende Emissionsgrenzwerte und Abgasverluste nicht überschreiten:“
* **§ 16 Abs 2** (`LWI40010917`): „Für Feuerungsanlagen, die mit nicht standardisierten biogenen Brennstoffen betrieben werden,
  gelten für die erstmalige Überprüfung folgende Grenzwerte:“ […] „Bei Teillastbetrieb kleiner 50 % der Nennwärmeleistung darf der
  Grenzwert um bis zu 50 % überschritten werden.“
* **§ 17** (`LWI40010918`): „Solange und insoweit die FAV keine Vorgaben für Emissionsgrenzwerte und Abgasverluste für
  Feuerungsanlagen enthält, die mit biogenen Brennstoffen betrieben werden, gelten die Grenzwerte gemäß § 16 mit folgenden
  Abweichungen:“
* **§ 18 Abs 1** (`LWI40010919`): „Für mit Holzgas betriebene Blockheizkraftwerke gilt ein Wert von 1.500 mg/m³.“
* **§ 18 Abs 2** (`LWI40010919`): „Blockheizkraftwerke, die nur als Ausfallreserve dienen oder nachweislich nicht mehr als
  250 Stunden pro Jahr in Betrieb sind.“
* **§ 22 Abs 3** (`LWI40010923`): „Der Emissionsgrenzwert gilt als eingehalten, wenn unter Berücksichtigung der Fehlergrenze des
  Messverfahrens keiner der Halbstundenmittelwerte den maßgeblichen Emissionsgrenzwert überschreitet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Werte gelten seit dem 5. Juni 2016. Die Tabellenfunktionen beschreiben diese Fassung; `amStichtag` liefert für eine
Messung davor `nichtErfasst`.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: VwGH (Norm ‚WHLKG‘, Norm ‚WHeizG‘, Volltext), LVwG (Norm ‚WHLKG‘, Volltext), VfGH (Norm
‚WHLKG‘): jeweils keine Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **§ 16 Abs 1, „über 15 kW“.** Die Zeilen lauten „NOx Einzelöfen, Warmwasserbereiter über 15 kW“ und „NOx alle übrigen über
  15 kW“. Für Kessel und Warmwasserbereiter bis 15 kW nennt die Tabelle damit keinen NOx-Wert. Ob „über 15 kW“ auch die
  Einzelöfen einschränkt, lässt der Satzbau offen: Für Einzelöfen bis 15 kW ist das Ergebnis `offen`.
* **§ 16 Abs 2 und Abs 1.** Abs 2 gilt „für die erstmalige Überprüfung“; für wiederkehrende Überprüfungen unter 50 kW führt
  das Modell die Tabelle des Abs 1 nach dem Aggregatzustand des Brennstoffs an (Gegenschluss aus § 17 Z 1, der Abs 2 erst ab
  50 kW auf die umfassende wiederkehrende Überprüfung erstreckt).
* **§ 17 Z 2.** Der Zuschlag von 50 % bei Teillast gilt ab 50 kW nur bis 100 kW.

## Befunde

* Nach § 16 Abs 1 darf ein Gasgerät unter 50 kW 100 mg CO je m³ nicht überschreiten, ein Warmwasserbereiter das Doppelte
  (`gas_co_warmwasser_doppelt`).
* Ob ein Einzelofen bis 15 kW eine NOx-Grenze hat, sagt die Tabelle nicht eindeutig (`einzelofen_15kw_offen`).

## Nicht modelliert

* Die Bezugsbedingungen (Sauerstoffgehalt, Normzustand, § 15) und das Messverfahren samt Fehlergrenze: Die Messwerte sind
  bereits darauf umgerechnet und um die Fehlergrenze bereinigt.
* Die Feuerungsanlagen-Verordnung (FAV), die § 17 ab 50 kW anwendet: Ergebnis `.fav`.
* § 22 Abs 1 (Zeitabstände, siehe `Heizanlagen`).
* § 19 (zulässige Brennstoffe), § 23 (einfache Überprüfung, siehe `Heizanlagen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16 bis 18, § 22 Abs 3 WHLKG 2015 | `gas_co_warmwasser_doppelt`, `einzelofen_15kw_offen`, `bhkw_oel_nox_sinkt`

namespace AustrianLawLean.WHLKG.Grenzwerte

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die gemessene Größe: Abgasverlust in Prozent, Rußzahl bzw. Boschzahl als Zahl, die übrigen in mg/m³. -/
inductive Groesse where
  | abgasverlust
  | russzahl
  | co
  | nox
  | staub
  | ogc
  | so2
  | boschzahl
  | nmhc
  deriving DecidableEq, Repr

/-- Was eine Vorschrift zu einer Größe sagt. -/
inductive Grenze where
  /-- Der Wert darf nicht überschritten werden. -/
  | hoechstens (wert : Nat)
  /-- Die Tabelle nennt für diese Größe keinen Wert. -/
  | keine
  /-- Der Wortlaut lässt offen, ob ein Wert gilt. -/
  | offen
  /-- § 17: Es gilt die Feuerungsanlagen-Verordnung des Bundes (nicht modelliert). -/
  | fav
  /-- Die Vorschrift erfasst die Anlage nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Hält ein gemessener Wert die Grenze ein? Ohne Wert in der Tabelle steht diese Vorschrift nicht im Weg. -/
def Grenze.eingehalten (g : Grenze) (messwert : Nat) : Wertung :=
  match g with
  | .hoechstens w => if messwert ≤ w then .ja else .nein
  | .keine => .ja
  | _ => .offen

/-- Art des Brennstoffs nach den drei Ziffern des § 16. -/
inductive Aggregat where
  | festHaendisch
  | festAutomatisch
  | fluessig
  | gas
  deriving DecidableEq, Repr

/-- Die Geräte, die die Zeilen des § 16 unterscheiden. -/
inductive Geraet where
  | einzelofen
  | warmwasserbereiter
  /-- Alle übrigen Feuerungsanlagen, etwa Heizkessel. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 16 Abs 1, NOx: die beiden Zeilen „über 15 kW“. `hoch` ist der Wert für Einzelöfen und Warmwasserbereiter, `niedrig` der für alle
übrigen. -/
def noxZeile (g : Geraet) (leistungW hoch niedrig : Nat) : Grenze :=
  if 15000 < leistungW then
    (match g with
    | .uebrige => .hoechstens niedrig
    | _ => .hoechstens hoch)
  else
    (match g with
    | .einzelofen => .offen
    | _ => .keine)

/-- Die Tabelle des § 16 Abs 1 ohne die Leistungsschwelle von 50 kW; § 17 wendet sie ab 50 kW für biogene Brennstoffe an. -/
def abs1Tabelle (a : Aggregat) (g : Geraet) (leistungW : Nat) (q : Groesse) : Grenze :=
  match a, q with
  | .festHaendisch, .abgasverlust => .hoechstens 20
  | .festAutomatisch, .abgasverlust => .hoechstens 19
  | .festHaendisch, .co => .hoechstens 3500
  | .festAutomatisch, .co => .hoechstens 1500
  | .festHaendisch, .nox => noxZeile g leistungW 900 600
  | .festAutomatisch, .nox => noxZeile g leistungW 900 600
  | .fluessig, .abgasverlust => .hoechstens 10
  | .fluessig, .russzahl => .hoechstens 1
  | .fluessig, .co => .hoechstens 100
  | .fluessig, .nox => noxZeile g leistungW 400 150
  | .gas, .abgasverlust => .hoechstens (if g = .warmwasserbereiter then 14 else 10)
  | .gas, .co => .hoechstens (if g = .warmwasserbereiter then 200 else 100)
  | .gas, .nox => noxZeile g leistungW 300 120
  | _, _ => .keine

/-- § 16 Abs 1: Grenzwerte für Feuerungsanlagen unter 50 kW Nennwärmeleistung; ab 50 kW `nichtErfasst` (§ 17).
@key 20000505/p16/abs1 -/
def klein (a : Aggregat) (g : Geraet) (leistungW : Nat) (q : Groesse) : Grenze :=
  if 50000 ≤ leistungW then .nichtErfasst else abs1Tabelle a g leistungW q

/-- § 16 Abs 2 Z 1 bis 3: die Tabellen für nicht standardisierte biogene Brennstoffe, ohne den Teillastzuschlag. -/
def biogenTabelle (a : Aggregat) (q : Groesse) : Grenze :=
  match a, q with
  | .festHaendisch, .abgasverlust => .hoechstens 19
  | .festAutomatisch, .abgasverlust => .hoechstens 19
  | .festHaendisch, .staub => .hoechstens 150
  | .festAutomatisch, .staub => .hoechstens 150
  | .festHaendisch, .co => .hoechstens 800
  | .festAutomatisch, .co => .hoechstens 800
  | .festHaendisch, .ogc => .hoechstens 50
  | .festAutomatisch, .ogc => .hoechstens 50
  | .festHaendisch, .nox => .hoechstens 500
  | .festAutomatisch, .nox => .hoechstens 500
  | .fluessig, .abgasverlust => .hoechstens 10
  | .fluessig, .russzahl => .hoechstens 1
  | .fluessig, .co => .hoechstens 100
  | .fluessig, .nox => .hoechstens 450
  | .fluessig, .so2 => .hoechstens 170
  | .gas, .abgasverlust => .hoechstens 10
  | .gas, .co => .hoechstens 100
  | .gas, .nox => .hoechstens 200
  | .gas, .so2 => .hoechstens 350
  | _, _ => .keine

/-- Ist `a` ein fester Brennstoff? -/
def Aggregat.fest : Aggregat → Bool
  | .festHaendisch => true
  | .festAutomatisch => true
  | _ => false

/-- § 16 Abs 2 Z 1: Bei Teillast unter 50 % der Nennwärmeleistung darf der CO-Wert für feste biogene Brennstoffe um bis zu 50 %
überschritten werden. -/
def mitTeillast (a : Aggregat) (teillastUnterHalb : Bool) (q : Groesse) (g : Grenze) : Grenze :=
  match g with
  | .hoechstens w => if a.fest && teillastUnterHalb && q == .co then .hoechstens (w + w / 2) else .hoechstens w
  | g => g

/-- § 16 Abs 2: Grenzwerte unter 50 kW bei der erstmaligen Überprüfung einer mit nicht standardisierten biogenen Brennstoffen betriebenen
Anlage.
@key 20000505/p16/abs2 -/
def kleinBiogenErst (a : Aggregat) (teillastUnterHalb : Bool) (leistungW : Nat) (q : Groesse) : Grenze :=
  if 50000 ≤ leistungW then .nichtErfasst else mitTeillast a teillastUnterHalb q (biogenTabelle a q)

/-- Der Anlass der Überprüfung: § 16 Abs 2 gilt für die erstmalige, § 17 Z 1 erstreckt ihn auf die umfassende wiederkehrende. -/
inductive Anlass where
  | erstmalig
  | umfassendWiederkehrend
  | einfachWiederkehrend
  deriving DecidableEq, Repr

/-- Die Anlage ab 50 kW, für die § 17 gefragt wird. -/
structure Gross where
  aggregat : Aggregat
  leistungW : Nat
  /-- Brennstoffwärmeleistung in kW. -/
  brennstoffKw : Nat
  biogen : Bool
  /-- Standardisierter biogener Brennstoff (§ 2 Z 48); § 16 Abs 2 erfasst nur nicht standardisierte (Z 39). -/
  standardisiert : Bool
  anlass : Anlass
  geraet : Geraet
  teillastUnterHalb : Bool
  /-- Enthält die FAV für diese Größe eine Vorgabe für die mit diesem biogenen Brennstoff betriebene Anlage? -/
  favRegelt : Wertung := .offen
  deriving Repr

/-- § 17 Z 4: die Werte für flüssige biogene Brennstoffe über 3 MW Brennstoffwärmeleistung. -/
def fluessigUeber3MW : Groesse → Grenze
  | .russzahl => .hoechstens 1
  | .staub => .hoechstens 50
  | .co => .hoechstens 80
  | .nox => .hoechstens 350
  | .so2 => .hoechstens 170
  | _ => .keine

/-- § 17: Grenzwerte ab 50 kW. Für nicht biogene Brennstoffe gilt die FAV; für biogene, soweit die FAV nichts vorgibt, § 16 mit den
Abweichungen der Z 1 bis 4: Abs 2 für nicht standardisierte Brennstoffe bei erstmaliger und umfassender wiederkehrender Überprüfung
(Z 1), sonst die Tabelle des Abs 1. Für flüssige biogene Brennstoffe über 3 MW ersetzt Z 4 die Werte des Abs 2 Z 2; wo Abs 2 nicht
anzuwenden ist, lässt der Text offen, ob Z 4 gilt. Ab 1 MW Brennstoffwärmeleistung gilt daneben § 18a.
@key 20000505/p17 -/
def gross (l : Gross) (q : Groesse) : Grenze :=
  if l.leistungW < 50000 then .nichtErfasst
  else if !l.biogen then .fav
  else match l.favRegelt with
    | .ja => .fav
    | .offen => .offen
    | .nein =>
      let abs2 := !l.standardisiert && l.anlass != .einfachWiederkehrend
      if l.aggregat == .fluessig && decide (3000 < l.brennstoffKw) then (if abs2 then fluessigUeber3MW q else .offen)
      else if !abs2 then abs1Tabelle l.aggregat l.geraet l.leistungW q
      else if l.aggregat == .fluessig && q == .abgasverlust && decide (2000 < l.brennstoffKw) then .keine
      else mitTeillast l.aggregat (l.teillastUnterHalb && decide (l.leistungW ≤ 100000)) q (biogenTabelle l.aggregat q)

/-! ## Blockheizkraftwerke (§ 18) -/

/-- Die Brennstoffgruppen des § 18 Abs 1. -/
inductive Kraftstoff where
  /-- Z 1: Heizöl Extra Leicht, Dieselkraftstoff, Biodiesel, Pflanzenöle. -/
  | oel
  /-- Z 2: Erdgas, Flüssiggas. -/
  | erdgas
  /-- Z 3: Biogas, Klärgas, Deponiegas. -/
  | biogas
  /-- Z 3: Holzgas. -/
  | holzgas
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Grenzwerte nach Brennstoffwärmeleistung in kW (0,25 MW sind 250 kW).
@key 20000505/p18/abs1 -/
def bhkwTabelle (k : Kraftstoff) (kw : Nat) (q : Groesse) : Grenze :=
  match k, q with
  | .oel, .boschzahl => if kw ≤ 250 then .hoechstens 3 else .keine
  | .oel, .staub => if kw ≤ 250 then .keine else if kw ≤ 2500 then .hoechstens 50 else .hoechstens 30
  | .oel, .co => if kw ≤ 250 then .hoechstens 650 else .hoechstens 250
  | .oel, .nox => if kw ≤ 250 then .hoechstens 1200 else if kw ≤ 2500 then .hoechstens 400 else .hoechstens 250
  | .erdgas, .co => .hoechstens 200
  | .erdgas, .nox => if kw ≤ 2500 then .hoechstens 250 else .hoechstens 150
  | .erdgas, .nmhc => if kw ≤ 2500 then .hoechstens 150 else .hoechstens 50
  | .biogas, .co => if kw ≤ 250 then .hoechstens 1000 else .hoechstens 400
  | .holzgas, .co => .hoechstens 1500
  | .biogas, .nox => if kw ≤ 250 then .hoechstens 1000 else .hoechstens 500
  | .holzgas, .nox => if kw ≤ 250 then .hoechstens 1000 else .hoechstens 500
  | .biogas, .nmhc => if kw ≤ 250 then .keine else .hoechstens 150
  | .holzgas, .nmhc => if kw ≤ 250 then .keine else .hoechstens 150
  | _, _ => .keine

/-- Die Ausnahmen des § 18 Abs 2. -/
structure BhkwLage where
  /-- Z 1: Objekt ohne öffentliche Stromversorgung, die nur mit unverhältnismäßig hohem Aufwand herzustellen wäre. -/
  ohneStromnetz : Bool
  /-- Z 2: dient nur als Ausfallreserve. -/
  nurAusfallreserve : Bool
  /-- Z 2: nachgewiesene Betriebsstunden je Jahr, `none` ohne Nachweis. -/
  stundenNachgewiesen : Option Nat
  deriving Repr

/-- § 18 Abs 2: Ist das Blockheizkraftwerk von den Anforderungen nach Abs 1 ausgenommen?
@key 20000505/p18/abs2 -/
def bhkwAusgenommen (l : BhkwLage) : Bool :=
  l.ohneStromnetz || l.nurAusfallreserve || (l.stundenNachgewiesen.map (fun h => decide (h ≤ 250))).getD false

/-- § 18 als Ganzes: Ein ausgenommenes Werk erfasst Abs 1 nicht. -/
def bhkw (l : BhkwLage) (k : Kraftstoff) (kw : Nat) (q : Groesse) : Grenze :=
  if bhkwAusgenommen l then .nichtErfasst else bhkwTabelle k kw q

/-- § 22 Abs 3 Satz 1: Eingehalten, wenn keiner der drei Halbstundenmittelwerte (§ 22 Abs 2) den Grenzwert überschreitet; mit anderer
Zahl von Werten sagt das Modell nichts.
@key 20000505/p22/abs3/satz1
@nicht-modelliert 20000505/p22/abs1/satz1: Zeitabstände der umfassenden Überprüfung, siehe `Heizanlagen` -/
def halbstundenEingehalten (grenzwert : Nat) (werte : List Nat) : Option Bool :=
  if werte.length = 3 then some (werte.all (fun w => decide (w ≤ grenzwert))) else none

/-- Ein Wert der §§ 16 bis 18 für eine Messung am `stichtag`: vor dem 5. Juni 2016 `nichtErfasst`. -/
def amStichtag (stichtag : AustrianLawLean.Grundlagen.Datum) (g : Grenze) : Grenze :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2016, 6, 5⟩ then .nichtErfasst else g

/-- Die Werte beginnen mit dem 5. Juni 2016. -/
theorem whlkg_stichtag_grenze :
    amStichtag ⟨2016, 6, 4⟩ (klein .gas .uebrige 24000 .co) = .nichtErfasst ∧
    amStichtag ⟨2016, 6, 5⟩ (klein .gas .uebrige 24000 .co) = .hoechstens 100 := by decide

/-! ## Sätze -/

/-- Unter 50 kW gilt für CO beim Gaswarmwasserbereiter das Doppelte des Werts aller anderen Gasgeräte. -/
theorem gas_co_warmwasser_doppelt (w : Nat) (h : w < 50000) :
    klein .gas .warmwasserbereiter w .co = .hoechstens 200 ∧ klein .gas .uebrige w .co = .hoechstens 100 ∧
    klein .gas .einzelofen w .co = .hoechstens 100 := by
  have h' : ¬ 50000 ≤ w := by omega
  simp [klein, abs1Tabelle, h']

example : klein .gas .warmwasserbereiter 24000 .co = .hoechstens 200 := (gas_co_warmwasser_doppelt 24000 (by decide)).1

/-- Ein Einzelofen bis 15 kW: Die Tabelle lässt offen, ob eine NOx-Grenze gilt; ein Heizkessel bis 15 kW hat keine. -/
theorem einzelofen_15kw_offen (a : Aggregat) (w : Nat) (h : w ≤ 15000) :
    klein a .einzelofen w .nox = .offen ∧ klein a .uebrige w .nox = .keine := by
  have h1 : ¬ 50000 ≤ w := by omega
  have h2 : ¬ 15000 < w := by omega
  cases a <;> simp [klein, abs1Tabelle, noxZeile, h1, h2]

example : klein .gas .einzelofen 15000 .nox = .offen := (einzelofen_15kw_offen .gas 15000 (by decide)).1
example : klein .gas .einzelofen 15001 .nox = .hoechstens 300 := by decide
example : klein .fluessig .uebrige 15001 .nox = .hoechstens 150 := by decide

/-- § 16 sagt ab 50 kW nichts (für § 17 unter 50 kW siehe `gross_unter_fuenfzig`). -/
theorem fuenfzig_kw_grenze (a : Aggregat) (g : Geraet) (q : Groesse) (w : Nat) (h : 50000 ≤ w) :
    klein a g w q = .nichtErfasst := by
  simp [klein, h]

example : klein .gas .uebrige 50000 .co = .nichtErfasst := fuenfzig_kw_grenze _ _ _ _ (by decide)
example : klein .gas .uebrige 49999 .co = .hoechstens 100 := by decide

/-- § 17 sagt unter 50 kW nichts. -/
theorem gross_unter_fuenfzig (l : Gross) (q : Groesse) (h : l.leistungW < 50000) : gross l q = .nichtErfasst := by
  simp [gross, h]

example : gross ⟨.gas, 49999, 60, true, false, .erstmalig, .uebrige, false, .nein⟩ .co = .nichtErfasst :=
  gross_unter_fuenfzig _ _ (by decide)

/-- Der Teillastzuschlag macht aus 800 mg CO 1 200 mg, ab 50 kW nur bis 100 kW. -/
theorem teillast_grenzen :
    kleinBiogenErst .festHaendisch true 40000 .co = .hoechstens 1200 ∧
    kleinBiogenErst .festHaendisch false 40000 .co = .hoechstens 800 ∧
    gross ⟨.festAutomatisch, 100000, 110, true, false, .erstmalig, .uebrige, true, .nein⟩ .co = .hoechstens 1200 ∧
    gross ⟨.festAutomatisch, 100001, 110, true, false, .umfassendWiederkehrend, .uebrige, true, .nein⟩ .co = .hoechstens 800 := by decide

/-- Pellets (standardisiert) mit 80 kW: Abs 2 gilt nicht, CO bis 1 500 mg statt 800 mg; dasselbe bei einfacher Überprüfung eines nicht
standardisierten Brennstoffs. -/
theorem standardisiert_abs1 :
    gross ⟨.festAutomatisch, 80000, 90, true, true, .erstmalig, .uebrige, false, .nein⟩ .co = .hoechstens 1500 ∧
    gross ⟨.festAutomatisch, 80000, 90, true, false, .einfachWiederkehrend, .uebrige, false, .nein⟩ .co = .hoechstens 1500 ∧
    gross ⟨.festAutomatisch, 80000, 90, true, false, .umfassendWiederkehrend, .uebrige, false, .nein⟩ .co = .hoechstens 800 ∧
    gross ⟨.fluessig, 2700000, 3001, true, true, .erstmalig, .uebrige, false, .nein⟩ .co = .offen := by decide

/-- Flüssige biogene Brennstoffe: Der Abgasverlust von 10 % gilt bis 2 MW Brennstoffwärmeleistung, die eigenen Werte ab über 3 MW. -/
theorem fluessig_biogen_grenzen :
    gross ⟨.fluessig, 1800000, 2000, true, false, .erstmalig, .uebrige, false, .nein⟩ .abgasverlust = .hoechstens 10 ∧
    gross ⟨.fluessig, 1800000, 2001, true, false, .erstmalig, .uebrige, false, .nein⟩ .abgasverlust = .keine ∧
    gross ⟨.fluessig, 2700000, 3000, true, false, .erstmalig, .uebrige, false, .nein⟩ .co = .hoechstens 100 ∧
    gross ⟨.fluessig, 2700000, 3001, true, false, .erstmalig, .uebrige, false, .nein⟩ .co = .hoechstens 80 := by decide

/-- Ohne Antwort auf die Frage, ob die FAV etwas vorgibt, bleibt ab 50 kW alles offen; bei fossilen Brennstoffen gilt die FAV. -/
theorem gross_fav (l : Gross) (q : Groesse) (h : 50000 ≤ l.leistungW) :
    (l.biogen = false → gross l q = .fav) ∧ (l.biogen = true → l.favRegelt = .offen → gross l q = .offen) := by
  have h' : ¬ l.leistungW < 50000 := by omega
  constructor
  · intro hb
    simp [gross, h', hb]
  · intro hb hf
    simp [gross, h', hb, hf]

example : gross ⟨.gas, 80000, 90, false, false, .erstmalig, .uebrige, false, .offen⟩ .nox = .fav := (gross_fav _ _ (by decide)).1 rfl

/-- Bei Heizöl-Blockheizkraftwerken wird der NOx-Wert mit der Größe nie lockerer. -/
theorem bhkw_oel_nox_sinkt (a b : Nat) (h : a ≤ b) :
    ∃ x y, bhkwTabelle .oel a .nox = .hoechstens x ∧ bhkwTabelle .oel b .nox = .hoechstens y ∧ y ≤ x := by
  simp only [bhkwTabelle]
  by_cases ha : a ≤ 250 <;> by_cases hb : b ≤ 250 <;> by_cases ha' : a ≤ 2500 <;> by_cases hb' : b ≤ 2500 <;>
    simp [ha, hb, ha', hb'] <;> omega

example : ∃ x y, bhkwTabelle .oel 250 .nox = .hoechstens x ∧ bhkwTabelle .oel 2501 .nox = .hoechstens y ∧ y ≤ x :=
  bhkw_oel_nox_sinkt 250 2501 (by decide)

/-- Die Stufen des § 18 an ihren Grenzen; Holzgas hat den höheren CO-Wert in beiden Größenklassen. -/
theorem bhkw_stufen :
    bhkwTabelle .oel 250 .nox = .hoechstens 1200 ∧ bhkwTabelle .oel 251 .nox = .hoechstens 400 ∧
    bhkwTabelle .oel 2500 .nox = .hoechstens 400 ∧ bhkwTabelle .oel 2501 .nox = .hoechstens 250 ∧
    bhkwTabelle .oel 250 .staub = .keine ∧ bhkwTabelle .erdgas 2500 .nmhc = .hoechstens 150 ∧
    bhkwTabelle .erdgas 2501 .nmhc = .hoechstens 50 ∧ bhkwTabelle .biogas 251 .co = .hoechstens 400 ∧
    bhkwTabelle .holzgas 251 .co = .hoechstens 1500 ∧ bhkwTabelle .holzgas 250 .co = .hoechstens 1500 := by decide

/-- Die Ausnahme für höchstens 250 nachgewiesene Stunden endet bei 251; ohne Nachweis greift sie nicht. -/
theorem bhkw_250_stunden :
    bhkwAusgenommen ⟨false, false, some 250⟩ = true ∧ bhkwAusgenommen ⟨false, false, some 251⟩ = false ∧
    bhkwAusgenommen ⟨false, false, none⟩ = false ∧ bhkw ⟨true, false, none⟩ .oel 100 .co = .nichtErfasst ∧
    bhkw ⟨false, false, none⟩ .oel 100 .co = .hoechstens 650 := by decide

/-- Ein einziger Halbstundenmittelwert über dem Grenzwert genügt. -/
theorem ein_wert_genuegt (g w : Nat) (werte : List Nat) (hl : werte.length = 3) (hm : w ∈ werte) (hw : g < w) :
    halbstundenEingehalten g werte = some false := by
  have : werte.all (fun x => decide (x ≤ g)) = false := by
    rw [List.all_eq_false]
    exact ⟨w, hm, by simp; omega⟩
  simp [halbstundenEingehalten, hl, this]

example : halbstundenEingehalten 100 [90, 101, 80] = some false := ein_wert_genuegt 100 101 _ rfl (by decide) (by decide)
example : halbstundenEingehalten 100 [100, 100, 100] = some true ∧ halbstundenEingehalten 100 [90] = none := by decide

/-- Eine Grenze ohne Zahl in der Tabelle steht nicht im Weg, eine offene bleibt offen. -/
theorem eingehalten_faelle :
    (Grenze.hoechstens 100).eingehalten 100 = .ja ∧ (Grenze.hoechstens 100).eingehalten 101 = .nein ∧
    Grenze.keine.eingehalten 5000 = .ja ∧ Grenze.offen.eingehalten 1 = .offen ∧ Grenze.fav.eingehalten 1 = .offen := by decide

end AustrianLawLean.WHLKG.Grenzwerte
