import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.SbgGVG.Genehmigung
import AustrianLawLean.SbgGVG.Bauland

/-!
# Entscheidungsbaum ‚Grundstück in Salzburg: Brauche ich eine Zustimmung oder Anzeige?‘

Fassung: RIS, Salzburger Grundverkehrsgesetz 2023, Gesetzesnummer `20001397`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 7 (`LSB40029593`), § 11, § 12, § 14 (`LSB40029598`), § 24 (`LSB40029602`), § 28 (`LSB40029604`), § 38 (`LSB40029612`), § 48 (`LSB40029618`), § 51, § 63.
Der Text ist am 1. Jänner 2027 derselbe.

5 Bilder, die nacheinander gelesen werden; `gesamt` setzt sie zusammen.
Die Weichen kommen aus `SbgGVG.Genehmigung` (Land- und Forstwirtschaft) und `SbgGVG.Bauland`.

## Befunde

* **Befund:** Bei Bauland braucht es in Beschränkungsgebieten eine Anzeige, sonst eine Selbsterklärung im Vertrag (§ 14 Abs 4).
* **Befund:** Die Ausnahmen für die Familie sind beim Land- und Forstgrund eng: außer bei Ehegatten nur der ganze Betrieb oder das ganze Grundeigentum (§ 7 Abs 2 Z 1).

## Nicht modelliert

* Ob zugestimmt wird (§§ 8 ff, 25 ff), die Erklärungen und Fristen zur Nutzung (§§ 16 ff), Rechte an Gesellschaften.
* Die 17 Ausnahmen des § 7 Abs 2 im Einzelnen (hier: Ehegatten oder ‚eine andere Ausnahme‘).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Salzburg als Entscheidungsbaum | `sbg_land_wie_modell`, `sbg_bau_wie_modell`, `sbg_ausl_wie_modell`, `sbg_erben_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.SbgGVG.DiagrammKauf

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
  | erbenZustimmung
  | erbenBau
  | mieteFrei
  | auslAnzeige
  | auslZustimmung
  | lfFrei
  | lfZustimmung
  | ohne
  | selbsterklaerung
  | anzeige
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.SbgGVG.Genehmigung (`AustrianLawLean.SbgGVG.Genehmigung ++ n)
def lb (n : Lean.Name) : String := docs `AustrianLawLean.SbgGVG.Bauland (`AustrianLawLean.SbgGVG.Bauland ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt? (Gleichgestellt: EU,\nEWR, Staatsvertrag)" Lage.ausl "LSB40029602" (lb `auslaender24) .offen
    (.fragen2 "auslausn" "Ausnahme? Ehegatte, Partner, Kinder,\nEltern, Großeltern samt Nachkommen (auch\nStief-, Wahl-, Pflegekinder), Miteigentum\n(nicht Wohnungseigentum), Scheidung, mit\nösterreichischem Partner, oder Räume\nmieten bis 6 Monate, für Beruf/Ausbildung" Lage.nahe "LSB40029602" (lb `auslaender24) .offen
      (.blatt .weiter)
      (.fragen2 "beruf" "Wird es Ihr Hauptwohnsitz für die\nArbeit hier oder den Ruhestand danach?" Lage.gemeinsam "LSB40029604" (lb `auslaender24) .offen
        (.blatt .auslAnzeige) (.blatt .auslZustimmung)))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LSB40029598" (lb `Recht) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Land/Forst über 0,5 ha oder mit Gebäude,\nBauland über 10 Jahre, Wohnrecht über\nVerein oder Anteile, oder (Ausländer)\nlänger als 6 Monate?" Lage.miete "LSB40029598" (lb `rechtAnzeige) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  .fragen2 "kreis" "Ehegatte, Partner, Kind, Eltern, Groß-\neltern oder deren Nachkommen, Urgroßeltern,\nStief-, Wahl-, Pflegekind, Ehegatte davon,\nMiteigentümer oder Anerbe?" Lage.nahe "LSB40029612" (lb `erbschaft38) .offen
      (.blatt .erbenFrei)
      (.fragen2 "erblf" "Land- oder Forstgrund, oder sind Sie\nAusländer ohne Gleichstellung?" (fun l => Wertung.oder l.lf l.ausl) "LSB40029612" (lb `erbschaft38) .offen
        (.blatt .erbenZustimmung)
        (.fragen2 "erbbau" "Bauland in einem Beschränkungsgebiet\nfür Zweitwohnungen?" (fun l => Wertung.und l.bau l.ort) "LSB40029612" (lb `erbschaft38) .offen
          (.blatt .erbenBau) (.blatt .erbenFrei)))

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich (auch Hofgebäude)?" Lage.lf "LSB40029593" (lg `zustimmungspflicht) .offen
    (.fragen2 "lfausn" "Ausnahme? Ehegatten oder Partner,\nganzer Hof ungeteilt an Kinder oder\nVerwandte, alle Felder an diese (ohne\neigenen Betrieb), Agrarbehörde, Pacht an\nLandwirt, bis 1000 m² Ergänzung" Lage.sonst "LSB40029593" (lg `zustimmungspflicht) .offen
      (.blatt .lfFrei) (.blatt .lfZustimmung))
    (.blatt .bauweiter)

def bauBaum : Baum Lage Blatt :=
  .fragen2 "bau" "Ist es Baugrund (Bauland oder bebaut,\nnicht Gewerbe-, Industrie- oder Zweit-\nwohnungsgebiet)?" Lage.bau "LSB40029598" (lb `anzeigepflicht14) .offen
      (.fragen2 "zweitwohn" "Liegt es in einer Zweitwohnung-Beschrän-\nkungsgemeinde oder einem -gebiet?" Lage.ort "LSB40029598" (lb `anzeigepflicht14) .offen
        (.fragen2 "bauausn" "Ausnahme? Schenkung oder Übergabe an\nErben (10 Jahre), Garage, bis 100 m²\nAnbau, Miteigentum, Teilung nach Liegen-\nschaftsteilungsgesetz, öffentlicher Zweck" Lage.erkl "LSB40029598" (lb `anzeigepflicht14) .offen
          (.blatt .selbsterklaerung) (.blatt .anzeige))
        (.blatt .selbsterklaerung))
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
  | .weiter | .offen => .offen
  | .erbenFrei | .mieteFrei | .lfFrei | .ohne => .keine
  | .erbenZustimmung | .auslZustimmung | .lfZustimmung => .genehmigung
  | .erbenBau | .auslAnzeige | .anzeige => .anzeige
  | .selbsterklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Zustimmung nötig. Binnen einem\nJahr verbüchern.", .ende, "LSB40029612", lb `erbschaft38⟩
  | .erbenZustimmung => ⟨"erben-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Einantwortung. Genehmigt\nwird, wenn nichts umgangen wird.", .ende, "LSB40029618", lb `erbschaft38⟩
  | .erbenBau => ⟨"erben-bau", "Die Regeln für Zweitwohnsitze gelten:\nAnzeige mit Erklärung, binnen 3 Monaten\nab Einantwortung.", .ende, "LSB40029618", lb `erbschaft38⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Zustimmung und keine Anzeige\nfür diese Miete oder Pacht.", .ende, "LSB40029598", lb `rechtAnzeige⟩
  | .auslAnzeige => ⟨"ausl-anzeige", "Anzeige an die Grundverkehrsbehörde\nbinnen 3 Monaten ab Vertrag, mit\nFrist für die Nutzung.", .ende, "LSB40029604", lb `auslaender24⟩
  | .auslZustimmung => ⟨"ausl-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Vertrag. Bei Feld oder\nBauland gelten deren Regeln dazu.", .ende, "LSB40029602", lb `auslaender24⟩
  | .lfFrei => ⟨"lf-frei", "Keine Zustimmung nach § 7. Die Behörde\nkann das auf Antrag bescheinigen.", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .lfZustimmung => ⟨"lf-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Vertrag bei der Grundver-\nkehrsbehörde. Vorher nicht durchführen.", .ende, "LSB40029618", lg `zustimmungspflicht⟩
  | .ohne => ⟨"ohne", "Für Österreicher keine Pflicht nach\ndiesem Gesetz.", .ende, "LSB40029598", lb `anzeigepflicht14⟩
  | .selbsterklaerung => ⟨"selbst", "Keine Anzeige. Schreiben Sie in den\nVertrag die Selbsterklärung: kein\nBeschränkungsgebiet oder welche\nAusnahme gilt.", .ende, "LSB40029598", lb `selbsterklaerung⟩
  | .anzeige => ⟨"anzeige", "Anzeige an den Grundverkehrsbeauftragten\nmit Erklärung zur Wohnnutzung, binnen\n3 Monaten ab Vertrag.", .ende, "LSB40029598", lb `anzeigepflicht14⟩
  | .offen => ⟨"offen", "Offen: Bringen Sie binnen 3 Monaten\nab Vertrag den Antrag oder die Anzeige\nbei der Grundverkehrsbehörde ein.", .ende, "LSB40029618", lb `anzeigepflicht14⟩

def wasDiagramm : Diagramm :=
  zeichnen "Salzburg: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Salzburg: Wer sind Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Salzburg: Erbschaft\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Salzburg: Welcher Grund?\nUnsicher? Antrag oder Anzeige binnen 3 Monaten." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Salzburg: Bauland\nUnsicher? Antrag oder Anzeige binnen 3 Monaten." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Geschaeft)

/-- **Satz:** Die Land- und Forst-Weiche folgt `zustimmungspflicht`; die Ausnahmen stehen gesammelt in `andereAusnahme`. -/
theorem sbg_land_wie_modell (lf ausn : Bool) :
    (grund { leer with lf := .ofBool lf, sonst := .ofBool ausn } = .lfZustimmung ↔
      Genehmigung.zustimmungspflicht ⟨.eigentum, 100000, false, lf, false, false, .ofBool ausn⟩ = .ja) := by
  cases lf <;> cases ausn <;> decide

/-- **Satz:** Die Bauland-Weichen folgen `anzeigepflicht14` und `selbsterklaerung`. -/
theorem sbg_bau_wie_modell (ort ausn : Bool) :
    let l : Lage := { leer with bau := .ja, ort := .ofBool ort, erkl := .ofBool ausn }
    (grund l = .anzeige ↔ Bauland.anzeigepflicht14 .ja (.ofBool ort) .eigentum (.ofBool ausn) = .ja) ∧
    (grund l = .selbsterklaerung ↔ Bauland.selbsterklaerung .ja (.ofBool ort) (.ofBool ausn) .eigentum = .ja) := by
  cases ort <;> cases ausn <;> decide

/-- **Satz:** Die Ausländer-Weichen folgen `auslaender24`. -/
theorem sbg_ausl_wie_modell (ausn beruf : Bool) :
    let l : Lage := { leer with ausl := .ja, nahe := .ofBool ausn, gemeinsam := .ofBool beruf }
    (gesamt l = .auslZustimmung ↔ Bauland.auslaender24 .ja (.ofBool ausn) (.ofBool beruf) = .zustimmung) ∧
    (gesamt l = .auslAnzeige ↔ Bauland.auslaender24 .ja (.ofBool ausn) (.ofBool beruf) = .anzeige) := by
  cases ausn <;> cases beruf <;> decide

/-- **Satz:** Beim Erwerb von Todes wegen folgt die Zustimmung `erbschaft38`. -/
theorem sbg_erben_wie_modell (kreis lf : Bool) :
    (gesamt { leer with was := .erben, nahe := .ofBool kreis, lf := .ofBool lf } = .erbenZustimmung ↔
      Bauland.erbschaft38 (.ofBool kreis) (.ofBool lf) = .ja) := by
  cases kreis <;> cases lf <;> decide

theorem sbg_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben, lf := .ja }, { leer with was := .erben, bau := .ja, ort := .ja }, { leer with was := .miete },
      { leer with ausl := .ja, gemeinsam := .ja }, { leer with ausl := .ja }, { leer with lf := .ja, sonst := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja }, { leer with bau := .ja, ort := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenZustimmung, .erbenBau, .mieteFrei, .auslAnzeige, .auslZustimmung, .lfFrei, .lfZustimmung, .ohne, .selbsterklaerung, .anzeige, .offen] := by
  decide +kernel

theorem sbg_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["kreis"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.SbgGVG.DiagrammKauf
