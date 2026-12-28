import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSGGV.Anfaelle12

/-!
# Entscheidungsbaum ‚Ich hatte einen epileptischen Anfall: Wann darf ich wieder Auto fahren?‘

Der Baum folgt § 12a FSG-GV (`NOR40131385`) und gilt nur für die Gruppe 1 (Auto, Motorrad, Moped) und die Fassung seit 1. Oktober 2011. Er sagt nie ‚Sie dürfen fahren‘: Die Behörde ‚kann‘ erteilen oder belassen, und nur unter den genannten Bedingungen.
Die Stellungnahme wird zuerst gefragt, weil ohne sie kein Weg zu einer Erteilung führt.

## Befunde

* **Befund:** Jedes Blatt (möglich, noch nicht, ohne Stellungnahme nicht, offen) stimmt mit dem Ergebnis der Funktionen des Moduls `Anfaelle12` überein (`fsggv_anfall_baum_wie_modell`).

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
  | wartenJahr
  | wartenHalbJahr
  | offen
  deriving DecidableEq, Repr

/-- Je eine Antwort auf jede Frage des Baums. -/
structure Lage where
  stellungnahme : Bool
  beimAbsetzen : Bool
  fruehereBehandlung : Bool
  dreiMonateWirksam : Bool
  mehrOderEpilepsie : Bool
  nurSchlafOderOhneBewusstsein : Bool
  einJahrSeitErstem : Bool
  einJahrFrei : Bool
  halbesJahrFrei : Bool
  /-- Erkennbare, vermeidbare Ursache, die am Steuer unwahrscheinlich ist, oder vom Facharzt befürwortete Verkürzung. -/
  ausnahme : Bool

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

def fragStellung : Frage := ⟨"gutachten", "Liegt eine befürwortende\nfachärztliche Stellungnahme vor?", Lage.stellungnahme⟩
def fragAbsetzen : Frage := ⟨"absetzen", "Kam der Anfall, als Ihre Medikamente\ngeändert oder abgesetzt wurden?", Lage.beimAbsetzen⟩
def fragTherapie : Frage := ⟨"therapie", "Nehmen Sie wieder die Behandlung,\ndie vorher gewirkt hat?", Lage.fruehereBehandlung⟩
def fragDrei : Frage := ⟨"drei", "Wirkt sie, und seit dem Wiederbeginn\ndrei Monate ohne Anfall?", Lage.dreiMonateWirksam⟩
def fragMehr : Frage := ⟨"mehrere", "Mehr als ein Anfall, oder\nEpilepsie im EEG oder MRT?", Lage.mehrOderEpilepsie⟩
def fragSchlaf : Frage := ⟨"schlaf", "Nur im Schlaf, oder immer ohne Störung\nvon Bewusstsein und Handeln?", Lage.nurSchlafOderOhneBewusstsein⟩
def fragJahrErster : Frage := ⟨"beobachtet", "Dieses Muster ein Jahr seit dem\nersten Anfall beobachtet?", Lage.einJahrSeitErstem⟩
def fragJahr : Frage := ⟨"jahr", "Seit dem letzten Anfall\nein Jahr ohne Anfall?", Lage.einJahrFrei⟩
def fragHalb : Frage := ⟨"halb", "Seit dem Anfall sechs\nMonate ohne Anfall?", Lage.halbesJahrFrei⟩
def fragAusnahme : Frage := ⟨"ausnahme", "Ursache erkennbar, vermeidbar, am Steuer unwahrscheinlich?\nOder befürwortet der Facharzt weniger Zeit?", Lage.ausnahme⟩

def therapieTeil : Baum := .frage fragTherapie (.frage fragDrei (.blatt .moeglich) (.blatt .wartenTherapie)) (.blatt .offen)
def erstTeil : Baum := .frage fragHalb (.blatt .moeglich) (.frage fragAusnahme (.blatt .offen) (.blatt .wartenHalbJahr))
def schlafTeil : Baum := .frage fragJahrErster (.blatt .moeglich) (.blatt .wartenJahr)
def wachTeil : Baum := .frage fragJahr (.blatt .moeglich) (.blatt .wartenJahr)
def mehrTeil : Baum := .frage fragSchlaf schlafTeil wachTeil
def anfallTeil : Baum := .frage fragMehr mehrTeil erstTeil
def absetzenTeil : Baum := .frage fragAbsetzen therapieTeil anfallTeil

def baum : Baum := .frage fragStellung absetzenTeil (.blatt .ohneStellungnahme)

def Blatt.text : Blatt → String
  | .moeglich => "Möglich: Die Behörde kann erteilen oder\nbelassen. In den ersten fünf Jahren nach dem\nAnfall befristet (höchstens fünf Jahre), mit\nKontrollen und amtsärztlicher Nachuntersuchung.\nBis dahin nicht fahren."
  | .ohneStellungnahme => "Nein. Ohne befürwortende\nfachärztliche Stellungnahme nicht."
  | .wartenTherapie => "Noch nicht. Erst drei Monate\nmit wirksamer früherer Behandlung\nohne Anfall."
  | .wartenJahr => "Noch nicht. Erst ein\nvolles Jahr abwarten."
  | .wartenHalbJahr => "Noch nicht. Erst sechs Monate\nohne Anfall."
  | .offen => "Offen: Das entscheidet der Einzelfall.\nBis die Behörde entschieden hat,\nnicht fahren."

/-! ## Vergleich mit dem Modell -/

/-- Die Antwort, die ein Blatt gibt. -/
inductive Antwort where
  | moeglich
  | nochNicht
  | ohneStellungnahme
  | offen
  deriving DecidableEq, Repr

def Blatt.antwort : Blatt → Antwort
  | .moeglich => .moeglich
  | .ohneStellungnahme => .ohneStellungnahme
  | .wartenTherapie | .wartenJahr | .wartenHalbJahr => .nochNicht
  | .offen => .offen

/-- Die Lage als Aufruf der Funktionen des Moduls, mit Beispieltagen am 30. 6. 2027: `alt` liegt lang genug zurück, `neu` nicht. Ein einzelner Anfall ist nicht provoziert und ohne EEG- oder MRT-Befund; ‚Ausnahme‘ ist eine
    befürwortete Verkürzung. -/
def modell (v : Lage) : Ausgang :=
  let tag : Datum := ⟨2027, 6, 30⟩
  let alt : Datum := ⟨2026, 1, 10⟩
  let neu : Datum := ⟨2027, 6, 1⟩
  let st := Wertung.ofBool v.stellungnahme
  if v.beimAbsetzen then
    nachTherapieAbbruch .eins alt (if v.dreiMonateWirksam then alt else neu) tag st (Wertung.ofBool v.fruehereBehandlung) (Wertung.ofBool v.dreiMonateWirksam)
  else if v.mehrOderEpilepsie then
    if v.nurSchlafOderOhneBewusstsein then
      nurOhneBewusstsein 2 2 .nein (if v.einJahrSeitErstem then alt else neu) neu tag st .nein .nein
    else
      nachAnfall .eins .mehrereOderEpilepsie (if v.einJahrFrei then alt else neu) tag st .nein .nein .ja .ja .ja .ja
  else
    nachAnfall .eins .erstanfall (if v.halbesJahrFrei then alt else neu) tag st .nein (Wertung.ofBool v.ausnahme) .ja .ja .ja .ja

/-- Die Antwort des Modells: Ausschluss ohne Stellungnahme heißt ‚ohne Stellungnahme‘, sonst ‚noch nicht‘. -/
def modellAntwort (v : Lage) : Antwort :=
  match modell v with
  | .unterBedingungen _ => .moeglich
  | .offen => .offen
  | .nichtErteilbar => if v.stellungnahme then .nochNicht else .ohneStellungnahme

/-- **Satz:** Jedes Blatt gibt dieselbe Antwort wie die Funktionen des Moduls. -/
theorem fsggv_anfall_baum_wie_modell (a b c d e f g h i j : Bool) :
    (auswerten ⟨a, b, c, d, e, f, g, h, i, j⟩ baum).antwort = modellAntwort ⟨a, b, c, d, e, f, g, h, i, j⟩ := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;> cases i <;> cases j <;> rfl

/-- Ein einzelner Schlafanfall ohne Befund folgt denselben Fragen wie ein einzelner Anfall im Wachsein: Nach sechs Monaten ohne Anfall lässt auch Abs 4 die Erteilung zu. -/
theorem fsggv_anfall_schlaf_einzeln (halb ausnahme stellung : Bool) :
    (nurOhneBewusstsein 1 1 .nein (if halb then ⟨2026, 1, 10⟩ else ⟨2027, 6, 1⟩) (if halb then ⟨2026, 1, 10⟩ else ⟨2027, 6, 1⟩) ⟨2027, 6, 30⟩ (Wertung.ofBool stellung) .nein (Wertung.ofBool ausnahme))
      = nachAnfall .eins .erstanfall (if halb then ⟨2026, 1, 10⟩ else ⟨2027, 6, 1⟩) ⟨2027, 6, 30⟩ (Wertung.ofBool stellung) .nein (Wertung.ofBool ausnahme) .ja .ja .ja .ja := by
  cases halb <;> cases ausnahme <;> cases stellung <;> rfl

theorem fsggv_anfall_jedes_blatt :
    [(⟨true, false, false, false, false, false, false, false, true, false⟩ : Lage), ⟨false, false, false, false, false, false, false, false, true, false⟩,
      ⟨true, true, true, false, false, false, false, false, false, false⟩, ⟨true, false, false, false, true, false, false, false, false, false⟩,
      ⟨true, false, false, false, false, false, false, false, false, false⟩, ⟨true, false, false, false, false, false, false, false, false, true⟩].map (auswerten · baum)
      = [.moeglich, .ohneStellungnahme, .wartenTherapie, .wartenJahr, .wartenHalbJahr, .offen] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .moeglich => "b-moeglich" | .ohneStellungnahme => "b-ohne" | .wartenTherapie => "b-therapie"
  | .wartenJahr => "b-jahr" | .wartenHalbJahr => "b-halb" | .offen => "b-offen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSGGV.Anfaelle12 `AustrianLawLean.FSGGV.Anfaelle12.nachAnfall, ris := risOderLeer "NOR40131385" }

def blaetter : List Blatt := [.moeglich, .ohneStellungnahme, .wartenTherapie, .wartenJahr, .wartenHalbJahr, .offen]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "gutachten" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def frageTeile : List Baum := [baum, absetzenTeil, therapieTeil, .frage fragDrei (.blatt .moeglich) (.blatt .wartenTherapie), anfallTeil, mehrTeil, schlafTeil, wachTeil, erstTeil,
  .frage fragAusnahme (.blatt .offen) (.blatt .wartenHalbJahr)]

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

theorem fsggv_anfall_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gutachten"] := by decide +kernel

theorem fsggv_anfall_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fsggv_anfall_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

theorem fsggv_anfall_ein_ja : blaetter.filter (fun b => decide (b.antwort = .moeglich)) = [.moeglich] := by decide

end AustrianLawLean.FSGGV.DiagrammAnfall
