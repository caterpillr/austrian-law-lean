import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.BautenAmWasser38

/-!
# Entscheidungsbaum: Bauen am Wasser, brauche ich eine wasserrechtliche Bewilligung? (§§ 38, 40, 41 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite `diagramme/bauen-am-wasser.html`).
Der Satz `baum_wie_modell38` zeigt: Wo das Modell ein Ergebnis hat (nicht offen), liefert der Baum dasselbe. Zitate in `WRG.BautenAmWasser38`.

## Grenzen

* Ein Schutzbau läuft, wenn § 41 keine Bewilligung verlangt, in die Fragen des § 38 weiter; wo das Gesetz offen lässt, ob § 38 gilt (§ 41 Abs 3, § 127), endet der Baum in ‚offen‘.
* Nicht gefragt: Tunnel und Stollen (§ 40 Abs 2), Drahtüberspannungen außerhalb des Hochwassergebiets (im Modell offen), § 38 bei der Entwässerung.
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
  /-- Schutz- oder Regulierungsbau am Gewässer (§ 41); `v` und `l` sind für die Prüfung nach § 38 daneben (`l.unter127` gilt für beide). -/
  | schutzbau (typ : Gewaessertyp) (einwirkung uferschutzFrei : Wertung) (v : Vorhaben) (l : Lage)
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
  /-- Das Gesetz lässt offen, ob daneben die Bewilligung nach § 38 nötig ist. -/
  | ungeklaert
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
  | .schutzbau t e f v l => match schutzbauMit38 stichtag .ja t e f v l with
    | .bewilligungNach41 => some .bewilligung
    | .bewilligungNach38 => some .bewilligung
    | .befreitNachAbs2 => some .befreit
    | .schonNach9oder41 => some .schonAndereBewilligung
    | .ohneBewilligungBefugt => some .uferschutz
    | .keine => some .keine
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

/-- Vorhaben und Lage, soweit § 38 geprüft wird. -/
def Fall.lage38 : Fall → Option (Vorhaben × Lage)
  | .herstellung v l => some (v, l)
  | .schutzbau _ _ _ v l => some (v, l)
  | .entwaesserung _ _ => none

/-- § 38 Abs 1: erfasst? -/
def fragErfasst : Frage :=
  { id := "erfasst"
    text := "Brücke, Steg, Unterführung,\nEinbau in ein stehendes öffentliches\nGewässer, Bau direkt am Ufer\noder eine andere Anlage im\n30-jährlichen Hochwassergebiet\n(oder mit Regionalprogramm)?\n§ 38 Abs 1 WRG"
    test := fun c => match c.lage38 with | some (v, l) => erfasst38 v l != .nein | none => false
    decl := ``erfasst38, dok := "NOR40127550" }

/-- § 38 Abs 2: befreit? -/
def fragBefreit : Frage :=
  { id := "befreit38"
    text := "Wird die Strecke nicht zur\nSchiff- oder Floßfahrt benutzt und\nist es eine kleine Wirtschaftsbrücke\noder ein kleiner Wirtschaftssteg,\noder eine Drahtüberspannung\nüber 3 m, deren Stützen den Abfluss\nnicht fühlbar stören?\n§ 38 Abs 2 WRG"
    test := fun c => match c.lage38 with | some (v, l) => befreitNachAbs2 v l.schiffOderFloss == .ja | none => false
    decl := ``befreitNachAbs2, dok := "NOR40127550" }

/-- § 38 Abs 1 Ende: schon nach § 9 oder § 41. -/
def fragSchon : Frage :=
  { id := "schon"
    text := "Brauchen Sie schon eine\nBewilligung nach § 9 (Nutzung\ndes Wassers) oder § 41\n(Schutzbau)?"
    test := fun c => match c.lage38 with | some (_, l) => l.schonNach9oder41 == .ja | none => false
    decl := ``bewilligung38, dok := "NOR40127550" }

/-- § 41 Abs 3. -/
def fragUferschutz : Frage :=
  { id := "uferschutz"
    text := "Sind Sie Ufereigentümer an einem\nnicht befahrenen Fließgewässer und\nverkleiden oder räumen Sie nur\nIhr Ufer?\n§ 41 Abs 3 WRG"
    test := fun c => match c with | .schutzbau _ _ f _ _ => f == .ja | _ => false
    decl := ``uferschutzOhneBewilligung, dok := "NOR12141176" }

/-- § 127. -/
def frag127 : Frage :=
  { id := "p127"
    text := "Fällt der Bau unter § 127\n(Eisenbahnbau und dergleichen)?"
    test := fun c => match c with | .schutzbau _ _ _ _ l => l.unter127 == .ja | _ => false
    decl := ``bewilligung41, dok := "NOR12141176" }

/-- § 41 Abs 1 und 2. -/
def fragOeffentlich : Frage :=
  { id := "einwirkung41"
    text := "Öffentliches Gewässer, oder\nkann der Bau bei einem Privat-\ngewässer auf fremde Rechte oder\nauf Lauf, Höhe oder Beschaffenheit\nfremder oder öffentlicher Gewässer\nwirken?\n§ 41 Abs 1 und 2 WRG"
    test := fun c => match c with | .schutzbau t e _ _ _ => t == .oeffentlich || e == .ja | _ => false
    decl := ``bewilligung41, dok := "NOR12141176" }

/-- § 40 Abs 1. -/
def fragEntwaesserung : Frage :=
  { id := "entwaesserung"
    text := "Mehr als 3 ha zusammenhängende\nFläche oder Nachteile für die\nGrundwasserverhältnisse des\nVorfluters oder für fremde Rechte\nzu befürchten? (Nicht: Tunnel\nund Stollen, § 40 Abs 2)\n§ 40 Abs 1 WRG"
    test := fun c => match c with | .entwaesserung f n => decide (30000 < f) || n == .ja | _ => false
    decl := ``entwaesserung40, dok := "NOR40067040" }

/-- Die Fragen des § 38 mit den Ästen nach ‚nicht erfasst‘, ‚befreit‘ und ‚nötig‘. `s` unterscheidet die Knoten der Kopien. -/
def baum38 (s : String) (nichtErfasst befreit noetig : Baum) : Baum :=
  .frage { fragErfasst with id := fragErfasst.id ++ s }
    (.frage { fragBefreit with id := fragBefreit.id ++ s } befreit
      (.frage { fragSchon with id := fragSchon.id ++ s } (.blatt .schonAndereBewilligung) noetig))
    nichtErfasst

/-- Der Baum für die Herstellungen. -/
def baumHerstellung : Baum := baum38 "" (.blatt .keine) (.blatt .befreit) (.blatt .bewilligung)

/-- Der Baum für Schutzbauten: ohne Bewilligung nach § 41 folgen die Fragen des § 38. -/
def baumSchutzbau : Baum :=
  .frage fragUferschutz (baum38 "Frei" (.blatt .uferschutz) (.blatt .uferschutz) (.blatt .ungeklaert))
    (.frage frag127 (baum38 "127" (.blatt .keine) (.blatt .befreit) (.blatt .bewilligung))
      (.frage fragOeffentlich (.blatt .bewilligung) baumHerstellung))

/-- Der Baum für die Entwässerung. -/
def baumEntwaesserung : Baum := .frage fragEntwaesserung (.blatt .bewilligung) (.blatt .keine)

/-- Der Baum zum Fall. -/
def baum : Fall → Baum
  | .herstellung _ _ => baumHerstellung
  | .schutzbau _ _ _ _ _ => baumSchutzbau
  | .entwaesserung _ _ => baumEntwaesserung

/-- Am Stichtag: Was `bewilligung38` je nach den drei Fragen liefert. -/
private theorem bewilligung38_faelle (v : Vorhaben) (l : Lage) :
    (erfasst38 v l = .nein ∧ bewilligung38 stichtag v l = .nichtErfasst) ∨
    (erfasst38 v l ≠ .nein ∧ befreitNachAbs2 v l.schiffOderFloss = .ja ∧ bewilligung38 stichtag v l = .befreitNachAbs2) ∨
    (erfasst38 v l ≠ .nein ∧ befreitNachAbs2 v l.schiffOderFloss ≠ .ja ∧ l.schonNach9oder41 = .ja ∧ bewilligung38 stichtag v l = .schonNach9oder41) ∨
    (erfasst38 v l ≠ .nein ∧ befreitNachAbs2 v l.schiffOderFloss ≠ .ja ∧ l.schonNach9oder41 ≠ .ja ∧
      (bewilligung38 stichtag v l = .bewilligungNach38 ∨ bewilligung38 stichtag v l = .offen)) := by
  have hd : ¬Datum.lt stichtag ⟨2011, 3, 31⟩ = true := by decide
  by_cases h1 : erfasst38 v l = .nein
  · exact Or.inl ⟨h1, by simp [bewilligung38, hd, h1]⟩
  · by_cases h2 : befreitNachAbs2 v l.schiffOderFloss = .ja
    · exact Or.inr (Or.inl ⟨h1, h2, by simp [bewilligung38, hd, h1, h2]⟩)
    · by_cases h3 : l.schonNach9oder41 = .ja
      · exact Or.inr (Or.inr (Or.inl ⟨h1, h2, h3, by simp [bewilligung38, hd, h1, h2, h3]⟩))
      · refine Or.inr (Or.inr (Or.inr ⟨h1, h2, h3, ?_⟩))
        unfold bewilligung38
        rw [ite_eq_right hd, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3]
        dsimp only
        split
        · exact Or.inr rfl
        · exact Or.inl rfl

/-- Die Antwort der drei Fragen des § 38 im Baum. -/
private theorem auswerten_baum38 (c : Fall) (v : Vorhaben) (l : Lage) (h : c.lage38 = some (v, l)) (s : String) (a b d : Baum) :
    auswerten c (baum38 s a b d) =
      if erfasst38 v l = .nein then auswerten c a
      else if befreitNachAbs2 v l.schiffOderFloss = .ja then auswerten c b
      else if l.schonNach9oder41 = .ja then .schonAndereBewilligung
      else auswerten c d := by
  by_cases h1 : erfasst38 v l = .nein
  · simp [baum38, auswerten, fragErfasst, h, h1]
  · by_cases h2 : befreitNachAbs2 v l.schiffOderFloss = .ja
    · simp [baum38, auswerten, fragErfasst, fragBefreit, h, h1, h2]
    · by_cases h3 : l.schonNach9oder41 = .ja
      · simp [baum38, auswerten, fragErfasst, fragBefreit, fragSchon, h, h1, h2, h3]
      · simp [baum38, auswerten, fragErfasst, fragBefreit, fragSchon, h, h1, h2, h3]

/-- **Satz (Baum und Modell):** Hat das Modell ein Ergebnis, liefert der Baum dasselbe. -/
theorem baum_wie_modell38 (c : Fall) (a : Ausgang) (h : ausgang c = some a) : auswerten c (baum c) = a := by
  cases c with
  | herstellung v l =>
      simp only [baum, baumHerstellung]
      rw [auswerten_baum38 _ v l rfl]
      rcases bewilligung38_faelle v l with ⟨h1, hb⟩ | ⟨h1, h2, hb⟩ | ⟨h1, h2, h3, hb⟩ | ⟨h1, h2, h3, hb | hb⟩ <;>
        simp [ausgang, hb] at h <;> simp [auswerten, *]
  | schutzbau t e f v l =>
      have h38 := bewilligung38_faelle v l
      have hb38 := fun s a b d => auswerten_baum38 (.schutzbau t e f v l) v l rfl s a b d
      simp only [baum, baumSchutzbau, baumHerstellung]
      cases t <;> cases e <;> cases f <;> cases hu : l.unter127 <;>
        simp [ausgang, schutzbauMit38, bewilligung41, hu] at h <;>
        simp [auswerten, fragUferschutz, frag127, fragOeffentlich, hu, hb38] <;>
        rcases h38 with ⟨h1, hb⟩ | ⟨h1, h2, hb⟩ | ⟨h1, h2, h3, hb⟩ | ⟨h1, h2, h3, hb | hb⟩ <;>
        (try simp [hb] at h) <;> simp [*]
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
  | .ungeklaert => "ungeklaert"

/-- Der Endknoten zum Ergebnis; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Ausgang → Knoten
  | .bewilligung => knoten "bewilligung" "BEWILLIGUNG NÖTIG\nder Wasserrechtsbehörde,\nneben der Baubewilligung" .verletzt ``bewilligung38 "NOR40127550"
  | .schonAndereBewilligung => knoten "schonAndere" "SCHON BEWILLIGUNGSPFLICHTIG\nnach § 9 oder § 41;\n§ 38 kommt nicht hinzu" .ende ``bewilligung38 "NOR40127550"
  | .befreit => knoten "befreit" "BEFREIT nach § 38 Abs 2;\nandere Bewilligungen und\nRechte bleiben unberührt" .erfuellt ``befreitNachAbs2 "NOR40127550"
  | .uferschutz => knoten "frei41" "OHNE BEWILLIGUNG\nbefugt nach § 41 Abs 3" .erfuellt ``uferschutzOhneBewilligung "NOR12141176"
  | .keine => knoten "keine" "NACH DIESEN FRAGEN KEINE\nBewilligung (§§ 38, 40, 41);\nandere bleiben unberührt" .ende ``bewilligung38 "NOR40127550"
  | .ungeklaert => knoten "ungeklaert" "OFFEN: Das Gesetz sagt nicht klar,\nob daneben die Bewilligung\nnach § 38 nötig ist" .ende ``schutzbauMit38 "NOR40127550"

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

/-- Ohne Doppelte nach dem Schlüssel `k`; der erste Eintrag bleibt. -/
def ohneDoppelte {α β : Type} [BEq β] (k : α → β) (l : List α) : List α :=
  l.foldl (fun acc x => if acc.any (fun y => k y == k x) then acc else acc ++ [x]) []

/-- Das Diagramm: die erste Frage, dann die drei Bäume. -/
def diagramm : Diagramm where
  titel := "Bauen am Wasser:\nBrauche ich eine wasserrechtliche\nBewilligung? (§§ 38, 40, 41 WRG)"
  richtung := .obenUnten
  knoten := [knoten "was" "Was wollen Sie bauen?" .anfang ``bewilligung38 "NOR40127550"] ++
    (ohneDoppelte Frage.id (baumHerstellung.fragen ++ baumSchutzbau.fragen ++ baumEntwaesserung.fragen)).map (fun f => knoten f.id f.text .zwischen f.decl f.dok) ++
    [Ausgang.bewilligung, .schonAndereBewilligung, .befreit, .uferschutz, .keine, .ungeklaert].map ausgangKnoten
  kanten := ohneDoppelte (fun k => (k.von, k.nach, k.beschriftung)) ([{ von := "was", nach := baumHerstellung.kennung, beschriftung := "Brücke, Steg,\nBau am Ufer,\nandere Anlage" },
    { von := "was", nach := baumSchutzbau.kennung, beschriftung := "Schutz- oder\nRegulierungsbau" },
    { von := "was", nach := baumEntwaesserung.kennung, beschriftung := "Entwässerung" }] ++
    baumHerstellung.kanten ++ baumSchutzbau.kanten ++ baumEntwaesserung.kanten)

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem bauen_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem bauen_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Zwanzig Knoten, davon sechs Enden. -/
theorem bauen_diagramm_zaehlen : diagramm.knoten.length = 20 ∧ diagramm.endknoten.length = 6 := by decide +kernel

/-- Die Ergebnisse des Modells im Baum: Schutzbau, Uferschutz und Entwässerung, jeweils mit und ohne Bewilligung. -/
theorem bauen_ausgang_beispiele :
    ausgang (.schutzbau .oeffentlich .nein .nein (.bauAnUfer .ja) musterLage) = some .bewilligung ∧
    ausgang (.schutzbau .oeffentlich .nein .ja .andereAnlage musterLage) = some .uferschutz ∧
    ausgang (.schutzbau .privat .nein .nein (.bauAnUfer .ja) musterLage) = some .bewilligung ∧
    ausgang (.schutzbau .privat .nein .nein .andereAnlage musterLage) = some .keine ∧
    ausgang (.schutzbau .oeffentlich .nein .ja (.bauAnUfer .ja) musterLage) = none ∧ ausgang (.entwaesserung 40000 .nein) = some .bewilligung ∧
    ausgang (.entwaesserung 100 .nein) = some .keine ∧
    ausgang (.herstellung .bruecke musterLage) = some .bewilligung ∧
    ausgang (.herstellung (.wirtschaftsbrueckeOderSteg .ja) musterLage) = some .befreit ∧
    ausgang (.herstellung .bruecke { musterLage with schonNach9oder41 := .ja }) = some .schonAndereBewilligung ∧
    ausgang (.herstellung (.bauAnUfer .nein) musterLage) = some .keine ∧
    ausgang (.schutzbau .privat .nein .nein (.wirtschaftsbrueckeOderSteg .ja) musterLage) = some .befreit ∧
    ausgang (.schutzbau .privat .nein .nein .bruecke { musterLage with schonNach9oder41 := .ja }) = some .schonAndereBewilligung := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem bauen_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("was", "erfasst"), ("was", "uferschutz"), ("was", "entwaesserung"), ("erfasst", "befreit38"), ("erfasst", "keine"),
       ("befreit38", "befreit"), ("befreit38", "schon"), ("schon", "schonAndere"), ("schon", "bewilligung"), ("uferschutz", "erfasstFrei"),
       ("uferschutz", "p127"), ("erfasstFrei", "befreit38Frei"), ("erfasstFrei", "frei41"), ("befreit38Frei", "frei41"), ("befreit38Frei", "schonFrei"),
       ("schonFrei", "schonAndere"), ("schonFrei", "ungeklaert"), ("p127", "erfasst127"), ("p127", "einwirkung41"), ("erfasst127", "befreit38127"),
       ("erfasst127", "keine"), ("befreit38127", "befreit"), ("befreit38127", "schon127"), ("schon127", "schonAndere"), ("schon127", "bewilligung"),
       ("einwirkung41", "bewilligung"), ("einwirkung41", "erfasst"), ("entwaesserung", "bewilligung"), ("entwaesserung", "keine")] := by
  decide +kernel

end AustrianLawLean.WRG.DiagrammBauenAmWasser38
