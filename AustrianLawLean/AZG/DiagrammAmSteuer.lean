import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AZG.UnionsLenkzeiten13a

/-!
# Entscheidungsbaum ‚Beruflich am Steuer: Wann muss ich eine Pause machen?‘

Der Baum folgt §§ 13, 13a, 13c, 15 und 15a AZG und Art 3 und 7 der VO (EG) Nr. 561/2006. Die Fragen nach dem Fahrzeug, den Ausnahmen,
dem Linienverkehr und dem Kollektivvertrag stimmen mit `Fahrzeuge13.einordnung` und `UnionsLenkzeiten13a.lenkpauseRegel` überein
(`azg_amsteuer_wie_modell`). Unbekannte Antworten führen zum Kasten ‚Fragen Sie nach‘; sein vorläufiger Rat (nach höchstens vier Stunden
45 Minuten am Stück) genügt in allen Fällen des Baums (`azg_amsteuer_kaesten_wie_module`).

## Befunde

* **Befund:** Welche Lenkpause gilt, hängt am Fahrzeug, an den Ausnahmen, am Linienverkehr und am Kollektivvertrag
  (`azg_amsteuer_wie_modell`).
* **Befund:** Wer nicht sicher ist, welche Regel gilt, ist mit 45 Minuten Pause am Stück nach höchstens vier Stunden Lenken auf der
  sicheren Seite (`azg_amsteuer_kaesten_wie_module`).

## Nicht modelliert

* Oberleitungsbusse, die Ausnahmen des Art 3 der VO über die genannten Beispiele hinaus (die Frage nach der Ausnahme ist die Eingabe),
  die Teilung der Pause nach § 15a Abs 4, Abweichungen nach § 15d, Selbstständige und private Fahrten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 13a, 15, 15a AZG, Art 3 und 7 VO als Entscheidungsbaum | `azg_amsteuer_wie_modell`, `azg_amsteuer_kaesten_wie_module`, `azg_amsteuer_jedes_blatt`, `azg_amsteuer_antwort_hat_pfeil`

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
  ausnahme : Wertung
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
def fragGross : Frage := ⟨"gross", "Fahren Sie Güter über 3,5 t\n(ins Ausland ab über 2,5 t)\noder mehr als 9 Plätze?", Lage.gross, "NOR40280410"⟩
def fragAusnahme : Frage := ⟨"ausnahme", "Gilt eine Ausnahme? Zum Beispiel:\nHandwerkerfahrzeug bis 7,5 t mit\neigenem Werkzeug oder Material,\nim Umkreis von 100 km, Fahren nicht\nHauptjob, nicht gewerblich;\nRettung, Feuerwehr, Pannenhilfe;\nLinienbus bis 50 km.", Lage.ausnahme, "NOR40280410"⟩
def fragLinie : Frage := ⟨"linie", "Fahren Sie im Linienverkehr\nmit einer Strecke\nvon höchstens 50 km?", Lage.linie, "NOR40280410"⟩
def fragKv : Frage := ⟨"kv", "Lässt Ihr Kollektivvertrag die\nPause nach den EU-Regeln zu?", Lage.kv, "NOR40177199"⟩

/-- Der Teil für sonstige Fahrzeuge. -/
def sonstige : Baum := .frage fragLinie (.blatt .linie) (.frage fragKv (.blatt .kollektivvertrag) (.blatt .grundfall))

def baum : Baum :=
  .frage fragAzg
    (.frage fragGross (.frage fragAusnahme sonstige (.blatt .unionsrecht)) sonstige)
    (.blatt .anderesRecht)

/-- Die Ruhepause (§ 13c Abs 1) zusätzlich zur Lenkpause. -/
def ruhepauseText : String := "Bei über 6 Stunden Arbeit auch\nRuhepause: 30 Minuten, über\n9 Stunden 45, spätestens nach 6."

def Blatt.text : Blatt → String
  | .anderesRecht => "Dieser Baum gilt nicht.\nSelbstständige mit großen\nFahrzeugen haben trotzdem\ndie EU-Regeln."
  | .unionsrecht => "Nach höchstens 4½ Stunden\nLenken 45 Minuten Pause\n(auch erst 15, dann 30).\n" ++ ruhepauseText
  | .linie => "Nach höchstens 4½ Stunden\nLenken 45 Minuten Pause\n(Kollektivvertrag oder, wo keiner\ngilt, Betriebsvereinbarung\nkann anders teilen).\n" ++ ruhepauseText
  | .kollektivvertrag => "Nach höchstens 4½ Stunden\nLenken 45 Minuten Pause\n(auch erst 15, dann 30).\n" ++ ruhepauseText
  | .grundfall => "Nach höchstens 4 Stunden\nLenken 30 Minuten Pause.\n" ++ ruhepauseText
  | .nachfragen => "Fragen Sie nach, bevor Sie losfahren.\nBis dahin: nach höchstens\n4 Stunden Lenken\n45 Minuten Pause am Stück."

/-- Höchste Lenkzeit am Stück und Pause in Minuten, wie sie im Kasten stehen. -/
def Blatt.zahlen : Blatt → Option (Nat × Nat)
  | .anderesRecht => none
  | .unionsrecht | .linie | .kollektivvertrag => some (270, 45)
  | .grundfall => some (240, 30)
  | .nachfragen => some (240, 45)

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten bei einem großen Fahrzeug (`gross`), mit Ausnahme (`ausnahme`), im Linienverkehr (`linie`), mit zulassendem
    Kollektivvertrag (`kv`). -/
def lageZu (gross ausnahme linie kv : Bool) : Lage := ⟨.ja, .ofBool gross, .ofBool ausnahme, .ofBool linie, .ofBool kv⟩

/-- Ergebnis nach dem Modell: Einordnung nach `Fahrzeuge13.einordnung` (ein Güterfahrzeug im Inland mit 9 bzw. 3 Tonnen), dann
    `UnionsLenkzeiten13a.lenkpauseRegel`. -/
def nachModell (gross ausnahme linie kv : Bool) : Blatt :=
  match UnionsLenkzeiten13a.lenkpauseRegel
    (Fahrzeuge13.einordnung ⟨2026, 12, 27⟩
      { oberleitungsbus := false, zweck := .gueter (if gross then 9000 else 3000) false, linienStrecke := none,
        ausnahmeArt3 := .ofBool ausnahme, freigestellt := false }) linie kv with
  | .unionsrecht => .unionsrecht
  | .linie => .linie
  | .kollektivvertrag => .kollektivvertrag
  | .grundfall => .grundfall
  | .oberleitungsbus | .offen => .nachfragen

/-- **Satz:** Der Baum antwortet wie das Modell. -/
theorem azg_amsteuer_wie_modell (g a l k : Bool) : auswerten (lageZu g a l k) baum = nachModell g a l k := by
  cases g <;> cases a <;> cases l <;> cases k <;> decide

open SonstigeFahrzeuge14a (lenkpausen) in
/-- **Satz:** Die Zahlen in den Kästen passen zu den Funktionen der Module: Genau so lange darf am Stück gelenkt werden, die Pause
    genügt, eine Minute länger oder eine kürzere Pause nicht. Der vorläufige Rat des Kastens ‚Fragen Sie nach‘ genügt nach jeder Regel. -/
theorem azg_amsteuer_kaesten_wie_module :
    Blatt.zahlen .unionsrecht = UnionsLenkzeiten13a.Pausenregel.werte .unionsrecht ∧
    Blatt.zahlen .linie = UnionsLenkzeiten13a.Pausenregel.werte .linie ∧
    Blatt.zahlen .kollektivvertrag = UnionsLenkzeiten13a.Pausenregel.werte .kollektivvertrag ∧
    Blatt.zahlen .grundfall = UnionsLenkzeiten13a.Pausenregel.werte .grundfall ∧
    UnionsLenkzeiten13a.pausen false false [.lenken 270, .pause 45, .lenken 270] = .ja ∧
    UnionsLenkzeiten13a.pausen false false [.lenken 120, .pause 15, .lenken 150, .pause 30, .lenken 270] = .ja ∧
    UnionsLenkzeiten13a.pausen false false [.lenken 271] = .nein ∧
    UnionsLenkzeiten13a.pausen false false [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen .linie [.lenken 270, .pause 45, .lenken 270] = .ja ∧ lenkpausen .linie [.lenken 271] = .nein ∧
    lenkpausen .linie [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen .art7 [.lenken 270, .pause 45, .lenken 270] = .ja ∧ lenkpausen .art7 [.lenken 271] = .nein ∧
    lenkpausen .grundfall [.lenken 240, .pause 30, .lenken 240] = .ja ∧ lenkpausen .grundfall [.lenken 241] = .nein ∧
    lenkpausen .grundfall [.lenken 240, .pause 29, .lenken 1] = .nein ∧
    Blatt.zahlen .nachfragen = some (240, 45) ∧
    lenkpausen .grundfall [.lenken 240, .pause 45, .lenken 240] = .ja ∧
    lenkpausen .art7 [.lenken 240, .pause 45, .lenken 240] = .ja ∧
    lenkpausen .linie [.lenken 240, .pause 45, .lenken 240] = .ja ∧
    UnionsLenkzeiten13a.pausen false false [.lenken 240, .pause 45, .lenken 240] = .ja ∧
    UnionsLenkzeiten13a.pausen true false [.lenken 240, .pause 45, .lenken 240] = .ja ∧
    LenkerArbeitszeit13b.mindestPause 361 = some 30 ∧ LenkerArbeitszeit13b.mindestPause 541 = some 45 := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem azg_amsteuer_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : Lage), lageZu true false false false, lageZu false false true false,
      lageZu true true false true, lageZu false false false false, ⟨.ja, .offen, .nein, .nein, .nein⟩,
      ⟨.ja, .ja, .offen, .nein, .nein⟩].map (auswerten · baum) =
      [.anderesRecht, .unionsrecht, .linie, .kollektivvertrag, .grundfall, .nachfragen, .nachfragen] := by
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

/-- Die Ergebnisse im Bild. -/
def blaetter : List Blatt := [.anderesRecht, .unionsrecht, .linie, .kollektivvertrag, .grundfall, .nachfragen]

/-- Die Fragen im Bild, jede einmal. -/
def fragen : List Frage := [fragAzg, fragGross, fragAusnahme, fragLinie, fragKv]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Die Pfeile des Baums; ein mehrfach vorkommender Teilbaum liefert dieselben Pfeile mehrmals. -/
def Baum.kantenRoh : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++
      j.kantenRoh ++ n.kantenRoh

/-- Jeder Pfeil einmal. -/
def ohneDoppelte (l : List Kante) : List Kante :=
  l.foldl (fun acc k =>
    if acc.any (fun a => a.von == k.von && a.nach == k.nach && a.beschriftung == k.beschriftung) then acc else acc ++ [k]) []

/-- Die Pfeile: die des Baums und je Frage einer für ‚weiß nicht‘. -/
def kanten : List Kante :=
  ohneDoppelte baum.kantenRoh ++
    fragen.map (fun f => { von := f.id, nach := blattId .nachfragen, beschriftung := "weiß nicht" })

def diagramm : Diagramm where
  titel := "Beruflich am Steuer: Wann muss ich eine Pause machen?"
  richtung := .obenUnten
  knoten := fragen.map (fun f => knoten f.id f.text (if f.id == "azg" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := kanten

/-- **Satz:** Jede Antwort, auch ‚weiß nicht‘, hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem azg_amsteuer_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ =>
        [(true, "ja"), (false, "nein")].all (fun (w, text) =>
          diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) &&
        diagramm.kanten.any (fun k => k.von == f.id && k.nach == blattId .nachfragen && k.beschriftung == "weiß nicht")) = true := by
  decide +kernel

/-- **Satz:** Jeder Ergebniskasten ist im Bild erreichbar. -/
theorem azg_amsteuer_jeder_kasten_hat_einen_pfeil :
    (blaetter.all fun b => diagramm.kanten.any fun k => k.nach == blattId b) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach dem Arbeitsverhältnis. -/
theorem azg_amsteuer_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["azg"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem azg_amsteuer_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem azg_amsteuer_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AZG.DiagrammAmSteuer
