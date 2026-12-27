import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AngG.Aufloesung19

/-!
# Entscheidungsbaum: Fristlos entlassen oder ausgetreten, was steht zu und bis wann klagen? (§§ 26 bis 34 AngG)

Der Baum ist ein Wert: Fragen mit je einem Teilbaum für ‚ja‘ und ‚nein‘. Aus ihm entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite
`diagramme/fristlos.html`). Der Satz `baum_wie_modell26` zeigt, dass der Baum dasselbe liefert wie die Regeln in `AngG.Aufloesung19`.

## Grenzen

* Ob ein wichtiger Grund (§§ 26, 27) vorliegt, ob ohne Zögern entlassen wurde und ob jemand schuld ist, entscheidet der Baum nicht; die Antworten sind hier ja oder nein.
* Ob der Austritt ohne Zögern erklärt wurde, fragt der Baum nicht.
* Bei einer berechtigten Entlassung, an der auch den Dienstgeber ein Verschulden trifft (§ 32), fragt der Baum nicht nach dem Ermessen.
* Abfertigung, Urlaubsersatzleistung, Entgeltfortzahlung im Krankenstand (§ 9) und Ansprüche aus Vertrag oder Kollektivvertrag sind nicht im Baum.
* Die Frist zur Anfechtung der Entlassung (§ 106 ArbVG) steht nur im Kasten; der Baum rechnet sie nicht.

## Rechtsprechung

* **RS0116864** (`ECLI:AT:OGH0002:2002:RS0116864`): § 32 ist bei ungerechtfertigter Auflösung nur anzuwenden, wenn zum unbegründet herangezogenen Grund ein weiteres, ursächliches schuldhaftes Verhalten der anderen Seite hinzutritt; sonst voller Ersatz. Der Baum folgt dem (`anwendbar1162cRspr`).
* **RS0031799** (`ECLI:AT:OGH0002:1973:RS0031799`): Entlassungsgründe sind unverzüglich geltend zu machen; sonst ist das Entlassungsrecht verwirkt.

## Befunde

* **Befund in Alltagssprache (`baum_wie_modell26`):** Kündigungsentschädigung gibt es, wenn die Entlassung ohne wichtigen Grund oder verspätet war oder der Dienstgeber am berechtigten Austritt schuld ist; das Ermessen des Richters gibt es bei ungerechtfertigter Auflösung nur, wenn die andere Seite zusätzlich etwas dazu beigetragen hat.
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
open AustrianLawLean.ABGB.DienstvertragAufloesung (anwendbar1162cRspr)

/-- Der Fall. -/
structure Fall where
  /-- Entlassung (`true`) oder Austritt. -/
  entlassen : Bool
  /-- Gibt es einen wichtigen Grund (§ 27 bei Entlassung, § 26 bei Austritt)? -/
  wichtigerGrund : Bool
  /-- Wurde ohne Zögern entlassen, als der Dienstgeber vom Grund erfuhr (nur bei Entlassung erheblich)? -/
  sofortAusgesprochen : Bool
  /-- Trifft die angestellte Person an einer berechtigten Entlassung ein Verschulden? -/
  eigenesVerschulden : Bool
  /-- Hat die angestellte Person mit zusätzlichem Verhalten an der Beendigung mitgewirkt (bei Austritt: so schwer, dass es selbst eine Trennung gerechtfertigt hätte)? -/
  mitverursacht : Bool
  /-- Ist der Dienstgeber am Austritt schuld? -/
  dienstgeberSchuld : Bool

inductive Ausgang where
  | entschaedigung
  | ermessen
  | dienstgeberErsatz
  | keine
  deriving DecidableEq, Repr

/-- Das Ergebnis nach den Regeln von §§ 28, 29 und 32; zum Mitverschulden bei ungerechtfertigter Auflösung nach der Rechtsprechung (RS0116864,
    `ABGB.DienstvertragAufloesung.anwendbar1162cRspr`), zur Entlassung ohne Zögern nach RS0031799. -/
def ausgang (f : Fall) : Ausgang :=
  let mit := Wertung.ofBool f.mitverursacht
  if f.entlassen then
    if f.wichtigerGrund && f.sofortAusgesprochen then
      (if Aufloesung19.dienstgeberErsatz .nein (Wertung.ofBool f.eigenesVerschulden) = .ja then .dienstgeberErsatz else .keine)
    else if anwendbar1162cRspr .nein .ja mit = .ja then .ermessen else .entschaedigung
  else if Aufloesung19.dienstgeberErsatz (Wertung.ofBool (!f.wichtigerGrund)) .nein = .ja then .dienstgeberErsatz
  else if !f.dienstgeberSchuld then .keine
  else if anwendbar1162cRspr .ja mit .nein = .ja then .ermessen else .entschaedigung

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
  { id := "wer", text := "Hat Ihr Dienstgeber Sie\nfristlos entlassen?\n(Sonst: Sie sind selbst\nfristlos ausgetreten)", test := Fall.entlassen,
    decl := ``dienstgeberErsatz, dok := "NOR12092397" }

def fragGrundE : Frage :=
  { id := "grund27", text := "Gab es einen wichtigen Grund, und\nhat der Dienstgeber ohne Zögern\nentlassen, als er davon erfuhr?",
    test := fun f => f.wichtigerGrund && f.sofortAusgesprochen, decl := ``kuendigungsentschaedigung, dok := "NOR12092396" }

def fragSchuldE : Frage :=
  { id := "schuld28", text := "Haben Sie die Entlassung\nselbst verschuldet?", test := Fall.eigenesVerschulden,
    decl := ``dienstgeberErsatz, dok := "NOR12092397" }

def fragMit : Frage :=
  { id := "mit32e", text := "Haben Sie die Entlassung mit ausgelöst,\nund zwar durch etwas Zusätzliches\nneben dem genannten Grund?", test := Fall.mitverursacht,
    decl := ``richterErmessen, dok := "NOR12092401" }

def fragGrundA : Frage :=
  { id := "grund26", text := "Gab es für Ihren Austritt\neinen wichtigen Grund?", test := Fall.wichtigerGrund,
    decl := ``dienstgeberErsatz, dok := "NOR12092395" }

def fragDg : Frage :=
  { id := "dg29", text := "Ist der Dienstgeber an\nIhrem Austritt schuld?", test := Fall.dienstgeberSchuld,
    decl := ``kuendigungsentschaedigung, dok := "NOR12092398" }

def fragMitA : Frage :=
  { id := "mit32a", text := "War Ihr eigenes Verhalten so schwer,\ndass es auch eine Trennung\ngerechtfertigt hätte?", test := Fall.mitverursacht,
    decl := ``richterErmessen, dok := "NOR12092401" }

def baumEntlassung : Baum :=
  .frage fragGrundE (.frage fragSchuldE (.blatt .dienstgeberErsatz) (.blatt .keine))
    (.frage fragMit (.blatt .ermessen) (.blatt .entschaedigung))

def baumAustritt : Baum :=
  .frage fragGrundA
    (.frage fragDg (.frage fragMitA (.blatt .ermessen) (.blatt .entschaedigung)) (.blatt .keine))
    (.blatt .dienstgeberErsatz)

def baum : Baum := .frage fragWer baumEntlassung baumAustritt

/-- **Satz (Baum und Modell):** Der Baum liefert für jeden Fall das Ergebnis der Regeln. -/
theorem baum_wie_modell26 (f : Fall) : auswerten f baum = ausgang f := by
  obtain ⟨a, b, c, d, e, g⟩ := f
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases g <;> decide

/-! ## Die Zeichnung -/

def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (dok : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.AngG.Aufloesung19 decl, ris := risUrl dok }

def ausgangId : Ausgang → String
  | .entschaedigung => "entschaedigung"
  | .ermessen => "ermessen"
  | .dienstgeberErsatz => "dgErsatz"
  | .keine => "keine"

def ausgangKnoten : Ausgang → Knoten
  | .entschaedigung => knoten "entschaedigung" "Kündigungsentschädigung bis zum\nordentlichen Ende, erste 3 Monate\nohne Abzug. Klage binnen 6 Monaten.\nEntlassung bekämpfen: nur 2 Wochen\n(siehe unter dem Bild)" .erfuellt
      ``kuendigungsentschaedigung "NOR12092398"
  | .ermessen => knoten "ermessen" "Der Richter entscheidet,\nob und wie viel.\nKlage binnen 6 Monaten.\nEntlassung bekämpfen: nur 2 Wochen\n(siehe unter dem Bild)" .ende ``richterErmessen "NOR12092401"
  | .dienstgeberErsatz => knoten "dgErsatz" "Sie haften für den Schaden.\nNoch nicht fälliges Entgelt nur,\nsoweit die Arbeit ihm nicht\n(großteils) wertlos wurde." .verletzt
      ``dienstgeberErsatz "NOR12092397"
  | .keine => knoten "keine" "Keine Entschädigung." .ende ``kuendigungsentschaedigung "NOR12092398"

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
  titel := "Fristlos entlassen oder ausgetreten:\nWas steht Ihnen zu,\nbis wann klagen Sie?"
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "wer" then .anfang else .zwischen) f.decl f.dok) ++
    [Ausgang.entschaedigung, .ermessen, .dienstgeberErsatz, .keine].map ausgangKnoten
  kanten := baum.kanten

theorem fristlos_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem fristlos_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- Elf Knoten, davon vier Enden. -/
theorem fristlos_diagramm_zaehlen : diagramm.knoten.length = 11 ∧ diagramm.endknoten.length = 4 := by decide +kernel

theorem fristlos_ausgang_beispiele :
    ausgang ⟨true, false, true, false, false, false⟩ = .entschaedigung ∧ ausgang ⟨true, false, true, false, true, false⟩ = .ermessen ∧
    ausgang ⟨true, false, true, true, false, false⟩ = .entschaedigung ∧ ausgang ⟨true, true, false, true, false, false⟩ = .entschaedigung ∧
    ausgang ⟨true, true, true, true, false, false⟩ = .dienstgeberErsatz ∧ ausgang ⟨true, true, true, false, false, false⟩ = .keine ∧
    ausgang ⟨false, false, true, false, false, false⟩ = .dienstgeberErsatz ∧ ausgang ⟨false, true, true, false, false, false⟩ = .keine ∧
    ausgang ⟨false, true, true, false, false, true⟩ = .entschaedigung ∧ ausgang ⟨false, true, true, true, false, true⟩ = .entschaedigung ∧
    ausgang ⟨false, true, true, false, true, true⟩ = .ermessen := by decide

/-- Nur die erste Frage ist als Anfang gezeichnet. -/
theorem fristlos_diagramm_anfang : (diagramm.knoten.filter (fun k => k.art == .anfang)).map (·.id) = ["wer"] := by decide +kernel

/-- Die Pfeile der Zeichnung (von, nach). -/
theorem fristlos_diagramm_pfeile :
    diagramm.kanten.map (fun k => (k.von, k.nach)) =
      [("wer", "grund27"), ("wer", "grund26"), ("grund27", "schuld28"), ("grund27", "mit32e"), ("schuld28", "dgErsatz"), ("schuld28", "keine"),
       ("mit32e", "ermessen"), ("mit32e", "entschaedigung"), ("grund26", "dg29"), ("grund26", "dgErsatz"), ("dg29", "mit32a"), ("dg29", "keine"),
       ("mit32a", "ermessen"), ("mit32a", "entschaedigung")] := by decide +kernel

end AustrianLawLean.AngG.DiagrammFristlos26
