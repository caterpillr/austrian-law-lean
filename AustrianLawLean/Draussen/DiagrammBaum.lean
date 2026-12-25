import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Draussen.Uebersicht

/-!
# Entscheidungsbaum ‚Darf ich den Baum im Garten fällen?‘

Der Baum auf der Seite ‚Draußen‘ ist ein Wert: Fragen mit ‚ja‘ und ‚nein‘ und Blätter mit einem Ergebnis. Er ersetzt die Frage nach
dem Übernachten, weil dort fast jeder Weg vom Land und von der Gemeinde abhängt. Aus dem Wert entstehen die Auswertung (`auswerten`)
und die Zeichnung (`diagramm`). Die Wiener Schwelle stammt aus `WrBaumSchG.Schutz.geschuetzt` (`wien_wie_gesetz`). Kein Blatt
sagt ‚ja, fällen‘: Naturdenkmal, Schutzgebiet, Nistzeit und Bebauungsvorschriften sind nicht geprüft.

## Befunde

* **Befund:** Ist eine Antwort unbekannt, heißt das Ergebnis ‚bei der Gemeinde nachfragen‘ (`unbekannt_nachfragen`).

## Nicht modelliert

* Wald, Naturschutzgebiete, Naturdenkmale, Nistzeiten, Nachbarrecht; Ersatzpflanzung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Darf ich den Baum fällen?‘ | `unbekannt_nachfragen`, `baumFaellen_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.Draussen.DiagrammBaum

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse der Blätter. -/
inductive Blatt
  | wienBewilligung
  | wienFrei
  | verordnung
  | keinSchutzGefunden
  | nachfragen
  deriving DecidableEq, Repr

/-- Die Angaben zum Baum. -/
structure Lage where
  wien : Wertung
  /-- Obstbaum nach der Wiener Liste. -/
  obstbaum : Wertung
  umfangAb40 : Wertung
  /-- Verordnung der Gemeinde oder Bescheid für diesen Baum. -/
  gemeinde : Wertung

/-- Eine Frage des Baums. -/
structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

/-- Ein Ergebnis oder eine Frage mit je einem Teilbaum für ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

def Baum.kind (w : Wertung) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => match w with
    | .ja => j
    | .nein => n
    | .offen => .blatt .nachfragen

def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .nachfragen

def fragWien : Frage := ⟨"wien", "Steht der Baum\nin Wien?", Lage.wien⟩
def fragObst : Frage := ⟨"obst", "Ist es ein Obstbaum\n(Walnuss zählt dazu)?", Lage.obstbaum⟩
def fragUmfang : Frage := ⟨"umfang", "Mindestens 40 cm\nStammumfang in\n1 m Höhe?", Lage.umfangAb40⟩
def fragGemeinde : Frage := ⟨"gemeinde", "Schützt die Gemeinde\ndiesen Baum (Verordnung\noder Bescheid)?", Lage.gemeinde⟩

def baum : Baum :=
  .frage fragWien
    (.frage fragObst (.blatt .wienFrei) (.frage fragUmfang (.blatt .wienBewilligung) (.blatt .wienFrei)))
    (.frage fragGemeinde (.blatt .verordnung) (.blatt .keinSchutzGefunden))

def Blatt.text : Blatt → String
  | .wienBewilligung => "Nicht ohne Bewilligung\ndes Magistrats fällen."
  | .wienFrei => "Kein Schutz nach dem\nBaumschutzgesetz.\nAnderes prüfen."
  | .verordnung => "Die Verordnung oder der\nBescheid gilt: erst\nbei der Gemeinde fragen."
  | .keinSchutzGefunden => "Vorher bei Gemeinde\nund Bezirksbehörde\nnach Schutz fragen."
  | .nachfragen => "Bei der Gemeinde\nnachfragen."

/-- **Die Wiener Schwelle** stimmt mit dem Gesetz überein: 40 cm geschützt, 39 cm nicht, Walnuss (Obstbaum) nicht. -/
theorem wien_wie_gesetz :
    auswerten ⟨.ja, .nein, .ja, .nein⟩ baum = .wienBewilligung ∧
    WrBaumSchG.Schutz.geschuetzt 40 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .ja ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ baum = .wienFrei ∧
    WrBaumSchG.Schutz.geschuetzt 39 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .nein ∧
    auswerten ⟨.ja, .ja, .ja, .nein⟩ baum = .wienFrei ∧
    WrBaumSchG.Schutz.geschuetzt 120 .walnuss WrBaumSchG.Schutz.Ausnahmen.keine = .nein := by
  decide

/-- **Befund:** Unbekanntes führt zu `nachfragen`. -/
theorem unbekannt_nachfragen (v : Lage) (h : v.wien = .offen) : auswerten v baum = .nachfragen := by
  simp [baum, auswerten, fragWien, h]

/-- **Jedes Blatt ist erreichbar.** -/
theorem jedes_blatt :
    [(⟨.ja, .nein, .ja, .nein⟩ : Lage), ⟨.ja, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩,
      ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.wienBewilligung, .wienFrei, .verordnung, .keinSchutzGefunden, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .wienBewilligung => "b-wienbewilligung" | .wienFrei => "b-wienfrei" | .verordnung => "b-verordnung"
  | .keinSchutzGefunden => "b-kein" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String := "") : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.Draussen.Uebersicht `AustrianLawLean.Draussen.Uebersicht.baumSchuetzer,
    ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .wienBewilligung | .wienFrei => "LWI40016878"
  | _ => ""

def blaetter : List Blatt := [.wienBewilligung, .wienFrei, .verordnung, .keinSchutzGefunden]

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
  titel := "Darf ich den Baum fällen?\nUnsicher bei einer Frage? Bei der Gemeinde nachfragen."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "wien" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz (jede Antwort hat ihren Pfeil).** -/
theorem baumFaellen_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [Wertung.ja, Wertung.nein].all fun w => hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

theorem baumFaellen_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem baumFaellen_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Draussen.DiagrammBaum
