import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.BMSVG.Abfertigung

/-!
# Entscheidungsbaum ‚Abfertigung neu: Bekomme ich das Geld jetzt?‘

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 14 (`NOR40270655`), § 17 (`NOR40168637`), § 46 (`NOR40094128`), § 47 (`NOR40144759`).

Der Baum fragt in Alltagssprache nach den Voraussetzungen aus §§ 14, 17 Abs 2a und 46 BMSVG
(Gesetzesnummer `20002088`; `NOR40270655`, `NOR40168637`, `NOR40094128`). Gerechnet wird nicht neu:
`abfertigung_baum_wie_modell` beweist, dass jeder Weg durch den Baum zu dem passt, was
`BMSVG.Abfertigung.ergebnis` und `moeglicheVerfuegungen` sagen. Wortlaut und Zitate stehen dort.

## Annahmen

Die Antworten sind Ja oder Nein. Der Todesfall (§ 14 Abs 5) kommt nicht vor. Die erste Frage
ist die nach § 14 Abs 4a (Job nach der Pension). Wer mit eingefrorener alter Abfertigung in die neue
gewechselt ist (§ 47 Abs 2), hat daneben gegen den Arbeitgeber weiter Ansprüche nach den alten
Regeln; diese Ansprüche rechnet der Baum nicht, er sagt es im Kasten der Frage.
Ob für ein nach 2002 begonnenes Verhältnis noch die alte Abfertigung gilt (§ 46 Abs 3 und 4), prüft
der Baum nicht selbst; das rechnet `BMSVG.AlteAbfertigung46`.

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
  | nachPension
  | verfuegbar
  | nurUebertragung
  | bleibt
  deriving DecidableEq, Repr

/-- Die Antworten. -/
structure Antworten where
  nachPension : Bool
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

def fragNachPension : Frage := ⟨"nachpension", "Endet ein Job, den Sie erst nach\nBeginn Ihrer Pension angefangen haben,\noder ein geringfügiger Job, den Sie\nschon davor hatten, während Ihrer Pension?", Antworten.nachPension, "NOR40270655"⟩
def fragAlt : Frage := ⟨"alt", "Gilt für diesen Job die alte Abfertigung?\n(Beginn vor 2003 ohne Wechsel in die\nneue, ausnahmsweise auch später, etwa\nnach Wiedereinstellungszusage oder im\nKonzern. Wer gewechselt ist, behält nicht\nmitgenommene Ansprüche noch gegen\nden Arbeitgeber.)", Antworten.alt, "NOR40094128"⟩
def fragSelbst : Frage := ⟨"selbst", "Haben Sie selbst gekündigt\n(außer in Elternteilzeit), wurden Sie\nverschuldet entlassen oder sind Sie\nohne wichtigen Grund ausgetreten?", Antworten.selbstBeendet, "NOR40270655"⟩
def fragMonate : Frage := ⟨"monate", "Sind 36 Beitragsmonate beisammen,\ngezählt ab der ersten Einzahlung oder ab\nder letzten Auszahlung oder Überweisung\n(alle Firmen, ohne laufende Jobs)?", Antworten.genugMonate, "NOR40270655"⟩
def fragPension : Frage := ⟨"pension", "Haben Sie derzeit keinen Job und\ndazu eine Pension, das Alter für die\nfrühe Pension oder seit fünf\nJahren keine Beiträge?", Antworten.pensionOderFuenfJahre, "NOR40270655"⟩
def fragDrei : Frage := ⟨"drei", "Ist seit dem Ende dieses Jobs\nmindestens drei Jahre lang nichts\nmehr eingezahlt worden?", Antworten.dreiJahreBeitragsfrei, "NOR40168637"⟩

/-- Dieselbe Frage nach der alten Abfertigung, nach ‚ja‘ zur Pensionsfrage (eigener Kasten, weil es
    danach anders weitergeht). -/
def fragAltPension : Frage := { fragAlt with id := "altpension" }

/-- Der Teilbaum, wenn die Voraussetzungen fehlen. -/
def ohneAnspruch : Baum :=
  .frage fragPension (.blatt .verfuegbar) (.frage fragDrei (.blatt .nurUebertragung) (.blatt .bleibt))

/-- Der Teilbaum für die neue Abfertigung außerhalb von § 14 Abs 4a. -/
def neuBaum : Baum := .frage fragSelbst ohneAnspruch (.frage fragMonate (.blatt .verfuegbar) ohneAnspruch)

def baum : Baum :=
  .frage fragNachPension (.frage fragAltPension (.blatt .alt) (.blatt .nachPension))
    (.frage fragAlt (.blatt .alt) neuBaum)

def Blatt.text : Blatt → String
  | .alt => "Abfertigung alt: Sie richtet sich\ngegen den Arbeitgeber, nicht\ngegen eine Vorsorgekasse."
  | .nachPension => "Ja. Nur auszahlen oder in eine\nPensionsvorsorge überweisen, dafür\nohne die sonstigen Voraussetzungen."
  | .verfuegbar => "Ja. Auszahlen, liegen lassen, mitnehmen\noder in eine Pensionsvorsorge geben.\nOhne Erklärung bleibt es veranlagt;\nbei Pension zahlt die Kasse selbst aus."
  | .nurUebertragung => "Auszahlen noch nicht. Sie dürfen das\nGeld aber in die Kasse des neuen\nArbeitgebers oder in Ihre Kasse für\nSelbständige übertragen."
  | .bleibt => "Jetzt nicht. Verloren ist es nicht:\nEs bleibt in der Vorsorgekasse und\nkommt beim nächsten Anspruch dazu."

/-! ## Vergleich mit dem Modell -/

/-- Die Lage des Modells zu den Antworten, mit der Art der Beendigung. -/
def lageZu (a : Antworten) (b : Beendigung) : Lage :=
  { beendigung := b, beitragsmonate := if a.genugMonate then 36 else 0,
    pensionsfall := if a.nachPension then .nachPensionBegruendet else .keiner,
    eigenpension := a.pensionOderFuenfJahre, dreiJahreBeitragsfrei := a.dreiJahreBeitragsfrei }

/-- Ob eine Beendigungsart zur Antwort auf die zweite Frage passt. -/
def passt (a : Antworten) (b : Beendigung) : Bool :=
  decide (b ≠ .tod) && decide (a.selbstBeendet = (decide (b = .kuendigungDurchArbeitnehmer) ||
    decide (b = .entlassungVerschuldet) || decide (b = .austrittUnberechtigt)))

/-- **Satz:** Zu jeder passenden Beendigung sagt das Modell dasselbe wie der Baum ohne die Frage
    nach der alten Abfertigung: nur Auszahlung oder Überweisung, verfügbar, nur übertragbar oder gar
    keine Verfügung. -/
theorem abfertigung_baum_wie_modell (np selbst monate pension drei : Bool) (b : Beendigung)
    (h : passt ⟨np, false, selbst, monate, pension, drei⟩ b = true) :
    let a : Antworten := ⟨np, false, selbst, monate, pension, drei⟩
    (auswerten a baum = .nachPension ↔ ergebnis (lageZu a b) = .nurAuszahlungOderUeberweisung) ∧
    (auswerten a baum = .verfuegbar ↔ ergebnis (lageZu a b) = .verfuegungMoeglich) ∧
    (auswerten a baum = .nurUebertragung ↔ moeglicheVerfuegungen (lageZu a b) = [.uebertragung]) ∧
    (auswerten a baum = .bleibt ↔ moeglicheVerfuegungen (lageZu a b) = []) := by
  revert h
  cases np <;> cases selbst <;> cases monate <;> cases pension <;> cases drei <;> cases b <;> decide

/-- **Satz:** Gilt die alte Abfertigung: Abfertigung alt, wie `systemFuer`, auch beim Job nach
    der Pension. -/
theorem abfertigung_alt (a : Antworten) (h : a.alt = true) :
    auswerten a baum = .alt ∧ Abfertigung.systemFuer 2002 = .abfertigungAlt := by
  refine ⟨?_, by decide⟩
  cases hp : a.nachPension <;> simp [baum, auswerten, fragNachPension, fragAlt, fragAltPension, h, hp]

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .alt => "b-alt" | .nachPension => "b-nachpension" | .verfuegbar => "b-verfuegbar" | .nurUebertragung => "b-uebertragung" | .bleibt => "b-bleibt"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.BMSVG.Abfertigung `AustrianLawLean.BMSVG.Abfertigung.ergebnis,
    ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .alt => "NOR40144759"
  | .nachPension => "NOR40270655"
  | .verfuegbar => "NOR40168637"
  | .nurUebertragung => "NOR40168637"
  | .bleibt => "NOR40270655"

def blaetter : List Blatt := [.alt, .nachPension, .verfuegbar, .nurUebertragung, .bleibt]

/-- Jede Frage einmal (der Teilbaum ohne Anspruch kommt zweimal vor). -/
def fragen : List Frage := [fragNachPension, fragAltPension, fragAlt, fragSelbst, fragMonate, fragPension, fragDrei]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def kanteZu (f : Frage) (ziel : String) (antwort : String) : Kante := { von := f.id, nach := ziel, beschriftung := antwort }

def kanten : List Kante :=
  [kanteZu fragNachPension fragAltPension.id "ja", kanteZu fragNachPension fragAlt.id "nein",
   kanteZu fragAltPension (blattId .alt) "ja", kanteZu fragAltPension (blattId .nachPension) "nein",
   kanteZu fragAlt (blattId .alt) "ja", kanteZu fragAlt fragSelbst.id "nein",
   kanteZu fragSelbst fragPension.id "ja", kanteZu fragSelbst fragMonate.id "nein",
   kanteZu fragMonate (blattId .verfuegbar) "ja", kanteZu fragMonate fragPension.id "nein",
   kanteZu fragPension (blattId .verfuegbar) "ja", kanteZu fragPension fragDrei.id "nein",
   kanteZu fragDrei (blattId .nurUebertragung) "ja", kanteZu fragDrei (blattId .bleibt) "nein"]

def diagramm : Diagramm where
  titel := "Abfertigung neu: Bekomme ich das Geld jetzt?"
  richtung := .obenUnten
  knoten := fragen.map (fun f => knoten f.id f.text (if f.id == "nachpension" then .anfang else .zwischen) f.nor) ++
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
    [(⟨false, true, false, false, false, false⟩ : Antworten), ⟨true, true, false, false, false, false⟩,
      ⟨true, false, false, false, false, false⟩, ⟨false, false, false, true, false, false⟩,
      ⟨false, false, true, true, false, true⟩, ⟨false, false, true, true, false, false⟩].map (auswerten · baum) =
      [.alt, .alt, .nachPension, .verfuegbar, .nurUebertragung, .bleibt] := by
  decide

/-! ### Grenzfälle -/

example :
    (lageZu ⟨false, false, false, true, false, false⟩ .zeitablauf).beitragsmonate = 36 ∧
    (lageZu ⟨false, false, false, false, false, false⟩ .zeitablauf).beitragsmonate = 0 ∧
    (lageZu ⟨true, false, false, false, false, false⟩ .zeitablauf).pensionsfall = .nachPensionBegruendet ∧
    (lageZu ⟨false, false, false, false, false, false⟩ .zeitablauf).pensionsfall = .keiner := by decide

end AustrianLawLean.BMSVG.DiagrammAbfertigung
