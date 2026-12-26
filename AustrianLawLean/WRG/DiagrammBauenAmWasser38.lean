import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.BautenAmWasser38

/-!
# Entscheidungsbaum: Bauen am Wasser, brauche ich eine wasserrechtliche Bewilligung? (§§ 38, 40, 41 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite `diagramme/bauen-am-wasser.html`).
Der Satz `baum_wie_modell38` zeigt: Wo das Modell ein Ergebnis hat (nicht offen), liefert der Baum dasselbe. Zitate in `WRG.BautenAmWasser38`.

## Grenzen

* Die erste Frage (was wird gebaut) steht vor den Bäumen und ist nicht bewiesen. §§ 9 und 10 (Nutzung des Wassers) sind nur als Frage genannt, siehe `WRG.DiagrammBewilligung`.
* Die Angaben sind hier ja oder nein: Offene Wertungen (etwa ‚fühlbar‘ oder ‚klein‘) entscheidet der Baum nicht.
* Gerechnet wird für Vorhaben ab dem 31. März 2011. Nicht im Baum: Regelungen des Landes (Baurecht, Naturschutz), § 127 bei anderen Anlagen als Einbauten, § 32.

## Befunde

* **Befund in Alltagssprache (`baum_wie_modell38`):** Ob Sie für ein Bauwerk am Wasser eine wasserrechtliche Bewilligung brauchen, hängt davon ab, was Sie bauen, wo es liegt und ob das Gewässer befahren wird.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zum Bauen am Wasser (§§ 38, 40, 41 WRG) als Diagramm | `baum_wie_modell38`, `bauen_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.WRG.DiagrammBauenAmWasser38

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.BautenAmWasser38

/-- Der Fall nach der Art des Bauwerks. -/
inductive Fall where
  /-- Brücke, Steg, Bau am Ufer, Anlage im Hochwassergebiet und dergleichen (§ 38). -/
  | herstellung (v : Vorhaben) (l : Lage)
  /-- Schutz- oder Regulierungsbau am Gewässer (§ 41). -/
  | schutzbau (typ : Gewaessertyp) (einwirkung unter127 uferschutzFrei : Wertung)
  /-- Entwässerung (§ 40 Abs 1). -/
  | entwaesserung (flaecheM2 : Nat) (nachteil : Wertung)

/-- Das Ergebnis des Baums. -/
inductive Ausgang where
  | bewilligung
  /-- Schon nach § 9 oder § 41 nötig. -/
  | schonAndereBewilligung
  | befreit
  /-- Ohne Bewilligung befugt (§ 41 Abs 3). -/
  | uferschutz
  | keine
  deriving DecidableEq, Repr

/-- Der Stichtag der Zeichnung. -/
def stichtag : Datum := ⟨2026, 1, 1⟩

/-- Das Ergebnis des Modells; `none`: offen. -/
def ausgang : Fall → Option Ausgang
  | .herstellung v l => match bewilligung38 stichtag v l with
    | .bewilligungNach38 => some .bewilligung
    | .befreitNachAbs2 => some .befreit
    | .schonNach9oder41 => some .schonAndereBewilligung
    | .nichtErfasst => some .keine
    | .offen => none
  | .schutzbau t e u f => match bewilligung41 .ja t e u f with
    | .bewilligungNoetig => some .bewilligung
    | .ohneBewilligungBefugt => some .uferschutz
    | .keineNachDieserBestimmung => some .keine
    | .offen => none
  | .entwaesserung f n => match entwaesserung40 f n with
    | .bewilligungNoetig => some .bewilligung
    | .keineNachDieserBestimmung => some .keine
    | .ohneBewilligungBefugt => some .uferschutz
    | .offen => none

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

/-- § 38 Abs 1: erfasst? -/
def fragErfasst : Frage :=
  { id := "erfasst"
    text := "Brücke, Steg, Unterführung,\nEinbau in ein stehendes öffentliches\nGewässer, Bau direkt am Ufer\noder eine andere Anlage im\n30-jährlichen Hochwassergebiet\n(oder mit Regionalprogramm)?\n§ 38 Abs 1 WRG"
    test := fun c => match c with | .herstellung v l => erfasst38 v l != .nein | _ => false
    decl := ``erfasst38, dok := "NOR40127550" }

/-- § 38 Abs 2: befreit? -/
def fragBefreit : Frage :=
  { id := "befreit38"
    text := "Wird die Strecke nicht zur\nSchiff- oder Floßfahrt benutzt und\nist es eine kleine Wirtschaftsbrücke\noder ein kleiner Wirtschaftssteg,\noder eine Drahtüberspannung\nüber 3 m, deren Stützen den Abfluss\nnicht fühlbar stören?\n§ 38 Abs 2 WRG"
    test := fun c => match c with | .herstellung v l => befreitNachAbs2 v l.schiffOderFloss == .ja | _ => false
    decl := ``befreitNachAbs2, dok := "NOR40127550" }

/-- § 38 Abs 1 Ende: schon nach § 9 oder § 41. -/
def fragSchon : Frage :=
  { id := "schon"
    text := "Brauchen Sie schon eine\nBewilligung nach § 9 (Nutzung\ndes Wassers) oder § 41\n(Schutzbau)?"
    test := fun c => match c with | .herstellung _ l => l.schonNach9oder41 == .ja | _ => false
    decl := ``bewilligung38, dok := "NOR40127550" }

/-- § 41 Abs 3. -/
def fragUferschutz : Frage :=
  { id := "uferschutz"
    text := "Sind Sie Ufereigentümer an einem\nnicht befahrenen Fließgewässer und\nverkleiden oder räumen Sie nur\nIhr Ufer?\n§ 41 Abs 3 WRG"
    test := fun c => match c with | .schutzbau _ _ _ f => f == .ja | _ => false
    decl := ``uferschutzOhneBewilligung, dok := "NOR12141176" }

/-- § 127. -/
def frag127 : Frage :=
  { id := "p127"
    text := "Fällt der Bau unter § 127\n(Eisenbahnbau und dergleichen)?"
    test := fun c => match c with | .schutzbau _ _ u _ => u == .ja | _ => false
    decl := ``bewilligung41, dok := "NOR12141176" }

/-- § 41 Abs 1 und 2. -/
def fragOeffentlich : Frage :=
  { id := "einwirkung41"
    text := "Öffentliches Gewässer, oder\nkann der Bau bei einem Privat-\ngewässer auf fremde Rechte oder\nauf Lauf, Höhe oder Beschaffenheit\nfremder oder öffentlicher Gewässer\nwirken?\n§ 41 Abs 1 und 2 WRG"
    test := fun c => match c with | .schutzbau t e _ _ => t == .oeffentlich || e == .ja | _ => false
    decl := ``bewilligung41, dok := "NOR12141176" }

/-- § 40 Abs 1. -/
def fragEntwaesserung : Frage :=
  { id := "entwaesserung"
    text := "Mehr als 3 ha zusammenhängende\nFläche oder Nachteile für die\nGrundwasserverhältnisse des\nVorfluters oder für fremde Rechte\nzu befürchten?\n§ 40 Abs 1 WRG"
    test := fun c => match c with | .entwaesserung f n => decide (30000 < f) || n == .ja | _ => false
    decl := ``entwaesserung40, dok := "NOR40067040" }

/-- Der Baum für die Herstellungen. -/
def baumHerstellung : Baum := .frage fragErfasst (.frage fragBefreit (.blatt .befreit) (.frage fragSchon (.blatt .schonAndereBewilligung) (.blatt .bewilligung))) (.blatt .keine)

/-- Der Baum für Schutzbauten. -/
def baumSchutzbau : Baum := .frage fragUferschutz (.blatt .uferschutz) (.frage frag127 (.blatt .keine) (.frage fragOeffentlich (.blatt .bewilligung) (.blatt .keine)))

/-- Der Baum für die Entwässerung. -/
def baumEntwaesserung : Baum := .frage fragEntwaesserung (.blatt .bewilligung) (.blatt .keine)

/-- Der Baum zum Fall. -/
def baum : Fall → Baum
  | .herstellung _ _ => baumHerstellung
  | .schutzbau _ _ _ _ => baumSchutzbau
  | .entwaesserung _ _ => baumEntwaesserung

/-- **Satz (Baum und Modell):** Hat das Modell ein Ergebnis, liefert der Baum dasselbe. -/
theorem baum_wie_modell38 (c : Fall) (a : Ausgang) (h : ausgang c = some a) : auswerten c (baum c) = a := by
  cases c with
  | herstellung v l =>
      have hd : ¬Datum.lt stichtag ⟨2011, 3, 31⟩ = true := by decide
      by_cases h1 : erfasst38 v l = .nein
      · have hb : bewilligung38 stichtag v l = .nichtErfasst := by simp [bewilligung38, hd, h1]
        simp [ausgang, hb] at h
        simp [baum, baumHerstellung, auswerten, fragErfasst, h1, ← h]
      · by_cases h2 : befreitNachAbs2 v l.schiffOderFloss = .ja
        · have hb : bewilligung38 stichtag v l = .befreitNachAbs2 := by simp [bewilligung38, hd, h1, h2]
          simp [ausgang, hb] at h
          simp [baum, baumHerstellung, auswerten, fragErfasst, fragBefreit, h1, h2, ← h]
        · by_cases h3 : l.schonNach9oder41 = .ja
          · have hb : bewilligung38 stichtag v l = .schonNach9oder41 := by simp [bewilligung38, hd, h1, h2, h3]
            simp [ausgang, hb] at h
            simp [baum, baumHerstellung, auswerten, fragErfasst, fragBefreit, fragSchon, h1, h2, h3, ← h]
          · have hb : bewilligung38 stichtag v l = .bewilligungNach38 ∨ bewilligung38 stichtag v l = .offen := by
              unfold bewilligung38
              rw [ite_eq_right hd, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3]
              dsimp only
              split
              · exact Or.inr rfl
              · exact Or.inl rfl
            rcases hb with hb | hb
            · simp [ausgang, hb] at h
              simp [baum, baumHerstellung, auswerten, fragErfasst, fragBefreit, fragSchon, h1, h2, h3, ← h]
            · simp [ausgang, hb] at h
  | schutzbau t e u f =>
      cases t <;> cases e <;> cases u <;> cases f <;>
        simp [ausgang, bewilligung41] at h <;> subst h <;> rfl
  | entwaesserung f n =>
      cases n <;> by_cases hf : 30000 < f <;>
        simp [ausgang, entwaesserung40, Wertung.ofBool, Wertung.oder, hf] at h <;> subst h <;>
        simp [baum, baumEntwaesserung, auswerten, fragEntwaesserung, hf]

/-! ## Die Zeichnung -/

/-- Ein Knoten mit Link auf eine Deklaration und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (dok : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.WRG.BautenAmWasser38 decl, ris := risUrl dok }

/-- Kennung zum Ergebnis. -/
def ausgangId : Ausgang → String
  | .bewilligung => "bewilligung"
  | .schonAndereBewilligung => "schonAndere"
  | .befreit => "befreit"
  | .uferschutz => "frei41"
  | .keine => "keine"

/-- Der Endknoten zum Ergebnis; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Ausgang → Knoten
  | .bewilligung => knoten "bewilligung" "BEWILLIGUNG NÖTIG\nder Wasserrechtsbehörde,\nneben der Baubewilligung" .verletzt ``bewilligung38 "NOR40127550"
  | .schonAndereBewilligung => knoten "schonAndere" "SCHON BEWILLIGUNGSPFLICHTIG\nnach § 9 oder § 41;\n§ 38 kommt nicht hinzu" .ende ``bewilligung38 "NOR40127550"
  | .befreit => knoten "befreit" "BEFREIT nach § 38 Abs 2;\nandere Bewilligungen und\nRechte bleiben unberührt" .erfuellt ``befreitNachAbs2 "NOR40127550"
  | .uferschutz => knoten "frei41" "OHNE BEWILLIGUNG\nbefugt nach § 41 Abs 3" .erfuellt ``uferschutzOhneBewilligung "NOR12141176"
  | .keine => knoten "keine" "KEINE BEWILLIGUNG\nnach dieser Bestimmung;\nandere bleiben unberührt" .ende ``bewilligung38 "NOR40127550"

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
  titel := "Bauen am Wasser:\nBrauche ich eine wasserrechtliche\nBewilligung? (§§ 38, 40, 41 WRG)"
  richtung := .obenUnten
  knoten := [knoten "was" "Was wollen Sie bauen?" .anfang ``bewilligung38 "NOR40127550"] ++
    (baumHerstellung.fragen ++ baumSchutzbau.fragen ++ baumEntwaesserung.fragen).map (fun f => knoten f.id f.text .zwischen f.decl f.dok) ++
    [Ausgang.bewilligung, .schonAndereBewilligung, .befreit, .uferschutz, .keine].map ausgangKnoten
  kanten := [{ von := "was", nach := baumHerstellung.kennung, beschriftung := "Brücke, Steg,\nBau am Ufer,\nandere Anlage" },
    { von := "was", nach := baumSchutzbau.kennung, beschriftung := "Schutz- oder\nRegulierungsbau" },
    { von := "was", nach := baumEntwaesserung.kennung, beschriftung := "Entwässerung" }] ++
    baumHerstellung.kanten ++ baumSchutzbau.kanten ++ baumEntwaesserung.kanten

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem bauen_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem bauen_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Dreizehn Knoten, davon fünf Enden. -/
theorem bauen_diagramm_zaehlen : diagramm.knoten.length = 13 ∧ diagramm.endknoten.length = 5 := by decide +kernel

/-- Die Ergebnisse des Modells im Baum: Schutzbau, Uferschutz und Entwässerung, jeweils mit und ohne Bewilligung. -/
theorem bauen_ausgang_beispiele :
    ausgang (.schutzbau .oeffentlich .nein .nein .nein) = some .bewilligung ∧ ausgang (.schutzbau .oeffentlich .nein .nein .ja) = some .uferschutz ∧
    ausgang (.schutzbau .privat .nein .nein .nein) = some .keine ∧ ausgang (.entwaesserung 40000 .nein) = some .bewilligung ∧
    ausgang (.entwaesserung 100 .nein) = some .keine := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem bauen_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("was", "erfasst"), ("was", "uferschutz"), ("was", "entwaesserung"), ("erfasst", "befreit38"), ("erfasst", "keine"), ("befreit38", "befreit"),
       ("befreit38", "schon"), ("schon", "schonAndere"), ("schon", "bewilligung"), ("uferschutz", "frei41"), ("uferschutz", "p127"), ("p127", "keine"),
       ("p127", "einwirkung41"), ("einwirkung41", "bewilligung"), ("einwirkung41", "keine"), ("entwaesserung", "bewilligung"), ("entwaesserung", "keine")] := by
  decide +kernel

end AustrianLawLean.WRG.DiagrammBauenAmWasser38
