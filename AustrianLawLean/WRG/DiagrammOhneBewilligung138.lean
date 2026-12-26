import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.Herstellung138

/-!
# Entscheidungsbaum: Ohne Bewilligung am Wasser gebaut, was droht? (§ 138 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite `diagramme/ohne-bewilligung-am-wasser.html`).
Der Satz `baum_wie_modell138` zeigt: Der Baum liefert für jeden Fall dasselbe wie das Modell. Zitate in `WRG.Herstellung138`.

## Grenzen

* Nur eine Neuerung (ein Bauwerk oder eine Anlage), die eine wasserrechtliche Bewilligung gebraucht hätte. Ablagerungen, Bodenverunreinigungen, unterlassene Arbeiten und Abweichungen von einer bewilligten Anlage (§ 121) sind nicht gefragt.
* Sehr alte Anlagen können nach § 142 oder Art 2 Abs 3 als bewilligt gelten; ob eine Bewilligung fehlt, ist Voraussetzung des Baums. Neben der Beseitigung droht Strafe nach § 137.
* Entstanden seit dem 1. Juli 1990; für ältere Sachen gelten für den Eigentümer zusätzliche Voraussetzungen.
* Die Antworten sind ja oder nein: Offene Wertungen (öffentliches Interesse, Gefahr, Bewilligung ausgeschlossen) entscheidet der Baum nicht.
* Nicht im Baum: die Verwaltungsstrafe (§ 137) und Klagen bei Gericht.

## Befunde

* **Befund in Alltagssprache (`baum_wie_modell138`):** Was die Behörde nach einem Schwarzbau am Wasser verlangen kann, hängt davon ab, wer gebaut hat oder die Anlage nutzt, ob ein öffentliches Interesse oder ein Betroffener die Beseitigung verlangt und ob eine Bewilligung noch möglich ist.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zum Schwarzbau am Wasser (§ 138 WRG) als Diagramm | `baum_wie_modell138`, `ohne_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.WRG.DiagrammOhneBewilligung138

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Herstellung138

deriving instance BEq for AustrianLawLean.Grundlagen.Diagramm.Knoten, AustrianLawLean.Grundlagen.Diagramm.Kante

/-- Die Antworten zum Fall. -/
structure Fall where
  /-- Sie haben selbst gebaut oder bauen lassen. -/
  selbst : Bool
  /-- Sie behalten die Anlage und nutzen oder erhalten sie selbst (bloßes Stehenlassen ist nein). -/
  nutzt : Bool
  oeffentlich : Bool
  betroffenerVerlangt : Bool
  ausgeschlossen : Bool
  gefahr : Bool
  /-- Wer gebaut hat, kann beauftragt oder zum Kostenersatz herangezogen werden. -/
  erbauerGreifbar : Bool
  gestattet : Bool

/-- Das Ergebnis des Baums. -/
inductive Ausgang where
  | beseitigen
  | sofort
  | alternativ
  | keineBewilligungMoeglich
  | ersatzweise
  | nichtGegenSie
  deriving DecidableEq, Repr

/-- Der Stichtag der Zeichnung. -/
def stichtag : Datum := ⟨2026, 1, 1⟩

/-- Die Angaben zum Eigentümer im Modell. -/
def Fall.eigentuemer (c : Fall) : Eigentuemer :=
  { primaerHeranziehbar := Wertung.ofBool c.erbauerGreifbar, ausdruecklichGestattet := Wertung.ofBool c.gestattet, zugestimmt := .nein, freiwilligGeduldet := .nein,
    zumutbareAbwehrUnterlassen := .nein, aufEigenemBodenAusdruecklichGestattet := .nein, vorteilDurchVerguetung := .nein }

/-- Das Ergebnis des Modells; `none`: offen. -/
def ausgang (c : Fall) : Option Ausgang :=
  if uebertreter (Wertung.ofBool c.selbst) (Wertung.ofBool c.nutzt) = .ja then
    match auftrag stichtag (uebertreter (Wertung.ofBool c.selbst) (Wertung.ofBool c.nutzt)) .neuerung (Wertung.ofBool c.oeffentlich) (Wertung.ofBool c.betroffenerVerlangt) .ja .nein (Wertung.ofBool c.ausgeschlossen) with
    | some .nachAbs1 => if sofortmassnahme .nachAbs1 (Wertung.ofBool c.gefahr) .nein = .ja then some .sofort else some .beseitigen
    | some .alternativ => some .alternativ
    | some .keinAlternativauftrag => some .keineBewilligungMoeglich
    | _ => none
  else
    match eigentuemerHaftung138 stichtag (some ⟨2010, 1, 1⟩) .neuerung (Wertung.ofBool c.oeffentlich) .eigentuemer c.eigentuemer with
    | some .kann => some .ersatzweise
    | some .nicht => some .nichtGegenSie
    | _ => none

/-- Eine Frage mit Test auf den Fall. -/
structure Frage where
  id : String
  text : String
  test : Fall → Bool
  decl : Lean.Name

/-- Ein Ergebnis oder eine Frage mit ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (e : Ausgang)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Prüfer: den Fragen folgen. -/
def auswerten (c : Fall) : Baum → Ausgang
  | .blatt e => e
  | .frage f j n => if f.test c then auswerten c j else auswerten c n

def fragSelbst : Frage :=
  { id := "selbst", text := "Haben Sie selbst gebaut\noder bauen lassen?\n§ 138 Abs 1 und 4 WRG", test := fun c => c.selbst, decl := ``auftrag }

def fragNutzt : Frage :=
  { id := "nutzt", text := "Nutzen oder erhalten Sie die\nAnlage selbst?\nNur stehen lassen: nein\n§ 138 Abs 1 WRG", test := fun c => c.nutzt, decl := ``uebertreter }

def fragVerlangt : Frage :=
  { id := "verlangt", text := "Verlangt das öffentliche Interesse\ndie Beseitigung, oder verlangt\nsie jemand mit einem bestehenden\nRecht, Fischerei- oder\nEinforstungsrecht?\n§ 138 Abs 1 und 6 WRG", test := fun c => c.oeffentlich || c.betroffenerVerlangt, decl := ``auftrag }

def fragGefahr : Frage :=
  { id := "gefahr", text := "Droht Gefahr für Leben oder\nGesundheit von Menschen oder\nfür die Umwelt?\n§ 138 Abs 3 WRG", test := fun c => c.gefahr, decl := ``sofortmassnahme }

def fragAusgeschlossen : Frage :=
  { id := "ausgeschlossen", text := "Ist eine nachträgliche\nBewilligung von vornherein\nausgeschlossen?", test := fun c => c.ausgeschlossen, decl := ``auftrag }

def fragGreifbar : Frage :=
  { id := "greifbar", text := "Kann die Behörde den Erbauer\nheranziehen oder die Kosten\nvon ihm verlangen?\n§ 138 Abs 4 WRG", test := fun c => c.erbauerGreifbar, decl := ``eigentuemerHaftung138 }

def fragOeffentlich : Frage :=
  { id := "oeffentlich4", text := "Verlangt das öffentliche\nInteresse die Beseitigung?\n§ 138 Abs 4 WRG", test := fun c => c.oeffentlich, decl := ``eigentuemerHaftung138 }

def fragGestattet : Frage :=
  { id := "gestattet", text := "Haben Sie die Neuerung\nausdrücklich gestattet?\n§ 138 Abs 4 WRG", test := fun c => c.gestattet, decl := ``voraussetzung }

/-- Der Teilbaum für den Übertreter. -/
def baumUebertreter : Baum :=
  .frage fragVerlangt
    (.frage fragGefahr (.blatt .sofort) (.blatt .beseitigen))
    (.frage fragAusgeschlossen (.blatt .keineBewilligungMoeglich) (.blatt .alternativ))

/-- Der Baum. Wer nur nutzt oder erhält, kommt auf denselben Teilbaum wie wer gebaut hat. -/
def baum : Baum :=
  .frage fragSelbst baumUebertreter
    (.frage fragNutzt baumUebertreter
      (.frage fragGreifbar (.blatt .nichtGegenSie)
        (.frage fragOeffentlich (.frage fragGestattet (.blatt .ersatzweise) (.blatt .nichtGegenSie)) (.blatt .nichtGegenSie))))

/-- **Satz (Baum und Modell):** Der Baum liefert für jeden Fall dasselbe wie das Modell. -/
theorem baum_wie_modell138 (c : Fall) : ausgang c = some (auswerten c baum) := by
  obtain ⟨s, n, o, v, a, g, p, z⟩ := c
  cases s <;> cases n <;> cases o <;> cases v <;> cases a <;> cases g <;> cases p <;> cases z <;> rfl

/-! ## Die Zeichnung -/

/-- Ein Knoten mit Link auf eine Deklaration und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.WRG.Herstellung138 decl, ris := risUrl "NOR12143823" }

/-- Kennung zum Ergebnis. -/
def ausgangId : Ausgang → String
  | .beseitigen => "beseitigen"
  | .sofort => "sofort"
  | .alternativ => "alternativ"
  | .keineBewilligungMoeglich => "keinAlternativ"
  | .ersatzweise => "ersatz"
  | .nichtGegenSie => "nichtSie"

/-- Der Endknoten zum Ergebnis; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Ausgang → Knoten
  | .beseitigen => knoten "beseitigen" "BESEITIGEN auf eigene\nKosten, ohne Wahl\n(§ 138 Abs 1)" .verletzt ``auftrag
  | .sofort => knoten "sofort" "BESEITIGEN, und die Behörde\nordnet Sofortmaßnahmen an\n(§ 138 Abs 1 und 3)" .verletzt ``sofortmassnahme
  | .alternativ => knoten "alternativ" "WAHL in angemessener Frist:\nBewilligung beantragen oder\nbeseitigen (§ 138 Abs 2)" .erfuellt ``auftrag
  | .keineBewilligungMoeglich => knoten "keinAlternativ" "KEINE WAHL: eine Bewilligung\nscheidet von vornherein aus;\nes läuft auf die\nBeseitigung hinaus" .ende ``auftrag
  | .ersatzweise => knoten "ersatz" "SIE können ersatzweise\nden Auftrag oder die Kosten\nbekommen (§ 138 Abs 4)" .verletzt ``eigentuemerHaftung138
  | .nichtGegenSie => knoten "nichtSie" "KEIN Auftrag an Sie nach\n§ 138 Abs 4; der Erbauer\nbleibt verpflichtet" .ende ``eigentuemerHaftung138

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
  titel := "Ohne Bewilligung am Wasser gebaut:\nWas droht? (§ 138 WRG)"
  richtung := .obenUnten
  knoten := [knoten "was" "Ein Bauwerk am Wasser\nohne die nötige Bewilligung\n(sehr alte Anlagen können als\nbewilligt gelten; dazu\ndroht Strafe, § 137)" .anfang ``auftrag] ++
    (baum.fragen.map (fun f => knoten f.id f.text .zwischen f.decl)).eraseDups ++
    [Ausgang.beseitigen, .sofort, .alternativ, .keineBewilligungMoeglich, .ersatzweise, .nichtGegenSie].map ausgangKnoten
  kanten := { von := "was", nach := baum.kennung, beschriftung := "" } :: baum.kanten.eraseDups

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem ohne_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem ohne_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Fünfzehn Knoten, davon sechs Enden. -/
theorem ohne_diagramm_zaehlen : diagramm.knoten.length = 15 ∧ diagramm.endknoten.length = 6 := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem ohne_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("was", "selbst"), ("selbst", "verlangt"), ("selbst", "nutzt"), ("verlangt", "gefahr"), ("verlangt", "ausgeschlossen"),
       ("gefahr", "sofort"), ("gefahr", "beseitigen"), ("ausgeschlossen", "keinAlternativ"), ("ausgeschlossen", "alternativ"),
       ("nutzt", "verlangt"), ("nutzt", "greifbar"), ("greifbar", "nichtSie"), ("greifbar", "oeffentlich4"), ("oeffentlich4", "gestattet"),
       ("oeffentlich4", "nichtSie"), ("gestattet", "ersatz"), ("gestattet", "nichtSie")] := by
  decide +kernel

end AustrianLawLean.WRG.DiagrammOhneBewilligung138
