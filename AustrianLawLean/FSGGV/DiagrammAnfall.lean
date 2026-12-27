import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSGGV.Anfaelle12

/-!
# Entscheidungsbaum ‚Ich hatte einen epileptischen Anfall: Wann darf ich wieder Auto fahren?‘

Der Baum folgt § 12a FSG-GV (`NOR40131385`) und gilt nur für die Gruppe 1 (Auto, Motorrad, Moped) und die Fassung seit 1. Oktober 2011. Er sagt nie ‚Sie dürfen fahren‘: Die Behörde ‚kann‘ erteilen oder belassen, und nur unter den genannten Bedingungen.

## Befunde

* **Befund:** Ein Blatt ‚möglich‘ erreicht man genau dann, wenn das Modell eine Erteilung unter Bedingungen ergibt (`fsggv_anfall_baum_wie_modell`).

## Nicht modelliert

* Die Gruppe 2 (Lkw, Bus), der Anfall vor Oktober 2011 und die Gesundheitsstörung ohne Anfall (§ 12a Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12a FSG-GV als Entscheidungsbaum (Anfall, Gruppe 1) | `fsggv_anfall_baum_wie_modell`, `fsggv_anfall_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.FSGGV.DiagrammAnfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSGGV.Zucker (Ausgang)
open AustrianLawLean.FSGGV.Anfaelle12

inductive Blatt where
  | moeglich
  | ohneStellungnahme
  | wartenTherapie
  | wartenSchlaf
  | wartenJahr
  | wartenHalbJahr
  | vielleichtFrueher
  deriving DecidableEq, Repr

structure Lage where
  beimAbsetzen : Bool
  behandlungWirksam : Bool
  dreiMonate : Bool
  nurSchlafOderOhneBewusstsein : Bool
  einJahrSeitErstem : Bool
  einziger : Bool
  mehrOderEpilepsie : Bool
  einJahrFrei : Bool
  halbesJahrFrei : Bool
  /-- Erkennbare, vermeidbare Ursache oder vom Facharzt befürwortete Verkürzung. -/
  ausnahme : Bool
  stellungnahme : Bool

structure Frage where
  id : String
  text : String
  wert : Lage → Bool

inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

def Baum.kind (ja : Bool) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => if ja then j else n

def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => if f.wert v then auswerten v j else auswerten v n

def fragAbsetzen : Frage := ⟨"absetzen", "Kam der Anfall, als Ihre Medikamente\ngeändert oder abgesetzt wurden?", Lage.beimAbsetzen⟩
def fragTherapie : Frage := ⟨"therapie", "Nehmen Sie die frühere Behandlung\nwieder, und wirkt sie?", Lage.behandlungWirksam⟩
def fragDrei : Frage := ⟨"drei", "Seither drei Monate\nohne Anfall?", Lage.dreiMonate⟩
def fragSchlaf : Frage := ⟨"schlaf", "Nur im Schlaf, oder immer ohne Störung\nvon Bewusstsein und Handeln?", Lage.nurSchlafOderOhneBewusstsein⟩
def fragJahrErster : Frage := ⟨"beobachtet", "Dieses Muster ein Jahr seit dem\nersten Anfall beobachtet?", Lage.einJahrSeitErstem⟩
def fragEinziger : Frage := ⟨"einziger", "War es bisher\nnur ein Anfall?", Lage.einziger⟩
def fragMehr : Frage := ⟨"mehrere", "Mehr als ein Anfall, oder\nEpilepsie festgestellt?", Lage.mehrOderEpilepsie⟩
def fragJahr : Frage := ⟨"jahr", "Seit dem letzten Anfall\nein Jahr ohne Anfall?", Lage.einJahrFrei⟩
def fragHalb : Frage := ⟨"halb", "Seit dem Anfall sechs\nMonate ohne Anfall?", Lage.halbesJahrFrei⟩
def fragAusnahme : Frage := ⟨"ausnahme", "Vermeidbare Ursache erkennbar, oder\nbefürwortet der Facharzt weniger Zeit?", Lage.ausnahme⟩
def fragStellung : Frage := ⟨"gutachten", "Liegt eine befürwortende\nfachärztliche Stellungnahme vor?", Lage.stellungnahme⟩

def stellungTeil : Baum := .frage fragStellung (.blatt .moeglich) (.blatt .ohneStellungnahme)
def therapieTeil : Baum := .frage fragTherapie (.frage fragDrei stellungTeil (.blatt .wartenTherapie)) (.blatt .wartenTherapie)
def erstTeil : Baum := .frage fragHalb stellungTeil (.frage fragAusnahme (.blatt .vielleichtFrueher) (.blatt .wartenHalbJahr))
def mehrTeil : Baum := .frage fragJahr stellungTeil (.blatt .wartenJahr)
def schlafTeil : Baum := .frage fragJahrErster stellungTeil (.frage fragEinziger erstTeil (.blatt .wartenSchlaf))
def anfallTeil : Baum := .frage fragMehr mehrTeil erstTeil
def artTeil : Baum := .frage fragSchlaf schlafTeil anfallTeil

def baum : Baum := .frage fragAbsetzen therapieTeil artTeil

def Blatt.text : Blatt → String
  | .moeglich => "Möglich: Die Behörde kann erteilen\noder belassen, höchstens fünf Jahre,\nmit Kontrollen. Bis dahin nicht fahren."
  | .ohneStellungnahme => "Nein. Ohne befürwortende\nfachärztliche Stellungnahme nicht."
  | .wartenTherapie => "Noch nicht. Erst wieder wirksam\nbehandeln und drei Monate ohne Anfall."
  | .wartenSchlaf => "Noch nicht. Erst ein Jahr\nBeobachtung seit dem ersten Anfall."
  | .wartenJahr => "Noch nicht. Erst ein Jahr\nohne Anfall."
  | .wartenHalbJahr => "Noch nicht. Erst sechs Monate\nohne Anfall."
  | .vielleichtFrueher => "Offen: Früher ist möglich, aber nur\nwenn die Behörde zustimmt.\nBis dahin nicht fahren."

def Blatt.istJa : Blatt → Bool
  | .moeglich => true
  | _ => false

/-! ## Vergleich mit dem Modell -/

/-- Die Lage als Aufruf des Modells mit Beispieldaten am 30. 6. 2027: Die Fragen nach der Zeit legen fest, ob Beginn oder letzter Anfall lang genug zurückliegen. -/
def modell (v : Lage) : Ausgang :=
  let tag : Datum := ⟨2027, 6, 30⟩
  let alt : Datum := ⟨2026, 1, 10⟩
  let neu : Datum := ⟨2027, 6, 1⟩
  let st := Wertung.ofBool v.stellungnahme
  let aus := Wertung.ofBool v.ausnahme
  if v.beimAbsetzen then
    nachTherapieAbbruch .eins alt (if v.dreiMonate then alt else neu) tag st (Wertung.ofBool v.behandlungWirksam)
  else if v.nurSchlafOderOhneBewusstsein then
    nurOhneBewusstsein v.einziger (if v.einJahrSeitErstem then alt else neu) (if v.halbesJahrFrei then ⟨2026, 12, 1⟩ else neu) tag st aus .nein
  else
    nachAnfall .eins (if v.mehrOderEpilepsie then .mehrereOderEpilepsie else .erstanfall)
      (if (if v.mehrOderEpilepsie then v.einJahrFrei else v.halbesJahrFrei) then ⟨2026, 1, 10⟩ else neu) tag st aus .nein .ja .ja .ja .ja

def istBedingt : Ausgang → Bool
  | .unterBedingungen _ => true
  | _ => false

/-- **Satz:** Der Baum führt genau dann zu ‚möglich‘, wenn das Modell eine Erteilung unter Bedingungen ergibt. -/
theorem fsggv_anfall_baum_wie_modell (a b c d e f g h i j k : Bool) :
    (auswerten ⟨a, b, c, d, e, f, g, h, i, j, k⟩ baum).istJa = istBedingt (modell ⟨a, b, c, d, e, f, g, h, i, j, k⟩) := by
  cases a
  all_goals (cases d <;> cases k)
  all_goals (cases b <;> cases c <;> cases e <;> cases f <;> cases g <;> cases h <;> cases i <;> cases j <;> rfl)

theorem fsggv_anfall_jedes_blatt :
    [(⟨false, false, false, false, false, false, false, false, true, false, true⟩ : Lage), ⟨false, false, false, false, false, false, false, false, true, false, false⟩,
      ⟨true, false, false, false, false, false, false, false, false, false, true⟩, ⟨false, false, false, true, false, false, false, false, false, false, true⟩,
      ⟨false, false, false, false, false, false, true, false, false, false, true⟩, ⟨false, false, false, false, false, false, false, false, false, false, true⟩,
      ⟨false, false, false, false, false, false, false, false, false, true, true⟩].map (auswerten · baum)
      = [.moeglich, .ohneStellungnahme, .wartenTherapie, .wartenSchlaf, .wartenJahr, .wartenHalbJahr, .vielleichtFrueher] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .moeglich => "b-moeglich" | .ohneStellungnahme => "b-ohne" | .wartenTherapie => "b-therapie" | .wartenSchlaf => "b-schlaf"
  | .wartenJahr => "b-jahr" | .wartenHalbJahr => "b-halb" | .vielleichtFrueher => "b-frueher"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSGGV.Anfaelle12 `AustrianLawLean.FSGGV.Anfaelle12.nachAnfall, ris := risOderLeer "NOR40131385" }

def blaetter : List Blatt := [.moeglich, .ohneStellungnahme, .wartenTherapie, .wartenSchlaf, .wartenJahr, .wartenHalbJahr, .vielleichtFrueher]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "absetzen" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def frageTeile : List Baum := [baum, therapieTeil, .frage fragDrei stellungTeil (.blatt .wartenTherapie), artTeil, schlafTeil,
  .frage fragEinziger erstTeil (.blatt .wartenSchlaf), anfallTeil, mehrTeil, erstTeil, .frage fragAusnahme (.blatt .vielleichtFrueher) (.blatt .wartenHalbJahr), stellungTeil]

def diagramm : Diagramm where
  titel := "Ich hatte einen epileptischen Anfall: Wann darf ich wieder Auto fahren?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

theorem fsggv_anfall_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem fsggv_anfall_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["absetzen"] := by decide +kernel

theorem fsggv_anfall_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fsggv_anfall_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

theorem fsggv_anfall_ein_ja : blaetter.filter Blatt.istJa = [.moeglich] := by decide

end AustrianLawLean.FSGGV.DiagrammAnfall
