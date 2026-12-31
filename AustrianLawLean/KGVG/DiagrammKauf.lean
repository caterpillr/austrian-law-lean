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
  | wohnrecht
  | ohne
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Genehmigung (`AustrianLawLean.KGVG.Genehmigung ++ n)
def ln (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Ausnahmen (`AustrianLawLean.KGVG.Ausnahmen ++ n)
def la (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Auslaender (`AustrianLawLean.KGVG.Auslaender ++ n)
def lv (n : Lean.Name) : String := docs `AustrianLawLean.KGVG.Verfahren (`AustrianLawLean.KGVG.Verfahren ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) ausländisch und nicht\ngleichgestellt? (Gleichgestellt: EU,\nEWR, Staatsvertrag)" Lage.ausl "LKT40004066" (la `gleichgestellt)
    (frageAusnahme "auslfam" "Von Ehegatten, eingetr. Partner, gerader\nLinie, Geschwistern oder Wahlkind (auch\ngemeinsam mit deren Partner)?" Lage.nahe "LKT40007467" (la `ausnahme)
      (.blatt .weiter)
      (frageAusnahme "auslmiteig" "Unter Miteigentümern: Gemeinschaft\naufheben oder Anteile verändern?" Lage.miteigentum "LKT40007467" (la `ausnahme)
        (.blatt .weiter)
        (frageAusnahme "auslarr" "Ihr eigenes Grundstück vergrößern, nur für\nArrondierung, Zufahrt oder Parkplatz, in\n10 Jahren höchstens 500 m²?" Lage.bauKlein "LKT40007467" (la `arrondierung)
          (.blatt .weiter)
          (frageAusnahme "auslsonst" "Agrarverfahren, Liegenschaftsteilung\n(§§ 13, 15), oder bei Feld und Wald nur\nWege- und Leitungsrechte?" Lage.bauSonst "LKT40007467" (la `agrarausnahme)
            (.blatt .weiter)
            (frageAusnahme "gemeinsam" "Ehe- oder eingetr. Paar kauft gemeinsam,\neiner ist Österreicher oder gleichgestellt\nund erwirbt mindestens die Hälfte?" Lage.gemeinsam "LKT40007467" (la `ausnahme)
              (.blatt .weiter) (.blatt .auslGenehmigung))))))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LKT40015102" (lg `Art) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Pacht von Feld oder Wald: insgesamt über\n2 ha oder mit Hofgebäude? Oder mieten\noder pachten Sie als Ausländer über\n3 Jahre (Verträge zusammengerechnet)\noder wie ein Eigentümer?" Lage.miete "LKT40007467" (la `artPflichtig) (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erben) (.blatt .offen)

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Ist der Grund land- oder\nforstwirtschaftlich und kein Bauland?\n(Hofgebäude zählen, auch im Dorfgebiet)" Lage.lf "LKT40015102" (lg `genehmigungspflichtFestgestellt)
    (frageAusnahme "lfpaar" "Zwischen Ehegatten oder eingetr. Partnern:\nMiteigentum oder Gütergemeinschaft, oder\nganzer Betrieb (Übergabe, Pacht,\nFruchtgenuss)?" Lage.lfFam "LKT40015102" (ln `familienAusnahme)
      (.blatt .lfFrei)
      (frageAusnahme "lffam" "Kind, Eltern, Enkel, Wahlkind, Geschwister,\nNichte, Neffe: Übergabe oder Pacht des\nganzen Betriebs?" Lage.lfPacht "LKT40015102" (ln `familienAusnahme)
        (.blatt .lfFrei)
        (frageAusnahme "lfklein" "Nur Fruchtgenuss, Pacht oder Nutzung,\nohne Hofgebäude, insgesamt bis 2 ha?" Lage.lfKlein "LKT40015102" (lg `ausnahmeFestgestellt)
          (.blatt .lfFrei)
          (frageAusnahme "lfarr" "Eigenes Grundstück vergrößern, nur für\nArrondierung, Zufahrt oder Parkplatz, in\n10 Jahren höchstens 500 m²?" Lage.bauKlein "LKT40015102" (lg `ausnahmeFestgestellt)
            (.blatt .lfFrei)
            (frageAusnahme "lfmiteig" "Unter Miteigentümern: Gemeinschaft\naufheben oder Anteile verändern?" Lage.miteigentum "LKT40015102" (ln `sachAusnahme)
              (.blatt .lfFrei)
              (frageAusnahme "lfsonst" "Agrarverfahren, Teilung (§§ 13, 15), öffent-\nlicher Zweck, Enteignung, Ausgedinge\n(nur Nutzung), oder nur Wege-, Leitungs-\nund Weiderechte?" Lage.lfSonst "LKT40015102" (lg `ausnahmeFestgestellt)
                (.blatt .lfFrei)
                (frageAusnahme "nurwohnen" "Bekommen Sie nur ein Wohn- oder\nGebrauchsrecht (ohne Fruchtgenuss und\nohne Eigentum)?" Lage.lfAnteil "LKT40015102" (lg `Art)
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
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .weiter => ⟨"weiter", "Weiter im zweiten Bild:\nIst es Land- oder Forstgrund?", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .erben => ⟨"erben", "Keine Genehmigung nach diesem\nGesetz: Es regelt Geschäfte unter\nLebenden.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Genehmigung nach diesem\nGesetz für diese Miete oder Pacht.", .ende, "LKT40007467", la `artPflichtig⟩
  | .auslGenehmigung => ⟨"ausl-gen", "Genehmigung nötig (Bezirksverwaltungs-\nbehörde). Antrag binnen 4 Wochen ab\nVertrag. Bei Land- und Forstgrund\nzusätzlich das zweite Bild.", .ende, "LKT40007467", la `genehmigungNoetig⟩
  | .lfFrei => ⟨"lf-frei", "Keine Genehmigung. Auf Antrag bestätigt\ndas die Bezirksverwaltungsbehörde\n(Negativbestätigung).", .ende, "LKT40015102", ln `genehmigungsfrei⟩
  | .lfGenehmigung => ⟨"lf-gen", "Genehmigung nötig (Grundverkehrs-\nkommission). Antrag binnen 4 Wochen ab\nVertrag bei der Bezirksverwaltungs-\nbehörde. Vorher nicht durchführen.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .wohnrecht => ⟨"wohnrecht", "Offen: Dieses Recht nennt § 8 nicht.\nFragen Sie die Behörde oder stellen Sie\nden Antrag binnen 4 Wochen ab Vertrag.", .ende, "LKT40015102", lg `Art⟩
  | .ohne => ⟨"ohne", "Kein Land- und Forstgrund: keine\nweitere Genehmigung nach diesem\nGesetz.", .ende, "LKT40015102", lg `genehmigungspflichtFestgestellt⟩
  | .offen => ⟨"offen", "Offen: Antrag binnen 4 Wochen ab Vertrag\nbei der Bezirksverwaltungsbehörde.\nFrist vorbei? Sofort nachholen: Strafe\nmöglich, nach 2 Jahren unwirksam.", .ende, "LKT40016620", lv `antragRechtzeitig⟩

def wasDiagramm : Diagramm :=
  zeichnen "Kärnten: Was bekommen Sie?\nUnsicher? Antrag binnen 4 Wochen." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Kärnten: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 4 Wochen." Blatt.kasten auslFrage

def lfDiagramm : Diagramm :=
  zeichnen "Kärnten: Land- und Forstgrund\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag binnen 4 Wochen ab Vertrag." Blatt.kasten lfBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Rechtsgeschaeft)

/-- Die Antworten als Geschäft. -/
def geschaeft (art : Art) (lf sonst klein arr : Bool) : Rechtsgeschaeft :=
  ⟨art, lf, sonst, false, false, klein, if klein then 20000 else 100000, arr, if arr then 500 else 100000⟩

/-- **Satz:** Ohne Familienausnahme, Miteigentum und Wohnrecht sagt das Bild ‚Genehmigung‘ genau dann, wenn das Modell die Pflicht feststellt. -/
theorem ktn_land_wie_modell (lf sonst klein arr : Bool) :
    (let l : Lage := { leer with lf := .ofBool lf, lfSonst := .ofBool sonst, bauKlein := .ofBool arr }
     grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .eigentum lf sonst false arr) = true) ∧
    (let l : Lage := { leer with lf := .ofBool lf, lfSonst := .ofBool sonst, lfKlein := .ofBool klein }
     grund l = .lfGenehmigung ↔ Genehmigung.genehmigungspflichtFestgestellt (geschaeft .fruchtgenuss lf sonst klein false) = true) := by
  cases lf <;> cases sonst <;> cases klein <;> cases arr <;> decide

/-- **Befund:** Für ein Kind ist die Ausnahme des § 8 Abs 2 lit f nur beim ganzen Betrieb gegeben, nicht beim einzelnen Feld. -/
theorem ktn_familie_nur_betrieb :
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .betriebGanz, .niemand, .ja, false, .keines, false, false⟩ = .ja ∧
    Ausnahmen.familienAusnahme .eigentum ⟨false, .geradeLinie, .einzelnes, .niemand, .ja, false, .keines, false, false⟩ = .nein := by
  decide

/-- **Satz:** Die Ausländer-Weichen folgen `genehmigungNoetig` (Eigentum, ohne Gleichstellung, ohne Agrarverfahren). -/
theorem ktn_ausl_wie_modell (nahe miteig arr gem : Bool) :
    let l : Lage := { leer with ausl := .ja, nahe := .ofBool nahe, miteigentum := .ofBool miteig, bauKlein := .ofBool arr, gemeinsam := .ofBool gem }
    (gesamt l = .auslGenehmigung ↔
      Auslaender.genehmigungNoetig ⟨2026, 12, 30⟩ (.mensch false) ⟨false, none, false, .nein⟩ .eigentum
        { Auslaender.musterAusnahmen with angehoerige := nahe, miteigentuemer := miteig, arrondierungM2 := if arr then some 500 else none, gemeinsamMitInlaenderAnteil := if gem then some 5000 else none } = some .ja) := by
  cases nahe <;> cases miteig <;> cases arr <;> cases gem <;> decide +kernel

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
    [({ leer with was := .erben } : Lage), { leer with was := .miete }, { leer with ausl := .ja }, { leer with lf := .ja, lfFam := .ja }, { leer with lf := .ja }, { leer with lf := .ja, lfAnteil := .ja }, leer, { leer with was := .unklar }].map gesamt =
    [.erben, .mieteFrei, .auslGenehmigung, .lfFrei, .lfGenehmigung, .wohnrecht, .ohne, .offen] := by
  decide +kernel

theorem ktn_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt lfDiagramm) = true ∧
    [wasDiagramm, personDiagramm, lfDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["lf"]] := by
  decide +kernel

end AustrianLawLean.KGVG.DiagrammKauf
