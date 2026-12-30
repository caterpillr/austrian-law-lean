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
  | ohne
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Genehmigung (`AustrianLawLean.NoeGVG.Genehmigung ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Auslaender (`AustrianLawLean.NoeGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.NoeGVG.Verfahren (`AustrianLawLean.NoeGVG.Verfahren ++ n)

def auslFrage : Baum Lage Blatt :=
  .fragen2 "ausl" "Sind Sie ausländisch und nicht\ngleichgestellt? (Gleichgestellt: EU, EWR\nund Staatsvertrag)" Lage.ausl "LNO40012347" (la `genehmigungNoetig) .offen
    (.fragen2 "ausl18" "Erwerben Sie von Ehegatten oder\neingetragenem Partner (mindestens\n10 Jahre), Verwandten in gerader Linie,\nGeschwistern oder binnen 2 Jahren nach\nScheidung? (Adoption über 10 Jahre)" Lage.nahe "LNO40041042" (lv `genehmigungsfrei18) .offen (.blatt .weiter)
      (.fragen2 "gemeinsam" "Kaufen Sie gemeinsam mit Ehegatten\noder Partner, der Österreicher oder\ngleichgestellt ist?" Lage.gemeinsam "LNO40041042" (lv `genehmigungsfrei18) .offen
        (.blatt .weiter) (.blatt .auslGenehmigung)))
    (.blatt .weiter)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LNO40041028" (lg `Art) (.blatt .person) (.blatt .person)
    (.fragen2 "miete" "Pachten Sie mehr als 2 ha Land- oder\nForstfläche, oder bekommen Sie (als\nausländische Person) eine Stellung wie\nein Eigentümer?" Lage.miete "LNO40041029" (lg `ausnahmeFestgestellt) .offen (.blatt .person) (.blatt .mieteFrei))
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  .fragen2 "lf" "Ist der Grund land- oder\nforstwirtschaftlich (auch Hofgebäude)?" Lage.lf "LNO40041028" (lg `genehmigungspflichtFestgestellt) .offen
    (.fragen2 "familie" "Von Ehegatten, Partner, gerader Linie,\nGeschwistern (auch deren Partner),\nOnkel oder Tante und Neffe oder Nichte,\noder binnen 2 Jahren nach Scheidung?" Lage.nahe "LNO40041029" (lg `ausnahmeFestgestellt) .offen
      (.blatt .lfFrei)
      (.fragen2 "sonst" "Andere Ausnahme? Miteigentum aufheben,\nbestätigter öffentlicher Zweck, Agrar-\nbehörde, Liegenschaftsteilung, nur Weg-\nund Leitungsrechte, Eigentum bis\n3000 m² (Weinbau 1000 m²), Pacht bis 2 ha" Lage.sonst "LNO40041029" (lg `ausnahmeFestgestellt) .offen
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
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nIst es Land- oder Forstgrund?", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Geschäfte unter\nLebenden.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LNO40041029", lg `ausnahmeFestgestellt⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde. Bei Land- und\nForstgrund zusätzlich zweites Bild.", .ende, "LNO40012347", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung nach § 4.\nFürs Grundbuch die Ausnahme\nnachweisen, etwa durch Urkunde.", .ende, "LNO40041029", lg `ausnahmeFestgestellt⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig. Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde. Vorher darf\nnicht durchgeführt werden.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .ohne => ⟨"ohne", "Kein Land- und Forstgrund: keine\nweitere Genehmigung nach diesem\nGesetz.", .ende, "LNO40041028", lg `genehmigungspflichtFestgestellt⟩
  | .offen => ⟨"offen", "Offen: Bringen Sie den Antrag binnen\n3 Monaten ab Vertrag bei der\nGrundverkehrsbehörde ein.", .ende, "LNO40088270", lv `antragRechtzeitig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Wer sind Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Niederösterreich: Land- und Forstgrund\nUnsicher? Antrag binnen 3 Monaten ab Vertrag." Blatt.kasten lfBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Rechtsgeschaeft)

/-- Die Antworten als Geschäft: Familie in `angehoerige`, die übrigen Ausnahmen gesammelt in `agrarbehoerde` (eines von mehreren gleich wirkenden Feldern). -/
def geschaeft (art : Art) (lf familie sonst : Bool) : Rechtsgeschaeft :=
  ⟨art, lf, false, false, familie, false, 100000, false, 100000, sonst⟩

/-- **Satz:** Das zweite Bild sagt ‚Genehmigung‘ genau dann, wenn das Modell die Genehmigungspflicht feststellt. -/
theorem noe_land_wie_modell (lf familie sonst : Bool) :
    let l : Lage := { leer with lf := .ofBool lf, nahe := .ofBool familie, sonst := .ofBool sonst }
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .eigentum lf familie sonst) = true) ∧
    (grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .nutzung lf familie sonst) = true) := by
  cases lf <;> cases familie <;> cases sonst <;> decide

/-- **Satz:** Die Flächengrenzen: Eigentum ab 3001 m², Pacht ab über 2 ha. -/
theorem noe_grenzen :
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 3000, false, 0, false⟩ = false ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 3001, false, 0, false⟩ = true ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.eigentum, true, false, false, false, false, 1001, true, 0, false⟩ = true ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.nutzung, true, false, false, false, false, 0, false, 20000, false⟩ = false ∧
    Genehmigung.genehmigungspflichtFestgestellt ⟨.nutzung, true, false, false, false, false, 0, false, 20001, false⟩ = true := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig` (Eigentum, keine Gleichstellung). -/
theorem noe_ausl_wie_modell (nahe gem : Bool) :
    let l : Lage := { leer with ausl := .ja, nahe := .ofBool nahe, gemeinsam := .ofBool gem }
    (gesamt l = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ (.mensch false) ⟨.nein, .nein, false, false⟩ .eigentum .nein
        ⟨gem, none, nahe, none, ⟨2026, 12, 30⟩, false, false, false⟩ = some .ja) := by
  cases nahe <;> cases gem <;> decide +kernel

/-- **Satz:** Bei Erbschaft und Vermächtnis endet das erste Bild ohne Pflicht. -/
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
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, { leer with ausl := .ja }, { leer with lf := .ja, nahe := .ja }, { leer with lf := .ja }, leer, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .ohne, .offen] := by
  decide +kernel

theorem noe_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm) = true ∧
    [wasDiagramm, personDiagramm, lfDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["lf"]] := by
  decide +kernel

end AustrianLawLean.NoeGVG.DiagrammKauf
