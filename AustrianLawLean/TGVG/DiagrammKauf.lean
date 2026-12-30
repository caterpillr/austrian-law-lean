import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.TGVG.Pflichten

/-!
# Entscheidungsbaum ‚Grundstück in Tirol: Brauche ich eine Genehmigung?‘

Fassung: RIS, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 1, § 4 (`LTI40050725`), § 5 (`LTI40050726`), § 9 (`LTI40046998`), § 10 (`LTI40038838`), § 12 (`LTI40050731`), § 14a (`LTI40050733`), § 15, § 16, § 23, § 31, § 36.
Der Text ist am 1. Jänner 2027 derselbe.

Drei Bilder: (1) Was erwerben Sie und wer sind Sie? (2) Land- und Forstgrund. (3) Bauland.
Die Weichen kommen aus `TGVG.Pflichten`.

## Befunde

* **Befund:** Die Anzeige ist binnen acht Wochen ab Vertrag nötig, nicht erst zusammen mit einem Grundbuchsantrag (§ 23 Abs 1).
* **Befund:** Für Ausländer gibt es zwischen Lebenden keine Familienausnahme von der Genehmigung; § 12 Abs 2 nennt nur gesetzliche Erben und die Aufteilung von Baugrund nach Scheidung (`tir_ausl_wie_modell`).

## Nicht modelliert

* Ob genehmigt wird (§§ 6, 7, 13), Teilungen, Sacheinlagen und Gesellschaftsanteile (§ 4 Abs 1 lit h, Abs 2), nur auf der Seite.
* Welche Gemeinden Vorbehaltsgemeinden sind (Verordnung nach § 14 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Tirol als Entscheidungsbaum | `tir_land_wie_modell`, `tir_bau_wie_modell`, `tir_ausl_wie_modell`, `tir_erben`

set_option autoImplicit false

namespace AustrianLawLean.TGVG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | vorbehaltweiter
  | person
  | erbfall
  | weiter
  | bauweiter
  | erbenFrei
  | erbenAndere
  | mieteFrei
  | auslFrei
  | auslGenehmigung
  | lfFrei
  | lfGenehmigung
  | ohne
  | bauFrei
  | erklaerung
  | vorbehaltFrei
  | vorbehaltErklaerung
  | offen
  deriving DecidableEq, Repr

def lp (n : Lean.Name) : String := docs `AustrianLawLean.TGVG.Pflichten (`AustrianLawLean.TGVG.Pflichten ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt? (Gleichgestellt: EU,\nEWR, Staatsvertrag)" Lage.ausl "LTI40050731" (lp `pflicht12Regel) .offen
    (.fragen2 "scheidung" "Erhalten Sie Baugrund bei der Auf-\nteilung nach rechtskräftiger Scheidung\noder Auflösung der Partnerschaft?" Lage.nahe "LTI40050731" (lp `ausnahme12) .offen
      (.blatt .auslFrei) (.blatt .auslGenehmigung))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LTI40050725" (lp `genehmigung4) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Landwirtschaftliches Wohnhaus über 5\nJahre, Eintrag ins Grundbuch, Pacht über\n3 ha ohne eigenen Betrieb, andere\nNutzung von Feldern, oder (Ausländer)\nBauland länger als 10 Jahre?" Lage.miete "LTI40050725" (lp `genehmigung4) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  .fragen2 "gesetzlich" "Gehören Sie zu den gesetzlichen Erben,\nohne dass ein Erbteilungsübereinkommen\nvon Gesetz oder Testament abweicht?" Lage.nahe "LTI40050726" (lp `ausnahme5Fuer) .offen
      (.blatt .erbenFrei) (.blatt .erbenAndere)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich?" Lage.lf "LTI40050725" (lp `genehmigung4) .offen
    (.fragen2 "lfausn" "Ausnahme? Familie: alle Felder ungeteilt\nan eine Person; kleine Fläche (bis 300 m²\noder unbedeutend) neben eigenem Grund;\nGemeinde, Land, Bund, Fonds,\nWasserverband für ihre Aufgaben" Lage.sonst "LTI40050726" (lp `ausnahme5Fuer) .offen
      (.blatt .lfFrei) (.blatt .lfGenehmigung))
    (.blatt .bauweiter)

def vorbehaltBaum : Baum Lage Blatt :=
  .fragen2 "vorbehalt" "Liegt es in einer Vorbehaltsgemeinde\n(Verordnung, Gemeinde fragen)?" Lage.ort "LTI40050733" (lp `erklaerung14aRegel) .offen
        (.fragen2 "freizeitausn" "Schon zulässiger Freizeitwohnsitz oder\nWidmung, die neue erlaubt, oder eine\nAusnahme (Familie, Scheidung,\nMiteigentum, gesetzliche Erben)?" Lage.freizeit "LTI40050733" (lp `erklaerung14aRegel) .offen
          (.blatt .vorbehaltFrei) (.blatt .vorbehaltErklaerung))
        (.blatt .vorbehaltFrei)

def bauBaum : Baum Lage Blatt :=
  .fragen2 "bau" "Ist es ein Baugrundstück?" Lage.bau "LTI40046998" (lp `erklaerung9Regel) .offen
    (.fragen2 "unbebaut" "Ist es unbebaut?" Lage.unbebaut "LTI40046998" (lp `erklaerung9Regel) .offen
      (.fragen2 "erklausn" "Ausnahme? Familie bis zum 3. Grad (bei\nGrund, der ohne Erklärung erworben wurde,\noder innerhalb der Baufrist), Scheidungs-\naufteilung, Miteigentum, gesetzliche Erben" Lage.erkl "LTI40038838" (lp `ausnahme10) .offen
        (.blatt .bauFrei) (.blatt .erklaerung))
      (.blatt .vorbehaltweiter))
    (.blatt .ohne)

/-- Die Bilder zum Grund hintereinander. -/
def grund (l : Lage) : Blatt :=
  match auswerten l lfBaum with
  | .bauweiter =>
    match auswerten l bauBaum with
    | .vorbehaltweiter => auswerten l vorbehaltBaum
    | b => b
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
  | .vorbehaltweiter => .offen
  | .person | .erbfall => .offen
  | .weiter | .bauweiter | .erbenAndere | .offen => .offen
  | .erbenFrei | .mieteFrei | .auslFrei | .lfFrei | .ohne | .bauFrei | .vorbehaltFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung | .vorbehaltErklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LTI40050725", lp `genehmigung4⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LTI40050725", lp `genehmigung4⟩
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nLand- und Forstgrund", .ende, "LTI40050725", lp `genehmigung4⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LTI40046998", lp `erklaerung9Regel⟩
  | .vorbehaltweiter => ⟨"vorbehaltweiter", "Weiter mit dem Bild\n‚Vorbehaltsgemeinde‘", .ende, "LTI40046998", lp `erklaerung9Regel⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Genehmigung und keine Erklärung.\nDas Verlassenschaftsgericht hält das\nim Einantwortungsbeschluss fest.", .ende, "LTI40050726", lp `ausnahme5Fuer⟩
  | .erbenAndere => ⟨"erben-andere", "Offen: Sind Land-, Forst- oder Baugrund\noder Ausländer betroffen, braucht es\nAntrag oder Erklärung binnen 6 Monaten\nnach der Einantwortung.", .ende, "LTI40050726", lp `ausnahme5Fuer⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung und keine Erklärung\nnach diesem Gesetz für diese Miete\noder Pacht.", .ende, "LTI40050725", lp `genehmigung4⟩
  | .auslFrei => ⟨"ausl-frei", "Keine Genehmigung nach § 12.\nBestätigung der Grundverkehrsbehörde\nfürs Grundbuch holen.", .ende, "LTI40050731", lp `ausnahme12⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Anzeige binnen 8\nWochen ab Vertrag bei der Grundver-\nkehrsbehörde. Bei Feld oder unbebautem\nBauland gelten deren Pflichten dazu.", .ende, "LTI40050731", lp `pflicht12Regel⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung nach § 4.\nAnzeige und Nachweis, damit die\nBehörde das bestätigen kann.", .ende, "LTI40050726", lp `ausnahme5Fuer⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Anzeige binnen 8\nWochen ab Vertrag bei der Grundver-\nkehrsbehörde. Vorher nicht durchführen.", .ende, "LTI40050725", lp `pflicht4Regel⟩
  | .ohne => ⟨"ohne", "Für Österreicher keine Pflicht nach\ndiesem Gesetz.", .ende, "LTI40050725", lp `genehmigung4⟩
  | .bauFrei => ⟨"bau-frei", "Keine Erklärung nach § 9. Die Behörde\nbestätigt das auf Anzeige. In einer\nVorbehaltsgemeinde prüfen lassen.", .ende, "LTI40038838", lp `ausnahme10⟩
  | .erklaerung => ⟨"erklaerung", "Erklärung nötig: Sie bebauen innerhalb\nder Frist. Anzeige binnen 8 Wochen ab\nVertrag. In Vorbehaltsgemeinden auch:\nkein neuer Freizeitwohnsitz.", .ende, "LTI40046998", lp `erklaerung9Regel⟩
  | .vorbehaltFrei => ⟨"vorbehalt-frei", "Keine Erklärung nach diesem Gesetz.", .ende, "LTI40050733", lp `erklaerung14aRegel⟩
  | .vorbehaltErklaerung => ⟨"vorbehalt-erkl", "Erklärung nötig: kein neuer Freizeit-\nwohnsitz. Anzeige binnen 8 Wochen ab\nVertrag bei der Grundverkehrsbehörde.", .ende, "LTI40050733", lp `erklaerung14aRegel⟩
  | .offen => ⟨"offen", "Offen: Zeigen Sie das Geschäft binnen\n8 Wochen ab Vertrag bei der Grund-\nverkehrsbehörde an und fragen Sie.", .ende, "LTI40050725", lp `pflicht4Regel⟩

def wasDiagramm : Diagramm :=
  zeichnen "Tirol: Was bekommen Sie?\nUnsicher? Anzeige binnen 8 Wochen." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Tirol: Wer sind Sie?\nUnsicher? Anzeige binnen 8 Wochen." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Tirol: Erbschaft\nUnsicher? Anzeige binnen 8 Wochen." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Tirol: Welcher Grund?\nUnsicher? Anzeige binnen 8 Wochen ab Vertrag." Blatt.kasten lfBaum

def vorbehaltDiagramm : Diagramm :=
  zeichnen "Tirol: Vorbehaltsgemeinde\nUnsicher? Anzeige binnen 8 Wochen ab Vertrag." Blatt.kasten vorbehaltBaum

def bauDiagramm : Diagramm :=
  zeichnen "Tirol: Bauland\nUnsicher? Anzeige binnen 8 Wochen ab Vertrag." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Pflichten

/-- **Satz:** Die Land- und Forst-Weiche folgt `pflicht4Regel`; die Ausnahme ‚alle Felder ungeteilt an einen Angehörigen‘ steht hier für die gesammelten Ausnahmen. -/
theorem tir_land_wie_modell (lf ausn : Bool) :
    (grund { leer with lf := .ofBool lf, sonst := .ofBool ausn } = .lfGenehmigung ↔
      pflicht4Regel (if lf then .landwirtschaftlich else .unbebautesBaugrundstueck) .eigentum
        (if ausn then .angehoerige .verwandtGeradeLinie true else .keine) = .ja) := by
  cases lf <;> cases ausn <;> decide

/-- **Satz:** Die Bauland-Weichen folgen `erklaerung9Regel` und `erklaerung14aRegel`. -/
theorem tir_bau_wie_modell (ausn : Bool) :
    (grund { leer with bau := .ja, unbebaut := .ja, erkl := .ofBool ausn } = .erklaerung ↔
      erklaerung9Regel .unbebautesBaugrundstueck .eigentum (if ausn then .scheidung true true else .keine) = .ja) ∧
    (grund { leer with bau := .ja, ort := .ja, freizeit := .ofBool ausn } = .vorbehaltErklaerung ↔
      erklaerung14aRegel true ausn .bebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .ja) := by
  cases ausn <;> decide

/-- **Satz:** Die Ausländer-Weiche folgt `pflicht12Regel`; eine Scheidungsaufteilung befreit nur beim Baugrund. -/
theorem tir_ausl_wie_modell (sch : Bool) :
    (gesamt { leer with ausl := .ja, nahe := .ofBool sch } = .auslGenehmigung ↔
      pflicht12Regel .ja .unbebautesBaugrundstueck .eigentum (if sch then .scheidung true true else .keine) = .ja) ∧
    pflicht12Regel .ja .landwirtschaftlich .eigentum (.scheidung true true) ≠ .nein := by
  cases sch <;> decide

/-- **Satz:** Erben, die nicht gesetzliche Erben sind, führen nie zu ‚frei‘. -/
theorem tir_erben (l : Lage) (h : l.was = .erben) (n : l.nahe = .nein) : gesamt l = .erbenAndere ∧ (gesamt l).folge = .offen := by
  have e : auswerten l wasBaum = .erbfall := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erbenAndere := by
    simp [gesamt, e, erbBaum, Baum.fragen2, auswerten, Frage.janein, drei, n, stelle]
  exact ⟨g, by rw [g]; rfl⟩

theorem tir_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben }, { leer with was := .miete }, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja },
      { leer with lf := .ja, sonst := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja, unbebaut := .ja, erkl := .ja }, { leer with bau := .ja, unbebaut := .ja },
      { leer with bau := .ja }, { leer with bau := .ja, ort := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenAndere, .mieteFrei, .auslFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .bauFrei, .erklaerung, .vorbehaltFrei, .vorbehaltErklaerung, .offen] := by
  decide +kernel

theorem tir_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt ∧ vorbehaltDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm && alleKnotenVerlinkt vorbehaltDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm, vorbehaltDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["gesetzlich"], ["lf"], ["bau"], ["vorbehalt"]] := by
  decide +kernel

end AustrianLawLean.TGVG.DiagrammKauf
