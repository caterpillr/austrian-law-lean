import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.KGVG.Genehmigung
import AustrianLawLean.KGVG.Ausnahmen
import AustrianLawLean.KGVG.Auslaender
import AustrianLawLean.KGVG.Verfahren

/-!
# Entscheidungsbaum ‚Grundstück in Kärnten: Brauche ich eine Genehmigung?‘

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002, Gesetzesnummer `20000167`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 2, § 8 (`LKT40011866`), § 9, § 13, § 14, § 19, § 34.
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
  .fragen2 "ausl" "Sind Sie Ausländer und nicht\ngleichgestellt? (Gleichgestellt: EU,\nEWR, Staatsvertrag)" Lage.ausl "LKT40011866" (la `gleichgestellt) .offen
    (.fragen2 "auslausn" "Ausnahme? Von Ehegatten, Partner, gerader\nLinie, Geschwistern oder Wahlkind;\nMiteigentum; Vergrößerung bis 500 m²;\nAgrar- oder Teilungsverfahren?" Lage.nahe "LKT40011866" (la `ausnahme) .offen (.blatt .weiter)
      (.fragen2 "gemeinsam" "Gemeinsam mit Ehegatten oder Partner,\nder Österreicher oder gleichgestellt ist\nund mindestens die Hälfte erwirbt?" Lage.gemeinsam "LKT40011866" (la `ausnahme) .offen
        (.blatt .weiter) (.blatt .auslGenehmigung)))
    (.blatt .weiter)

def erstBaum : Baum Lage Blatt :=
  wasFrage "LKT40011866" (lg `Art) auslFrage auslFrage
    (.fragen2 "miete" "Pachten Sie Land- oder Forstfläche\nüber 2 ha oder mit Hofgebäude, oder\nmieten Sie als Ausländer länger\nals 3 Jahre?" Lage.miete "LKT40011866" (la `artPflichtig) .offen auslFrage (.blatt .mieteFrei))
    (.blatt .erben) (.blatt .offen)

def zweitBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich (auch Hofgebäude)?" Lage.lf "LKT40011866" (lg `genehmigungspflichtFestgestellt) .offen
    (.fragen2 "familie" "Familienausnahme? Ehegatte oder Partner:\nMiteigentum, ganzer Hof, Fruchtgenuss.\nKind, Eltern, Geschwister, Nichte, Neffe:\nnur der ganze Hof (Übergabe, Pacht)." Lage.nahe "LKT40011866" (ln `familienAusnahme) .offen
      (.blatt .lfFrei)
      (.fragen2 "sonst" "Andere Ausnahme? Agrarverfahren, Wege-\nrechte, Liegenschaftsteilung, Pacht bis\n2 ha ohne Gebäude, Miteigentum, Ausge-\ndinge, Enteignung, öffentlicher Zweck,\nbis 500 m² Vergrößerung" Lage.sonst "LKT40011866" (lg `ausnahmeFestgestellt) .offen
        (.blatt .lfFrei) (.blatt .lfGenehmigung)))
    (.blatt .ohne)

def gesamt (l : Lage) : Blatt :=
  match auswerten l erstBaum with
  | .weiter => auswerten l zweitBaum
  | b => b

def Blatt.folge : Blatt → Folge
  | .weiter => .offen
  | .erben | .mieteFrei | .lfFrei | .ohne => .keine
  | .auslGenehmigung | .lfGenehmigung => .genehmigung
  | .offen => .offen

def Blatt.kasten : Blatt → Kasten
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nIst es Land- oder Forstgrund?", .ende, "LKT40011866", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Geschäfte unter\nLebenden.", .ende, "LKT40011866", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LKT40011866", la `artPflichtig⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig (Bezirksverwaltungs-\nbehörde). Antrag binnen 4 Wochen ab\nVertrag. Bei Land- und Forstgrund\nzusätzlich das zweite Bild.", .ende, "LKT40011866", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Auf Antrag stellt\ndie Grundverkehrskommission eine\nNegativbestätigung aus.", .ende, "LKT40011866", ln `genehmigungsfrei⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig (Grundverkehrs-\nkommission). Antrag binnen 4 Wochen ab\nVertrag bei der Bezirksverwaltungs-\nbehörde. Vorher nicht durchführen.", .ende, "LKT40011866", lg `genehmigungspflichtFestgestellt⟩
  | .ohne => ⟨"ohne", "Kein Land- und Forstgrund: keine\nweitere Genehmigung nach diesem\nGesetz.", .ende, "LKT40011866", lg `genehmigungspflichtFestgestellt⟩
  | .offen => ⟨"offen", "Offen: Stellen Sie den Antrag binnen\n4 Wochen ab Vertrag bei der Bezirks-\nverwaltungsbehörde.", .ende, "LKT40011866", lv `antragRechtzeitig⟩

def erstDiagramm : Diagramm :=
  zeichnen "Kärnten: Was erwerben Sie, und wer sind Sie?\nUnsicher? Antrag binnen 4 Wochen bei der Bezirksverwaltungsbehörde." Blatt.kasten erstBaum

def zweitDiagramm : Diagramm :=
  zeichnen "Kärnten: Land- und Forstgrund\nUnsicher? Antrag binnen 4 Wochen ab Vertrag." Blatt.kasten zweitBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Rechtsgeschaeft)

/-- Die Antworten als Geschäft: die übrigen Ausnahmen gesammelt im Feld `agrarverfahren` (eines von mehreren gleich wirkenden Feldern). -/
def geschaeft (art : Art) (lf sonst : Bool) : Rechtsgeschaeft :=
  ⟨art, lf, sonst, false, false, false, 100000, false, 100000⟩

/-- **Satz:** Ohne Familienausnahme sagt das zweite Bild ‚Genehmigung‘ genau dann, wenn das Modell die Pflicht feststellt. -/
theorem ktn_land_wie_modell (lf sonst : Bool) :
    let l : Lage := { lf := .ofBool lf, sonst := .ofBool sonst }
    (auswerten l zweitBaum = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .eigentum lf sonst) = true) ∧
    (auswerten l zweitBaum = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .baurecht lf sonst) = true) := by
  cases lf <;> cases sonst <;> decide

/-- **Befund:** Für ein Kind ist die Ausnahme des § 8 Abs 2 lit f nur beim ganzen Betrieb gegeben, nicht beim einzelnen Feld. -/
theorem ktn_familie_nur_betrieb :
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .betriebGanz, .niemand, .ja, false, .keines, false, false⟩ = .ja ∧
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .einzelnes, .niemand, .ja, false, .keines, false, false⟩ = .nein := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig` (Eigentum, ohne Gleichstellung). -/
theorem ktn_ausl_wie_modell (nahe gem : Bool) :
    let l : Lage := { ausl := .ja, nahe := .ofBool nahe, gemeinsam := .ofBool gem }
    (auswerten l erstBaum = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ (.mensch false) ⟨false, none, false, .nein⟩ .eigentum
        { Auslaender.musterAusnahmen with angehoerige := nahe, gemeinsamMitInlaenderAnteil := if gem then some 5000 else none } = some .ja) := by
  cases nahe <;> cases gem <;> decide +kernel

theorem ktn_erben (l : Lage) (h : l.was = .erben) : gesamt l = .erben ∧ (gesamt l).folge = .keine := by
  have e : auswerten l erstBaum = .erben := by rw [erstBaum, wasFrage_wert, h]; rfl
  have g : gesamt l = .erben := by unfold gesamt; rw [e]
  exact ⟨g, by rw [g]; rfl⟩

/-- **Satz:** Die Frist: vier Wochen. -/
theorem ktn_frist :
    Verfahren.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧
    Verfahren.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein := by
  decide +kernel

theorem ktn_jedes_blatt :
    [({ was := .erben } : Lage), { was := .miete }, { ausl := .ja }, { lf := .ja, nahe := .ja }, { lf := .ja }, {}, { was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .offen] := by
  decide +kernel

theorem ktn_bilder :
    (erstDiagramm.Wohlgeformt ∧ zweitDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt erstDiagramm && alleKnotenVerlinkt zweitDiagramm) = true ∧
    ((erstDiagramm.knoten.filter fun k => decide (k.art = .anfang)).map (·.id), (zweitDiagramm.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = (["was"], ["lf"]) := by
  decide +kernel

end AustrianLawLean.KGVG.DiagrammKauf
