import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.TGVG.Pflichten

/-!
# Entscheidungsbaum ‚Grundstück in Tirol: Brauche ich eine Genehmigung?‘

Fassung: RIS, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 1, § 4 (`LTI40050725`), § 5 (`LTI40050726`), § 9 (`LTI40046998`), § 10 (`LTI40038838`), § 12 (`LTI40050731`), § 14a (`LTI40050733`), § 15, § 16, § 23, § 31, § 36.
Der Text ist am 1. Jänner 2027 derselbe.

Sechs Bilder: Was erwerben Sie, wer sind Sie, Erbschaft, Land- und Forstgrund, Bauland, Vorbehaltsgemeinde.
Ausnahmefragen haben nur ‚ja‘ und ‚nein‘ (‚weiß nicht‘ zählt wie ‚nein‘); die übrigen Fragen haben ‚weiß nicht‘ mit dem Ergebnis ‚Offen‘.
Die Weichen kommen aus `TGVG.Pflichten`.

## Befunde

* **Befund:** Die Anzeige ist binnen acht Wochen ab Vertrag nötig, nicht erst zusammen mit einem Grundbuchsantrag (§ 23 Abs 1).
* **Befund:** Auch Erben, die nicht zu den gesetzlichen Erben gehören, müssen binnen acht Wochen anzeigen (§ 15 letzter Satz mit § 23 Abs 1); die sechs Monate des § 16 sind die Frist für die Vorlage beim Verlassenschaftsgericht, sonst Versteigerung (§ 17). Ab wann die acht Wochen laufen, sagt das Gesetz nicht.
* **Befund:** Beim Land- und Forstgrund gibt es keine Ausnahme für Miteigentümer (§ 5); die Familienausnahme des § 5 lit c gilt nur für Eigentum und Pacht.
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
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) Ausländer und nicht gleich-\ngestellt? (Gleichgestellt: EU, EWR,\nStaatsvertrag)" Lage.ausl "LTI40050731" (lp `pflicht12Regel)
    (frageAusnahme "scheidung" "Erhalten Sie Baugrund bei der Auf-\nteilung nach rechtskräftiger Scheidung\nzwischen den früheren Partnern?" Lage.trennung "LTI40050731" (lp `ausnahme12)
      (.blatt .auslFrei) (.blatt .auslGenehmigung))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LTI40050725" (lp `genehmigung4) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Hofwohnhaus über 5 Jahre, ins Grundbuch,\nPacht über 3 ha ohne eigenen Betrieb,\nFeld anders genutzt, fast wie Eigentum,\noder (Ausländer) Bauland befristet über\n10 Jahre (Verträge zusammengezählt)?" Lage.miete "LTI40050725" (lp `genehmigung4)
      (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  frageAusnahme "gesetzlich" "Gehören Sie zu den gesetzlichen Erben\nund weicht kein Übereinkommen der\nErben von Gesetz oder Testament ab?" Lage.nahe "LTI40050726" (lp `ausnahme5Fuer)
      (.blatt .erbenFrei) (.blatt .erbenAndere)

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Ist der Grund land- oder\nforstwirtschaftlich genutzt (auch bei\nunterbrochener Nutzung) und kein\nBaugrund (Bauland, Vorbehaltsfläche,\nEntwicklungsbereich)?" Lage.lf "LTI40050725" (lp `genehmigung4)
    (frageAusnahme "lffam" "Gehen ALLE Felder der Person ungeteilt\nals Eigentum oder Pacht an EINE Person:\nPartner (Ehe, eingetragen), Kind, Enkel,\nEltern, Geschwister, Onkel, Neffen,\nSchwiegerkind oder -eltern?" Lage.nahe "LTI40050726" (lp `ausnahme5Fuer)
      (.blatt .lfFrei)
      (frageAusnahme "lfklein" "Höchstens 300 m² oder für die Landwirt-\nschaft ohne Bedeutung, neben Ihrem Grund,\nnoch nie so vergrößert, und nicht\ngegen die örtliche Raumordnung?" Lage.klein "LTI40050726" (lp `ausnahme5Fuer)
        (.blatt .lfFrei)
        (frageAusnahme "lfsonst" "Erwirbt die Gemeinde (eigenes Gebiet),\nLand oder Bund für ihre Aufgaben, ein\nLandes- oder Bodenfonds oder ein Wasser-\nverband zum Hochwasserschutz?" Lage.sonst "LTI40050726" (lp `ausnahme5Fuer)
          (.blatt .lfFrei) (.blatt .lfGenehmigung))))
    (.blatt .bauweiter) (.blatt .offen)

def fzwFamilie (weiter : Baum Lage Blatt) (frei : Blatt) : Baum Lage Blatt :=
  frageAusnahme "vfam" "Familie bis 3. Grad (auch Schwieger-),\nund Grund erklärungsfrei erworben oder\nnoch in der Baufrist?" Lage.nahe "LTI40038838" (lp `ausnahme10)
    (.blatt frei)
    (frageAusnahme "vsch" "Aufteilung nach Scheidung zwischen\nden früheren Partnern?" Lage.trennung "LTI40038838" (lp `ausnahme10)
      (.blatt frei)
      (frageAusnahme "vmit" "Sie sind schon Miteigentümer und lösen\ndie Gemeinschaft auf oder ändern die\nAnteile?" Lage.miteigentum "LTI40038838" (lp `ausnahme10)
        (.blatt frei) weiter))

def vorbehaltBaum : Baum Lage Blatt :=
  frageSicher "vorbehalt" "Liegt es in einer Vorbehaltsgemeinde\n(Verordnung, Gemeinde fragen)?" Lage.ort "LTI40050733" (lp `erklaerung14aRegel)
    (frageAusnahme "freizeitausn" "Schon zulässiger Freizeitwohnsitz oder\nWidmung, die neue erlaubt?" Lage.freizeit "LTI40050733" (lp `erklaerung14aRegel)
      (.blatt .vorbehaltFrei) (fzwFamilie (.blatt .vorbehaltErklaerung) .vorbehaltFrei))
    (.blatt .vorbehaltFrei) (.blatt .offen)

def bauBaum : Baum Lage Blatt :=
  frageSicher "bau" "Ist es ein Baugrundstück? (bebaut,\nBauland, Vorbehalts- oder Sonderfläche,\nEntwicklungsbereich)" Lage.bau "LTI40046998" (lp `erklaerung9Regel)
    (frageSicher "unbebaut" "Ist es unbebaut? (Nur Garage, Schuppen\noder Gartenhaus zählt als unbebaut.)" Lage.unbebaut "LTI40046998" (lp `erklaerung9Regel)
      (frageAusnahme "bfam" "Familie bis 3. Grad (auch Schwieger-),\nund Grund erklärungsfrei erworben oder\nnoch in der Baufrist?" Lage.nahe "LTI40038838" (lp `ausnahme10)
        (.blatt .bauFrei)
        (frageAusnahme "bsch" "Aufteilung nach Scheidung zwischen\nden früheren Partnern?" Lage.trennung "LTI40038838" (lp `ausnahme10)
          (.blatt .bauFrei)
          (frageAusnahme "bmit" "Sie sind schon Miteigentümer und lösen\ndie Gemeinschaft auf oder ändern die\nAnteile?" Lage.miteigentum "LTI40038838" (lp `ausnahme10)
            (.blatt .bauFrei) (.blatt .erklaerung))))
      (.blatt .vorbehaltweiter) (.blatt .offen))
    (.blatt .ohne) (.blatt .offen)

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
  | .erbenAndere => ⟨"erben-andere", "Anzeige bei der Grundverkehrsbehörde\nbinnen 8 Wochen, wenn Feld, unbebautes\nBauland, Vorbehaltsgemeinde oder\nAusländer betroffen sind (rechnen Sie ab\nZustellung der Einantwortung).\nDem Gericht binnen 6 Monaten ab Rechts-\nkraft den Bescheid vorlegen, sonst\nVersteigerung. Strafe bis 80.000 €.", .ende, "LTI40050726", lp `ausnahme5Fuer⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung und keine Erklärung\nnach diesem Gesetz für diese Miete\noder Pacht.", .ende, "LTI40050725", lp `genehmigung4⟩
  | .auslFrei => ⟨"ausl-frei", "Keine Genehmigung und keine Erklärung.\nDie Behörde bestätigt das auf Anzeige.", .ende, "LTI40050731", lp `ausnahme12⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Anzeige binnen 8\nWochen ab Vertrag. Bei Feld oder un-\nbebautem Bauland gelten deren Pflichten\ndazu, in Vorbehaltsgemeinden auch die\nErklärung: kein neuer Freizeitwohnsitz.", .ende, "LTI40050731", lp `pflicht12Regel⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung nach § 4.\nAnzeige und Nachweis, damit die\nBehörde das bestätigen kann.", .ende, "LTI40050726", lp `ausnahme5Fuer⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Anzeige binnen 8\nWochen ab Vertrag. Vorher nicht durch-\nführen. In Vorbehaltsgemeinden auch:\nErklärung, kein neuer Freizeitwohnsitz.", .ende, "LTI40050725", lp `pflicht4Regel⟩
  | .ohne => ⟨"ohne", "Für Österreicher und Gleichgestellte\nkeine Pflicht nach diesem Gesetz.", .ende, "LTI40050725", lp `genehmigung4⟩
  | .bauFrei => ⟨"bau-frei", "Keine Erklärung nach § 9. Die Behörde\nbestätigt das auf Anzeige.", .ende, "LTI40038838", lp `ausnahme10⟩
  | .erklaerung => ⟨"erklaerung", "Erklärung nötig: Sie bebauen innerhalb\nder Frist (meist 10 Jahre). Anzeige\nbinnen 8 Wochen ab Vertrag. In Vor-\nbehaltsgemeinden auch: kein neuer\nFreizeitwohnsitz.", .ende, "LTI40046998", lp `erklaerung9Regel⟩
  | .vorbehaltFrei => ⟨"vorbehalt-frei", "Keine Erklärung nach diesem Gesetz.\nOb ein Freizeitwohnsitz erlaubt ist,\nregelt die Raumordnung.", .ende, "LTI40050733", lp `erklaerung14aRegel⟩
  | .vorbehaltErklaerung => ⟨"vorbehalt-erkl", "Erklärung nötig: kein neuer Freizeit-\nwohnsitz. Anzeige binnen 8 Wochen ab\nVertrag bei der Grundverkehrsbehörde.", .ende, "LTI40050733", lp `erklaerung14aRegel⟩
  | .offen => ⟨"offen", "Offen: Zeigen Sie das Geschäft binnen\n8 Wochen ab Vertrag bei der Grundver-\nkehrsbehörde an und fragen Sie.\nSchon später? Sofort anzeigen.", .ende, "LTI40050725", lp `pflicht4Regel⟩

def wasDiagramm : Diagramm :=
  zeichnen "Tirol: Was bekommen Sie?\nUnsicher? Anzeige binnen 8 Wochen ab Vertrag." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Tirol: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Tirol: Erbschaft\nUnsicher? Dann nein." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Tirol: Welcher Grund?\nUnsicher bei einer Ausnahme? Dann nein.\nAnzeige binnen 8 Wochen ab Vertrag." Blatt.kasten lfBaum

def vorbehaltDiagramm : Diagramm :=
  zeichnen "Tirol: Vorbehaltsgemeinde\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten vorbehaltBaum

def bauDiagramm : Diagramm :=
  zeichnen "Tirol: Bauland\nUnsicher bei einer Ausnahme? Dann nein.\nAnzeige binnen 8 Wochen ab Vertrag." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Pflichten

/-- **Satz:** Die drei Land- und Forst-Ausnahmen folgen `pflicht4Regel`: Genehmigung genau dann, wenn keine greift. -/
theorem tir_land_wie_modell (fam klein sonst : Bool) :
    (grund { leer with lf := .ja, nahe := .ofBool fam, klein := .ofBool klein, sonst := .ofBool sonst } = .lfGenehmigung ↔
      pflicht4Regel .landwirtschaftlich .eigentum (if fam then .angehoerige .verwandtGeradeLinie true else .keine) = .ja ∧
      pflicht4Regel .landwirtschaftlich .eigentum (if klein then .kleinflaeche 300 true true .ja else .keine) = .ja ∧
      pflicht4Regel .landwirtschaftlich .eigentum (if sonst then .gemeinde .ja true else .keine) = .ja) := by
  cases fam <;> cases klein <;> cases sonst <;> decide

/-- **Satz:** Die Bauland-Ausnahmen folgen `erklaerung9Regel`, die Ausnahmefragen der Vorbehaltsgemeinde `erklaerung14aRegel`. -/
theorem tir_bau_wie_modell (fam sch mit : Bool) :
    (grund { leer with bau := .ja, unbebaut := .ja, nahe := .ofBool fam, trennung := .ofBool sch, miteigentum := .ofBool mit } = .erklaerung ↔
      erklaerung9Regel .unbebautesBaugrundstueck .eigentum (if fam then .angehoerige .verwandtGeradeLinie true false else .keine) = .ja ∧
      erklaerung9Regel .unbebautesBaugrundstueck .eigentum (if sch then .scheidung true true else .keine) = .ja ∧
      erklaerung9Regel .unbebautesBaugrundstueck .eigentum (if mit then .miteigentum true else .keine) = .ja) ∧
    (grund { leer with bau := .ja, ort := .ja, nahe := .ofBool fam, trennung := .ofBool sch, miteigentum := .ofBool mit } = .vorbehaltErklaerung ↔
      erklaerung14aRegel true false .bebautesBaugrundstueck .eigentum .keine (if fam then .angehoerige .verwandtGeradeLinie true false else .keine) .nein .keine = .ja ∧
      erklaerung14aRegel true false .bebautesBaugrundstueck .eigentum .keine (if sch then .scheidung true true else .keine) .nein .keine = .ja ∧
      erklaerung14aRegel true false .bebautesBaugrundstueck .eigentum .keine (if mit then .miteigentum true else .keine) .nein .keine = .ja) := by
  cases fam <;> cases sch <;> cases mit <;> decide

/-- **Satz:** Die Ausländer-Weiche folgt `pflicht12Regel`; eine Scheidungsaufteilung befreit nur beim Baugrund. -/
theorem tir_ausl_wie_modell (sch : Bool) :
    (gesamt { leer with ausl := .ja, trennung := .ofBool sch } = .auslGenehmigung ↔
      pflicht12Regel .ja .unbebautesBaugrundstueck .eigentum (if sch then .scheidung true true else .keine) = .ja) ∧
    pflicht12Regel .ja .landwirtschaftlich .eigentum (.scheidung true true) ≠ .nein := by
  cases sch <;> decide

/-- **Satz:** Wer nicht sicher zu den gesetzlichen Erben ohne abweichendes Übereinkommen gehört, landet nie bei ‚frei‘. -/
theorem tir_erben (l : Lage) (h : l.was = .erben) (n : l.nahe ≠ .ja) : gesamt l = .erbenAndere ∧ (gesamt l).folge = .offen := by
  have e : auswerten l wasBaum = .erbfall := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erbenAndere := by
    simp only [gesamt, e, erbBaum, frageAusnahme_offen _ _ _ _ _ _ _ _ n]; rfl
  exact ⟨g, by rw [g]; rfl⟩

theorem tir_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben }, { leer with was := .miete }, { leer with ausl := .ja, trennung := .ja }, { leer with ausl := .ja },
      { leer with lf := .ja, nahe := .ja }, { leer with lf := .ja }, leer, { leer with bau := .ja, unbebaut := .ja, nahe := .ja }, { leer with bau := .ja, unbebaut := .ja },
      { leer with bau := .ja }, { leer with bau := .ja, ort := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenAndere, .mieteFrei, .auslFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .bauFrei, .erklaerung, .vorbehaltFrei, .vorbehaltErklaerung, .offen] := by
  decide +kernel

theorem tir_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt ∧ vorbehaltDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm && alleKnotenVerlinkt vorbehaltDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm, vorbehaltDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["gesetzlich"], ["lf"], ["bau"], ["vorbehalt"]] := by
  decide +kernel

end AustrianLawLean.TGVG.DiagrammKauf
