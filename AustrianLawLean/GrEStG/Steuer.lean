import AustrianLawLean.EStG.Abzugsteuer
import AustrianLawLean.GGG.Eintragungsgebuehr
import AustrianLawLean.GrEStG.Uebergang

/-!
# Grunderwerbsteuer: Steuerbarkeit, Bemessung und Stufentarif (GrEStG §§ 1, 3, 4, 5, 6, 7)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer
10004531). § 1 (`NOR40269926`), § 3 (`NOR40269927`), § 4 (`NOR40273537`), § 5 (`NOR12049301`),
§ 6 (`NOR40269929`), § 7 (`NOR40273540`).

Zitate:
* **§ 1 Abs 1 Z 1 und 2 GrEStG:** „Der Grunderwerbsteuer unterliegen die folgenden Rechtsvorgänge,
  soweit sie sich auf inländische Grundstücke beziehen: 1. ein Kaufvertrag oder ein anderes
  Rechtsgeschäft, das den Anspruch auf Übereignung begründet, 2. der Erwerb des Eigentums, wenn kein
  den Anspruch auf Übereignung begründendes Rechtsgeschäft vorausgegangen ist,“
* **§ 3 Abs 1 Z 1 lit a GrEStG:** „Von der Besteuerung sind ausgenommen: 1. a) der Erwerb eines
  Grundstückes, wenn der für die Berechnung der Steuer maßgebende Wert 1 100 Euro nicht übersteigt“
* **§ 4 Abs 1 GrEStG:** „Die Steuer ist zu berechnen vom Wert der Gegenleistung (§ 5), mindestens vom
  Wert des Grundstückes (§ 6).“
* **§ 4 Abs 3 Z 1 GrEStG:** „Abweichend von Abs. 1 und 2 ist bei den nachstehend angeführten
  Erwerbsvorgängen betreffend alle anderen Grundstücke die Steuer vom Wert des Grundstückes (§ 6) zu
  berechnen: 1. bei unentgeltlichen Erwerbsvorgängen gemäß § 7 Abs. 1 Z 1 lit. b und c;“
* **§ 5 Abs 1 Z 1 GrEStG:** „Gegenleistung ist 1. bei einem Kauf der Kaufpreis einschließlich der vom
  Käufer übernommenen sonstigen Leistungen und der dem Verkäufer vorbehaltenen Nutzungen,“
* **§ 6 Abs 1 Z 2 GrEStG:** „Als Wert des Grundstückes ist […] 2. bei allen anderen Grundstücken der
  Grundstückswert gemäß Abs. 4 anzusetzen.“
* **§ 7 Abs 1 Z 1 lit a und c GrEStG:** „a) Ein Erwerb gilt als – unentgeltlich, wenn die
  Gegenleistung nicht mehr als 30%, – teilentgeltlich, wenn die Gegenleistung mehr als 30%, aber nicht
  mehr als 70%, – entgeltlich, wenn die Gegenleistung mehr als 70% des Grundstückswertes gemäß § 6
  Abs. 1 Z 2 beträgt.“ und „c) Ein Erwerb unter Lebenden durch den in § 26a Abs. 1 Z 1 des
  Gerichtsgebührengesetzes angeführten Personenkreis gilt als unentgeltlich.“
* **§ 7 Abs 1 Z 2 lit a GrEStG:** „Die Steuer beträgt beim unentgeltlichen Erwerb von Grundstücken –
  für die ersten 250 000 Euro 0,5%, – für die nächsten 150 000 Euro 2%, – darüber hinaus 3,5% des
  Grundstückswertes gemäß § 6 Abs. 1 Z 2. Dies gilt auch bei teilentgeltlichen Erwerben, insoweit
  keine Gegenleistung zu erbringen ist; insoweit eine Gegenleistung zu erbringen ist, gilt Z 3.
  Folgende Erwerbsvorgänge eines Erwerbers innerhalb der letzten fünf Jahre sind durch
  Zusammenrechnung als Vorerwerbe für die Ermittlung des Steuersatzes zu berücksichtigen.“ und
  weiter: „Erwerbe von derselben Person an den Erwerber (vertikale Zusammenrechnung) sowie Erwerbe
  einer wirtschaftlichen Einheit oder Teile einer wirtschaftlichen Einheit – durch zwei oder mehrere
  Erwerbsvorgänge – durch den Erwerber (horizontale Zusammenrechnung), jeweils soweit die Steuer
  nach dieser Litera berechnet wurde. Dabei sind frühere Erwerbe mit ihrem früheren Wert anzusetzen.“
* **§ 7 Abs 1 Z 3 GrEStG:** „In allen übrigen Fällen beträgt die Steuer 3,5%.“
* **§ 204 Abs 1 Satz 2 BAO** (`NOR40246305`, gleich lautend seit mindestens 2016, `NOR40018892`): „Hiebei sind Beträge unter 0,5 Cent
  abzurunden, Beträge ab 0,5 Cent aufzurunden.“ Abs 2: „Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 21. 4. 2026, Ro 2023/16/0008 (Rechtssätze ECLI:AT:VWGH:2026:RO2023160008.J01 bis J09, RIS):
* **J01, Zweck:** Die Zusammenrechnung soll verhindern, dass ein Erwerb auf mehrere Erwerbsvorgänge
  aufgeteilt wird, „indem innerhalb des definierten Zeitraums von fünf Jahren
  (Zusammenrechnungszeitraum) der Stufentarif nur einmal zur Anwendung kommt, wenn von derselben
  Person mehrfach erworben wird oder ein Grundstück (eine wirtschaftliche Einheit) sukzessive
  erworben wird.“ Das trägt die Rechnung des Modells: Der neue Erwerb setzt im Stufentarif dort an,
  wo die Vorerwerbe aufgehört haben (`aufteilen_lohnt_nicht`, `ohne_zusammenrechnung_lohnt_aufteilen`).
* **J05:** Die Zusammenrechnung gilt auch für gleichzeitige Erwerbe.
* **J07 und J09, Zusammentreffen beider Formen:** Werden etwa Hälfteanteile von zwei Personen
  erworben, kommt der Stufentarif für das Grundstück nur einmal zur Anwendung; die Stufen sind „im
  Verhältnis des als Bemessungsgrundlage heranzuziehenden Werts (Grundstückswert) der erworbenen
  Grundstücksanteile“ aufzuteilen, und bei jedem Erwerb zählen nur Vorerwerbe von der jeweiligen
  Person. Das bildet das Modell nicht ab (siehe unten). J08 betrifft die Fassung vor dem AbgÄG 2023.

## Befunde

* **Schenkung an die Tochter (`stufentarif_nie_ueber_regeltarif`):** Der Stufentarif des § 7 Abs 1
  Z 2 lit a ist nie höher als die 3,5 Prozent des Normaltarifs; bei 400 000 Euro Grundstückswert
  sind es 4 250 statt 14 000 Euro (`beispiel_schenkung_tochter`).
* **Kauf vom Vater ist auch „unentgeltlich“ (`familie_kauf_ist_unentgeltlich`):** Wer vom eigenen
  Elternteil zum vollen Preis kauft, zahlt trotzdem nach dem Stufentarif vom Grundstückswert, denn
  § 7 Abs 1 Z 1 lit c macht jeden Erwerb unter Lebenden im begünstigten Personenkreis zum
  unentgeltlichen.
* **Vorerwerbe verteuern (`vorerwerbe_nie_guenstiger`):** Wer in den letzten fünf Jahren schon
  begünstigt erworben hat, zahlt für denselben Erwerb nie weniger (der Tarif ist progressiv).
* **Familie nie teurer als Fremde (`familie_nie_teurer`):** Bei gleichem Wert und gleicher
  Gegenleistung ist der Erwerb im begünstigten Personenkreis nie teurer als ein entgeltlicher Kauf
  unter Fremden (Gegenleistung über 70 Prozent des Werts).
* **Normaler Kauf (`kauf_um_300000`):** 3,5 Prozent der Gegenleistung, mindestens des
  Grundstückswerts; 300 000 Euro Kaufpreis ergeben 10 500 Euro.

**Annahmen:** Alle Beträge in Cent. § 204 BAO rundet den Abgabenbetrag, nicht die Bemessungsgrundlage: gerechnet wird in Tausendstel Cent,
gerundet wird je Steuerfall einmal am Ende (`runden`, die Rundungsfunktion aller GrEStG-Module). `steuer` rechnet für Erwerbsvorgänge, die ab
dem 1. Jänner 2016 verwirklicht werden (§ 18 Abs 2p Satz 1); davor kein Ergebnis (das Wahlrecht nach Satz 3 hat `GrEStG/Tarif`). `betrag` ist
nur der Rechenkern dieser Fassung ohne Tag und beantwortet keine Frage zu einem Vorgang. Die Zusammenrechnung der Vorerwerbe ist im Modell
ein Parameter (die Summe der früheren Werte, soweit nach lit a besteuert, mit dem früheren Wert),
und der neue Erwerb beginnt im Stufentarif hinter den Vorerwerben (Stufenverbrauch, gedeckt durch
VwGH Ro 2023/16/0008 J01 und J03). Der eine Parameter passt nur, wenn alle Vorerwerbe derselben
Zusammenrechnung angehören (alle von derselben Person oder Teile derselben wirtschaftlichen
Einheit). Der Grundstückswert nach § 6 Abs 4
(hochgerechneter Bodenwert, Gebäudewert oder Immobilienpreisspiegel) ist ein Parameter. Bei
teilentgeltlichem Erwerb wird der unentgeltliche Teil als Grundstückswert minus Gegenleistung
angesetzt (Lesart des Satzes „insoweit keine Gegenleistung zu erbringen ist“).

## Nicht modelliert

Land- und forstwirtschaftliche Grundstücke (Einheitswert, § 4 Abs 2, § 7 Abs 1 Z 2 lit d; gerechnet in `GrEStG/Tarif`),
die Befreiungen des § 3 über die Freigrenze hinaus (`GrEStG/Betriebsfreibetrag`, `GrEStG/Ehewohnung`, `GrEStG/Befreiungen`, `GrEStG/Realteilung`), Umgründungen und Anteilsvereinigung
(§ 1 Abs 2 und 3, § 4 Abs 4, § 7 Abs 1 Z 2 lit b und c), Stiftungen (§ 7 Abs 2), Tausch (§ 4 Abs 5),
die Gegenleistung im Einzelnen (§ 5 Abs 2 und 3), Wertermittlung
(§ 6), Steuerschuld und Steuerschuldner (§§ 8, 9), Selbstberechnung und Fälligkeit, nicht zu
ermittelnde Gegenleistung (§ 7 Abs 1 Z 1 lit d, `GrEStG/Tarif`), der Erbanfall als unentgeltlicher Erwerb (§ 7 Abs 1 Z 1 lit b; hier über Gegenleistung 0, siehe `Vermoegen/Belastung`). Bei der Zusammenrechnung: welche Erwerbe in den
Parameter `vorerwerbe` gehören (Fünfjahresfrist ab Entstehen der Steuerschuld, früherer Wert, nur der
nach lit a besteuerte Teil eines teilentgeltlichen Vorerwerbs), die vom Steuerschuldner bekannt
zu gebende Reihenfolge gleichzeitiger Erwerbe und das Zusammentreffen vertikaler und horizontaler
Zusammenrechnung mit der Aufteilung der Stufen nach Grundstückswerten (VwGH Ro 2023/16/0008 J09).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5, 6, 7 GrEStG | `stufentarif_nie_ueber_regeltarif`, `vorerwerbe_nie_guenstiger`, `familie_kauf_ist_unentgeltlich`, `familie_nie_teurer`

namespace AustrianLawLean.GrEStG.Steuer

open GGG.Eintragungsgebuehr (Verhaeltnis beguenstigt)

/-- Rechtsvorgänge, soweit sie hier unterschieden werden (§ 1 Abs 1). -/
inductive Rechtsvorgang where
  /-- Kaufvertrag (§ 1 Abs 1 Z 1). -/
  | kaufvertrag
  /-- Anderes Rechtsgeschäft, das den Anspruch auf Übereignung begründet, etwa Schenkung
      (§ 1 Abs 1 Z 1). -/
  | uebereignungsgeschaeft
  /-- Erwerb des Eigentums ohne vorausgegangenes Rechtsgeschäft (§ 1 Abs 1 Z 2). -/
  | eigentumserwerb
  /-- Ein Vorgang ohne Übereignung, etwa ein Mietvertrag: kein Tatbestand des § 1 Abs 1. -/
  | ohneUebereignung
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Der Vorgang bezieht sich auf ein inländisches Grundstück und ist einer der Z 1 oder 2.
    `false` heißt: kein Tatbestand des Abs 1 Z 1 oder 2; Abs 1 Z 3 bis 5 rechnet `GrEStG/Abtretung`,
    Abs 2 `GrEStG/Verwertungsbefugnis`, Abs 3 `GrEStG/Anteile`.
    @key 10004531/p1/abs1/z1, 10004531/p1/abs1/z2 -/
def steuerbar (v : Rechtsvorgang) (inlandsgrundstueck : Bool) : Bool :=
  inlandsgrundstueck && v != .ohneUebereignung

/-- Entgeltlichkeit nach § 7 Abs 1 Z 1 lit a. -/
inductive Entgeltlichkeit where
  | unentgeltlich
  | teilentgeltlich
  | entgeltlich
  deriving DecidableEq, Repr

/-- Ein Grunderwerb (alle Beträge in Cent). -/
structure Erwerb where
  /-- Gegenleistung (§ 5), etwa der Kaufpreis; 0 bei Schenkung. -/
  gegenleistung : Nat
  /-- Grundstückswert nach § 6 Abs 1 Z 2. -/
  grundstueckswert : Nat
  /-- Verhältnis zum Veräußerer (Personenkreis des § 26a Abs 1 Z 1 GGG); der Erwerb ist unter
      Lebenden. -/
  verhaeltnis : Verhaeltnis
  /-- Summe der Werte der Vorerwerbe innerhalb der letzten fünf Jahre, soweit nach § 7 Abs 1 Z 2
      lit a berechnet (Zusammenrechnung). -/
  vorerwerbe : Nat := 0
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 1 lit a: Einstufung nach dem Verhältnis von Gegenleistung zu Grundstückswert
    (Kreuzmultiplikation: 30 Prozent, 70 Prozent).
    @key 10004531/p7/abs1/strich1, 10004531/p7/abs1/strich2, 10004531/p7/abs1/strich3, 10004531/p7/abs1/s1 -/
def entgeltlichkeit (g w : Nat) : Entgeltlichkeit :=
  if g * 100 ≤ 30 * w then .unentgeltlich
  else if g * 100 ≤ 70 * w then .teilentgeltlich
  else .entgeltlich

/-- § 7 Abs 1 Z 1 lit a und c: Erwerb im begünstigten Personenkreis gilt als unentgeltlich, sonst
    entscheidet die Gegenleistung.
    @key 10004531/p7/abs1/litc -/
def einstufung (e : Erwerb) : Entgeltlichkeit :=
  if beguenstigt e.verhaeltnis then .unentgeltlich
  else entgeltlichkeit e.gegenleistung e.grundstueckswert

/-- § 4 Abs 1 und Abs 3 Z 1: Bemessungsgrundlage. Beim unentgeltlichen und teilentgeltlichen
    Erwerb der Grundstückswert, sonst die Gegenleistung, mindestens der Grundstückswert.
    @key 10004531/p4/abs1, 10004531/p4/abs3/z1 -/
def grundlage (e : Erwerb) : Nat :=
  if einstufung e = .entgeltlich then max e.gegenleistung e.grundstueckswert
  else e.grundstueckswert

/-- Stufentarif, bezogen auf einen Gesamtbetrag `x` (Cent), in Tausendstel Cent: die ersten
    250 000 Euro zu 0,5 Prozent, die nächsten 150 000 Euro zu 2 Prozent, der Rest zu 3,5 Prozent
    (§ 7 Abs 1 Z 2 lit a).
    @key 10004531/p7/z2/lita, 10004531/p7/abs1/z2/lita/s1/satz1 -/
def stufenBetrag (x : Nat) : Nat :=
  min x 25000000 * 5 + (min x 40000000 - min x 25000000) * 20 + (x - min x 40000000) * 35

/-- § 204 Abs 1 Satz 2 BAO: von Tausendstel Cent auf Cent (ab 0,5 Cent aufrunden). -/
def runden (tausendstel : Nat) : Nat := EStG.Abzugsteuer.rundeKaufm tausendstel 1000

/-- Stufentarif auf `w` hinter den Vorerwerben `v`, ungerundet in Tausendstel Cent (§ 7 Abs 1 Z 2 lit a, Zusammenrechnung). -/
def stufenMilli (v w : Nat) : Nat := stufenBetrag (v + w) - stufenBetrag v

/-- Steuer (Cent) auf `w` nach dem Stufentarif, wenn die Vorerwerbe `v` schon in den unteren Stufen liegen; für sich gerundet. -/
def stufenSteuer (v w : Nat) : Nat := runden (stufenMilli v w)

/-- Normaltarif: 3,5 Prozent (§ 7 Abs 1 Z 3), in Cent, für sich gerundet.
    @key 10004531/p7/abs1/z2/litc/satz3 -/
def regelSteuer (x : Nat) : Nat := runden (x * 35)

/-- Die ungerundete Steuer in Tausendstel Cent nach der Fassung ab 2016: unterhalb der Freigrenze von 1 100 Euro keine
    (§ 3 Abs 1 Z 1 lit a), sonst entgeltlich 3,5 Prozent der Bemessungsgrundlage, unentgeltlich der Stufentarif vom Grundstückswert,
    teilentgeltlich der Stufentarif vom unentgeltlichen Teil (Grundstückswert minus Gegenleistung) und 3,5 Prozent der Gegenleistung. -/
def milli (e : Erwerb) : Nat :=
  if grundlage e ≤ 110000 then 0
  else match einstufung e with
    | .entgeltlich => grundlage e * 35
    | .unentgeltlich => stufenMilli e.vorerwerbe e.grundstueckswert
    | .teilentgeltlich => stufenMilli e.vorerwerbe (e.grundstueckswert - e.gegenleistung) + e.gegenleistung * 35

/-- Rechenkern der Fassung ab 2016 in Cent, einmal gerundet. Ohne Tag: das Ergebnis für einen Vorgang liefert `steuer`. -/
def betrag (e : Erwerb) : Nat := runden (milli e)

/-- Die Steuer (Cent) für einen Erwerb unter Lebenden, der am Tag `verwirklicht` verwirklicht wird; `none` vor dem 1. Jänner 2016. -/
def steuer (e : Erwerb) (verwirklicht : Grundlagen.Datum) : Option Nat :=
  if Grundlagen.Datum.lt verwirklicht (Uebergang.stichtag .reform2016) then none else some (betrag e)

/-- Hilfssatz: Der Stufenbetrag wächst mit dem Betrag. -/
theorem stufenBetrag_monoton (x y : Nat) (h : x ≤ y) : stufenBetrag x ≤ stufenBetrag y := by
  simp only [stufenBetrag]
  omega

/-- Befund (§ 7 Abs 1 Z 2 lit a gegen Z 3): Der Stufentarif ist nie höher als die 3,5 Prozent des
    Normaltarifs, auch mit Vorerwerben. -/
theorem stufentarif_nie_ueber_regeltarif (v w : Nat) : stufenSteuer v w ≤ regelSteuer w := by
  simp only [stufenSteuer, stufenMilli, stufenBetrag, regelSteuer, runden, EStG.Abzugsteuer.rundeKaufm]
  omega

/-- Befund (Progression): Mit mehr Vorerwerben ist derselbe Erwerb nie billiger. -/
theorem vorerwerbe_nie_guenstiger (v v' w : Nat) (h : v ≤ v') :
    stufenSteuer v w ≤ stufenSteuer v' w := by
  simp only [stufenSteuer, stufenMilli, stufenBetrag, runden, EStG.Abzugsteuer.rundeKaufm]
  omega

/-- Befund (§ 7 Abs 1 Z 1 lit c): Ein Erwerb unter Lebenden im begünstigten Personenkreis ist stets
    unentgeltlich, auch zum vollen Preis. -/
theorem familie_kauf_ist_unentgeltlich (e : Erwerb) (h : beguenstigt e.verhaeltnis = true) :
    einstufung e = .unentgeltlich := by
  simp [einstufung, h]

/-- Befund: Wäre der Erwerb unter Fremden ein entgeltlicher (Gegenleistung über 70 Prozent des
    Werts), ist der Erwerb im begünstigten Personenkreis zu demselben Wert und derselben
    Gegenleistung nie teurer. -/
theorem familie_nie_teurer (g w v : Nat) (verh : Verhaeltnis) (h : beguenstigt verh = true)
    (hw : 110000 < w) (hg : 70 * w < g * 100) :
    betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := verh, vorerwerbe := v }
      ≤ betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige,
                 vorerwerbe := v } := by
  have e1 : betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := verh,
                     vorerwerbe := v } = stufenSteuer v w := by
    simp [betrag, milli, stufenSteuer, grundlage, einstufung, h, Nat.not_le.mpr hw]
  have h3 : ¬ g * 100 ≤ 30 * w := by omega
  have h4 : ¬ g * 100 ≤ 70 * w := by omega
  have h5 : ¬ max g w ≤ 110000 := by
    have := Nat.le_max_right g w
    omega
  have e2 : betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige,
                     vorerwerbe := v } = regelSteuer (max g w) := by
    simp [betrag, milli, regelSteuer, grundlage, einstufung, beguenstigt, entgeltlichkeit, h3, h4, h5]
  rw [e1, e2]
  have h7 := stufentarif_nie_ueber_regeltarif v w
  have h6 := Nat.le_max_right g w
  simp only [regelSteuer, runden, EStG.Abzugsteuer.rundeKaufm] at h7 ⊢
  omega

/-- Nicht-Leerheit, Kauf: Kaufpreis 300 000 Euro, Grundstückswert 250 000 Euro, ein Fremder:
    entgeltlich, Bemessung 300 000 Euro, Steuer 10 500 Euro. Liegt der Grundstückswert über dem
    Kaufpreis (320 000 Euro), gilt der Grundstückswert: 11 200 Euro. -/
theorem kauf_um_300000 :
    let k : Erwerb := { gegenleistung := 30000000, grundstueckswert := 25000000,
                        verhaeltnis := .sonstige }
    einstufung k = .entgeltlich ∧ grundlage k = 30000000 ∧ steuer k ⟨2026, 3, 1⟩ = some 1050000 ∧
    steuer { k with grundstueckswert := 32000000 } ⟨2026, 3, 1⟩ = some 1120000 := by
  decide

/-- Nicht-Leerheit, Schenkung: Das Haus (Grundstückswert 400 000 Euro) geht an die Tochter. Der
    Stufentarif ergibt 1 250 Euro auf die ersten 250 000 Euro und 3 000 Euro auf die nächsten
    150 000 Euro, zusammen 4 250 Euro. Mit Vorerwerben von 250 000 Euro in den letzten fünf Jahren
    zahlt die Tochter 11 750 Euro (3 000 Euro auf die nächsten 150 000, 8 750 Euro auf den Rest).
    Ein Kauf von einem Fremden zum selben Wert kostet 14 000 Euro; kauft die Tochter zum vollen
    Preis vom Vater, bleibt es bei 4 250 Euro. -/
theorem beispiel_schenkung_tochter :
    let s : Erwerb := { gegenleistung := 0, grundstueckswert := 40000000, verhaeltnis := .geradeLinie }
    einstufung s = .unentgeltlich ∧ betrag s = 425000 ∧
    betrag { s with vorerwerbe := 25000000 } = 1175000 ∧
    betrag { s with gegenleistung := 40000000, verhaeltnis := .sonstige } = 1400000 ∧
    betrag { s with gegenleistung := 40000000 } = 425000 := by
  decide

/-- Befund (VwGH Ro 2023/16/0008 J01): Mit Zusammenrechnung lohnt es sich nicht, einen Erwerb auf
    zwei Erwerbsvorgänge aufzuteilen. Vor der Rundung (in Tausendstel Cent) ergeben beide Teile
    zusammen genau den Betrag für den Erwerb in einem Stück. In Cent weichen sie um höchstens 1 Cent
    ab, weil jeder Vorgang für sich gerundet wird. -/
theorem aufteilen_lohnt_nicht (a b : Nat) :
    stufenMilli 0 a + stufenMilli a b = stufenMilli 0 (a + b) ∧
    stufenSteuer 0 a + stufenSteuer a b ≤ stufenSteuer 0 (a + b) + 1 ∧
    stufenSteuer 0 (a + b) ≤ stufenSteuer 0 a + stufenSteuer a b + 1 := by
  simp only [stufenSteuer, stufenMilli, stufenBetrag, runden, EStG.Abzugsteuer.rundeKaufm]
  omega

/-- Der Rundungscent ist echt: Zwei Erwerbe zu je 1 Euro kosten je 1 Cent (0,5 Cent aufgerundet),
    ein Erwerb von 2 Euro auch nur 1 Cent (die Freigrenze des § 3 ist hier nicht berücksichtigt,
    `stufenSteuer` ist nur der Tarif). -/
theorem aufteilen_rundungscent :
    stufenSteuer 0 100 + stufenSteuer 100 100 = 2 ∧ stufenSteuer 0 200 = 1 := by
  decide

/-- Gegenprobe: Ohne Zusammenrechnung würde die Aufteilung sparen. Zwei Hälften zu je 200 000 Euro
    kosten je 1 000 Euro, zusammen 2 000 Euro, ein Erwerb von 400 000 Euro in einem Stück aber
    4 250 Euro. Genau das soll die Zusammenrechnung verhindern. -/
theorem ohne_zusammenrechnung_lohnt_aufteilen :
    stufenSteuer 0 20000000 + stufenSteuer 0 20000000 = 200000 ∧
    stufenSteuer 0 40000000 = 425000 ∧
    stufenSteuer 0 20000000 + stufenSteuer 20000000 20000000 = 425000 := by
  decide

/-- Nicht-Leerheit, Freigrenze, Teilentgelt und Steuerbarkeit: Ein Grundstück im Wert von
    1 000 Euro ist steuerfrei; verkauft ein Fremder um 200 000 Euro ein Grundstück im Wert von
    250 000 Euro, ist es entgeltlich (mehr als 70 vH, `grundlage` 250 000 Euro mindestens),
    bei 150 000 Euro gegen 250 000 Euro teilentgeltlich (60 vH): Stufentarif auf 100 000 Euro (500 Euro)
    plus 3,5 Prozent von 150 000 Euro (5 250 Euro). Alle drei Einstufungen werden erreicht. -/
theorem beispiel_teilentgelt :
    steuer { gegenleistung := 100000, grundstueckswert := 100000, verhaeltnis := .sonstige } ⟨2026, 3, 1⟩ = some 0 ∧
    einstufung { gegenleistung := 20000000, grundstueckswert := 25000000, verhaeltnis := .sonstige }
      = .entgeltlich ∧
    einstufung { gegenleistung := 15000000, grundstueckswert := 25000000, verhaeltnis := .sonstige }
      = .teilentgeltlich ∧
    steuer { gegenleistung := 15000000, grundstueckswert := 25000000, verhaeltnis := .sonstige } ⟨2016, 1, 1⟩
      = some 575000 ∧
    steuer { gegenleistung := 15000000, grundstueckswert := 25000000, verhaeltnis := .sonstige } ⟨2015, 12, 31⟩
      = none ∧
    einstufung { gegenleistung := 5000000, grundstueckswert := 25000000, verhaeltnis := .sonstige }
      = .unentgeltlich := by
  decide

/-- Beispiele zu § 1: Kaufvertrag und Schenkung über ein Inlandsgrundstück sind steuerbar, ein
    Mietvertrag und ein Auslandsgrundstück nicht. -/
example : steuerbar .kaufvertrag true = true ∧ steuerbar .uebereignungsgeschaeft true = true ∧
    steuerbar .eigentumserwerb true = true ∧ steuerbar .ohneUebereignung true = false ∧
    steuerbar .kaufvertrag false = false := by
  decide

end AustrianLawLean.GrEStG.Steuer
