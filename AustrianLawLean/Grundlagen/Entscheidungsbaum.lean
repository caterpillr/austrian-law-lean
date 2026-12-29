import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entscheidungsbaum: Fragen, Ergebnisse und das Bild dazu

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist Technik für die Seiten unter ‚Entscheidungsbäume‘: ein Baum aus **Fragen** mit beliebig vielen Antworten
und **Blättern** (Ergebnissen), seine Auswertung und die Zeichnung als `Diagramm`. Ein Baum legt nur noch seine Fragen, Blätter und Texte fest; dass das Bild dem Baum folgt,
ist hier einmal für alle bewiesen.

## Was modelliert ist

* **`Frage`:** Kennung, Text, Zahl der Antworten, ihre Beschriftungen, die Antwort in einer gegebenen Lage, die Links. `Frage.dreifach` ist die Frage mit ‚ja‘, ‚nein‘ und
  ‚unklar‘, gestützt auf eine `Wertung`; `Frage.janein` lässt ‚unklar‘ im Bild weg, wenn die Überschrift des Bildes sagt, was dann zu tun ist.
* **`auswerten`:** folgt den Antworten bis zum Blatt. **`weg`:** die Kennungen auf diesem Weg.
* **`offeneGezeichnet`:** prüft, dass kein Kasten ‚Offen‘ nur hinter nicht gezeichneten Pfeilen liegt; jeder Baum wendet es auf seine Bilder an.
* **`zeichnen`:** das Diagramm. Kommt eine Frage oder ein Ergebnis mehrmals vor, steht der Kasten nur einmal da.

## Befunde

* **Das Bild lässt keinen Weg aus (`weg_folgt_pfeilen`):** Sind alle Antworten auf dem Weg gezeichnet (`wegSichtbar`), führt im Bild von jedem Kasten des Weges ein Pfeil zum nächsten,
  beschriftet mit der gegebenen Antwort (`pfeil_im_bild`).
* **Der Weg endet beim Ergebnis (`weg_endet_im_blatt`).**

## Nicht modelliert

* Ob die Texte in den Kästen das Gesetz richtig wiedergeben. Dafür braucht jeder Baum eigene Sätze, die seine Auswertung mit dem Modell des Gesetzes vergleichen.
* Dass zwei Fragen mit derselben Kennung dieselbe Frage sind; das prüft `Diagramm.Wohlgeformt` je Bild nur für die Kästen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Technik für Entscheidungsbäume: Fragen mit beliebig vielen Antworten, Auswertung, Zeichnung | `weg_folgt_pfeilen`, `weg_endet_im_blatt`, `pfeil_im_bild`

set_option autoImplicit false

namespace AustrianLawLean.Grundlagen.Entscheidungsbaum

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer)
open Grundlagen.Wertung (Wertung)

variable {L B : Type}

/-- Eine Frage über eine Lage `L`. -/
structure Frage (L : Type) where
  /-- Kennung im Bild, eindeutig. -/
  id : String
  text : String
  /-- Zahl der möglichen Antworten. -/
  zahl : Nat
  /-- Beschriftung des Pfeils zu jeder Antwort. -/
  antwort : Fin zahl → String
  /-- Die Antwort in einer Lage. -/
  wert : L → Fin zahl
  /-- Ist der Pfeil gezeichnet? -/
  sichtbar : Fin zahl → Bool := fun _ => true
  /-- Dokumentnummer der Bestimmung im RIS. -/
  nor : String
  /-- Adresse der Deklaration, die diese Weiche rechnet (`docs`). -/
  url : String

/-- ‚ja‘ ist Antwort 0, ‚nein‘ 1, ‚unklar‘ 2. -/
def stelle : Wertung → Fin 3
  | .ja => 0
  | .nein => 1
  | .offen => 2

/-- Verschiedene Wertungen führen zu verschiedenen Antworten. -/
theorem stelle_injektiv (a b : Wertung) (h : stelle a = stelle b) : a = b := by
  cases a <;> cases b <;> first | rfl | (exfalso; revert h; decide)

/-- Eine Frage mit ‚ja‘, ‚nein‘ und ‚unklar‘. -/
def Frage.dreifach (id text : String) (wert : L → Wertung) (nor url : String) : Frage L :=
  { id, text, nor, url, zahl := 3, antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar", wert := fun l => stelle (wert l) }

/-- Wie `Frage.dreifach`, aber ohne Pfeil für ‚unklar‘: Die Überschrift des Bildes sagt, was dann gilt. -/
def Frage.janein (id text : String) (wert : L → Wertung) (nor url : String) : Frage L :=
  { id, text, nor, url, zahl := 3, antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar", wert := fun l => stelle (wert l)
    sichtbar := fun i => decide (i ≠ 2) }

/-- Ein Baum: ein Ergebnis oder eine Frage mit einem Ast je Antwort. -/
inductive Baum (L B : Type) where
  | blatt (b : B)
  | frage (f : Frage L) (ast : Fin f.zahl → Baum L B)

/-- Die drei Äste einer Frage mit ‚ja‘, ‚nein‘ und ‚unklar‘. -/
def drei (ja nein offen : Baum L B) : Fin 3 → Baum L B := fun i => if i = 0 then ja else if i = 1 then nein else offen

/-- Eine Frage mit drei gezeichneten Antworten. -/
def Baum.fragen3 (id text : String) (wert : L → Wertung) (nor url : String) (ja nein offen : Baum L B) : Baum L B :=
  .frage (.dreifach id text wert nor url) (drei ja nein offen)

/-- Eine Frage mit ‚ja‘ und ‚nein‘ im Bild; ‚unklar‘ führt zum Ergebnis `offen`, ohne Pfeil. -/
def Baum.fragen2 (id text : String) (wert : L → Wertung) (nor url : String) (offen : B) (ja nein : Baum L B) : Baum L B :=
  .frage (.janein id text wert nor url) (drei ja nein (.blatt offen))

/-- Den Antworten folgen bis zum Ergebnis. -/
def auswerten (l : L) : Baum L B → B
  | .blatt b => b
  | .frage f ast => auswerten l (ast (f.wert l))

/-- Die Kennung des obersten Kastens. -/
def Baum.kennung (blattId : B → String) : Baum L B → String
  | .blatt b => blattId b
  | .frage f _ => f.id

/-- Die Kennungen auf dem Weg, den eine Lage nimmt. -/
def weg (blattId : B → String) (l : L) : Baum L B → List String
  | .blatt b => [blattId b]
  | .frage f ast => f.id :: weg blattId l (ast (f.wert l))

/-- Sind alle Antworten auf dem Weg gezeichnet? -/
def wegSichtbar (l : L) : Baum L B → Bool
  | .blatt _ => true
  | .frage f ast => f.sichtbar (f.wert l) && wegSichtbar l (ast (f.wert l))

/-- Die gezeichneten Pfeile. -/
def Baum.kanten (blattId : B → String) : Baum L B → List Kante
  | .blatt _ => []
  | .frage f ast => (List.finRange f.zahl).flatMap fun i =>
      if f.sichtbar i then { von := f.id, nach := (ast i).kennung blattId, beschriftung := f.antwort i } :: (ast i).kanten blattId else []

/-- Die Fragen, ohne Äste, deren Pfeil nicht gezeichnet ist. -/
def Baum.fragen : Baum L B → List (Frage L)
  | .blatt _ => []
  | .frage f ast => f :: (List.finRange f.zahl).flatMap fun i => if f.sichtbar i then (ast i).fragen else []

/-- Die gezeichneten Ergebnisse. -/
def Baum.blaetter : Baum L B → List B
  | .blatt b => [b]
  | .frage f ast => (List.finRange f.zahl).flatMap fun i => if f.sichtbar i then (ast i).blaetter else []

/-- Alle Ergebnisse, auch die hinter nicht gezeichneten Pfeilen. -/
def Baum.alleBlaetter : Baum L B → List B
  | .blatt b => [b]
  | .frage f ast => (List.finRange f.zahl).flatMap fun i => (ast i).alleBlaetter

/-- Wie ein Ergebnis gezeichnet wird. -/
structure Kasten where
  id : String
  text : String
  art : Knotenart := .ende
  nor : String
  url : String

/-- Doppelte Einträge nach einem Schlüssel weglassen (der erste bleibt). -/
def ohneDoppelte {A : Type} (s : A → String) : List A → List A → List A
  | gesehen, [] => gesehen.reverse
  | gesehen, a :: r => if gesehen.any (fun x => s x == s a) then ohneDoppelte s gesehen r else ohneDoppelte s (a :: gesehen) r

/-- Doppelte Pfeile (gleicher Anfang, gleiches Ziel, gleiche Beschriftung) weglassen, wenn ein Teilbaum mehrmals vorkommt. -/
def pfeilSchluessel (k : Kante) : String := k.von ++ "|" ++ k.nach ++ "|" ++ k.beschriftung

/-- Das Bild zu einem Baum. -/
def zeichnen (titel : String) (kasten : B → Kasten) (b : Baum L B) : Diagramm :=
  let anfang := b.kennung fun x => (kasten x).id
  { titel, richtung := .obenUnten
    knoten := (ohneDoppelte Frage.id [] b.fragen).map (fun f =>
        { id := f.id, beschriftung := f.text, art := if f.id == anfang then .anfang else .zwischen, url := f.url, ris := risOderLeer f.nor }) ++
      (ohneDoppelte Kasten.id [] (b.blaetter.map kasten)).map fun k => { id := k.id, beschriftung := k.text, art := k.art, url := k.url, ris := risOderLeer k.nor }
    kanten := ohneDoppelte pfeilSchluessel [] (b.kanten fun x => (kasten x).id) }

/-! ## Kein Offen-Kasten bleibt unsichtbar -/

/-- Beginnt der Kasten mit ‚Offen‘? -/
def istOffen (k : Kasten) : Bool := k.text.toList.take 5 == "Offen".toList

/-- Steht jeder Offen-Kasten, zu dem eine Antwort führt, in mindestens einem der Bilder? Die Bäume sind die Bilder einer Seite. -/
def offeneGezeichnet (kasten : B → Kasten) (bs : List (Baum L B)) : Bool :=
  let gezeichnet := bs.flatMap fun b => b.blaetter.map fun x => (kasten x).id
  bs.all fun b => b.alleBlaetter.all fun x => !istOffen (kasten x) || gezeichnet.contains (kasten x).id

/-! ## Das Bild folgt dem Baum -/

/-- **Satz:** Der Weg endet beim Ergebnis der Auswertung. -/
theorem weg_endet_im_blatt (blattId : B → String) (l : L) (b : Baum L B) : (weg blattId l b).getLast? = some (blattId (auswerten l b)) := by
  induction b with
  | blatt b => rfl
  | frage f ast ih =>
    have h := ih (f.wert l)
    simp only [weg, auswerten]
    rw [List.getLast?_cons, h]; rfl

/-- Der Weg beginnt beim obersten Kasten. -/
theorem weg_kopf (blattId : B → String) (l : L) (b : Baum L B) : (weg blattId l b).head? = some (b.kennung blattId) := by
  cases b <;> rfl

/-- **Satz:** Jede gezeichnete Antwort der obersten Frage hat ihren Pfeil. -/
theorem pfeil_im_bild (blattId : B → String) (f : Frage L) (ast : Fin f.zahl → Baum L B) (i : Fin f.zahl) (h : f.sichtbar i = true) :
    { von := f.id, nach := (ast i).kennung blattId, beschriftung := f.antwort i } ∈ (Baum.frage f ast).kanten blattId := by
  simp only [Baum.kanten, List.mem_flatMap]
  exact ⟨i, List.mem_finRange i, by simp [h]⟩

/-- Die Pfeile eines gezeichneten Astes sind Pfeile des Baums. -/
theorem kanten_ast (blattId : B → String) (f : Frage L) (ast : Fin f.zahl → Baum L B) (i : Fin f.zahl) (h : f.sichtbar i = true) :
    ∀ k ∈ (ast i).kanten blattId, k ∈ (Baum.frage f ast).kanten blattId := by
  intro k hk
  simp only [Baum.kanten, List.mem_flatMap]
  exact ⟨i, List.mem_finRange i, by simp [h, hk]⟩

/-- Führt von jedem Kasten der Liste ein Pfeil zum nächsten? -/
def Verbunden (ks : List Kante) : List String → Prop
  | a :: b :: r => (∃ k ∈ ks, k.von = a ∧ k.nach = b) ∧ Verbunden ks (b :: r)
  | _ => True

theorem Verbunden.mehr {ks ks' : List Kante} (h : ∀ k ∈ ks, k ∈ ks') : ∀ w : List String, Verbunden ks w → Verbunden ks' w
  | [], _ => trivial
  | [_], _ => trivial
  | _ :: b :: r, ⟨⟨k, hk, e⟩, hr⟩ => ⟨⟨k, h k hk, e⟩, Verbunden.mehr h (b :: r) hr⟩

/-- **Satz:** Sind alle Antworten auf dem Weg gezeichnet, führt im Baum von jedem Kasten des Weges ein Pfeil zum nächsten. -/
theorem weg_folgt_pfeilen (blattId : B → String) (l : L) (b : Baum L B) (h : wegSichtbar l b = true) :
    Verbunden (b.kanten blattId) (weg blattId l b) := by
  induction b with
  | blatt b => trivial
  | frage f ast ih =>
    simp only [wegSichtbar, Bool.and_eq_true] at h
    have hr := Verbunden.mehr (kanten_ast blattId f ast (f.wert l) h.1) _ (ih (f.wert l) h.2)
    have hk := weg_kopf blattId l (ast (f.wert l))
    simp only [weg]
    generalize hw : weg blattId l (ast (f.wert l)) = w at hr hk
    cases w with
    | nil => simp at hk
    | cons a r =>
      simp only [List.head?_cons, Option.some.injEq] at hk
      exact ⟨⟨_, pfeil_im_bild blattId f ast (f.wert l) h.1, rfl, hk.symm⟩, hr⟩

/-! ## Nichts geht beim Zeichnen verloren -/

/-- Was schon gesehen ist, bleibt. -/
theorem ohneDoppelte_behaelt {A : Type} (s : A → String) (r g : List A) (a : A) (h : a ∈ g) : a ∈ ohneDoppelte s g r := by
  induction r generalizing g with
  | nil => simpa [ohneDoppelte] using h
  | cons x r ih =>
    simp only [ohneDoppelte]
    split
    · exact ih g h
    · exact ih _ (List.mem_cons_of_mem _ h)

/-- **Satz:** Zu jedem Eintrag bleibt einer mit demselben Schlüssel übrig. -/
theorem ohneDoppelte_schluessel {A : Type} (s : A → String) (r g : List A) (a : A) (h : a ∈ r) : ∃ x ∈ ohneDoppelte s g r, s x = s a := by
  induction r generalizing g with
  | nil => simp at h
  | cons y r ih =>
    simp only [ohneDoppelte]
    rcases List.mem_cons.mp h with rfl | h
    · split
      · rename_i hg
        obtain ⟨x, hx, e⟩ := List.any_eq_true.mp hg
        exact ⟨x, ohneDoppelte_behaelt s r g x hx, by simpa using e⟩
      · exact ⟨a, ohneDoppelte_behaelt s r _ a (List.mem_cons_self ..), rfl⟩
    · split
      · exact ih g h
      · exact ih _ h

/-- **Satz:** Zu jedem Pfeil des Baums hat das Bild einen mit demselben Schlüssel (Anfang, Ziel, Beschriftung). -/
theorem bild_hat_pfeil (titel : String) (kasten : B → Kasten) (b : Baum L B) (k : Kante) (h : k ∈ b.kanten fun x => (kasten x).id) :
    ∃ k' ∈ (zeichnen titel kasten b).kanten, pfeilSchluessel k' = pfeilSchluessel k :=
  ohneDoppelte_schluessel _ _ _ _ h

/-! ## Ein Beispiel -/

/-- Zwei Fragen, zwei gezeichnete Ergebnisse und eines nur in der Überschrift. -/
def beispielBaum : Baum (Wertung × Bool) String :=
  .fragen2 "a" "A?" Prod.fst "" "" "nachfragen" (.blatt "gut")
    (.frage { id := "b", text := "B?", zahl := 2, antwort := fun i => if i = 0 then "rot" else "blau", wert := fun l => if l.2 then 0 else 1, nor := "", url := "" }
      fun i => .blatt (if i = 0 then "gut" else "schlecht"))

/-- **Beispiel:** Auswertung, Kästen und Pfeile. Das Ergebnis ‚nachfragen‘ steht nicht im Bild, ‚gut‘ nur einmal. -/
theorem beispielBaum_werte :
    [(Wertung.ja, true), (.nein, true), (.nein, false), (.offen, true)].map (auswerten · beispielBaum) = ["gut", "gut", "schlecht", "nachfragen"] ∧
    (zeichnen "T" (fun b => { id := b, text := b, nor := "", url := "" }) beispielBaum).knoten.map (·.id) = ["a", "b", "gut", "schlecht"] ∧
    (zeichnen "T" (fun b => { id := b, text := b, nor := "", url := "" }) beispielBaum).kanten.map pfeilSchluessel =
      ["a|gut|ja", "a|b|nein", "b|gut|rot", "b|schlecht|blau"] := by
  decide +kernel

/-- **Beispiel:** Ein Offen-Kasten nur hinter dem nicht gezeichneten Pfeil ‚unklar‘ wird bemerkt; mit drei gezeichneten Antworten ist er sichtbar. -/
theorem offeneGezeichnet_beispiele :
    offeneGezeichnet (fun b => { id := b, text := if b = "Offen" then "Offen: fragen" else b, nor := "", url := "" }) [(.fragen2 "a" "A?" id "" "" "Offen" (.blatt "gut") (.blatt "schlecht") : Baum Wertung String)] = false ∧
    offeneGezeichnet (fun b => { id := b, text := if b = "Offen" then "Offen: fragen" else b, nor := "", url := "" }) [(.fragen3 "a" "A?" id "" "" (.blatt "gut") (.blatt "schlecht") (.blatt "Offen") : Baum Wertung String)] = true := by
  decide +kernel

end AustrianLawLean.Grundlagen.Entscheidungsbaum
