import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.Probezeit4

/-!
# Entscheidungsbaum ‚Probeführerschein: Was passiert nach einem Verstoß?‘

Der Baum folgt § 4 Abs 3, 6 und 7 FSG (`NOR40277333`) und endet bei der Nachschulung und der Probezeit. Strafe, Vormerkung und Entziehung der Lenkberechtigung drohen daneben. Die Blätter stimmen mit
`FSG.Probezeit4.nachschulung` überein (`probezeit_baum_wie_modell`, für Taten ab 1. Jänner 2020).

## Befunde

* **Ein schwerer Verstoß am letzten Tag der Probezeit zählt**: Die Nachschulung kommt nach Rechtskraft, auch wenn die Probezeit inzwischen abgelaufen ist; dann beginnt eine neue (`baum_nach_ablauf`).

## Nicht modelliert

* Die dritte Verlängerung (§ 4 Abs 5, amtsärztliches Gutachten) und die Frist von vier Monaten für die Nachschulung: Sie stehen unter dem Bild.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 3, 6 und 7 FSG als Entscheidungsbaum | `probezeit_baum_wie_modell`, `baum_nach_ablauf`, `probezeit_jedes_blatt`, `probezeit_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammProbezeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.FSG.Probezeit4

/-- Die Ergebnisse. -/
inductive Blatt where
  | keine
  | abwarten
  | vorab
  | verlaengert
  | neu
  deriving DecidableEq, Repr

/-- Die Antworten auf die Fragen. -/
structure Lage where
  inProbezeit : Bool
  alkohol : Bool
  schwer : Bool
  rechtskraeftig : Bool
  handyBezahlt : Bool
  abgelaufen : Bool

structure Frage where
  id : String
  text : String
  wert : Lage → Bool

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
  | .frage f j n => if f.wert v then auswerten v j else auswerten v n

def fragProbezeit : Frage := ⟨"probezeit", "Hatten Sie beim Verstoß noch\nden Probeführerschein?", Lage.inProbezeit⟩
def fragAlkohol : Frage := ⟨"alkohol", "Hatten Sie mehr als 0,1 Promille\noder haben während der Fahrt\nAlkohol getrunken?", Lage.alkohol⟩
def fragSchwer : Frage := ⟨"schwer", "War es ein schwerer Verstoß?\n(Liste unter dem Bild)", Lage.schwer⟩
def fragRechtskraft : Frage := ⟨"rechtskraft", "Ist die Strafe rechtskräftig?", Lage.rechtskraeftig⟩
def fragHandy : Frage := ⟨"handy", "Ging es um das Handy, und haben Sie\ndas Organmandat bezahlt?", Lage.handyBezahlt⟩
def fragAblauf : Frage := ⟨"ablauf", "Ist die Probezeit bis zur Anordnung\nder Nachschulung abgelaufen?", Lage.abgelaufen⟩

def nachschulungsBlatt : Baum := .frage fragAblauf (.blatt .neu) (.blatt .verlaengert)

def baum : Baum :=
  .frage fragProbezeit
    (.frage fragAlkohol nachschulungsBlatt
      (.frage fragSchwer
        (.frage fragRechtskraft nachschulungsBlatt (.frage fragHandy (.blatt .vorab) (.blatt .abwarten)))
        (.blatt .keine)))
    (.blatt .keine)

def Blatt.text : Blatt → String
  | .keine => "Keine Nachschulung wegen der\nProbezeit. Strafe, Vormerkung und\nEntziehung drohen trotzdem."
  | .abwarten => "Erst nach rechtskräftiger Strafe\nkommt die Nachschulung."
  | .vorab => "Die Nachschulung kann schon jetzt\nangeordnet werden. Dann verlängert\nsich die Probezeit um ein Jahr\noder beginnt neu."
  | .verlaengert => "Nachschulung.\nDie Probezeit verlängert sich\num ein Jahr."
  | .neu => "Nachschulung.\nMit der Anordnung beginnt eine\nneue Probezeit von einem Jahr."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten, die aus dem Sachverhalt folgen. -/
def lageZu (z : Zeitraum) (tat anordnung : Datum) (v : Verstoss) (rechtskraeftig organmandatBezahlt : Bool) : Lage :=
  ⟨z.enthaelt tat, abs7Verletzt v, schwerVerstoss v, rechtskraeftig, v == .handy && organmandatBezahlt, !anordnung.le z.bis⟩

/-- Die Zuordnung eines Blattes zur Folge im Modell: `verlaengert` und `neu` heißen beide ‚anzuordnen‘. -/
def Blatt.folge : Blatt → Folge
  | .keine => .keine
  | .abwarten => .abwarten
  | .vorab => .sofortMoeglich
  | .verlaengert | .neu => .anzuordnen

/-- **Satz:** Für jede Tat ab 2020 liefert der Baum die Folge des Modells; bei der Nachschulung entscheidet die letzte Frage zwischen Verlängerung und neuer Probezeit wie `nachAnordnung`. -/
theorem probezeit_baum_wie_modell (z : Zeitraum) (tat anordnung : Datum) (v : Verstoss) (rk om : Bool) (h : tat.lt ⟨2020, 1, 1⟩ = false) :
    (auswerten (lageZu z tat anordnung v rk om) baum).folge = nachschulung z tat v rk om ∧
    (auswerten (lageZu z tat anordnung v rk om) baum = .neu → nachAnordnung z anordnung = ⟨anordnung, anordnung.plusJahre 1⟩) ∧
    (auswerten (lageZu z tat anordnung v rk om) baum = .verlaengert → nachAnordnung z anordnung = ⟨z.von, z.bis.plusJahre 1⟩) := by
  simp only [nachschulung, h, lageZu, nachAnordnung, baum, nachschulungsBlatt, auswerten, fragProbezeit, fragAlkohol, fragSchwer, fragRechtskraft, fragHandy, fragAblauf]
  cases z.enthaelt tat <;> cases abs7Verletzt v <;> cases schwerVerstoss v <;> cases rk <;> cases v == .handy && om <;> cases anordnung.le z.bis <;>
    simp [Blatt.folge]

/-- Am letzten Tag der Probezeit begangen, ein Jahr später angeordnet: neue Probezeit. -/
theorem baum_nach_ablauf :
    let z := probezeit ⟨2027, 1, 15⟩
    auswerten (lageZu z ⟨2030, 1, 15⟩ ⟨2031, 1, 10⟩ (.tempo .ortsgebiet 30 true) true false) baum = .neu ∧
    auswerten (lageZu z ⟨2030, 1, 16⟩ ⟨2031, 1, 10⟩ (.tempo .ortsgebiet 30 true) true false) baum = .keine := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem probezeit_jedes_blatt :
    [(⟨false, false, false, false, false, false⟩ : Lage), ⟨true, false, true, false, false, false⟩, ⟨true, false, true, false, true, false⟩,
      ⟨true, true, false, false, false, false⟩, ⟨true, true, false, false, false, true⟩].map (auswerten · baum) = [.keine, .abwarten, .vorab, .verlaengert, .neu] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .keine => "b-keine" | .abwarten => "b-abwarten" | .vorab => "b-vorab" | .verlaengert => "b-verlaengert" | .neu => "b-neu"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Probezeit4 `AustrianLawLean.FSG.Probezeit4.nachschulung, ris := risOderLeer "NOR40277333" }

def blaetter : List Blatt := [.keine, .abwarten, .vorab, .verlaengert, .neu]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Die sechs verschiedenen Teilbäume mit Frage, jeder einmal (die letzte Frage steht zweimal im Baum). -/
def frageTeile : List Baum :=
  [baum, baum.kind true, (baum.kind true).kind false, ((baum.kind true).kind false).kind true, (((baum.kind true).kind false).kind true).kind false, nachschulungsBlatt]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "probezeit" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Probeführerschein: Was passiert nach einem Verstoß?\nStrafe, Vormerkung und Entziehung drohen daneben."
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem probezeit_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem probezeit_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["probezeit"] := by decide +kernel

theorem probezeit_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem probezeit_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.FSG.DiagrammProbezeit
