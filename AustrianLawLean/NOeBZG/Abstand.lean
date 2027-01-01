import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Mindestabstand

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
(2) § 2 Abs 2 Satz 2 („Unter diesen Voraussetzungen kann auch der gegenüber anderen Grundstücken einzuhaltende Abstand auf 4 m
verringert werden“) wird auf die 5 m der übrigen Seiten zu anderen Grundstücken bezogen (**Lesart**). Der Satz kann aber auch die 10 m an der
Flugfront erfassen: Mit Hindernis antwortet `genuegt` dort für 4 bis 9 m `offen`.
(3) „Kann … verringert werden“ ist eine Befugnis: Mit dem Hindernis darf der Mindestabstand auf den genannten Wert sinken,
ohne Hindernis gilt er unverändert (kein Gegenschluss auf andere Fälle).
(4) Das Hindernis ist eine Tatsache (Eingabe), keine Wertung. Die Beispiele („Mauer, Planke, dichte Pflanzung“) sind nicht
abschließend.
(5) „Wenn und solange“ in § 7 Abs 2 heißt: die Vereinbarung aller Nachbarn ist eine Tatsache, die man für den Zeitpunkt eingibt.

## Geltungsbeginn

Die Fassung gilt für § 2 und § 7 seit 1. Jänner 2015 (RIS-Erfassungsstichtag; beide unverändert seit diesem Tag). Ältere
Fassungen sind nicht geprüft: `genuegtAm` antwortet vor 2015 `none`.

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): kein Treffer mit §§ 2 oder 7 des
NÖ Gesetzes in den angezeigten Normen. Entscheidungstexte nicht vollständig gelesen.

## Befunde

* Die Mindestabstände von 10 m (Flugfront), 5 m (übrige Seiten) und 15 m (Verkehrsfläche) gelten ohne Hindernis; ein Hindernis nach § 2 Abs 2 erhöht keinen davon (`noe_hindernis_senkt`); die verringerten Werte zeigen `noe_beispiel_verkehrsflaeche` und `noe_beispiel_hindernis_grundgrenze`.
* Ein Wanderbienenstand unter 200 m genügt nur mit Vereinbarung aller Nachbarn (`noe_beispiel_wanderstand`).
* Ob mit Hindernis auch die 10 m an der Flugfront auf 4 m sinken, ist offen (Lesart Nr. 2, `noe_beispiel_flugfront`).

## Nicht modelliert

* § 2 gilt für Bienenstände; Wanderbienenstände nach § 7 sind in § 2 nicht gesondert genannt (Lesart: beide Vorschriften stehen nebeneinander).
* § 3 (Kennzeichnung), § 4 (Bienenräuberei), § 5 (Aufbewahrung und Transport), § 6 (Wanderung, siehe `NOeBZG/Wanderung`).
* § 11 (zugelassene Bienenrassen durch Verordnung), § 12 Abs 1 Z 1 (Strafbarkeit des Abstands: nur als Verweis, nicht als Tatbestand).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 und 7 NÖ Bienenzuchtgesetz, Mindestabstände der Bienenstände und Wanderbienenstände | `noe_beispiel_flugfront`, `noe_beispiel_verkehrsflaeche`, `noe_beispiel_hindernis_grundgrenze`, `noe_beispiel_wanderstand`, `noe_wanderstand_ohne_vereinbarung`

namespace AustrianLawLean.NOeBZG.Abstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Mindestabstand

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
    Hindernis steht innerhalb der Abstände). Die Verringerungen gelten nur mit diesem Hindernis (Lesart Nr. 2 und 3 im Kopf).

@key 20000612/p2/abs1
@key 20000612/p2/abs2 -/
def mindestMeter (lage : Lage) (hindernis : Bool) : Nat :=
  match lage with
  | .grundgrenzeFlugfront => 10
  | .grundgrenzeUebrige => if hindernis then 4 else 5
  | .verkehrsflaecheFlugfront => if hindernis then 10 else 15
  | .verkehrsflaecheUebrige => if hindernis then 4 else 15

/-- Die Vorschrift als Abstandsregel (`Grundlagen.Mindestabstand`): an der Flugfront zur Grundgrenze mit Hindernis zwischen 4 und
    10 m offen (Lesart Nr. 2), sonst die Zahl aus `mindestMeter`.

@key 20000612/p2/abs1
@key 20000612/p2/abs2 -/
def regel (lage : Lage) (hindernis : Bool) : Abstandsregel :=
  if lage = .grundgrenzeFlugfront ∧ hindernis = true then .offenZwischen 4 10 else .mindestens (mindestMeter lage hindernis)

/-- Genügt ein Abstand von `abstand` Metern der Vorschrift für diese Lage? Die Grenze zählt mit (‚mindestens‘). -/
def genuegt (lage : Lage) (hindernis : Bool) (abstand : Nat) : Wertung :=
  match AustrianLawLean.Grundlagen.Mindestabstand.genuegt (regel lage hindernis) abstand with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Wie `genuegt`, aber für einen Stichtag: vor 2015 `none` (nicht geprüft), sonst die heutige Vorschrift. -/
def genuegtAm (stichtag : Datum) (lage : Lage) (hindernis : Bool) (abstand : Nat) : Option Wertung :=
  if stichtag.jahr < 2015 then none else some (genuegt lage hindernis abstand)

example : genuegtAm ⟨2014, 12, 31⟩ .grundgrenzeUebrige false 5 = none ∧ genuegtAm ⟨2015, 1, 1⟩ .grundgrenzeUebrige false 5 = some .ja := by decide

/-- Was bei einem Abstand genügt, genügt auch bei jedem größeren. -/
theorem noe_genuegt_mono (lage : Lage) (hindernis : Bool) (a b : Nat) (h : genuegt lage hindernis a = .ja) (hab : a ≤ b) :
    genuegt lage hindernis b = .ja := by
  have key : AustrianLawLean.Grundlagen.Mindestabstand.genuegt (regel lage hindernis) a = some true := by
    unfold genuegt at h
    split at h <;> first | assumption | exact absurd h (by decide)
  unfold genuegt
  rw [mindestabstand_genuegt_mono _ a b key hab]

/-- Ein Hindernis verringert den Mindestabstand nie; es erlaubt nur, mit weniger Abstand zu bauen. -/
theorem noe_hindernis_senkt (lage : Lage) : mindestMeter lage true ≤ mindestMeter lage false := by
  cases lage <;> simp [mindestMeter] <;> omega

/-- Nicht-Leerheit: Ohne Hindernis genügen an der Flugfront 9 m nicht, 10 m schon; mit Hindernis ist 4 bis 9 m offen, 3 m nicht genug. -/
theorem noe_beispiel_flugfront :
    genuegt .grundgrenzeFlugfront false 9 = .nein ∧ genuegt .grundgrenzeFlugfront false 10 = .ja ∧
    genuegt .grundgrenzeFlugfront true 9 = .offen ∧ genuegt .grundgrenzeFlugfront true 4 = .offen ∧
    genuegt .grundgrenzeFlugfront true 3 = .nein := by
  decide

/-- Nicht-Leerheit: Gegenüber einer Verkehrsfläche genügen mit Hindernis an der Flugfront 10 m, an den übrigen Seiten 4 m; ohne
    Hindernis braucht es 15 m. -/
theorem noe_beispiel_verkehrsflaeche :
    genuegt .verkehrsflaecheUebrige true 4 = .ja ∧ genuegt .verkehrsflaecheUebrige true 3 = .nein ∧
    genuegt .verkehrsflaecheUebrige false 4 = .nein ∧ genuegt .verkehrsflaecheFlugfront true 10 = .ja ∧
    genuegt .verkehrsflaecheFlugfront true 9 = .nein ∧ genuegt .verkehrsflaecheFlugfront false 14 = .nein ∧
    genuegt .verkehrsflaecheFlugfront false 15 = .ja := by
  decide

/-- Nicht-Leerheit für § 2 Abs 2: Mit Hindernis genügen 4 m zu einem anderen Grundstück, ohne Hindernis 4 m nicht (5 m schon). -/
theorem noe_beispiel_hindernis_grundgrenze :
    genuegt .grundgrenzeUebrige true 4 = .ja ∧ genuegt .grundgrenzeUebrige false 4 = .nein ∧
    genuegt .grundgrenzeUebrige false 5 = .ja := by
  decide

/- Die Grenzen der verringerten Abstände. -/
example :
    genuegt .grundgrenzeUebrige true 3 = .nein ∧ genuegt .grundgrenzeFlugfront true 10 = .ja ∧
    genuegt .verkehrsflaecheUebrige false 14 = .nein ∧ genuegt .verkehrsflaecheUebrige false 15 = .ja ∧
    genuegtAm ⟨2015, 1, 1⟩ .grundgrenzeUebrige true 4 = some .ja := by decide

/-- § 7 Abs 1 und Abs 2: Ein Wanderbienenstand steht mindestens 200 m (Luftlinie) von anderen Bienenständen, außer alle Nachbarn
    haben einer Abweichung zugestimmt (Tatsache `alleVereinbart`, gilt nur für den Zeitpunkt der Prüfung).

@key 20000612/p7@LNO40004728/abs1
@key 20000612/p7@LNO40004728/abs2 -/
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
