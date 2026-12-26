import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WRG.Zustaendigkeit98

/-!
# Entscheidungsbaum: Welche Behörde entscheidet über mein Wasserprojekt? (§§ 98, 99, 100 WRG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite
`diagramme/wasserrechtsbehoerde.html`). Der Satz `baum_wie_behoerde98` zeigt: Wo das Modell eine Behörde nennt, liefert der Baum dieselbe. Zitate in
`WRG.Zustaendigkeit98`.

## Grenzen

* Offene Angaben (etwa ‚erheblich‘) entscheidet der Baum nicht; wo das Modell offen bleibt, ist der Baum nicht anzuwenden.
* Der Baum betrifft Bewilligung und Entscheidung, nicht die Gewässeraufsicht (§ 131) und nicht die Altfälle bevorzugter Wasserbauten (§ 100 Abs 2);
  beide stehen als Text unter dem Bild.
* Nicht im Baum: die Zuständigkeit des Bürgermeisters, die Eisenbahnbehörde (§ 127), mehrere Behörden (§ 101) und die Delegation an die nachgeordnete Behörde.

## Befunde

* **Befund in Alltagssprache (`baum_wie_behoerde98`):** Welche Behörde über ein Wasserprojekt entscheidet, hängt vor allem an Größe und Art: zuerst die
  Fälle des Ministers, dann die des Landeshauptmannes, sonst die Bezirksverwaltungsbehörde.
* Fragetexte sind von Hand geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zur Wasserrechtsbehörde (§§ 98 bis 100 WRG) als Diagramm | `baum_wie_behoerde98`, `behoerde_diagramm_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.WRG.DiagrammZustaendigkeit98

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.WRG.Zustaendigkeit98

/-- Eine Frage mit Test auf die Sache. -/
structure Frage where
  id : String
  text : String
  test : Sache → Bool
  decl : Lean.Name
  dok : String

/-- Eine Behörde oder eine Frage mit ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (e : Behoerde)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Prüfer: den Fragen folgen. -/
def auswerten (s : Sache) : Baum → Behoerde
  | .blatt e => e
  | .frage f j n => if f.test s then auswerten s j else auswerten s n

def fragWerke : Frage :=
  { id := "werke"
    text := "Kraftwerk an der Donau, als\nGroßkraftwerk erklärtes Kraftwerk\noder Sperre über 30 m Höhe oder\nmit mehr als 5 Millionen m³ Wasser?\n§ 100 Abs 1 lit b bis d WRG"
    test := fun s => bmWerke s == .ja
    decl := ``bmWerke, dok := "NOR40191817" }

def fragVersorgungBM : Frage :=
  { id := "versorgungBM"
    text := "Wasserversorgung für mehr als\n1 000 000 Einwohner (nicht nur\nVerteilungsanlagen)?\n§ 100 Abs 1 lit f WRG"
    test := fun s => bmVersorgung s == .ja
    decl := ``bmVersorgung, dok := "NOR40191817" }

def fragRaum : Frage :=
  { id := "raum"
    text := "Erhebliche Auswirkungen auf\nGewässer anderer Staaten, oder\ngroßräumige Verbesserung des Wasser-\nhaushalts oder Zwangsverband,\njeweils über zwei oder mehr Länder?\n§ 100 Abs 1 lit e, g, h WRG"
    test := fun s => bmRaum s == .ja
    decl := ``bmRaum, dok := "NOR40191817" }

def fragZugewiesenBM : Frage :=
  { id := "zugewiesenBM"
    text := "Nennt eine andere Stelle des\nGesetzes dafür ausdrücklich den\nBundesminister?\n§ 100 Abs 1 lit a WRG"
    test := fun s => s.zugewiesenBM == .ja
    decl := ``bmListe, dok := "NOR40191817" }

def fragKraft : Frage :=
  { id := "kraft"
    text := "Wasserkraftanlage mit mehr als\n500 kW Höchstleistung?\n§ 99 Abs 1 lit b WRG"
    test := fun s => decide (500 < s.wasserkraftKw)
    decl := ``lhListe, dok := "NOR40152040" }

def fragVersorgungLH : Frage :=
  { id := "versorgungLH"
    text := "Wasserversorgung für mehr als\n15 000 Einwohner? Oder (nicht bei\nBewässerung) Entnahme von mehr als\n300 l/min aus Grundwasser oder Quellen\nbzw. 1 000 l/min aus Flüssen und Seen?\n§ 99 Abs 1 lit c WRG"
    test := fun s => lhVersorgung s == .ja
    decl := ``lhVersorgung, dok := "NOR40152040" }

def fragAbwasser : Frage :=
  { id := "abwasser"
    text := "Abwasser aus Siedlungsgebieten,\nKläranlage mit mehr als\n20 000 EW60?\n§ 99 Abs 1 lit d WRG"
    test := fun s => decide (20000 < s.abwasserEw60)
    decl := ``lhListe, dok := "NOR40152040" }

def fragZuordnungLH : Frage :=
  { id := "zuordnungLH"
    text := "Grenzgewässer zum Ausland, vom\nGesetz dem Landeshauptmann zugewiesen\noder Angelegenheit eines Wasserverbands\noder einer Zwangsgenossenschaft\n(nicht deren Anlagen)?\n§ 99 Abs 1 lit a, e WRG"
    test := fun s => s.zugewiesenLH == .ja || und s.verbandAngelegenheit (nicht s.verbandAnlage) == .ja
    decl := ``lhListe, dok := "NOR40152040" }

/-- Die Fragen des § 99; ohne ‚ja‘ die Bezirksverwaltungsbehörde. -/
def lhBaum : Baum :=
  .frage fragKraft (.blatt .landeshauptmann)
    (.frage fragVersorgungLH (.blatt .landeshauptmann)
      (.frage fragAbwasser (.blatt .landeshauptmann)
        (.frage fragZuordnungLH (.blatt .landeshauptmann) (.blatt .bvb))))

/-- Der ganze Baum. -/
def baum : Baum :=
  .frage fragWerke (.blatt .bundesminister)
    (.frage fragVersorgungBM (.blatt .bundesminister)
      (.frage fragRaum (.blatt .bundesminister)
        (.frage fragZugewiesenBM (.blatt .bundesminister) lhBaum)))

private theorem oder_eq_ja (a b : Wertung) : oder a b = .ja ↔ a = .ja ∨ b = .ja := by cases a <;> cases b <;> decide

private theorem oder_eq_nein (a b : Wertung) : oder a b = .nein ↔ a = .nein ∧ b = .nein := by cases a <;> cases b <;> decide

private theorem ofBool_eq_ja (b : Bool) : ofBool b = .ja ↔ b = true := by cases b <;> decide

private theorem auswerten_lh (s : Sache) : auswerten s lhBaum = if lhListe s = .ja then .landeshauptmann else .bvb := by
  have hl : lhListe s = .ja ↔ s.zugewiesenLH = .ja ∨ 500 < s.wasserkraftKw ∨ lhVersorgung s = .ja ∨ 20000 < s.abwasserEw60 ∨
      und s.verbandAngelegenheit (nicht s.verbandAnlage) = .ja := by
    simp only [lhListe, oder_eq_ja, ofBool_eq_ja, decide_eq_true_eq]
  simp only [lhBaum, auswerten, fragKraft, fragVersorgungLH, fragAbwasser, fragZuordnungLH, beq_iff_eq, decide_eq_true_eq, Bool.or_eq_true]
  by_cases h1 : 500 < s.wasserkraftKw <;> by_cases h2 : lhVersorgung s = .ja <;> by_cases h3 : 20000 < s.abwasserEw60 <;>
    by_cases h4 : s.zugewiesenLH = .ja <;> by_cases h5 : und s.verbandAngelegenheit (nicht s.verbandAnlage) = .ja <;> simp [hl, h1, h2, h3, h4, h5]

/-- **Satz (Baum und Modell):** Geht es nicht um die Gewässeraufsicht und liegt kein Altfall nach § 100 Abs 2 vor, liefert der Baum dieselbe Behörde
    wie das Modell, wo dieses eine nennt. -/
theorem baum_wie_behoerde98 (s : Sache) (a : Behoerde) (ha : s.gewaesseraufsicht = .nein) (hal : s.bevorzugterAltfall = .nein)
    (h : behoerde s = some a) : auswerten s baum = a := by
  have hbm : bmZustaendig s = bmListe s := by
    unfold bmZustaendig; rw [ha, hal]; cases bmListe s <;> rfl
  have hm : behoerde s = (match bmListe s with
      | .ja => some .bundesminister
      | .offen => none
      | .nein => match lhListe s with
        | .ja => some .landeshauptmann
        | .offen => none
        | .nein => some .bvb) := by
    simp only [behoerde, ha, hbm]
    rfl
  rw [hm] at h
  split at h
  · rename_i hb
    injection h with h
    subst h
    unfold bmListe at hb
    simp only [oder_eq_ja] at hb
    simp only [baum, auswerten, fragWerke, fragVersorgungBM, fragRaum, fragZugewiesenBM, beq_iff_eq]
    by_cases hw : bmWerke s = .ja <;> by_cases hv : bmVersorgung s = .ja <;> by_cases hr : bmRaum s = .ja <;>
      by_cases hz : s.zugewiesenBM = .ja <;> simp [hw, hv, hr, hz] at hb ⊢
  · cases h
  · rename_i hb
    unfold bmListe at hb
    simp only [oder_eq_nein] at hb
    obtain ⟨hz, hw, hv, hr⟩ := hb
    have hbaum : auswerten s baum = auswerten s lhBaum := by
      simp [baum, auswerten, fragWerke, fragVersorgungBM, fragRaum, fragZugewiesenBM, hz, hw, hv, hr]
    rw [hbaum, auswerten_lh s]
    cases hc : lhListe s <;> rw [hc] at h <;> simp_all

/-! ## Die Zeichnung -/

/-- Ein Knoten mit Link auf eine Deklaration und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (dok : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.WRG.Zustaendigkeit98 decl, ris := risUrl dok }

/-- Kennung der Behörde. -/
def ausgangId : Behoerde → String
  | .bundesminister => "bundesminister"
  | .landeshauptmann => "landeshauptmann"
  | .bvb => "bvb"

/-- Der Endknoten zur Behörde; das Wort am Anfang unterscheidet auch ohne Farbe. -/
def ausgangKnoten : Behoerde → Knoten
  | .bundesminister => knoten "bundesminister" "BUNDESMINISTER\n(Land- und Forstwirtschaft,\nUmwelt und Wasserwirtschaft)\n§ 100 WRG" .erfuellt ``bmZustaendig "NOR40191817"
  | .landeshauptmann => knoten "landeshauptmann" "LANDESHAUPTMANN\n§ 99 WRG" .erfuellt ``lhListe "NOR40152040"
  | .bvb => knoten "bvb" "BEZIRKSVERWALTUNGSBEHÖRDE\n(Bezirkshauptmannschaft oder\nMagistrat)\n§ 98 Abs 1 WRG" .ende ``behoerde "NOR40151473"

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

/-- Das Diagramm; die Fragen des § 99 stehen nur einmal, beide Wege führen hinein. -/
def diagramm : Diagramm where
  titel := "Welche Behörde entscheidet\nüber mein Wasserprojekt?\n(§§ 98, 99, 100 WRG)"
  richtung := .obenUnten
  knoten := [knoten "projekt" "Welches Wasserprojekt\nhaben Sie vor?" .anfang ``behoerde "NOR40151473"] ++
    (ohneDoppelte Frage.id baum.fragen).map (fun f => knoten f.id f.text .zwischen f.decl f.dok) ++
    [Behoerde.bundesminister, .landeshauptmann, .bvb].map ausgangKnoten
  kanten := ohneDoppelte (fun k => (k.von, k.nach, k.beschriftung))
    ([{ von := "projekt", nach := baum.kennung, beschriftung := "" }] ++ baum.kanten)

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem behoerde_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem behoerde_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Zwölf Knoten, davon drei Enden. -/
theorem behoerde_diagramm_zaehlen : diagramm.knoten.length = 12 ∧ diagramm.endknoten.length = 3 := by decide +kernel

/-- Beispiele: Die Wege im Baum. -/
theorem behoerde_baum_beispiele :
    auswerten Sache.leer baum = .bvb ∧
    auswerten { Sache.leer with wasserkraftKw := 501 } baum = .landeshauptmann ∧
    auswerten { Sache.leer with donau := .ja } baum = .bundesminister ∧
    auswerten { Sache.leer with zugewiesenBM := .ja } baum = .bundesminister ∧
    auswerten { Sache.leer with wasserversorgung := .ja, einwohner := 2000000 } baum = .bundesminister ∧
    auswerten { Sache.leer with auswirkungAndereStaaten := .ja } baum = .bundesminister ∧
    auswerten { Sache.leer with abwasserEw60 := 20001 } baum = .landeshauptmann ∧
    auswerten { Sache.leer with zugewiesenLH := .ja } baum = .landeshauptmann ∧
    auswerten { Sache.leer with wasserversorgung := .ja, entnahmeGrundLmin := 301 } baum = .landeshauptmann := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem behoerde_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("projekt", "werke"), ("werke", "bundesminister"), ("werke", "versorgungBM"), ("versorgungBM", "bundesminister"), ("versorgungBM", "raum"),
       ("raum", "bundesminister"), ("raum", "zugewiesenBM"), ("zugewiesenBM", "bundesminister"), ("zugewiesenBM", "kraft"),
       ("kraft", "landeshauptmann"), ("kraft", "versorgungLH"), ("versorgungLH", "landeshauptmann"), ("versorgungLH", "abwasser"),
       ("abwasser", "landeshauptmann"), ("abwasser", "zuordnungLH"), ("zuordnungLH", "landeshauptmann"), ("zuordnungLH", "bvb")] := by
  decide +kernel

end AustrianLawLean.WRG.DiagrammZustaendigkeit98
