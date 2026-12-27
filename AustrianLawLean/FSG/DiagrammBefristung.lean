import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.Gesundheit8

/-!
# Entscheidungsbaum ‚Meine Befristung läuft ab: Darf ich weiterfahren?‘

Der Baum folgt § 8 Abs 5 FSG (`NOR40277336`). Er stimmt nach dem Ablauf der Befristung mit `FSG.Gesundheit8.weiterfahrRecht` überein (`befristung_baum_wie_modell`).

## Befunde

* **Ein Antrag am Tag nach dem Ablauf ist zu spät**, auch wenn die Behörde die Verspätung mitverursacht hat (`befristung_jedes_blatt`).

## Nicht modelliert

* Ein abweisender Bescheid, der erst am Tag der Fahrt erlassen wird: Dann ist offen, ob die Fahrt davor lag.
* Ein gesundheitliches Fahrverbot nach § 58 StVO und das Fahren im Ausland: Sie stehen unter dem Bild.
* Ob die Regel auch bei der gesetzlichen Befristung der Klassen C und D gilt (siehe Spannungen in `FSG/Gesundheit8`); unter dem Bild steht ein Hinweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 5 FSG als Entscheidungsbaum | `befristung_baum_wie_modell`, `befristung_jedes_blatt`, `befristung_antwort_hat_pfeil`, `befristung_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammBefristung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.FSG.Gesundheit8

/-- Die Ergebnisse. -/
inductive Blatt where
  | giltNoch
  | zuSpaetBeantragt
  | abgewiesen
  | dreiMonateVorbei
  | verschuldet
  | nichtHierNichtSo
  | weiter
  deriving DecidableEq, Repr

/-- Die Antworten auf die Fragen. -/
structure Lage where
  abgelaufen : Bool
  rechtzeitig : Bool
  abgewiesen : Bool
  dreiMonateVorbei : Bool
  ohneVerschulden : Bool
  inlandKlasseNichtEntzogen : Bool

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

def fragAbgelaufen : Frage := ⟨"abgelaufen", "Ist Ihre Befristung\nschon abgelaufen?", Lage.abgelaufen⟩
def fragRechtzeitig : Frage := ⟨"rechtzeitig", "Haben Sie die Verlängerung\nnoch vor dem Ablauf beantragt?", Lage.rechtzeitig⟩
def fragAbgewiesen : Frage := ⟨"abgewiesen", "Hat die Behörde Ihren Antrag\nschon mit Bescheid abgewiesen?", Lage.abgewiesen⟩
def fragDreiMonate : Frage := ⟨"monate", "Sind seit dem Ablauf\nmehr als drei Monate vergangen?", Lage.dreiMonateVorbei⟩
def fragVerschulden : Frage := ⟨"verschulden", "War die Verspätung\nohne Ihre Schuld?", Lage.ohneVerschulden⟩
def fragOrt : Frage := ⟨"ort", "Fahren Sie in Österreich, in Ihrer\nbisherigen Klasse, und wurde Ihnen\ndie Berechtigung nicht entzogen?", Lage.inlandKlasseNichtEntzogen⟩

def ortTeil : Baum := .frage fragOrt (.blatt .weiter) (.blatt .nichtHierNichtSo)
def verschuldenTeil : Baum := .frage fragVerschulden ortTeil (.blatt .verschuldet)
def monateTeil : Baum := .frage fragDreiMonate (.blatt .dreiMonateVorbei) verschuldenTeil
def abgewiesenTeil : Baum := .frage fragAbgewiesen (.blatt .abgewiesen) monateTeil
def rechtzeitigTeil : Baum := .frage fragRechtzeitig abgewiesenTeil (.blatt .zuSpaetBeantragt)

def baum : Baum := .frage fragAbgelaufen rechtzeitigTeil (.blatt .giltNoch)

def Blatt.text : Blatt → String
  | .giltNoch => "Ja. Bis zum letzten Tag der\nBefristung gilt Ihre Lenkberechtigung,\nsolange sie Ihnen nicht entzogen wird."
  | .zuSpaetBeantragt => "Nein. Ohne Antrag vor dem Ablauf\ngibt es kein Weiterfahren."
  | .abgewiesen => "Nein. Mit dem abweisenden Bescheid\nendet die Berechtigung."
  | .dreiMonateVorbei => "Nein. Länger als drei Monate\nnach dem Ablauf geht es nicht."
  | .verschuldet => "Nein. Sie dürfen nur weiterfahren,\nwenn die Verspätung nicht\nan Ihnen liegt."
  | .nichtHierNichtSo => "Nein. Die Berechtigung gilt nur in\nÖsterreich, in Ihrer Klasse und\nnicht nach einer Entziehung."
  | .weiter => "Ja. Nehmen Sie die Bestätigung\nder Behörde über Ihren Antrag mit."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten, die aus den Daten folgen. -/
def lageZu (ende antrag tag : Datum) (ohneVerschulden inland klasse entzogen : Bool) (abweisung : Option Datum) : Lage :=
  ⟨Datum.lt ende tag, Datum.le antrag ende, abweisung.any (fun b => Datum.lt b tag), !Datum.le tag (Datum.plusMonate ende 3), ohneVerschulden,
    inland && klasse && !entzogen⟩

/-- **Satz:** Nach dem Ablauf sagt der Baum genau dann „weiter“, wenn das Modell die Berechtigung bejaht, und sonst verneint sie auch das Modell; ein Bescheid vom Tag der Fahrt ist ausgenommen. -/
theorem befristung_baum_wie_modell (ende antrag tag : Datum) (ov inland klasse entzogen : Bool) (abweisung : Option Datum)
    (hb : ∀ b, abweisung = some b → (b == tag) = false) (h : Datum.lt ende tag = true) :
    weiterfahrRecht ende antrag tag (ofBool ov) inland klasse entzogen abweisung =
      ofBool (auswerten (lageZu ende antrag tag ov inland klasse entzogen abweisung) baum == .weiter) := by
  have hbesteht : besteht abweisung tag = ofBool (!abweisung.any (fun b => Datum.lt b tag)) := by
    cases abweisung with
    | none => rfl
    | some b =>
      cases hlt : Datum.lt b tag <;> simp [besteht, hlt, hb b rfl, ofBool]
  simp only [weiterfahrRecht, FSG.Gutachten.weiterlenken, hbesteht, lageZu, h, baum, rechtzeitigTeil, abgewiesenTeil, monateTeil, verschuldenTeil, ortTeil,
    auswerten, fragAbgelaufen, fragRechtzeitig, fragAbgewiesen, fragDreiMonate, fragVerschulden, fragOrt]
  cases abweisung.any (fun b => Datum.lt b tag) <;> cases Datum.le antrag ende <;> cases Datum.le tag (Datum.plusMonate ende 3) <;> cases ov <;> cases inland <;>
    cases klasse <;> cases entzogen <;> rfl

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem befristung_jedes_blatt :
    [(⟨false, false, false, false, false, false⟩ : Lage), ⟨true, false, false, false, true, true⟩, ⟨true, true, true, false, true, true⟩,
      ⟨true, true, false, true, true, true⟩, ⟨true, true, false, false, false, true⟩, ⟨true, true, false, false, true, false⟩,
      ⟨true, true, false, false, true, true⟩].map (auswerten · baum)
      = [.giltNoch, .zuSpaetBeantragt, .abgewiesen, .dreiMonateVorbei, .verschuldet, .nichtHierNichtSo, .weiter] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .giltNoch => "b-gilt" | .zuSpaetBeantragt => "b-spaet" | .abgewiesen => "b-abgewiesen" | .dreiMonateVorbei => "b-monate"
  | .verschuldet => "b-verschuldet" | .nichtHierNichtSo => "b-ort" | .weiter => "b-weiter"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Gesundheit8 `AustrianLawLean.FSG.Gesundheit8.weiterfahrRecht, ris := risOderLeer "NOR40277336" }

def blaetter : List Blatt := [.giltNoch, .zuSpaetBeantragt, .abgewiesen, .dreiMonateVorbei, .verschuldet, .nichtHierNichtSo, .weiter]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def frageTeile : List Baum := [baum, rechtzeitigTeil, abgewiesenTeil, monateTeil, verschuldenTeil, ortTeil]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "abgelaufen" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Meine Befristung läuft ab: Darf ich weiterfahren?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem befristung_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem befristung_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["abgelaufen"] := by decide +kernel

theorem befristung_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem befristung_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.FSG.DiagrammBefristung
