import AustrianLawLean.KrntHeizG.Verordnung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Heizungsanlagenverordnung (K-HeizVO): Regelmäßige Inspektion, Entgelt und Abmeldung (§§ 6a Abs 2, 19 und 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagenverordnung – K-HeizVO (Gesetzesnummer 20000402), Fassung vom
2. Jänner 2027: § 6a (`LKT40016435`), seit 1. Dezember 2019; § 19 (`LKT40016418`), seit 1. April 2015; § 22 (`LKT40019823`), seit
1. November 2024, davor `LKT40016462` (1. Februar 2022 bis 31. Oktober 2024) und `LKT40016421` (1. April 2015 bis 31. Jänner 2022).
Abgerufen am 2. Jänner 2027.

Zitate (wörtlich, Auszug):
* § 19 Abs 1: „Bei allen Heizungsanlagen mit einer Nennwärmeleistung von mehr als 20 kW hat eine regelmäßige Inspektion der zugänglichen Teile der zur Gebäudeheizung verwendeten Anlagen“
* § 22 Abs 1: „Das für die Überprüfung einer Feuerungsanlage gemäß § 15 zu leistende Entgelt darf höchsten 61 Euro betragen.“
* § 22 Abs 2: „Für die Durchführung der regelmäßigen Inspektion gemäß § 19 darf das zu leistende Entgelt höchstens 100 Euro betragen und reduziert sich auf 61 Euro“
* § 6a Abs 2: „Die Einstellung der Tätigkeit muss vom Betreiber innerhalb von vier Wochen ab Außerbetriebnahme der Feuerungsanlage im Onlineregister nach Abs. 1 ersichtlich gemacht werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 19 und die erste Fassung des § 22 gelten seit 1. April 2015, § 6a seit 1. Dezember 2019. Das Entgelt richtet sich nach dem Tag der
Leistung (`tag`); vor dem 1. April 2015 antwortet das Modell `none`.

## Betriebsvorschriften des Bundes

§ 5a nimmt Anlagen unter Gewerbe-, Abfallwirtschafts- und Elektrizitätsrecht des Bundes aus, § 2 Abs 3 K-HeizG für seinen
6. Abschnitt auch solche unter Kesselrecht. Die Eingabe `bundesrecht` erfasst alle vier.

## Kundmachung nach dem gelesenen Text

LGBl Nr. 72/2026 (19. November 2026) ändert unter anderem das Kärntner Heizungsanlagengesetz, nach seinem Titel nicht die K-HeizVO. Sein
Text wurde nicht gelesen. Die am 2. Jänner 2027 abgerufene konsolidierte Fassung des Gesetzes weist noch keine Fassung daraus aus.

## Lesarten

* **Gaskessel über 100 kW (§ 19 Abs 3):** Z 2 („alle 4 Jahre“ für Gasheizkessel) geht Z 3 („alle 2 Jahre“ für alle Heizkessel) als
  besondere Regel vor.
* **Dimensionierung (§ 19 Abs 4):** Der Text verbindet die beiden Fälle, in denen die Prüfung entfällt, mit „oder“. Hat sich
  nur eines geändert, die Anlage oder der Wärmebedarf, entfällt sie nach dem Wortlaut, nach dem Zweck aber nicht: `offen`.
* **Höchstentgelt:** Ein Entgelt ist zulässig, wenn es den Betrag nicht übersteigt. Ob Umsatzsteuer enthalten ist, sagt § 22 nicht.
* **Vier Wochen (§ 6a Abs 2):** 28 Tage ab der Außerbetriebnahme; fällt der rechnerische letzte Tag auf einen freien Tag, ist
  dazwischen `offen` (§ 6a sagt nichts zur Verschiebung).

* **Frühjahr 2020:** Lief die Abmeldefrist in die Zeit vom 22. März bis 30. April 2020, ist eine um höchstens 40 Tage verspätete
  Meldung `offen` (ob die COVID-19-Gesetze sie hemmen, wird nicht entschieden).

## Rechtsprechung

Keine Entscheidung gefunden (abgefragt am 2. Jänner 2027): Die Suchen nach ‚K-HeizVO‘ und ‚Heizungsanlagenverordnung‘ in den Rechtssätzen
und Entscheidungstexten von VwGH, LVwG und VfGH ergaben nichts; beim OGH wurden nur die Rechtssätze abgefragt, ebenfalls ohne Treffer.

## Befunde

* **Inspektion ohne neue Dimensionierungsprüfung** (`entgelt_werte`): Muss die Dimensionierung nicht wiederholt werden, sinkt der
  Höchstbetrag der Inspektion auf denselben Betrag wie bei der Überprüfung nach § 15.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vier Wochen oder ein Monat:** § 6a Abs 2 K-HeizVO gibt für den Eintrag der Außerbetriebnahme vier Wochen, § 20a Abs 5 K-HeizG
  nennt für die Meldung an die Behörde und den Eintrag in das Register einen Monat. Das Modell antwortet dazwischen `offen`.

## Nicht modelliert

* § 19 Abs 2 und 5: Inhalt der Inspektion und des Inspektionsberichts (Anlage 3).
* § 22 regelt nur die Überprüfung nach § 15 und die Inspektion; für die umfassende Überprüfung (§ 16) nennt er keinen Betrag.
* § 6a Abs 1: Eintragung der Stammdaten vor der Inbetriebnahme (Anlage 5).

@nicht-modelliert 20000402/p19/abs2: Inhalt der Inspektion.
@nicht-modelliert 20000402/p19/abs5: Inhalt des Inspektionsberichts.
@nicht-modelliert 20000402/p6a/abs1: Eintragung vor Inbetriebnahme; Zeitpunkt ohne Rechenregel.
-/

-- Modultabelle: §§ 6a Abs 2, 19 und 22 K-HeizVO (Inspektion der Heizung über 20 kW: Intervalle; Höchstentgelt; Abmeldung mittelgroßer Anlagen) | `inspektion_intervalle`, `entgelt_werte`, `krntheizg_abmeldung_frist`

namespace AustrianLawLean.KrntHeizG.Entgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KrntHeizG.Begriffe

/-- § 19 Abs 1 und 3: Intervall der regelmäßigen Inspektion in Jahren. `none`: Betriebsvorschriften des Bundes (`bundesrecht`, § 5a:
der Abschnitt gilt nicht); `some none`: keine Inspektionspflicht (bis 20 kW oder nicht zur Gebäudeheizung verwendet, Abs 1).
`gas`: Gasheizkessel.
@key 20000402/p19/abs1
@key 20000402/p19/abs3 -/
def inspektionJahre (bundesrecht gebaeudeheizung : Bool) (nennwaerme : Nat) (gas : Bool) : Option (Option Nat) :=
  if bundesrecht then none else
  some (if !gebaeudeheizung || nennwaerme ≤ 20 then none
    else if nennwaerme ≤ 100 then some 6
    else if gas then some 4 else some 2)

/-- § 19 Abs 4: Muss die Dimensionierung der Heizkessel wieder geprüft werden? `aenderungAnlage`: Änderungen an der Heizungsanlage;
`aenderungBedarf`: Änderungen beim Wärmebedarf des Gebäudes. Bei der ersten Inspektion ist sie zu prüfen (Abs 2);
hat sich seither nur eines von beiden geändert, ist die Antwort `offen` (Lesarten).
Die Funktion gilt innerhalb des Abschnitts (nicht bei Betriebsvorschriften des Bundes, § 5a).
@key 20000402/p19/abs4 -/
def dimensionierungZuPruefen (erste aenderungAnlage aenderungBedarf : Bool) : Wertung :=
  if erste || (aenderungAnlage && aenderungBedarf) then .ja
  else if aenderungAnlage || aenderungBedarf then .offen
  else .nein

/-- Höchstbeträge des § 22 in Cent: Überprüfung nach § 15, Inspektion, Inspektion ohne Wiederholung der Dimensionierung. -/
structure Tarif where
  ueberpruefung : Nat
  inspektion : Nat
  inspektionOhneDimensionierung : Nat
  deriving DecidableEq, Repr

/-- § 22 in der am Tag `tag` geltenden Fassung; `none` vor dem 1. April 2015 und bei Betriebsvorschriften des Bundes (§ 5a).
@key 20000402/p22/abs1
@key 20000402/p22/abs2 -/
def tarif (bundesrecht : Bool) (tag : Datum) : Option Tarif :=
  if bundesrecht || Datum.lt tag ⟨2015, 4, 1⟩ then none
  else if Datum.lt tag ⟨2022, 2, 1⟩ then some ⟨4500, 7500, 4500⟩
  else if Datum.lt tag ⟨2024, 11, 1⟩ then some ⟨5100, 8400, 5100⟩
  else some ⟨6100, 10000, 6100⟩

/-- § 22 Abs 1: Höchstbetrag für die Überprüfung nach § 15.
@key 20000402/p22/abs1 -/
def hoechstUeberpruefung (bundesrecht : Bool) (tag : Datum) : Option Nat := (tarif bundesrecht tag).map (·.ueberpruefung)

/-- § 22 Abs 2: Höchstbetrag der Inspektion; `wiederholung`: Die Dimensionierung muss geprüft werden.
@key 20000402/p22/abs2 -/
def hoechstInspektion (bundesrecht : Bool) (tag : Datum) (wiederholung : Bool) : Option Nat :=
  (tarif bundesrecht tag).map fun t => if wiederholung then t.inspektion else t.inspektionOhneDimensionierung

/-- § 22: Ist das verlangte Entgelt (in Cent) zulässig? `none`, wo kein Höchstbetrag gilt (vor dem 1. April 2015, § 5a). § 22 Abs 1 nennt
nur Feuerungsanlagen: Motor-Blockheizkraftwerke sind keine (§ 3 Z 22 K-HeizG), für sie darf die Funktion nicht gefragt werden.
@key 20000402/p22/abs1 -/
def entgeltZulaessig (hoechst : Option Nat) (verlangt : Nat) : Option Bool := hoechst.map fun h => decide (verlangt ≤ h)

/-- § 6a Abs 2: Ist die Abmeldung am Tag `gemeldet` rechtzeitig? Die Pflicht trifft Betreiber mittelgroßer Feuerungsanlagen
(`brennstoffwaerme` nach der Zusammenrechnung des § 20a Abs 1 K-HeizG, die nach Art II Abs 2 LGBl. Nr. 21/2018 nicht für vor dem
20. Dezember 2018 in Betrieb genommene oder genehmigte Anlagen gilt; kein Blockheizkraftwerk). Nach vier Wochen, aber innerhalb
des Monats, den § 20a Abs 5 K-HeizG nennt, ist die Antwort `offen`. `none`: keine solche Anlage, Betriebsvorschriften des Bundes
(§ 5a), Außerbetriebnahme vor dem 1. Dezember 2019 oder Meldung vor der Außerbetriebnahme.
@key 20000402/p6a/abs2 -/
def abmeldungRechtzeitig (bundesrecht bhkw : Bool) (brennstoffwaerme : Nat) (ausserBetrieb gemeldet : Datum) : Option Wertung :=
  if bundesrecht || bhkw || !mittelgross brennstoffwaerme || Datum.lt ausserBetrieb Verordnung.giltAb
      || Datum.lt gemeldet ausserBetrieb then none else
  let d := Datum.plusTage ausserBetrieb 28
  let e := Ende.aus d.toTag (endeAvgOderArt5 d).spaet
  let monat := (endeAvgOderArt5 (Datum.plusMonate ausserBetrieb 1)).spaet
  let w := e.rechtzeitig gemeldet.toTag
  some (if w = .nein ∧ (gemeldet.toTag ≤ monat ∨ (Datum.le ausserBetrieb ⟨2020, 4, 30⟩ = true
    ∧ (⟨2020, 3, 22⟩ : Datum).toTag ≤ e.spaet ∧ gemeldet.toTag ≤ e.spaet + 40)) then .offen else w)

/-! ## Sätze -/

/-- Inspektion: bis 20 kW und ohne Gebäudeheizung keine; bis 100 kW alle sechs Jahre; darüber bei Gas alle vier, sonst alle zwei. -/
theorem inspektion_intervalle :
    inspektionJahre false true 20 false = some none ∧ inspektionJahre false true 21 false = some (some 6) ∧
      inspektionJahre false false 25 false = some none ∧
      inspektionJahre false true 100 true = some (some 6) ∧ inspektionJahre false true 101 true = some (some 4) ∧
      inspektionJahre false true 101 false = some (some 2) ∧ inspektionJahre true true 101 false = none ∧
      hoechstUeberpruefung true ⟨2027, 1, 2⟩ = none ∧
      dimensionierungZuPruefen false false false = .nein ∧ dimensionierungZuPruefen true false false = .ja ∧
      dimensionierungZuPruefen false true false = .offen ∧ dimensionierungZuPruefen false false true = .offen ∧
      dimensionierungZuPruefen false true true = .ja := by
  decide +kernel

/-- Höchstentgelte an den Fassungsgrenzen: 45 / 75 / 45 Euro, 51 / 84 / 51 Euro, 61 / 100 / 61 Euro. -/
theorem entgelt_werte :
    hoechstUeberpruefung false ⟨2015, 3, 31⟩ = none ∧ hoechstUeberpruefung false ⟨2015, 4, 1⟩ = some 4500 ∧
      hoechstUeberpruefung false ⟨2022, 1, 31⟩ = some 4500 ∧ hoechstUeberpruefung false ⟨2022, 2, 1⟩ = some 5100 ∧
      hoechstUeberpruefung false ⟨2024, 10, 31⟩ = some 5100 ∧ hoechstUeberpruefung false ⟨2024, 11, 1⟩ = some 6100 ∧
      hoechstInspektion false ⟨2022, 1, 31⟩ true = some 7500 ∧ hoechstInspektion false ⟨2024, 10, 31⟩ true = some 8400 ∧
      hoechstInspektion false ⟨2027, 1, 2⟩ true = some 10000 ∧ hoechstInspektion false ⟨2027, 1, 2⟩ false = some 6100 := by
  decide +kernel

/-- Ein verlangter Betrag von 61,00 Euro ist 2027 für die Überprüfung zulässig, 61,01 Euro nicht. -/
theorem entgelt_zulaessig_grenze :
    entgeltZulaessig (hoechstUeberpruefung false ⟨2027, 1, 2⟩) 6100 = some true ∧
      entgeltZulaessig (hoechstUeberpruefung false ⟨2027, 1, 2⟩) 6101 = some false ∧
      entgeltZulaessig (hoechstUeberpruefung false ⟨2015, 1, 2⟩) 100 = none := by
  decide +kernel

/-- Außerbetriebnahme am Freitag, 5. Februar 2027: bis Freitag, 5. März rechtzeitig, am 6. März verspätet (auch der Monat ist um).
Außerbetriebnahme am Samstag, 6. Februar: rechnerisch Samstag, 6. März, am Montag, 8. März offen. -/
theorem krntheizg_abmeldung_frist :
    abmeldungRechtzeitig false false 2000 ⟨2027, 2, 5⟩ ⟨2027, 3, 5⟩ = some .ja ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = some .nein ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 2, 6⟩ ⟨2027, 3, 6⟩ = some .ja ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 2, 6⟩ ⟨2027, 3, 8⟩ = some .offen ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 2, 6⟩ ⟨2027, 3, 9⟩ = some .nein ∧
      abmeldungRechtzeitig false false 2000 ⟨2019, 11, 30⟩ ⟨2019, 12, 1⟩ = none ∧
      abmeldungRechtzeitig false false 2000 ⟨2020, 3, 2⟩ ⟨2020, 3, 31⟩ = some .offen ∧
      abmeldungRechtzeitig false false 2000 ⟨2020, 3, 2⟩ ⟨2020, 6, 30⟩ = some .nein ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧
      abmeldungRechtzeitig false false 999 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = none ∧
      abmeldungRechtzeitig false true 2000 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = none := by
  decide +kernel

/-- Vier Wochen und der Monat des § 20a Abs 5 K-HeizG: Nach der Außerbetriebnahme am 5. März 2027 enden die vier Wochen am 2. April,
der Monat am 5. April; dazwischen ist die Antwort offen. -/
theorem abmeldung_vier_wochen_und_monat :
    abmeldungRechtzeitig false false 2000 ⟨2027, 3, 5⟩ ⟨2027, 4, 2⟩ = some .ja ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ = some .offen ∧
      abmeldungRechtzeitig false false 2000 ⟨2027, 3, 5⟩ ⟨2027, 4, 6⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Entgelt
