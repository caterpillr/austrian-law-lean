import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.NoeGVG.Genehmigung
import AustrianLawLean.NoeGVG.Auslaender
import AustrianLawLean.NoeGVG.Verfahren

/-!
# Entscheidungsbaum ‚Grundstück in Niederösterreich: Brauche ich eine Genehmigung?‘

Fassung: RIS, NÖ Grundverkehrsgesetz 2007, Gesetzesnummer `20001061`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 2, § 4 (`LNO40041028`), § 5 (`LNO40041029`), § 10 (`LNO40088270`), § 17 (`LNO40012347`), § 18 (`LNO40041042`), § 25, § 38.
Der Text ist am 1. Jänner 2027 derselbe.

Zwei Bilder: (1) Was erwerben Sie und wer sind Sie? (2) Land- und Forstwirtschaft.
Die Weichen kommen aus `NoeGVG.Genehmigung`, `NoeGVG.Auslaender` und `NoeGVG.Verfahren`.

## Befunde

* **Befund:** Das Gesetz regelt nur Geschäfte unter Lebenden (§§ 4, 17). Für Erbschaft und Vermächtnis verlangt es nichts (`noe_erben`).
* **Befund:** Für Bauland gibt es keine Regel für Österreicher; nur Land- und Forstgrund und ausländische Personen (`noe_bauland`).
* **Befund:** Ausländische Personen brauchen die Genehmigung nach § 17 auch für Bauland; bei Land- und Forstgrund zusätzlich die nach § 4.

## Nicht modelliert

* Ob die Genehmigung erteilt wird (§§ 6, 19), die Kundmachung und das Verfahren mit Interessenten (§§ 11 ff).
* Wann eine juristische Person ausländisch ist (§ 3 Z 6): die Seite nennt es, das Bild fragt nur nach Ausländern.
* Umgehungsgeschäfte (§ 4 Abs 2, § 17 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Niederösterreich als Entscheidungsbaum | `noe_land_wie_modell`, `noe_ausl_wie_modell`, `noe_erben`, `noe_bauland`, `noe_frist`

set_option autoImplicit false

namespace AustrianLawLean.NoeGVG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | person
  | weiter
  | erben
  | mieteFrei
  | auslGenehmigung
  | lfFrei
  | lfGenehmigung
  | wohnrecht
  | ohne
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Genehmigung (`AustrianLawLean.NoeGVG.Genehmigung ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Auslaender (`AustrianLawLean.NoeGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Verfahren (`AustrianLawLean.NoeGVG.Verfahren ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) ausländisch und nicht gleich-\ngestellt? (EU, EWR, Staatsvertrag)" Lage.ausl "LNO40012347" (la `genehmigungNoetig)
    (frageAusnahme "agem" "Kaufen Sie gemeinsam mit Ehegatten oder\neingetragenem Partner, der Österreicher\noder gleichgestellt ist?" Lage.gemeinsam "LNO40041042" (lv `genehmigungsfrei18)
      (.blatt .weiter)
      (frageAusnahme "afam" "Von Ehegatten oder eingetr. Partner nach\n10 Jahren, oder in gerader Linie oder von\nGeschwistern (Adoption seit über 10\nJahren)?" Lage.nahe "LNO40041042" (lv `genehmigungsfrei18)
        (.blatt .weiter)
        (frageAusnahme "asch" "Binnen 2 Jahren nach Scheidung, zwischen\nden früheren Partnern, zur Aufteilung?" Lage.trennung "LNO40041042" (lv `genehmigungsfrei18)
          (.blatt .weiter)
          (frageAusnahme "atrenn" "Geringwertiges Trennstück nach dem\nLiegenschaftsteilungsgesetz?" Lage.sonst "LNO40041042" (lv `genehmigungsfrei18)
            (.blatt .weiter) (.blatt .auslGenehmigung)))))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LNO40041028" (lg `Art) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Pachten Sie mehr als 2 ha Land- oder\nForstfläche, oder bekommen Sie als aus-\nländische Person eine Stellung wie ein\nEigentümer?" Lage.miete "LNO40041029" (lg `ausnahmeFestgestellt)
      (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Als Grünland Land- und Forstwirtschaft,\nHofstelle oder Freihaltefläche gewidmet\nund genutzt oder Teil eines Betriebs?" Lage.lf "LNO40041028" (lg `genehmigungspflichtFestgestellt)
    (frageAusnahme "lffam" "Zwischen Ehegatten, eingetr. Partnern, in\ngerader Linie (auch Schwiegerkinder),\nGeschwistern, Onkel oder Tante und Neffe\noder Nichte (auch deren Partner)?" Lage.lfFam "LNO40041029" (lg `ausnahmeFestgestellt)
      (.blatt .lfFrei)
      (frageAusnahme "lfmit" "Wird Miteigentum aufgehoben oder ändern\nsich Anteile, ohne neue Miteigentümer?" Lage.lfAnteil "LNO40041029" (lg `ausnahmeFestgestellt)
        (.blatt .lfFrei)
        (frageAusnahme "lfsch" "Binnen 2 Jahren nach Scheidung, zwischen\nden früheren Partnern, zur Aufteilung?" Lage.trennung "LNO40041029" (lg `ausnahmeFestgestellt)
          (.blatt .lfFrei)
          (frageAusnahme "lfklein" "Nur Eigentum: alle aneinandergrenzenden\nFeld- und Waldgründe zusammen höchstens\n3000 m² (Weinbauflur 1000 m²)?" Lage.lfKlein "LNO40041029" (lg `ausnahmeFestgestellt)
            (.blatt .lfFrei)
            (frageAusnahme "lfpacht" "Nur Nutzung (z. B. Pacht), höchstens\n2 ha Land- und Forstfläche?" Lage.lfPacht "LNO40041029" (lg `ausnahmeFestgestellt)
              (.blatt .lfFrei)
              (frageAusnahme "lfsonst" "Nur Weg- oder Leitungsrechte, Trennstück,\nAgrarbehörde, oder öffentlicher Zweck mit\nBestätigung?" Lage.lfSonst "LNO40041029" (lg `ausnahmeFestgestellt)
                (.blatt .lfFrei)
                (frageAusnahme "nurwohnen" "Bekommen Sie nur ein Wohn- oder\nGebrauchsrecht (ohne Fruchtgenuss und\nohne Eigentum)?" Lage.beruf "LNO40041028" (lg `Art)
                  (.blatt .wohnrecht) (.blatt .lfGenehmigung))))))))
    (.blatt .ohne) (.blatt .offen)

/-- Das Bild zum Grund. -/
def grund (l : Lage) : Blatt := auswerten l lfBaum

/-- Alle Bilder hintereinander. -/
def gesamt (l : Lage) : Blatt :=
  match auswerten l wasBaum with
  | .person =>
    match auswerten l auslFrage with
    | .weiter => grund l
    | b => b
  | b => b

def Blatt.folge : Blatt → Folge
  | .person => .offen
  | .weiter => .offen
  | .erben | .mieteFrei | .lfFrei | .ohne => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .wohnrecht | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nIst es Land- oder Forstgrund?", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Geschäfte unter\nLebenden.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LNO40041029", lg `ausnahmeFestgestellt⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen 3\nMonaten ab Vertrag bei der Landes-\nregierung. Bei Land- und Forstgrund\nbraucht es zusätzlich die Grundver-\nkehrsbehörde (zweites Bild).", .ende, "LNO40012347", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung nach § 4.\nFürs Grundbuch die Ausnahme\nnachweisen, etwa durch Urkunde.", .ende, "LNO40041029", lg `ausnahmeFestgestellt⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde. Vorher darf\nnicht durchgeführt werden.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .wohnrecht => ⟨"wohnrecht", "Offen: Ob das eine Überlassung zur\nNutzung nach § 4 ist, sagt das Gesetz\nnicht. Fragen Sie die Behörde oder\nsuchen Sie binnen 3 Monaten an.", .ende, "LNO40041028", lg `Art⟩
  | .ohne => ⟨"ohne", "Kein Land- und Forstgrund: keine\nGenehmigung nach dem Teil für Feld und\nWald.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .offen => ⟨"offen", "Offen: Antrag binnen 3 Monaten ab\nVertrag, für Feld bei der Grundverkehrs-\nbehörde, als Ausländer bei der Landes-\nregierung. Frist vorbei? Sofort nachholen.", .ende, "LNO40088270", lv `antragRechtzeitig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Land- und Forstgrund\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 3 Monaten ab Vertrag." Blatt.kasten lfBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Rechtsgeschaeft)

/-- Die Antworten als Geschäft: Familie in `angehoerige`, die übrigen Ausnahmen gesammelt in `agrarbehoerde` (eines von mehreren gleich wirkenden Feldern). -/
def geschaeft (art : Art) (lf fam anteil sch klein pacht sonst : Bool) : Rechtsgeschaeft :=
  ⟨art, lf, anteil, sonst, fam, sch, if klein then 3000 else 100000, false, if pacht then 20000 else 100000, false⟩

/-- **Satz:** Die Land- und Forst-Ausnahmefragen folgen `genehmigungspflichtFestgestellt`, beim Eigentum ohne die Frage nach der Pacht,
    bei der Nutzung ohne die Flächenfrage fürs Eigentum. -/
theorem noe_land_wie_modell (lf fam anteil sch klein sonst : Bool) :
    (grund { leer with lf := .ofBool lf, lfFam := .ofBool fam, lfAnteil := .ofBool anteil, trennung := .ofBool sch, lfKlein := .ofBool klein, lfSonst := .ofBool sonst } = .lfGenehmigung ↔
      Genehmigung.genehmigungspflichtFestgestellt (geschaeft .eigentum lf fam anteil sch klein false sonst) = true) ∧
    (grund { leer with lf := .ofBool lf, lfFam := .ofBool fam, lfAnteil := .ofBool anteil, trennung := .ofBool sch, lfPacht := .ofBool klein, lfSonst := .ofBool sonst } = .lfGenehmigung ↔
      Genehmigung.genehmigungspflichtFestgestellt (geschaeft .nutzung lf fam anteil sch false klein sonst) = true) := by
  cases lf <;> cases fam <;> cases anteil <;> cases sch <;> cases klein <;> cases sonst <;> decide

theorem noe_grenzen :
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 3000, false, 0, false⟩ = false ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 3001, false, 0, false⟩ = true ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 1001, true, 0, false⟩ = true ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.nutzung, true, false, false, false, false, 0, false, 20000, false⟩ = false ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.nutzung, true, false, false, false, false, 0, false, 20001, false⟩ = true := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig` (Eigentum, keine Gleichstellung). -/
theorem noe_ausl_wie_modell (gem nahe sch trenn : Bool) :
    let l : Lage := { leer with ausl := .ja, gemeinsam := .ofBool gem, nahe := .ofBool nahe, trennung := .ofBool sch, sonst := .ofBool trenn }
    (gesamt l = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ (.mensch false) ⟨.nein, .nein, false, false⟩ .eigentum .nein
        ⟨gem, none, nahe, none, ⟨2026, 12, 30⟩, sch, sch, trenn⟩ = some .ja) := by
  cases gem <;> cases nahe <;> cases sch <;> cases trenn <;> decide +kernel

theorem noe_erben (l : Lage) (h : l.was = .erben) : gesamt l = .erben ∧ (gesamt l).folge = .keine := by
  have e : auswerten l wasBaum = .erben := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erben := by unfold gesamt; rw [e]
  exact ⟨g, by rw [g]; rfl⟩

/-- **Satz:** Österreicher mit anderem als Land- und Forstgrund brauchen nichts. -/
theorem noe_bauland : gesamt leer = .ohne ∧ gesamt { leer with bau := .ja } = .ohne ∧ (gesamt { leer with bau := .ja }).folge = .keine := by
  decide +kernel

/-- **Satz:** Die Frist: drei Monate ab Vertrag. -/
theorem noe_frist :
    Verfahren.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    Verfahren.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem noe_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, { leer with ausl := .ja }, { leer with lf := .ja, lfFam := .ja }, { leer with lf := .ja }, { leer with lf := .ja, beruf := .ja }, leer, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .wohnrecht, .ohne, .offen] := by
  decide +kernel

theorem noe_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm) = true ∧
    [wasDiagramm, personDiagramm, lfDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["lf"]] := by
  decide +kernel

end AustrianLawLean.NoeGVG.DiagrammKauf
