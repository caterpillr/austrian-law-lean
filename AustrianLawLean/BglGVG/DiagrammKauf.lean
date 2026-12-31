import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.BglGVG.Genehmigung
import AustrianLawLean.BglGVG.Auslaender
import AustrianLawLean.BglGVG.Verfahren

/-!
# Entscheidungsbaum ‚Grundstück im Burgenland: Brauche ich eine Genehmigung?‘

Fassung: RIS, Burgenländisches Grundverkehrsgesetz 2007, Gesetzesnummer `20000615`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 4 (`LBG40007697`), § 5 (`LBG40016162`), § 7, § 9, § 10 (`LBG40007703`), § 11 (`LBG40007704`), § 12 (`LBG40015597`), § 16, § 28 (`LBG40007721`), § 8 (`LBG40007701`).
Der Text ist am 1. Jänner 2027 derselbe.

Zwei Bilder: (1) Was erwerben Sie und wer sind Sie? (2) Grund in Land- und Forstwirtschaft oder Bauland.
Die Weichen kommen aus `BglGVG.Genehmigung`, `BglGVG.Auslaender` und `BglGVG.Verfahren`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Die Genehmigung, die Erklärung und die Regeln für Ausländer gelten nur für Erwerbe unter Lebenden (§§ 4, 7, 11). Für Erbschaft und Vermächtnis verlangt dieses Gesetz nichts (`bgl_erben`).
* **Befund:** Der Antrag und die Erklärung sind binnen drei Monaten ab Vertrag einzubringen (§§ 9 Abs 3, 28 Abs 2, `bgl_frist`). Ohne Genehmigung oder Erklärung darf nicht eingetragen werden; die Parteien bleiben gebunden (§ 16 Abs 1).

## Annahmen

* Ein Grundstück, das weder Land- oder Forstwirtschaft noch Baugrund ist, unterliegt nicht (§ 1 Abs 2).

## Nicht modelliert

* Anteile an Gesellschaften und Stiftungen und Pfandrechte für Nutzungsberechtigte (§ 4 Abs 1 Z 5 bis 7): Sie stehen nur auf der Seite.
* Ob die Genehmigung erteilt wird (§ 4 Abs 2 und 3, § 11 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb im Burgenland als Entscheidungsbaum | `bgl_land_wie_modell`, `bgl_ausl_wie_modell`, `bgl_erkl_wie_modell`, `bgl_erben`, `bgl_frist`

set_option autoImplicit false

namespace AustrianLawLean.BglGVG.DiagrammKauf

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | person
  | bauweiter
  | weiter
  | erben
  | mieteFrei
  | auslAnderes
  | auslFamilie
  | auslGenehmigung
  | lfFrei
  | lfGenehmigung
  | ohne
  | bauOhne
  | erklFrei
  | erklaerung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.BglGVG.Genehmigung (`AustrianLawLean.BglGVG.Genehmigung ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.BglGVG.Auslaender (`AustrianLawLean.BglGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.BglGVG.Verfahren (`AustrianLawLean.BglGVG.Verfahren ++ n)

/-- Weiche Ausländer und das, was danach kommt. -/
def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) ausländisch und nicht\ngleichgestellt? (Gleichgestellt: EU, EWR\nin Ausübung der Freiheiten,\nStaatsvertrag)" Lage.ausl "LBG40007704" (la `genehmigungNoetig)
    (frageSicher "grundart" "Ist es land- oder forstwirtschaftlicher\nGrund oder Baugrund (auch ein bebautes\nWohngrundstück)?" (fun l => Wertung.oder l.lf l.bau) "LBG40007704" (la `genehmigungNoetig)
      (frageAusnahme "verwandt" "Von nahen Angehörigen (Liste auf der\nSeite)?" Lage.nahe "LBG40015597" (la `genehmigungsfrei12)
        (.blatt .auslFamilie)
        (frageAusnahme "trennung" "Aufteilung nach Scheidung oder Trennung\nzwischen den früheren Partnern?" Lage.trennung "LBG40015597" (la `genehmigungsfrei12)
          (.blatt .auslFamilie)
          (frageAusnahme "miteig" "Sind Sie schon Miteigentümerin oder\nMiteigentümer dieses Grundstücks?" Lage.miteigentum "LBG40015597" (la `genehmigungsfrei12)
            (.blatt .auslFamilie)
            (frageAusnahme "gemeinsam" "Kaufen Sie gemeinsam mit Ehegatten,\neingetr. Partner oder Lebensgefährten, der\nÖsterreicher oder gleichgestellt ist?" Lage.gemeinsam "LBG40015597" (la `genehmigungsfrei12)
              (.blatt .weiter) (.blatt .auslGenehmigung)))))
      (.blatt .auslAnderes) (.blatt .offen))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LBG40007697" (lg `Art) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Bekommen Sie insgesamt über 5 ha Land-\noder Forstgrund zur Nutzung, oder mieten\nSie einen Freizeitwohnsitz auf mehr als\ndrei Jahre?" Lage.miete "LBG40007697" (lg `genehmigungspflichtFestgestellt) (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Ist der Grund land- oder\nforstwirtschaftlich und nicht als\nBauland gewidmet?" Lage.lf "LBG40007697" (lg `genehmigungspflichtFestgestellt)
    (frageAusnahme "lffam" "Von nahen Angehörigen (Liste auf der\nSeite)?" Lage.lfFam "LBG40016162" (lg `ausnahmeFestgestellt)
      (.blatt .lfFrei)
      (frageAusnahme "lftrennung" "Aufteilung nach Scheidung oder Trennung\nzwischen den früheren Partnern?" Lage.trennung "LBG40016162" (lg `ausnahmeFestgestellt)
        (.blatt .lfFrei)
        (frageAusnahme "lfmiteig" "Sind Sie schon Miteigentümerin oder\nMiteigentümer?" Lage.lfAnteil "LBG40016162" (lg `ausnahmeFestgestellt)
          (.blatt .lfFrei)
          (frageAusnahme "lfklein" "Bis 0,2 ha: nur für Garten geeignet, oder\nEinheit mit gekauftem Baugrund und viel\nweniger wert?" Lage.lfKlein "LBG40016162" (lg `ausnahmeFestgestellt)
            (.blatt .lfFrei)
            (frageAusnahme "lfsonst" "Öffentlicher Zweck (bestätigt),\nAgrarverfahren, Liegenschaftsteilung\n(§§ 13 bis 22 LiegTeilG) oder Bergbau?" Lage.lfSonst "LBG40016162" (lg `ausnahmeFestgestellt)
              (.blatt .lfFrei) (.blatt .lfGenehmigung))))))
    (.blatt .bauweiter) (.blatt .offen)

def bauBaum : Baum Lage Blatt :=
  frageSicher "bau" "Ist es Baugrund (Bauland oder\nbebautes Wohngrundstück)?" Lage.bau "LBG40007703" (lv `erklaerungEntfaellt)
    (frageSicher "vorbehalt" "Liegt es in einer Vorbehaltsgemeinde\n(Verordnung, Gemeinde fragen)?" Lage.ort "LBG40007701" (lv `freizeitAnteilErfuellt)
      (frageAusnahme "erklfam" "Von nahen Angehörigen (Liste auf der\nSeite)?" Lage.bauFam "LBG40007703" (lv `erklaerungEntfaellt)
        (.blatt .erklFrei)
        (frageAusnahme "erkltrennung" "Aufteilung nach Scheidung oder Trennung\nzwischen den früheren Partnern?" Lage.trennung "LBG40007703" (lv `erklaerungEntfaellt)
          (.blatt .erklFrei)
          (frageAusnahme "erklmiteig" "Sind Sie schon Miteigentümerin oder\nMiteigentümer?" Lage.bauAnteil "LBG40007703" (lv `erklaerungEntfaellt)
            (.blatt .erklFrei)
            (frageAusnahme "erklgebiet" "Baugebiet für Erholungs- oder Fremden-\nverkehrseinrichtungen, oder in den letzten\n5 Jahren als Freizeitwohnsitz genutzt?" Lage.bauKlein "LBG40007703" (lv `erklaerungEntfaellt)
              (.blatt .erklFrei)
              (frageAusnahme "erklsonst" "Öffentlicher Zweck (bestätigt) oder\nLiegenschaftsteilung (§§ 13 bis 22\nLiegTeilG)?" Lage.bauSonst "LBG40007703" (lv `erklaerungEntfaellt)
                (.blatt .erklFrei) (.blatt .erklaerung))))))
      (.blatt .bauOhne) (.blatt .offen))
    (.blatt .ohne) (.blatt .offen)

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
  | b => b

def Blatt.folge : Blatt → Folge
  | .person | .bauweiter => .offen
  | .weiter => .offen
  | .erben | .mieteFrei | .auslAnderes | .auslFamilie | .lfFrei | .ohne | .bauOhne | .erklFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung => .erklaerung
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Erwerbe unter\nLebenden.", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung und keine\nErklärung für diese Miete oder Pacht.", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .auslAnderes => ⟨"ausl-anderes", "Für anderen Grund verlangt dieses\nGesetz auch von Ausländern nichts.", .ende, "LBG40007704", la `genehmigungNoetig⟩
  | .auslFamilie => ⟨"ausl-familie", "Keine Genehmigung. Eine Bestätigung\nbekommen Sie auf Antrag bei der\nGrundverkehrsbehörde (fürs Grundbuch).", .ende, "LBG40015597", la `genehmigungsfrei12⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde. Vorher darf\nnicht eingetragen werden.", .ende, "LBG40007704", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Bestätigung\n(Negativbestätigung) auf Antrag bei\nder Grundverkehrsbehörde.", .ende, "LBG40016162", lg `ausnahmeFestgestellt⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde. Vorher darf\nnicht eingetragen werden.", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .ohne => ⟨"ohne", "Nach diesem Gesetz keine\nGenehmigung und keine Erklärung.", .ende, "LBG40007697", lg `genehmigungspflichtFestgestellt⟩
  | .bauOhne => ⟨"bau-ohne", "Baugrund außerhalb einer\nVorbehaltsgemeinde: keine Genehmigung\nund keine Erklärung.", .ende, "LBG40007703", lv `erklaerungEntfaellt⟩
  | .erklFrei => ⟨"erkl-frei", "Keine Erklärung nötig. Bestätigung\nauf Antrag bei der\nGrundverkehrsbehörde.", .ende, "LBG40007703", lv `erklaerungEntfaellt⟩
  | .erklaerung => ⟨"erkl", "Erklärung: kein Freizeitwohnsitz.\nBinnen 3 Monaten ab Vertrag an Behörde\noder Gemeinde, vorher kein Eintrag.\nBei öffentlichem Interesse kann die\nBehörde davon befreien.", .ende, "LBG40007721", lv `binnenDreiMonaten⟩
  | .offen => ⟨"offen", "Offen: Antrag oder Erklärung binnen\n3 Monaten ab Vertrag einbringen und\nbestätigen lassen, was gilt. Frist vorbei?\nSofort nachholen.", .ende, "LBG40007721", lv `binnenDreiMonaten⟩

def wasDiagramm : Diagramm :=
  zeichnen "Burgenland: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Burgenland: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 3 Monaten." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Burgenland: Welcher Grund?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 3 Monaten ab Vertrag." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Burgenland: Bauland\nUnsicher bei einer Ausnahme? Dann nein.\nErklärung binnen 3 Monaten ab Vertrag." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Erwerb)

/-- Der Erwerb zu den Antworten: je Ausnahmefrage ein Feld des § 5. -/
def erwerb (art : Art) (lf fam trenn anteil klein sonst : Bool) (pachtM2 : Nat) : Erwerb :=
  ⟨art, lf, pachtM2, fam, trenn, sonst, false, false, false, anteil, klein, false⟩

/-- **Satz:** Im Land- und Forstbereich sagt das Bild ‚Genehmigung‘ genau dann, wenn das Modell die Genehmigungspflicht feststellt; für Eigentum, Recht und Pacht über fünf Hektar. -/
theorem bgl_land_wie_modell (lf fam trenn anteil klein sonst : Bool) :
    let l : Lage := { leer with lf := .ofBool lf, lfFam := .ofBool fam, trennung := .ofBool trenn, lfAnteil := .ofBool anteil, lfKlein := .ofBool klein, lfSonst := .ofBool sonst }
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (erwerb .eigentum lf fam trenn anteil klein sonst 0) = true) ∧
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (erwerb .fruchtgenuss lf fam trenn anteil klein sonst 0) = true) ∧
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (erwerb .bestand lf fam trenn anteil klein sonst 50001) = true) := by
  cases lf <;> cases fam <;> cases trenn <;> cases anteil <;> cases klein <;> cases sonst <;> decide

/-- **Satz:** Die Grenze der Pachtfrage: Erst über fünf Hektar verlangt das Modell die Genehmigung. -/
theorem bgl_pacht_grenze :
    Genehmigung.genehmigungspflichtFestgestellt (erwerb .bestand true false false false false false 50000) = false ∧
    Genehmigung.genehmigungspflichtFestgestellt (erwerb .bestand true false false false false false 50001) = true := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig`. -/
theorem bgl_ausl_wie_modell (grund nahe trenn anteil gem : Bool) :
    let l : Lage := { leer with ausl := .ja, lf := .ofBool grund, nahe := .ofBool nahe, trennung := .ofBool trenn, miteigentum := .ofBool anteil, gemeinsam := .ofBool gem }
    (gesamt l = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ ⟨.mensch false, false, .nein⟩ grund
        ⟨if nahe then .nahe else .fremd, trenn, anteil, gem⟩ = some .ja) := by
  cases grund <;> cases nahe <;> cases trenn <;> cases anteil <;> cases gem <;> decide +kernel

/-- **Satz:** Die Erklärungsfragen folgen `erklaerungEntfaellt`, wenn keine öffentlichen Interessen dafür sprechen (diese Wertung trifft die Behörde, der Baum fragt sie nicht). -/
theorem bgl_erkl_wie_modell (fam trenn anteil gebiet sonst : Bool) :
    let l : Lage := { leer with bau := .ja, ort := .ja, bauFam := .ofBool fam, trennung := .ofBool trenn, bauAnteil := .ofBool anteil, bauKlein := .ofBool gebiet, bauSonst := .ofBool sonst }
    (grund l = .erklaerung ↔ Verfahren.erklaerungEntfaellt ⟨fam || trenn || anteil || sonst, gebiet, false, .nein⟩ = .nein) := by
  cases fam <;> cases trenn <;> cases anteil <;> cases gebiet <;> cases sonst <;> decide

/-- **Satz:** Die Frist des Kastens: drei Monate ab Vertrag. -/
theorem bgl_frist :
    Verfahren.binnenDreiMonaten ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some .ja ∧
    Verfahren.binnenDreiMonaten ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some .nein := by
  decide +kernel

/-- **Satz:** Bei Erbschaft und Vermächtnis endet das erste Bild ohne Pflicht, was immer sonst gilt. -/
theorem bgl_erben (l : Lage) (h : l.was = .erben) : gesamt l = .erben ∧ (gesamt l).folge = .keine := by
  have e : auswerten l wasBaum = .erben := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erben := by unfold gesamt; rw [e]
  exact ⟨g, by rw [g]; rfl⟩

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem bgl_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete, miete := .nein }, { leer with ausl := .ja }, { leer with ausl := .ja, lf := .ja, nahe := .ja }, { leer with ausl := .ja, bau := .ja },
      { leer with lf := .ja, lfFam := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja }, { leer with bau := .ja, ort := .ja, bauFam := .ja }, { leer with bau := .ja, ort := .ja }, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslAnderes, .auslFamilie, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .bauOhne, .erklFrei, .erklaerung, .offen] := by
  decide +kernel

/-- **Satz:** Bilder wohlgeformt, jeder Kasten verlinkt, Beginn bei der richtigen Frage. -/
theorem bgl_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.BglGVG.DiagrammKauf
