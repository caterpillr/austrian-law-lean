import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.VGVG.Genehmigung

/-!
# Entscheidungsbaum ‚Grundstück in Vorarlberg: Brauche ich eine Genehmigung?‘

Fassung: RIS, Grundverkehrsgesetz (Vorarlberg), Gesetzesnummer `20000597`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 1, § 4 (`LVB40037547`), § 6a (`LVB40037574`), § 7 (`LVB40037550`), § 9 (`LVB40037552`), § 15, § 15a, § 24, § 28.
Der Text ist am 1. Jänner 2027 derselbe.

5 Bilder, die nacheinander gelesen werden; `gesamt` setzt sie zusammen.
Die Weichen kommen aus `VGVG.Genehmigung`.

## Befunde

* **Befund:** Schon der Erwerb von Todes wegen kann genehmigungspflichtig sein, wenn die Erben nicht zu den nächsten Angehörigen gehören (§ 9 Abs 1 lit c und Abs 2). Das Gesetz sagt dort, dass zu genehmigen ist, außer bei Umgehung.
* **Befund:** Wer in Vorarlberg ein unbebautes Bauland-Grundstück bis 800 m² erwirbt, braucht als natürliche Person einmal keine Bebauungserklärung (§ 6a Abs 2 lit a, `vbg_bauland`).

## Zweifel

* Ob ein Erwerb von Todes wegen auch eine Bebauungserklärung nach § 6a braucht, sagt der Text nicht ausdrücklich. Das Bild führt deshalb zu ‚offen‘.

## Nicht modelliert

* Ob genehmigt wird (§§ 6, 8), die Kundmachung für Nichtlandwirte (§ 5), Fristen der Behörde.
* Beteiligungen und Pfandrechte (§ 4 Abs 1 lit f, § 7 Abs 1 lit e und f, § 6a Abs 1 lit c): nur auf der Seite.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Vorarlberg als Entscheidungsbaum | `vbg_land_wie_modell`, `vbg_ausl_wie_modell`, `vbg_bauland`, `vbg_erben_fremd`

set_option autoImplicit false

namespace AustrianLawLean.VGVG.DiagrammKauf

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
  | erbenFremd
  | mieteFrei
  | auslFrei
  | auslGenehmigung
  | lfFrei
  | lfGenehmigung
  | ohne
  | baulandFrei
  | erklaerung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.VGVG.Genehmigung (`AustrianLawLean.VGVG.Genehmigung ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt? (Gleichgestellt: EU-\nRecht und Staatsverträge)" Lage.ausl "LVB40037550" (lg `auslaenderPflicht) .offen
    (.fragen2 "auslausn" "Ausnahme des § 9? Gerade Linie oder\nGeschwister (auch deren Partner),\nOnkel/Tante-Nichte/Neffe als gesetz-\nliche Erben, Ehegatten, Scheidung,\nöffentliche Zwecke, unbebaute Land-\nfläche bis 300 m² (Teilung bewilligt)" Lage.nahe "LVB40037552" (lg `ausnahme9) .offen
      (.blatt .auslFrei) (.blatt .auslGenehmigung))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LVB40037547" (lg `Recht4) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Pachten Sie einen Landwirtschaftsbetrieb\n(oder Acker in einem Verordnungsgebiet),\nmieten Sie Ferienräume oder (als Aus-\nländer) etwas anderes als Ihr ganz-\njähriges Zuhause?" Lage.miete "LVB40037547" (lg `genehmigungspflicht4) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  .fragen2 "naechste" "Sind Sie Kind, Enkel, Eltern, Groß-\neltern oder deren Nachkommen, Urgroß-\nelter, Ehegatte oder Partner der\nverstorbenen Person?" Lage.nahe "LVB40037552" (lg `ausnahme9) .offen
      (.blatt .erbenFrei) (.blatt .erbenFremd)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich (nicht Bauland)?" Lage.lf "LVB40037547" (lg `genehmigungspflicht4) .offen
    (.fragen2 "lfausn" "Ausnahme des § 9? Gerade Linie,\nGeschwister (auch Partner), Onkel/Tante\nals gesetzliche Erben, Ehegatten,\nScheidung, öffentliche Zwecke, Teilung\nbis 300 m² unbebaut (bewilligt)" Lage.sonst "LVB40037552" (lg `ausnahme9) .offen
      (.blatt .lfFrei) (.blatt .lfGenehmigung))
    (.blatt .bauweiter)

def bauBaum : Baum Lage Blatt :=
  .fragen2 "bau" "Ist es ein unbebautes Grundstück,\ndas als Baufläche gewidmet ist?" Lage.bau "LVB40037574" (lg `erklaerungspflicht6a) .offen
      (.fragen2 "bauausn" "Ausnahme? Familie und andere § 9, bis\n800 m² (einmal je Mensch), bis 3000 m²\nneben eigenem Betrieb (einmal je Ort),\nTausch oder Teilung erklärungsfreier\nGründe, nicht bebaubar" Lage.erkl "LVB40037574" (lg `erklaerungspflicht6a) .offen
        (.blatt .baulandFrei) (.blatt .erklaerung))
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
  | .weiter | .erbenFremd | .offen => .offen
  | .erbenFrei | .mieteFrei | .auslFrei | .lfFrei | .ohne | .baulandFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Genehmigung. Fürs Grundbuch\nweisen Sie das Verwandtschafts-\nverhältnis nach. Binnen einem Jahr\nverbüchern.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .erbenFremd => ⟨"erben-fremd", "Offen: Die Erbschaft kann genehmigt\nwerden müssen (dann wird genehmigt,\naußer bei Umgehung). Grundverkehrs-\nbehörde fragen, binnen einem Jahr.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .auslFrei => ⟨"ausl-frei", "Keine Genehmigung. Fürs Grundbuch\nbraucht es meist eine Bestätigung,\ndass keine nötig ist.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag beim Gemeinde-\namt. Unbebautes Bauland: die\nBebauungserklärung beilegen.", .ende, "LVB40037550", lg `auslaenderPflicht⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Fürs Grundbuch\nbraucht es meist eine Bestätigung,\ndass keine nötig ist.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag beim Gemeinde-\namt. Vorher kein Grundbuch.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .ohne => ⟨"ohne", "Keine Genehmigung und keine Erklärung\nnach diesem Gesetz. Fürs Grundbuch\nbei Bauland den Nachweis „bebaut“.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .baulandFrei => ⟨"bauland-frei", "Keine Erklärung nötig. Fürs Grundbuch\neine Bestätigung der Behörde, dass\nkeine nötig ist.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .erklaerung => ⟨"erklaerung", "Schriftliche Erklärung binnen 3 Monaten\nan die Grundverkehrs-Landeskommission:\nBebauung binnen 10 Jahren.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .offen => ⟨"offen", "Offen: Bringen Sie binnen 3 Monaten ab\nVertrag den Antrag beim Gemeindeamt ein\nund fragen Sie, ob eine Erklärung\nfehlt.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩

def wasDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Wer sind Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Erbschaft\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Welcher Grund?\nUnsicher? Antrag oder Erklärung binnen 3 Monaten." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Bauland\nUnsicher? Antrag oder Erklärung binnen 3 Monaten." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Ausnahme Recht4 Recht7 Auslaender Bauausnahme)

/-- **Satz:** Im Land- und Forstbereich folgt die Weiche `genehmigungspflicht4`. -/
theorem vbg_land_wie_modell (lf ausn : Bool) :
    (grund { leer with lf := .ofBool lf, sonst := .ofBool ausn } = .lfGenehmigung ↔
      Genehmigung.genehmigungspflicht4 .eigentum true false ⟨false, lf, false, 100000, false, .ofBool ausn⟩ = .ja) := by
  cases lf <;> cases ausn <;> decide

/-- **Satz:** Bei Ausländern folgt die Weiche `auslaenderPflicht` (Eigentum, ohne Gleichstellung). -/
theorem vbg_ausl_wie_modell (ausn : Bool) :
    (gesamt { leer with ausl := .ja, nahe := .ofBool ausn } = .auslGenehmigung ↔
      Genehmigung.auslaenderPflicht ⟨.eigentum, false, false, false, 0, false, false, .nein, ⟨ausn, false, false, 100000, false, .nein⟩⟩ = .ja) := by
  cases ausn <;> decide +kernel

/-- **Satz:** Die Bauland-Weiche folgt `erklaerungspflicht6a`, auch bei der 800-m²-Grenze. -/
theorem vbg_bauland (ausn : Bool) :
    (grund { leer with bau := .ja, erkl := .ofBool ausn } = .erklaerung ↔
      Genehmigung.erklaerungspflicht6a true ⟨false, 5000, false, false, .nein, .ofBool ausn⟩ = .ja) ∧
    Genehmigung.erklaerungspflicht6a true ⟨true, 800, false, false, .nein, .nein⟩ = .nein ∧
    Genehmigung.erklaerungspflicht6a true ⟨true, 801, false, false, .nein, .nein⟩ = .ja := by
  cases ausn <;> decide

/-- **Befund:** Erben außerhalb der nächsten Angehörigen: Das Bild sagt ‚offen‘, nie ‚frei‘. -/
theorem vbg_erben_fremd (l : Lage) (h : l.was = .erben) (n : l.nahe = .nein) : gesamt l = .erbenFremd ∧ (gesamt l).folge = .offen := by
  have e : auswerten l wasBaum = .erbfall := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erbenFremd := by
    simp [gesamt, e, erbBaum, Baum.fragen2, auswerten, Frage.janein, drei, n, stelle]
  exact ⟨g, by rw [g]; rfl⟩

theorem vbg_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben }, { leer with was := .miete }, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja },
      { leer with lf := .ja, sonst := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja, erkl := .ja }, { leer with bau := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenFremd, .mieteFrei, .auslFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .baulandFrei, .erklaerung, .offen] := by
  decide +kernel

theorem vbg_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["naechste"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.VGVG.DiagrammKauf
