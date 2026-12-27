import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.EntziehungEnde27

/-!
# Entscheidungsbaum ‚Mein Führerschein ist weg: Wann bekomme ich ihn zurück?‘

Der Baum folgt § 24 Abs 3 und 3a, §§ 25 Abs 2, 27 und 28 (`NOR40277349`, `NOR40277413`, `NOR40030477`) und § 30 (`NOR40216165`). Ein ‚Ja‘ gibt er nur, wo `FSG/EntziehungEnde27` den Führerschein ausfolgt und er ausgefolgt ist (`fsg_baum_ja_nur_ausgefolgt`).
Er gilt für die Rechtslage seit dem 1. September 2026. Bei Entzug wegen Krankheit zählt die tatsächliche Dauer (eigener Zweig).

## Befunde

* **Ein ‚Ja‘** setzt voraus: Dauer abgelaufen, alle Anordnungen erledigt (auch Coaching und neue Prüfung), höchstens 18 Monate, Führerschein ausgefolgt (`fsg_baum_ja_nur_ausgefolgt`).

## Nicht modelliert

* Ausländische Führerscheine (ein Ergebnis für alle), Rechtsmittel (sie stehen unter dem Bild) und weitere Entziehungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 27, 28, 30 FSG als Entscheidungsbaum (Führerschein zurück) | `fsg_baum_wie_ausfolgung`, `fsg_baum_ja_nur_ausgefolgt`, `fsg_zurueck_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammFuehrerscheinZurueck

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.EntziehungEnde27

inductive Blatt where
  | ausland
  | laeuft
  | anordnungOffen
  | erloschen
  | unklar
  | antrag
  | ja
  deriving DecidableEq, Repr

structure Lage where
  auslaendisch : Bool
  /-- Entzug wegen mangelnder Gesundheit und erst nach mehr als 18 Monaten wieder geeignet. -/
  krankUeber18 : Bool
  dauerAbgelaufen : Bool
  alleErledigt : Bool
  festgesetztUeber18 : Bool
  verlaengertUeber18 : Bool
  /-- Entzug wegen Krankheit, aber der Tag des Wiedererlangens der Eignung steht nicht fest. -/
  zeitpunktUnklar : Bool
  ausgefolgt : Bool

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

def fragAusland : Frage := ⟨"ausland", "Ist es ein\nausländischer Führerschein?", Lage.auslaendisch⟩
def fragKrank : Frage := ⟨"krank", "Wegen Krankheit entzogen und erst\nnach mehr als 18 Monaten\nwieder geeignet?", Lage.krankUeber18⟩
def fragDauer : Frage := ⟨"dauer", "Ist die Dauer vorbei\n(bei Krankheit: wieder geeignet)?", Lage.dauerAbgelaufen⟩
def fragErledigt : Frage := ⟨"erledigt", "Alles Angeordnete erledigt\n(Nachschulung, Coaching, Gutachten,\nStellungnahme, Prüfung)?", Lage.alleErledigt⟩
def fragLang : Frage := ⟨"lang", "War die festgesetzte Dauer\nlänger als 18 Monate?", Lage.festgesetztUeber18⟩
def fragVerlaengert : Frage := ⟨"spaet", "Länger als 18 Monate durch späte\nErledigung, oder steht bei Krankheit\nder Tag nicht fest?", fun v => v.verlaengertUeber18 || v.zeitpunktUnklar⟩
def fragZurueck : Frage := ⟨"zurueck", "Haben Sie den Führerschein\nschon wieder bekommen?", Lage.ausgefolgt⟩

def zurueckTeil : Baum := .frage fragZurueck (.blatt .ja) (.blatt .antrag)
def verlaengertTeil : Baum := .frage fragVerlaengert (.blatt .unklar) zurueckTeil
def langTeil : Baum := .frage fragLang (.blatt .erloschen) verlaengertTeil
def erledigtTeil : Baum := .frage fragErledigt langTeil (.blatt .anordnungOffen)
def dauerTeil : Baum := .frage fragDauer erledigtTeil (.blatt .laeuft)

def krankTeil : Baum := .frage fragKrank (.blatt .erloschen) dauerTeil

def baum : Baum := .frage fragAusland (.blatt .ausland) krankTeil

def Blatt.text : Blatt → String
  | .ausland => "Ohne Wohnsitz hier: Lenkverbot, der Schein\nbleibt bis Fristende oder Ausreise dort.\nMit Wohnsitz: danach ein österreichischer."
  | .laeuft => "Noch nicht. Bis dahin\ndürfen Sie nicht fahren."
  | .anordnungOffen => "Nein. Erst muss alles\nAngeordnete erledigt sein."
  | .erloschen => "Gar nicht: Die Berechtigung ist\nerloschen. Neu erteilen lassen."
  | .unklar => "Nicht sicher. Fragen Sie die\nBehörde; fahren Sie bis dahin nicht."
  | .antrag => "Stellen Sie den Antrag. Bis Sie\nihn haben, dürfen Sie nicht fahren."
  | .ja => "Ja, wenn sonst nichts entgegensteht\n(etwa Befristung oder Auflage)."

def Blatt.istJa : Blatt → Bool
  | .ja => true
  | _ => false

/-! ## Vergleich mit dem Modell -/

/-- Die Lage als Stand der Ausfolgung: Dauer vorbei nur, wenn auch die Anordnungen erledigt sind, oder wenn die Eignung erst nach mehr als 18 Monaten wieder da war. Über 18 Monate nach `dauerUeber18` und `dauerUeber18Gesundheit`. Ein Antrag gilt als gestellt, keine weitere Entziehung. -/
def standAus (v : Lage) : Stand :=
  ⟨v.krankUeber18 || (v.dauerAbgelaufen && v.alleErledigt),
    if v.krankUeber18 || v.festgesetztUeber18 then .ja else if v.verlaengertUeber18 || v.zeitpunktUnklar then .offen else .nein,
    true, v.alleErledigt, v.alleErledigt, false⟩

/-- **Satz:** Bei österreichischem Führerschein führt ein Ja oder ein Antrag im Baum genau dorthin, wo das Modell ausfolgt, und ein Erlöschen nur dorthin, wo das Modell das Erlöschen sagt. -/
theorem fsg_baum_wie_ausfolgung (a k b c d e u f : Bool) (h : a = false) :
    ((auswerten ⟨a, k, b, c, d, e, u, f⟩ baum = .ja ∨ auswerten ⟨a, k, b, c, d, e, u, f⟩ baum = .antrag) ↔ ausfolgung ⟨2026, 9, 1⟩ (standAus ⟨a, k, b, c, d, e, u, f⟩) = .auszufolgen) ∧
    (auswerten ⟨a, k, b, c, d, e, u, f⟩ baum = .erloschen ↔ ausfolgung ⟨2026, 9, 1⟩ (standAus ⟨a, k, b, c, d, e, u, f⟩) = .erloschen) := by
  subst h
  cases k <;> cases b <;> cases c <;> cases d <;> cases e <;> cases u <;> cases f <;> decide

/-- **Satz:** Ein ‚Ja‘ gibt es nur, wenn der Führerschein ausgefolgt ist. -/
theorem fsg_baum_ja_nur_ausgefolgt (v : Lage) (h : (auswerten v baum).istJa = true) : v.ausgefolgt = true ∧ v.auslaendisch = false ∧ v.krankUeber18 = false ∧ v.alleErledigt = true ∧ v.dauerAbgelaufen = true := by
  cases v with
  | mk a k b c d e u f => revert h; cases a <;> cases k <;> cases b <;> cases c <;> cases d <;> cases e <;> cases u <;> cases f <;> decide

theorem fsg_zurueck_jedes_blatt :
    [(⟨true, false, false, false, false, false, false, false⟩ : Lage), ⟨false, true, false, false, false, false, false, false⟩, ⟨false, false, false, false, false, false, false, false⟩,
      ⟨false, false, true, false, false, false, false, false⟩, ⟨false, false, true, true, true, false, false, false⟩, ⟨false, false, true, true, false, true, false, false⟩,
      ⟨false, false, true, true, false, false, true, false⟩, ⟨false, false, true, true, false, false, false, false⟩, ⟨false, false, true, true, false, false, false, true⟩].map (auswerten · baum)
      = [.ausland, .erloschen, .laeuft, .anordnungOffen, .erloschen, .unklar, .unklar, .antrag, .ja] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .ausland => "b-ausland" | .laeuft => "b-laeuft" | .anordnungOffen => "b-offen" | .erloschen => "b-erloschen" | .unklar => "b-unklar" | .antrag => "b-antrag" | .ja => "b-ja"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knotenEnde (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.EntziehungEnde27 `AustrianLawLean.FSG.EntziehungEnde27.ausfolgung, ris := risOderLeer "NOR40030477" }

def knotenAusland (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.EntziehungAusland30 `AustrianLawLean.FSG.EntziehungAusland30.massnahme, ris := risOderLeer "NOR40216165" }

def knotenAnordnung (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Massnahmen24 `AustrianLawLean.FSG.Massnahmen24.laeuftNoch, ris := risOderLeer "NOR40277349" }

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  if id == "ausland" || id == "b-ausland" then knotenAusland id beschriftung art
  else if id == "erledigt" || id == "b-offen" then knotenAnordnung id beschriftung art
  else knotenEnde id beschriftung art

def blaetter : List Blatt := [.ausland, .laeuft, .anordnungOffen, .erloschen, .unklar, .antrag, .ja]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def frageTeile : List Baum := [baum, krankTeil, dauerTeil, erledigtTeil, langTeil, verlaengertTeil, zurueckTeil]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "ausland" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Mein Führerschein ist weg: Wann bekomme ich ihn zurück?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

theorem fsg_zurueck_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem fsg_zurueck_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausland"] := by decide +kernel

theorem fsg_zurueck_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fsg_zurueck_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

theorem fsg_baum_ein_ja : blaetter.filter Blatt.istJa = [.ja] := by decide

/-- Jeder Knoten führt zum passenden Paragrafen: § 30 beim ausländischen Führerschein, § 24 bei den Anordnungen, sonst § 28. -/
theorem fsg_zurueck_belege :
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40216165").map (·.id) = ["ausland", "b-ausland"] ∧
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40277349").map (·.id) = ["erledigt", "b-offen"] ∧
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40030477").length = 10 := by
  decide +kernel

end AustrianLawLean.FSG.DiagrammFuehrerscheinZurueck
