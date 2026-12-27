import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AZG.UnionsLenkzeiten13a

/-!
# Entscheidungsbaum ‚Beruflich am Steuer: Wann muss ich eine Pause machen?‘

Der Baum folgt §§ 13, 13a, 13c, 15 und 15a AZG und Art 7 der VO (EG) Nr. 561/2006. Die Fragen nach dem Fahrzeug, dem Linienverkehr und
dem Kollektivvertrag stimmen mit `UnionsLenkzeiten13a.lenkpauseRegel` überein (`azg_amsteuer_wie_modell`). Unbekannte Antworten führen
zu `nachfragen`.

## Befunde

* **Befund:** Welche Lenkpause gilt, hängt zuerst am Fahrzeug, dann am Linienverkehr und am Kollektivvertrag
  (`azg_amsteuer_wie_modell`).

## Nicht modelliert

* Oberleitungsbusse, die Ausnahmen des Art 3 der VO im Einzelnen (Frage ‚großes Fahrzeug‘), die Teilung der Pause nach § 15a Abs 4,
  Abweichungen nach § 15d, Selbstständige und private Fahrten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 13a, 15, 15a AZG, Art 7 VO als Entscheidungsbaum | `azg_amsteuer_wie_modell`, `azg_amsteuer_jedes_blatt`, `azg_amsteuer_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.AZG.DiagrammAmSteuer

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | anderesRecht
  | unionsrecht
  | linie
  | kollektivvertrag
  | grundfall
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über die Fahrt weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  azg : Wertung
  gross : Wertung
  linie : Wertung
  kv : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung
  /-- Bestimmung im RIS. -/
  nor : String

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

def fragAzg : Frage := ⟨"azg", "Lenken Sie im Dienst als\nArbeitnehmer oder Arbeitnehmerin\n(ab 18 Jahren)?\n(Nicht bei Oberleitungsbussen.)", Lage.azg, "NOR40166332"⟩
def fragGross : Frage := ⟨"gross", "Fahren Sie ein Fahrzeug, für das\ndie EU-Regeln gelten?\n(Güter über 3,5 t samt Anhänger,\ngrenzüberschreitend ab über 2,5 t,\noder mehr als 9 Plätze.\nNicht z. B. Linienbus bis 50 km.)", Lage.gross, "NOR40280410"⟩
def fragLinie : Frage := ⟨"linie", "Fahren Sie im Linienverkehr\nmit einer Strecke\nvon höchstens 50 km?", Lage.linie, "NOR40280410"⟩
def fragKv : Frage := ⟨"kv", "Lässt Ihr Kollektivvertrag die\nPause nach den EU-Regeln zu?", Lage.kv, "NOR40177199"⟩

def baum : Baum :=
  .frage fragAzg
    (.frage fragGross (.blatt .unionsrecht)
      (.frage fragLinie (.blatt .linie)
        (.frage fragKv (.blatt .kollektivvertrag) (.blatt .grundfall))))
    (.blatt .anderesRecht)

def Blatt.text : Blatt → String
  | .anderesRecht => "Dieser Baum gilt nicht.\nAber: Selbstständige mit großen\nFahrzeugen haben trotzdem\ndie EU-Regeln."
  | .unionsrecht => "Nach 4½ Stunden Lenken\n45 Minuten Pause\n(auch 15 und dann 30 Minuten).\nBei mehr als 6 Stunden Arbeit:\nRuhepause spätestens nach 6."
  | .linie => "Nach 4½ Stunden Lenken\n45 Minuten Pause\n(Kollektivvertrag kann anders teilen).\nBei mehr als 6 Stunden Arbeit:\nRuhepause spätestens nach 6."
  | .kollektivvertrag => "Nach 4½ Stunden Lenken\n45 Minuten Pause\n(auch 15 und dann 30 Minuten).\nBei mehr als 6 Stunden Arbeit:\nRuhepause spätestens nach 6."
  | .grundfall => "Nach höchstens 4 Stunden Lenken\n30 Minuten Pause.\nBei mehr als 6 Stunden Arbeit:\nRuhepause spätestens nach 6."
  | .nachfragen => "Fragen Sie nach,\nbevor Sie losfahren."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten bei einem großen Fahrzeug (`gross`), im Linienverkehr (`linie`), mit zulassendem Kollektivvertrag (`kv`). -/
def lageZu (gross linie kv : Bool) : Lage := ⟨.ja, .ofBool gross, .ofBool linie, .ofBool kv⟩

/-- Ergebnis nach dem Modell `UnionsLenkzeiten13a.lenkpauseRegel`. -/
def nachModell (gross linie kv : Bool) : Blatt :=
  match UnionsLenkzeiten13a.lenkpauseRegel (if gross then .voFahrzeug else .sonstiges) linie kv with
  | .unionsrecht => .unionsrecht
  | .linie => .linie
  | .kollektivvertrag => .kollektivvertrag
  | .grundfall => .grundfall
  | .oberleitungsbus | .offen => .nachfragen

/-- **Satz:** Der Baum antwortet wie das Modell. -/
theorem azg_amsteuer_wie_modell (g l k : Bool) : auswerten (lageZu g l k) baum = nachModell g l k := by
  cases g <;> cases l <;> cases k <;> decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem azg_amsteuer_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein⟩ : Lage), lageZu true false false, lageZu false true false, lageZu false false true,
      lageZu false false false, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.anderesRecht, .unionsrecht, .linie, .kollektivvertrag, .grundfall, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .anderesRecht => "b-anderes" | .unionsrecht => "b-eu" | .linie => "b-linie" | .kollektivvertrag => "b-kv"
  | .grundfall => "b-grundfall" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art,
    url := docs `AustrianLawLean.AZG.UnionsLenkzeiten13a `AustrianLawLean.AZG.UnionsLenkzeiten13a.lenkpauseRegel,
    ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .anderesRecht => "NOR40166332"
  | .unionsrecht => "NOR40166332"
  | .linie => "NOR40114803"
  | .kollektivvertrag => "NOR40177199"
  | .grundfall => "NOR40177199"
  | .nachfragen => "NOR40166332"

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.anderesRecht, .unionsrecht, .linie, .kollektivvertrag, .grundfall]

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
  titel := "Beruflich am Steuer: Wann muss ich eine Pause machen?\nUnsicher bei einer Frage? Nachfragen, bevor Sie losfahren."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "azg" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem azg_amsteuer_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) =>
          diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach dem Arbeitsverhältnis. -/
theorem azg_amsteuer_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["azg"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem azg_amsteuer_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem azg_amsteuer_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AZG.DiagrammAmSteuer
