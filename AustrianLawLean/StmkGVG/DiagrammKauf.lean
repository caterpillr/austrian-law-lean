import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.StmkGVG.Genehmigung
import AustrianLawLean.StmkGVG.Bauland

/-!
# Entscheidungsbaum ‚Grundstück in der Steiermark: Brauche ich eine Genehmigung?‘

Fassung: RIS, Steiermärkisches Grundverkehrsgesetz, Gesetzesnummer `20000924`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 3 (`LST40018864`), § 5 (`LST40031121`), § 6 (`LST40031122`), § 7 (`LST40031123`), § 14 (`LST40031130`), § 16 (`LST40031132`), § 18 (`LST40031134`), § 23 (`LST40031136`), § 26 (`LST40031137`), § 27, § 30, § 38 (`LST40031142`), § 54.
Der Text ist am 1. Jänner 2027 derselbe.

5 Bilder, die nacheinander gelesen werden; `gesamt` setzt sie zusammen.
Die Weichen kommen aus `StmkGVG.Genehmigung` und `StmkGVG.Bauland`.

## Befunde

* **Befund:** Der Antrag ist binnen einem Monat ab Vertrag nötig (§§ 7, 17 Abs 4, 27).
* **Befund:** Für Kauf und Schenkung in der Familie entfällt die Genehmigung beim Land- und Forstgrund (§ 6 Abs 1 Z 5); bei Fruchtgenuss und Baurecht sagt das Modell ‚offen‘.

## Nicht modelliert

* Ob genehmigt wird (§§ 8 bis 12, 25, 28), die Liste der Vorbehaltsgemeinden und ausgenommenen Katastralgemeinden.
* Der Erwerb von Todes wegen (§§ 39 bis 44) im Einzelnen; nur, wen er trifft (§ 38).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in der Steiermark als Entscheidungsbaum | `stmk_land_wie_modell`, `stmk_bau_wie_modell`, `stmk_ausl_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.StmkGVG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | person
  | erbfall
  | bauweiter
  | weiter
  | erbenFrei
  | erbenPruefen
  | mieteFrei
  | auslGenehmigung
  | auslKg
  | auslAnderes
  | lfFrei
  | lfGenehmigung
  | ohne
  | bauFrei
  | erklaerung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.StmkGVG.Genehmigung (`AustrianLawLean.StmkGVG.Genehmigung ++ n)
def lb (n : Lean.Name) : String := docs `AustrianLawLean.StmkGVG.Bauland (`AustrianLawLean.StmkGVG.Bauland ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt?" Lage.ausl "LST40031137" (lb `auslaender23) .offen
    (.fragen2 "auslfam" "Von Ehegatten, Lebensgefährten, Partner,\nVerwandten in gerader Linie oder bis\nzum 3. Grad der Seitenlinie, oder\nStaatsvertrag?" Lage.nahe "LST40031137" (lb `auslaender23) .offen
      (.blatt .weiter)
      (.fragen2 "auslkg" "In einer ausgenommenen Katastralgemeinde\n(§ 3, etwa Graz) und außerhalb einer\nZweitwohnsitz-Beschränkungszone?" Lage.sonst "LST40031136" (lb `auslaenderAbschnitt) .offen
        (.blatt .auslKg)
        (.fragen2 "auslgrund" "Land- oder Forstgrund oder Bauland?" (fun l => Wertung.oder l.lf l.bau) "LST40031136" (lb `auslaenderAbschnitt) .offen
          (.blatt .auslGenehmigung) (.blatt .auslAnderes))))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LST40031132" (lb `Recht) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Pacht (Land/Forst) über 2 ha und 20 Jahre,\nFeld für andere Nutzung, Bauland über\n20 Jahre oder unbefristet, oder Rechte\nfast wie ein Eigentümer?" Lage.miete "LST40031132" (lb `rechtErklaerung) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  .fragen2 "kreis" "Kind (auch Wahl-/Stiefkind), Enkel, Eltern,\nGroßeltern oder deren Nachkommen,\nUrgroßeltern, Ehegatte, Partner oder\nLebensgefährte der verstorbenen Person?" Lage.nahe "LST40031142" (lb `rechtErklaerung) .offen
      (.blatt .erbenFrei) (.blatt .erbenPruefen)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich genutzt?" Lage.lf "LST40031121" (lg `genehmigungspflicht) .offen
    (.fragen2 "lfkg" "In einer ausgenommenen Katastralgemeinde\n(§ 3, etwa Graz)?" Lage.ort "LST40018864" (lg `genehmigungspflicht) .offen
      (.blatt .lfFrei)
      (.fragen2 "lffam" "Von Ehegatten, Lebensgefährten, Partner,\ngerader Linie, Schwiegereltern, Eltern\nund Wahl-/Stiefkind oder 2. bis 3. Grad\nder Seitenlinie?" Lage.nahe "LST40031122" (lg `familienausnahme) .offen
        (.fragen2 "eigentum" "Bekommen Sie das Eigentum?" (fun l => Wertung.ofBool (l.was == .eigentum)) "LST40031122" (lg `familienausnahme) .offen
          (.blatt .lfFrei) (.blatt .offen))
        (.fragen2 "lfsonst" "Andere Ausnahme? Öffentlicher Zweck,\nBodenreform, Liegenschaftsteilung oder\nhöchstens 3000 m² (mit Zukäufen der\nletzten 7 Jahre daneben)" Lage.sonst "LST40031122" (lg `freistellung) .offen
          (.blatt .lfFrei) (.blatt .lfGenehmigung))))
    (.blatt .bauweiter)

def bauBaum : Baum Lage Blatt :=
  .fragen2 "bau" "Ist es Bauland?" Lage.bau "LST40031132" (lb `erklaerungspflicht16) .offen
      (.fragen2 "zone" "Liegt es in einer Vorbehaltsgemeinde in\neiner Beschränkungszone für Zweit-\nwohnsitze (Gemeinde fragen)?" Lage.freizeit "LST40031130" (lb `erklaerungspflicht16) .offen
        (.fragen2 "bauausn" "Ausnahme? Familie (wie oben), Gastgewerbe,\nöffentlicher Zweck, Teilung, Miteigentum,\nschon vor Festlegung Zweitwohnsitz" Lage.erkl "LST40031134" (lb `erklaerungspflicht16) .offen
          (.blatt .bauFrei) (.blatt .erklaerung))
        (.blatt .ohne))
      (.blatt .ohne)

/-- Die Bilder zum Grund hintereinander. -/
def grund (l : Lage) : Blatt :=
  match auswerten l lfBaum with
  | .bauweiter => auswerten l bauBaum
  | b => b

/-- Alle Bilder hintereinander. -/
def gesamt (l : Lage) : Blatt :=
  match auswerten l wasBaum with
  | .person =>
    match auswerten l auslFrage with
    | .weiter => grund l
    | b => b
  | .erbfall => auswerten l erbBaum
  | b => b

def Blatt.folge : Blatt → Folge
  | .person | .erbfall | .bauweiter => .offen
  | .weiter | .erbenPruefen | .offen => .offen
  | .erbenFrei | .mieteFrei | .auslKg | .auslAnderes | .lfFrei | .ohne | .bauFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Genehmigung. Für das Grundbuch\ndie Verwandtschaft nachweisen.", .ende, "LST40031142", lb `rechtErklaerung⟩
  | .erbenPruefen => ⟨"erben-pruefen", "Offen: Ausländer, oder Bauland in einer\nBeschränkungszone? Dann Antrag binnen\neinem Monat nach Einantwortung. Die\nBehörde fragen.", .ende, "LST40031142", lb `erklaerungspflicht16⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung und keine Erklärung\nfür diese Miete oder Pacht.", .ende, "LST40031132", lb `rechtErklaerung⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen einem\nMonat ab Vertrag bei der Grundverkehrs-\nbehörde. Vorher nicht durchführen.", .ende, "LST40031137", lb `auslaender23⟩
  | .auslKg => ⟨"ausl-kg", "In dieser Katastralgemeinde gilt der\nAusländer-Teil nicht: keine Genehmigung.\nBestätigung verlangen.", .ende, "LST40031136", lb `auslaenderAbschnitt⟩
  | .auslAnderes => ⟨"ausl-anderes", "Kein Feld und kein Bauland: nach diesem\nGesetz keine Genehmigung.", .ende, "LST40031136", lb `auslaenderAbschnitt⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Die Behörde\nbestätigt das auf Antrag (binnen einem\nMonat).", .ende, "LST40031122", lg `genehmigungspflicht⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen einem\nMonat ab Vertrag bei der Grundverkehrs-\nbehörde. Vorher nicht durchführen.", .ende, "LST40031123", lg `genehmigungspflicht⟩
  | .ohne => ⟨"ohne", "Keine Erklärung nach diesem Gesetz.", .ende, "LST40031130", lb `erklaerungspflicht16⟩
  | .bauFrei => ⟨"bau-frei", "Keine Erklärung. Die Behörde bestätigt\ndas auf Antrag (binnen einem Monat).", .ende, "LST40031134", lb `erklaerungspflicht16⟩
  | .erklaerung => ⟨"erklaerung", "Erklärung nötig, binnen einem Monat\nab Vertrag an die Grundverkehrsbehörde.", .ende, "LST40031132", lb `erklaerungspflicht16⟩
  | .offen => ⟨"offen", "Offen: Stellen Sie binnen einem Monat\nab Vertrag den Antrag bei der Grund-\nverkehrsbehörde.", .ende, "LST40031123", lg `antragsfrist⟩

def wasDiagramm : Diagramm :=
  zeichnen "Steiermark: Was bekommen Sie?\nUnsicher? Antrag binnen einem Monat." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Steiermark: Wer sind Sie?\nUnsicher? Antrag binnen einem Monat." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Steiermark: Erbschaft\nUnsicher? Antrag binnen einem Monat." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Steiermark: Welcher Grund?\nUnsicher? Antrag oder Erklärung binnen einem Monat." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Steiermark: Bauland\nUnsicher? Antrag oder Erklärung binnen einem Monat." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Geschaeft Verhaeltnis)

/-- Die Antworten als Geschäft (Eigentum, Inländer): Die übrigen Ausnahmen stehen im Feld `bodenreform`. -/
def geschaeft (lf kg fam sonst : Bool) : Geschaeft :=
  ⟨.eigentum, 100000, 0, .unbefristet, lf, !kg, true, .nein, false, sonst, false, if fam then .geradeLinie else .keines, 0⟩

/-- **Satz:** Die Land- und Forst-Weichen folgen `genehmigungspflicht` (Eigentum). -/
theorem stmk_land_wie_modell (lf fam sonst : Bool) :
    let l : Lage := { leer with lf := .ofBool lf, nahe := .ofBool fam, sonst := .ofBool sonst }
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflicht (geschaeft lf false fam sonst) = some .ja) := by
  cases lf <;> cases fam <;> cases sonst <;> decide

/-- **Satz:** Die Bauland-Weiche folgt `erklaerungspflicht16`. -/
theorem stmk_bau_wie_modell (zone ausn : Bool) :
    (grund { leer with bau := .ja, freizeit := .ofBool zone, erkl := .ofBool ausn } = .erklaerung ↔
      Bauland.erklaerungspflicht16 .ja (.ofBool zone) .eigentum (.ofBool ausn) = .ja) := by
  cases zone <;> cases ausn <;> decide

/-- **Satz:** Die Ausländer-Weichen folgen `auslaender23`, außerhalb einer Beschränkungszone. -/
theorem stmk_ausl_wie_modell (fam kg grund : Bool) :
    (gesamt { leer with ausl := .ja, nahe := .ofBool fam, sonst := .ofBool kg, lf := .ofBool grund } = .auslGenehmigung ↔
      Bauland.auslaender23 .ja (.ofBool grund) .nein (.ofBool kg) .nein (.ofBool fam) = .ja) := by
  cases fam <;> cases kg <;> cases grund <;> decide

theorem stmk_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben }, { leer with was := .miete }, { leer with ausl := .ja, lf := .ja }, { leer with ausl := .ja, sonst := .ja },
      { leer with ausl := .ja }, { leer with lf := .ja, ort := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja, freizeit := .ja, erkl := .ja }, { leer with bau := .ja, freizeit := .ja },
      { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenPruefen, .mieteFrei, .auslGenehmigung, .auslKg, .auslAnderes, .lfFrei, .lfGenehmigung, .ohne, .bauFrei, .erklaerung, .offen] := by
  decide +kernel

theorem stmk_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["kreis"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.StmkGVG.DiagrammKauf
