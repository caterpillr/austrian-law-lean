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

-- Modultabelle: Grunderwerb in Vorarlberg als Entscheidungsbaum | `vbg_land_wie_modell`, `vbg_ausl_wie_modell`, `vbg_bauland`, `vbg_bauland_grenzen`, `vbg_erben_fremd`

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
  | wohnrecht
  | ohne
  | baulandFrei
  | erklaerung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.VGVG.Genehmigung (`AustrianLawLean.VGVG.Genehmigung ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) ausländisch und nicht\ngleichgestellt? (Gleichgestellt: EU-Recht\nund Staatsverträge)" Lage.ausl "LVB40037550" (lg `auslaenderPflicht)
    (frageAusnahme "auslfam" "Gerade Linie (auch Schwieger- und Stief-\nkinder), Geschwister (auch deren Partner),\nEhe- oder eingetr. Partner, oder Aufteilung\nnach Scheidung?" Lage.nahe "LVB40037552" (lg `ausnahme9)
      (.blatt .auslFrei)
      (frageAusnahme "auslonkel" "Von Onkel/Tante an Neffe/Nichte oder\numgekehrt, und Sie (Erwerber) gehören zu\nden gesetzlichen Erben?" Lage.klein "LVB40037552" (lg `ausnahme9)
        (.blatt .auslFrei)
        (frageAusnahme "auslzweck" "Energie, Entsorgung, Straße, Bahn, Hoch-\nwasserschutz, Bodenreform, Bergbau oder\nLiegenschaftsteilung (§§ 13, 15)?" Lage.sonst "LVB40037552" (lg `ausnahme9)
          (.blatt .auslFrei)
          (frageAusnahme "auslklein" "Eigentum an unbebautem Feld oder Wald bis\n300 m², Teilung bewilligt?" Lage.lfKlein "LVB40037552" (lg `ausnahme9)
            (.blatt .auslFrei) (.blatt .auslGenehmigung)))))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LVB40037547" (lg `Recht4) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Pacht eines Landwirtschaftsbetriebs (oder\nvon Feld in Verordnungsgebiet), Ferien-\nräume über 3 Jahre, oder (Ausländer)\netwas anderes als Ihr ganzjähriges\nZuhause oder Ferienräume bis 3 Jahre?" Lage.miete "LVB40037547" (lg `genehmigungspflicht4) (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  frageSicher "naechste" "Sind Sie Kind, Enkel, Eltern, Groß-\neltern oder deren Nachkommen, Urgroß-\nelter, Ehegatte oder Partner der\nverstorbenen Person?" Lage.nahe "LVB40037552" (lg `ausnahme9)
      (.blatt .erbenFrei) (.blatt .erbenFremd) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Ist der Grund land- oder\nforstwirtschaftlich (nicht Bauland)?" Lage.lf "LVB40037547" (lg `genehmigungspflicht4)
    (frageAusnahme "lffam" "Gerade Linie (auch Schwieger- und Stief-\nkinder), Geschwister (auch deren Partner),\nEhe- oder eingetr. Partner, oder Aufteilung\nnach Scheidung?" Lage.lfFam "LVB40037552" (lg `ausnahme9)
      (.blatt .lfFrei)
      (frageAusnahme "lfonkel" "Von Onkel/Tante an Neffe/Nichte oder\numgekehrt, und Sie (Erwerber) gehören zu\nden gesetzlichen Erben?" Lage.klein "LVB40037552" (lg `ausnahme9)
        (.blatt .lfFrei)
        (frageAusnahme "lfzweck" "Energie, Entsorgung, Straße, Bahn, Hoch-\nwasserschutz, Bodenreform, Bergbau oder\nLiegenschaftsteilung (§§ 13, 15)?" Lage.lfSonst "LVB40037552" (lg `ausnahme9)
          (.blatt .lfFrei)
          (frageAusnahme "lfklein" "Eigentum an unbebautem Feld oder Wald bis\n300 m², Teilung bewilligt?" Lage.lfKlein "LVB40037552" (lg `ausnahme9)
            (.blatt .lfFrei)
              (frageAusnahme "nurwohnen" "Bekommen Sie nur ein Wohnrecht\n(ohne Fruchtgenuss und ohne Eigentum)?" Lage.lfAnteil "LVB40037547" (lg `Recht4)
                (.blatt .wohnrecht) (.blatt .lfGenehmigung))))))
    (.blatt .bauweiter) (.blatt .offen)

def bauBaum : Baum Lage Blatt :=
  frageSicher "bau" "Ist es ein unbebautes Grundstück,\ndas als Baufläche gewidmet ist?" Lage.bau "LVB40037574" (lg `erklaerungspflicht6a)
    (frageSicher "eigbau" "Bekommen Sie das Eigentum oder ein\nBaurecht (Recht, auf fremdem Grund zu\nbauen)?" (fun l => Wertung.oder (Wertung.ofBool (l.was == .eigentum)) l.ort) "LVB40037574" (lg `erklaerungspflicht6a)
      (frageAusnahme "baufam" "Gerade Linie (auch Schwieger- und Stief-\nkinder), Geschwister (auch deren Partner),\nEhe- oder eingetr. Partner, oder Aufteilung\nnach Scheidung?" Lage.bauFam "LVB40037552" (lg `ausnahme9)
        (.blatt .baulandFrei)
        (frageAusnahme "bauonkel" "Von Onkel/Tante an Neffe/Nichte oder\numgekehrt, und Sie (Erwerber) gehören zu\nden gesetzlichen Erben?" Lage.klein "LVB40037552" (lg `ausnahme9)
          (.blatt .baulandFrei)
          (frageAusnahme "bauzweck" "Energie, Entsorgung, Straße, Bahn, Hoch-\nwasserschutz, Bodenreform, Bergbau oder\nLiegenschaftsteilung (§§ 13, 15)?" Lage.bauSonst "LVB40037552" (lg `ausnahme9)
            (.blatt .baulandFrei)
            (frageAusnahme "bau800" "Bis 800 m², Sie sind ein Mensch (keine\nFirma) und haben diese Ausnahme noch nie\ngenutzt?" Lage.bauKlein "LVB40037574" (lg `erklaerungspflicht6a)
              (.blatt .baulandFrei)
              (frageAusnahme "bau3000" "Bis 3000 m², direkt neben Ihrer Betriebs-\nanlage, für deren Erweiterung geeignet\n(je Standort einmal)?" Lage.bauGarage "LVB40037574" (lg `erklaerungspflicht6a)
                (.blatt .baulandFrei)
                (frageAusnahme "bautausch" "Erklärungsfrei erworbener Grund: Tausch,\nMiteigentumsanteil ohne Bebauungsrecht,\noder Teilung genau im Umfang Ihres Anteils?" Lage.bauAnteil "LVB40037574" (lg `erklaerungspflicht6a)
                  (.blatt .baulandFrei)
                  (frageAusnahme "bauform" "Wegen Größe, Form oder Lage nicht\nbebaubar?" Lage.beruf "LVB40037574" (lg `erklaerungspflicht6a)
                    (.blatt .baulandFrei) (.blatt .erklaerung))))))))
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
  | .weiter | .erbenFremd | .wohnrecht | .offen => .offen
  | .erbenFrei | .mieteFrei | .auslFrei | .lfFrei | .ohne | .baulandFrei => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .erklaerung => .erklaerung

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Genehmigung. Fürs Grundbuch\nweisen Sie das Verwandtschafts-\nverhältnis nach. Binnen einem Jahr\nverbüchern.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .erbenFremd => ⟨"erben-fremd", "Offen: Genehmigung möglich (außer bei\nUmgehung ist zu genehmigen). Unbebautes\nBauland über 800 m²: auch Bebauungs-\nerklärung. Behörde fragen.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .auslFrei => ⟨"ausl-frei", "Keine Genehmigung. Fürs Grundbuch\nbraucht es meist eine Bestätigung,\ndass keine nötig ist.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag beim Gemeinde-\namt. Unbebautes Bauland: die\nBebauungserklärung beilegen.", .ende, "LVB40037550", lg `auslaenderPflicht⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Fürs Grundbuch\nbraucht es meist eine Bestätigung,\ndass keine nötig ist.", .ende, "LVB40037552", lg `ausnahme9⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag beim Gemeinde-\namt. Vorher kein Grundbuch.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩
  | .wohnrecht => ⟨"wohnrecht", "Offen: § 4 nennt Gebrauch und Frucht-\ngenuss, das Wohnungsrecht nur § 7\neigens. Behörde fragen oder binnen\n3 Monaten beantragen.", .ende, "LVB40037547", lg `Recht4⟩
  | .ohne => ⟨"ohne", "Keine Genehmigung und keine Erklärung\nnach diesem Gesetz. Fürs Grundbuch\nbei Bauland den Nachweis „bebaut“.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .baulandFrei => ⟨"bauland-frei", "Keine Erklärung nötig. Fürs Grundbuch\neine Bestätigung der Behörde, dass\nkeine nötig ist.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .erklaerung => ⟨"erklaerung", "Erklärung binnen 3 Monaten an die Grund-\nverkehrs-Landeskommission: Bebauung in\n10 Jahren. Mit mehr als 5 ha unbebautem\nBauland wird sie nicht bestätigt.", .ende, "LVB40037574", lg `erklaerungspflicht6a⟩
  | .offen => ⟨"offen", "Offen: Antrag binnen 3 Monaten ab Vertrag\nbeim Gemeindeamt, und fragen, ob eine\nErklärung fehlt. Frist vorbei? Sofort\nnachholen.", .ende, "LVB40037547", lg `genehmigungspflicht4⟩

def wasDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 3 Monaten." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Erbschaft\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Welcher Grund?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 3 Monaten." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Vorarlberg: Bauland\nUnsicher bei einer Ausnahme? Dann nein.\nErklärung binnen 3 Monaten." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Ausnahme Recht4 Recht7 Auslaender Bauausnahme Recht6a)

/-- **Satz:** Im Land- und Forstbereich folgt die Weiche `genehmigungspflicht4`; die vier Ausnahmefragen wirken wie § 9 Abs 1. -/
theorem vbg_land_wie_modell (lf fam onkel zweck klein : Bool) :
    (grund { leer with lf := .ofBool lf, lfFam := .ofBool fam, klein := .ofBool onkel, lfSonst := .ofBool zweck, lfKlein := .ofBool klein } = .lfGenehmigung ↔
      Genehmigung.genehmigungspflicht4 .eigentum true false ⟨false, lf, false, 100000, false, .ofBool (fam || onkel || zweck || klein)⟩ = .ja) := by
  cases lf <;> cases fam <;> cases onkel <;> cases zweck <;> cases klein <;> decide

/-- **Satz:** Bei Ausländern folgt die Weiche `auslaenderPflicht` (Eigentum, ohne Gleichstellung). -/
theorem vbg_ausl_wie_modell (fam onkel zweck klein : Bool) :
    (gesamt { leer with ausl := .ja, nahe := .ofBool fam, klein := .ofBool onkel, sonst := .ofBool zweck, lfKlein := .ofBool klein } = .auslGenehmigung ↔
      Genehmigung.auslaenderPflicht ⟨.eigentum, false, false, false, 0, false, false, .nein, ⟨fam || onkel || zweck || klein, false, false, 100000, false, .nein⟩⟩ = .ja) := by
  cases fam <;> cases onkel <;> cases zweck <;> cases klein <;> decide +kernel

/-- **Satz:** Die Bauland-Fragen folgen `erklaerungspflicht6a` (Eigentum); die Flächen stehen nur im Modell. -/
theorem vbg_bauland (fam k800 k3000 tausch form : Bool) :
    (grund { leer with bau := .ja, bauFam := .ofBool fam, bauKlein := .ofBool k800, bauGarage := .ofBool k3000, bauAnteil := .ofBool tausch, beruf := .ofBool form } = .erklaerung ↔
      Genehmigung.erklaerungspflicht6a .eigentum true ⟨k800, if k800 then 800 else if k3000 then 3000 else 5000, k3000, tausch, false, false, .ofBool form, .ofBool fam⟩ = .ja) := by
  cases fam <;> cases k800 <;> cases k3000 <;> cases tausch <;> cases form <;> decide

/-- **Satz:** Die 800-m²-Grenze im Modell: 800 m² sind frei, 801 m² nicht; ein Wohnrecht braucht nie eine Erklärung. -/
theorem vbg_bauland_grenzen :
    Genehmigung.erklaerungspflicht6a .eigentum true ⟨true, 800, false, false, false, false, .nein, .nein⟩ = .nein ∧
    Genehmigung.erklaerungspflicht6a .eigentum true ⟨true, 801, false, false, false, false, .nein, .nein⟩ = .ja ∧
    Genehmigung.erklaerungspflicht6a .anderes true ⟨false, 5000, false, false, false, false, .nein, .nein⟩ = .nein ∧
    grund { leer with was := .recht, bau := .ja, ort := .nein } = .ohne := by
  decide

/-- **Befund:** Erben außerhalb der nächsten Angehörigen: Das Bild sagt ‚offen‘, nie ‚frei‘. -/
theorem vbg_erben_fremd (l : Lage) (h : l.was = .erben) (n : l.nahe = .nein) : gesamt l = .erbenFremd ∧ (gesamt l).folge = .offen := by
  have e : auswerten l wasBaum = .erbfall := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erbenFremd := by
    simp [gesamt, e, erbBaum, frageSicher, auswerten, drei, n, stelle]
  exact ⟨g, by rw [g]; rfl⟩

theorem vbg_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben }, { leer with was := .miete }, { leer with ausl := .ja, nahe := .ja }, { leer with ausl := .ja },
      { leer with lf := .ja, lfFam := .ja }, { leer with lf := .ja }, { leer with lf := .ja, lfAnteil := .ja }, leer, { leer with bau := .ja, bauFam := .ja }, { leer with bau := .ja }, { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenFremd, .mieteFrei, .auslFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .wohnrecht, .ohne, .baulandFrei, .erklaerung, .offen] := by
  decide +kernel

theorem vbg_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["naechste"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.VGVG.DiagrammKauf
