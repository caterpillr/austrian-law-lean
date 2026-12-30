import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.KGVG.Genehmigung
import AustrianLawLean.KGVG.Ausnahmen
import AustrianLawLean.KGVG.Auslaender
import AustrianLawLean.KGVG.Verfahren

/-!
# Entscheidungsbaum ‚Grundstück in Kärnten: Brauche ich eine Genehmigung?‘

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002, Gesetzesnummer `20000167`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 2, § 8 (`LKT40015102`), § 9 (`LKT40016620`), § 13 (`LKT40007467`), § 14, § 19, § 34, § 7 (`LKT40004066`).
Der Text ist am 1. Jänner 2027 derselbe.

Zwei Bilder: (1) Was erwerben Sie und wer sind Sie? (2) Land- und Forstgrund.
Die Weichen kommen aus `KGVG.Genehmigung`, `KGVG.Ausnahmen`, `KGVG.Auslaender` und `KGVG.Verfahren`.

## Befunde

* **Befund:** Die Ausnahme für Angehörige ist beim Land- und Forstgrund eng: Bei Kindern, Eltern, Geschwistern, Nichten und Neffen nur, wenn der ganze Betrieb übergeben oder verpachtet wird (§ 8 Abs 2 lit f, `ktn_familie_nur_betrieb`). Ein einzelnes Feld vom Vater an das Kind braucht die Genehmigung.
* **Befund:** Für Ausländer reicht dagegen jedes Recht am Grundstück innerhalb der Familie (§ 13 Abs 2 lit c).
* **Befund:** Für Österreicher gibt es außerhalb der Land- und Forstwirtschaft keine Regel.

## Nicht modelliert

* Ob die Genehmigung erteilt wird (§§ 10, 15), die Kundmachung und Interessenten.
* Pfandrechte und Beteiligungen (§ 13 Abs 1 lit f) und Zugangsrechte (lit g): nur auf der Seite.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Kärnten als Entscheidungsbaum | `ktn_land_wie_modell`, `ktn_familie_nur_betrieb`, `ktn_ausl_wie_modell`, `ktn_erben`, `ktn_frist`

set_option autoImplicit false

namespace AustrianLawLean.KGVG.DiagrammKauf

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
  | ohne
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Genehmigung (`AustrianLawLean.KGVG.Genehmigung ++ n)
def ln (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Ausnahmen (`AustrianLawLean.KGVG.Ausnahmen ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Auslaender (`AustrianLawLean.KGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Verfahren (`AustrianLawLean.KGVG.Verfahren ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt? (Gleichgestellt: EU,\nEWR, Staatsvertrag)" Lage.ausl "LKT40004066" (la `gleichgestellt) .offen
    (.fragen2 "auslausn" "Ausnahme? Von Ehegatten, Partner, gerader\nLinie, Geschwistern oder Wahlkind;\nMiteigentum; eigenen Grund bis 500 m²\nvergrößern; Agrar- oder Teilungsverfahren?" Lage.nahe "LKT40007467" (la `ausnahme) .offen (.blatt .weiter)
      (.fragen2 "gemeinsam" "Gemeinsam mit Ehegatten oder Partner,\nder Österreicher oder gleichgestellt ist\nund mindestens die Hälfte erwirbt?" Lage.gemeinsam "LKT40007467" (la `ausnahme) .offen
        (.blatt .weiter) (.blatt .auslGenehmigung)))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LKT40015102" (lg `Art) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Pachten Sie Land- oder Forstfläche über\n2 ha oder mit Hofgebäude? Oder mieten Sie\nals Ausländer länger als 3 Jahre oder\nfast wie ein Eigentümer?" Lage.miete "LKT40007467" (la `artPflichtig) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich (auch Hofgebäude)?" Lage.lf "LKT40015102" (lg `genehmigungspflichtFestgestellt) .offen
    (.fragen2 "familie" "Familienausnahme? Ehegatte oder Partner:\nMiteigentum, ganzer Hof, Fruchtgenuss.\n(Wahl-)Kind, Eltern, Geschwister, Nichte,\nNeffe: nur der ganze Hof (Übergabe, Pacht)." Lage.nahe "LKT40015102" (ln `familienAusnahme) .offen
      (.blatt .lfFrei)
      (.fragen2 "sonst" "Andere Ausnahme? Agrarverfahren, Wege-\nrechte, Liegenschaftsteilung, Pacht bis\n2 ha ohne Gebäude, Miteigentum, Ausge-\ndinge, Enteignung, öffentlicher Zweck,\nbis 500 m² Vergrößerung" Lage.sonst "LKT40015102" (lg `ausnahmeFestgestellt) .offen
        (.blatt .lfFrei) (.blatt .lfGenehmigung)))
    (.blatt .ohne)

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
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nIst es Land- oder Forstgrund?", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Geschäfte unter\nLebenden.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LKT40007467", la `artPflichtig⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig (Bezirksverwaltungs-\nbehörde). Antrag binnen 4 Wochen ab\nVertrag. Bei Land- und Forstgrund\nzusätzlich das zweite Bild.", .ende, "LKT40007467", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Auf Antrag stellt\ndie Grundverkehrskommission eine\nNegativbestätigung aus.", .ende, "LKT40015102", ln `genehmigungsfrei⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig (Grundverkehrs-\nkommission). Antrag binnen 4 Wochen ab\nVertrag bei der Bezirksverwaltungs-\nbehörde. Vorher nicht durchführen.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .ohne => ⟨"ohne", "Kein Land- und Forstgrund: keine\nweitere Genehmigung nach diesem\nGesetz.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .offen => ⟨"offen", "Offen: Stellen Sie den Antrag binnen\n4 Wochen ab Vertrag bei der Bezirks-\nverwaltungsbehörde.", .ende, "LKT40016620", lv `antragRechtzeitig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Kärnten: Was bekommen Sie?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Kärnten: Wer sind Sie?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Kärnten: Land- und Forstgrund\nUnsicher? Antrag binnen 4 Wochen ab Vertrag." Blatt.kasten lfBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Rechtsgeschaeft)

/-- Die Antworten als Geschäft: die übrigen Ausnahmen gesammelt im Feld `agrarverfahren` (eines von mehreren gleich wirkenden Feldern). -/
def geschaeft (art : Art) (lf sonst : Bool) : Rechtsgeschaeft :=
  ⟨art, lf, sonst, false, false, false, 100000, false, 100000⟩

/-- **Satz:** Ohne Familienausnahme sagt das zweite Bild ‚Genehmigung‘ genau dann, wenn das Modell die Pflicht feststellt. -/
theorem ktn_land_wie_modell (lf sonst : Bool) :
    let l : Lage := { leer with lf := .ofBool lf, sonst := .ofBool sonst }
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .eigentum lf sonst) = true) ∧
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .baurecht lf sonst) = true) := by
  cases lf <;> cases sonst <;> decide

/-- **Befund:** Für ein Kind ist die Ausnahme des § 8 Abs 2 lit f nur beim ganzen Betrieb gegeben, nicht beim einzelnen Feld. -/
theorem ktn_familie_nur_betrieb :
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .betriebGanz, .niemand, .ja, false, .keines, false, false⟩ = .ja ∧
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .einzelnes, .niemand, .ja, false, .keines, false, false⟩ = .nein := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig` (Eigentum, ohne Gleichstellung). -/
theorem ktn_ausl_wie_modell (nahe gem : Bool) :
    let l : Lage := { leer with ausl := .ja, nahe := .ofBool nahe, gemeinsam := .ofBool gem }
    (gesamt l = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ (.mensch false) ⟨false, none, false, .nein⟩ .eigentum
        { Auslaender.musterAusnahmen with angehoerige := nahe, gemeinsamMitInlaenderAnteil := if gem then some 5000 else none } = some .ja) := by
  cases nahe <;> cases gem <;> decide +kernel

theorem ktn_erben (l : Lage) (h : l.was = .erben) : gesamt l = .erben ∧ (gesamt l).folge = .keine := by
  have e : auswerten l wasBaum = .erben := by rw [wasBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erben := by unfold gesamt; rw [e]
  exact ⟨g, by rw [g]; rfl⟩

/-- **Satz:** Die Frist: vier Wochen. -/
theorem ktn_frist :
    Verfahren.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧
    Verfahren.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein := by
  decide +kernel

theorem ktn_jedes_blatt :
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, { leer with ausl := .ja }, { leer with lf := .ja, nahe := .ja }, { leer with lf := .ja }, leer, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .offen] := by
  decide +kernel

theorem ktn_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm) = true ∧
    [wasDiagramm, personDiagramm, lfDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["lf"]] := by
  decide +kernel

end AustrianLawLean.KGVG.DiagrammKauf
