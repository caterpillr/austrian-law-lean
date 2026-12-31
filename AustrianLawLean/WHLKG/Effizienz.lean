import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Regelung und Gebäudeautomatisierung (§§ 14a, 14b)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer `20000505`). § 14a (`LWI40018230`), § 14b (`LWI40018231`), beide
seit 15. Juli 2026. Frühere Fassungen (vom 14. Juli 2021 bis 14. Juli 2026: `LWI40014756`, `LWI40014757`) sind nicht
modelliert: Vor dem 15. Juli 2026 liefern die Funktionen `none`.

Zitate (wörtlich, gekürzt mit […]):
* **§ 14a Abs 3** (`LWI40018230`): „Die Installation bzw. die Nicht-Installation wegen mangelnder technischer oder wirtschaftlicher
  Realisierbarkeit ist der Behörde von der Gebäudeeigentümerin oder dem Gebäudeeigentümer vor der Inbetriebnahme des neuen
  Wärme- oder Kälteerzeugers anzuzeigen.“
* **§ 14a Abs 4** (`LWI40018230`): „weniger als 10 % und beim Einsatz von Wärmeerzeugern, die mit flüssiger oder gasförmiger fossiler
  Energie betrieben werden, weniger als 30 % der Gesamtkosten des ersetzten Wärmeerzeugers betragen.“
* **§ 14b Abs 1** (`LWI40018231`): „mit einer effektiven Nennleistung von mehr als 290 kW“ […] „mit Systemen für die
  Gebäudeautomatisierung und -steuerung und bis zum 31. Dezember 2027 mit automatischen Beleuchtungssteuerungen ausgerüstet werden“
* **§ 14b Abs 1a** (`LWI40018231`): „mit einer Nennleistung von mehr als 70 kW von der Gebäudeeigentümerin oder dem
  Gebäudeeigentümer bis zum 31. Dezember 2029“
* **§ 14b Abs 3** (`LWI40018231`): „Die wirtschaftliche Realisierbarkeit ist dann gegeben, wenn die Kosten für die Ausrüstung mit
  Systemen für die Gebäudeautomatisierung und -steuerung geringer sind als die dadurch zu erwartenden monetären Einsparungen unter
  Berücksichtigung der erwarteten Lebenszeit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung seit dem 15. Juli 2026 (LGBl. Nr. 25/2026, Art IV: Tag nach der Kundmachung vom 14. Juli 2026).
Nach Art V dieses Gesetzes gelten für die beim Inkrafttreten anhängigen Verfahren die bisherigen Bestimmungen; die Funktionen
setzen voraus, dass kein solches Verfahren vorliegt. Die frühere Fassung des § 14b (`LWI40014757`) verlangte die
Gebäudeautomatisierung für Heizungsanlagen über 290 kW schon bis zum 31. Dezember 2025; die geltende nennt dafür keine Frist mehr.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt (Norm ‚WHLKG‘ und ‚WHeizG‘ sowie Volltext; VwGH, LVwG und VfGH, soweit die Abfrage reicht): keine
Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **§ 14b Abs 1, Beleuchtung.** Die Frist „bis zum 31. Dezember 2027“ steht vor den Beleuchtungssteuerungen; für die Systeme der
  Gebäudeautomatisierung nennt der Satz keine. Das Modell führt sie als bereits bestehende Pflicht.
* **§ 14b Abs 1 und 1a, ‚technisch und wirtschaftlich realisierbar‘.** Die technische Realisierbarkeit ist eine Wertung, die
  wirtschaftliche wird für die Gebäudeautomatisierung nach Abs 3 gerechnet (`realisierbarAutomatisierung`); Abs 3 nennt die
  Beleuchtungssteuerung nicht, für sie ist die Realisierbarkeit eine Wertung.
* **Über 290 kW, Abs 1 neben Abs 1a.** Abs 1a nennt ‚mehr als 70 kW‘ ohne Obergrenze und eine Frist bis 31. Dezember 2029. Das Modell
  wendet über 290 kW die engere Regel des Abs 1 an (dort steht keine spätere Frist); Gegenlesart: Die Frist 2029 gilt für die
  Gebäudeautomatisierung auch über 290 kW.
* **Nennleistung.** Abs 1 sagt „effektiven Nennleistung“, Abs 1a „Nennleistung“; das Modell führt einen Wert und unterscheidet beide nicht.
* **§ 14a Abs 3, „vor der Inbetriebnahme“.** Eine Anzeige am Tag der Inbetriebnahme ist `offen`.

## Befunde

* Die Kostengrenze des § 14a Abs 4 ist für erneuerbare Wärmeerzeuger strenger (10 % statt 30 %), also gilt der Einbau dort seltener
  als wirtschaftlich (`kostengrenze_erneuerbar_strenger`).
* Für Anlagen über 290 kW gilt die Ausrüstung mit Gebäudeautomatisierung ohne Frist, ab mehr als 70 kW bis Ende 2029
  (`automatisierung_stufen`).

## Nicht modelliert

* § 14a Abs 1 (hydraulisches Abgleichssystem als Alternative im Neubau). Die Folge eines fehlenden Belegs für den Nichteinbau
  (§ 14a Abs 3 Satz 2 bis 4) rechnet `belegfolge`.
* § 14b Abs 1b, 1c, 2, 2a, 4 bis 9 (Ausstattungsmerkmale, Wohngebäude, Bewertung, hydraulischer Abgleich): Inhalt ohne Zahl oder
  eigene Rechnung.
* § 14c (Zugang zu Gebäudedaten).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14a, 14b WHLKG 2015 | `automatisierung_stufen`, `kostengrenze_erneuerbar_strenger`, `nichteinbau_ohne_beleg_vorschreiben`

namespace AustrianLawLean.WHLKG.Effizienz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung. -/
def giltAb : Datum := ⟨2026, 7, 15⟩

/-- Womit der neue Wärmeerzeuger betrieben wird; § 14a Abs 4 nennt nur die ersten beiden. -/
inductive Energie where
  | erneuerbar
  | fossilFluessigOderGas
  | andere
  deriving DecidableEq, Repr

/-- § 14a Abs 4: Ist der Einbau selbstregulierender Einrichtungen wirtschaftlich realisierbar? Die Kosten in Cent, die Gesamtkosten des
ersetzten Wärmeerzeugers in Cent. Andere Energieformen nennt der Abs nicht: `offen`.
@key 20000505/p14a/abs4 -/
def regelungWirtschaftlich (stichtag : Datum) (e : Energie) (kosten gesamt : Nat) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some
    (match e with
    | .erneuerbar => if kosten * 10 < gesamt then .ja else .nein
    | .fossilFluessigOderGas => if kosten * 10 < gesamt * 3 then .ja else .nein
    | .andere => .offen)

/-- § 14a Abs 1 und 2: Ist selbstregulierend auszustatten? Neue Gebäude immer, bestehende beim Austausch des Wärme- oder Kälteerzeugers,
beide nur, sofern das technisch und wirtschaftlich realisierbar ist.
@key 20000505/p14a/abs1
@key 20000505/p14a/abs2 -/
def regelungPflicht (stichtag : Datum) (neubau austauschErzeuger : Bool) (realisierbar : Wertung) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (if neubau || austauschErzeuger then realisierbar else .nein)

/-- § 14a Abs 3: Ist die Anzeige (Einbau oder begründeter Nichteinbau) rechtzeitig? Sie muss vor der Inbetriebnahme des neuen Erzeugers
erfolgen.
@key 20000505/p14a/abs3/satz1 -/
def anzeigeRechtzeitig (inbetriebnahme anzeige : Datum) : Option Wertung :=
  if Datum.lt inbetriebnahme giltAb then none else some
    (if Datum.lt anzeige inbetriebnahme then .ja else if anzeige = inbetriebnahme then .offen else .nein)

/-- Was nach der Anzeige des Nichteinbaus geschieht (§ 14a Abs 3 Satz 2 bis 4). -/
inductive Belegfolge where
  /-- Der Nichteinbau ist tragfähig belegt oder die Anzeige verbessert: nach diesen Sätzen folgt nichts weiter. -/
  | keine
  /-- Die Behörde hat zur Verbesserung der Anzeige binnen angemessener Frist aufzufordern. -/
  | aufzufordern
  /-- Die gesetzte Frist läuft noch. -/
  | fristLaeuft
  /-- Von der Realisierbarkeit ist auszugehen, der Einbau ist mit Bescheid vorzuschreiben. -/
  | vorschreiben
  /-- Eine Wertung steht noch aus. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14a Abs 3 Satz 2 bis 4: Der Nichteinbau wegen fehlender Realisierbarkeit ist in der Anzeige zu belegen (`belegTragfaehig`:
schlüssig, vollständig und tragfähig). Fehlt das, fordert die Behörde zur Verbesserung auf; erfolgt sie nicht oder nicht
entsprechend (`verbessert`) innerhalb der Frist, ist von der Realisierbarkeit auszugehen und der Einbau vorzuschreiben.
@key 20000505/p14a/abs3/satz2
@key 20000505/p14a/abs3/satz3
@key 20000505/p14a/abs3/satz4 -/
def belegfolge (stichtag : Datum) (belegTragfaehig : Wertung) (aufgefordert fristAbgelaufen : Bool) (verbessert : Wertung) :
    Option Belegfolge :=
  if Datum.lt stichtag giltAb then none else some
    (match belegTragfaehig with
    | .ja => .keine
    | .offen => .offen
    | .nein =>
      if !aufgefordert then .aufzufordern
      else match verbessert with
        | .ja => .keine
        | .offen => if fristAbgelaufen then .offen else .fristLaeuft
        | .nein => if fristAbgelaufen then .vorschreiben else .fristLaeuft)

/-- § 14b Abs 3: wirtschaftlich, wenn die Kosten geringer sind als die erwarteten Einsparungen über die Lebenszeit (beides in Cent).
@key 20000505/p14b/abs3 -/
def automatisierungWirtschaftlich (kosten einsparungen : Nat) : Bool := decide (kosten < einsparungen)

/-- Was § 14b Abs 1 und 1a für die beiden Ausstattungen verlangen. -/
inductive Pflicht where
  /-- Keine Pflicht nach Abs 1 oder 1a. -/
  | keine
  /-- Die Pflicht besteht, ohne dass der Satz eine Frist nennt. -/
  | besteht
  /-- Bis zu diesem Tag auszurüsten. -/
  | bis (tag : Datum)
  /-- Die Realisierbarkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die beiden Ausstattungen, die Abs 1 und 1a nennen. -/
inductive Ausstattung where
  /-- System für die Gebäudeautomatisierung und -steuerung. -/
  | automatisierung
  /-- Automatische Beleuchtungssteuerung. -/
  | beleuchtung
  deriving DecidableEq, Repr

/-- § 14b Abs 1 (über 290 kW) und Abs 1a (über 70 kW) für Nicht-Wohngebäude; `nennW` ist die Nennleistung der Anlage in Watt.
`realisierbar` ist die Wertung zur angefragten Ausstattung (für die Automatisierung siehe `realisierbarAutomatisierung`).
@key 20000505/p14b/abs1
@key 20000505/p14b/abs1a
@nicht-modelliert 20000505/p14b/abs1b: Auslegungsziele für die Raumklimaqualität
@nicht-modelliert 20000505/p14b/abs1c: Mess- und Kontrollvorrichtungen in Nullemissions- und renovierten Nicht-Wohngebäuden
@nicht-modelliert 20000505/p14b/abs2: Fähigkeiten der Systeme
@nicht-modelliert 20000505/p14b/abs2a: Ausführung der Beleuchtungssteuerung
@nicht-modelliert 20000505/p14b/abs4: Ausstattung neuer und renovierter Wohngebäude
@nicht-modelliert 20000505/p14b/abs5: Bewertung und Dokumentation
@nicht-modelliert 20000505/p14b/abs6: Optimierung bei Einbau oder Ersatz
@nicht-modelliert 20000505/p14b/abs7: hydraulischer Abgleich durch ein befugtes Unternehmen
@nicht-modelliert 20000505/p14b/abs8: Systemanforderungen nach der Richtlinie (EU) 2024/1275
@nicht-modelliert 20000505/p14b/abs9: Informationsangebot -/
def ausruestung (stichtag : Datum) (wohngebaeude : Bool) (nennW : Nat) (realisierbar : Wertung) (a : Ausstattung) : Option Pflicht :=
  if Datum.lt stichtag giltAb then none else some
    (if wohngebaeude || decide (nennW ≤ 70000) then .keine
    else match realisierbar with
      | .nein => .keine
      | .offen => .offen
      | .ja =>
        if decide (290000 < nennW) then (match a with | .automatisierung => .besteht | .beleuchtung => .bis ⟨2027, 12, 31⟩)
        else .bis ⟨2029, 12, 31⟩)

/-- Die technische Wertung und die Rechnung nach § 14b Abs 3 zusammen. Abs 3 rechnet nur die Systeme der
Gebäudeautomatisierung; für die Beleuchtungssteuerung ist die Realisierbarkeit eine Wertung des Aufrufers. -/
def realisierbarAutomatisierung (technisch : Wertung) (kosten einsparungen : Nat) : Wertung :=
  technisch.und (if automatisierungWirtschaftlich kosten einsparungen then .ja else .nein)

/-! ## Sätze -/

/-- Die Kostengrenze ist für erneuerbare Erzeuger strenger: Was dort wirtschaftlich ist, ist es auch bei fossilen. -/
theorem kostengrenze_erneuerbar_strenger (s : Datum) (k g : Nat) (h : regelungWirtschaftlich s .erneuerbar k g = some .ja) :
    regelungWirtschaftlich s .fossilFluessigOderGas k g = some .ja := by
  unfold regelungWirtschaftlich at h ⊢
  by_cases hs : Datum.lt s giltAb
  · simp [hs] at h
  · simp only [hs, Bool.false_eq_true, ite_false, Option.some.injEq] at h ⊢
    by_cases hk : k * 10 < g
    · have h3 : k * 10 < g * 3 := by omega
      simp [h3]
    · simp [hk] at h

example : regelungWirtschaftlich ⟨2026, 12, 30⟩ .fossilFluessigOderGas 99 1000 = some .ja :=
  kostengrenze_erneuerbar_strenger _ _ _ (by decide)
example : regelungWirtschaftlich ⟨2026, 12, 30⟩ .erneuerbar 100 1000 = some .nein ∧
    regelungWirtschaftlich ⟨2026, 12, 30⟩ .fossilFluessigOderGas 299 1000 = some .ja ∧
    regelungWirtschaftlich ⟨2026, 12, 30⟩ .fossilFluessigOderGas 300 1000 = some .nein ∧
    regelungWirtschaftlich ⟨2026, 7, 14⟩ .erneuerbar 1 1000 = none := by decide

/-- Die Stufen der Gebäudeautomatisierung an ihren Grenzen. -/
theorem automatisierung_stufen :
    let s : Datum := ⟨2026, 12, 30⟩
    ausruestung s false 70000 .ja .automatisierung = some .keine ∧
    ausruestung s false 70001 .ja .automatisierung = some (.bis ⟨2029, 12, 31⟩) ∧
    ausruestung s false 290000 .ja .beleuchtung = some (.bis ⟨2029, 12, 31⟩) ∧
    ausruestung s false 290001 .ja .automatisierung = some .besteht ∧
    ausruestung s false 290001 .ja .beleuchtung = some (.bis ⟨2027, 12, 31⟩) ∧
    ausruestung s true 500000 .ja .automatisierung = some .keine := by decide

/-- Sind die Kosten gleich den Einsparungen, ist die Ausrüstung nicht mehr wirtschaftlich. -/
theorem wirtschaftlich_grenze :
    automatisierungWirtschaftlich 999 1000 = true ∧ automatisierungWirtschaftlich 1000 1000 = false ∧
    realisierbarAutomatisierung .ja 1000 1000 = .nein ∧ realisierbarAutomatisierung .offen 1000 1000 = .nein ∧ realisierbarAutomatisierung .offen 1 1000 = .offen ∧
    realisierbarAutomatisierung .ja 1 1000 = .ja := by decide

/-- Ohne Austausch und ohne Neubau besteht keine Pflicht nach § 14a Abs 1 und 2. -/
theorem ohne_anlass (s : Datum) (r : Wertung) (h : Datum.lt s giltAb = false) :
    regelungPflicht s false false r = some .nein := by
  simp [regelungPflicht, h]

example : regelungPflicht ⟨2027, 1, 1⟩ false false .ja = some .nein := ohne_anlass _ _ (by decide)
example : regelungPflicht ⟨2027, 1, 1⟩ false true .ja = some .ja ∧ regelungPflicht ⟨2027, 1, 1⟩ true false .offen = some .offen := by
  decide

/-- Ohne tragfähigen Beleg und ohne ausreichende Verbesserung in der Frist ist der Einbau vorzuschreiben. -/
theorem nichteinbau_ohne_beleg_vorschreiben :
    let s : Datum := ⟨2026, 12, 30⟩
    belegfolge s .nein true true .nein = some .vorschreiben ∧ belegfolge s .nein false false .nein = some .aufzufordern ∧
    belegfolge s .nein true false .nein = some .fristLaeuft ∧ belegfolge s .nein true true .ja = some .keine ∧
    belegfolge s .nein true true .offen = some .offen ∧ belegfolge s .nein true false .offen = some .fristLaeuft ∧
    belegfolge s .ja false false .nein = some .keine ∧ belegfolge s .offen true true .nein = some .offen ∧
    belegfolge ⟨2026, 7, 14⟩ .nein true true .nein = none := by decide

/-- Die Anzeige vor der Inbetriebnahme: am Vortag rechtzeitig, am Tag selbst offen, danach zu spät. -/
theorem anzeige_tage :
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ = some .nein := by decide

-- Am ersten Tag der Fassung gilt die Folge schon.
example : belegfolge giltAb .ja false false .offen = some .keine := by decide +kernel

end AustrianLawLean.WHLKG.Effizienz
