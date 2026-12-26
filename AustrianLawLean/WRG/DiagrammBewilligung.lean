import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.Benutzung

/-!
# Entscheidungsbaum: Brauche ich eine wasserrechtliche Bewilligung? (§§ 8 bis 10 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite `diagramme/wasserbewilligung.html`).
Der Satz `baum_wie_modell` zeigt für jeden Fall, dass `auswerten` dasselbe liefert wie `Benutzung.beurteile` und `Benutzung.beurteileGrundwasser` (§§ 8 bis 10 WRG, Zitate dort).

## Grenzen

* Die erste Frage (woraus wird genutzt) steht vor den Bäumen und ist nicht bewiesen. Ob das Gewässer öffentlich oder privat ist, sagt `WRG.Gewaesser1.status`. Ein Brunnen steht beim Grundwasser.
* Die Angaben sind hier zweiwertig: Eine unbekannte Angabe kennt dieser Baum nicht.
* Nur die §§ 8 bis 10: Andere Bewilligungen und Verbote (etwa §§ 8 Abs 4, 15 Abs 4, 31c, 32, 34, 38 und das Naturschutzrecht der Länder), Werkskanäle (§ 8 Abs 3) und Anzeigepflichten sind nicht im Baum.

## Befunde

* **Befund in Alltagssprache (`baum_wie_modell`):** Ob Sie eine Bewilligung brauchen, hängt davon ab, ob das Wasser öffentlich, privat oder Grundwasser ist und ob Sie eine Anlage bauen oder ändern.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zur wasserrechtlichen Bewilligung der Wasserbenutzung als Diagramm | `baum_wie_modell`, `wasser_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.WRG.DiagrammBewilligung

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl hatKante alleKnotenVerlinkt)
open AustrianLawLean.WRG.Benutzung

/-- Der Fall, nach der Herkunft des Wassers. -/
inductive Fall where
  /-- `anlage`: Eine zur Benutzung dienende Anlage wird errichtet oder geändert. -/
  | oeffentlich (b : Benutzung) (anlage : Bool)
  /-- `flussBachSee`: Es ist ein privater Fluss, Bach oder See (sonst etwa ein Teich). -/
  | privat (flussBachSee : Bool) (b : Benutzung) (einflussMoeglich anlage : Bool)
  | grundwasser (g : Grundwassernutzung)

/-- Die Gewässerart zum privaten Fall. -/
def privatArt (flussBachSee : Bool) : Gewaesser := if flussBachSee then .privatFlussBachSee else .privatSonstiges

/-- Das Ergebnis des Baums. -/
inductive Ausgang where
  /-- Gemeingebrauch: keine Bewilligung nach den §§ 9 und 10. -/
  | gemeingebrauch
  /-- Keine Bewilligung nach § 9 Abs 2; anderes bleibt unberührt. -/
  | keineNachParagraph9
  /-- Keine Bewilligung nach § 10 Abs 1; anderes bleibt unberührt. -/
  | keineNachParagraph10
  /-- Bewilligung der Wasserrechtsbehörde erforderlich. -/
  | bewilligung
  deriving DecidableEq, Repr

/-- Das Ergebnis des Modells. -/
def ausgang : Fall → Ausgang
  | .oeffentlich b a => match beurteile .oeffentlich b false a with
    | .gemeingebrauch => .gemeingebrauch
    | .bewilligungspflichtig => .bewilligung
    | .keineBewilligungNachParagraph9 => .keineNachParagraph9
  | .privat f b e a => match beurteile (privatArt f) b e a with
    | .gemeingebrauch => .gemeingebrauch
    | .bewilligungspflichtig => .bewilligung
    | .keineBewilligungNachParagraph9 => .keineNachParagraph9
  | .grundwasser g => match beurteileGrundwasser g with
    | .keineBewilligungNachParagraph10 => .keineNachParagraph10
    | .bewilligungspflichtig => .bewilligung

/-- Eine Frage mit Test auf den Fall. -/
structure Frage where
  id : String
  text : String
  test : Fall → Bool
  decl : Lean.Name
  dok : String

/-- Ein Ergebnis oder eine Frage mit ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (e : Ausgang)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Prüfer: den Fragen folgen. -/
def auswerten (v : Fall) : Baum → Ausgang
  | .blatt e => e
  | .frage f j n => if f.test v then auswerten v j else auswerten v n

/-- § 8 Abs 1: alle sieben Merkmale. -/
def fragGemeingebrauch : Frage :=
  { id := "gemeingebrauch"
    text := "Gemeingebrauch ohne neue\noder geänderte Anlage?\nAlles trifft zu:\n• gewöhnlich\n• ohne besondere Vorrichtungen\n• andere können es ebenso\n• Wasserlauf, Beschaffenheit,\nUfer nicht gefährdet\n• kein Recht verletzt\n• kein öffentliches Interesse\nbeeinträchtigt\n• niemand geschädigt\n• keine Anlage errichtet\noder geändert\n§§ 8 Abs 1, 9 Abs 1 WRG"
    test := fun v => match v with | .oeffentlich b a => istGemeingebrauchOeffentlich b && !a | _ => false
    decl := ``istGemeingebrauchOeffentlich, dok := "NOR12141085" }

/-- § 8 Abs 2: Tränken und Schöpfen. -/
def fragHandgefaess : Frage :=
  { id := "handgefaess"
    text := "Privater Fluss, Bach oder See\n(kein Teich) und nur Tränken\noder Schöpfen mit Handgefäßen,\nohne Verletzung von Rechten oder\nöffentlicher oder privater\nInteressen, über erlaubte Zugänge\nund ohne neue oder geänderte\nAnlage?\n§ 8 Abs 2 WRG"
    test := fun v => match v with | .privat f b _ a => f && istGestattetPrivat b && !a | _ => false
    decl := ``istGestattetPrivat, dok := "NOR12141085" }

/-- § 9 Abs 2: Einfluss möglich. -/
def fragEinfluss : Frage :=
  { id := "einfluss"
    text := "Kann die Benutzung oder die\nAnlage dafür fremde Rechte\nberühren, über die Verbindung\nmit öffentlichen oder fremden\nGewässern Gefälle, Lauf,\nBeschaffenheit (auch gesundheits-\nschädlich) oder Wasserstand\nbeeinflussen, die Ufer gefährden\noder fremde Grundstücke\nüberschwemmen oder versumpfen?\n§ 9 Abs 2 WRG"
    test := fun v => match v with | .privat _ _ e _ => e | _ => false
    decl := ``beurteile, dok := "NOR12141150" }

/-- § 10 Abs 3: artesisch. -/
def fragArtesisch : Frage :=
  { id := "artesisch", text := "Ist es ein\nartesischer Brunnen?\n§ 10 Abs 3 WRG"
    test := fun v => match v with | .grundwasser g => g.artesisch | _ => false
    decl := ``beurteileGrundwasser, dok := "NOR12141151" }

/-- § 10 Abs 1: die Befreiung. -/
def fragBefreiung : Frage :=
  { id := "befreiung"
    text := "Sind Sie Grundeigentümer,\nfür den notwendigen Haus-\nund Wirtschaftsbedarf,\nund: nur handbetrieben\noder Entnahme angemessen\nzum eigenen Grund?\n§ 10 Abs 1 WRG"
    test := fun v => match v with
      | .grundwasser g => g.grundeigentuemer && g.notwendigerHausUndWirtschaftsbedarf && (g.nurHandbetriebeneFoerderung || g.angemessenZumEigenenGrund)
      | _ => false
    decl := ``beurteileGrundwasser, dok := "NOR12141151" }

/-- Der Baum für öffentliche Gewässer. -/
def baumOeffentlich : Baum := .frage fragGemeingebrauch (.blatt .gemeingebrauch) (.blatt .bewilligung)

/-- Der Baum für private Gewässer. -/
def baumPrivat : Baum := .frage fragHandgefaess (.blatt .gemeingebrauch) (.frage fragEinfluss (.blatt .bewilligung) (.blatt .keineNachParagraph9))

/-- Der Baum für das Grundwasser. -/
def baumGrundwasser : Baum := .frage fragArtesisch (.blatt .bewilligung) (.frage fragBefreiung (.blatt .keineNachParagraph10) (.blatt .bewilligung))

/-- Der Baum zum Fall. -/
def baum : Fall → Baum
  | .oeffentlich _ _ => baumOeffentlich
  | .privat _ _ _ _ => baumPrivat
  | .grundwasser _ => baumGrundwasser

/-- **Satz (Baum und Modell):** Für jeden Fall liefert der gezeichnete Baum dasselbe wie das Modell. -/
theorem baum_wie_modell (v : Fall) : auswerten v (baum v) = ausgang v := by
  cases v with
  | oeffentlich b a =>
      cases h : istGemeingebrauchOeffentlich b <;> cases a <;> simp [baum, baumOeffentlich, auswerten, ausgang, beurteile, fragGemeingebrauch, h]
  | privat f b e a =>
      cases h : istGestattetPrivat b <;> cases f <;> cases e <;> cases a <;>
        simp [baum, baumPrivat, auswerten, ausgang, beurteile, privatArt, fragHandgefaess, fragEinfluss, h]
  | grundwasser g =>
      cases ha : g.artesisch <;>
        cases h : (g.grundeigentuemer && g.notwendigerHausUndWirtschaftsbedarf && (g.nurHandbetriebeneFoerderung || g.angemessenZumEigenenGrund)) <;>
        simp [baum, baumGrundwasser, auswerten, ausgang, beurteileGrundwasser, fragArtesisch, fragBefreiung, ha, h]

/-! ## Die Zeichnung -/

/-- Ein Knoten mit Link auf eine Deklaration von `Benutzung` und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (dok : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.WRG.Benutzung decl, ris := risUrl dok }

/-- Kennung zum Ergebnis. -/
def ausgangId : Ausgang → String
  | .gemeingebrauch => "frei"
  | .keineNachParagraph9 => "frei9"
  | .keineNachParagraph10 => "frei10"
  | .bewilligung => "bewilligung"

/-- Der Endknoten zum Ergebnis; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Ausgang → Knoten
  | .gemeingebrauch => knoten "frei" "KEINE BEWILLIGUNG\nNACH §§ 9, 10\nGemeingebrauch,\nunentgeltlich (§ 8 WRG)" .erfuellt ``beurteile "NOR12141085"
  | .keineNachParagraph9 => knoten "frei9" "KEINE BEWILLIGUNG\nNACH § 9\nDie Nutzung steht den\nEigentümern zu (§ 5 Abs 2);\nandere Bewilligungen und\nRechte bleiben unberührt" .ende ``beurteile "NOR12141150"
  | .keineNachParagraph10 => knoten "frei10" "KEINE BEWILLIGUNG\nNACH § 10\nAndere Bewilligungen\nbleiben unberührt" .ende ``beurteileGrundwasser "NOR12141151"
  | .bewilligung => knoten "bewilligung" "BEWILLIGUNG NÖTIG\nder Wasserrechtsbehörde\n§§ 9, 10 WRG" .verletzt ``beurteile "NOR12141150"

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

/-- Das Diagramm: die erste Frage, dann die drei Bäume. -/
def diagramm : Diagramm where
  titel := "Brauche ich eine\nwasserrechtliche Bewilligung?\n(Wasser nutzen, §§ 8 bis 10 WRG)"
  richtung := .obenUnten
  knoten := [knoten "woher" "Woraus wollen Sie\nWasser nutzen?" .anfang ``beurteile "NOR12141150"] ++
    (baumOeffentlich.fragen ++ baumPrivat.fragen ++ baumGrundwasser.fragen).map (fun f => knoten f.id f.text .zwischen f.decl f.dok) ++
    [Ausgang.gemeingebrauch, .keineNachParagraph9, .keineNachParagraph10, .bewilligung].map ausgangKnoten
  kanten := [{ von := "woher", nach := baumOeffentlich.kennung, beschriftung := "öffentliches\nGewässer" },
    { von := "woher", nach := baumPrivat.kennung, beschriftung := "privates\nGewässer" },
    { von := "woher", nach := baumGrundwasser.kennung, beschriftung := "Grundwasser,\nBrunnen" }] ++
    baumOeffentlich.kanten ++ baumPrivat.kanten ++ baumGrundwasser.kanten

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem wasser_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem wasser_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- **Alle Pfeile.** -/
theorem wasser_pfeile : diagramm.kanten.map (fun k => (k.von, k.nach)) =
    [ ("woher", "gemeingebrauch"), ("woher", "handgefaess"), ("woher", "artesisch"),
      ("gemeingebrauch", "frei"), ("gemeingebrauch", "bewilligung"),
      ("handgefaess", "frei"), ("handgefaess", "einfluss"), ("einfluss", "bewilligung"), ("einfluss", "frei9"),
      ("artesisch", "bewilligung"), ("artesisch", "befreiung"), ("befreiung", "frei10"), ("befreiung", "bewilligung") ] := by
  decide +kernel

/-- Zehn Knoten, davon vier Enden. -/
theorem wasser_diagramm_zaehlen : diagramm.knoten.length = 10 ∧ diagramm.endknoten.length = 4 := by decide +kernel

end AustrianLawLean.WRG.DiagrammBewilligung
