import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Formvorschriften.Uebersicht

/-!
# Entscheidungsbaum ‚Hat mein Testament die nötige Form?‘

Der Baum auf der Seite ‚Formvorschriften‘ ist ein Wert: Fragen mit ‚ja‘ und ‚nein‘ und Blätter mit einem Ergebnis. Aus dem Wert
entstehen die Auswertung (`auswerten`) und die Zeichnung (`diagramm`). Die beiden Formen ohne Notar stammen aus
`ABGB.TestamentForm` (`eigenhaendig_wie_gesetz`, `drei_zeugen_wie_gesetz`). Der Baum prüft nur die Form: ob die Person testierfähig
ist und der Inhalt zulässig, ist nicht geprüft.

## Befunde

* **Befund:** Ist eine Antwort unbekannt, heißt das Ergebnis ‚fachlich prüfen lassen‘ (`unbekannt_pruefen`).

## Nicht modelliert

* Nottestament (§ 584 ABGB), notarielles und gerichtliches Testament im Einzelnen, Zeugenfähigkeit (§ 587 ff. ABGB), die
  Testierfähigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Hat mein Testament die nötige Form?‘ | `eigenhaendig_wie_gesetz`, `testament_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.Formvorschriften.DiagrammTestament

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.TestamentForm

/-- Die Ergebnisse der Blätter. -/
inductive Blatt
  | eigenErfuellt
  | eigenFehlt
  | notarGericht
  | zeugenErfuellt
  | zeugenFehlt
  | pruefen
  deriving DecidableEq, Repr

/-- Die Angaben zum Testament. -/
structure Lage where
  allesSelbstGeschrieben : Wertung
  unterschriftAmEnde : Wertung
  vorNotarOderGericht : Wertung
  /-- Drei Zeugen gleichzeitig, eigene Unterschrift mit eigenhändigem Zusatz, Zeugen unterschreiben richtig. -/
  dreiZeugenKomplett : Wertung

/-- Eine Frage des Baums. -/
structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

/-- Ein Ergebnis oder eine Frage mit je einem Teilbaum für ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Teilbaum nach einer Antwort. -/
def Baum.kind (w : Wertung) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => match w with
    | .ja => j
    | .nein => n
    | .offen => .blatt .pruefen

/-- Den Fragen folgen. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .pruefen

def fragSelbst : Frage := ⟨"selbst", "Haben Sie den ganzen\nText mit der Hand\ngeschrieben?", Lage.allesSelbstGeschrieben⟩
def fragEnde : Frage := ⟨"ende", "Steht Ihre eigene\nUnterschrift am\nEnde?", Lage.unterschriftAmEnde⟩
def fragNotar : Frage := ⟨"notar", "Beim Notar oder\nvor Gericht\nerrichtet?", Lage.vorNotarOderGericht⟩
def fragZeugen : Frage :=
  ⟨"zeugen", "Drei Zeugen zugleich,\nIhre Unterschrift und\nIhr Zusatz, Zeugen\nunterschreiben?", Lage.dreiZeugenKomplett⟩

def baum : Baum :=
  .frage fragSelbst
    (.frage fragEnde (.blatt .eigenErfuellt) (.blatt .eigenFehlt))
    (.frage fragNotar (.blatt .notarGericht) (.frage fragZeugen (.blatt .zeugenErfuellt) (.blatt .zeugenFehlt)))

def Blatt.text : Blatt → String
  | .eigenErfuellt => "Form erfüllt."
  | .eigenFehlt => "Form nicht\nerfüllt."
  | .notarGericht => "Dafür gelten\neigene Regeln."
  | .zeugenErfuellt => "Form erfüllt, wenn\ndie Zeugen dafür\ngeeignet sind."
  | .zeugenFehlt => "Form nicht erfüllt.\nAusnahme: echter\nNotfall."
  | .pruefen => "Fachlich prüfen\nlassen."

/-- **Befund:** Beim eigenhändig geschriebenen Testament stimmt der Baum mit § 578 ABGB (`pruefeEigenhaendig`) überein. -/
theorem eigenhaendig_wie_gesetz (ende : Bool) (v w : Wertung) :
    auswerten ⟨.ja, Wertung.ofBool ende, v, w⟩ baum =
      (if (pruefeEigenhaendig ⟨true, ende, true, false⟩).istGueltig then .eigenErfuellt else .eigenFehlt) := by
  cases ende <;> cases v <;> cases w <;> decide

/-- **Befund:** Bei nicht eigenhändigem Text ohne Notar stimmt der Baum mit § 579 ABGB (`pruefeFremdhaendig`) für drei
geeignete Zeugen oder keine Zeugen überein. -/
theorem drei_zeugen_wie_gesetz (z : Bool) (u : Wertung) :
    auswerten ⟨.nein, u, .nein, Wertung.ofBool z⟩ baum =
      (if (pruefeFremdhaendig { zeugen := if z then dreiZeugen else [] }).istGueltig then .zeugenErfuellt else .zeugenFehlt) := by
  cases z <;> cases u <;> decide

/-- **Befund:** Unbekanntes führt zu ‚fachlich prüfen lassen‘. -/
theorem unbekannt_pruefen (v : Lage) (h : v.allesSelbstGeschrieben = .offen) : auswerten v baum = .pruefen := by
  simp [baum, auswerten, fragSelbst, h]

/-- **Satz:** Jedes Blatt ist erreichbar. -/
theorem testament_jedes_blatt :
    [(⟨.ja, .ja, .nein, .nein⟩ : Lage), ⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .ja⟩,
      ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.eigenErfuellt, .eigenFehlt, .notarGericht, .zeugenErfuellt, .zeugenFehlt, .pruefen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .eigenErfuellt => "b-eigenerfuellt" | .eigenFehlt => "b-eigenfehlt" | .notarGericht => "b-notar"
  | .zeugenErfuellt => "b-zeugenerfuellt" | .zeugenFehlt => "b-zeugenfehlt" | .pruefen => "b-pruefen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String := "") : Knoten :=
  { id, beschriftung, art,
    url := docs `AustrianLawLean.Formvorschriften.Uebersicht `AustrianLawLean.Formvorschriften.Uebersicht.formen_tabelle,
    ris := risOderLeer nor }

/-- Die Dokumentnummer der Bestimmung zum Ergebnis. -/
def Blatt.nor : Blatt → String
  | .eigenErfuellt | .eigenFehlt => "NOR40172855"
  | .zeugenErfuellt | .zeugenFehlt => "NOR40172856"
  | _ => ""

def blaetter : List Blatt := [.eigenErfuellt, .eigenFehlt, .notarGericht, .zeugenErfuellt, .zeugenFehlt]

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++
      j.kanten ++ n.kanten

def diagramm : Diagramm where
  titel := "Hat mein Testament die nötige Form?\nIm Zweifel fragen."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "selbst" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Auch beim Zeichnen führt eine unbekannte Antwort zu ‚fachlich prüfen lassen‘. -/
theorem unbekannt_kennung : (baum.kind .offen).kennung = "b-pruefen" := by decide +kernel

/-- **Satz:** Jede Antwort hat ihren Pfeil. -/
theorem testament_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [Wertung.ja, Wertung.nein].all fun w => hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem testament_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem testament_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Formvorschriften.DiagrammTestament
