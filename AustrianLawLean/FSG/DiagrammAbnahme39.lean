import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.VorlaeufigeAbnahme39
import AustrianLawLean.FSG.Strafen37

/-!
# Entscheidungsbaum ‚Die Polizei hat mir den Führerschein abgenommen: Was jetzt?‘

Der Baum folgt § 39 FSG (`NOR40277418`) und § 37 Abs 3 und 4 (`NOR40277417`). Nach den drei Tagen übermittelt die Behörde am Ort der Abnahme den Führerschein an die Wohnsitzbehörde (§ 39 Abs 4). Er sagt an keiner Stelle, dass man fahren darf, solange man den Führerschein nicht zurückhat (`abnahme_baum_nie_fahren`); jedes Ergebnis steht in
`FSG/VorlaeufigeAbnahme39` und `FSG/Strafen37` (`abnahme_baum_ergebnisse`). Er gilt für eine Abnahme seit dem 1. September 2026.

## Befunde

* **Bis zur Ausfolgung darf man nicht fahren,** auch nach den drei Tagen und ohne Verfahren (`abnahme_baum_ergebnisse`).

## Nicht modelliert

* Mopedausweis: Ob Abs 3 und die Mindeststrafe von 363 Euro auch für ihn gelten, ist offen; der Baum spricht vom Führerschein. Entziehung, Nachschulung und die Alkoholstrafen stehen in anderen Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 39 FSG als Entscheidungsbaum (Führerschein vorläufig abgenommen) | `abnahme_baum_ergebnisse`, `abnahme_baum_nie_fahren`, `abnahme_jedes_blatt`, `abnahme_antwort_hat_pfeil`, `abnahme_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammAbnahme39

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.FSG.VorlaeufigeAbnahme39

/-- Die Ergebnisse. -/
inductive Blatt where
  /-- Die Lenkberechtigung war schon vollstreckbar entzogen. -/
  | entzogen
  /-- Erregung oder Übermüdung, rechtzeitig erholt. -/
  | zurueck
  /-- Erst am übernächsten Tag erholt: ob Abs 2 greift, ist offen. -/
  | nachfragen
  /-- Ein Entziehungsverfahren läuft. -/
  | verfahren
  /-- Antrag binnen der drei Tage. -/
  | antrag
  /-- Antrag danach. -/
  | spaeter
  deriving DecidableEq, Repr

/-- Die Antworten auf die Fragen. -/
structure Lage where
  entzogen : Bool
  erschoepfung : Bool
  erholt : Bool
  uebernaechst : Bool
  verfahren : Bool
  binnenFrist : Bool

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

def fragEntzogen : Frage := ⟨"entzogen", "War Ihnen die Lenkberechtigung\nschon vorher mit Bescheid\nvollstreckbar entzogen\nworden?", Lage.entzogen⟩
def fragErschoepfung : Frage := ⟨"erschoepfung", "Wurde er nur wegen Übermüdung\noder Erregung abgenommen (nicht\nauch wegen Alkohol oder Tempo)?", Lage.erschoepfung⟩
def fragErholt : Frage := ⟨"erholt", "Waren Sie am selben oder\nnächsten Tag wieder voll\nfahrtüchtig?", Lage.erholt⟩
def fragUebernaechst : Frage := ⟨"uebernaechst", "Waren Sie erst am übernächsten\nTag wieder voll fahrtüchtig?", Lage.uebernaechst⟩
def fragVerfahren : Frage := ⟨"verfahren", "Ist ein Entziehungsverfahren\neingeleitet?", Lage.verfahren⟩
def fragFrist : Frage := ⟨"frist", "Sind seit dem Tag der Abnahme\nhöchstens zwei Tage vergangen?", Lage.binnenFrist⟩

def fristTeil : Baum := .frage fragFrist (.blatt .antrag) (.blatt .spaeter)
def verfahrenTeil : Baum := .frage fragVerfahren (.blatt .verfahren) fristTeil
def uebernaechstTeil : Baum := .frage fragUebernaechst (.blatt .nachfragen) verfahrenTeil
def erholtTeil : Baum := .frage fragErholt (.blatt .zurueck) uebernaechstTeil
def erschoepfungTeil : Baum := .frage fragErschoepfung erholtTeil verfahrenTeil
def baum : Baum := .frage fragEntzogen (.blatt .entzogen) erschoepfungTeil

def Blatt.text : Blatt → String
  | .entzogen => "Nicht fahren: sonst mindestens\n726 Euro Geldstrafe. Den\nSchein bekommen Sie jetzt\nnicht zurück."
  | .zurueck => "Er ist Ihnen zurückzugeben.\nBis dahin nicht fahren."
  | .nachfragen => "Ob er zurückzugeben ist,\nist offen. Fragen Sie nach.\nBis dahin nicht fahren."
  | .verfahren => "Keine Rückgabe auf Antrag.\nNicht fahren: beim Führerschein\nsonst mindestens 363 Euro."
  | .antrag => "Beantragen bei der Behörde am\nOrt der Abnahme. Sie muss ihn\ngeben, außer sie leitet ein\nVerfahren ein. Nicht fahren,\nbis Sie ihn zurückhaben."
  | .spaeter => "Antrag noch möglich; nach drei\nTagen bei der Behörde am\nWohnsitz. Nicht fahren, bis Sie\nihn zurückhaben."

/-! ## Vergleich mit dem Modell -/

private def abnahme : Datum := ⟨2026, 12, 1⟩

private def kal : AustrianLawLean.AVG.Fristen.Kalender := AustrianLawLean.AVG.Fristen.kalender2026

/-- **Satz:** Jedes Ergebnis stimmt mit den Funktionen überein. -/
theorem abnahme_baum_ergebnisse :
    (abnahmeWegenEntzug true true abnahme = .pflicht ∧ FSG.Strafen37.strafrahmen .trotzEntziehung abnahme = .geld 726 2180 6 ∧
      ausfolgungAufAntrag kal abnahme ⟨2026, 12, 3⟩ .nein true = .nichtAusfolgen) ∧
    (zurueckNachZweiTagen true true abnahme ⟨2026, 12, 2⟩ = .ausfolgen ∧ lenkverbot false abnahme ⟨2026, 12, 2⟩ = .ja) ∧
    (zurueckNachZweiTagen true true abnahme ⟨2026, 12, 3⟩ = .offen ∧ lenkverbot false abnahme ⟨2026, 12, 3⟩ = .ja) ∧
    (ausfolgungAufAntrag kal abnahme ⟨2026, 12, 3⟩ .ja false = .nichtAusfolgen ∧ lenkverbot false abnahme ⟨2026, 12, 10⟩ = .ja ∧
      FSG.Strafen37.strafrahmen .trotzAbnahmeFuehrerschein abnahme = .geld 363 2180 6) ∧
    (ausfolgungAufAntrag kal abnahme ⟨2026, 12, 3⟩ .nein false = .ausfolgen .ja ∧ uebermittlungAnWohnsitzbehoerde kal false .ja abnahme ⟨2026, 12, 3⟩ = .nein ∧
      lenkverbot false abnahme ⟨2026, 12, 3⟩ = .ja) ∧
    (ausfolgungAufAntrag kal abnahme ⟨2026, 12, 10⟩ .nein false = .ausfolgen .nein ∧ uebermittlungAnWohnsitzbehoerde kal false .nein abnahme ⟨2026, 12, 10⟩ = .ja ∧
      lenkverbot false abnahme ⟨2026, 12, 10⟩ = .ja) := by
  decide +kernel

/-- Kommt `t` in `s` als zusammenhängendes Stück vor? -/
private def enthaelt (t : List Char) : List Char → Bool
  | [] => t.isEmpty
  | c :: r => t.isPrefixOf (c :: r) || enthaelt t r

/-- **Satz:** Kein Ergebnis erlaubt das Fahren: Jeder Text verlangt, nicht zu fahren. -/
theorem abnahme_baum_nie_fahren :
    [Blatt.entzogen, .zurueck, .nachfragen, .verfahren, .antrag, .spaeter].all (fun b => enthaelt "Nicht fahren".toList b.text.toList || enthaelt "nicht fahren".toList b.text.toList) = true := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar; die Erholung geht dem Verfahren vor. -/
theorem abnahme_jedes_blatt :
    [(⟨true, false, false, false, false, false⟩ : Lage), ⟨false, true, true, false, true, false⟩, ⟨false, true, false, true, true, false⟩,
      ⟨false, false, false, false, true, false⟩, ⟨false, false, false, false, false, true⟩, ⟨false, true, false, false, false, false⟩, ⟨false, false, true, true, true, false⟩].map (auswerten · baum)
      = [.entzogen, .zurueck, .nachfragen, .verfahren, .antrag, .spaeter, .verfahren] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .entzogen => "b-entzogen" | .zurueck => "b-zurueck" | .nachfragen => "b-nachfragen" | .verfahren => "b-verfahren" | .antrag => "b-antrag" | .spaeter => "b-spaeter"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.VorlaeufigeAbnahme39 `AustrianLawLean.FSG.VorlaeufigeAbnahme39.lenkverbot, ris := risOderLeer "NOR40277418" }

def blaetter : List Blatt := [.entzogen, .zurueck, .nachfragen, .verfahren, .antrag, .spaeter]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def frageTeile : List Baum := [baum, erschoepfungTeil, erholtTeil, uebernaechstTeil, verfahrenTeil, fristTeil]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "entzogen" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Die Polizei hat mir den Führerschein abgenommen: Was jetzt?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem abnahme_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem abnahme_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["entzogen"] := by decide +kernel

theorem abnahme_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem abnahme_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.FSG.DiagrammAbnahme39
