import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.OoeGVG.Genehmigung
import AustrianLawLean.OoeGVG.Auslaender
import AustrianLawLean.OoeGVG.Verfahren

/-!
# Entscheidungsbaum ‚Grundstück in Oberösterreich: Brauche ich eine Genehmigung?‘

Fassung: RIS, Oö. Grundverkehrsgesetz 1994, Gesetzesnummer `10000413`, Fassung vom 30. Dezember 2026 und vom 2. Jänner 2027 (CC BY 4.0): § 1 (`LOO40018975`), § 4 (`LOO40018977`), § 7 (`LOO40003919`), § 8 (`LOO40018980`), § 9 (`LOO40014437`), § 10 (`LOO40025107`), § 15, § 16, § 35.
LGBl. Nr. 62/2026 ändert zum Jahreswechsel die Gründe für die Versagung (§ 4), die §§ 26 und 27 und streicht § 29. Wer eine Genehmigung braucht und bis wann, bleibt gleich.

5 Bilder, die nacheinander gelesen werden; `gesamt` setzt sie zusammen.
Die Weichen kommen aus `OoeGVG.Genehmigung`, `OoeGVG.Auslaender` und `OoeGVG.Verfahren`.

## Befunde

* **Befund:** Land- und Forstgrund braucht für Österreicher nur beim Eigentum die Genehmigung, nicht bei Fruchtgenuss, Baurecht oder Pacht (§ 4 Abs 1, `ooe_recht_frei`).
* **Befund:** Ohne Genehmigung, Feststellungsbescheid oder Erklärung trägt das Grundbuch auch einen freien Erwerb nicht ein (§ 16). Die Kästen mit ‚keine Genehmigung‘ sagen das dazu.

## Nicht modelliert

* Ob genehmigt wird (§ 4 Abs 2 bis 6, § 5, § 8 Abs 4, § 7 Abs 3) und die Frist für Anteile an Gesellschaften.
* Welche Gemeinden Vorbehaltsgebiet sind (§ 6, Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Oberösterreich als Entscheidungsbaum | `ooe_land_wie_modell`, `ooe_freizeit_wie_modell`, `ooe_ausl_wie_modell`, `ooe_erben`, `ooe_recht_frei`

set_option autoImplicit false

namespace AustrianLawLean.OoeGVG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | mietweiter
  | person
  | bauweiter
  | weiter
  | erben
  | mieteFrei
  | auslGenehmigung
  | lfFrei
  | lfRecht
  | lfGenehmigung
  | ohne
  | fzFrei
  | fzVerbot
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.OoeGVG.Genehmigung (`AustrianLawLean.OoeGVG.Genehmigung ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.OoeGVG.Auslaender (`AustrianLawLean.OoeGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.OoeGVG.Verfahren (`AustrianLawLean.OoeGVG.Verfahren ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie ausländisch und nicht befreit?\n(Befreit: EU-Bürger, EWR-Freiheit,\nStaatsvertrag. EWR und Freizeit-\nwohnsitz: nur mit Wohnsitz hier als\nArbeitnehmer oder Selbständiger)" Lage.ausl "LOO40014437" (la `ausgenommen) .offen
    (.blatt .auslGenehmigung) (.blatt .weiter)

def mieteBaum : Baum Lage Blatt :=
  .fragen2 "mietausl" "Sind Sie ausländisch und nicht befreit?\n(Befreit: EU-Bürger, EWR-Freiheit,\nStaatsvertrag)" Lage.ausl "LOO40014437" (la `ausgenommen) .offen
      (.fragen2 "mietpflicht" "Wohnmiete mit Eintragung ins Grundbuch,\nFreizeitwohnsitz im Vorbehaltsgebiet,\nPacht über 1 ha, oder andere Nutzung\nvon Land- oder Forstgrund?" Lage.miete "LOO40018980" (la `artGenehmigungspflichtig) .offen
        (.blatt .auslGenehmigung) (.blatt .mieteFrei))
      (.fragen2 "freizeitm" "Mieten Sie ein Baugrundstück als\nFreizeitwohnsitz?" Lage.freizeit "LOO40003919" (lg `betroffenFestgestellt) .offen
        (.blatt .weiter) (.blatt .mieteFrei))

def wasBaum : Baum Lage Blatt :=
  wasFrage "LOO40018975" (lg `Art) (.blatt .person) (.blatt .person)
    (.blatt .mietweiter)
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist es land- oder forstwirtschaftlicher\nGrund?" Lage.lf "LOO40018977" (lg `genehmigungspflichtFestgestellt) .offen
    (.fragen2 "eigentum" "Bekommen Sie das Eigentum (Kauf,\nSchenkung, Tausch)?" (fun l => Wertung.ofBool (l.was == .eigentum)) "LOO40018977" (lg `genehmigungspflichtFestgestellt) .offen
      (.fragen2 "lfausn" "Ausnahme? Freigebiet, an Miteigentümer\nohne Teilung, an Ehegatten oder Partner\n(Gemeinschaft), ganzer Hof an nahe\nAngehörige, oder bis 1000 m² in zehn\nJahren neben eigenem Grund" Lage.sonst "LOO40018977" (lg `ausnahmeFestgestellt) .offen
        (.blatt .lfFrei) (.blatt .lfGenehmigung))
      (.blatt .lfRecht))
    (.blatt .bauweiter)

def bauBaum : Baum Lage Blatt :=
  .fragen2 "bau" "Ist es ein Baugrundstück?" Lage.bau "LOO40003919" (lg `betroffenFestgestellt) .offen
      (.fragen2 "vorbehalt" "Liegt es in einem Vorbehaltsgebiet\n(Verordnung, Gemeinde fragen)?" Lage.ort "LOO40003919" (lg `betroffenFestgestellt) .offen
        (.fragen2 "freizeit" "Wollen Sie es als Freizeitwohnsitz\nnutzen?" Lage.freizeit "LOO40003919" (lg `betroffenFestgestellt) .offen
          (.fragen2 "fzausn" "Ausnahme? Widmung Zweitwohnungsgebiet,\nnahe Angehörige (beim Eigentum: Vor-\ngänger seit 10 Jahren Eigentümer), oder\nletzte 5 Jahre nur Freizeitwohnsitz" Lage.erkl "LOO40003919" (lg `ausnahmeFreizeitFestgestellt) .offen
            (.blatt .fzFrei) (.blatt .fzVerbot))
          (.blatt .ohne))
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
  | .mietweiter =>
    match auswerten l mieteBaum with
    | .weiter => grund l
    | b => b
  | .weiter => grund l
  | b => b

def Blatt.folge : Blatt → Folge
  | .mietweiter => .offen
  | .person | .bauweiter => .offen
  | .weiter => .offen
  | .erben | .mieteFrei | .lfFrei | .lfRecht | .ohne | .fzFrei => .keine
  | .auslGenehmigung | .lfGenehmigung | .fzVerbot => .genehmigung
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .mietweiter => ⟨"mietweiter", "Weiter mit dem Bild\n‚Miete oder Pacht‘", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Erwerbe unter\nLebenden.", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LOO40018980", la `artGenehmigungspflichtig⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen\n4 Wochen ab dem Rechtstitel (etwa\nVertrag) bei der Behörde. Vorher\ndarf er nicht ausgeübt werden.", .ende, "LOO40018980", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Fürs Grundbuch\nbraucht es eine Erklärung oder\nBestätigung, dass der Erwerb frei ist.", .ende, "LOO40018977", lg `ausnahmeFestgestellt⟩
  | .lfRecht => ⟨"lf-recht", "Ein Recht am Land- oder Forstgrund\n(nicht Eigentum) braucht keine\nGenehmigung. Fürs Grundbuch eine\nErklärung oder Bestätigung.", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n4 Wochen ab dem Rechtstitel bei der\nBehörde. Vorher kein Grundbuch.", .ende, "LOO40018977", lg `genehmigungspflichtFestgestellt⟩
  | .ohne => ⟨"ohne", "Keine Genehmigung. Fürs Grundbuch\nbraucht es eine Erklärung oder\nBestätigung, dass der Erwerb frei ist.", .ende, "LOO40003919", lg `betroffenFestgestellt⟩
  | .fzFrei => ⟨"fz-frei", "Ausnahme vom Verbot. Fürs Grundbuch\neine Erklärung oder Bestätigung, dass\nder Erwerb frei ist.", .ende, "LOO40003919", lg `ausnahmeFreizeitFestgestellt⟩
  | .fzVerbot => ⟨"fz-verbot", "Freizeitwohnsitz dort grundsätzlich\nunzulässig. Genehmigung nur, wenn die\nGründe des Verbots dort fehlen.\nAntrag binnen 4 Wochen.", .ende, "LOO40003919", lg `freizeitErgebnis⟩
  | .offen => ⟨"offen", "Offen: Stellen Sie den Antrag binnen\n4 Wochen ab dem Vertrag bei der\nBehörde und lassen Sie feststellen,\nwas gilt.", .ende, "LOO40025107", lv `antragRechtzeitig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Oberösterreich: Was bekommen Sie?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten wasBaum

def mieteDiagramm : Diagramm :=
  zeichnen "Oberösterreich: Miete oder Pacht\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten mieteBaum

def personDiagramm : Diagramm :=
  zeichnen "Oberösterreich: Wer sind Sie?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Oberösterreich: Welcher Grund?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Oberösterreich: Bauland\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Erwerb Freizeit)

/-- Die Antworten als Erwerb: Die Ausnahmen der lit a bis e stehen gesammelt im Feld `freigebiet` (eines von mehreren gleich wirkenden Feldern). -/
def erwerb (art : Art) (lf ausn : Bool) : Erwerb :=
  ⟨art, lf, ausn, false, false, false, false, 100000, false, false⟩

/-- **Satz:** Im Land- und Forstbereich sagt der Baum ‚Genehmigung‘ genau dann, wenn das Modell die Pflicht feststellt: nur beim Eigentum. -/
theorem ooe_land_wie_modell (lf ausn eigen : Bool) :
    let l : Lage := { leer with was := if eigen then .eigentum else .recht, lf := .ofBool lf, sonst := .ofBool ausn }
    (grund l = .lfGenehmigung ↔
      Genehmigung.genehmigungspflichtFestgestellt (erwerb (if eigen then .eigentum else .fruchtgenuss) lf ausn) = true) := by
  cases lf <;> cases ausn <;> cases eigen <;> decide

/-- **Befund:** Bei einem Recht statt Eigentum führt der Baum am Land- und Forstgrund nie zur Genehmigung. -/
theorem ooe_recht_frei (ausn : Bool) :
    grund { leer with was := .recht, lf := .ja, sonst := .ofBool ausn } = .lfRecht ∧
    Genehmigung.genehmigungspflichtFestgestellt (erwerb .baurecht true ausn) = false := by
  cases ausn <;> decide

/-- **Satz:** Das Freizeitverbot folgt `freizeitErgebnis`: Der Baum sagt ‚grundsätzlich unzulässig‘ genau, wenn § 7 greift (Ergebnis nicht `nichtBetroffen`). -/
theorem ooe_freizeit_wie_modell (vorb frei ausn : Bool) :
    let l : Lage := { leer with bau := .ja, ort := .ofBool vorb, freizeit := .ofBool frei, erkl := .ofBool ausn }
    (grund l = .fzVerbot ↔
      Genehmigung.freizeitErgebnis ⟨true, vorb, frei, .eigentum, ausn, false, false, false⟩ .offen ≠ .nichtBetroffen) := by
  cases vorb <;> cases frei <;> cases ausn <;> decide

/-- **Satz:** Die Ausländer-Weiche folgt `genehmigungNoetig` beim Eigentum und bei der Wohnmiete mit Grundbuchseintragung. -/
theorem ooe_ausl_wie_modell (b : Bool) :
    (gesamt { leer with ausl := .ja } = .auslGenehmigung ∧
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ ⟨.mensch false, false, none, false, .nein⟩ ⟨.eigentum, .baugrund, true, false, false, false, false, false⟩ = some .ja) ∧
    (gesamt { leer with was := .miete, ausl := .ja, miete := .ofBool b } = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ ⟨.mensch false, false, none, false, .nein⟩ ⟨.bestand false, .baugrund, true, b, false, false, false, false⟩ = some .ja) := by
  cases b <;> decide +kernel

/-- **Satz:** Bei Erbschaft und Vermächtnis endet das erste Bild ohne Pflicht. -/
theorem ooe_erben (l : Lage) (h : l.was = .erben) : gesamt l = .erben ∧ (gesamt l).folge = .keine := by
  have e : auswerten l wasBaum = .erben := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erben := by unfold gesamt; rw [e]
  exact ⟨g, by rw [g]; rfl⟩

/-- **Satz:** Die Frist: vier Wochen. -/
theorem ooe_frist :
    Verfahren.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    Verfahren.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem ooe_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, { leer with ausl := .ja }, { leer with lf := .ja, sonst := .ja }, { leer with was := .recht, lf := .ja }, { leer with lf := .ja }, leer,
      { leer with bau := .ja, ort := .ja, freizeit := .ja, erkl := .ja }, { leer with bau := .ja, ort := .ja, freizeit := .ja }, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfRecht, .lfGenehmigung, .ohne, .fzFrei, .fzVerbot, .offen] := by
  decide +kernel

theorem ooe_bilder :
    (wasDiagramm.Wohlgeformt ∧ mieteDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt mieteDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, mieteDiagramm, personDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["mietausl"], ["ausl"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.OoeGVG.DiagrammKauf
