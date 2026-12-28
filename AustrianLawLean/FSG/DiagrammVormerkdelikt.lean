import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.Vormerksystem

/-!
# Entscheidungsbaum ‚Ich habe ein Vormerkdelikt: Was passiert?‘

Der Baum folgt § 30a Abs 1 und 4, § 30b Abs 1 und 2 (`NOR40277414`, `NOR40277351`) und § 7 Abs 3 Z 14 und 15 FSG (`NOR40236370`).
Seine Blätter nach der Bestrafung sind genau die Ergebnisse von `Vormerksystem.folgeAus` (`fsg_vormerk_baum_wie_folge`).
Ob frühere Delikte noch zählen und ob alles im Zeitraum liegt, beantworten die Fragen des Baums selbst; gerechnet wird der
Zeitraum in `FSG/Vormerksystem`.

## Befunde

* **Entziehung** gibt es im Baum nur, wenn die Bestrafung rechtskräftig ist und schon zwei zählende Vormerkungen da sind
  oder schon einmal eine Maßnahme angeordnet (oder davon abgesehen) wurde (`fsg_vormerk_entziehung_nur`).

## Nicht modelliert

* Welche Maßnahme angeordnet wird (`FSG/BesondereMassnahmen13a`) und eine Entziehung aus anderen Gründen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b FSG als Entscheidungsbaum (Vormerkdelikt) | `fsg_vormerk_baum_wie_folge`, `fsg_vormerk_entziehung_nur`, `fsg_vormerk_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammVormerkdelikt

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.FSG.Vormerksystem

inductive Blatt where
  | nochNicht
  | entziehung
  | massnahme
  | abstand
  | nurVormerkung
  deriving DecidableEq, Repr

structure Lage where
  rechtskraeftigBestraft : Bool
  /-- Schon zwei zählende Vormerkungen, mit denen das neue Delikt im Zeitraum liegt. -/
  drittesImZeitraum : Bool
  massnahmeBereits : Bool
  tateinheit : Bool
  zweitesImZeitraum : Bool
  nachschulungOderBegleitend : Bool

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

def fragBestraft : Frage := ⟨"bestraft", "Sind Sie wegen des Delikts\nrechtskräftig bestraft?", Lage.rechtskraeftigBestraft⟩
def fragDrittes : Frage := ⟨"drittes", "Waren schon zwei Delikte\nvorgemerkt, und liegt alles\nim Zeitraum?", Lage.drittesImZeitraum⟩
def fragBereits : Frage := ⟨"bereits", "Wurde schon einmal eine Maßnahme\nangeordnet (oder davon abgesehen),\ndie noch zählt?", Lage.massnahmeBereits⟩
def fragZweites : Frage := ⟨"zweites", "Zweites Delikt binnen zwei Jahren\noder zwei Delikte auf einmal?", fun v => v.tateinheit || v.zweitesImZeitraum⟩
def fragAbstand : Frage := ⟨"abstand", "Wird dafür eine Nachschulung oder\nbegleitende Maßnahme angeordnet?", Lage.nachschulungOderBegleitend⟩

def abstandTeil : Baum := .frage fragAbstand (.blatt .abstand) (.blatt .massnahme)
def zweitesTeil : Baum := .frage fragZweites abstandTeil (.blatt .nurVormerkung)
def bereitsTeil : Baum := .frage fragBereits (.blatt .entziehung) zweitesTeil
def drittesTeil : Baum := .frage fragDrittes (.blatt .entziehung) bereitsTeil
def baum : Baum := .frage fragBestraft drittesTeil (.blatt .nochNicht)

def Blatt.text : Blatt → String
  | .nochNicht => "Noch keine Eintragung: Erst nach\nRechtskraft wird vorgemerkt."
  | .entziehung => "Entziehung droht, dann\nmindestens drei Monate."
  | .massnahme => "Die Behörde ordnet eine\nbesondere Maßnahme an."
  | .abstand => "Keine zusätzliche besondere\nMaßnahme. Das zählt wie eine."
  | .nurVormerkung => "Nur die Vormerkung im\nFührerscheinregister."

/-! ## Vergleich mit dem Modell -/

/-- Das Blatt zu einer Folge des Modells; `offen` und `nichtErfasst` kommen im Baum nicht vor. -/
def blattZu : Folge → Blatt
  | .bestimmteTatsacheZ14 | .bestimmteTatsacheZ15 => .entziehung
  | .besondereMassnahme => .massnahme
  | .abstandVonMassnahme => .abstand
  | .nurVormerkung => .nurVormerkung
  | .offen | .nichtErfasst => .nochNicht

/-- **Satz:** Nach rechtskräftiger Bestrafung ist jedes Blatt die Folge, die das Modell aus denselben
    Antworten rechnet. -/
theorem fsg_vormerk_baum_wie_folge (a b c d e f : Bool) (h : a = true) :
    auswerten ⟨a, b, c, d, e, f⟩ baum = blattZu (folgeAus b c d e f) := by
  subst h
  cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- **Satz:** Eine Entziehung gibt es im Baum nur nach rechtskräftiger Bestrafung und mit zwei zählenden
    Vormerkungen oder einer schon angeordneten Maßnahme. -/
theorem fsg_vormerk_entziehung_nur (v : Lage) (h : auswerten v baum = .entziehung) :
    v.rechtskraeftigBestraft = true ∧ (v.drittesImZeitraum = true ∨ v.massnahmeBereits = true) := by
  cases v with
  | mk a b c d e f => revert h; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem fsg_vormerk_jedes_blatt :
    [(⟨false, false, false, false, false, false⟩ : Lage), ⟨true, true, false, false, false, false⟩,
      ⟨true, false, false, true, false, false⟩, ⟨true, false, false, false, true, true⟩,
      ⟨true, false, false, false, false, false⟩].map (auswerten · baum)
      = [.nochNicht, .entziehung, .massnahme, .abstand, .nurVormerkung] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .nochNicht => "b-noch-nicht" | .entziehung => "b-entziehung" | .massnahme => "b-massnahme" | .abstand => "b-abstand" | .nurVormerkung => "b-nur"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knotenEintragung (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Vormerkdelikte30a `AustrianLawLean.FSG.Vormerkdelikte30a.eintragung, ris := risOderLeer "NOR40277414" }

def knotenTatsache (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Vormerksystem `AustrianLawLean.FSG.Vormerksystem.folge, ris := risOderLeer "NOR40236370" }

def knotenMassnahme (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Vormerksystem `AustrianLawLean.FSG.Vormerksystem.folge, ris := risOderLeer "NOR40277351" }

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  if id == "bestraft" || id == "b-noch-nicht" || id == "b-nur" then knotenEintragung id beschriftung art
  else if id == "drittes" || id == "bereits" || id == "b-entziehung" then knotenTatsache id beschriftung art
  else knotenMassnahme id beschriftung art

def blaetter : List Blatt := [.nochNicht, .entziehung, .massnahme, .abstand, .nurVormerkung]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def frageTeile : List Baum := [baum, drittesTeil, bereitsTeil, zweitesTeil, abstandTeil]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "bestraft" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Ich habe ein Vormerkdelikt: Was passiert?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

theorem fsg_vormerk_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem fsg_vormerk_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bestraft"] := by decide +kernel

theorem fsg_vormerk_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fsg_vormerk_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Jeder Knoten führt zum passenden Paragrafen: § 30a bei Eintragung und bloßer Vormerkung, § 7 bei der
    bestimmten Tatsache, § 30b bei der Maßnahme. -/
theorem fsg_vormerk_belege :
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40277414").map (·.id)
      = ["bestraft", "b-noch-nicht", "b-nur"] ∧
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40236370").map (·.id)
      = ["drittes", "bereits", "b-entziehung"] ∧
    (diagramm.knoten.filter fun k => k.ris == risOderLeer "NOR40277351").map (·.id)
      = ["zweites", "abstand", "b-massnahme", "b-abstand"] := by
  decide +kernel

/-- Offene und nicht erfasste Folgen kommen im Baum nicht vor und werden nicht zur Entziehung. -/
theorem fsg_blattZu_offen : blattZu .offen = .nochNicht ∧ blattZu .nichtErfasst = .nochNicht := by decide

end AustrianLawLean.FSG.DiagrammVormerkdelikt
