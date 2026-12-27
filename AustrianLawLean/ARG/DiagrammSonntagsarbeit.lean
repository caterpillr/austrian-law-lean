import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ARG.BetriebsvereinbarungAusnahme12b
import AustrianLawLean.ARG.SchichtUndErsatzruhe5

/-!
# Entscheidungsbaum ‚Muss ich am Sonntag oder Feiertag arbeiten?‘

Der Baum fragt der Reihe nach: Gilt das Arbeitsruhegesetz (§ 1)? Ist es gewöhnlicher Verkauf am 8. Dezember in einem Geschäft (§ 13a, ohne
Notfall und ohne andere Erlaubnis)? Erlaubt etwas anderes die
Arbeit (§§ 10 bis 18, Verordnungen, Kollektivvertrag)? Gibt es eine Vereinbarung nach § 12b, ohne Betriebsrat mit Ihnen oder als
Betriebsvereinbarung? Was unbekannt ist, führt zu `nachfragen`; das steht in der Überschrift des Bildes. Die Blätter stimmen mit dem Modell
überein (`sonntag_baum_wie_modell`).

‚Erlaubt‘ heißt nicht ‚verpflichtet‘: Ob Sie arbeiten müssen, hängt auch von Ihrem Vertrag ab. Das Modell beurteilt den Vertrag nicht.

## Befunde

* **Befund:** Am 8. Dezember im gewöhnlichen Verkauf und bei der Einzelvereinbarung ohne Betriebsrat darf man ablehnen (`sonntag_baum_wie_modell`).
* **Befund:** Ein `nein` gibt es nur, wenn auch die anderen Ausnahmen ausgeschlossen sind (`sonntag_baum_wie_modell`, `sonntag_unbekannt`).

## Nicht modelliert

* Jugendliche, Haushalt, Landwirtschaft und die anderen ausgenommenen Gruppen haben eigene Regeln; der Baum sagt dort nur, dass das
  Arbeitsruhegesetz nicht gilt.
* Die Folgen für Entgelt und Ersatzruhe stehen unter dem Bild, nicht darin.
* Das eigene Verbot für Schwangere und Stillende (§ 7 MSchG) steht nur als Hinweis im ersten Kasten; der Baum prüft es nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 10 bis 13a ARG als Entscheidungsbaum | `sonntag_baum_wie_modell`, `sonntag_unbekannt`, `sonntag_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.ARG.DiagrammSonntagsarbeit

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | andereRegeln
  | dezemberAblehnen
  | erlaubt
  | ablehnen
  | betriebsvereinbarung
  | verboten
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  gilt : Wertung
  /-- Gewöhnlicher Verkauf am 8. Dezember (Werktag) in einem Geschäft, ohne Notfall oder andere Erlaubnis. -/
  dezember : Wertung
  andereErlaubnis : Wertung
  einzelvereinbarung : Wertung
  betriebsvereinbarung : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung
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
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .nachfragen

def fragGilt : Frage :=
  ⟨"gilt", "Sind Sie Arbeitnehmerin oder Arbeitnehmer,\nfür die das Arbeitsruhegesetz gilt?\n(Nein etwa unter 18, im Haushalt,\nin der Landwirtschaft oder leitend\nmit freier Zeiteinteilung.)\nSchwanger oder stillend? Dann gilt\nein eigenes Verbot mit wenigen Ausnahmen.", Lage.gilt, "NOR40243255"⟩
def fragDezember : Frage :=
  ⟨"dezember", "Geht es um gewöhnlichen Verkauf\nam 8. Dezember (ein Werktag) im Geschäft?\n(Nein bei Notfall oder wenn etwas\nanderes die Arbeit erlaubt.)", Lage.dezember, "NOR40042425"⟩
def fragErlaubnis : Frage :=
  ⟨"erlaubnis", "Erlaubt das Gesetz, eine Verordnung oder ein\nKollektivvertrag diese Arbeit? (Etwa Notfall,\nBewachung, Messe oder eine Branche,\ndie auch sonntags arbeiten darf.)", Lage.andereErlaubnis, "NOR40196093"⟩
def fragEinzel : Frage :=
  ⟨"einzel", "Haben Sie es ohne Betriebsrat schriftlich\nvereinbart, weil vorübergehend viel zu tun ist?\n(Zeitlich begrenzt, höchstens viermal im Jahr,\nnie vier Wochenenden hintereinander,\nnicht für Verkauf.)", Lage.einzelvereinbarung, "NOR40243258"⟩
def fragBv : Frage :=
  ⟨"bv", "Erlaubt es eine Betriebsvereinbarung,\nweil vorübergehend viel zu tun ist?\n(Gleiche Grenzen wie oben.)", Lage.betriebsvereinbarung, "NOR40243258"⟩

def baum : Baum :=
  .frage fragGilt
    (.frage fragDezember (.blatt .dezemberAblehnen)
      (.frage fragErlaubnis (.blatt .erlaubt)
        (.frage fragEinzel (.blatt .ablehnen)
          (.frage fragBv (.blatt .betriebsvereinbarung) (.blatt .verboten)))))
    (.blatt .andereRegeln)

def Blatt.text : Blatt → String
  | .andereRegeln => "Dafür gelten andere Regeln.\nDas Arbeitsruhegesetz hilft hier nicht."
  | .dezemberAblehnen => "Nein. Sie dürfen ohne Grund\nablehnen und dürfen dafür\nnicht benachteiligt werden."
  | .erlaubt => "Die Arbeit ist erlaubt.\nOb Sie müssen, hängt auch\nvom Vertrag ab. Fragen Sie nach,\nbevor Sie ablehnen: Sonst droht\ndie Kündigung."
  | .ablehnen => "Nein. Sie dürfen ohne Grund\nablehnen. Bei Kündigung deswegen:\nKlage binnen zwei Wochen."
  | .betriebsvereinbarung => "Die Arbeit ist erlaubt.\nOb Sie ablehnen dürfen, regelt\ndas Gesetz nicht. Fragen Sie nach,\nbevor Sie ablehnen: Sonst droht\nKündigung oder Entlassung."
  | .verboten => "Nein. Nach dem Arbeitsruhegesetz\ndarf man Sie dann nicht beschäftigen."
  | .nachfragen => "Fragen Sie nach:\nWorauf stützt sich die Arbeit?"

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Blätter entsprechen dem Modell: Nur ohne Betriebsrat gibt es ein gesichertes Ablehnungsrecht, am 8. Dezember darf man ablehnen,
    ohne jede Erlaubnis darf nicht beschäftigt werden, und die ausgenommenen Gruppen erfasst § 1 nicht. -/
theorem sonntag_baum_wie_modell :
    auswerten ⟨.ja, .nein, .nein, .ja, .nein⟩ baum = .ablehnen ∧
    BetriebsvereinbarungAusnahme12b.ablehnungsrecht ⟨2026, 9, 6⟩ (.ohneBetriebsrat true) = .ja ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .ja⟩ baum = .betriebsvereinbarung ∧
    BetriebsvereinbarungAusnahme12b.ablehnungsrecht ⟨2026, 9, 6⟩ (.mitBetriebsrat true) = .offen ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .nein⟩ baum = .dezemberAblehnen ∧
    BetriebsvereinbarungAusnahme12b.achterDezember ⟨2026, 12, 8⟩ true true true = some false ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ baum = .verboten ∧ SonntagsarbeitGruende10.beschaeftigungInRuhe [] true 1 1 = .nein ∧
    auswerten ⟨.ja, .nein, .ja, .nein, .nein⟩ baum = .erlaubt ∧
    SonntagsarbeitGruende10.beschaeftigungInRuhe [.z3Brandschutz] true 1 1 = .ja ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ baum = .andereRegeln ∧
    ArbeitsruheGeltung1.argGilt ⟨2026, 1, 1⟩ [.z6Kjbg] .keine = .nein ∧
    SonntagsarbeitGruende10.beschaeftigungInRuhe [.notfall .ja .ja (.gefahr .ja)] true 1 1 = .ja := by
  decide +kernel

/-- **Satz:** Ist schon die erste offene Antwort unbekannt, endet der Baum bei ‚nachfragen‘; ein `nein` entsteht nie aus Unbekanntem. -/
theorem sonntag_unbekannt (v : Lage) (h : v.gilt = .offen ∨ (v.gilt = .ja ∧ v.dezember = .offen) ∨
    (v.gilt = .ja ∧ v.dezember = .nein ∧ v.andereErlaubnis = .offen)) : auswerten v baum = .nachfragen := by
  rcases h with h | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
  · simp [baum, auswerten, fragGilt, h]
  · simp [baum, auswerten, fragGilt, fragDezember, h1, h2]
  · simp [baum, auswerten, fragGilt, fragDezember, fragErlaubnis, h1, h2, h3]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem sonntag_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein⟩,
      ⟨.offen, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.andereRegeln, .dezemberAblehnen, .erlaubt, .ablehnen, .betriebsvereinbarung, .verboten, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .andereRegeln => "b-andere" | .dezemberAblehnen => "b-dezember" | .erlaubt => "b-erlaubt" | .ablehnen => "b-ablehnen"
  | .betriebsvereinbarung => "b-bv" | .verboten => "b-verboten" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def modellName : Lean.Name := `AustrianLawLean.ARG.BetriebsvereinbarungAusnahme12b

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs modellName (modellName ++ `ausnahme), ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .andereRegeln => "NOR40243255"
  | .dezemberAblehnen => "NOR40042425"
  | .erlaubt => "NOR40196093"
  | _ => "NOR40243258"

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.andereRegeln, .dezemberAblehnen, .erlaubt, .ablehnen, .betriebsvereinbarung, .verboten]

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++ j.kanten ++ n.kanten

def diagramm : Diagramm where
  titel := "Muss ich am Sonntag oder Feiertag arbeiten?\nUnsicher bei einer Frage? Fragen Sie nach, worauf sich die Arbeit stützt."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "gilt" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem sonntag_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem sonntag_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem sonntag_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ARG.DiagrammSonntagsarbeit
