import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.WrAGEG.Genehmigung

/-!
# Entscheidungsbaum ‚Grundstück in Wien: Brauche ich eine Genehmigung?‘

Fassung: RIS, Wiener Ausländergrunderwerbsgesetz, Gesetzesnummer `20000055`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 1 (`LWI40012922`), § 2 (`LWI40001342`), § 3 (`LWI40012923`), § 5 (`LWI40012924`).
Der Text ist am 1. Jänner 2027 derselbe.

Die Weichen kommen aus `WrAGEG.Genehmigung`.

## Befunde

* **Befund:** Österreicher brauchen in Wien keine grundverkehrsrechtliche Genehmigung; Wien hat für sie kein solches Gesetz. Zur Widmung oder zu Förderungen sagt der Baum nichts.
* **Befund:** Das Gesetz nennt keine Frist; ohne Genehmigung ist der Erwerb nicht gültig und wird nicht eingetragen.

## Nicht modelliert

* Die Versteigerung (§ 1 Abs 2 und 3) und die Erteilung (§ 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Wien als Entscheidungsbaum | `wien_kauf_wie_modell`, `wien_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.WrAGEG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | person
  | erben
  | mieteFrei
  | inland
  | ausgenommen
  | genehmigung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.WrAGEG.Genehmigung (`AustrianLawLean.WrAGEG.Genehmigung ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer (nicht österreichische\nStaatsbürgerschaft), oder eine Firma oder\nein Verein, der überwiegend Ausländern\ngehört oder im Ausland sitzt?" Lage.ausl "LWI40001342" (lg `istAuslaender) .offen
    (.fragen2 "ausn" "Berechtigt aus EU- oder EWR-Freiheit\noder Staatsvertrag, gemeinsam mit\nösterreichischem Ehegatten oder Partner,\noder ein fremder Staat?" Lage.nahe "LWI40012923" (lg `ausgenommen) .offen
      (.blatt .ausgenommen) (.blatt .genehmigung))
    (.blatt .inland)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LWI40012922" (lg `Art) (.blatt .person) (.blatt .person)
    (.fragen2 "buch" "Soll die Miete oder Pacht ins\nGrundbuch eingetragen werden?" Lage.miete "LWI40012922" (lg `artErfasst) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erben) (.blatt .offen)

/-- Alle Bilder hintereinander. -/
def gesamt (l : Lage) : Blatt :=
  match auswerten l wasBaum with
  | .person =>
    match auswerten l auslFrage with
    | b => b
  | b => b

def Blatt.folge : Blatt → Folge
  | .person => .offen
  | .erben | .mieteFrei | .inland | .ausgenommen => .keine
  | .genehmigung => .genehmigung
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .erben => ⟨"erben", "Keine Genehmigung: Das Gesetz gilt\nfür Erwerbe unter Lebenden.", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung: Eine Miete ohne\nGrundbuch ist nicht erfasst.", .ende, "LWI40012922", lg `artErfasst⟩
  | .inland => ⟨"inland", "Keine Genehmigung. Die Staats-\nbürgerschaft weisen Sie nach.", .ende, "LWI40001342", lg `istAuslaender⟩
  | .ausgenommen => ⟨"ausgenommen", "Keine Genehmigung. Für das Grundbuch\nstellt der Magistrat auf Verlangen\neine Negativbestätigung aus.", .ende, "LWI40012924", lg `ausgenommen⟩
  | .genehmigung => ⟨"genehmigung", "Genehmigung des Magistrats nötig. Ohne\nsie ist der Erwerb nicht gültig und\nwird nicht eingetragen. Keine Frist.", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .offen => ⟨"offen", "Offen: Beantragen Sie beim Magistrat\ndie Genehmigung oder die Bestätigung,\ndass keine nötig ist.", .ende, "LWI40012924", lg `genehmigungNoetig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Wien: Was bekommen Sie?\nUnsicher? Beim Magistrat fragen, bevor Sie ins Grundbuch gehen." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Wien: Wer sind Sie?\nUnsicher? Beim Magistrat fragen, bevor Sie ins Grundbuch gehen." Blatt.kasten auslFrage

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Ausnahmen Erwerber)

/-- **Satz:** Der Baum sagt ‚Genehmigung‘ genau, wenn das Modell sie verlangt: Eigentum, Baurecht und Miete mit Grundbuch. -/
theorem wien_kauf_wie_modell (ausl ausn buch : Bool) :
    (gesamt { leer with ausl := .ofBool ausl, nahe := .ofBool ausn } = .genehmigung ↔
      Genehmigung.genehmigungNoetig true (.mensch (!ausl)) .eigentum ⟨ausn, .nein, .nein, false⟩ = .ja) ∧
    (gesamt { leer with was := .miete, miete := .ofBool buch, ausl := .ja, nahe := .ofBool ausn } = .genehmigung ↔
      Genehmigung.genehmigungNoetig true (.mensch false) (if buch then .bestandGrundbuch else .bestandOhneGrundbuch) ⟨ausn, .nein, .nein, false⟩ = .ja) := by
  cases ausl <;> cases ausn <;> cases buch <;> decide

theorem wien_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, leer, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja }, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .inland, .ausgenommen, .genehmigung, .offen] := by
  decide +kernel

theorem wien_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm) = true ∧
    [wasDiagramm, personDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"]] := by
  decide +kernel

end AustrianLawLean.WrAGEG.DiagrammKauf
