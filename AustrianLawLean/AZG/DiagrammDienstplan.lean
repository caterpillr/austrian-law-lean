import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AZG.Dienstplan19b

/-!
# Entscheidungsbaum ‚Mein Dienstplan wurde geändert: Muss ich das hinnehmen?‘

Der Baum folgt §§ 19b und 19c AZG samt der Rechtsprechung zum Änderungsvorbehalt (RS0110659). Er liefert für jede Kombination der
Antworten ‚ja‘ und ‚nein‘ dasselbe Ergebnis wie `Dienstplan19b.einseitigeAenderung` (`azg_dienstplan_wie_modell`). Die Ausnahmen des
§ 19b sind in der ersten Frage zusammengefasst und als Landes- oder Gemeindedienst gerechnet. Unbekannte Antworten führen zum Kasten
‚Fragen Sie nach‘.

## Befunde

* **Befund:** Ohne ausdrückliches Änderungsrecht im Vertrag muss die neue Lage nach der Rechtsprechung nicht hingenommen werden
  (`azg_dienstplan_wie_modell`).

## Nicht modelliert

* Ein geändertes Ausmaß der Arbeitszeit (§ 19d Abs 2), Überstunden, Versetzung und Versetzungsschutz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19b, 19c AZG als Entscheidungsbaum | `azg_dienstplan_wie_modell`, `azg_dienstplan_jedes_blatt`, `azg_dienstplan_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.AZG.DiagrammDienstplan

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. -/
inductive Blatt where
  | anderesRecht
  | hinnehmen
  | nichtHinnehmen
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  ausgenommen : Wertung
  elternteilzeit : Wertung
  kollektiv : Wertung
  vorbehalt : Wertung
  sachlich : Wertung
  frist : Wertung
  /-- Eigene Ankündigungsfrist aus Kollektivvertrag oder Betriebsvereinbarung wegen der Besonderheiten der Arbeit, eingehalten. -/
  eigeneFrist : Wertung
  /-- § 19c Abs 3 Satz 1, alle drei Bedingungen. -/
  notfall : Wertung
  dagegen : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung
  /-- Bestimmung im RIS. -/
  nor : String

inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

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

def fragAusgenommen : Frage := ⟨"ausgenommen", "Gehören Sie zu einer Ausnahme?\nLandes- oder Gemeindedienst,\nBund ohne Kollektivvertrag,\nleitende Stelle mit freier Zeit,\nnahe Angehörige mit freier Zeit,\nHeimarbeit, Hausbesorgung nach\ndem Hausbesorgergesetz,\nArbeiterin oder Arbeiter in der\nLand- und Forstwirtschaft.", Lage.ausgenommen, "NOR40243246"⟩
def fragEltern : Frage := ⟨"eltern", "Sind Sie in Elternteilzeit?", Lage.elternteilzeit, "NOR40259173"⟩
def fragKollektiv : Frage := ⟨"kollektiv", "Legt ein Kollektivvertrag oder eine\nBetriebsvereinbarung Ihre\nArbeitszeiten selbst fest?", Lage.kollektiv, "NOR12113709"⟩
def fragVorbehalt : Frage := ⟨"vorbehalt", "Haben Sie ausdrücklich vereinbart,\ndass der Arbeitgeber Ihre\nZeiten ändern darf?", Lage.vorbehalt, "NOR12113709"⟩
def fragSachlich : Frage := ⟨"sachlich", "Gibt es einen sachlichen Grund,\nder in der Art Ihrer Arbeit liegt?", Lage.sachlich, "NOR12113709"⟩
def fragFrist : Frage := ⟨"frist", "Haben Sie die neuen Zeiten\nspätestens zwei Wochen vor der\nbetroffenen Woche erfahren?", Lage.frist, "NOR12113709"⟩
def fragEigeneFrist : Frage := ⟨"eigenefrist", "Erlaubt ein Kollektivvertrag oder eine\nBetriebsvereinbarung wegen der\nBesonderheiten Ihrer Arbeit eine\neigene Frist, und wurde sie\neingehalten?", Lage.eigeneFrist, "NOR12113709"⟩
def fragNotfall : Frage := ⟨"notfall", "Ist es unvorhersehbar, droht sonst\nein unverhältnismäßiger Schaden\nund ist nichts anderes zumutbar?", Lage.notfall, "NOR12113709"⟩
def fragDagegen : Frage := ⟨"dagegen", "Spricht etwas Wichtiges dagegen,\netwa Kinderbetreuung,\noder eine andere Abmachung?", Lage.dagegen, "NOR12113709"⟩

/-- Ab der Frage, ob Wichtiges dagegen spricht. -/
def nachDerFrist : Baum := .frage fragDagegen (.blatt .nichtHinnehmen) (.blatt .hinnehmen)

def baum : Baum :=
  .frage fragAusgenommen (.blatt .anderesRecht)
    (.frage fragEltern (.blatt .nachfragen)
      (.frage fragKollektiv (.blatt .nachfragen)
        (.frage fragVorbehalt
          (.frage fragSachlich
            (.frage fragFrist nachDerFrist
              (.frage fragEigeneFrist nachDerFrist (.frage fragNotfall nachDerFrist (.blatt .nichtHinnehmen))))
            (.blatt .nichtHinnehmen))
          (.blatt .nichtHinnehmen))))

def Blatt.text : Blatt → String
  | .anderesRecht => "Diese Regeln gelten für Sie nicht.\nFür Sie gilt anderes Recht.\nFragen Sie Ihre Personalvertretung\noder die Kammer."
  | .hinnehmen => "Nach Ihren Angaben ja:\nDie Zeiten dürfen für diese\nWoche geändert werden.\nVerbote für Nacht, Sonntag und\nSchutz (etwa Schwangere oder\nJugendliche) gelten trotzdem."
  | .nichtHinnehmen => "Nach Ihren Angaben nein.\nBleiben Sie nicht einfach weg:\nIrren Sie sich, droht Ärger\nbis zur Entlassung. Widersprechen\nSie schriftlich und holen Sie\nvorher Rat bei Betriebsrat\noder Arbeiterkammer."
  | .nachfragen => "Das lässt sich hier nicht sagen.\nFragen Sie Betriebsrat oder\nArbeiterkammer. Bleiben Sie bis\ndahin nicht ohne Rat einfach weg."

/-! ## Vergleich mit dem Modell -/

/-- Die Lage aus neun Antworten mit ‚ja‘ oder ‚nein‘. -/
def lageZu (a e k v s f ef n d : Bool) : Lage :=
  ⟨.ofBool a, .ofBool e, .ofBool k, .ofBool v, .ofBool s, .ofBool f, .ofBool ef, .ofBool n, .ofBool d⟩

/-- Ergebnis nach dem Modell, für die Woche ab 15. März 2027 (‚rechtzeitig‘: Mitteilung am 1. März, sonst am 2. März). -/
def nachModell (a e k v s f ef n d : Bool) : Blatt :=
  match Dienstplan19b.einseitigeAenderung ⟨2027, 3, 1⟩
    (if a then ⟨.landGemeindeOderVerband, [], []⟩ else Dienstplan19b.muster) e
    { Dienstplan19b.musterAenderung with
      festlegung := if k then .kollektiveNorm else .vereinbarung, vorbehalt := .ofBool v, sachlich := .ofBool s,
      mitgeteilt := if f then ⟨2027, 3, 1⟩ else ⟨2027, 3, 2⟩, interessenEntgegen := .ofBool d,
      eilfall := ⟨.ofBool n, .ofBool n, .ofBool n⟩, kollektivfrist := ⟨.ofBool ef, .ofBool ef⟩ } with
  | .nichtNachAzg => .anderesRecht
  | .zulaessig => .hinnehmen
  | .unzulaessig => .nichtHinnehmen
  | .offen => .nachfragen

/-- **Satz:** Der Baum antwortet wie das Modell. -/
theorem azg_dienstplan_wie_modell (a e k v s f ef n d : Bool) :
    auswerten (lageZu a e k v s f ef n d) baum = nachModell a e k v s f ef n d := by
  cases a <;> cases e <;> cases k <;> cases v <;> cases s <;> cases f <;> cases ef <;> cases n <;> cases d <;> decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar; ‚weiß nicht‘ führt zum Nachfragen. -/
theorem azg_dienstplan_jedes_blatt :
    [lageZu true false false false false false false false false, lageZu false false false true true true false false false,
      lageZu false false false false true true false false false, lageZu false true false true true true false false false,
      lageZu false false false true true false true false false, lageZu false false false true true false false true false,
      lageZu false false false true true false false false false,
      ⟨.nein, .nein, .nein, .offen, .ja, .ja, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.anderesRecht, .hinnehmen, .nichtHinnehmen, .nachfragen, .hinnehmen, .hinnehmen, .nichtHinnehmen, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .anderesRecht => "b-anderes" | .hinnehmen => "b-ja" | .nichtHinnehmen => "b-nein" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art,
    url := docs `AustrianLawLean.AZG.Dienstplan19b `AustrianLawLean.AZG.Dienstplan19b.einseitigeAenderung,
    ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .anderesRecht => "NOR40243246"
  | .hinnehmen | .nichtHinnehmen | .nachfragen => "NOR12113709"

def blaetter : List Blatt := [.anderesRecht, .hinnehmen, .nichtHinnehmen, .nachfragen]

def fragen : List Frage := [fragAusgenommen, fragEltern, fragKollektiv, fragVorbehalt, fragSachlich, fragFrist, fragEigeneFrist, fragNotfall, fragDagegen]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kantenRoh : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++
      j.kantenRoh ++ n.kantenRoh

def ohneDoppelte (l : List Kante) : List Kante :=
  l.foldl (fun acc k =>
    if acc.any (fun a => a.von == k.von && a.nach == k.nach && a.beschriftung == k.beschriftung) then acc else acc ++ [k]) []

/-- Die Pfeile: die des Baums und je Frage einer für ‚weiß nicht‘. -/
def kanten : List Kante :=
  ohneDoppelte baum.kantenRoh ++
    fragen.map (fun f => { von := f.id, nach := blattId .nachfragen, beschriftung := "weiß nicht" })

def diagramm : Diagramm where
  titel := "Mein Dienstplan wurde geändert: Muss ich das hinnehmen?"
  richtung := .obenUnten
  knoten := fragen.map (fun f => knoten f.id f.text (if f.id == "ausgenommen" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := kanten

/-- **Satz:** Jede Antwort, auch ‚weiß nicht‘, hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem azg_dienstplan_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ =>
        [(true, "ja"), (false, "nein")].all (fun (w, text) =>
          diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) &&
        diagramm.kanten.any (fun k => k.von == f.id && k.nach == blattId .nachfragen && k.beschriftung == "weiß nicht")) = true := by
  decide +kernel

/-- **Satz:** Jeder Ergebniskasten ist im Bild erreichbar. -/
theorem azg_dienstplan_jeder_kasten_hat_einen_pfeil :
    (blaetter.all fun b => diagramm.kanten.any fun k => k.nach == blattId b) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach den Ausnahmen. -/
theorem azg_dienstplan_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausgenommen"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem azg_dienstplan_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem azg_dienstplan_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AZG.DiagrammDienstplan
