import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.Probezeit4

/-!
# Entscheidungsbaum ‚Probeführerschein: Was passiert nach einem Verstoß?‘

Der Baum folgt § 4 Abs 3, 6 und 7 FSG (`NOR40277333`) und § 24 Abs 3 Z 1 FSG (`NOR40277349`) und endet bei der Nachschulung und der Probezeit. Strafe, Vormerkung und Entziehung der Lenkberechtigung drohen daneben. Die Blätter stimmen mit
`FSG.Probezeit4.nachschulung` überein (`probezeit_baum_wie_modell`, für Taten ab 1. Jänner 2020).

## Befunde

* **Wird in der Probezeit der Führerschein entzogen, kommt trotzdem eine Nachschulung**, auch ohne schweren Verstoß (`probezeit_baum_wie_modell`).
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
  | entziehung
  | abwarten
  | vorab
  | ungeklaert
  | verlaengert
  | neu
  deriving DecidableEq, Repr

/-- Die Antworten auf die Fragen. -/
structure Lage where
  inProbezeit : Bool
  alkohol : Bool
  schwer : Bool
  rechtskraeftig : Bool
  entziehung : Bool
  mandatBezahlt : Bool
  handy : Bool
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
def fragAlkohol : Frage := ⟨"alkohol", "Hatten Sie mehr als 0,1 Promille\n(Atemluft mehr als 0,05 mg/l)\noder haben während der Fahrt\noder in einer Pause getrunken?", Lage.alkohol⟩
def fragSchwer : Frage := ⟨"schwer", "War es ein schwerer Verstoß?\n(Liste unter dem Bild)", Lage.schwer⟩
def fragRechtskraft : Frage := ⟨"rechtskraft", "Ist die Strafe rechtskräftig?", Lage.rechtskraeftig⟩
def entzugText : String := "Entzieht Ihnen die Behörde dafür\nnoch in der Probezeit\nden Führerschein?"
def fragEntzugSchwer : Frage := ⟨"entzug-schwer", entzugText, Lage.entziehung⟩
def fragEntzugLeicht : Frage := ⟨"entzug-leicht", entzugText, Lage.entziehung⟩
def fragMandat : Frage := ⟨"mandat", "Haben Sie dafür ein\nOrganmandat bezahlt?", Lage.mandatBezahlt⟩
def fragHandy : Frage := ⟨"handy", "Ging es um das Handy\nam Steuer?", Lage.handy⟩
def fragAblauf : Frage := ⟨"ablauf", "Ist die Probezeit bis zur Anordnung\nder Nachschulung abgelaufen?", Lage.abgelaufen⟩

def nachschulungsBlatt : Baum := .frage fragAblauf (.blatt .neu) (.blatt .verlaengert)
def handyTeil : Baum := .frage fragHandy (.blatt .vorab) (.blatt .ungeklaert)
def mandatTeil : Baum := .frage fragMandat handyTeil (.blatt .abwarten)
def entzugSchwerTeil : Baum := .frage fragEntzugSchwer (.blatt .entziehung) mandatTeil
def rechtskraftTeil : Baum := .frage fragRechtskraft nachschulungsBlatt entzugSchwerTeil
def entzugLeichtTeil : Baum := .frage fragEntzugLeicht (.blatt .entziehung) (.blatt .keine)
def schwerTeil : Baum := .frage fragSchwer rechtskraftTeil entzugLeichtTeil
def alkoholTeil : Baum := .frage fragAlkohol nachschulungsBlatt schwerTeil

def baum : Baum := .frage fragProbezeit alkoholTeil (.blatt .keine)

def Blatt.text : Blatt → String
  | .keine => "Keine Nachschulung wegen der\nProbezeit. Strafe und Vormerkung\ndrohen trotzdem."
  | .entziehung => "Nachschulung wegen der Entziehung\nin der Probezeit. Ob sie die Probezeit\nverlängert, ist offen."
  | .abwarten => "Erst nach rechtskräftiger Strafe\nkommt die Nachschulung."
  | .vorab => "Die Nachschulung kann schon jetzt\nangeordnet werden. Dann verlängert\nsich die Probezeit um ein Jahr\noder beginnt neu."
  | .ungeklaert => "Offen: Nach bezahltem Organmandat\ngibt es keine rechtskräftige Strafe mehr.\nOb eine Nachschulung kommt,\nist nicht geklärt."
  | .verlaengert => "Nachschulung.\nDie Probezeit verlängert sich\num ein Jahr."
  | .neu => "Nachschulung.\nMit der Anordnung beginnt eine\nneue Probezeit von einem Jahr."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten, die aus dem Sachverhalt folgen. -/
def lageZu (z : Zeitraum) (tat anordnung : Datum) (v : Verstoss) (rechtskraeftig organmandatBezahlt entziehungInProbezeit : Bool) : Lage :=
  ⟨z.enthaelt tat, abs7Verletzt v, schwerVerstoss v, rechtskraeftig, entziehungInProbezeit, organmandatBezahlt, v == .handy, !anordnung.le z.bis⟩

/-- Die Zuordnung eines Blattes zur Folge im Modell: `verlaengert` und `neu` heißen beide ‚anzuordnen‘. -/
def Blatt.folge : Blatt → Folge
  | .keine => .keine
  | .entziehung => .nachEntziehung
  | .abwarten => .abwarten
  | .vorab => .sofortMoeglich
  | .ungeklaert => .offen
  | .verlaengert | .neu => .anzuordnen

/-- **Satz:** Für jede Tat ab 2020 liefert der Baum die Folge des Modells; bei der Nachschulung entscheidet die letzte Frage zwischen Verlängerung und neuer Probezeit wie `nachAnordnung`. -/
theorem probezeit_baum_wie_modell (z : Zeitraum) (tat anordnung : Datum) (v : Verstoss) (rk om ent : Bool) (h : tat.lt ⟨2020, 1, 1⟩ = false) :
    (auswerten (lageZu z tat anordnung v rk om ent) baum).folge = nachschulung z tat v rk om ent ∧
    (auswerten (lageZu z tat anordnung v rk om ent) baum = .neu → nachAnordnung z anordnung = ⟨anordnung, anordnung.plusJahre 1⟩) ∧
    (auswerten (lageZu z tat anordnung v rk om ent) baum = .verlaengert → nachAnordnung z anordnung = ⟨z.von, z.bis.plusJahre 1⟩) := by
  simp only [nachschulung, h, lageZu, nachAnordnung, baum, alkoholTeil, schwerTeil, rechtskraftTeil, entzugSchwerTeil, entzugLeichtTeil, mandatTeil, handyTeil,
    nachschulungsBlatt, auswerten, fragProbezeit, fragAlkohol, fragSchwer, fragRechtskraft, fragEntzugSchwer, fragEntzugLeicht, fragMandat, fragHandy, fragAblauf]
  cases z.enthaelt tat <;> cases abs7Verletzt v <;> cases schwerVerstoss v <;> cases rk <;> cases ent <;> cases om <;> cases v == .handy <;> cases anordnung.le z.bis <;>
    simp [Blatt.folge]

/-- Am letzten Tag der Probezeit begangen, ein Jahr später angeordnet: neue Probezeit. -/
theorem baum_nach_ablauf :
    let z := probezeit ⟨2027, 1, 15⟩
    auswerten (lageZu z ⟨2030, 1, 15⟩ ⟨2031, 1, 10⟩ (.tempo .ortsgebiet 30 true) true false false) baum = .neu ∧
    auswerten (lageZu z ⟨2030, 1, 16⟩ ⟨2031, 1, 10⟩ (.tempo .ortsgebiet 30 true) true false false) baum = .keine := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem probezeit_jedes_blatt :
    [(⟨false, false, false, false, false, false, false, false⟩ : Lage), ⟨true, false, false, false, true, false, false, false⟩,
      ⟨true, false, true, false, false, false, false, false⟩, ⟨true, false, true, false, false, true, true, false⟩,
      ⟨true, false, true, false, false, true, false, false⟩, ⟨true, true, false, false, false, false, false, false⟩,
      ⟨true, true, false, false, false, false, false, true⟩].map (auswerten · baum) = [.keine, .entziehung, .abwarten, .vorab, .ungeklaert, .verlaengert, .neu] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .keine => "b-keine" | .entziehung => "b-entziehung" | .abwarten => "b-abwarten" | .vorab => "b-vorab" | .ungeklaert => "b-ungeklaert"
  | .verlaengert => "b-verlaengert" | .neu => "b-neu"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Probezeit4 `AustrianLawLean.FSG.Probezeit4.nachschulung, ris := risOderLeer "NOR40277333" }

def blaetter : List Blatt := [.keine, .entziehung, .abwarten, .vorab, .ungeklaert, .verlaengert, .neu]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Die verschiedenen Teilbäume mit Frage, jeder einmal (die letzte Frage steht zweimal im Baum). -/
def frageTeile : List Baum :=
  [baum, alkoholTeil, schwerTeil, rechtskraftTeil, entzugSchwerTeil, mandatTeil, handyTeil, entzugLeichtTeil, nachschulungsBlatt]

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
