import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Bienenzuchtgesetz (NOeBZG): Mindestabstände der Bienenstände und Wanderbienenstände (§ 2, § 7)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20000612`, LGBl. 6320-5).
Dokumentnummern: § 2 `LNO40004723`, § 7 `LNO40004728`; beide unverändert seit 1. Jänner 2015.

Fassung: § 2 (`LNO40004723`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 7 (`LNO40004728`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 2 Abs 1:** „Bei der Aufstellung von Bienenständen ist gerechnet von der Flugöffnung der Bienenstöcke bis zu den der Flugfront
  gegenüberliegenden Grundgrenzen ein Mindestabstand von 10 m und von den übrigen Seiten ein Mindestabstand zu den anderen
  Grundgrenzen von 5 m einzuhalten. Gegenüber öffentlichen Verkehrsflächen hat der Abstand von allen Seiten des Bienenstocks bis
  zur Grundgrenze mindestens 15 m zu betragen.“
* **§ 2 Abs 2:** „Der Abstand zu den der Flugfront gegenüberliegenden öffentlichen Verkehrsflächen kann, gerechnet von der
  Flugöffnung des Bienenstocks auf 10 m, von den übrigen Seiten des Bienenstocks auf 4 m verringert werden, wenn innerhalb dieser
  Abstände ein die Flugöffnung um wenigstens 2 m überragendes Hindernis (Mauer, Planke, dichte Pflanzung und dergleichen) besteht.“
* **§ 7 Abs 1:** „Wanderbienenstände müssen von anderen Bienenständen mindestens 200 m (Luftlinie) entfernt aufgestellt werden.“
* **§ 7 Abs 2:** „Von der in Abs. 1 vorgeschriebenen Mindestentfernung kann abgegangen werden, wenn und solange dies alle Inhaber
  oder Inhaberinnen benachbarter Bienenstände vereinbaren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Wortlaute stehen im Zwischenspeicher
(`.ris-cache/LNO40004723.txt`, `.ris-cache/LNO40004728.txt`).

**Annahmen (Lesarten):**
(1) Der Abstand wird von der Flugöffnung aus gemessen (§ 2 Abs 1 Satz 1); die Eingabe ist ein Abstand in ganzen Metern.
(2) § 2 Abs 2 Satz 3 („Unter diesen Voraussetzungen kann auch der gegenüber anderen Grundstücken einzuhaltende Abstand auf 4 m
verringert werden“) wird auf die 5 m der übrigen Seiten zu anderen Grundstücken bezogen (**Lesart**). Ob auch die 10 m gegenüber
der Flugfront auf 4 m sinken, sagt der Wortlaut nicht; das Modell lässt sie bei 10 m.
(3) „Kann … verringert werden“ ist eine Befugnis: Mit dem Hindernis darf der Mindestabstand auf den genannten Wert sinken,
ohne Hindernis gilt er unverändert (kein Gegenschluss auf andere Fälle).
(4) Das Hindernis ist eine Tatsache (Eingabe), keine Wertung. Die Beispiele („Mauer, Planke, dichte Pflanzung“) sind nicht
abschließend.
(5) „Wenn und solange“ in § 7 Abs 2 heißt: die Vereinbarung aller Nachbarn ist eine Tatsache, die man für den Zeitpunkt eingibt.

## Geltungsbeginn

Die Fassung gilt für § 2 und § 7 seit 1. Jänner 2015 (RIS-Erfassungsstichtag; beide unverändert seit diesem Tag). Ältere
Fassungen sind nicht geprüft: Das Modell antwortet nur für die heutige Fassung und enthält keinen Stichtag.

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): kein Treffer mit §§ 2 oder 7 des
NÖ Gesetzes in den angezeigten Normen. Entscheidungstexte nicht vollständig gelesen.

## Befunde

* Die Mindestabstände von 10 m (Flugfront), 5 m (übrige Seiten) und 15 m (Verkehrsfläche) gelten ohne Hindernis; ein Hindernis nach § 2 Abs 2 senkt sie nur auf die dort genannten Werte (`noe_hindernis_senkt`, `noe_beispiel_verkehrsflaeche`).
* Ein Wanderbienenstand unter 200 m genügt nur mit Vereinbarung aller Nachbarn (`noe_beispiel_wanderstand`).
* Offen bleibt die Lesart Nr. 2: ob die 10 m gegenüber der Flugfront mit dem Hindernis ebenfalls sinken. Das Modell rechnet die engere Lesart (10 m bleiben); die weitere (4 m) ist nicht als Gegenfunktion gerechnet und steht als offener Punkt im PR-Text.

## Nicht modelliert

* § 2 gilt für Bienenstände; Wanderbienenstände nach § 7 sind in § 2 nicht gesondert genannt (Lesart: beide Vorschriften stehen nebeneinander).
* § 3 (Kennzeichnung), § 4 (Bienenräuberei), § 5 (Aufbewahrung und Transport), § 6 (Wanderung, siehe `NOeBZG/Wanderung`).
* § 11 (zugelassene Bienenrassen durch Verordnung), § 12 Abs 1 Z 1 (Strafbarkeit des Abstands: nur als Verweis, nicht als Tatbestand).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 und 7 NÖ Bienenzuchtgesetz, Mindestabstände der Bienenstände und Wanderbienenstände | `noe_beispiel_flugfront`, `noe_beispiel_verkehrsflaeche`, `noe_beispiel_hindernis_grundgrenze`, `noe_beispiel_wanderstand`, `noe_wanderstand_ohne_vereinbarung`

namespace AustrianLawLean.NOeBZG.Abstand

open AustrianLawLean.Grundlagen (Datum)

/-- Die Lage des Bienenstands zur Grenze, die der Abstand misst (§ 2 Abs 1 und Abs 2). Ob eine Grenze eine öffentliche
    Verkehrsfläche ist, ist eine Tatsache der Eingabe. -/
inductive Lage where
  /-- Die Grundgrenze, die der Flugfront gegenüberliegt (§ 2 Abs 1 Satz 1, 10 m). -/
  | grundgrenzeFlugfront
  /-- Die übrigen Seiten zu anderen Grundgrenzen (§ 2 Abs 1 Satz 1, 5 m). -/
  | grundgrenzeUebrige
  /-- Die öffentliche Verkehrsfläche, der die Flugfront gegenüberliegt (§ 2 Abs 1 Satz 2, 15 m; § 2 Abs 2, 10 m). -/
  | verkehrsflaecheFlugfront
  /-- Die übrigen Seiten gegenüber einer öffentlichen Verkehrsfläche (§ 2 Abs 1 Satz 2, 15 m; § 2 Abs 2, 4 m). -/
  | verkehrsflaecheUebrige
  deriving DecidableEq, Repr

/-- Der Mindestabstand in Metern. `hindernis` ist die Tatsache aus § 2 Abs 2 (ein die Flugöffnung um wenigstens 2 m überragendes
    Hindernis steht innerhalb der Abstände). Die Verringerungen gelten nur mit diesem Hindernis (Lesart Nr. 2 und 3 im Kopf). -/
def mindestMeter (lage : Lage) (hindernis : Bool) : Nat :=
  match lage with
  | .grundgrenzeFlugfront => 10
  | .grundgrenzeUebrige => if hindernis then 4 else 5
  | .verkehrsflaecheFlugfront => if hindernis then 10 else 15
  | .verkehrsflaecheUebrige => if hindernis then 4 else 15

/-- Genügt ein Abstand von `abstand` Metern der Vorschrift für diese Lage? Die Grenze zählt mit (‚mindestens‘). -/
def genuegt (lage : Lage) (hindernis : Bool) (abstand : Nat) : Bool :=
  decide (mindestMeter lage hindernis ≤ abstand)

/-- Die Fassung seit dem 1. Jänner 2015 (Stichtag der Kopfzeile; vor diesem Tag nicht geprüft). -/
def stichtagFassung : Datum := ⟨2015, 1, 1⟩

/-- Wie `genuegt`, aber für einen Stichtag: vor 2015 `none` (nicht geprüft), sonst die heutige Vorschrift. -/
def genuegtAm (stichtag : Datum) (lage : Lage) (hindernis : Bool) (abstand : Nat) : Option Bool :=
  if stichtag.jahr < 2015 then none else some (genuegt lage hindernis abstand)

/-- Was bei einem Abstand genügt, genügt auch bei jedem größeren. -/
theorem noe_genuegt_mono (lage : Lage) (hindernis : Bool) (a b : Nat) (h : genuegt lage hindernis a = true) (hab : a ≤ b) :
    genuegt lage hindernis b = true := by
  unfold genuegt at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Ein Hindernis verringert den Mindestabstand nie; es erlaubt nur, mit weniger Abstand zu bauen. -/
theorem noe_hindernis_senkt (lage : Lage) : mindestMeter lage true ≤ mindestMeter lage false := by
  cases lage <;> simp [mindestMeter] <;> omega

/-- Nicht-Leerheit: Mit 9 m zur Grundgrenze an der Flugfront genügt es nicht, mit 10 m schon. -/
theorem noe_beispiel_flugfront :
    genuegt .grundgrenzeFlugfront false 9 = false ∧ genuegt .grundgrenzeFlugfront false 10 = true := by
  decide

/-- Nicht-Leerheit: Gegenüber einer Verkehrsfläche genügen 4 m nur mit Hindernis; 14 m genügen ohne nicht, 15 m schon. -/
theorem noe_beispiel_verkehrsflaeche :
    genuegt .verkehrsflaecheUebrige true 4 = true ∧ genuegt .verkehrsflaecheUebrige false 4 = false ∧
    genuegt .verkehrsflaecheFlugfront false 14 = false ∧ genuegt .verkehrsflaecheFlugfront false 15 = true := by
  decide

/-- Nicht-Leerheit für § 2 Abs 2: Mit Hindernis genügen 4 m zu einem anderen Grundstück, ohne Hindernis 4 m nicht (5 m schon). -/
theorem noe_beispiel_hindernis_grundgrenze :
    genuegt .grundgrenzeUebrige true 4 = true ∧ genuegt .grundgrenzeUebrige false 4 = false ∧
    genuegt .grundgrenzeUebrige false 5 = true := by
  decide

/-- § 7 Abs 1 und Abs 2: Ein Wanderbienenstand steht mindestens 200 m (Luftlinie) von anderen Bienenständen, außer alle Nachbarn
    haben einer Abweichung zugestimmt (Tatsache `alleVereinbart`, gilt nur für den Zeitpunkt der Prüfung). -/
def wanderstandAbstandGenuegt (luftlinieM : Nat) (alleVereinbart : Bool) : Bool :=
  decide (200 ≤ luftlinieM) || alleVereinbart

/-- Nicht-Leerheit: 199 m genügen nur mit Vereinbarung aller Nachbarn; 200 m genügen immer. -/
theorem noe_beispiel_wanderstand :
    wanderstandAbstandGenuegt 199 false = false ∧ wanderstandAbstandGenuegt 199 true = true ∧
    wanderstandAbstandGenuegt 200 false = true := by
  decide

/-- Ohne Vereinbarung aller Nachbarn (§ 7 Abs 2) genügt jeder Abstand unter 200 m nicht. Ob eine Vereinbarung im Zeitpunkt der Prüfung
    noch gilt („solange“), prüft das Modell nicht: die Eingabe `alleVereinbart` ist dafür der Stand zu diesem Zeitpunkt. -/
theorem noe_wanderstand_ohne_vereinbarung (m : Nat) (h : m < 200) : wanderstandAbstandGenuegt m false = false := by
  unfold wanderstandAbstandGenuegt
  simp only [Bool.or_false, decide_eq_false_iff_not]
  omega

end AustrianLawLean.NOeBZG.Abstand
