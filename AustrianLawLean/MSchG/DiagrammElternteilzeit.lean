import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Entscheidungsbaum ‚Elternteilzeit: Muss mein Arbeitgeber zustimmen?‘

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 15h (`NOR40255815`), § 15i (`NOR40255816`), § 15j (`NOR40178140`), § 15k (`NOR40178141`), § 15l (`NOR40255817`), § 23
(`NOR40274675`).

Der Baum folgt den §§ 15h, 15i und 15j des Mutterschutzgesetzes 1979 (Gesetzesnummer `10008464`). Er fragt, was eine Mutter
selbst beantworten kann. Für den öffentlichen Dienst (§ 23) führt er nicht weiter. Für Väter nach dem
Väter-Karenzgesetz sagt er nichts (nicht geprüft). Was unbekannt ist, führt zu ‚nachfragen‘.

## Befunde

* **Befund:** Einen Anspruch gibt es nur, wenn alle Fragen für den Anspruch mit ja beantwortet sind
  (`eltern_teilzeit_anspruch_antworten`).
* **Befund:** Wer weniger arbeiten will, aber die Bandbreite nicht einhält, kann die Teilzeit nur vereinbaren; wer mit der
  Bandbreite zu wenig Jahre oder einen zu kleinen Betrieb hat, kann nach zwei Wochen ohne Einigung klagen
  (`eltern_teilzeit_vereinbaren_wie_modell`).

## Nicht modelliert

* Die Teilzeit für jedes Kind nur einmal, die Mindestdauer von zwei Monaten und die Höchstdauer von sieben Jahren; sie stehen
  unter dem Bild.
* Die Regeln für den öffentlichen Dienst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15h, 15i, 15j MSchG 1979 als Entscheidungsbaum | `eltern_teilzeit_baum_wie_modell`, `eltern_teilzeit_entscheidung`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.DiagrammElternteilzeit

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. -/
inductive Blatt where
  | oeffentlicherDienst
  | hierNicht
  /-- Nur mit Zustimmung (außerhalb der Bandbreite). -/
  | nurVereinbaren
  /-- Kein Anspruch, aber klagbar (§ 15i, § 15l). -/
  | einigungOderKlage
  | erstMelden
  | anspruch
  | nachfragen
  deriving DecidableEq, Repr

/-- Die Antworten; alles darf unbekannt sein (`offen`). -/
structure Lage where
  oeffentlich : Wertung
  haushalt : Wertung
  unterAcht : Wertung
  bandbreite : Wertung
  betrieb : Wertung
  dauer : Wertung
  gemeldet : Wertung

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

def fragOeffentlich : Frage := ⟨"staat", "Arbeiten Sie im öffentlichen Dienst\n(etwa als Beamtin, Vertragsbedienstete,\nLehrerin oder Richterin)?", Lage.oeffentlich, "NOR40274675"⟩
def fragHaushalt : Frage := ⟨"haushalt", "Leben Sie mit dem Kind im selben Haushalt\n(oder haben Sie die Obsorge), und ist der\nandere Elternteil während Ihrer\nTeilzeit nicht in Karenz?", Lage.haushalt, "NOR40178140"⟩
def fragAlter : Frage := ⟨"alter", "Ist Ihr Kind noch keine acht Jahre alt?", Lage.unterAcht, "NOR40255815"⟩
def fragBandbreite : Frage := ⟨"stunden", "Wollen Sie mindestens ein Fünftel weniger\narbeiten und dabei mindestens 12 Stunden\nin der Woche bleiben?", Lage.bandbreite, "NOR40255815"⟩
def fragBetrieb : Frage := ⟨"betrieb", "Arbeiten in Ihrem Betrieb in der Regel mehr als\n20 Menschen, oder sagt eine Betriebsvereinbarung,\ndass Sie den Anspruch trotzdem haben?", Lage.betrieb, "NOR40255815"⟩
def fragDauer : Frage := ⟨"dauer", "Sind Sie beim Beginn der Teilzeit seit drei\nJahren ununterbrochen dort (Karenz zählt mit)\nund nicht in der Lehre?", Lage.dauer, "NOR40255815"⟩
def fragGemeldet : Frage := ⟨"gemeldet", "Haben Sie die Teilzeit rechtzeitig schriftlich\nangekündigt (drei Monate vor Beginn oder bis zum\nEnde der Schutzfrist nach der Geburt)?", Lage.gemeldet, "NOR40178140"⟩

def baum : Baum :=
  .frage fragOeffentlich (.blatt .oeffentlicherDienst)
    (.frage fragHaushalt
      (.frage fragAlter
        (.frage fragBandbreite
          (.frage fragBetrieb
            (.frage fragDauer
              (.frage fragGemeldet (.blatt .anspruch) (.blatt .erstMelden))
              (.blatt .einigungOderKlage))
            (.blatt .einigungOderKlage))
          (.blatt .nurVereinbaren))
        (.blatt .hierNicht))
      (.blatt .hierNicht))

def Blatt.text : Blatt → String
  | .oeffentlicherDienst => "Für den öffentlichen Dienst gelten eigene\nRegeln. Fragen Sie die Personalvertretung\noder die Arbeiterkammer."
  | .hierNicht => "Elternteilzeit gibt es hier nicht."
  | .nurVereinbaren => "Nur wenn der Arbeitgeber zustimmt.\nEinigen Sie sich darauf, weniger zu arbeiten,\nist das trotzdem Elternteilzeit."
  | .einigungOderKlage => "Kein Anspruch, nur mit Einigung. Kommt nach\nzwei Wochen keine zustande, können Sie klagen.\nDas Gericht weist die Klage ab, soweit der\nArbeitgeber sachliche Gründe hat."
  | .erstMelden => "Sie haben grundsätzlich einen Anspruch.\nKündigen Sie die Teilzeit zuerst schriftlich an,\nsonst ist der Beginn fraglich."
  | .anspruch => "Sie haben einen Anspruch, wenn Sie die Teilzeit für\ndieses Kind noch nicht genommen und das\nHöchstausmaß nicht verbraucht haben. Beginn und\nStunden sind noch zu vereinbaren. Ohne Einigung\nnach vier Wochen dürfen Sie zu Ihren Bedingungen\nbeginnen, frühestens am angekündigten Tag, wenn der\nArbeitgeber nicht binnen zwei weiteren Wochen\nzum Gericht geht."
  | .nachfragen => "Unsicher? Fragen Sie die\nArbeiterkammer oder den Betriebsrat."

/-! ## Vergleich mit dem Modul -/

/-- Was man wissen muss, um die Antworten aus dem Modul zu bilden. -/
structure Fall where
  oeffentlich : Bool
  /-- Eine Betriebsvereinbarung gewährt den Anspruch (§ 15h Abs 4). -/
  betriebsvereinbarung : Bool
  gemeldet : Wertung
  t : Mutterschutz.Teilzeit

/-- Die Antworten auf die Fragen des Baums. -/
def lageZu (f : Fall) : Lage :=
  { oeffentlich := Wertung.ofBool f.oeffentlich
    haushalt := Wertung.ofBool (f.t.haushaltOderObsorge && !f.t.vaterInKarenz)
    unterAcht := Wertung.ofBool (decide (f.t.kindAlter < 8))
    bandbreite := Wertung.ofBool (Mutterschutz.bandbreiteEingehalten f.t)
    betrieb := Wertung.ofBool (decide (20 < f.t.dienstnehmerImBetrieb) || f.betriebsvereinbarung)
    dauer := Wertung.ofBool (decide (36 ≤ f.t.dienstverhaeltnisMonate) && !f.t.lehrling)
    gemeldet := f.gemeldet }

/-- Das Ergebnis, aus den Antworten zusammengesetzt. -/
def entscheidung (v : Lage) : Blatt :=
  match v.oeffentlich, v.haushalt, v.unterAcht, v.bandbreite, v.betrieb, v.dauer, v.gemeldet with
  | .offen, _, _, _, _, _, _ => .nachfragen
  | .ja, _, _, _, _, _, _ => .oeffentlicherDienst
  | .nein, .offen, _, _, _, _, _ => .nachfragen
  | .nein, .nein, _, _, _, _, _ => .hierNicht
  | .nein, .ja, .offen, _, _, _, _ => .nachfragen
  | .nein, .ja, .nein, _, _, _, _ => .hierNicht
  | .nein, .ja, .ja, .offen, _, _, _ => .nachfragen
  | .nein, .ja, .ja, .nein, _, _, _ => .nurVereinbaren
  | .nein, .ja, .ja, .ja, .offen, _, _ => .nachfragen
  | .nein, .ja, .ja, .ja, .nein, _, _ => .einigungOderKlage
  | .nein, .ja, .ja, .ja, .ja, .offen, _ => .nachfragen
  | .nein, .ja, .ja, .ja, .ja, .nein, _ => .einigungOderKlage
  | .nein, .ja, .ja, .ja, .ja, .ja, .offen => .nachfragen
  | .nein, .ja, .ja, .ja, .ja, .ja, .nein => .erstMelden
  | .nein, .ja, .ja, .ja, .ja, .ja, .ja => .anspruch

/-- **Satz:** Der Baum ist die Entscheidung. -/
theorem eltern_teilzeit_entscheidung (v : Lage) : auswerten v baum = entscheidung v := by
  obtain ⟨a, b, c, d, e, g, h⟩ := v
  cases a <;> try rfl
  all_goals (cases b <;> try rfl)
  all_goals (cases c <;> try rfl)
  all_goals (cases d <;> try rfl)
  all_goals (cases e <;> try rfl)
  all_goals (cases g <;> try rfl)
  all_goals (cases h <;> rfl)

/-- **Satz:** ‚Sie haben einen Anspruch‘ folgt nur, wenn die Voraussetzungen aller Fragen erfüllt sind. -/
theorem eltern_teilzeit_anspruch_antworten (v : Lage) (h : entscheidung v = .anspruch) :
    v.oeffentlich = .nein ∧ v.haushalt = .ja ∧ v.unterAcht = .ja ∧ v.bandbreite = .ja ∧ v.betrieb = .ja ∧
    v.dauer = .ja ∧ v.gemeldet = .ja := by
  unfold entscheidung at h
  split at h <;> try (exact absurd h (by decide))
  rename_i h1 h2 h3 h4 h5 h6 h7
  exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- **Satz:** Ohne Betriebsvereinbarung sagt der Baum nur dann ‚Anspruch‘, wenn auch das Modell zu §§ 15h und 15j einen
    Rechtsanspruch gibt. -/
theorem eltern_teilzeit_baum_wie_modell (f : Fall) (hbv : f.betriebsvereinbarung = false)
    (h : auswerten (lageZu f) baum = .anspruch) : Mutterschutz.teilzeit f.t = .rechtsanspruch := by
  rw [eltern_teilzeit_entscheidung] at h
  obtain ⟨_, hh, hc, hd, he, hg, _⟩ := eltern_teilzeit_anspruch_antworten _ h
  unfold lageZu at hh hc hd he hg
  dsimp only at hh hc hd he hg
  have ofb : ∀ b : Bool, Wertung.ofBool b = .ja → b = true := by intro b; cases b <;> simp [Wertung.ofBool]
  have h1 := ofb _ hh
  have h2 := ofb _ hc
  have h3 := ofb _ hd
  have h4 := ofb _ he
  have h5 := ofb _ hg
  rw [hbv, Bool.or_false] at h4
  simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true, decide_eq_true_eq] at h1 h2 h4 h5
  unfold Mutterschutz.teilzeit Mutterschutz.gemeinsameVoraussetzungen
  have hv : Mutterschutz.echteVerringerung f.t = true := by
    unfold Mutterschutz.bandbreiteEingehalten at h3
    unfold Mutterschutz.echteVerringerung
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h3 ⊢
    omega
  simp [h1.1, h1.2, h2, h3, h4, h5.1, h5.2, hv]

/-- **Satz:** Ohne Betriebsvereinbarung und bei weniger Stunden als bisher sagt der Baum nur dann ‚vereinbaren‘ oder
    ‚Einigung oder Klage‘, wenn das Modell zu §§ 15h und 15j die Vereinbarung offen lässt, aber keinen Rechtsanspruch
    gibt. -/
theorem eltern_teilzeit_vereinbaren_wie_modell (f : Fall) (hbv : f.betriebsvereinbarung = false)
    (hv : Mutterschutz.echteVerringerung f.t = true)
    (h : auswerten (lageZu f) baum = .nurVereinbaren ∨ auswerten (lageZu f) baum = .einigungOderKlage) :
    Mutterschutz.teilzeit f.t = .nurVereinbarung := by
  have ofb : ∀ b : Bool, Wertung.ofBool b = .ja → b = true := by intro b; cases b <;> simp [Wertung.ofBool]
  have ofn : ∀ b : Bool, Wertung.ofBool b = .nein → b = false := by intro b; cases b <;> simp [Wertung.ofBool]
  have kern : (lageZu f).haushalt = .ja ∧ (lageZu f).unterAcht = .ja ∧
      ((lageZu f).bandbreite = .nein ∨ (lageZu f).betrieb = .nein ∨ (lageZu f).dauer = .nein) := by
    rw [eltern_teilzeit_entscheidung] at h
    unfold entscheidung at h
    split at h <;> simp_all
  obtain ⟨hh, hc, hr⟩ := kern
  have h1 := ofb _ hh
  have h2 := ofb _ hc
  have kein : (Mutterschutz.bandbreiteEingehalten f.t && decide (20 < f.t.dienstnehmerImBetrieb) &&
      (decide (36 ≤ f.t.dienstverhaeltnisMonate) && !f.t.lehrling)) = false := by
    rcases hr with r | r | r
    · have r' : Mutterschutz.bandbreiteEingehalten f.t = false := ofn _ r
      simp [r']
    · have r' := ofn _ r
      rw [hbv, Bool.or_false] at r'
      simp [r']
    · have r' : (decide (36 ≤ f.t.dienstverhaeltnisMonate) && !f.t.lehrling) = false := ofn _ r
      simp [r']
  have hg : Mutterschutz.gemeinsameVoraussetzungen f.t = true := by
    unfold Mutterschutz.gemeinsameVoraussetzungen
    simp only [h2, Bool.and_true]
    exact h1
  unfold Mutterschutz.teilzeit
  rw [hg, hv]
  simp only [Bool.not_true, Bool.or_self, Bool.false_eq_true, ite_false]
  split
  · rename_i hw
    simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true, decide_eq_true_eq] at hw
    obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hw
    simp [a, b, c, d] at kein
  · rfl

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem eltern_teilzeit_jedes_blatt :
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .nein, .ja, .ja, .ja, .ja, .ja⟩,
      ⟨.nein, .ja, .nein, .ja, .ja, .ja, .ja⟩, ⟨.nein, .ja, .ja, .nein, .ja, .ja, .ja⟩,
      ⟨.nein, .ja, .ja, .ja, .nein, .ja, .ja⟩, ⟨.nein, .ja, .ja, .ja, .ja, .nein, .ja⟩,
      ⟨.nein, .ja, .ja, .ja, .ja, .ja, .nein⟩, ⟨.nein, .ja, .ja, .ja, .ja, .ja, .ja⟩,
      ⟨.nein, .ja, .ja, .ja, .offen, .ja, .ja⟩].map (auswerten · baum) =
      [.oeffentlicherDienst, .hierNicht, .hierNicht, .nurVereinbaren, .einigungOderKlage, .einigungOderKlage, .erstMelden,
        .anspruch, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .oeffentlicherDienst => "b-staat" | .hierNicht => "b-nicht" | .nurVereinbaren => "b-vereinbaren"
  | .einigungOderKlage => "b-klage" | .erstMelden => "b-melden" | .anspruch => "b-anspruch" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.MSchG.DiagrammElternteilzeit `AustrianLawLean.MSchG.DiagrammElternteilzeit.entscheidung, ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .oeffentlicherDienst => "NOR40274675"
  | .hierNicht => "NOR40178140"
  | .nurVereinbaren => "NOR40178140"
  | .einigungOderKlage => "NOR40255817"
  | .erstMelden => "NOR40178140"
  | .anspruch => "NOR40178141"
  | .nachfragen => "NOR40255815"

/-- Die Ergebnisse im Bild. -/
def blaetter : List Blatt := [.oeffentlicherDienst, .hierNicht, .nurVereinbaren, .einigungOderKlage, .erstMelden, .anspruch,
  .nachfragen]

/-- Bei Betriebsgröße und Dauer führt auch ‚weiß nicht‘ weiter (`auswerten` gibt bei `.offen` `nachfragen`). -/
def weissNicht : List Kante :=
  ["betrieb", "dauer"].map fun v => { von := v, nach := blattId .nachfragen, beschriftung := "weiß nicht" }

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
  titel := "Elternteilzeit: Muss mein Arbeitgeber zustimmen?\nDer Baum gilt für Mütter in der Privatwirtschaft. Er sagt nicht, wie viele Stunden sinnvoll sind.\nUnsicher bei einer Frage? Arbeiterkammer oder Betriebsrat fragen."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "staat" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten ++ weissNicht

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem eltern_teilzeit_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach dem öffentlichen Dienst. -/
theorem eltern_teilzeit_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["staat"] := by decide +kernel

/-- **Satz:** Zu jedem Kasten außer dem ersten führt ein Pfeil. -/
theorem eltern_teilzeit_alle_erreicht :
    (diagramm.knoten.filter (fun k => !diagramm.kanten.any (fun e => e.nach == k.id))).map (·.id) = ["staat"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem eltern_teilzeit_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem eltern_teilzeit_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.MSchG.DiagrammElternteilzeit
