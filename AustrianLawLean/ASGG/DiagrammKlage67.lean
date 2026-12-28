import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Entscheidungsbaum ‚Ihr Antrag bei der Sozialversicherung wurde abgelehnt oder nicht erledigt‘

Der Baum folgt § 67 ASGG für Leistungssachen (Pension, Pflegegeld, Krankengeld, Unfallrente und Ähnliches). Er stimmt mit
`Sozialklage67` überein (`asgg_baum_wie_modell`). Unbekannte Antworten führen zu `nachfragen`.

## Befunde

* **Befund:** Nach dem Bescheid sind es drei Monate bei Pension und Pflegegeld, sonst vier Wochen (`asgg_baum_wie_modell`).
* **Befund:** Ohne Bescheid kann man nach drei Monaten (Krankenversicherung) oder sechs Monaten klagen (`asgg_baum_wie_modell`).

## Annahmen

* Die Wartezeit ist abgelaufen, wenn der letzte Tag vorbei ist.

## Nicht modelliert

* Rückersatz und Kostenersatz, Sozialhilfeersatz (§§ 69, 70 ASGG) und die Fälle des § 68 ASGG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 ASGG als Entscheidungsbaum | `asgg_baum_wie_modell`, `asgg_baum_jedes_blatt`, `asgg_baum_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.ASGG.DiagrammKlage67

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.ASGG.Sozialklage67 (Leistungsgruppe klagefrist klageErlaubt)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | dreiMonate
  | vierWochen
  | saeumnisklage
  | warten
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über den Antrag weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  bescheid : Wertung
  pensionOderPflegegeld : Wertung
  krankenversicherung : Wertung
  dreiMonateVorbei : Wertung
  sechsMonateVorbei : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Teilbaum zu einer Antwort. -/
def Baum.kind (ja : Bool) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => if ja then j else n

/-- Den Fragen folgen bis zum Ergebnis. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .nachfragen

def fragBescheid : Frage := ⟨"bescheid", "Haben Sie schon einen Bescheid\nder Versicherung?", Lage.bescheid⟩
def fragPension : Frage := ⟨"pension", "Geht es um eine Pension\noder um Pflegegeld?", Lage.pensionOderPflegegeld⟩
def fragKranken : Frage := ⟨"kranken", "Geht es um eine Leistung\nder Krankenversicherung?\n(z. B. Krankengeld)", Lage.krankenversicherung⟩
def fragDrei : Frage := ⟨"drei", "Sind seit Ihrem Antrag\ndrei Monate vorbei?", Lage.dreiMonateVorbei⟩
def fragSechs : Frage := ⟨"sechs", "Sind seit Ihrem Antrag\nsechs Monate vorbei?", Lage.sechsMonateVorbei⟩

def baum : Baum :=
  .frage fragBescheid
    (.frage fragPension (.blatt .dreiMonate) (.blatt .vierWochen))
    (.frage fragKranken
      (.frage fragDrei (.blatt .saeumnisklage) (.blatt .warten))
      (.frage fragSechs (.blatt .saeumnisklage) (.blatt .warten)))

def Blatt.text : Blatt → String
  | .dreiMonate => "Klage beim Arbeits- und\nSozialgericht oder bei der\nVersicherung: binnen 3 Monaten\nab Zustellung."
  | .vierWochen => "Klage beim Arbeits- und\nSozialgericht oder bei der\nVersicherung: binnen 4 Wochen\nab Zustellung."
  | .saeumnisklage => "Sie können jetzt klagen,\nauch ohne Bescheid\n(Säumnisklage)."
  | .warten => "Noch nicht klagen.\nWarten Sie die Zeit ab."
  | .nachfragen => "Fragen Sie nach,\nbevor Sie entscheiden."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu einem Fall. -/
def lageZu (bescheid : Bool) (g : Leistungsgruppe) (kranken drei sechs : Bool) : Lage :=
  ⟨.ofBool bescheid, .ofBool (g != .sonstige), .ofBool kranken, .ofBool drei, .ofBool sechs⟩

/-- Das Ergebnis nach `Sozialklage67`: mit Bescheid die Klagefrist, ohne Bescheid die Säumnis. -/
def nachModell (bescheid : Bool) (g : Leistungsgruppe) (kranken drei sechs : Bool) : Blatt :=
  if bescheid then
    match klagefrist g with
    | .monate _ => .dreiMonate
    | .wochen _ => .vierWochen
  else
    match klageErlaubt .leistungsanspruch false (.ofBool (if kranken then drei else sechs)) with
    | .ja => .saeumnisklage
    | .nein => .warten
    | .offen => .nachfragen

/-- **Satz:** Der Baum antwortet für jeden Fall wie das Modell. -/
theorem asgg_baum_wie_modell (b k d s : Bool) (g : Leistungsgruppe) :
    auswerten (lageZu b g k d s) baum = nachModell b g k d s := by
  cases b <;> cases k <;> cases d <;> cases s <;> cases g <;> decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem asgg_baum_jedes_blatt :
    [lageZu true .pflegegeld false false false, lageZu true .sonstige false false false,
      lageZu false .sonstige true true false, lageZu false .sonstige true false false,
      ⟨.offen, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.dreiMonate, .vierWochen, .saeumnisklage, .warten, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .dreiMonate => "b-drei" | .vierWochen => "b-vier" | .saeumnisklage => "b-saeumnis" | .warten => "b-warten" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.ASGG.Sozialklage67 `AustrianLawLean.ASGG.Sozialklage67.klageRechtzeitig,
    ris := risOderLeer "NOR40150743" }

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.dreiMonate, .vierWochen, .saeumnisklage, .warten]

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++ j.kanten ++ n.kanten

def diagramm : Diagramm where
  titel := "Ihr Antrag wurde abgelehnt oder nicht erledigt: was nun?\nUnsicher bei einer Frage? Nachfragen, bevor Sie entscheiden."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "bescheid" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem asgg_baum_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach dem Bescheid. -/
theorem asgg_baum_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bescheid"] := by decide +kernel

/-- **Satz:** Höchstens zwölf Kästchen. -/
theorem asgg_baum_klein : diagramm.knoten.length ≤ 12 := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem asgg_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem asgg_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ASGG.DiagrammKlage67
