import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.MSchG.GeltungGefahren1
import AustrianLawLean.MSchG.VerboteneArbeiten4
import AustrianLawLean.MSchG.ArbeitszeitStillen6
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Entscheidungsbaum ‚Schwanger: Darf ich diese Arbeit noch machen?‘

Der Baum folgt den Beschäftigungsverboten der §§ 1, 3, 4, 6, 7 und 8 des Mutterschutzgesetzes 1979 (Gesetzesnummer
`10008464`). Er fragt nur, was eine Frau selbst beantworten kann. Ob eine Ausnahme bei Nacht oder Sonntag greift, sagt die
Liste unter dem Bild; ob eine Arbeit unter die Verbote fällt, entscheidet im Zweifel das Arbeitsinspektorat. Heimarbeit und
in die Hausgemeinschaft aufgenommene Hausangestellte führt der Baum nicht weiter (§§ 24, 25, 31), sie bekommen den Hinweis
auf Sonderregeln. Was unbekannt ist, führt zu ‚nachfragen‘.

## Befunde

* **Befund:** Auch wenn keine Frage zutrifft, sagt der Baum nicht, dass die Arbeit ungefährlich ist
  (`schwanger_kein_verbot_heisst_nur_keine_frage`).
* **Befund:** Nachts nach 22 Uhr ist nur bei Bühne und Kino mit Bewilligung (bis 23 Uhr) und am Theater (bis 24 Uhr)
  etwas erlaubt; eine Ausnahme ‚für die Branche‘ reicht nicht (`schwanger_beispiel_zeiten`).
* **Befund:** Die Fragen rechnen wie die Module (`schwanger_baum_wie_modell`).

## Nicht modelliert

* Arbeiten, die erst nach einer Entscheidung des Arbeitsinspektorats nach § 4 Abs 5 verboten sind, und der Tabakrauch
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
  | sonderregeln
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
  sonder : Wertung
  geburtNahe : Wertung
  liste : Wertung
  nacht : Wertung
  abend : Wertung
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

def fragAngestellt : Frage := ⟨"angestellt", "Sind Sie angestellt, in der Lehre oder in Heimarbeit?\n(Ja auch beim Bund und als Lehrerin an\nöffentlichen Pflichtschulen. Nein bei\nSelbständigkeit, freiem Dienstvertrag, Landarbeit\nund sonst bei Land oder Gemeinde außerhalb\neines Betriebs.)", Lage.angestellt, "NOR40178132"⟩
def fragSonder : Frage := ⟨"sonder", "Arbeiten Sie in Heimarbeit, oder wohnen Sie\nals Hausangestellte im Haushalt Ihres\nArbeitgebers?", Lage.sonder, "NOR40052548"⟩
def fragGeburt : Frage := ⟨"geburt", "Sind es höchstens acht Wochen bis zum\nGeburtstermin, oder haben Sie ein\nFreistellungszeugnis einer Fachärztin, eines\nAmtsarztes oder Arbeitsinspektionsarztes?", Lage.geburtNahe, "NOR40262510"⟩
def fragListe : Frage := ⟨"liste", "Ist Ihre Arbeit schwer oder gefährlich? Heben Sie\nöfter mehr als 5 kg (ab und zu mehr als 10 kg),\ntragen oder schieben Sie öfter mehr als 8 kg\n(ab und zu mehr als 15 kg), oder trifft eine andere\nZeile der Liste unter dem Bild zu?", Lage.liste, "NOR40240545"⟩
def fragNacht : Frage := ⟨"nacht", "Arbeiten Sie je zwischen 22 und 6 Uhr?\n(Nicht mitzählen: bis 23 Uhr bei Bühne oder Kino\nmit Bewilligung, bis 24 Uhr nach dem\nTheaterarbeitsgesetz, je mit 11 Stunden Ruhe.)", Lage.nacht, "NOR40196034"⟩
def fragAbend : Frage := ⟨"abend", "Arbeiten Sie nach 20 Uhr oder an Sonn- und\nFeiertagen, ohne dass Ihr Fall unter dem\nBild erlaubt ist?", Lage.abend, "NOR40196035"⟩
def fragLang : Frage := ⟨"lang", "Arbeiten Sie länger als die tägliche\nNormalarbeitszeit nach Gesetz oder\nKollektivvertrag, mehr als 9 Stunden am Tag\noder mehr als 40 in der Woche?", Lage.lang, "NOR12099214"⟩

def baum : Baum :=
  .frage fragAngestellt
    (.frage fragSonder (.blatt .sonderregeln)
      (.frage fragGeburt (.blatt .rundUmGeburt)
        (.frage fragListe (.blatt .verboteneArbeit)
          (.frage fragNacht (.blatt .zeit)
            (.frage fragAbend (.blatt .zeit)
              (.frage fragLang (.blatt .zuLange) (.blatt .keinVerbot)))))))
    (.blatt .andereRegeln)

def Blatt.text : Blatt → String
  | .andereRegeln => "Dieser Baum gilt für Sie nicht.\nDafür gibt es andere Regeln. Bei freiem\nDienstvertrag gelten aber das Arbeitsverbot\nrund um die Geburt und die Freistellung\nmit ärztlichem Zeugnis."
  | .sonderregeln => "Für Sie gelten Sonderregeln.\nDas Gesetz schützt auch Sie.\nFragen Sie das Arbeitsinspektorat."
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
  /-- Hausangestellte, in die Hausgemeinschaft des Dienstgebers aufgenommen (§ 24). -/
  haushalt : Bool
  wochenBisEntbindung : Nat
  /-- § 3 Abs 3: medizinische Indikation der Verordnung, fachärztliches Zeugnis, Zeugnis eines Amts- oder
      Arbeitsinspektionsarztes. -/
  indikation : Bool
  facharzt : Bool
  amtsarzt : Bool
  wochenSeitBeginn : Nat
  arbeiten : List VerboteneArbeiten4.Arbeit
  /-- § 4 Abs 1: schwere körperliche oder sonst schädliche Arbeit. -/
  schwer : Wertung
  /-- § 4 Abs 3: besondere Unfallgefahr. -/
  unfallgefahr : Wertung
  /-- § 4 Abs 4: Entscheidung des Arbeitsinspektorats, falls ergangen. -/
  inspektorat : Option Bool
  branche : ArbeitszeitStillen6.Branche
  ruhe : Bool
  bewilligt : Bool
  beginnMinute : Nat
  dauerMinuten : Nat
  sonntag : Bool
  betrieb : ArbeitszeitStillen6.Betrieb
  wocheMinuten : Nat
  normalMinuten : Nat

/-- Ist die Arbeit nach § 4 verboten (`verbotWerdende`)? Eine Entscheidung des Arbeitsinspektorats, dass sie nicht unter
    ein Verbot fällt, gibt `nein`; ohne sie ist sie `offen`, wenn eine Zeile, die schwere Arbeit oder die Unfallgefahr offen
    ist, sonst trifft die Frage nicht zu. -/
def listeAus (wochen : Nat) (l : List VerboteneArbeiten4.Arbeit) (schwer unfallgefahr : Wertung)
    (inspektorat : Option Bool) : Wertung :=
  if VerboteneArbeiten4.verbotWerdende wochen l schwer unfallgefahr inspektorat = .ja then .ja
  else if inspektorat = some false then .nein
  else if l.any (fun a => decide (VerboteneArbeiten4.faellt wochen a = .offen)) || decide (schwer = .offen)
      || decide (unfallgefahr = .offen) then .offen
  else .nein

/-- Nach 22 Uhr (bei Bühne oder Kino mit Bewilligung nach 23, nach dem Theaterarbeitsgesetz nach 24) oder vor 6 Uhr?
    Ein unmöglicher Einsatz ist `offen`. -/
def nachtAus (f : Fall) : Wertung :=
  match ArbeitszeitStillen6.einsatzErlaubt
      (max 22 (ArbeitszeitStillen6.schlussStunde f.branche f.ruhe f.bewilligt false)) f.beginnMinute f.dauerMinuten with
  | none => .offen
  | some ok => Wertung.ofBool (!ok)

/-- Nach der Schlussstunde oder an einem Sonntag ohne Ausnahme? Unmögliche Eingaben sind `offen`. -/
def abendAus (f : Fall) : Wertung :=
  match ArbeitszeitStillen6.einsatzErlaubt
      (ArbeitszeitStillen6.schlussStunde f.branche f.ruhe f.bewilligt false) f.beginnMinute f.dauerMinuten with
  | none => .offen
  | some abendOk =>
    if !f.sonntag then Wertung.ofBool (!abendOk)
    else match ArbeitszeitStillen6.sonntagErlaubt f.betrieb with
      | none => .offen
      | some s => Wertung.ofBool (!abendOk || !s)

/-- Zu lange? Eine unmögliche Eingabe (Tag länger als die Woche) ist `offen`. -/
def langAus (f : Fall) : Wertung :=
  match ArbeitszeitStillen6.arbeitszeitErlaubt f.dauerMinuten f.wocheMinuten f.normalMinuten with
  | none => .offen
  | some ok => Wertung.ofBool (!ok)

/-- Die Antworten auf die Fragen des Baums aus den Modulen. -/
def lageZu (f : Fall) : Lage :=
  { angestellt := Wertung.ofBool (GeltungGefahren1.geltung f.beschaeftigung == .ganz)
    sonder := Wertung.ofBool (f.haushalt || f.beschaeftigung == .heimarbeiterin)
    geburtNahe := Wertung.ofBool (Mutterschutz.beschaeftigungsverbotVorGeburt f.wochenBisEntbindung
      (VerboteneArbeiten4.freistellungsZeugnis f.indikation f.facharzt f.amtsarzt))
    liste := listeAus f.wochenSeitBeginn f.arbeiten f.schwer f.unfallgefahr f.inspektorat
    nacht := nachtAus f
    abend := abendAus f
    lang := langAus f }

/-- Das Ergebnis, aus den Modulen zusammengesetzt. -/
def entscheidung (v : Lage) : Blatt :=
  match v.angestellt, v.sonder, v.geburtNahe, v.liste, v.nacht, v.abend, v.lang with
  | .offen, _, _, _, _, _, _ => .nachfragen
  | .nein, _, _, _, _, _, _ => .andereRegeln
  | .ja, .offen, _, _, _, _, _ => .nachfragen
  | .ja, .ja, _, _, _, _, _ => .sonderregeln
  | .ja, .nein, .offen, _, _, _, _ => .nachfragen
  | .ja, .nein, .ja, _, _, _, _ => .rundUmGeburt
  | .ja, .nein, .nein, .offen, _, _, _ => .nachfragen
  | .ja, .nein, .nein, .ja, _, _, _ => .verboteneArbeit
  | .ja, .nein, .nein, .nein, .offen, _, _ => .nachfragen
  | .ja, .nein, .nein, .nein, .ja, _, _ => .zeit
  | .ja, .nein, .nein, .nein, .nein, .offen, _ => .nachfragen
  | .ja, .nein, .nein, .nein, .nein, .ja, _ => .zeit
  | .ja, .nein, .nein, .nein, .nein, .nein, .offen => .nachfragen
  | .ja, .nein, .nein, .nein, .nein, .nein, .ja => .zuLange
  | .ja, .nein, .nein, .nein, .nein, .nein, .nein => .keinVerbot

/-- **Satz:** Der Baum ist die Entscheidung. -/
theorem schwanger_entscheidung (v : Lage) : auswerten v baum = entscheidung v := by
  obtain ⟨a, b, c, d, e, g, h⟩ := v
  cases a <;> try rfl
  all_goals (cases b <;> try rfl)
  all_goals (cases c <;> try rfl)
  all_goals (cases d <;> try rfl)
  all_goals (cases e <;> try rfl)
  all_goals (cases g <;> try rfl)
  all_goals (cases h <;> rfl)

/-- **Satz:** ‚Kein Verbot‘ folgt nur, wenn alle Voraussetzungen der Fragen verneint sind. -/
theorem schwanger_kein_verbot_antworten (v : Lage) (h : entscheidung v = .keinVerbot) :
    v.angestellt = .ja ∧ v.sonder = .nein ∧ v.geburtNahe = .nein ∧ v.liste = .nein ∧ v.nacht = .nein ∧
    v.abend = .nein ∧ v.lang = .nein := by
  unfold entscheidung at h
  split at h <;> try (exact absurd h (by decide))
  rename_i h1 h2 h3 h4 h5 h6 h7
  exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- **Satz:** Aus den Antworten der Module: Endet der Baum bei ‚kein Verbot‘, gilt das Gesetz ganz, es gelten keine
    Sonderregeln, es ist nicht die Zeit rund um die Geburt, kein Verbot nach § 4 trifft zu, der Einsatz liegt im erlaubten
    Rahmen und die Arbeitszeit auch. -/
theorem schwanger_baum_wie_modell (f : Fall) (h : auswerten (lageZu f) baum = .keinVerbot) :
    GeltungGefahren1.geltung f.beschaeftigung = .ganz ∧ f.haushalt = false ∧
    Mutterschutz.beschaeftigungsverbotVorGeburt f.wochenBisEntbindung
      (VerboteneArbeiten4.freistellungsZeugnis f.indikation f.facharzt f.amtsarzt) = false ∧
    listeAus f.wochenSeitBeginn f.arbeiten f.schwer f.unfallgefahr f.inspektorat = .nein ∧
    nachtAus f = .nein ∧ abendAus f = .nein ∧ langAus f = .nein := by
  rw [schwanger_entscheidung] at h
  obtain ⟨ha, hb, hc, hd, he, hg, hh⟩ := schwanger_kein_verbot_antworten _ h
  unfold lageZu at ha hb hc hd he hg hh
  dsimp only at ha hb hc hd he hg hh
  have ofb : ∀ b : Bool, Wertung.ofBool b = .ja → b = true := by intro b; cases b <;> simp [Wertung.ofBool]
  have ofn : ∀ b : Bool, Wertung.ofBool b = .nein → b = false := by intro b; cases b <;> simp [Wertung.ofBool]
  refine ⟨?_, ?_, ofn _ hc, hd, he, hg, hh⟩
  · have := ofb _ ha
    simpa using this
  · have := ofn _ hb
    simp only [Bool.or_eq_false_iff] at this
    exact this.1

/-- **Befund:** ‚Kein Verbot‘ heißt nur: keine der Fragen traf zu. -/
theorem schwanger_kein_verbot_heisst_nur_keine_frage :
    VerboteneArbeiten4.verbotWerdende 10 [] .nein .nein none = .offen ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ baum = .keinVerbot := by decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem schwanger_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .ja, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .offen, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.andereRegeln, .sonderregeln, .rundUmGeburt, .verboteneArbeit, .zeit, .zeit, .zuLange, .keinVerbot,
        .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .andereRegeln => "b-andere" | .sonderregeln => "b-sonder" | .rundUmGeburt => "b-geburt" | .verboteneArbeit => "b-arbeit" | .zeit => "b-zeit"
  | .zuLange => "b-lang" | .keinVerbot => "b-kein" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.MSchG.DiagrammSchwangerArbeit `AustrianLawLean.MSchG.DiagrammSchwangerArbeit.entscheidung, ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .andereRegeln => "NOR40178132"
  | .sonderregeln => "NOR40052548"
  | .rundUmGeburt => "NOR40262510"
  | .verboteneArbeit => "NOR12110925"
  | .zeit => "NOR40196034"
  | .zuLange => "NOR12099214"
  | .keinVerbot | .nachfragen => "NOR40240545"

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.andereRegeln, .sonderregeln, .rundUmGeburt, .verboteneArbeit, .zeit, .zuLange, .keinVerbot]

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
  ⟨.dienstnehmerin, false, 20, false, false, false, 16, [], .nein, .nein, none, .gastgewerbe, true, true, 480, 480, false,
    ArbeitszeitStillen6.ohneAusnahme, 2400, 480⟩

/-- Die Liste der § 4 Abs 1 bis 4, mit schwerer Arbeit, Unfallgefahr und Entscheidung des Inspektorats. -/
theorem schwanger_beispiel_liste :
    listeAus 16 [] .nein .nein none = .nein ∧ listeAus 16 [.bergbau] .nein .nein none = .ja ∧
    listeAus 16 [.biologisch false] .nein .nein none = .offen ∧
    listeAus 16 [.biologisch false, .bergbau] .nein .nein none = .ja ∧
    listeAus 16 [.sitzen true] .nein .nein none = .nein ∧ listeAus 16 [] .ja .nein none = .ja ∧
    listeAus 16 [] .nein .ja none = .ja ∧ listeAus 16 [] .offen .nein none = .offen ∧
    listeAus 16 [] .nein .offen none = .offen ∧ listeAus 16 [.biologisch false] .nein .nein (some false) = .nein ∧
    listeAus 16 [] .nein .nein (some true) = .ja ∧ listeAus 16 [.bergbau] .nein .nein (some false) = .ja := by decide

/-- Uhrzeiten: bis 22 Uhr im Gastgewerbe mit Bewilligung erlaubt, eine Minute später nicht; Bühne mit Bewilligung bis 23
    Uhr, ohne nur bis 22 Uhr; Theaterarbeitsgesetz bis 24 Uhr; Krankenpflege nur bis 22 Uhr. -/
theorem schwanger_beispiel_zeiten :
    nachtAus { beispiel with beginnMinute := 1200, dauerMinuten := 120 } = .nein ∧
    nachtAus { beispiel with beginnMinute := 1200, dauerMinuten := 121 } = .ja ∧
    nachtAus { beispiel with beginnMinute := 1200, dauerMinuten := 90, branche := .andere } = .nein ∧
    abendAus { beispiel with beginnMinute := 1200, dauerMinuten := 90, branche := .andere } = .ja ∧
    abendAus { beispiel with beginnMinute := 1200, dauerMinuten := 120 } = .nein ∧
    abendAus { beispiel with beginnMinute := 1140, dauerMinuten := 61, branche := .andere } = .ja ∧
    nachtAus { beispiel with beginnMinute := 1140, dauerMinuten := 61, branche := .andere } = .nein ∧
    nachtAus { beispiel with branche := .buehneKino, beginnMinute := 1200, dauerMinuten := 180 } = .nein ∧
    nachtAus { beispiel with branche := .buehneKino, bewilligt := false, beginnMinute := 1200, dauerMinuten := 121 } = .ja ∧
    nachtAus { beispiel with branche := .theaterArbeitsgesetz, beginnMinute := 1200, dauerMinuten := 240 } = .nein ∧
    nachtAus { beispiel with branche := .verkehrPflegeSchichtFilm, beginnMinute := 1200, dauerMinuten := 600 } = .ja ∧
    nachtAus { beispiel with beginnMinute := 359 } = .ja ∧ nachtAus { beispiel with beginnMinute := 360 } = .nein ∧
    nachtAus { beispiel with beginnMinute := 1500 } = .offen ∧ abendAus { beispiel with beginnMinute := 1500 } = .offen ∧
    abendAus { beispiel with sonntag := true } = .ja ∧ abendAus beispiel = .nein ∧
    abendAus { beispiel with sonntag := true,
                             betrieb := { ArbeitszeitStillen6.ohneAusnahme with brancheZ1 := true } } = .nein ∧
    abendAus { beispiel with sonntag := true,
                             betrieb := { ArbeitszeitStillen6.ohneAusnahme with gleichartigeAndere := 10 } } = .offen := by
  decide

theorem schwanger_beispiel_lang :
    langAus beispiel = .nein ∧ langAus { beispiel with dauerMinuten := 500 } = .ja ∧
    langAus { beispiel with wocheMinuten := 400 } = .offen ∧ auswerten (lageZu beispiel) baum = .keinVerbot := by decide

/-- Grenzen: acht Wochen vor dem Termin, neun nicht; Stehen in der 20. Woche (19 abgelaufen) mit Sitzgelegenheit erlaubt,
    in der 21. nicht; Freistellungszeugnis des Amtsarztes; Lehrerin im Landesdienst; Heimarbeit und Haushalt. -/
theorem schwanger_beispiel_grenzen :
    auswerten (lageZu { beispiel with wochenBisEntbindung := 8 }) baum = .rundUmGeburt ∧
    auswerten (lageZu { beispiel with wochenBisEntbindung := 9 }) baum = .keinVerbot ∧
    auswerten (lageZu { beispiel with amtsarzt := true }) baum = .rundUmGeburt ∧
    auswerten (lageZu { beispiel with indikation := true, facharzt := true }) baum = .rundUmGeburt ∧
    auswerten (lageZu { beispiel with facharzt := true }) baum = .keinVerbot ∧
    auswerten (lageZu { beispiel with wochenSeitBeginn := 19, arbeiten := [.stehen true true 600] }) baum = .keinVerbot ∧
    auswerten (lageZu { beispiel with wochenSeitBeginn := 20, arbeiten := [.stehen true true 600] }) baum =
      .verboteneArbeit ∧
    auswerten (lageZu { beispiel with beschaeftigung := .landGemeinde false true }) baum = .keinVerbot ∧
    auswerten (lageZu { beispiel with beschaeftigung := .landGemeinde false false }) baum = .andereRegeln ∧
    auswerten (lageZu { beispiel with beschaeftigung := .heimarbeiterin }) baum = .sonderregeln ∧
    auswerten (lageZu { beispiel with haushalt := true, sonntag := true }) baum = .sonderregeln := by decide

end AustrianLawLean.MSchG.DiagrammSchwangerArbeit
