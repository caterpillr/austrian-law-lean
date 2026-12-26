import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Fischereigesetz: Wirtschaftsbeitrag und Wiener Fischereiausschuss

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 26 (`LWI40008656`), § 32 (`LWI40015038`);
Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 26 Abs 3:** Der Beitrag ist „vom Beitragspflichtigen binnen vier Wochen nach Zustellung der Vorschreibung zu entrichten.“
* **§ 32 Abs 2:** „Die Wahl erfolgt in der Art, dass auf jeden Wahlberechtigten so viele Stimmen entfallen, als die Zahl 2500
  in dem nach Quadratmetern zu berechnenden Flächenausmaß seiner in Wien gelegenen Fischereireviere, beziehungsweise
  Fischwässer enthalten ist.“

## Geltungsbeginn

§ 26 steht im RIS seit 1. Jänner 2014 unverändert; § 32 gilt in dieser Fassung seit 14. Dezember 2021 (die frühere,
`LWI40009801`, weicht im gelesenen Wortlaut nicht in den Zahlen ab). Für Tage davor antworten die Funktionen mit `none`.

## Lesarten

* **Fristen des § 26:** Die Zahlungs- und die Nachfrist sind keine Verfahrensfristen des AVG; offen ist, ob sie an freien Tagen
  nach § 33 Abs 2 AVG oder nach Art 5 EuFrÜb enden (`Grundlagen.Fristende.endeAvgOderArt5`). Die Aufsichtsbeschwerde wird nach
  § 33 Abs 2 AVG gerechnet (Lesart: Verfahrensfrist). Berührt sie die COVID-19-Unterbrechung im Frühjahr 2020, gibt das
  Modell `none`; die übrigen Fristen des § 26 rechnen ohne diese Sonderregeln.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): VwGH kein Treffer, VfGH zwei,
Justiz drei, LVwG fünf. Die drei Entscheidungen des OGH (1 Ob 68/74, 1 Ob 26/91, 5 Ob 193/01w) betreffen Fischereigesetze anderer
Länder. Von den LVwG führt nur LVwG-AV-555/001-2015 das Wiener Fischereigesetz unter seinen Normen (§§ 9, 10, 61 Abs 1); keine
Entscheidung zu diesen Bestimmungen.

## Befunde

* **Eine kleine Fläche gibt keine Stimme (`unter_2500_keine_stimme`):** Wessen Reviere und Fischwässer zusammen unter
  2500 m² liegen, hat keine Stimme, auch wenn er beitragspflichtig ist.
* **Die Flächenschwelle gilt nur ohne Revier:** § 26 Abs 1 verlangt „über 2500 m2“ nur für nicht in die Revierbildung
  einbezogene Fischwässer (`beitragspflichtig`).

## Nicht modelliert

* @nicht-modelliert 20000446/p26/abs1/satz2: „nur einmal“ je Fischwasser; wer von mehreren Beitragspflichtigen zahlt, sagt der
  Satz nicht.
* @nicht-modelliert 20000446/p26/abs1/satz3: Zweckbestimmung des Beitrags ohne Rechtsfolge für Private.
* @nicht-modelliert 20000446/p26/abs2: Bemessung in Hundertteilen der vom Magistrat festgesetzten Grundlage (keine Zahl im Gesetz).
* @nicht-modelliert 20000446/p26/abs6: Vorgehen nach §§ 12 und 16 bei Nichtzahlung (Ermessen).
* @nicht-modelliert 20000446/p32/abs1: Zahl der Mitglieder und Organe (Aufbau ohne Rechtsfolge für Private).
* @nicht-modelliert 20000446/p32/abs3: Bestätigung der Mitgliedschaft.
* §§ 33 bis 36 (Aufgaben, Verzeichnisse, Aufwand, Satzung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 32 Wiener Fischereigesetz: Wirtschaftsbeitrag, Stimmen und Wählbarkeit im Fischereiausschuss | `unter_2500_keine_stimme`, `stimmen_monoton`

namespace AustrianLawLean.WrFischG.Ausschuss

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

def stand26 : Datum := ⟨2014, 1, 1⟩
def stand32 : Datum := ⟨2021, 12, 14⟩

/-! ## Wirtschaftsbeitrag (§ 26) -/

/-- Wer nach § 26 Abs 1 in Frage kommt. -/
inductive Stellung where
  /-- Eigentümer eines verpachteten Eigenreviers (statt seiner zahlt der Pächter). -/
  | eigentuemerVerpachtet
  /-- Eigentümer eines nicht verpachteten Eigenreviers. -/
  | eigentuemerSelbst
  /-- Pächter eines Eigenreviers oder eines Pachtreviers. -/
  | paechter
  /-- Eigentümer, Nutznießer oder Pächter eines nicht in die Revierbildung einbezogenen Fischwassers dieser Fläche. -/
  | ohneRevier (flaecheM2 : Nat)
  /-- Nach § 12 bestellter Bewirtschafter. -/
  | bewirtschafter12
  /-- Fischereiberechtigter bei Bewirtschaftung nach § 23. -/
  | berechtigter23
  deriving DecidableEq, Repr

/-- § 26 Abs 1: Ist ein jährlicher Wirtschaftsbeitrag zu entrichten? „Jeder Eigentümer eines Fischereieigenrevieres, wenn das
    Revier verpachtet ist, der Pächter“: Es zahlt der Eigentümer, bei Verpachtung an seiner Stelle der Pächter.
    @key p26/abs1/satz1 -/
def beitragspflichtig (tag : Datum) (s : Stellung) : Option Bool :=
  if Datum.lt tag stand26 then none else
    match s with
    | .eigentuemerVerpachtet => some false
    | .ohneRevier f => some (decide (2500 < f))
    | _ => some true

/-- § 26 Abs 3: Ende der Zahlungsfrist, vier Wochen (28 Tage) nach Zustellung der Vorschreibung.
    @key p26/abs3 -/
def zahlungsfristEnde (zustellung : Datum) : Option Ende :=
  if Datum.lt zustellung stand26 then none else some (endeAvgOderArt5 (zustellung.plusTage 28))

/-- § 26 Abs 4: Ist die Aufsichtsbeschwerde an die Landesregierung am `tag` rechtzeitig? Zwei Wochen nach Zustellung.
    `none` auch, wenn die Frist die COVID-19-Unterbrechung im Frühjahr 2020 berührt (nicht gerechnet) oder der Tag vor der
    Zustellung liegt.
    @key p26/abs4/satz1 -/
def beschwerdeRechtzeitig (zustellung tag : Datum) : Option Bool :=
  if Datum.lt zustellung stand26 || tag.jahr < 2000 || Datum.lt tag zustellung || GrundverkehrFrist.beruehrt2020 zustellung (zustellung.plusTage 14) then none
  else some (decide (tag.toTag ≤ (fristendeAvg33 (zustellung.plusTage 14)).toTag))

/-- § 26 Abs 4 Satz 2: Der Beitrag ist neu festzusetzen, wenn er unrichtig ermittelt wurde.
    @key p26/abs4/satz2 -/
def neuFestsetzen (tag : Datum) (unrichtigErmittelt : Wertung) : Option Wertung :=
  if Datum.lt tag stand26 then none else some unrichtigErmittelt

/-- § 26 Abs 5: Darf der rückständige Beitrag am `tag` über Antrag des Ausschusses eingetrieben werden? Nur nach Mahnung mit
    Nachfrist von vier Wochen und Hinweis auf die Rechtsfolgen und fruchtlosem Ablauf; in den letzten Tagen offen, wenn das
    Ende der Nachfrist strittig ist. Annahme: Gemahnt wird erst nach Ablauf der Zahlungsfrist des Abs 3 (Zahlungsverzug).
    @key p26/abs5 -/
def eintreibbar (mahnung tag : Datum) (mitFristUndHinweis bezahlt : Bool) : Option Wertung :=
  if Datum.lt mahnung stand26 || tag.jahr < 2000 then none else
    let e := endeAvgOderArt5 (mahnung.plusTage 28)
    some <|
      if !mitFristUndHinweis || bezahlt then nein
      else if tag.toTag ≤ e.frueh then nein else if e.spaet < tag.toTag then ja else offen

/-! ## Stimmen, Wahlvorschläge, Wählbarkeit (§ 32 Abs 2) -/

/-- § 32 Abs 2: Zahl der Stimmen eines Wahlberechtigten nach der Fläche seiner Reviere und Fischwässer in Wien.
    Wahlberechtigt sind die Fischereiausübungsberechtigten
    (`ausuebungsberechtigt`), die einen Wirtschaftsbeitrag zu entrichten haben (§ 26); wer nur beitragspflichtig ist (etwa der
    Fischereiberechtigte bei Bewirtschaftung nach § 23, Lesart), hat keine Stimme.
    @key p32/abs2 -/
def stimmen (tag : Datum) (ausuebungsberechtigt beitragspflichtig : Bool) (flaecheM2 : Nat) : Option Nat :=
  if Datum.lt tag stand32 then none else some (if ausuebungsberechtigt && beitragspflichtig then flaecheM2 / 2500 else 0)

/-- § 32 Abs 2 letzter Satz: Kann der Wahlvorschlag von diesen Wahlberechtigten erstattet werden? Sie brauchen zusammen
    mindestens 5 % der Stimmen. `none` auch bei unmöglicher Eingabe (mehr eigene Stimmen als alle).
    @key p32/abs2 -/
def vorschlagsberechtigt (tag : Datum) (ihreStimmen alleStimmen : Nat) : Option Bool :=
  if Datum.lt tag stand32 || decide (alleStimmen < ihreStimmen) then none
  else some (decide (0 < alleStimmen) && decide (alleStimmen ≤ 20 * ihreStimmen))

/-- § 32 Abs 2 Satz 2: Wählbar ist, wer das 24. Lebensjahr vollendet hat, mit den Fischereiverhältnissen in Wien vertraut,
    österreichischer Staatsbürger und vom Wahlrecht in den Nationalrat nicht ausgeschlossen ist. `alter`: vollendete Jahre am
    Wahltag. Der Satz nennt nur, wer nicht wählbar ist („Wählbar sind nur Personen, die …“): Fehlt eine Voraussetzung, `nein`,
    sonst `offen`, nie `ja`.
    @key p32/abs2 -/
def waehlbar (tag : Datum) (alter : Nat) (vertraut : Wertung) (oesterreicher ausgeschlossen : Bool) : Option Wertung :=
  if Datum.lt tag stand32 then none
  else some (und (ofBool (decide (24 ≤ alter) && oesterreicher && !ausgeschlossen)) (und vertraut offen))

/-! ## Sätze und Beispiele -/

/-- **Satz (§ 32 Abs 2):** Unter 2500 m² gibt es keine Stimme. -/
theorem unter_2500_keine_stimme (tag : Datum) (h : Datum.lt tag stand32 = false) (a p : Bool) (f : Nat) (hf : f < 2500) :
    stimmen tag a p f = some 0 := by
  have : f / 2500 = 0 := Nat.div_eq_of_lt hf
  cases a <;> cases p <;> simp [stimmen, h, this]

/-- **Satz (§ 32 Abs 2):** Mehr Fläche gibt nie weniger Stimmen. -/
theorem stimmen_monoton (tag : Datum) (h : Datum.lt tag stand32 = false) (f g : Nat) (hfg : f ≤ g) :
    ∃ a b, stimmen tag true true f = some a ∧ stimmen tag true true g = some b ∧ a ≤ b := by
  refine ⟨f / 2500, g / 2500, ?_, ?_, Nat.div_le_div_right hfg⟩ <;> simp [stimmen, h]

/-- **Satz (§ 32 Abs 2):** Die Funktion bejaht die Wählbarkeit nie. -/
theorem wrfischg_waehlbar_nie_ja (tag : Datum) (a : Nat) (v : Wertung) (o g : Bool) : waehlbar tag a v o g ≠ some ja := by
  unfold waehlbar
  split
  · simp
  · cases v <;> cases (decide (24 ≤ a) && o && !g) <;> decide

example : stimmen ⟨2026, 5, 1⟩ true true 2499 = some 0 := unter_2500_keine_stimme _ (by decide) _ _ _ (by decide)
example : ∃ a b, stimmen ⟨2026, 5, 1⟩ true true 5000 = some a ∧ stimmen ⟨2026, 5, 1⟩ true true 7500 = some b ∧ a ≤ b :=
  stimmen_monoton _ (by decide) _ _ (by decide)

example : stimmen ⟨2026, 5, 1⟩ true true 2500 = some 1 ∧ stimmen ⟨2026, 5, 1⟩ true true 4999 = some 1 ∧
    stimmen ⟨2026, 5, 1⟩ true true 5000 = some 2 ∧ stimmen ⟨2026, 5, 1⟩ true false 9999 = some 0 ∧
    stimmen ⟨2026, 5, 1⟩ false true 9999 = some 0 ∧
    vorschlagsberechtigt ⟨2026, 5, 1⟩ 5 100 = some true ∧ vorschlagsberechtigt ⟨2026, 5, 1⟩ 4 100 = some false ∧
    vorschlagsberechtigt ⟨2026, 5, 1⟩ 0 0 = some false ∧ vorschlagsberechtigt ⟨2026, 5, 1⟩ 101 100 = none ∧ waehlbar ⟨2026, 5, 1⟩ 24 ja true false = some offen ∧
    waehlbar ⟨2026, 5, 1⟩ 23 ja true false = some nein ∧ waehlbar ⟨2026, 5, 1⟩ 40 ja false false = some nein ∧
    waehlbar ⟨2026, 5, 1⟩ 40 ja true true = some nein ∧ waehlbar ⟨2026, 5, 1⟩ 40 offen true false = some offen := by decide

example : beitragspflichtig ⟨2026, 1, 1⟩ .eigentuemerVerpachtet = some false ∧
    beitragspflichtig ⟨2026, 1, 1⟩ .eigentuemerSelbst = some true ∧
    beitragspflichtig ⟨2026, 1, 1⟩ (.ohneRevier 2500) = some false ∧
    beitragspflichtig ⟨2026, 1, 1⟩ (.ohneRevier 2501) = some true ∧ beitragspflichtig ⟨2026, 1, 1⟩ .paechter = some true ∧
    neuFestsetzen ⟨2026, 5, 1⟩ offen = some offen ∧ neuFestsetzen ⟨2013, 12, 31⟩ ja = none := by decide

-- Zustellung am 7. Jänner 2026: 28 Tage später ist Mittwoch, 4. Februar; 14 Tage später Mittwoch, 21. Jänner.
example : (zahlungsfristEnde ⟨2026, 1, 7⟩).map Ende.frueh = some (Datum.toTag ⟨2026, 2, 4⟩) ∧
    beschwerdeRechtzeitig ⟨2026, 1, 7⟩ ⟨2026, 1, 21⟩ = some true ∧ beschwerdeRechtzeitig ⟨2026, 1, 7⟩ ⟨2026, 1, 22⟩ = some false ∧
    beschwerdeRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 4, 1⟩ = none ∧
    beschwerdeRechtzeitig ⟨2020, 3, 7⟩ ⟨2020, 3, 7⟩ = some true ∧ beschwerdeRechtzeitig ⟨2020, 3, 8⟩ ⟨2020, 3, 8⟩ = none ∧ beschwerdeRechtzeitig ⟨2026, 1, 7⟩ ⟨2026, 1, 6⟩ = none := by
  decide +kernel
example : eintreibbar ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true false = some nein ∧ eintreibbar ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true false = some ja ∧
    eintreibbar ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false false = some nein ∧ eintreibbar ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true = some nein := by
  decide +kernel

-- Stichtage und die Schwelle von 5 %.
example : beschwerdeRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some true ∧ beschwerdeRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = none ∧
    vorschlagsberechtigt ⟨2021, 12, 14⟩ 1 1 = some true ∧ vorschlagsberechtigt ⟨2021, 12, 13⟩ 1 1 = none ∧
    vorschlagsberechtigt ⟨2026, 5, 1⟩ 5 101 = some false ∧
    waehlbar ⟨2021, 12, 14⟩ 30 ja true false = some offen ∧ waehlbar ⟨2021, 12, 13⟩ 30 ja true false = none := by
  decide +kernel

end AustrianLawLean.WrFischG.Ausschuss
