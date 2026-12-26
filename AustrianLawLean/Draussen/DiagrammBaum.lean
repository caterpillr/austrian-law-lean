import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Draussen.Uebersicht

/-!
# Entscheidungsbaum ‚Darf ich den Baum im Garten fällen?‘

Der Baum auf der Seite ‚Zelten und Bäume‘ ist ein Wert: Fragen mit ‚ja‘ und ‚nein‘ und Blätter mit einem Ergebnis. Aus dem Wert
entstehen die Auswertung (`auswerten`) und die Zeichnung (`diagramm`). Die Wiener Schwelle und die Regel für Ersatzbäume stammen
aus `WrBaumSchG.Draussen` (`wien_wie_gesetz`). Kein Blatt sagt ‚ja, fällen‘: Ufer, Wald, Schutzgebiet, Nistzeit und
Bebauungsvorschriften sind nicht geprüft.

## Befunde

* **Befund:** Ist eine Antwort unbekannt, heißt das Ergebnis ‚bei der Gemeinde nachfragen‘ (`unbekannt_nachfragen`).
* **Befund:** In Wien ist ein Ersatzbaum auch unter 40 cm geschützt (`wien_ersatzbaum`).

## Nicht modelliert

* Wald, Naturschutzgebiete, Nistzeiten, Nachbarrecht; die Ersatzpflanzung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Darf ich den Baum fällen?‘ | `wien_wie_gesetz`, `baumFaellen_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.Draussen.DiagrammBaum

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse der Blätter. -/
inductive Blatt
  | wienBewilligung
  | wienFrei
  | anderesLand
  | nachfragen
  deriving DecidableEq, Repr

/-- Die Angaben zum Baum. -/
structure Lage where
  wien : Wertung
  /-- Obstbaum nach der Wiener Liste. -/
  obstbaum : Wertung
  /-- Als Ersatz für einen gefällten Baum gepflanzt. -/
  ersatzbaum : Wertung
  umfangAbSchwelle : Wertung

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
    | .offen => .blatt .nachfragen

/-- Den Fragen folgen. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .nachfragen

def fragWien : Frage := ⟨"wien", "Steht er\nin Wien?", Lage.wien⟩
def fragObst : Frage := ⟨"obst", "Obstbaum? (auch\nWalnuss; nicht\nVogelkirsche)", Lage.obstbaum⟩
def fragErsatzObst : Frage := ⟨"ersatzobst", "Als Ersatz für\neinen gefällten\nBaum gepflanzt?", Lage.ersatzbaum⟩
def fragErsatz : Frage := ⟨"ersatz", "Als Ersatz für\neinen gefällten\nBaum gepflanzt?", Lage.ersatzbaum⟩
def fragUmfang : Frage :=
  ⟨"umfang", "Ab " ++ toString WrBaumSchG.Draussen.schwelleCm ++ " cm Umfang\nin 1 m Höhe?", Lage.umfangAbSchwelle⟩

def baum : Baum :=
  .frage fragWien
    (.frage fragObst
      (.frage fragErsatzObst (.blatt .nachfragen) (.blatt .wienFrei))
      (.frage fragErsatz (.blatt .wienBewilligung) (.frage fragUmfang (.blatt .wienBewilligung) (.blatt .wienFrei))))
    (.blatt .anderesLand)

def Blatt.text : Blatt → String
  | .wienBewilligung => "Nur mit\nBewilligung\nfällen."
  | .wienFrei => "Nicht durch das\nBaumschutzgesetz\ngeschützt. Siehe\nKasten."
  | .anderesLand => "Gemeinde und\nBehörde fragen,\nob er geschützt\nist."
  | .nachfragen => "Bei der\nGemeinde\nfragen."

/-- **Befund:** Für Bestandsbäume und Ersatzbäume in Wien führt der Baum genau dann zur Bewilligung, wenn das Gesetz sie schützt
(Umfang in ganzen Zentimetern). -/
theorem wien_wie_gesetz (ersatz : Bool) (n : Nat) (art : WrBaumSchG.Schutz.Art) :
    auswerten ⟨.ja, Wertung.ofBool art.obstbaum, Wertung.ofBool ersatz,
        Wertung.ofBool (decide (WrBaumSchG.Draussen.schwelleCm ≤ n))⟩ baum =
      (match WrBaumSchG.Draussen.geschuetzt ersatz n art with
        | .ja => .wienBewilligung | .nein => .wienFrei | .offen => .nachfragen) := by
  have hk : WrBaumSchG.Schutz.keinAusnahmegrund WrBaumSchG.Schutz.Ausnahmen.keine = .ja := by decide
  cases ersatz <;> cases h : art.obstbaum <;> by_cases hn : 40 ≤ n <;>
    simp [baum, auswerten, fragWien, fragObst, fragErsatzObst, fragErsatz, fragUmfang, WrBaumSchG.Draussen.geschuetzt,
      WrBaumSchG.Draussen.schwelleCm, WrBaumSchG.Schutz.geschuetzt, h, hn, hk, Wertung.ofBool, Wertung.und]

/-- **Befund:** Ein Ersatzbaum von 20 cm, kein Obstbaum, braucht in Wien die Bewilligung. -/
theorem wien_ersatzbaum :
    auswerten ⟨.ja, .nein, .ja, .nein⟩ baum = .wienBewilligung ∧
    WrBaumSchG.Draussen.geschuetzt true 20 .andere = .ja := by
  decide

/-- **Befund:** Unbekanntes führt zu `nachfragen`. -/
theorem unbekannt_nachfragen (v : Lage) (h : v.wien = .offen) : auswerten v baum = .nachfragen := by
  simp [baum, auswerten, fragWien, h]

/-- **Satz:** Jedes Blatt ist erreichbar. -/
theorem baum_jedes_blatt :
    [(⟨.ja, .nein, .nein, .ja⟩ : Lage), ⟨.ja, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein⟩,
      ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · baum) = [.wienBewilligung, .wienFrei, .anderesLand, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .wienBewilligung => "b-wienbewilligung" | .wienFrei => "b-wienfrei" | .anderesLand => "b-anderesland"
  | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String := "") : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.Draussen.Uebersicht `AustrianLawLean.Draussen.Uebersicht.baumSchuetzer,
    ris := risOderLeer nor }

/-- Die Dokumentnummer der Bestimmung zum Ergebnis, soweit es nur eine ist. -/
def Blatt.nor : Blatt → String
  | .wienBewilligung | .wienFrei => "LWI40016878"
  | _ => ""

def blaetter : List Blatt := [.wienBewilligung, .wienFrei, .anderesLand, .nachfragen]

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
  titel := "Darf ich den Baum fällen?\nIm Zweifel fragen."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "wien" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil. -/
theorem baumFaellen_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [Wertung.ja, Wertung.nein].all fun w => hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem baumFaellen_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem baumFaellen_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Draussen.DiagrammBaum
