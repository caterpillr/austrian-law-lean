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
* **Befund:** Die Bestimmungen für Baugrundstücke (§ 15) und für Land und Forst (§ 4) gelten nur für Inländer und Gleichgestellte; ein nach § 26 ausgenommener Ausländer braucht daher auch keine Erklärung.
* **Befund:** ‚Baugrundstück‘ ist auch jedes bebaute Grundstück außerhalb des Baulandes (§ 4a Z 5 lit b), etwa ein Wochenendhaus im Freiland.
* **Befund:** Beim Land- und Forstgrund gibt es keine Ausnahme für Miteigentümer (§ 6).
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
  | auslFrei
  | auslKg
  | auslAnderes
  | lfFrei
  | lfGenehmigung
  | wohnrecht
  | ohne
  | bauFrei
  | erklaerung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.StmkGVG.Genehmigung (`AustrianLawLean.StmkGVG.Genehmigung ++ n)
def lb (n : Lean.Name) : String := docs `AustrianLawLean.StmkGVG.Bauland (`AustrianLawLean.StmkGVG.Bauland ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) Ausländer? (EU-, EWR-Bürger und\nbestimmte Briten gelten als Inländer)" Lage.ausl "LST40031137" (lb `auslaender23)
    (frageAusnahme "auslfam" "Von Ehegatten, eingetr. Partnern, Lebens-\ngefährten (3 Jahre), gerader Linie,\nGeschwistern, Onkeln, Neffen oder Nichten,\noder laut Staatsvertrag frei?" Lage.nahe "LST40031137" (lb `auslaender23)
      (.blatt .auslFrei)
      (frageSicher "auslkg" "In einer ausgenommenen Katastralgemeinde\n(§ 3, etwa Graz) und außerhalb einer\nZweitwohnsitz-Beschränkungszone?" Lage.sonst "LST40031136" (lb `auslaenderAbschnitt)
        (.blatt .auslKg)
        (frageSicher "auslgrund" "Land- oder Forstgrund, Bauland oder\nbebauter Grund?" (fun l => Wertung.oder l.lf l.bau) "LST40031136" (lb `auslaenderAbschnitt)
          (.blatt .auslGenehmigung) (.blatt .auslAnderes) (.blatt .offen))
        (.blatt .offen)))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LST40031132" (lb `Recht) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Pacht über 2 ha (nahe Verträge zusammen)\nund über 20 Jahre, Feld anders genutzt,\nBauland über 20 Jahre oder unbefristet,\noder Rechte fast wie ein Eigentümer?" Lage.miete "LST40031132" (lb `rechtErklaerung)
      (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  frageAusnahme "kreis" "Kind (auch Wahl-, Stiefkind), Enkel, Eltern,\nGroßeltern oder deren Nachkommen, Urgroß-\neltern, Ehegatte, eingetr. Partner oder\nLebensgefährte der verstorbenen Person?" Lage.nahe "LST40031142" (lb `rechtErklaerung)
    (.blatt .erbenFrei)
    (frageSicher "ezone" "Bauland oder bebauter Grund in einer\nBeschränkungszone für Zweitwohnsitze?" (fun l => Wertung.und l.bau l.freizeit) "LST40031142" (lb `rechtErklaerung)
      (.blatt .erbenPruefen)
      (frageSicher "eausl" "Sind Sie Ausländer (nicht EU, EWR)?" Lage.ausl "LST40031142" (lb `rechtErklaerung)
        (frageSicher "ekg" "Liegt der Grund in einer ausgenommenen\nKatastralgemeinde (§ 3, etwa Graz)?" Lage.sonst "LST40018864" (lb `auslaenderAbschnitt)
          (.blatt .erbenFrei) (.blatt .erbenPruefen) (.blatt .offen))
        (.blatt .erbenFrei) (.blatt .offen))
      (.blatt .offen))

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Freiland, Aufschließungs- oder Dorfgebiet\nund in einem land- oder forstwirtschaft-\nlichen Betrieb genutzt (auch wenn gerade\nbrach)?" Lage.lf "LST40031121" (lg `genehmigungspflicht)
    (frageSicher "lfkg" "In einer ausgenommenen Katastralgemeinde\n(§ 3, etwa Graz)?" Lage.ort "LST40018864" (lg `genehmigungspflicht)
      (.blatt .bauweiter)
      (frageAusnahme "lffam" "An Ehegatten, eingetr. Partner, Lebens-\ngefährten (3 Jahre), gerade Linie, Schwie-\ngerkind oder -eltern, Wahl-/Stiefkind,\nGeschwister, Onkel, Neffen, Nichten?" Lage.lfFam "LST40031122" (lg `familienausnahme)
        (frageSicher "eigentum" "Bekommen Sie das Eigentum?" (fun l => Wertung.ofBool (l.was == .eigentum)) "LST40031122" (lg `familienausnahme)
          (.blatt .lfFrei) (.blatt .offen) (.blatt .offen))
        (frageAusnahme "lfklein" "Höchstens 3000 m², samt angrenzenden\nZukäufen der letzten 7 Jahre?" Lage.lfKlein "LST40031122" (lg `freistellung)
          (.blatt .lfFrei)
          (frageAusnahme "lfsonst" "Für öffentliche Verwaltung oder Verkehr,\nBodenreform vor der Agrarbezirksbehörde\noder Trennstück nach Teilungsgesetz?" Lage.lfSonst "LST40031122" (lg `freistellung)
            (.blatt .lfFrei)
            (frageAusnahme "nurwohnen" "Bekommen Sie nur ein Wohn- oder\nGebrauchsrecht (ohne Fruchtgenuss und\nohne Eigentum)?" Lage.lfAnteil "LST40031121" (lg `genehmigungspflicht)
              (.blatt .wohnrecht) (.blatt .lfGenehmigung)))))
      (.blatt .offen))
    (.blatt .bauweiter) (.blatt .offen)

def bauBaum : Baum Lage Blatt :=
  frageSicher "bau" "Bauland oder bebauter Grund (auch ein\nWochenendhaus im Freiland)?" Lage.bau "LST40031132" (lb `erklaerungspflicht16)
    (frageSicher "zone" "Liegt es in einer Vorbehaltsgemeinde in\neiner Beschränkungszone für Zweit-\nwohnsitze (Gemeinde fragen)?" Lage.freizeit "LST40031130" (lb `erklaerungspflicht16)
      (frageAusnahme "bfam" "An Ehegatten, eingetr. Partner, Lebens-\ngefährten (3 Jahre), gerade Linie, Schwie-\ngerkind oder -eltern, Wahl-/Stiefkind,\nGeschwister, Onkel, Neffen, Nichten?" Lage.bauFam "LST40031134" (lb `erklaerungspflicht16)
        (.blatt .bauFrei)
        (frageAusnahme "bmit" "Sie sind schon Miteigentümer und lösen die\nGemeinschaft auf oder ändern die Anteile?" Lage.bauAnteil "LST40031134" (lb `erklaerungspflicht16)
          (.blatt .bauFrei)
          (frageAusnahme "bzweit" "Mind. 1 Jahr vor der Zone nur als Zweit-\nwohnsitz genutzt und für dauerndes\nWohnen ungeeignet?" Lage.bauGarage "LST40031134" (lb `erklaerungspflicht16)
            (.blatt .bauFrei)
            (frageAusnahme "bsonst" "Gastgewerbliche Beherbergung, öffentliche\nVerwaltung oder Verkehr, oder Trennstück?" Lage.bauSonst "LST40031134" (lb `erklaerungspflicht16)
              (.blatt .bauFrei) (.blatt .erklaerung)))))
      (.blatt .ohne) (.blatt .offen))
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
  | .erbfall => auswerten l erbBaum
  | b => b

def Blatt.folge : Blatt → Folge
  | .person | .erbfall | .bauweiter => .offen
  | .weiter | .erbenPruefen | .wohnrecht | .offen => .offen
  | .erbenFrei | .mieteFrei | .auslFrei | .auslKg | .auslAnderes | .lfFrei | .ohne | .bauFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Genehmigung und keine Erklärung\nnach diesem Gesetz.", .ende, "LST40031142", lb `rechtErklaerung⟩
  | .erbenPruefen => ⟨"erben-pruefen", "Erklärung oder Antrag binnen einem Monat\nab Zustellung der Einantwortung; bis etwa\nein Jahr danach verbüchern oder\nweitergeben.", .ende, "LST40031142", lb `erklaerungspflicht16⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung und keine Erklärung\nfür diese Miete oder Pacht.", .ende, "LST40031132", lb `rechtErklaerung⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen einem\nMonat ab Vertrag bei der Grundverkehrs-\nbehörde. Vorher nicht durchführen.", .ende, "LST40031137", lb `auslaender23⟩
  | .auslFrei => ⟨"ausl-frei", "Keine Genehmigung. Eine Bestätigung\ndazu beantragen Sie binnen einem Monat\nab Vertrag.", .ende, "LST40031137", lb `auslaender23⟩
  | .auslKg => ⟨"ausl-kg", "In dieser Katastralgemeinde gilt der\nAusländer-Teil nicht: keine Genehmigung.", .ende, "LST40031136", lb `auslaenderAbschnitt⟩
  | .auslAnderes => ⟨"ausl-anderes", "Kein Feld und kein Bauland: nach diesem\nGesetz keine Genehmigung.", .ende, "LST40031136", lb `auslaenderAbschnitt⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Eine Bestätigung\ndazu beantragen Sie binnen einem\nMonat ab Vertrag.", .ende, "LST40031122", lg `genehmigungspflicht⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen einem\nMonat ab Vertrag bei der Grundverkehrs-\nbehörde. Vorher nicht durchführen.", .ende, "LST40031123", lg `genehmigungspflicht⟩
  | .wohnrecht => ⟨"wohnrecht", "Offen: § 5 nennt dieses Recht nicht.\nEs zählt, wenn es die Land- oder Forst-\nwirtschaft beeinträchtigt. Behörde fragen\noder binnen einem Monat beantragen.", .ende, "LST40031121", lg `genehmigungspflicht⟩
  | .ohne => ⟨"ohne", "Keine Erklärung nach diesem Gesetz. Ein\nZweitwohnsitz kann trotzdem nach der\nRaumordnung verboten sein.", .ende, "LST40031130", lb `erklaerungspflicht16⟩
  | .bauFrei => ⟨"bau-frei", "Keine Erklärung. Eine Bestätigung dazu\nbeantragen Sie binnen einem Monat ab\nVertrag.", .ende, "LST40031134", lb `erklaerungspflicht16⟩
  | .erklaerung => ⟨"erklaerung", "Erklärung nötig (kein Zweitwohnsitz),\nbinnen einem Monat ab Vertrag an die\nGrundverkehrsbehörde. Ohne sie kein\nGrundbuch.", .ende, "LST40031132", lb `erklaerungspflicht16⟩
  | .offen => ⟨"offen", "Offen: Stellen Sie binnen einem Monat ab\nVertrag den Antrag oder die Erklärung bei\nder Grundverkehrsbehörde.\nFrist vorbei? Sofort nachholen.", .ende, "LST40031123", lg `antragsfrist⟩

def wasDiagramm : Diagramm :=
  zeichnen "Steiermark: Was bekommen Sie?\nUnsicher? Antrag binnen einem Monat." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Steiermark: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Steiermark: Erbschaft\nUnsicher bei der Familie? Dann nein." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Steiermark: Welcher Grund?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag oder Erklärung binnen einem Monat." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Steiermark: Bauland\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag oder Erklärung binnen einem Monat." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Geschaeft Verhaeltnis)

/-- Die Antworten als Geschäft (Eigentum, Inländer): Die übrigen Ausnahmen stehen im Feld `bodenreform`. -/
def geschaeft (lf kg fam klein sonst : Bool) : Geschaeft :=
  ⟨.eigentum, if klein then 3000 else 100000, 0, .unbefristet, lf, !kg, true, .nein, false, sonst, false, if fam then .geradeLinie else .keines, 0⟩

/-- **Satz:** Die Land- und Forst-Weichen folgen `genehmigungspflicht` (Eigentum, außerhalb ausgenommener Katastralgemeinden). -/
theorem stmk_land_wie_modell (lf fam klein sonst : Bool) :
    let l : Lage := { leer with lf := .ofBool lf, lfFam := .ofBool fam, lfKlein := .ofBool klein, lfSonst := .ofBool sonst }
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflicht (geschaeft lf false fam klein sonst) = some .ja) := by
  cases lf <;> cases fam <;> cases klein <;> cases sonst <;> decide

/-- **Satz:** Die Bauland-Weichen folgen `erklaerungspflicht16`; jede der vier Ausnahmefragen genügt. -/
theorem stmk_bau_wie_modell (zone fam anteil zweit sonst : Bool) :
    (grund { leer with bau := .ja, freizeit := .ofBool zone, bauFam := .ofBool fam, bauAnteil := .ofBool anteil, bauGarage := .ofBool zweit, bauSonst := .ofBool sonst } = .erklaerung ↔
      Bauland.erklaerungspflicht16 .ja (.ofBool zone) .eigentum (.ofBool (fam || anteil || zweit || sonst)) = .ja) := by
  cases zone <;> cases fam <;> cases anteil <;> cases zweit <;> cases sonst <;> decide

/-- **Satz:** Die Ausländer-Weichen folgen `auslaender23`, außerhalb einer Beschränkungszone; wer ausgenommen ist, braucht auch keine
    Erklärung. -/
theorem stmk_ausl_wie_modell (fam kg grund : Bool) :
    (gesamt { leer with ausl := .ja, nahe := .ofBool fam, sonst := .ofBool kg, lf := .ofBool grund, bau := .nein, freizeit := .ja } = .auslGenehmigung ↔
      Bauland.auslaender23 .ja (.ofBool grund) .nein (.ofBool kg) .nein (.ofBool fam) = .ja) ∧
    (fam = true → gesamt { leer with ausl := .ja, nahe := .ja, bau := .ja, freizeit := .ja } = .auslFrei) := by
  cases fam <;> cases kg <;> cases grund <;> decide

theorem stmk_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben, bau := .ja, freizeit := .ja }, { leer with was := .miete },
      { leer with ausl := .ja, lf := .ja }, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja, sonst := .ja }, { leer with ausl := .ja },
      { leer with lf := .ja, lfFam := .ja }, { leer with lf := .ja }, { leer with lf := .ja, lfAnteil := .ja }, leer, { leer with bau := .ja, freizeit := .ja, bauFam := .ja },
      { leer with bau := .ja, freizeit := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenPruefen, .mieteFrei, .auslGenehmigung, .auslFrei, .auslKg, .auslAnderes, .lfFrei, .lfGenehmigung, .wohnrecht, .ohne, .bauFrei,
      .erklaerung, .offen] := by
  decide +kernel

theorem stmk_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["kreis"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.StmkGVG.DiagrammKauf
