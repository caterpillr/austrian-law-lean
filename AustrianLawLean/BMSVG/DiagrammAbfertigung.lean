import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.BMSVG.Abfertigung

/-!
# Entscheidungsbaum ‚Abfertigung neu: Bekomme ich das Geld jetzt?‘

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 14 (`NOR40270655`), § 17 (`NOR40168637`), § 46 (`NOR40094128`).

Der Baum fragt in Alltagssprache nach den Voraussetzungen aus §§ 14, 17 Abs 2a und 46 BMSVG
(Gesetzesnummer `20002088`; `NOR40270655`, `NOR40168637`, `NOR40094128`). Gerechnet wird nicht neu:
`abfertigung_baum_wie_modell` beweist, dass jeder Weg durch den Baum zu dem passt, was
`BMSVG.Abfertigung.ergebnis` und `moeglicheVerfuegungen` sagen. Wortlaut und Zitate stehen dort.

## Annahmen

Die Antworten sind Ja oder Nein. Der Todesfall (§ 14 Abs 5) und Beschäftigungen nach einer
Eigenpension (§ 14 Abs 4a: nur Auszahlung oder Überweisung) kommen nicht vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 17 BMSVG als Entscheidungsbaum | `abfertigung_baum_wie_modell`, `abfertigung_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.BMSVG.DiagrammAbfertigung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.BMSVG.Abfertigung (Beendigung Lage Ergebnis ergebnis moeglicheVerfuegungen)

/-- Die Ergebnisse. -/
inductive Blatt where
  | alt
  | verfuegbar
  | nurUebertragung
  | bleibt
  deriving DecidableEq, Repr

/-- Die Antworten. -/
structure Antworten where
  alt : Bool
  selbstBeendet : Bool
  genugMonate : Bool
  pensionOderFuenfJahre : Bool
  dreiJahreBeitragsfrei : Bool
  deriving DecidableEq, Repr

structure Frage where
  id : String
  text : String
  wert : Antworten → Bool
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
def auswerten (a : Antworten) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => if f.wert a then auswerten a j else auswerten a n

def fragAlt : Frage := ⟨"alt", "Hat Ihr Arbeitsverhältnis vor 2003 begonnen,\nund sind Sie nie in die neue\nAbfertigung gewechselt?", Antworten.alt, "NOR40094128"⟩
def fragSelbst : Frage := ⟨"selbst", "Haben Sie selbst gekündigt\n(außer in Elternteilzeit), wurden Sie\nverschuldet entlassen oder sind Sie\nohne wichtigen Grund ausgetreten?", Antworten.selbstBeendet, "NOR40270655"⟩
def fragMonate : Frage := ⟨"monate", "Sind seit Ihrer ersten Einzahlung oder\nletzten Auszahlung 36 Beitragsmonate\nzusammengekommen (alle Firmen,\nohne noch laufende Jobs)?", Antworten.genugMonate, "NOR40270655"⟩
def fragPension : Frage := ⟨"pension", "Haben Sie derzeit keinen Job und\ndazu eine Pension, das Alter für die\nfrühe Pension oder seit fünf\nJahren keine Beiträge?", Antworten.pensionOderFuenfJahre, "NOR40270655"⟩
def fragDrei : Frage := ⟨"drei", "Ist seit dem Ende dieses Jobs\nmindestens drei Jahre lang nichts\nmehr eingezahlt worden?", Antworten.dreiJahreBeitragsfrei, "NOR40168637"⟩

/-- Der Teilbaum, wenn die Voraussetzungen fehlen. -/
def ohneAnspruch : Baum :=
  .frage fragPension (.blatt .verfuegbar) (.frage fragDrei (.blatt .nurUebertragung) (.blatt .bleibt))

def baum : Baum :=
  .frage fragAlt (.blatt .alt)
    (.frage fragSelbst ohneAnspruch (.frage fragMonate (.blatt .verfuegbar) ohneAnspruch))

def Blatt.text : Blatt → String
  | .alt => "Abfertigung alt: Sie richtet sich\ngegen den Arbeitgeber, nicht\ngegen eine Vorsorgekasse."
  | .verfuegbar => "Ja. Auszahlen, liegen lassen, mitnehmen\noder in eine Pension geben. Erklären Sie\nes binnen sechs Monaten, sonst bleibt\ndas Geld veranlagt."
  | .nurUebertragung => "Auszahlen noch nicht. Sie dürfen das\nGeld aber in eine andere\nVorsorgekasse übertragen."
  | .bleibt => "Jetzt nicht. Verloren ist es nicht:\nEs bleibt in der Vorsorgekasse und\nkommt beim nächsten Anspruch dazu."

/-! ## Vergleich mit dem Modell -/

/-- Die Lage des Modells zu den Antworten, mit der Art der Beendigung. -/
def lageZu (a : Antworten) (b : Beendigung) : Lage :=
  { beendigung := b, beitragsmonate := if a.genugMonate then 36 else 0,
    eigenpension := a.pensionOderFuenfJahre, dreiJahreBeitragsfrei := a.dreiJahreBeitragsfrei }

/-- Ob eine Beendigungsart zur Antwort auf die zweite Frage passt. -/
def passt (a : Antworten) (b : Beendigung) : Bool :=
  decide (b ≠ .tod) && decide (a.selbstBeendet = (decide (b = .kuendigungDurchArbeitnehmer) ||
    decide (b = .entlassungVerschuldet) || decide (b = .austrittUnberechtigt)))

/-- **Satz:** Zu jeder passenden Beendigung sagt das Modell dasselbe wie der Baum ohne die erste
    Frage: verfügbar, nur übertragbar oder gar keine Verfügung. -/
theorem abfertigung_baum_wie_modell (selbst monate pension drei : Bool) (b : Beendigung)
    (h : passt ⟨false, selbst, monate, pension, drei⟩ b = true) :
    let a : Antworten := ⟨false, selbst, monate, pension, drei⟩
    (auswerten a baum = .verfuegbar ↔ ergebnis (lageZu a b) = .verfuegungMoeglich) ∧
    (auswerten a baum = .nurUebertragung ↔ moeglicheVerfuegungen (lageZu a b) = [.uebertragung]) ∧
    (auswerten a baum = .bleibt ↔ moeglicheVerfuegungen (lageZu a b) = []) := by
  revert h
  cases selbst <;> cases monate <;> cases pension <;> cases drei <;> cases b <;> decide

/-- **Satz:** Begonnen vor 2003 ohne Wechsel: Abfertigung alt, wie `systemFuer`. -/
theorem abfertigung_alt (a : Antworten) (h : a.alt = true) :
    auswerten a baum = .alt ∧ Abfertigung.systemFuer 2002 = .abfertigungAlt := by
  refine ⟨by simp [baum, auswerten, fragAlt, h], by decide⟩

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .alt => "b-alt" | .verfuegbar => "b-verfuegbar" | .nurUebertragung => "b-uebertragung" | .bleibt => "b-bleibt"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.BMSVG.Abfertigung `AustrianLawLean.BMSVG.Abfertigung.ergebnis,
    ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .alt => "NOR40094128"
  | .verfuegbar => "NOR40168637"
  | .nurUebertragung => "NOR40168637"
  | .bleibt => "NOR40270655"

def blaetter : List Blatt := [.alt, .verfuegbar, .nurUebertragung, .bleibt]

/-- Jede Frage einmal (der Teilbaum ohne Anspruch kommt zweimal vor). -/
def fragen : List Frage := [fragAlt, fragSelbst, fragMonate, fragPension, fragDrei]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def kanteZu (f : Frage) (ziel : String) (antwort : String) : Kante := { von := f.id, nach := ziel, beschriftung := antwort }

def kanten : List Kante :=
  [kanteZu fragAlt (blattId .alt) "ja", kanteZu fragAlt fragSelbst.id "nein",
   kanteZu fragSelbst fragPension.id "ja", kanteZu fragSelbst fragMonate.id "nein",
   kanteZu fragMonate (blattId .verfuegbar) "ja", kanteZu fragMonate fragPension.id "nein",
   kanteZu fragPension (blattId .verfuegbar) "ja", kanteZu fragPension fragDrei.id "nein",
   kanteZu fragDrei (blattId .nurUebertragung) "ja", kanteZu fragDrei (blattId .bleibt) "nein"]

def diagramm : Diagramm where
  titel := "Abfertigung neu: Bekomme ich das Geld jetzt?"
  richtung := .obenUnten
  knoten := fragen.map (fun f => knoten f.id f.text (if f.id == "alt" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := kanten

/-- **Satz:** Jede Antwort im Baum hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem abfertigung_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) =>
          diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem abfertigung_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem abfertigung_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

example :
    [(⟨true, false, false, false, false⟩ : Antworten), ⟨false, false, true, false, false⟩,
      ⟨false, true, true, false, true⟩, ⟨false, true, true, false, false⟩].map (auswerten · baum) =
      [.alt, .verfuegbar, .nurUebertragung, .bleibt] := by
  decide

/-! ### Grenzfälle -/

example :
    (lageZu ⟨false, false, true, false, false⟩ .zeitablauf).beitragsmonate = 36 ∧
    (lageZu ⟨false, false, false, false, false⟩ .zeitablauf).beitragsmonate = 0 := by decide

end AustrianLawLean.BMSVG.DiagrammAbfertigung
