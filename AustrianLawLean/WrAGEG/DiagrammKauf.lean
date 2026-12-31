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
  | ausnOhne
  | genehmigung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.WrAGEG.Genehmigung (`AustrianLawLean.WrAGEG.Genehmigung ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie ausländisch? (Keine österr.\nStaatsbürgerschaft, oder Firma mit Sitz im\nAusland oder überwiegend Ausländern,\noder Verein mit überwiegend Ausländern)" Lage.ausl "LWI40001342" (lg `istAuslaender)
    (frageAusnahme "gemeinsam" "Kaufen Sie mit österreichischem Ehe- oder\neingetr. Partner, oder als Eigentümer-\npartnerschaft mit österr. Partner?" Lage.gemeinsam "LWI40012923" (lg `ausgenommen)
      (.blatt .ausnOhne)
      (frageAusnahme "ewr" "Berechtigt aus einer EU-/EWR-Freiheit,\ndem Aufenthaltsrecht der EU oder einem\nStaatsvertrag?" Lage.nahe "LWI40012923" (lg `ausgenommen)
        (.blatt .ausgenommen)
        (frageAusnahme "staat" "Fremder Staat (mit Gegenseitigkeit) oder\ninternat. Organisation mit Österreich als\nMitglied, für Vertretungszwecke?" Lage.sonst "LWI40012923" (lg `ausgenommen)
          (.blatt .ausnOhne) (.blatt .genehmigung))))
    (.blatt .inland) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LWI40012922" (lg `Art) (.blatt .person) (.blatt .person)
    (frageSicher "buch" "Soll die Miete oder Pacht ins\nGrundbuch eingetragen werden?" Lage.miete "LWI40012922" (lg `artErfasst) (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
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
  | .erben | .mieteFrei | .inland | .ausgenommen | .ausnOhne => .keine
  | .genehmigung => .genehmigung
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .erben => ⟨"erben", "Keine Genehmigung: Das Gesetz gilt\nfür Erwerbe unter Lebenden.", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung: Eine Miete ohne\nGrundbuch ist nicht erfasst.", .ende, "LWI40012922", lg `artErfasst⟩
  | .inland => ⟨"inland", "Keine Genehmigung. Die Staats-\nbürgerschaft weisen Sie nach.", .ende, "LWI40001342", lg `istAuslaender⟩
  | .ausgenommen => ⟨"ausgenommen", "Keine Genehmigung. Der Magistrat bestätigt\ndas auf Verlangen (Negativbestätigung).\nBei Staatsvertrag braucht das Grundbuch\ndiese Bestätigung.", .ende, "LWI40012924", lg `ausgenommen⟩
  | .ausnOhne => ⟨"ausn-ohne", "Keine Genehmigung. Belegen Sie die\nAusnahme (Staatsbürgerschaft, Partner,\nStaat) beim Grundbuch.", .ende, "LWI40012923", lg `ausgenommen⟩
  | .genehmigung => ⟨"genehmigung", "Genehmigung des Magistrats nötig, sonst\nungültig. Keine Frist. Ein Eintrag ohne sie\nwird gelöscht, wenn das Gericht binnen 3\nJahren davon erfährt.", .ende, "LWI40012922", lg `genehmigungNoetig⟩
  | .offen => ⟨"offen", "Offen: Beantragen Sie beim Magistrat\ndie Genehmigung oder die Bestätigung,\ndass keine nötig ist.", .ende, "LWI40012924", lg `genehmigungNoetig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Wien: Was bekommen Sie?\nUnsicher? Beim Magistrat fragen, bevor Sie ins Grundbuch gehen." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Wien: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein.\nVor dem Grundbuch beim Magistrat fragen." Blatt.kasten auslFrage

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Ausnahmen Erwerber)

/-- **Satz:** Der Baum sagt ‚Genehmigung‘ genau, wenn das Modell sie verlangt: Eigentum und Miete mit Grundbuch. -/
theorem wien_kauf_wie_modell (ausl gem ewr staat buch : Bool) :
    (gesamt { leer with ausl := .ofBool ausl, gemeinsam := .ofBool gem, nahe := .ofBool ewr, sonst := .ofBool staat } = .genehmigung ↔
      Genehmigung.genehmigungNoetig true (.mensch (!ausl)) .eigentum ⟨gem, .ofBool ewr, .nein, staat⟩ = .ja) ∧
    (gesamt { leer with was := .miete, miete := .ofBool buch, ausl := .ja, gemeinsam := .ofBool gem, nahe := .ofBool ewr, sonst := .ofBool staat } = .genehmigung ↔
      Genehmigung.genehmigungNoetig true (.mensch false) (if buch then .bestandGrundbuch else .bestandOhneGrundbuch) ⟨gem, .ofBool ewr, .nein, staat⟩ = .ja) := by
  cases ausl <;> cases gem <;> cases ewr <;> cases staat <;> cases buch <;> decide

theorem wien_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, leer, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja, gemeinsam := .ja }, { leer with ausl := .ja }, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .inland, .ausgenommen, .ausnOhne, .genehmigung, .offen] := by
  decide +kernel

theorem wien_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm) = true ∧
    [wasDiagramm, personDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"]] := by
  decide +kernel

end AustrianLawLean.WrAGEG.DiagrammKauf
