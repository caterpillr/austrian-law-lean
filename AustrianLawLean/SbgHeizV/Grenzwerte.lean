import AustrianLawLean.SbgHeizV.Errichtung

/-!
# Salzburger Heizungsanlagen-Verordnung 2010: Emissionsgrenzwerte und Abgasverluste (§§ 17 bis 20a)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000675). § 17 (`LSB40011522`) gilt seit 1. Juli 2010, § 18 (`LSB40022771`) und § 20
(`LSB40022773`) seit 15. August 2019, § 19 (`LSB40024000`) und § 20a (`LSB40024001`) seit 1. Juni 2020, § 20b (`LSB40022979`) seit 10. Oktober 2019,
§ 38 (`LSB40024005`) seit 1. Juni 2020, § 39 (`LSB40025837`) seit 25. März 2022. Für § 39 Abs 4 dazu die frühere Fassung des § 20 (`LSB40011525`,
1. Juli 2010 bis 14. August 2019).

Zitate (wörtlich, gekürzt mit […]):
* **§ 17** (`LSB40011522`): „sind Mittelwerte, die auf die jeweilige Probeentnahmedauer, die Normbedingungen und den jeweiligen Sauerstoffgehalt bezogen sind.“
* **§ 18** (`LSB40022771`): „Feuerungsanlagen mit einer Brennstoffwärmeleistung unter 100 kW dürfen je nach Art des Brennstoffes folgende Emissionsgrenzwerte und Abgasverluste nicht überschreiten“,
  „Gilt nicht für Ölbrennwertgeräte.“
* **§ 19 Abs 1** (`LSB40024000`): „Für Feuerungsanlagen ab 100 kW Brennstoffwärmeleistung gelten die Emissionsgrenzwerte gemäß der Anlage 2 der Feuerungsanlagen-Verordnung 2019. Für den Abgasverlust gelten die jeweils zutreffenden Grenzwerte gemäß § 18 Z 1 bis 3.“
* **§ 19 Abs 4** (`LSB40024000`): „als bestehende Feuerungsanlagen: Feuerungsanlagen, die vor dem 20. Dezember 2018 in Betrieb genommen wurden“.
* **§ 20 Abs 1** (`LSB40022773`): „Wird eine stationäre Verbrennungskraftmaschine mit einer Entstickungsanlage betrieben, so dürfen die Emissionen von Ammoniak und Ammoniumverbindungen, angegeben als Ammoniak, 10 mg/m³ nicht überschreiten.“
* **§ 20 Abs 2** (`LSB40022773`): „Ausgenommen von den Anforderungen nach Abs 1 sind Blockheizkraftwerke kleiner 1 MW Brennstoffwärmeleistung in Objekten, die an keine öffentliche Stromversorgung angeschlossen sind und nur mit unverhältnismäßig hohem Aufwand an eine öffentliche Stromversorgung angeschlossen werden können.“
* **§ 20a Abs 1** (`LSB40024001`): „Blockheizkraftwerke mit einer Brennstoffwärmeleistung von mindestens 1 MW dürfen die Emissionsgrenzwerte für Motoren und Turbinen der Anlage 2 der Feuerungsanlagen-Verordnung 2019 nicht überschreiten.“
* **§ 20 Abs 1, Fassung bis 14. August 2019** (`LSB40011525`): „Die Grenzwerte für Kohlenmonoxid, Stickstoffoxide, Nicht-Methan Kohlenwasserstoffe und Staub der Z 1 bis 3 sind jeweils auf einen Sauerstoffgehalt von 5 % bezogen.“,
  „Für mit Holzgas betriebene Blockheizkraftwerke gilt ein Wert von 1.500 mg/m³.“
* **§ 20 Abs 2 Z 2, Fassung bis 14. August 2019** (`LSB40011525`): „Blockheizkraftwerke, die nur als Ausfallreserve dienen oder nachweislich nicht mehr als 250 Stunden pro Jahr in Betrieb sind.“
* **§ 38 Abs 4** (`LSB40024005`): „Auf Blockheizkraftwerke unter 1 MW Brennstoffwärmeleistung, die vor dem im Abs. 1 bestimmten Zeitpunkt errichtet worden sind, sind die Emissionsgrenzwerte des 4. Abschnitts nicht anzuwenden.“
* **§ 39 Abs 4** (`LSB40025837`): „Für nach dem 1. Juli 2010 errichtete und vor dem 20. Dezember 2018 in Betrieb genommene Blockheizkraftwerke gelten folgende Emissionsgrenzwerte“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit einem Tag (`feuerungsGrenze`, `bhkwRegel`) antworten vor dem 1. Juni 2020 mit `offen` (seit dann gelten die §§ 17 bis 20a in der modellierten
Fassung; § 39 ist zuletzt 2022 neu gefasst, sein Abs 4 wird aus `SbgHeizV.Errichtung` übernommen; er lautet
in den Fassungen zum 1. Jänner 2021 und zum 24. März 2022 gleich wie heute). Die Fassung 2015 des 4. Abschnitts (`tabelle20Alt`) gilt nur dort, wo § 39 Abs 4 auf sie verweist: Die konsolidierte Gesamtfassung zum
15. Juli 2015 (Stand nach LGBl Nr 60/2015) gibt § 20 in demselben Wortlaut wie `LSB40011525`; das Landesgesetzblatt 60/2015 selbst ist nicht gelesen (im RIS
nicht vorhanden).

## Rechtsprechung

Am 31. Dezember 2026 auf der Website des RIS gesucht: VwGH mit ‚Heizungsanlagen-Verordnung Emissionsgrenzwerte‘, ‚Blockheizkraftwerk Emissionsgrenzwerte‘ und
‚Heizungsanlagen-Verordnung‘ (je 0 Treffer); LVwG mit ‚Heizungsanlagen-Verordnung‘ (1 Treffer: LVwG Salzburg 27. 9. 2014, LVwG-3/34/9-2014, zu Abgasmessungen
als Bescheidauflage, nicht zu den Grenzwerten) und ‚Blockheizkraftwerk Emissionsgrenzwerte‘ (2 Treffer zu Tiroler Recht). Dieses Modul trifft keine
Rechtsprechungsaussage.

## Befunde

* **Ab 100 kW nennt die Verordnung für Feuerungsanlagen nur mehr den Abgasverlust selbst.** Die Emissionsgrenzwerte stehen dann in der Anlage 2 der Feuerungsanlagen-Verordnung 2019 (`ab_100kw_verweis`).
* **Ein vor dem 1. Juli 2010 errichtetes Blockheizkraftwerk unter 1 MW hat keine Emissionsgrenzwerte des 4. Abschnitts** (§ 38 Abs 4, `alt_bhkw_klein_frei`).
* **Für jüngere Werke gelten noch alte Zahlen auf anderer Bezugsbasis.** Nach § 39 Abs 4 gilt für Werke, die nach dem 1. Juli 2010 errichtet und vor dem
  20. Dezember 2018 in Betrieb genommen wurden, die Fassung 2015: Werte bei 5 % statt 15 % Sauerstoff, dazu die Befreiung der Ausfallreserve. Die Zahlen beider
  Fassungen lassen sich daher nicht unmittelbar vergleichen (`tabelle20Alt_werte`, `sbgheizv_befreiungen`). Unter 1 MW gilt das ohne Ende, von 1 bis unter
  5 MW bis 31. Dezember 2029, ab 5 MW endete es am 31. Dezember 2024 (`regel_grenzen`).
* **Ältere große Werke haben keine Übergangsfrist.** Ein vor dem 1. Juli 2010 errichtetes Blockheizkraftwerk ab 1 MW fällt nach dem Wortlaut sofort unter § 20a, ein nach dem 1. Juli 2010
  errichtetes und vor dem 20. Dezember 2018 in Betrieb genommenes von 1 bis unter 5 MW erst ab 2030 (`regel_grenzen`).
* **Bei Öl und Gas gehen die beiden Lesarten der 20 % Abgasverlust des § 29 zwischen 12,1 % und 30 % auseinander** (`abgas_oel_gas`).

## Nicht modelliert

* Der Anwendungsbereich (§ 1 Abs 2) wird vorausgesetzt. § 20a Abs 1 Satz 2 (§ 19 Abs 3 und 4 sinngemäß) betrifft nur die Werte der Anlage 2.
* Die Werte der Anlage 2 der Feuerungsanlagen-Verordnung 2019 (Bund) und deren § 8 Abs 2 (Mischbrennstoffe); § 19 Abs 2 und 3.
* § 26a Abs 3 (kontinuierliche Überwachung ab 10 MW) wird bei `eingehalten` nicht berücksichtigt.
* Ob ein Messwert ein Mittelwert nach § 17 ist, das Messverfahren und der Beurteilungswert.
* §§ 20b, 38 und 39 stehen in `SbgHeizV.Errichtung`.
* @nicht-modelliert 20000675/p19/abs2: Brennstoffwechsel: die Werte je Brennstoff stehen in der Feuerungsanlagen-Verordnung
* @nicht-modelliert 20000675/p19/abs3: Mischbetrieb nach § 8 Abs 2 der Feuerungsanlagen-Verordnung

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 17 bis 20a Salzburger HeizV 2010 | `ab_100kw_verweis`, `tabelle20Alt_werte`, `abgas_oel_gas`

namespace AustrianLawLean.SbgHeizV.Grenzwerte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassungen. -/
def abJetzt : Datum := ⟨2020, 6, 1⟩

/-- Was die Verordnung zu einem Messwert sagt. -/
inductive Grenze where
  /-- Höchstens dieser Wert. -/
  | hoechstens (n : Nat)
  /-- Die Verordnung verweist auf die Anlage 2 der Feuerungsanlagen-Verordnung 2019. -/
  | anlage2
  /-- § 20a Abs 2: höchstens dieser Wert, und zusätzlich die Anlage 2 der Feuerungsanlagen-Verordnung 2019. -/
  | hoechstensUndAnlage2 (n : Nat)
  /-- Die Verordnung nennt für diesen Parameter keinen Wert. -/
  | keinWert
  | offen
  deriving DecidableEq, Repr

/-- Überschreitet der Messwert die Grenze nicht? `ja` heißt: nach den Zahlen dieser Verordnung nicht. Der Messwert ist das Ergebnis
nach §§ 25 Abs 3 und 26 Abs 3: beim Abgasverlust das gerundete Messergebnis (auf welche Stelle, sagt die Verordnung nicht), sonst der Beurteilungswert
bzw. der Halbstundenmittelwert nach Berücksichtigung der Messunsicherheit. -/
def eingehalten (g : Grenze) (messwert : Nat) : Wertung :=
  match g with
  | .hoechstens n => .ofBool (decide (messwert ≤ n))
  | .keinWert => .ja
  | .anlage2 => .offen
  | .hoechstensUndAnlage2 n => if messwert ≤ n then .offen else .nein
  | .offen => .offen

/-- Genau der Grenzwert ist noch eingehalten, eine Einheit darüber nicht. -/
theorem eingehalten_scharf (n : Nat) :
    eingehalten (.hoechstens n) n = .ja ∧ eingehalten (.hoechstens n) (n + 1) = .nein := by
  have h : ¬ n + 1 ≤ n := by omega
  simp [eingehalten, Wertung.ofBool, h]

example : eingehalten (.hoechstens 100) 100 = .ja ∧ eingehalten (.hoechstens 100) 101 = .nein := eingehalten_scharf 100
example : eingehalten .keinWert 5000 = .ja := by decide
example : eingehalten .anlage2 5 = .offen := by decide
example : eingehalten (.hoechstensUndAnlage2 100) 100 = .offen ∧ eingehalten (.hoechstensUndAnlage2 100) 101 = .nein := by decide
example : eingehalten .offen 5 = .offen := by decide

/-! ## Feuerungsanlagen (§§ 18, 19) -/

/-- Die Feuerungsarten der Tabellen des § 18. -/
inductive Feuerung where
  | fest (automatisch : Bool) (biogen : Bool)
  | fluessig (oelBrennwert : Bool)
  | gas
  deriving DecidableEq

/-- Die Messgrößen der Feuerungsanlagen: Abgasverlust in Prozent, Rußzahl, CO in mg/m³ (6 % Sauerstoff bei festen, 3 % bei flüssigen und gasförmigen Brennstoffen). -/
inductive Groesse where
  | abgasverlust
  | russzahl
  | co
  deriving DecidableEq

/-- Die Zahlen der drei Tabellen des § 18. -/
def tabelle18 : Feuerung → Groesse → Grenze
  | .fest false _, .abgasverlust => .hoechstens 20
  | .fest true _, .abgasverlust => .hoechstens 19
  | .fest false true, .co => .hoechstens 4500
  | .fest false false, .co => .hoechstens 3500
  | .fest true true, .co => .hoechstens 1800
  | .fest true false, .co => .hoechstens 1500
  | .fest _ _, .russzahl => .keinWert
  | .fluessig _, .abgasverlust => .hoechstens 10
  | .fluessig false, .russzahl => .hoechstens 1
  | .fluessig true, .russzahl => .keinWert
  | .fluessig _, .co => .hoechstens 100
  | .gas, .abgasverlust => .hoechstens 10
  | .gas, .russzahl => .keinWert
  | .gas, .co => .hoechstens 100

/-- §§ 18 und 19 Abs 1: Grenze einer Feuerungsanlage am Tag `stichtag`, `bwlW` in Watt. Unter 100 kW gilt § 18; ab 100 kW gilt für den Abgasverlust weiter § 18, für
die Emissionen die Anlage 2 der Feuerungsanlagen-Verordnung 2019.

@key 20000675/p18
@key 20000675/p19/abs1 -/
def feuerungsGrenze (stichtag : Datum) (bwlW : Nat) (f : Feuerung) (g : Groesse) : Grenze :=
  if Datum.lt stichtag abJetzt then .offen
  else if bwlW < 100000 then tabelle18 f g
  else match g with
    | .abgasverlust => tabelle18 f g
    | _ => .anlage2

/-- Ab 100 kW verweist die Verordnung für CO und Rußzahl auf die Feuerungsanlagen-Verordnung, den Abgasverlust regelt sie weiter selbst. -/
theorem ab_100kw_verweis (tag : Datum) (w : Nat) (f : Feuerung) (ht : Datum.lt tag abJetzt = false) (h : 100000 ≤ w) :
    feuerungsGrenze tag w f .co = .anlage2 ∧ feuerungsGrenze tag w f .russzahl = .anlage2 ∧
    feuerungsGrenze tag w f .abgasverlust = tabelle18 f .abgasverlust := by
  have hw : ¬ w < 100000 := by omega
  simp [feuerungsGrenze, ht, hw]

example : feuerungsGrenze ⟨2027, 1, 1⟩ 100000 .gas .co = .anlage2 :=
  (ab_100kw_verweis _ _ _ (by decide) (by decide)).1
example : feuerungsGrenze ⟨2027, 1, 1⟩ 99999 .gas .co = .hoechstens 100 := by decide

/-- Jede Zahl der Tabellen des § 18. -/
theorem tabelle18_werte :
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest false true) .co = .hoechstens 4500 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest false false) .co = .hoechstens 3500 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest true true) .co = .hoechstens 1800 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest true false) .co = .hoechstens 1500 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest false true) .abgasverlust = .hoechstens 20 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest true false) .abgasverlust = .hoechstens 19 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fest true false) .russzahl = .keinWert ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fluessig false) .russzahl = .hoechstens 1 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fluessig true) .russzahl = .keinWert ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fluessig true) .abgasverlust = .hoechstens 10 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 (.fluessig true) .co = .hoechstens 100 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 .gas .abgasverlust = .hoechstens 10 ∧
    feuerungsGrenze ⟨2027, 1, 1⟩ 30000 .gas .russzahl = .keinWert ∧
    feuerungsGrenze ⟨2020, 5, 31⟩ 30000 .gas .co = .offen ∧
    feuerungsGrenze ⟨2020, 6, 1⟩ 30000 .gas .co = .hoechstens 100 := by
  decide

/-- § 19 Abs 4: Ist eine Feuerungsanlage für die Feuerungsanlagen-Verordnung eine bestehende (in Betrieb genommen vor dem 20. Dezember 2018)?

@key 20000675/p19/abs4 -/
def bestehendeAnlage (inBetrieb : Datum) : Bool := Datum.lt inBetrieb ⟨2018, 12, 20⟩

theorem bestehend_grenze : bestehendeAnlage ⟨2018, 12, 19⟩ = true ∧ bestehendeAnlage ⟨2018, 12, 20⟩ = false := by decide

/-! ## Blockheizkraftwerke (§§ 20, 20a) -/

/-- Welche Grenzwerte für ein Blockheizkraftwerk gelten. -/
inductive BhkwRegel where
  /-- § 38 Abs 4: keine Emissionsgrenzwerte des 4. Abschnitts. -/
  | keineGrenzwerte
  /-- § 39 Abs 4: 4. Abschnitt in der Fassung der Verordnung LGBl Nr 60/2015. -/
  | fassung2015
  /-- § 20 (unter 1 MW). -/
  | p20
  /-- § 20a in der Fassung LGBl Nr 62/2020 (ab 1 MW). -/
  | p20a
  | offen
  deriving DecidableEq, Repr

/-- Welche Grenzwerte gelten: §§ 38 Abs 4 und 39 Abs 4 (`Errichtung.nichtVonAltausnahmeErfasst`, `Errichtung.bhkwGrenzwerte`) vor den §§ 20 und 20a. `bwlW` in Watt.
Eine Inbetriebnahme vor der Errichtung ist unmöglich und ergibt `offen`; ebenso der 1. Juli 2010 als Errichtungstag, wenn das Werk vor dem 20. Dezember 2018
in Betrieb ging (§ 38 Abs 4 nennt „vor“, § 39 Abs 4 „nach“ diesem Tag). Die Gegenlesart, die den Tag keiner Übergangsregel zuordnet, käme zu den
heutigen Werten der §§ 20 und 20a. Führen beide Lesarten zu § 20a, ist das die Antwort.
Ab 1 MW greift § 38 Abs 4 nicht. -/
def bhkwRegel (stichtag errichtet inBetrieb : Datum) (bwlW : Nat) : BhkwRegel :=
  if Datum.lt stichtag abJetzt || Datum.lt inBetrieb errichtet then .offen
  else
    let heute : BhkwRegel := if bwlW < 1000000 then .p20 else .p20a
    if !Errichtung.nichtVonAltausnahmeErfasst bwlW errichtet then .keineGrenzwerte
    else if Datum.lt errichtet ⟨2010, 7, 1⟩ || !Datum.lt inBetrieb ⟨2018, 12, 20⟩ then heute
    else match Errichtung.bhkwGrenzwerte bwlW errichtet inBetrieb stichtag with
      | .fassung2015 => .fassung2015
      | .p20a2020 => .p20a
      -- Am 1. Juli 2010 errichtet: offen nur, wenn die beiden Lesarten verschieden ausgehen.
      | .offen =>
        if heute = .p20a && Errichtung.bhkwGrenzwerte bwlW ⟨2010, 7, 2⟩ inBetrieb stichtag = .p20a2020 then .p20a else .offen

/-- Unter 1 MW vor dem 1. Juli 2010 errichtet: keine Grenzwerte, gleich wann ab dem 1. Juni 2020 geprüft wird. -/
theorem alt_bhkw_klein_frei (tag e i : Datum) (w : Nat) (ht : Datum.lt tag abJetzt = false) (hi : Datum.lt i e = false)
    (hw : w < 1000000) (he : Datum.lt e ⟨2010, 7, 1⟩ = true) : bhkwRegel tag e i w = .keineGrenzwerte := by
  simp [bhkwRegel, Errichtung.nichtVonAltausnahmeErfasst, ht, hi, hw, he]

example : bhkwRegel ⟨2027, 1, 1⟩ ⟨2010, 6, 30⟩ ⟨2010, 9, 1⟩ 999999 = .keineGrenzwerte :=
  alt_bhkw_klein_frei _ _ _ _ (by decide) (by decide) (by decide) (by decide)

/-- Die Übergangszeiten auf beiden Seiten, die Grenzen 1 MW und 5 MW, der 1. Juli 2010, der 20. Dezember 2018 und unmögliche Eingaben. -/
theorem regel_grenzen :
    bhkwRegel ⟨2029, 12, 31⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 1000000 = .fassung2015 ∧
    bhkwRegel ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 1000000 = .p20a ∧
    bhkwRegel ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 999999 = .fassung2015 ∧
    bhkwRegel ⟨2024, 12, 31⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 5000000 = .fassung2015 ∧
    bhkwRegel ⟨2025, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 5000000 = .p20a ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2010, 7, 1⟩ ⟨2010, 9, 1⟩ 500000 = .offen ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2010, 7, 1⟩ ⟨2010, 9, 1⟩ 6000000 = .p20a ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2010, 7, 1⟩ ⟨2010, 9, 1⟩ 3000000 = .offen ∧
    bhkwRegel ⟨2025, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ 4999999 = .fassung2015 ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2010, 7, 2⟩ ⟨2010, 9, 1⟩ 500000 = .fassung2015 ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2018, 1, 1⟩ ⟨2018, 12, 20⟩ 500000 = .p20 ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2018, 1, 1⟩ ⟨2018, 12, 19⟩ 500000 = .fassung2015 ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2008, 1, 1⟩ ⟨2008, 2, 1⟩ 2000000 = .p20a ∧
    bhkwRegel ⟨2027, 1, 1⟩ ⟨2020, 1, 2⟩ ⟨2020, 1, 1⟩ 500000 = .offen ∧
    bhkwRegel ⟨2020, 5, 31⟩ ⟨2019, 1, 1⟩ ⟨2019, 2, 1⟩ 500000 = .offen := by
  decide

/-- Die Kraftstoffe der Tabellen. `fluessig` ist in der alten Fassung Heizöl extra leicht, Diesel, Biodiesel und Pflanzenöle; `biogas` schließt dort Klär- und
Deponiegas ein. -/
inductive Kraftstoff where
  | fluessig
  | erdgasFluessiggas
  | biogas
  | holzgas
  deriving DecidableEq

/-- Messgrößen der Blockheizkraftwerke in mg/m³, `boschzahl` als Zahl. -/
inductive Schadstoff where
  | boschzahl
  | staub
  | co
  | nox
  | nmhc
  | ammoniak (mitEntstickung : Bool)
  deriving DecidableEq

/-- Die Zahlen des § 20 Abs 1 (heutige Fassung) für Blockheizkraftwerke unter 1 MW, bezogen auf 15 % Sauerstoff. -/
def tabelle20 (bwlW : Nat) : Kraftstoff → Schadstoff → Grenze
  | .fluessig, .staub => if bwlW < 250000 then .keinWert else .hoechstens 10
  | .fluessig, .co => .hoechstens (if bwlW < 250000 then 250 else 100)
  | .fluessig, .nox => .hoechstens (if bwlW < 250000 then 200 else 100)
  | .erdgasFluessiggas, .co => .hoechstens 120
  | .erdgasFluessiggas, .nox => .hoechstens 100
  | .erdgasFluessiggas, .nmhc => .hoechstens 20
  | .biogas, .co | .holzgas, .co => .hoechstens 250
  | .biogas, .nox | .holzgas, .nox => .hoechstens 200
  | .biogas, .nmhc | .holzgas, .nmhc => .hoechstens 20
  | _, .ammoniak e => if e then .hoechstens 10 else .keinWert
  | _, _ => .keinWert

/-- Die Zahlen des § 20 Abs 1 in der Fassung vor dem 15. August 2019 (`LSB40011525`), bezogen auf 5 % Sauerstoff. Die Spalten heißen „bis 0,25“,
„> 0,25 – 2,5“ und „> 2,5“ MW. Der Holzgas-Wert 1 500 mg/m³ der Fußnote gehört zu den beiden CO-Feldern, die den Stern tragen. -/
def tabelle20Alt (bwlW : Nat) : Kraftstoff → Schadstoff → Grenze
  | .fluessig, .boschzahl => if bwlW ≤ 250000 then .hoechstens 3 else .keinWert
  | .fluessig, .staub => if bwlW ≤ 250000 then .keinWert else if bwlW ≤ 2500000 then .hoechstens 50 else .hoechstens 30
  | .fluessig, .co => .hoechstens (if bwlW ≤ 250000 then 650 else 250)
  | .fluessig, .nox => .hoechstens (if bwlW ≤ 250000 then 1200 else if bwlW ≤ 2500000 then 400 else 250)
  | .erdgasFluessiggas, .co => .hoechstens 200
  | .erdgasFluessiggas, .nox => .hoechstens (if bwlW ≤ 2500000 then 250 else 150)
  | .erdgasFluessiggas, .nmhc => .hoechstens (if bwlW ≤ 2500000 then 150 else 50)
  | .biogas, .co => .hoechstens (if bwlW ≤ 250000 then 1000 else 400)
  | .holzgas, .co => .hoechstens 1500
  | .biogas, .nox | .holzgas, .nox => .hoechstens (if bwlW ≤ 250000 then 1000 else 500)
  | .biogas, .nmhc | .holzgas, .nmhc => if bwlW ≤ 250000 then .keinWert else .hoechstens 150
  | _, _ => .keinWert

/-- Was ein Blockheizkraftwerk von den Grenzwerten befreien kann. `inselbetrieb`: das Objekt ist an keine öffentliche Stromversorgung angeschlossen;
`anschlussUnverhaeltnismaessig`: es kann nur mit unverhältnismäßig hohem Aufwand angeschlossen werden; `reserve`: das Werk dient nur als Ausfallreserve oder
ist nachweislich nicht mehr als 250 Stunden pro Jahr in Betrieb (nur alte Fassung). -/
structure Befreiung where
  inselbetrieb : Bool
  anschlussUnverhaeltnismaessig : Wertung
  reserve : Bool

/-- Keine Befreiung. -/
def musterOhneBefreiung : Befreiung := ⟨false, .nein, false⟩

/-- Wendet die Befreiung des Inselbetriebs auf einen Tabellenwert an. -/
def mitInsel (b : Befreiung) (g : Grenze) : Grenze :=
  if b.inselbetrieb then
    match b.anschlussUnverhaeltnismaessig with
    | .ja => .keinWert
    | .nein => g
    | .offen => if g = .keinWert then g else .offen
  else g

/-- §§ 20 und 20a: Grenze eines Blockheizkraftwerks nach der Regel aus `bhkwRegel`. Die Befreiung des § 20 Abs 2 gilt in der heutigen Fassung nur unter
1 MW; die Fassung 2015 befreit dazu die Ausfallreserve und den Betrieb bis 250 Stunden.

@key 20000675/p20/abs1
@key 20000675/p20/abs2
@key 20000675/p20a/abs1
@key 20000675/p20a/abs2 -/
def bhkwGrenze (regel : BhkwRegel) (bwlW : Nat) (b : Befreiung) (k : Kraftstoff) (s : Schadstoff) : Grenze :=
  match regel with
  | .keineGrenzwerte => .keinWert
  | .p20 => if 1000000 ≤ bwlW then .offen else mitInsel b (tabelle20 bwlW k s)
  | .p20a =>
    if bwlW < 1000000 then .offen else
    match k, s with
    | .fluessig, .co => .hoechstensUndAnlage2 100
    | .erdgasFluessiggas, .co => .hoechstensUndAnlage2 120
    | .biogas, .co | .holzgas, .co => .hoechstensUndAnlage2 250
    | .erdgasFluessiggas, .nmhc => .hoechstensUndAnlage2 20
    | .biogas, .nmhc | .holzgas, .nmhc => .hoechstensUndAnlage2 20
    | _, _ => .anlage2
  | .fassung2015 => if b.reserve then .keinWert else mitInsel b (tabelle20Alt bwlW k s)
  | .offen => .offen

/-- Jede Zahl der heutigen Tabelle des § 20, auf beiden Seiten der 250 kW. -/
theorem tabelle20_werte :
    tabelle20 249999 .fluessig .staub = .keinWert ∧ tabelle20 250000 .fluessig .staub = .hoechstens 10 ∧
    tabelle20 249999 .fluessig .co = .hoechstens 250 ∧ tabelle20 250000 .fluessig .co = .hoechstens 100 ∧
    tabelle20 249999 .fluessig .nox = .hoechstens 200 ∧ tabelle20 250000 .fluessig .nox = .hoechstens 100 ∧
    tabelle20 100000 .erdgasFluessiggas .co = .hoechstens 120 ∧ tabelle20 100000 .erdgasFluessiggas .nox = .hoechstens 100 ∧
    tabelle20 100000 .erdgasFluessiggas .nmhc = .hoechstens 20 ∧ tabelle20 100000 .biogas .co = .hoechstens 250 ∧
    tabelle20 100000 .holzgas .nox = .hoechstens 200 ∧ tabelle20 100000 .holzgas .nmhc = .hoechstens 20 ∧
    tabelle20 100000 .fluessig (.ammoniak true) = .hoechstens 10 ∧ tabelle20 100000 .biogas (.ammoniak false) = .keinWert := by
  decide

/-- Jede Zahl der Tabelle der Fassung 2015, auf beiden Seiten von 250 kW und 2,5 MW. -/
theorem tabelle20Alt_werte :
    tabelle20Alt 250000 .fluessig .boschzahl = .hoechstens 3 ∧ tabelle20Alt 250001 .fluessig .boschzahl = .keinWert ∧
    tabelle20Alt 250000 .fluessig .staub = .keinWert ∧ tabelle20Alt 250001 .fluessig .staub = .hoechstens 50 ∧
    tabelle20Alt 2500000 .fluessig .staub = .hoechstens 50 ∧ tabelle20Alt 2500001 .fluessig .staub = .hoechstens 30 ∧
    tabelle20Alt 250000 .fluessig .co = .hoechstens 650 ∧ tabelle20Alt 250001 .fluessig .co = .hoechstens 250 ∧
    tabelle20Alt 250000 .fluessig .nox = .hoechstens 1200 ∧ tabelle20Alt 250001 .fluessig .nox = .hoechstens 400 ∧
    tabelle20Alt 2500001 .fluessig .nox = .hoechstens 250 ∧ tabelle20Alt 100000 .erdgasFluessiggas .co = .hoechstens 200 ∧
    tabelle20Alt 2500000 .erdgasFluessiggas .nox = .hoechstens 250 ∧ tabelle20Alt 2500001 .erdgasFluessiggas .nox = .hoechstens 150 ∧
    tabelle20Alt 2500000 .erdgasFluessiggas .nmhc = .hoechstens 150 ∧ tabelle20Alt 2500001 .erdgasFluessiggas .nmhc = .hoechstens 50 ∧
    tabelle20Alt 250000 .biogas .co = .hoechstens 1000 ∧ tabelle20Alt 250001 .biogas .co = .hoechstens 400 ∧
    tabelle20Alt 250000 .holzgas .co = .hoechstens 1500 ∧ tabelle20Alt 250001 .holzgas .co = .hoechstens 1500 ∧
    tabelle20Alt 250000 .holzgas .nox = .hoechstens 1000 ∧ tabelle20Alt 250001 .biogas .nox = .hoechstens 500 ∧
    tabelle20Alt 250000 .biogas .nmhc = .keinWert ∧ tabelle20Alt 250001 .biogas .nmhc = .hoechstens 150 := by
  decide

/-- § 20 Abs 2: Der Inselbetrieb befreit nur, wenn auch der Anschluss unverhältnismäßig wäre; die Ausfallreserve befreit nur in der Fassung 2015. -/
theorem sbgheizv_befreiungen :
    bhkwGrenze .p20 100000 ⟨true, .ja, false⟩ .erdgasFluessiggas .co = .keinWert ∧
    bhkwGrenze .p20 100000 ⟨true, .nein, false⟩ .erdgasFluessiggas .co = .hoechstens 120 ∧
    bhkwGrenze .p20 100000 ⟨true, .offen, false⟩ .erdgasFluessiggas .co = .offen ∧
    bhkwGrenze .p20 100000 ⟨false, .ja, false⟩ .erdgasFluessiggas .co = .hoechstens 120 ∧
    bhkwGrenze .p20 100000 ⟨false, .nein, true⟩ .erdgasFluessiggas .co = .hoechstens 120 ∧
    bhkwGrenze .fassung2015 100000 ⟨false, .nein, true⟩ .erdgasFluessiggas .co = .keinWert ∧
    bhkwGrenze .fassung2015 100000 ⟨true, .ja, false⟩ .erdgasFluessiggas .co = .keinWert ∧
    bhkwGrenze .fassung2015 100000 musterOhneBefreiung .erdgasFluessiggas .co = .hoechstens 200 := by
  decide

/-- § 20a Abs 2: die eigenen Werte ab 1 MW gelten zusätzlich zur Anlage 2 der Feuerungsanlagen-Verordnung; alles andere regelt nur diese. -/
theorem p20a_werte :
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .fluessig .co = .hoechstensUndAnlage2 100 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .erdgasFluessiggas .co = .hoechstensUndAnlage2 120 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .holzgas .co = .hoechstensUndAnlage2 250 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .erdgasFluessiggas .nmhc = .hoechstensUndAnlage2 20 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .biogas .nmhc = .hoechstensUndAnlage2 20 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .fluessig .nmhc = .anlage2 ∧
    bhkwGrenze .p20a 1000000 musterOhneBefreiung .erdgasFluessiggas .nox = .anlage2 ∧
    bhkwGrenze .p20a 999999 musterOhneBefreiung .fluessig .co = .offen ∧
    bhkwGrenze .p20 1000000 musterOhneBefreiung .fluessig .co = .offen ∧
    bhkwGrenze .keineGrenzwerte 100000 musterOhneBefreiung .fluessig .co = .keinWert ∧
    bhkwGrenze .offen 100000 musterOhneBefreiung .fluessig .co = .offen := by
  decide

/-! ## Vom Messwert zur Sanierungsfrist (§ 29 Abs 3 Z 2) -/

/-- Überschreitung eines Grenzwerts in Promille des Grenzwerts, aufgerundet; 0, wenn er eingehalten ist. Aufrunden ändert keinen Vergleich mit einer ganzen
Promillezahl. -/
def ueberschreitungPromille (grenze messwert : Nat) : Nat :=
  if messwert ≤ grenze then 0 else (1000 * (messwert - grenze) + (grenze - 1)) / grenze

/-- „Um nicht mehr als 100 %“ heißt: höchstens das Doppelte des Grenzwerts. -/
theorem hoechstens_doppelt (g w : Nat) (hg : 0 < g) : ueberschreitungPromille g w ≤ 1000 ↔ w ≤ 2 * g := by
  unfold ueberschreitungPromille
  split
  · omega
  · rw [← Nat.lt_add_one_iff, Nat.div_lt_iff_lt_mul hg]
    omega

example : ueberschreitungPromille 100 200 ≤ 1000 := (hoechstens_doppelt 100 200 (by decide)).2 (by decide)
example : ¬ ueberschreitungPromille 100 201 ≤ 1000 := fun h => by
  have := (hoechstens_doppelt 100 201 (by decide)).1 h
  omega
example : ueberschreitungPromille 100 100 = 0 ∧ ueberschreitungPromille 100 101 = 10 ∧ ueberschreitungPromille 3 4 = 334 := by decide

/-- Trägt einen gemessenen Abgasverlust in einen Mangel ein. `grenzeProzent` ist der Wert aus § 18, `messwertZehntel` der gemessene Abgasverlust in Zehntel
Prozent (125 sind 12,5 %); es ist das gerundete Messergebnis nach §§ 25 Abs 3 und 26 Abs 3 (die Rundungsstelle nennt die Verordnung nicht). Beide Lesarten der 20 % werden gefüllt: anteilig und in Prozentpunkten. -/
def mitAbgasverlust (m : Ueberpruefungen.Mangel) (grenzeProzent messwertZehntel : Nat) : Ueberpruefungen.Mangel :=
  { m with abgasPromille := ueberschreitungPromille (10 * grenzeProzent) messwertZehntel,
           abgasPunkte := 10 * (messwertZehntel - 10 * grenzeProzent) }

/-- Bei Öl und Gas (Grenze 10 %) gehen die beiden Lesarten des § 29 Abs 3 Z 2 genau zwischen 12,1 % und 30 % gemessenem Abgasverlust auseinander.

@key 20000675/p29/abs3/z2 -/
theorem abgas_oel_gas (m : Ueberpruefungen.Mangel) (w : Nat) :
    Ueberpruefungen.abgasInnerhalb (mitAbgasverlust m 10 w) =
      if w ≤ 120 then .ja else if w ≤ 300 then .offen else .nein := by
  have h1 : ueberschreitungPromille 100 w ≤ 200 ↔ w ≤ 120 := by
    unfold ueberschreitungPromille
    split
    · omega
    · rw [← Nat.lt_add_one_iff, Nat.div_lt_iff_lt_mul (by decide)]
      omega
  have h2 : 10 * (w - 100) ≤ 2000 ↔ w ≤ 300 := by omega
  simp only [Ueberpruefungen.abgasInnerhalb, mitAbgasverlust, show 10 * 10 = 100 from rfl, h1, h2]
  by_cases a : w ≤ 120
  · have b : w ≤ 300 := by omega
    simp [a, b]
  · by_cases b : w ≤ 300 <;> simp [a, b]

example : Ueberpruefungen.abgasInnerhalb (mitAbgasverlust Ueberpruefungen.musterMangel 10 120) = .ja ∧
    Ueberpruefungen.abgasInnerhalb (mitAbgasverlust Ueberpruefungen.musterMangel 10 121) = .offen ∧
    Ueberpruefungen.abgasInnerhalb (mitAbgasverlust Ueberpruefungen.musterMangel 10 301) = .nein := by
  simp [abgas_oel_gas]

end AustrianLawLean.SbgHeizV.Grenzwerte
