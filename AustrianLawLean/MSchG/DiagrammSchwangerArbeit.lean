import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.MSchG.GeltungGefahren1
import AustrianLawLean.MSchG.VerboteneArbeiten4
import AustrianLawLean.MSchG.ArbeitszeitStillen6
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Entscheidungsbaum ‚Schwanger: Darf ich diese Arbeit noch machen?‘

Der Baum folgt den Beschäftigungsverboten der §§ 1, 3, 4, 6, 7 und 8 des Mutterschutzgesetzes 1979 (Gesetzesnummer
`10008464`). Er fragt nur, was eine Frau selbst beantworten kann. Ob eine Ausnahme bei Nacht oder Sonntag greift, sagt die
Liste unter dem Bild; ob eine Arbeit unter die Verbote fällt, entscheidet im Zweifel das Arbeitsinspektorat.
Was unbekannt ist, führt zu ‚nachfragen‘.

## Befunde

* **Befund:** Auch wenn keine Frage zutrifft, sagt der Baum nicht, dass die Arbeit ungefährlich ist
  (`schwanger_kein_verbot_heisst_nur_keine_frage`).
* **Befund:** Die Fragen rechnen wie die Module (`schwanger_baum_wie_modell`).

## Nicht modelliert

* Arbeiten, die erst nach einer Entscheidung des Arbeitsinspektorats verboten sind (§ 4 Abs 5), und der Tabakrauch
  (§ 4 Abs 6); beides steht unter dem Bild.
* Stillende Mütter: der Baum gilt nur in der Schwangerschaft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 6, 7, 8 MSchG 1979 als Entscheidungsbaum | `schwanger_baum_wie_modell`, `schwanger_entscheidung`, `schwanger_antwort_hat_pfeil`, `schwanger_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.DiagrammSchwangerArbeit

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. -/
inductive Blatt where
  | andereRegeln
  | rundUmGeburt
  | verboteneArbeit
  | zeit
  | zuLange
  | keinVerbot
  | nachfragen
  deriving DecidableEq, Repr

/-- Die Antworten; alles darf unbekannt sein (`offen`). -/
structure Lage where
  angestellt : Wertung
  geburtNahe : Wertung
  liste : Wertung
  zeiten : Wertung
  lang : Wertung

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

def fragAngestellt : Frage := ⟨"angestellt", "Sind Sie angestellt, in der Lehre oder\nHeimarbeiterin?\n(Nein bei Selbständigkeit, freiem Dienstvertrag,\nLandarbeit und Dienst bei Land oder Gemeinde\naußerhalb eines Betriebs.)", Lage.angestellt, "NOR40178132"⟩
def fragGeburt : Frage := ⟨"geburt", "Sind es höchstens acht Wochen bis zum\nGeburtstermin, oder hat eine Fachärztin\nbescheinigt, dass Weiterarbeit für Sie\noder das Kind gefährlich ist?", Lage.geburtNahe, "NOR40262510"⟩
def fragListe : Frage := ⟨"liste", "Heben Sie öfter mehr als 5 kg oder ab und zu\nmehr als 10 kg, oder trifft eine andere Zeile der\nListe unter dem Bild auf Ihre Arbeit zu?", Lage.liste, "NOR40240545"⟩
def fragZeiten : Frage := ⟨"zeiten", "Arbeiten Sie zwischen 20 und 6 Uhr oder an\nSonn- und Feiertagen, ohne dass eine Ausnahme\nunter dem Bild für Ihre Branche gilt?", Lage.zeiten, "NOR40196034"⟩
def fragLang : Frage := ⟨"lang", "Arbeiten Sie über Ihre normale Arbeitszeit,\nmehr als 9 Stunden am Tag oder\nmehr als 40 in der Woche?", Lage.lang, "NOR12099214"⟩

def baum : Baum :=
  .frage fragAngestellt
    (.frage fragGeburt (.blatt .rundUmGeburt)
      (.frage fragListe (.blatt .verboteneArbeit)
        (.frage fragZeiten (.blatt .zeit)
          (.frage fragLang (.blatt .zuLange) (.blatt .keinVerbot)))))
    (.blatt .andereRegeln)

def Blatt.text : Blatt → String
  | .andereRegeln => "Dieser Baum gilt für Sie nicht.\nDafür gibt es andere Regeln. Bei freiem\nDienstvertrag gilt aber das Arbeitsverbot\nrund um die Geburt."
  | .rundUmGeburt => "Nein. Jetzt dürfen Sie nicht\nmehr arbeiten."
  | .verboteneArbeit => "Nein. Diese Arbeit ist verboten.\nDer Arbeitgeber muss sie ändern,\nSie versetzen oder freistellen."
  | .zeit => "Nein, nicht zu diesen Zeiten."
  | .zuLange => "Nein. So lange dürfen Sie\nnicht arbeiten."
  | .keinVerbot => "Aus diesen Fragen folgt kein Verbot.\nDas heißt nicht, dass die Arbeit ungefährlich ist:\nDie Liste ist nicht vollständig.\nBei Zweifeln entscheidet das Arbeitsinspektorat."
  | .nachfragen => "Unsicher? Fragen Sie das\nArbeitsinspektorat. Es entscheidet\nim Zweifel."

/-! ## Vergleich mit den Modulen -/

/-- Was man über eine Arbeit wissen muss, um die Antworten aus den Modulen zu bilden. -/
structure Fall where
  beschaeftigung : GeltungGefahren1.Beschaeftigung
  wochenBisEntbindung : Nat
  zeugnis : Bool
  wochenSeitBeginn : Nat
  arbeiten : List VerboteneArbeiten4.Arbeit
  branche : ArbeitszeitStillen6.Branche
  ruhe : Bool
  bewilligt : Bool
  beginnMinute : Nat
  dauerMinuten : Nat
  sonntag : Bool
  betrieb : ArbeitszeitStillen6.Betrieb
  wocheMinuten : Nat
  normalMinuten : Nat

/-- Trifft eine Zeile der Liste zu? Eine einzige Zeile `ja` genügt; sonst `offen`, wenn eine offen ist. -/
def listeAus (wochen : Nat) (l : List VerboteneArbeiten4.Arbeit) : Wertung :=
  if l.any (fun a => decide (VerboteneArbeiten4.faellt wochen a = .ja)) then .ja
  else if l.any (fun a => decide (VerboteneArbeiten4.faellt wochen a = .offen)) then .offen
  else .nein

/-- Nachts oder an einem Sonntag ohne Ausnahme? Ein unmöglicher Einsatz ist `offen`. -/
def zeitenAus (f : Fall) : Wertung :=
  match ArbeitszeitStillen6.einsatzErlaubt
      (ArbeitszeitStillen6.schlussStunde f.branche f.ruhe f.bewilligt false) f.beginnMinute f.dauerMinuten with
  | none => .offen
  | some nachtOk => Wertung.ofBool (!nachtOk || (f.sonntag && !ArbeitszeitStillen6.sonntagErlaubt f.betrieb))

/-- Zu lange? Eine unmögliche Eingabe (Tag länger als die Woche) ist `offen`. -/
def langAus (f : Fall) : Wertung :=
  match ArbeitszeitStillen6.arbeitszeitErlaubt f.dauerMinuten f.wocheMinuten f.normalMinuten with
  | none => .offen
  | some ok => Wertung.ofBool (!ok)

/-- Die Antworten auf die Fragen des Baums aus den Modulen. -/
def lageZu (f : Fall) : Lage :=
  { angestellt := Wertung.ofBool (GeltungGefahren1.geltung f.beschaeftigung == .ganz)
    geburtNahe := Wertung.ofBool (Mutterschutz.beschaeftigungsverbotVorGeburt f.wochenBisEntbindung f.zeugnis)
    liste := listeAus f.wochenSeitBeginn f.arbeiten
    zeiten := zeitenAus f
    lang := langAus f }

/-- Das Ergebnis, aus den Modulen zusammengesetzt. -/
def entscheidung (v : Lage) : Blatt :=
  match v.angestellt, v.geburtNahe, v.liste, v.zeiten, v.lang with
  | .offen, _, _, _, _ => .nachfragen
  | .nein, _, _, _, _ => .andereRegeln
  | .ja, .offen, _, _, _ => .nachfragen
  | .ja, .ja, _, _, _ => .rundUmGeburt
  | .ja, .nein, .offen, _, _ => .nachfragen
  | .ja, .nein, .ja, _, _ => .verboteneArbeit
  | .ja, .nein, .nein, .offen, _ => .nachfragen
  | .ja, .nein, .nein, .ja, _ => .zeit
  | .ja, .nein, .nein, .nein, .offen => .nachfragen
  | .ja, .nein, .nein, .nein, .ja => .zuLange
  | .ja, .nein, .nein, .nein, .nein => .keinVerbot

/-- **Satz:** Der Baum ist die Entscheidung. -/
theorem schwanger_entscheidung (v : Lage) : auswerten v baum = entscheidung v := by
  obtain ⟨a, b, c, d, e⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

/-- **Satz:** Aus den Antworten der Module: Endet der Baum bei ‚kein Verbot‘, ist die Frau angestellt, nicht in der
    Acht-Wochen-Frist, keine Zeile der Liste trifft zu, der Einsatz liegt im erlaubten Rahmen und die Arbeitszeit auch. -/
theorem schwanger_baum_wie_modell (f : Fall) (h : auswerten (lageZu f) baum = .keinVerbot) :
    GeltungGefahren1.geltung f.beschaeftigung = .ganz ∧
    Mutterschutz.beschaeftigungsverbotVorGeburt f.wochenBisEntbindung f.zeugnis = false ∧
    listeAus f.wochenSeitBeginn f.arbeiten = .nein ∧ zeitenAus f = .nein ∧ langAus f = .nein := by
  rw [schwanger_entscheidung] at h
  unfold entscheidung lageZu at h
  dsimp only at h
  have ofb : ∀ b : Bool, Wertung.ofBool b = .ja → b = true := by intro b; cases b <;> simp [Wertung.ofBool]
  have ofn : ∀ b : Bool, Wertung.ofBool b = .nein → b = false := by intro b; cases b <;> simp [Wertung.ofBool]
  split at h <;> try (exact absurd h (by decide))
  rename_i ha hb hc hd he
  refine ⟨?_, ofn _ hb, hc, hd, he⟩
  have := ofb _ ha
  simpa using this

/-- **Befund:** ‚Kein Verbot‘ heißt nur: keine der Fragen traf zu. -/
theorem schwanger_kein_verbot_heisst_nur_keine_frage :
    VerboteneArbeiten4.verbotWerdende 10 [] .nein .nein none = .offen ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ baum = .keinVerbot := by decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem schwanger_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .offen, .nein, .nein⟩].map (auswerten · baum) =
      [.andereRegeln, .rundUmGeburt, .verboteneArbeit, .zeit, .zuLange, .keinVerbot, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .andereRegeln => "b-andere" | .rundUmGeburt => "b-geburt" | .verboteneArbeit => "b-arbeit" | .zeit => "b-zeit"
  | .zuLange => "b-lang" | .keinVerbot => "b-kein" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.MSchG.DiagrammSchwangerArbeit `AustrianLawLean.MSchG.DiagrammSchwangerArbeit.entscheidung, ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .andereRegeln => "NOR40178132"
  | .rundUmGeburt => "NOR40262510"
  | .verboteneArbeit => "NOR12110925"
  | .zeit => "NOR40196034"
  | .zuLange => "NOR12099214"
  | .keinVerbot | .nachfragen => "NOR40240545"

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.andereRegeln, .rundUmGeburt, .verboteneArbeit, .zeit, .zuLange, .keinVerbot]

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
  titel := "Schwanger: Darf ich diese Arbeit noch machen?\nSagen Sie Ihrem Arbeitgeber gleich Bescheid: Schutz und Lohn hängen daran.\nUnsicher bei einer Frage? Das Arbeitsinspektorat entscheidet im Zweifel."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "angestellt" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem schwanger_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach der Art der Beschäftigung. -/
theorem schwanger_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["angestellt"] := by decide +kernel

/-- **Satz:** Zu jedem Kasten außer dem ersten führt ein Pfeil. -/
theorem schwanger_alle_erreicht :
    (diagramm.knoten.filter (fun k => !diagramm.kanten.any (fun e => e.nach == k.id))).map (·.id) = ["angestellt"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem schwanger_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem schwanger_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-! ## Beispiele für die Antworten aus den Modulen -/

/-- Angestellte in der 16. Woche, 8 bis 16 Uhr an einem Werktag. -/
def beispiel : Fall :=
  ⟨.dienstnehmerin, 20, false, 16, [], .gastgewerbe, true, true, 480, 480, false, ArbeitszeitStillen6.ohneAusnahme,
    2400, 480⟩

theorem schwanger_beispiel_liste :
    listeAus 16 [] = .nein ∧ listeAus 16 [.bergbau] = .ja ∧ listeAus 16 [.biologisch false] = .offen ∧
    listeAus 16 [.biologisch false, .bergbau] = .ja ∧ listeAus 16 [.sitzen true] = .nein := by decide

theorem schwanger_beispiel_zeiten :
    zeitenAus beispiel = .nein ∧ zeitenAus { beispiel with beginnMinute := 1200, dauerMinuten := 120 } = .nein ∧
    zeitenAus { beispiel with beginnMinute := 1200, dauerMinuten := 180 } = .ja ∧
    zeitenAus { beispiel with beginnMinute := 1500 } = .offen ∧
    zeitenAus { beispiel with sonntag := true } = .ja ∧
    zeitenAus { beispiel with betrieb := { ArbeitszeitStillen6.ohneAusnahme with brancheZ1 := true } } = .nein ∧
    zeitenAus { beispiel with sonntag := true,
                              betrieb := { ArbeitszeitStillen6.ohneAusnahme with brancheZ1 := true } } = .nein := by
  decide

theorem schwanger_beispiel_lang :
    langAus beispiel = .nein ∧ langAus { beispiel with dauerMinuten := 500 } = .ja ∧
    langAus { beispiel with wocheMinuten := 400 } = .offen ∧ auswerten (lageZu beispiel) baum = .keinVerbot := by decide

end AustrianLawLean.MSchG.DiagrammSchwangerArbeit
