import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AngG.Aufloesung19

/-!
# Entscheidungsbaum: Fristlos entlassen oder ausgetreten, was steht zu und bis wann klagen? (§§ 26 bis 34 AngG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite
`diagramme/fristlos.html`). Der Satz `baum_wie_modell26` zeigt, dass der Baum dasselbe liefert wie die Regeln in `AngG.Aufloesung19`.

## Grenzen

* Ob ein wichtiger Grund (§§ 26, 27) vorliegt und ob jemand schuld ist, entscheidet der Baum nicht; die Antworten sind hier ja oder nein.
* Abfertigung, Urlaubsersatzleistung, Entgeltfortzahlung im Krankenstand (§ 9) und Ansprüche aus Vertrag oder Kollektivvertrag sind nicht im Baum.
* Zum Mitverschulden folgt der Baum dem Wortlaut des § 32. Nach der Rechtsprechung ist § 32 bei ungerechtfertigter Auflösung nur eingeschränkt anzuwenden (RS0116864).

## Befunde

* **Befund in Alltagssprache (`baum_wie_modell26`):** Kündigungsentschädigung gibt es, wenn die Entlassung ohne wichtigen Grund war oder der Dienstgeber an einem berechtigten Austritt schuld ist; trifft auch die angestellte Person ein Verschulden, entscheidet der Richter nach Ermessen.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zur fristlosen Beendigung nach dem AngG (§§ 26–34) als Diagramm | `baum_wie_modell26`, `fristlos_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.AngG.DiagrammFristlos26

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AngG.Aufloesung19

/-- Der Fall. -/
structure Fall where
  /-- Entlassung (`true`) oder Austritt. -/
  entlassen : Bool
  /-- Gibt es einen wichtigen Grund (§ 27 bei Entlassung, § 26 bei Austritt)? -/
  wichtigerGrund : Bool
  /-- Trifft die angestellte Person ein Verschulden? -/
  eigenesVerschulden : Bool
  /-- Ist der Dienstgeber am Austritt schuld? -/
  dienstgeberSchuld : Bool

inductive Ausgang where
  | entschaedigung
  | ermessen
  | dienstgeberErsatz
  | keine
  deriving DecidableEq, Repr

/-- Das Ergebnis nach den Regeln von §§ 28, 29 und 32. -/
def ausgang (f : Fall) : Ausgang :=
  let v := Wertung.ofBool f.eigenesVerschulden
  if f.entlassen then
    if f.wichtigerGrund then (if Aufloesung19.dienstgeberErsatz .nein v = .ja then .dienstgeberErsatz else .keine)
    else if richterErmessen .ja v = .ja then .ermessen else .entschaedigung
  else if Aufloesung19.dienstgeberErsatz (Wertung.ofBool (!f.wichtigerGrund)) .nein = .ja then .dienstgeberErsatz
  else if !f.dienstgeberSchuld then .keine
  else if richterErmessen .ja v = .ja then .ermessen else .entschaedigung

structure Frage where
  id : String
  text : String
  test : Fall → Bool
  decl : Lean.Name
  dok : String

inductive Baum where
  | blatt (e : Ausgang)
  | frage (f : Frage) (ja nein : Baum)

def auswerten (v : Fall) : Baum → Ausgang
  | .blatt e => e
  | .frage f j n => if f.test v then auswerten v j else auswerten v n

def fragWer : Frage :=
  { id := "wer", text := "Hat der Dienstgeber Sie\nfristlos entlassen?\n(Sonst: Sie sind ausgetreten)", test := Fall.entlassen,
    decl := ``dienstgeberErsatz, dok := "NOR12092397" }

def fragGrundE : Frage :=
  { id := "grund27", text := "Gab es einen wichtigen Grund\nfür die Entlassung?\n§ 27 AngG", test := Fall.wichtigerGrund,
    decl := ``kuendigungsentschaedigung, dok := "NOR12092396" }

def fragSchuldE : Frage :=
  { id := "schuld28", text := "Trifft Sie an der Entlassung\nein Verschulden?\n§ 28 AngG", test := Fall.eigenesVerschulden,
    decl := ``dienstgeberErsatz, dok := "NOR12092397" }

def fragMit : Frage :=
  { id := "mit32", text := "Trifft auch Sie ein\nVerschulden?\n§ 32 AngG", test := Fall.eigenesVerschulden,
    decl := ``richterErmessen, dok := "NOR12092401" }

def fragGrundA : Frage :=
  { id := "grund26", text := "Gab es einen wichtigen Grund\nfür Ihren Austritt?\n§ 26 AngG", test := Fall.wichtigerGrund,
    decl := ``dienstgeberErsatz, dok := "NOR12092395" }

def fragDg : Frage :=
  { id := "dg29", text := "Ist der Dienstgeber an Ihrem\nAustritt schuld?\n§ 29 AngG", test := Fall.dienstgeberSchuld,
    decl := ``kuendigungsentschaedigung, dok := "NOR12092398" }

def baumEntlassung : Baum :=
  .frage fragGrundE (.frage fragSchuldE (.blatt .dienstgeberErsatz) (.blatt .keine))
    (.frage { fragMit with id := "mit32e" } (.blatt .ermessen) (.blatt .entschaedigung))

def baumAustritt : Baum :=
  .frage fragGrundA
    (.frage fragDg (.frage { fragMit with id := "mit32a" } (.blatt .ermessen) (.blatt .entschaedigung)) (.blatt .keine))
    (.blatt .dienstgeberErsatz)

def baum : Baum := .frage fragWer baumEntlassung baumAustritt

/-- **Satz (Baum und Modell):** Der Baum liefert für jeden Fall das Ergebnis der Regeln. -/
theorem baum_wie_modell26 (f : Fall) : auswerten f baum = ausgang f := by
  obtain ⟨a, b, c, d⟩ := f
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-! ## Die Zeichnung -/

def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (dok : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.AngG.Aufloesung19 decl, ris := risUrl dok }

def ausgangId : Ausgang → String
  | .entschaedigung => "entschaedigung"
  | .ermessen => "ermessen"
  | .dienstgeberErsatz => "dgErsatz"
  | .keine => "keine"

def ausgangKnoten : Ausgang → Knoten
  | .entschaedigung => knoten "entschaedigung" "KÜNDIGUNGSENTSCHÄDIGUNG\nbis zum ordentlichen Ende,\ndie ersten 3 Monate ohne Abzug;\nKlage binnen 6 Monaten (§ 34)" .erfuellt
      ``kuendigungsentschaedigung "NOR12092398"
  | .ermessen => knoten "ermessen" "ERMESSEN DES RICHTERS,\nob und wie viel (§ 32);\nKlage binnen 6 Monaten (§ 34)" .ende ``richterErmessen "NOR12092401"
  | .dienstgeberErsatz => knoten "dgErsatz" "SIE HAFTEN für den Schaden;\nEntgelt für Geleistetes nur,\nsoweit nicht wertlos (§ 28)" .verletzt
      ``dienstgeberErsatz "NOR12092397"
  | .keine => knoten "keine" "KEINE Entschädigung\nnach § 29" .ende ``kuendigungsentschaedigung "NOR12092398"

def Baum.kennung : Baum → String
  | .blatt e => ausgangId e
  | .frage f _ _ => f.id

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => { von := f.id, nach := j.kennung, beschriftung := "ja" } :: { von := f.id, nach := n.kennung, beschriftung := "nein" } :: (j.kanten ++ n.kanten)

def diagramm : Diagramm where
  titel := "Fristlos entlassen oder ausgetreten:\nWas steht Ihnen zu, bis wann klagen?\n(§§ 26 bis 34 AngG)"
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "wer" then .anfang else .zwischen) f.decl f.dok) ++
    [Ausgang.entschaedigung, .ermessen, .dienstgeberErsatz, .keine].map ausgangKnoten
  kanten := baum.kanten

theorem fristlos_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fristlos_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Elf Knoten, davon vier Enden. -/
theorem fristlos_diagramm_zaehlen : diagramm.knoten.length = 11 ∧ diagramm.endknoten.length = 4 := by decide +kernel

theorem fristlos_ausgang_beispiele :
    ausgang ⟨true, false, false, false⟩ = .entschaedigung ∧ ausgang ⟨true, false, true, false⟩ = .ermessen ∧
    ausgang ⟨true, true, true, false⟩ = .dienstgeberErsatz ∧ ausgang ⟨true, true, false, false⟩ = .keine ∧
    ausgang ⟨false, false, false, false⟩ = .dienstgeberErsatz ∧ ausgang ⟨false, true, false, false⟩ = .keine ∧
    ausgang ⟨false, true, false, true⟩ = .entschaedigung ∧ ausgang ⟨false, true, true, true⟩ = .ermessen := by decide

/-- Nur die erste Frage ist als Anfang gezeichnet. -/
theorem fristlos_diagramm_anfang : (diagramm.knoten.filter (fun k => k.art == .anfang)).map (·.id) = ["wer"] := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem fristlos_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("wer", "grund27"), ("wer", "grund26"), ("grund27", "schuld28"), ("grund27", "mit32e"), ("schuld28", "dgErsatz"), ("schuld28", "keine"),
       ("mit32e", "ermessen"), ("mit32e", "entschaedigung"), ("grund26", "dg29"), ("grund26", "dgErsatz"), ("dg29", "mit32a"), ("dg29", "keine"),
       ("mit32a", "ermessen"), ("mit32a", "entschaedigung")] := by decide +kernel

end AustrianLawLean.AngG.DiagrammFristlos26
