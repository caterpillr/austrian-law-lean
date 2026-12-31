import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Mandate (§§ 30a, 30c, 30d)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 30a (`LOO40000928`, seit 1. 7. 1998), § 30c (`LOO40019075`, seit 1. 1. 2019), § 30d (`LOO40000931`,
seit 1. 7. 1998), § 69a (`LOO40000933`, seit 1. 7. 1998), Abruf vom 28. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 30a Abs 1**: „wobei das Ausmaß seiner Dienstverpflichtung 50% der regelmäßigen Wochendienstzeit nicht überschreiten darf.“
* **§ 30d Abs 2 Z 2**: „durch Gewährung der erforderlichen freien Zeit bis zum Höchstausmaß von 90 Stunden je Kalenderjahr, bei
  Bürgermeistern bis zum Höchstausmaß von 180 Stunden je Kalenderjahr“.
* **§ 69a Abs 2**: „dass bei Vertragslehrern die Gewährung der erforderlichen freien Zeit bis zum Höchstausmaß von 45
  Unterrichtsstunden, bei Bürgermeistern bis zu 90 Unterrichtsstunden möglich ist.“
* **§ 30d Abs 3**, Satz 2: „Dienstfreistellung darf nur in vollen Stunden gewährt werden.“
* **§ 30d Abs 5**: „soll im Monatsdurchschnitt eines Kalenderhalbjahres acht Stunden, bei Bürgermeistern 16 Stunden nicht
  überschreiten. Die Dienstfreistellung soll im Monatsdurchschnitt eines Kalenderhalbjahres 78 Stunden nicht überschreiten.“
* **§ 30d Abs 6**: „für jeden begonnenen Kalendermonat ein Zwölftel des jährlichen Ausmaßes nach Abs. 2.“

## Geltungsbeginn

`freistellungGenuegt` und `freieZeit` geben vor dem 1. Juli 1998 `none`, `ausserDienstHoheFunktion` vor dem 1. Jänner 2019.

## Rechtsprechung

Abgefragt am 28. 12. 2026 im RIS nach der Norm (Justiz, VwGH, LVwG) zu § 30d: je 0 Treffer. Nach Wortlaut in den Entscheidungstexten wurde nicht gesucht. Ebenso zu §§ 30a, 30c und 69a (LVwG ab 2014): je 0 Treffer.

## Befunde

* **Mandatare in Nationalrat, Bundesrat und Landtag arbeiten höchstens halb**: Bei Vollbeschäftigung genügt eine Freistellung unter 50 % dem § 30a Abs 1 nicht
  (`freistellung_beispiele`).
* **Bürgermeister bekommen die doppelte freie Zeit**: 180 statt 90 Stunden im Kalenderjahr (Vertragslehrer: 90 statt 45 Unterrichtsstunden), anteilig je begonnenem Monat
  (`freieZeit_beispiele`).

## Lesarten

* Die Sollwerte des Abs 5 sind keine harten Grenzen: Ein Überschreiten ist nicht schon unzulässig (`sollGewahrt` sagt nur, ob der Sollwert
  eingehalten ist).
* § 30a Abs 3: „von dem auf den Ablauf von zwei Monaten folgenden Monatsersten beginnend vom Tag der Angelobung“: Die zwei Monate
  laufen ab der Angelobung; außer Dienst ab dem Monatsersten danach. Sie enden hier am Tag mit derselben Zahl (Angelobung am 1. November:
  1. Jänner, außer Dienst ab 1. Februar). Zählt man den Tag der Angelobung mit, wäre es bei einer Angelobung an einem Monatsersten schon
  der 1. Jänner; das entscheidet der Text nicht ausdrücklich.
* § 30d Abs 2: Die Freistellung mit Bezugskürzung ist erst zu gewähren, wenn weder Dienstplanerleichterungen noch die freie Zeit genügen
  (Eingabe `genuegtAnderes`).

## Nicht modelliert

* § 2 (ausgenommene Gruppen wie Lehrlinge, Kollektivvertragsbedienstete): vorausgesetzt ist eine Person, für die das Gesetz gilt und die nicht
  Verwaltungspraktikantin oder Verwaltungspraktikant ist (§ 72a Abs 3 nimmt §§ 15 bis 20, 28 und 30 bis 30d aus).

* § 30a Abs 2, 4 und 5 (Festlegung des Prozentsatzes, Zuweisung eines Arbeitsplatzes, Entscheidung), § 30b (freie Zeit für die
  Bewerbung: ‚erforderlich‘ ohne Zahl), § 69a Abs 1, die Folgen für Urlaub und Vorrückung.
-/

-- Modultabelle: §§ 30a, 30c, 30d OÖ LVBG, Mandate: 50 %, 90 und 180 Stunden | `freistellung_beispiele`, `freieZeit_beispiele`

namespace AustrianLawLean.OoeLVBG.Mandat

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 30a Abs 1: genügt das beantragte Ausmaß der Dienstfreistellung? Die verbleibende Dienstverpflichtung darf 50 % der
    regelmäßigen Wochendienstzeit nicht überschreiten. `beschaeftigung` (Beschäftigungsausmaß) und `prozent` (Freistellung) sind
    Prozente der regelmäßigen Wochendienstzeit. `none`: Beschäftigung über 100 Prozent, Freistellung über der Beschäftigung oder Stichtag vor dem 1. 7. 1998.
    @key 10000420/p30a/abs1
    @nicht-modelliert 10000420/p30a/abs2: Festlegung des Prozentsatzes im Vorhinein; Über- und Unterschreitungen
    @nicht-modelliert 10000420/p30a/abs4: Zuweisung eines gleichwertigen Arbeitsplatzes
    @nicht-modelliert 10000420/p30a/abs5: Entscheidung bei fehlendem Einvernehmen -/
def freistellungGenuegt (stichtag : Datum) (beschaeftigung prozent : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1998, 7, 1⟩ = true ∨ 100 < beschaeftigung ∨ beschaeftigung < prozent then none
  else some (decide (beschaeftigung - prozent ≤ 50))

/-- § 30a Abs 3 Z 1 und 2 (Nationalrat, Bundesrat, Landtag): außer Dienst unter Entfall der Bezüge auf Antrag oder bei Ablehnung des zugewiesenen Arbeitsplatzes.
    @key 10000420/p30a/abs3 -/
def ausserDienstMandat (beantragt lehntZuweisungAb : Bool) : Bool :=
  beantragt || lehntZuweisungAb

/-- § 30a Abs 3 letzter Satz: im Fall der Ablehnung ab dem Monatsersten nach Ablauf von zwei Monaten ab der Angelobung. -/
def wirksamBeiAblehnung (angelobung : Datum) : Datum :=
  let e := angelobung.plusMonate 2
  if e.monat = 12 then ⟨e.jahr + 1, 1, 1⟩ else ⟨e.jahr, e.monat + 1, 1⟩

/-- Die Funktionen des § 30c. -/
inductive Funktion where
  /-- Z 1: Bundespräsident, Mitglied der Bundesregierung oder Staatssekretär. -/
  | bundesPraesidentRegierungStaatssekretaer
  /-- Z 1: Präsident des Rechnungshofs, Präsident des Nationalrats, Obmann eines Klubs des Nationalrats oder Mitglied der
  Volksanwaltschaft. Ein Nationalratsmandat allein zählt nicht (§ 30a). -/
  | rechnungshofNationalratVolksanwaltschaft
  /-- Z 1: Mitglied einer Landesregierung oder Direktor des Landesrechnungshofs. -/
  | landesregierungLandesrechnungshof
  /-- Z 2: Mitglied des Europäischen Parlaments oder bei der Kommission. -/
  | europaParlamentOderKommission
  /-- Erster Präsident des Landtags oder Klubobmann (Z 3), ohne Erklärung nach § 2 Abs 3 Oö. Landes-Bezügegesetz. -/
  | ersterLandtagsPraesidentOderKlubobmann
  /-- Keine der Funktionen des § 30c. -/
  | sonstige
  deriving DecidableEq

/-- § 30c: außer Dienst für die Dauer der Funktion. Für die Erste Präsidentin bzw. den Ersten Präsidenten des Landtags und Klubobleute nur ohne Erklärung nach § 2 Abs 3 Oö.
    Landes-Bezügegesetz 1998.
    @key 10000420/p30c -/
def ausserDienstHoheFunktion (stichtag : Datum) (f : Funktion) (erklaerungAbgegeben : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ = true then none
  else some (match f with
    | .sonstige => false
    | .ersterLandtagsPraesidentOderKlubobmann => !erklaerungAbgegeben
    | _ => true)

/-- § 30d Abs 2 Z 2, Abs 6 und § 69a Abs 2: die freie Zeit in Stunden je Kalenderjahr: 90, für Bürgermeister 180 (Vertragslehrer:
    45 bzw. 90 Unterrichtsstunden), bei kürzerer Ausübung ein
    Zwölftel je begonnenem Monat. `none`: mehr als zwölf Monate oder Stichtag vor dem 1. 7. 1998.
    @key 10000420/p30d/abs6
    @key 10000420/p69a/abs2
    @nicht-modelliert 10000420/p69a/abs1: Schuljahr statt Kalenderjahr bei § 30a Abs 2, dort nicht modelliert -/
def freieZeit (stichtag : Datum) (vertragslehrer buergermeister : Bool) (begonneneMonate : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨1998, 7, 1⟩ = true ∨ 12 < begonneneMonate then none
  else some (((if buergermeister = true then 2 else 1) * (if vertragslehrer = true then 45 else 90) * begonneneMonate : Nat) / (12 : Rat))

/-- § 30d Abs 1, 2 und 4: ist die Dienstfreistellung zu gewähren? Auf Ansuchen mit anteiliger Bezugskürzung, wenn weder
    Dienstplanerleichterungen noch die freie Zeit genügen und der Dienstbetrieb nicht erheblich beeinträchtigt wird. `ja` heißt: zu
    gewähren.
    @key 10000420/p30d/abs1
    @key 10000420/p30d/abs2
    @key 10000420/p30d/abs4 -/
def freistellungZuGewaehren (ansuchenMitKuerzung : Bool) (genuegtAnderes beeintraechtigt : Wertung) : Wertung :=
  if ansuchenMitKuerzung = true then genuegtAnderes.nicht.und beeintraechtigt.nicht else .nein

/-- § 30d Abs 3: die Freistellung verkürzt sich um die gewährte freie Zeit und wird nur in vollen Stunden gewährt. Gerechnet wird
    in ganzen Stunden (Eingaben als ganze Zahlen); eine freie Zeit mit Bruchteilen, wie 37,5 Stunden, erfasst das Modell nicht.
    @key 10000420/p30d/abs3 -/
def freistellungStunden (bedarfStunden freieZeitStunden : Nat) : Nat :=
  bedarfStunden - freieZeitStunden

/-- Die Werte des § 30d Abs 5, um die es geht. -/
inductive Sollwert where
  | freieZeit (buergermeister : Bool)
  | freistellung
  deriving DecidableEq

/-- § 30d Abs 5 Satz 1 und 2: die Sollwerte im Monatsdurchschnitt eines Kalenderhalbjahres in Stunden.
    @key 10000420/p30d/abs5 -/
def sollStunden : Sollwert → Nat
  | .freieZeit true => 16
  | .freieZeit false => 8
  | .freistellung => 78

/-- § 30d Abs 5: ist der Sollwert im Halbjahresschnitt eingehalten (`stundenImHalbjahr` durch sechs)? Kein Verbot. -/
def sollGewahrt (s : Sollwert) (stundenImHalbjahr : Nat) : Bool :=
  decide (stundenImHalbjahr ≤ 6 * sollStunden s)

/-- § 30d Abs 5 Satz 3: in einer Kalenderwoche höchstens die Hälfte der als Monatsdurchschnitt festgelegten Freistellung. -/
def wocheZulaessig (monatsdurchschnittStunden wocheStunden : Nat) : Bool :=
  decide (2 * wocheStunden ≤ monatsdurchschnittStunden)

/-- § 30a Abs 1 und 3: die 50-Prozent-Grenze, Außerdienststellung, Beginn nach zwei Monaten. -/
theorem freistellung_beispiele :
    freistellungGenuegt ⟨2026, 1, 1⟩ 100 49 = some false ∧ freistellungGenuegt ⟨2026, 1, 1⟩ 100 50 = some true ∧
    freistellungGenuegt ⟨2026, 1, 1⟩ 60 9 = some false ∧ freistellungGenuegt ⟨2026, 1, 1⟩ 60 10 = some true ∧
    freistellungGenuegt ⟨2026, 1, 1⟩ 100 101 = none ∧ freistellungGenuegt ⟨2026, 1, 1⟩ 101 60 = none ∧
    freistellungGenuegt ⟨1998, 6, 30⟩ 100 60 = none ∧
    ausserDienstMandat false false = false ∧ ausserDienstMandat false true = true ∧
    wirksamBeiAblehnung ⟨2026, 3, 15⟩ = ⟨2026, 6, 1⟩ ∧ wirksamBeiAblehnung ⟨2026, 11, 1⟩ = ⟨2027, 2, 1⟩ ∧
    wirksamBeiAblehnung ⟨2026, 10, 31⟩ = ⟨2027, 1, 1⟩ := by decide +kernel

/-- § 30c: die Funktionen und die Erklärung. -/
theorem funktion_beispiele :
    ausserDienstHoheFunktion ⟨2026, 1, 1⟩ .europaParlamentOderKommission false = some true ∧
    ausserDienstHoheFunktion ⟨2026, 1, 1⟩ .ersterLandtagsPraesidentOderKlubobmann false = some true ∧
    ausserDienstHoheFunktion ⟨2026, 1, 1⟩ .ersterLandtagsPraesidentOderKlubobmann true = some false ∧
    ausserDienstHoheFunktion ⟨2019, 1, 1⟩ .landesregierungLandesrechnungshof true = some true ∧
    ausserDienstHoheFunktion ⟨2026, 1, 1⟩ .sonstige false = some false ∧
    ausserDienstHoheFunktion ⟨2018, 12, 31⟩ .bundesPraesidentRegierungStaatssekretaer false = none := by decide

/-- § 30d Abs 2, 3, 5 und 6: freie Zeit, Freistellung in vollen Stunden, Sollwerte und Wochenhälfte. -/
theorem freieZeit_beispiele :
    freieZeit ⟨2026, 1, 1⟩ false false 12 = some 90 ∧ freieZeit ⟨2026, 1, 1⟩ false true 12 = some 180 ∧
    freieZeit ⟨2026, 1, 1⟩ false false 5 = some (75 / 2 : Rat) ∧ freieZeit ⟨2026, 1, 1⟩ false true 13 = none ∧ freieZeit ⟨1998, 6, 30⟩ false true 1 = none ∧
    freieZeit ⟨2026, 1, 1⟩ true false 12 = some 45 ∧ freieZeit ⟨2026, 1, 1⟩ true true 12 = some 90 ∧
    freistellungZuGewaehren true .nein .nein = .ja ∧ freistellungZuGewaehren true .ja .nein = .nein ∧
    freistellungZuGewaehren false .nein .nein = .nein ∧ freistellungZuGewaehren true .nein .ja = .nein ∧
    freistellungZuGewaehren true .offen .nein = .offen ∧ freistellungStunden 100 90 = 10 ∧ freistellungStunden 80 90 = 0 ∧
    sollGewahrt (.freieZeit false) 48 = true ∧ sollGewahrt (.freieZeit false) 49 = false ∧ sollGewahrt (.freieZeit true) 96 = true ∧
    sollGewahrt .freistellung 468 = true ∧ sollGewahrt .freistellung 469 = false ∧ wocheZulaessig 78 39 = true ∧
    wocheZulaessig 78 40 = false := by decide +kernel

/-- § 30d Abs 2 Z 2 und Abs 6: Für jede Zahl begonnener Monate haben Bürgermeister doppelt so viel freie Zeit. -/
theorem buergermeister_doppelt : ∀ (l : Bool) (n : Fin 13),
    freieZeit ⟨2026, 1, 1⟩ l true n.val = (freieZeit ⟨2026, 1, 1⟩ l false n.val).map (fun a => 2 * a) := by decide +kernel

example : freieZeit ⟨2026, 1, 1⟩ true true 7 = (freieZeit ⟨2026, 1, 1⟩ true false 7).map (fun a => 2 * a) := buergermeister_doppelt true 7

end AustrianLawLean.OoeLVBG.Mandat
