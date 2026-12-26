import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.Verunreinigung31

/-!
# Entscheidungsbaum: Öl ausgelaufen: Wer muss was tun und wer zahlt? (§ 31 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite `diagramme/oelunfall.html`).
Der Satz `wrg_baum_wie_modell` zeigt für jeden Fall, dass `auswerten` dasselbe liefert wie das Modell in `Verunreinigung31` (Zitate dort).

## Grenzen

* Nur ja und nein: Unbekanntes kennt dieser Baum nicht; das Modell selbst gibt dann offen aus.
* Der Baum setzt voraus, dass die Person eine Einwirkung auf Gewässer herbeiführen kann (§ 31 Abs 1), kein Werksbereich eines Bergbaues betroffen ist und nach den Zahlungen die Person gefragt wird, der das
  Grundstück gehört (auch wenn sie es geerbt oder gekauft hat); wer das Grundstück weitergegeben hat, steht nicht im Baum.
* Die Pflichten beim Tankfahrzeugunfall (§ 31 Abs 2 Satz 2 und 4) stehen nicht im Baum.
* Schadenersatz, Verjährung und die Betriebsanweisung für Tankfahrzeuge stehen nicht im Baum.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zu Öl und anderen Gewässergefahren (§ 31 WRG): wer handelt, wer zahlt | `wrg_baum_wie_modell`, `wrg_oelunfall_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.WRG.DiagrammOelunfall31

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl alleKnotenVerlinkt)
open AustrianLawLean.WRG.Verunreinigung31

/-- Der Fall in Ja-nein-Angaben. -/
structure Fall where
  gefahr : Bool
  rechtzeitigSelbst : Bool
  primaerHeranziehbar : Bool
  vorJuli1990 : Bool
  ausdruecklichMitVorteil : Bool
  zugestimmt : Bool
  geduldet : Bool
  unterlassen : Bool
  spaeterErworben : Bool
  kannte : Bool
  vorgaengerHaftbar : Bool

/-- Die gefragte Person: wem das Grundstück gehört, als ursprüngliche Eigentümerperson oder als Rechtsnachfolger (geerbt, gekauft). -/
def person (f : Fall) : Person :=
  if f.spaeterErworben then .rechtsnachfolger (Wertung.ofBool f.kannte) (Wertung.ofBool f.vorgaengerHaftbar) else .eigentuemer

/-- Das Ergebnis des Baums. -/
inductive Ausgang where
  | keinePflicht
  | selbstHandeln
  | verpflichteterZahlt
  | eigentuemerKann
  | eigentuemerBegrenzt
  | eigentuemerNicht
  | offen
  deriving DecidableEq, Repr

/-- Die Angaben des Modells zum Fall. Im Altfall zählt die ausdrückliche Gestattung als Zustimmung. -/
def angaben (f : Fall) : Angaben :=
  { primaerHeranziehbar := Wertung.ofBool f.primaerHeranziehbar
    zugestimmt := Wertung.ofBool (f.vorJuli1990 || f.zugestimmt)
    freiwilligGeduldet := Wertung.ofBool (!f.vorJuli1990 && f.geduldet)
    zumutbareAbwehrUnterlassen := Wertung.ofBool f.unterlassen
    aufEigenemBodenAusdruecklichGestattet := Wertung.ofBool f.ausdruecklichMitVorteil
    vorteilDurchVerguetung := Wertung.ofBool f.ausdruecklichMitVorteil }

/-- Ausgang aus dem Modell: Maßnahmenpflicht, Eingreifen der Behörde und Haftung der Person, der das Grundstück gehört, an einem Tag der geltenden Fassung. -/
def ausgang (f : Fall) : Ausgang :=
  match massnahmenpflicht stand .ja (Wertung.ofBool f.gefahr) with
  | some .nein => .keinePflicht
  | some .ja =>
      match eingreifen stand (Wertung.ofBool f.rechtzeitigSelbst) false .nein with
      | some .keiner => .selbstHandeln
      | some .auftrag =>
          match eigentuemerHaftung stand (some (if f.vorJuli1990 then ⟨1990, 6, 30⟩ else altfallStichtag)) (person f) (angaben f) with
          | some .kann => .eigentuemerKann
          | some .kannBegrenzt => .eigentuemerBegrenzt
          | some .nicht => if f.primaerHeranziehbar then .verpflichteterZahlt else .eigentuemerNicht
          | _ => .offen
      | _ => .offen
  | _ => .offen

/-- Eine Frage mit Test auf den Fall. -/
structure Frage where
  id : String
  text : String
  /-- Die Deklaration in `Verunreinigung31`, auf die der Knoten verlinkt. -/
  decl : Lean.Name
  test : Fall → Bool

/-- Ein Ergebnis oder eine Frage mit ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (e : Ausgang)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Prüfer: den Fragen folgen. -/
def auswerten (v : Fall) : Baum → Ausgang
  | .blatt e => e
  | .frage f j n => if f.test v then auswerten v j else auswerten v n

def fragGefahr : Frage :=
  { id := "gefahr", text := "Ist die Gefahr einer\nGewässerverunreinigung\neingetreten?\n§ 31 Abs 2 WRG", decl := ``massnahmenpflicht, test := fun f => f.gefahr }

def fragSelbst : Frage :=
  { id := "selbst", text := "Verursacher: sofort handeln und\nmelden (Bezirksverwaltung; eilt es\n[Gefahr im Verzug], Bürgermeister\noder Polizei).\nWurden die Maßnahmen\nrechtzeitig getroffen?\n§ 31 Abs 2 und 3 WRG", decl := ``eingreifen, test := fun f => f.rechtzeitigSelbst }

def fragPrimaer : Frage :=
  { id := "primaer", text := "Behörde trägt auf.\nKann die verpflichtete Person\nbeauftragt oder zum Kosten-\nersatz herangezogen werden?\n§ 31 Abs 3 WRG", decl := ``eigentuemerHaftung, test := fun f => f.primaerHeranziehbar }

def fragAlt : Frage :=
  { id := "alt", text := "Entstand die Anlage, Maßnahme\noder Unterlassung vor dem\n1. Juli 1990?\n§ 31 Abs 6 WRG", decl := ``eigentuemerHaftung, test := fun f => f.vorJuli1990 }

/-- Die Frage nach dem späteren Erwerb; `id` unterscheidet die Zweige. -/
def fragErworben (id : String) : Frage :=
  { id, text := "Hat die Person, der das Grundstück\ngehört, es erst später erworben\n(geerbt oder gekauft)?\n§ 31 Abs 4 WRG", decl := ``eigentuemerHaftung, test := fun f => f.spaeterErworben }

/-- Die Frage nach der Kenntnis beim Rechtsnachfolger. -/
def fragKannte (id : String) : Frage :=
  { id, text := "Kannte sie die Anlage oder\nMaßnahme, oder hätte sie sie bei\ngehöriger Aufmerksamkeit\nkennen müssen?\n§ 31 Abs 4 WRG", decl := ``eigentuemerHaftung, test := fun f => f.kannte }

def fragVorgaenger : Frage :=
  { id := "vorgaenger", text := "Hätte auch die Person, von der\ndas Grundstück stammt, haften\nmüssen (zugestimmt oder geduldet\nund Abwehr unterlassen)?\n§ 31 Abs 4 WRG", decl := ``voraussetzungAbs4, test := fun f => f.vorgaengerHaftbar }

def fragAusdruecklich : Frage :=
  { id := "ausdruecklich", text := "Hat die Person, der das Grundstück\ngehört, sie auf eigenem Boden\nausdrücklich gestattet und durch\neine Vergütung Vorteil gezogen?\n§ 31 Abs 6 WRG", decl := ``eigentuemerHaftung, test := fun f => f.ausdruecklichMitVorteil }

def fragAltUnterlassen : Frage :=
  { id := "altunterlassen", text := "Wurden zumutbare\nAbwehrmaßnahmen unterlassen?\n§ 31 Abs 4 WRG", decl := ``voraussetzungAbs4, test := fun f => f.unterlassen }

def fragZugestimmt : Frage :=
  { id := "zugestimmt", text := "Hat die Person, der das Grundstück\ngehört, der Anlage oder\nMaßnahme zugestimmt?\n§ 31 Abs 4 WRG", decl := ``voraussetzungAbs4, test := fun f => f.zugestimmt }

def fragUnterlassen : Frage :=
  { id := "unterlassen", text := "Hat sie zumutbare\nAbwehrmaßnahmen unterlassen?\n§ 31 Abs 4 WRG", decl := ``voraussetzungAbs4, test := fun f => f.unterlassen }

def fragGeduldet : Frage :=
  { id := "geduldet", text := "Hat sie die Anlage freiwillig\ngeduldet und zumutbare\nAbwehrmaßnahmen unterlassen?\n§ 31 Abs 4 WRG", decl := ``voraussetzungAbs4, test := fun f => f.geduldet && f.unterlassen }

/-- Der Baum. Der spätere Erwerb wird in beiden Zweigen (vor und ab 1. Juli 1990) gefragt. -/
def baum : Baum :=
  .frage fragGefahr
    (.frage fragSelbst (.blatt .selbstHandeln)
      (.frage fragPrimaer (.blatt .verpflichteterZahlt)
        (.frage fragAlt
          (.frage (fragErworben "erworbenalt") (.frage (fragKannte "kanntealt") (.blatt .offen) (.blatt .eigentuemerNicht))
            (.frage fragAusdruecklich (.frage fragAltUnterlassen (.blatt .eigentuemerBegrenzt) (.blatt .offen)) (.blatt .eigentuemerNicht)))
          (.frage (fragErworben "erworben") (.frage (fragKannte "kannte") (.frage fragVorgaenger (.blatt .eigentuemerKann) (.blatt .offen)) (.blatt .eigentuemerNicht))
            (.frage fragZugestimmt (.frage fragUnterlassen (.blatt .eigentuemerKann) (.blatt .offen))
              (.frage fragGeduldet (.blatt .eigentuemerKann) (.blatt .eigentuemerNicht)))))))
    (.blatt .keinePflicht)

/-- **Satz (Baum und Modell):** Für jeden Fall liefert der gezeichnete Baum dasselbe wie das Modell. -/
theorem wrg_baum_wie_modell (v : Fall) : auswerten v baum = ausgang v := by
  obtain ⟨g, r, p, a, m, z, d, u, e, k, h⟩ := v
  cases g <;> cases r <;> cases p <;> cases a <;> cases m <;> cases z <;> cases d <;> cases u <;> cases e <;> cases k <;> cases h <;> rfl

/-- Ein Fall, in dem die gefragte Person das Grundstück erworben hat und sonst nichts zutrifft. -/
def erbfall (vorJuli1990 kannte vorgaengerHaftbar : Bool) : Fall :=
  { gefahr := true, rechtzeitigSelbst := false, primaerHeranziehbar := false, vorJuli1990, ausdruecklichMitVorteil := false, zugestimmt := false, geduldet := false, unterlassen := false,
    spaeterErworben := true, kannte, vorgaengerHaftbar }

/-- **Wer geerbt oder gekauft hat, ist nicht schon mangels eigener Zustimmung entlastet:** Mit Kenntnis heißt es kann oder offen, ohne Kenntnis nein. -/
theorem wrg_baum_erben :
    auswerten (erbfall false true true) baum = .eigentuemerKann ∧ auswerten (erbfall false true false) baum = .offen ∧ auswerten (erbfall false false true) baum = .eigentuemerNicht ∧
    auswerten (erbfall true true true) baum = .offen ∧ auswerten (erbfall true false true) baum = .eigentuemerNicht := by decide

/-! ## Die Zeichnung -/

/-- Ein Knoten mit Link auf eine Deklaration von `Verunreinigung31` und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.WRG.Verunreinigung31 decl, ris := risUrl "NOR40036028" }

/-- Kennung zum Ergebnis. -/
def ausgangId : Ausgang → String
  | .keinePflicht => "keine"
  | .selbstHandeln => "selbsthandeln"
  | .verpflichteterZahlt => "zahlt"
  | .eigentuemerKann => "eigentuemer"
  | .eigentuemerBegrenzt => "begrenzt"
  | .eigentuemerNicht => "nichtzahlt"
  | .offen => "offen"

/-- Der Endknoten zum Ergebnis; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Ausgang → Knoten
  | .keinePflicht => knoten "keine" "KEINE PFLICHT\nnach § 31 Abs 2\n(Sorgfalt nach Abs 1\nbleibt)" .ende ``massnahmenpflicht
  | .selbstHandeln => knoten "selbsthandeln" "VERURSACHER\nhandelt selbst,\nkein Auftrag\nder Behörde nötig" .erfuellt ``eingreifen
  | .verpflichteterZahlt => knoten "zahlt" "VERPFLICHTETE\nPERSON\nführt aus oder ersetzt\ndie Kosten" .erfuellt ``eingreifen
  | .eigentuemerKann => knoten "eigentuemer" "GRUNDEIGENTÜMER/IN\nKANN an die Stelle\nherangezogen werden\n§ 31 Abs 4" .verletzt ``eigentuemerHaftung
  | .eigentuemerBegrenzt => knoten "begrenzt" "GRUNDEIGENTÜMER/IN\nKANN, nur begrenzt: was die\nVergütung über das\nÜbliche hinausging" .verletzt ``leistungsgrenzeCent
  | .eigentuemerNicht => knoten "nichtzahlt" "GRUNDEIGENTÜMER/IN\nNICHT nach § 31 Abs 4\n(anderes bleibt\nunberührt)" .ende ``eigentuemerHaftung
  | .offen => knoten "offen" "OFFEN\nder Wortlaut von Abs 4\nentscheidet das\nnicht sicher" .zwischen ``voraussetzungAbs4

/-- Kennung eines Teilbaums. -/
def Baum.kennung : Baum → String
  | .blatt e => ausgangId e
  | .frage f _ _ => f.id

/-- Die Fragen eines Baums. -/
def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

/-- Die Pfeile eines Baums. -/
def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => { von := f.id, nach := j.kennung, beschriftung := "ja" } :: { von := f.id, nach := n.kennung, beschriftung := "nein" } :: (j.kanten ++ n.kanten)

/-- Das Diagramm. -/
def diagramm : Diagramm where
  titel := "Öl ausgelaufen:\nWer muss was tun\nund wer zahlt?\n(§ 31 WRG)"
  richtung := .obenUnten
  knoten := [knoten "start" "Öl oder anderer Stoff bedroht\nein Gewässer oder das Grundwasser.\nZUERST: Austritt stoppen, wenn\ngefahrlos möglich; Feuerwehr 122\noder Polizei 133 rufen." .anfang ``verstaendigung] ++
    baum.fragen.map (fun f => knoten f.id f.text .zwischen f.decl) ++
    [Ausgang.keinePflicht, .selbstHandeln, .verpflichteterZahlt, .eigentuemerKann, .eigentuemerBegrenzt, .eigentuemerNicht, .offen].map ausgangKnoten
  kanten := { von := "start", nach := baum.kennung, beschriftung := "" } :: baum.kanten

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem wrg_oelunfall_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem wrg_oelunfall_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.WRG.DiagrammOelunfall31
