import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.SPG.Identitaet
import AustrianLawLean.StPO.IdentitaetKoerperlicheUntersuchung

/-!
# Entscheidungsbaum ‚Muss ich mich ausweisen?‘

Der Baum folgt § 35 SPG und stellt die häufigsten anderen Pflichten voran: Papiere beim Lenken eines Kraftfahrzeugs (§ 14 FSG, `NOR40277402`; § 102 Abs 5 KFG, `NOR40279609`) und bei der Kontrolle des Aufenthalts (§ 32 FPG, `NOR40278232`). Diese beiden Blätter sind von Hand gesetzt.
Alle neun Ziffern des § 35 Abs 1 SPG kommen vor, zu vier Fragen zusammengefasst. Die Blätter dazu stimmen mit `SPG.Identitaet` überein (`ausweis_baum_wie_modell`).
Die Frage nach Verdächtigen und Zeugen einer Straftat geht weiter als § 35 Abs 1 Z 1 SPG, der nur gefährliche Angriffe nennt. Sie stützt sich auch auf § 118 StPO (`NOR40050577`, `ausweis_straftat_stpo`). Was unbekannt ist, führt zu `nachfragen`; das steht in der Überschrift des Bildes.

## Befunde

* **Befund:** Eine bloße Bitte verpflichtet zu nichts, was immer sonst gilt (`ausweis_bitte`).
* **Befund:** Ohne Grund sagt der Baum nicht ‚nein‘, sondern ‚offen‘ (`ausweis_ohne_grund`): § 35 erlaubt die Kontrolle dann nicht, regelt aber nicht, ob man trotzdem mitwirken muss.

## Nicht modelliert

* Begünstigte Drittstaatsangehörige, etwa Ehegatten von Unionsbürgern: Für sie gilt § 32 FPG nur so weit wie für Österreicher. Der Baum nimmt sie, wie EWR-Bürger und Schweizer, von der Frage zum Aufenthalt aus.
* Ausweispflichten nach weiteren Gesetzen, etwa beim Kauf von Alkohol, auf Flügen oder beim Führen von Waffen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 35 SPG als Entscheidungsbaum | `ausweis_bitte`, `ausweis_ohne_grund`, `ausweis_baum_wie_modell`, `ausweis_ein_grund_genuegt`, `ausweis_straftat_stpo`, `ausweis_jedes_blatt`, `ausweis_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.SPG.DiagrammAusweis

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | nichts
  | fahrzeugpapiere
  | reisedokument
  | mitwirken
  | keinGrund
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über die Kontrolle weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  bitte : Wertung
  lenkt : Wertung
  aufenthalt : Wertung
  verdachtOderZeuge : Wertung
  ort : Wertung
  grenze : Wertung
  schutz : Wertung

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

def spg35 : String := "NOR40239008"

def fragBitte : Frage := ⟨"bitte", "Ist es nur eine Bitte,\ndie Sie ablehnen dürfen?\n(Fragen Sie nach.)", Lage.bitte, spg35⟩
def fragLenkt : Frage := ⟨"lenkt", "Lenken Sie gerade\nein Kraftfahrzeug?", Lage.lenkt, "NOR40277402"⟩
def fragAufenthalt : Frage := ⟨"aufenthalt", "Prüft die Polizei Ihr Recht auf Aufenthalt?\n(Nein bei Pass aus EU, EWR oder\nSchweiz und bei begünstigten\nAngehörigen dieser Bürger.)", Lage.aufenthalt, "NOR40278232"⟩
def fragVerdacht : Frage := ⟨"verdacht", "Sollen Sie Verdächtiger oder\nZeuge einer Straftat sein?", Lage.verdachtOderZeuge, "NOR40050577"⟩
def fragOrt : Frage := ⟨"ort", "Besteht für diesen Ort dringender Verdacht\nauf Straftaten mit mehr als einem Jahr\nStrafdrohung, versteckte Täter oder\nFremde ohne Aufenthaltsrecht?", Lage.ort, spg35⟩
def fragGrenze : Frage := ⟨"grenze", "Reisen Sie gerade über die Grenze, oder\nsind die Umstände auf einer internationalen\nRoute verdächtig? (Nein, wenn einfach\njeder kontrolliert wird.)", Lage.grenze, spg35⟩
def fragSchutz : Frage := ⟨"schutz", "Brauchen Sie Hilfe, geht es um ein\nBetretungsverbot, oder hält man Sie\nfür eine gesuchte Person?\n(Liste unter dem Bild)", Lage.schutz, spg35⟩

def baum : Baum :=
  .frage fragBitte (.blatt .nichts)
    (.frage fragLenkt (.blatt .fahrzeugpapiere)
      (.frage fragAufenthalt (.blatt .reisedokument)
        (.frage fragVerdacht (.blatt .mitwirken)
          (.frage fragOrt (.blatt .mitwirken)
            (.frage fragGrenze (.blatt .mitwirken)
              (.frage fragSchutz (.blatt .mitwirken) (.blatt .keinGrund)))))))

def Blatt.text : Blatt → String
  | .nichts => "Nein.\nSie müssen nichts sagen."
  | .fahrzeugpapiere => "Ja. Führerschein und\nZulassungsschein zeigen."
  | .reisedokument => "Ja. Reisepass zeigen oder binnen etwa\neiner Stunde holen. Haben Sie den\nAufenthaltstitel dabei, genügt er."
  | .mitwirken => "Ja. Name, Geburtsdatum und Adresse\nnennen. Einen Ausweis schreibt das\nSicherheitspolizeigesetz nicht vor."
  | .keinGrund => "Hier fehlt meist ein Grund.\nOb Sie trotzdem müssen, ist offen.\nBeschwerde: sechs Wochen."
  | .nachfragen => "Fragen Sie: Muss ich?\nAus welchem Grund?"

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten auf die Fragen des Baums, wenn sich die Polizei nur auf diesen Grund des § 35 Abs 1 SPG stützt und kein anderes Gesetz greift. -/
def lageZu (g : Identitaet.Grund) : Lage :=
  let leer : Lage := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩
  match g with
  | .gefaehrlicherAngriff .. => { leer with verdachtOderZeuge := g.traegt }
  | .ortMitStraftaten .. | .ortMitVerdaechtigen _ | .ortMitUnrechtmaessigAufhaeltigen _ => { leer with ort := g.traegt }
  | .grenzreise .. | .durchzugsweg _ => { leer with grenze := g.traegt }
  | .hilflosigkeit .. | .gesucht .. | .betretungsverbot _ | .sportBetretungsverbot _ => { leer with schutz := g.traegt }
  | .keiner => leer

/-- **Satz:** Zu jedem Grund des § 35 Abs 1 SPG gilt: Trägt er, sagt der Baum ‚mitwirken‘, trägt er nicht, ‚kein Grund‘, ist er offen, ‚nachfragen‘. Das Modell sagt dazu `ja`, `offen` und `offen`. -/
theorem ausweis_baum_wie_modell (g : Identitaet.Grund) :
    auswerten (lageZu g) baum = (match g.traegt with | .ja => .mitwirken | .nein => .keinGrund | .offen => .nachfragen) ∧
    (auswerten (lageZu g) baum = .mitwirken ↔ Identitaet.mussMitwirken .verlangen (Identitaet.darfFeststellen g .ja) = .ja) := by
  have hd : ∀ w : Wertung, Identitaet.mussMitwirken .verlangen (Wertung.und w .ja) = .ja ↔ w = .ja := by intro w; cases w <;> decide
  have hf : ∀ (w : Wertung) (v : Lage), v ∈ [(⟨.nein, .nein, .nein, w, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .nein, .nein, .nein, w, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, w, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, w⟩] →
      auswerten v baum = (match w with | .ja => .mitwirken | .nein => .keinGrund | .offen => .nachfragen) := by
    intro w v h
    simp only [List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with h | h | h | h <;> subst h <;> cases w <;> rfl
  have h1 : auswerten (lageZu g) baum = (match g.traegt with | .ja => .mitwirken | .nein => .keinGrund | .offen => .nachfragen) := by
    cases g <;> first | rfl | exact hf _ _ (by simp [lageZu])
  refine ⟨h1, ?_⟩
  rw [h1, Identitaet.darfFeststellen, hd]
  cases g.traegt <;> decide

def antworten : List Wertung := [.ja, .nein]

/-- **Satz:** Treffen mehrere Gründe zusammen, genügt einer. Ohne jeden Grund endet der Baum bei ‚kein Grund‘. -/
theorem ausweis_ein_grund_genuegt :
    (antworten.all fun a => antworten.all fun b => antworten.all fun c => antworten.all fun d =>
      auswerten ⟨.nein, .nein, .nein, a, b, c, d⟩ baum == if [a, b, c, d].contains .ja then .mitwirken else .keinGrund) = true := by
  decide +kernel

/-- **Satz:** Bei Verdächtigen und Zeugen einer Straftat, die kein gefährlicher Angriff ist, erlaubt § 118 StPO die Feststellung und verpflichtet zur Mitwirkung. -/
theorem ausweis_straftat_stpo :
    StPO.IdentitaetKoerperlicheUntersuchung.identitaetsfeststellungZulaessig .ja .nein .nein = .besteht ∧
    StPO.IdentitaetKoerperlicheUntersuchung.identitaetsfeststellungZulaessig .nein .ja .nein = .besteht ∧
    StPO.IdentitaetKoerperlicheUntersuchung.mitwirkungspflichtIdentitaet = .besteht := by
  decide

/-- **Befund:** Bei einer bloßen Bitte muss man nichts sagen. -/
theorem ausweis_bitte (v : Lage) (h : v.bitte = .ja) : auswerten v baum = .nichts := by
  simp [baum, auswerten, fragBitte, h]

/-- **Befund:** Fehlt jeder Grund, ist die Pflicht offen, die Befugnis aber nicht gegeben. -/
theorem ausweis_ohne_grund :
    auswerten ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ baum = .keinGrund ∧ Identitaet.darfFeststellen .keiner .ja = .nein ∧
    Identitaet.mussMitwirken .verlangen .nein = .offen := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem ausweis_jedes_blatt :
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.nichts, .fahrzeugpapiere, .reisedokument, .mitwirken, .keinGrund, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .nichts => "b-nichts" | .fahrzeugpapiere => "b-fahrzeugpapiere" | .reisedokument => "b-reisedokument"
  | .mitwirken => "b-mitwirken" | .keinGrund => "b-keingrund" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.SPG.Identitaet `AustrianLawLean.SPG.Identitaet.Grund.traegt, ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .fahrzeugpapiere => "NOR40277402"
  | .reisedokument => "NOR40278232"
  | _ => spg35

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.nichts, .fahrzeugpapiere, .reisedokument, .mitwirken, .keinGrund]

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
  titel := "Muss ich mich ausweisen?\nUnsicher bei einer Frage? Fragen Sie: Muss ich? Aus welchem Grund?"
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "bitte" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem ausweis_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage, ob es nur eine Bitte ist. -/
theorem ausweis_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bitte"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem ausweis_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem ausweis_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.SPG.DiagrammAusweis
