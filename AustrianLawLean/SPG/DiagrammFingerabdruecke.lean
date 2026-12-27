import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.SPG.DnaUntersuchung
import AustrianLawLean.SPG.ErkennungsdienstLoeschung

/-!
# Entscheidungsbäume ‚Fingerabdrücke und DNA: Muss ich, und wann werden sie gelöscht?‘

Zwei kleine Bäume zu §§ 65, 67, 77 (`NOR40239009`, `NOR40202139`, `NOR40185367`) und § 73 SPG (`NOR40202144`): Der erste sagt, ob man Fingerabdrücke, Fotos oder DNA zur Vorbeugung abgeben muss. Der zweite sagt, wann die Polizei sie von sich aus löschen muss.
Beide stimmen mit den Modellen überein (`ed_baum_pflicht_wie_modell`, `ed_baum_ablauf_wie_modell`, `ed_baum_loeschung_wie_modell`). Was unbekannt ist, führt aus dem Baum hinaus zu `none`, im Bild steht dafür der Rat in der Überschrift.

## Befunde

* **Befund:** Ohne Verdacht sagt der erste Baum ‚meist nein‘ (`ed_baum_ohne_verdacht`): Unverdächtige trifft es, wenn man Spuren aussortieren muss oder die Identität anders nicht klären kann.
* **Befund:** Besteht der Verdacht weiter, löscht die Polizei nicht von selbst. Man kann die Löschung aber verlangen, und sie steht zu, wenn das Speichern nicht mehr verhältnismäßig ist (`ed_baum_selbst_verlangen`).

## Nicht modelliert

* Abnahme zur Aufklärung einer Tat nach der Strafprozessordnung.
* Daten von Vermissten und Leichen.
* Löschung fünf Jahre nach dem Tod.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65, 67, 73, 77 SPG als zwei Entscheidungsbäume | `ed_baum_pflicht_wie_modell`, `ed_baum_ablauf_wie_modell`, `ed_baum_ohne_verdacht`, `ed_baum_loeschung_wie_modell`, `ed_baum_selbst_verlangen`, `ed_baum_jedes_blatt`, `ed_baum_antwort_hat_pfeil`, `ed_baum_fundstellen`

set_option autoImplicit false

namespace AustrianLawLean.SPG.DiagrammFingerabdruecke

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Bäume -/

/-- Eine Frage; `L` ist das, was man über den Fall weiß. -/
structure Frage (L : Type) where
  id : String
  text : String
  wert : L → Wertung
  /-- Bestimmung im RIS. -/
  nor : String

inductive Baum (L B : Type) where
  | blatt (b : B)
  | frage (f : Frage L) (ja nein : Baum L B)

/-- Der Teilbaum zu einer Antwort. -/
def Baum.kind {L B : Type} (ja : Bool) : Baum L B → Baum L B
  | .blatt b => .blatt b
  | .frage _ j n => if ja then j else n

/-- Den Fragen folgen bis zum Ergebnis; `none`, wenn eine Antwort unbekannt ist. -/
def auswerten {L B : Type} (v : L) : Baum L B → Option B
  | .blatt b => some b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => none

/-! ## Muss ich? -/

inductive Pflichtblatt where
  | ohneVerdacht
  | keineDna
  | keinePflicht
  | aufforderung
  | pflicht
  deriving DecidableEq, Repr

/-- Was man über die Abnahme weiß. -/
structure Pflichtlage where
  verdacht : Wertung
  dna : Wertung
  schwer : Wertung
  begruendet : Wertung
  /-- Bescheid zugestellt oder keiner nötig. -/
  bescheid : Wertung

def spg65 : String := "NOR40239009"
def spg67 : String := "NOR40202139"
def spg73 : String := "NOR40202144"
def spg77 : String := "NOR40185367"

def fragVerdacht : Frage Pflichtlage := ⟨"verdacht", "Werden Sie einer vorsätzlichen Straftat\nverdächtigt? (Nein bei Unachtsamkeit\noder bei einem bloßen Strafzettel.)", Pflichtlage.verdacht, spg65⟩
def fragDna : Frage Pflichtlage := ⟨"dna", "Geht es um DNA,\netwa einen Abstrich im Mund?", Pflichtlage.dna, spg67⟩
def fragSchwer : Frage Pflichtlage := ⟨"schwer", "Beträgt die Höchststrafe für diese Tat\nmindestens ein Jahr Haft, oder geht\nes um ein Sexualdelikt?", Pflichtlage.schwer, spg67⟩
def fragBegruendet : Frage Pflichtlage := ⟨"begruendet", "Begründet die Behörde für Ihren Fall,\nwarum die Abnahme unbedingt nötig ist?\n(Was sie zeigen muss,\nsteht unter dem Bild.)", Pflichtlage.begruendet, spg65⟩
def fragBescheid : Frage Pflichtlage := ⟨"bescheid", "Haben Sie einen Bescheid bekommen? Oder\nhält man Sie deswegen fest, oder sind Sie zur\nVernehmung schon in der Dienststelle?", Pflichtlage.bescheid, spg77⟩

def pflichtBaum : Baum Pflichtlage Pflichtblatt :=
  let rest : Baum Pflichtlage Pflichtblatt := .frage fragBegruendet (.frage fragBescheid (.blatt .pflicht) (.blatt .aufforderung)) (.blatt .keinePflicht)
  .frage fragVerdacht (.frage fragDna (.frage fragSchwer rest (.blatt .keineDna)) rest) (.blatt .ohneVerdacht)

/-! ## Wann wird gelöscht? -/

inductive Loeschblatt where
  | nachGebrauch
  | loeschen
  | selbstVerlangen
  deriving DecidableEq, Repr

/-- Was man über die gespeicherten Daten weiß. -/
structure Loeschlage where
  alsVerdaechtiger : Wertung
  frist : Wertung
  verdachtBesteht : Wertung
  gefahr : Wertung

def fragVerdaechtiger : Frage Loeschlage := ⟨"verdaechtiger", "Hat die Polizei die Daten genommen,\nweil Sie verdächtigt wurden?", Loeschlage.alsVerdaechtiger, spg73⟩
def fragFrist : Frage Loeschlage := ⟨"frist", "Trifft eines davon zu?\n• Abnahme spätestens am 14. Geburtstag,\nseither drei Jahre lang keine weitere\n(ob das auch für DNA gilt, ist offen)\n• Sie sind 80, letzte Abnahme vor fünf Jahren", Loeschlage.frist, spg73⟩
def fragBesteht : Frage Loeschlage := ⟨"besteht", "Besteht der Verdacht noch? (Ja auch\nnach einer Verurteilung. Er kann auch\nnach einer Einstellung bleiben.)", Loeschlage.verdachtBesteht, spg73⟩
def fragGefahr : Frage Loeschlage := ⟨"gefahr", "Ist wegen konkreter Umstände\nzu befürchten, dass Sie gefährliche\nAngriffe begehen?", Loeschlage.gefahr, spg73⟩

def loeschBaum : Baum Loeschlage Loeschblatt :=
  .frage fragVerdaechtiger
    (.frage fragFrist (.blatt .loeschen)
      (.frage fragBesteht (.blatt .selbstVerlangen)
        (.frage fragGefahr (.blatt .selbstVerlangen) (.blatt .loeschen))))
    (.blatt .nachGebrauch)

/-! ## Vergleich mit dem Modell -/

/-- Was der erste Baum zu einem Verdächtigen fragt: für Fingerabdrücke und Fotos (`d = none`) oder für DNA. -/
def lageZu (lage : Erkennungsdienst.Verdachtslage) (verbindung wegenTat wegenPersoenlichkeit : Wertung) (d : Option DnaUntersuchung.Dnaverdacht) (unbedingtErforderlich bescheid : Wertung) : Pflichtlage :=
  match d with
  | none => ⟨lage.besteht, nein, nein, und (oder verbindung (oder wegenTat wegenPersoenlichkeit)) unbedingtErforderlich, bescheid⟩
  | some d => ⟨d.lage.besteht, ja, d.schwerGenug, und (und d.weitereAngriffe d.dabeiSpuren) unbedingtErforderlich, bescheid⟩

/-- **Satz:** Der erste Baum endet genau dann bei ‚Pflicht‘ oder ‚Aufforderung‘, wenn die Polizei Fingerabdrücke und Fotos nehmen darf; dasselbe gilt für DNA. Bei einem ‚Nein‘ des Baums darf sie es nicht. -/
theorem ed_baum_pflicht_wie_modell (lage : Erkennungsdienst.Verdachtslage) (v t p e : Wertung) (d : DnaUntersuchung.Dnaverdacht) (b : Bool) :
    let finger := auswerten (lageZu lage v t p none e (ofBool b)) pflichtBaum
    let dna := auswerten (lageZu lage v t p (some d) e (ofBool b)) pflichtBaum
    let erlaubt := some (if b then Pflichtblatt.pflicht else .aufforderung)
    (finger = erlaubt ↔ Erkennungsdienst.darfBehandeln (.verdacht lage v t p) e = ja) ∧
    (dna = erlaubt ↔ DnaUntersuchung.darfErmitteln (.verdacht d) e = ja) ∧
    (finger = some .keinePflicht ∨ finger = some .ohneVerdacht → Erkennungsdienst.darfBehandeln (.verdacht lage v t p) e = nein) ∧
    (dna = some .keinePflicht ∨ dna = some .keineDna ∨ dna = some .ohneVerdacht → DnaUntersuchung.darfErmitteln (.verdacht d) e = nein) := by
  simp only [lageZu, Erkennungsdienst.darfBehandeln, Erkennungsdienst.Anlass.traegt, DnaUntersuchung.darfErmitteln, DnaUntersuchung.Dnaanlass.traegt]
  generalize lage.besteht = a
  generalize oder v (oder t p) = q
  generalize d.lage.besteht = a'
  generalize d.schwerGenug = s
  generalize d.weitereAngriffe = w
  generalize d.dabeiSpuren = x
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases a <;> cases q <;> cases e <;> cases b <;> decide
  · cases a' <;> cases s <;> cases w <;> cases x <;> cases e <;> cases b <;> decide
  · cases a <;> cases q <;> cases e <;> cases b <;> decide
  · cases a' <;> cases s <;> cases w <;> cases x <;> cases e <;> cases b <;> decide

/-- **Satz:** Wer aufgefordert wurde, nicht mitmacht und keinen Bescheid hat, ist nur dann schon verpflichtet, wenn man ihn deswegen festhält oder er zur Vernehmung da ist. Sonst kommt als Nächstes der Bescheid. -/
theorem ed_baum_ablauf_wie_modell (wo : Erkennungsdienst.Aufenthalt) :
    auswerten ⟨ja, nein, nein, ja, ofBool (wo == .angehaltenDeswegen || wo == .zurVernehmungDa)⟩ pflichtBaum =
      (match Erkennungsdienst.naechsterSchritt ja true false wo with | .pflichtOhneBescheid => some .pflicht | .bescheid => some .aufforderung | _ => none) := by
  cases wo <;> decide

/-- **Befund:** Ohne Verdacht endet der Baum bei ‚meist nein‘. Zum Aussortieren von Spuren darf die Polizei aber auch Unverdächtigen Fingerabdrücke und DNA abnehmen. -/
theorem ed_baum_ohne_verdacht :
    auswerten ⟨nein, nein, nein, ja, nein⟩ pflichtBaum = some .ohneVerdacht ∧ Erkennungsdienst.darfBehandeln (.spurenAussortieren ja ja ja) ja = ja ∧
    DnaUntersuchung.darfErmitteln (.spurenAussortieren ja ja ja) ja = ja ∧ Erkennungsdienst.darfBehandeln (.identitaet (.hilflosigkeit ja ja) nein) ja = ja := by
  decide

open ErkennungsdienstLoeschung (Daten beispielDaten)

/-- Was der zweite Baum zu den Daten eines Verdächtigen fragt. -/
def loeschlageZu (d : Daten) (tag : Datum) : Loeschlage := ⟨ja, oder (ofBool (d.alterOderTod tag)) (d.vomKind tag), d.verdachtslage.besteht, d.konkreteGefahr⟩

/-- **Satz:** Ist das Speichern an sich noch verhältnismäßig, stimmt der zweite Baum mit dem Modell überein: ‚löschen‘ heißt Pflicht zur Löschung, ‚selbst verlangen‘ keine Pflicht von Amts wegen. -/
theorem ed_baum_loeschung_wie_modell (d : Daten) (tag : Datum) (hh : d.herkunft = .verdacht) (hv : d.speichernVerhaeltnismaessig = ja) :
    (auswerten (loeschlageZu d tag) loeschBaum = some .loeschen → d.vonAmtsWegenLoeschen tag = ja) ∧
    (auswerten (loeschlageZu d tag) loeschBaum = some .selbstVerlangen → d.vonAmtsWegenLoeschen tag = nein) := by
  simp only [loeschlageZu, Daten.vonAmtsWegenLoeschen, Daten.allgemeinerGrund, hh, hv]
  generalize ofBool (d.alterOderTod tag) = a
  generalize d.vomKind tag = k
  generalize d.verdachtslage.besteht = b
  generalize d.konkreteGefahr = g
  cases a <;> cases k <;> cases b <;> cases g <;> decide

/-- **Befund:** ‚Selbst verlangen‘ ist nicht aussichtslos: Ist das Speichern in diesem Fall nicht mehr verhältnismäßig, muss die Polizei löschen, auch wenn der Verdacht besteht. -/
theorem ed_baum_selbst_verlangen :
    auswerten (loeschlageZu beispielDaten ⟨2030, 1, 1⟩) loeschBaum = some .selbstVerlangen ∧ { beispielDaten with speichernVerhaeltnismaessig := nein }.vonAmtsWegenLoeschen ⟨2030, 1, 1⟩ = ja ∧
    ErkennungsdienstLoeschung.loeschweg .verdacht = .datenschutzgesetz := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. Eine unbekannte Antwort ergibt keines. -/
theorem ed_baum_jedes_blatt :
    [(⟨nein, nein, nein, nein, nein⟩ : Pflichtlage), ⟨ja, ja, nein, ja, nein⟩, ⟨ja, nein, nein, nein, nein⟩, ⟨ja, ja, ja, ja, nein⟩, ⟨ja, nein, nein, ja, ja⟩, ⟨offen, nein, nein, ja, ja⟩].map (auswerten · pflichtBaum) =
      [some .ohneVerdacht, some .keineDna, some .keinePflicht, some .aufforderung, some .pflicht, none] ∧
    [(⟨nein, nein, nein, nein⟩ : Loeschlage), ⟨ja, ja, ja, ja⟩, ⟨ja, nein, ja, nein⟩, ⟨ja, nein, nein, ja⟩, ⟨ja, nein, nein, nein⟩, ⟨ja, nein, offen, nein⟩].map (auswerten · loeschBaum) =
      [some .nachGebrauch, some .loeschen, some .selbstVerlangen, some .selbstVerlangen, some .loeschen, none] := by
  decide

/-! ## Die Zeichnungen -/

def Pflichtblatt.text : Pflichtblatt → String
  | .ohneVerdacht => "Meist nein.\nAusnahmen stehen\nunter dem Bild."
  | .keineDna => "Nein, keine DNA zur Vorbeugung.\nFingerabdrücke und Fotos\nsind extra zu prüfen."
  | .keinePflicht => "Nein, zur Vorbeugung\nnicht."
  | .aufforderung => "Noch nicht. Folgen Sie der\nAufforderung nicht, kommt meist\nein Bescheid. Die Polizei muss\nIhnen den Grund nennen."
  | .pflicht => "Ja, Sie müssen mitmachen.\nGegen einen Bescheid: Beschwerde\nbinnen vier Wochen."

def Loeschblatt.text : Loeschblatt → String
  | .nachGebrauch => "Zu löschen, sobald die Polizei sie\nnicht mehr braucht. Haben Sie die Daten\nfreiwillig abgegeben: auf Ihren Antrag."
  | .loeschen => "Die Polizei muss\nvon sich aus löschen."
  | .selbstVerlangen => "Nicht von selbst. Sie können die\nLöschung verlangen, wenn das Speichern\nnicht mehr verhältnismäßig ist."

def Pflichtblatt.kennung : Pflichtblatt → String
  | .ohneVerdacht => "b-ohneverdacht" | .keineDna => "b-keinedna" | .keinePflicht => "b-keinepflicht" | .aufforderung => "b-aufforderung" | .pflicht => "b-pflicht"

def Loeschblatt.kennung : Loeschblatt → String
  | .nachGebrauch => "b-nachgebrauch" | .loeschen => "b-loeschen" | .selbstVerlangen => "b-selbst"

def Pflichtblatt.nor : Pflichtblatt → String
  | .keineDna => spg67
  | .aufforderung | .pflicht => spg77
  | _ => spg65

/-- Für ‚selbst verlangen‘ § 45 DSG, sonst § 73 SPG. -/
def Loeschblatt.nor : Loeschblatt → String
  | .selbstVerlangen => "NOR40201411"
  | _ => spg73

def Baum.kennung {L B : Type} (name : B → String) : Baum L B → String
  | .blatt b => name b
  | .frage f _ _ => f.id

/-- Alle Teilbäume; gemeinsame kommen mehrfach vor. -/
def Baum.teilbaeume {L B : Type} : Baum L B → List (Baum L B)
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Nur das erste Vorkommen je Kennung behalten. -/
def ohneDoppelte {α : Type} (name : α → String) (l : List α) : List α :=
  l.foldl (fun bisher x => if bisher.any (name · == name x) then bisher else bisher ++ [x]) []

def Baum.kanten {L B : Type} (name : B → String) : Baum L B → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung name, beschriftung := "ja" }, { von := f.id, nach := n.kennung name, beschriftung := "nein" }] ++ j.kanten name ++ n.kanten name

def Baum.fragen {L B : Type} (b : Baum L B) : List (Frage L) := b.teilbaeume.filterMap fun | .frage f _ _ => some f | .blatt _ => none

def knoten (id beschriftung : String) (art : Knotenart) (url nor : String) : Knoten := { id, beschriftung, art, url, ris := risOderLeer nor }

def pflichtDiagramm : Diagramm where
  titel := "Fingerabdrücke, Fotos, DNA: Muss ich?\nUnsicher bei einer Frage? Fragen Sie die Polizei nach dem Grund."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.SPG.Erkennungsdienst `AustrianLawLean.SPG.Erkennungsdienst.darfBehandeln
    (ohneDoppelte Frage.id pflichtBaum.fragen).map (fun f => knoten f.id f.text (if f.id == "verdacht" then .anfang else .zwischen) link f.nor) ++
    [Pflichtblatt.ohneVerdacht, .keineDna, .keinePflicht, .aufforderung, .pflicht].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (pflichtBaum.kanten Pflichtblatt.kennung)

def loeschDiagramm : Diagramm where
  titel := "Fingerabdrücke, Fotos, DNA: Wann wird gelöscht?\nUnsicher bei einer Frage? Verlangen Sie Auskunft bei der Landespolizeidirektion."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.SPG.ErkennungsdienstLoeschung `AustrianLawLean.SPG.ErkennungsdienstLoeschung.Daten.vonAmtsWegenLoeschen
    (ohneDoppelte Frage.id loeschBaum.fragen).map (fun f => knoten f.id f.text (if f.id == "verdaechtiger" then .anfang else .zwischen) link f.nor) ++
    [Loeschblatt.nachGebrauch, .loeschen, .selbstVerlangen].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (loeschBaum.kanten Loeschblatt.kennung)

/-- Hat jede Antwort im Bild ihren Pfeil mit der richtigen Beschriftung? -/
def antwortenHabenPfeil {L B : Type} (name : B → String) (b : Baum L B) (d : Diagramm) : Bool :=
  b.teilbaeume.all fun t => match t with
    | .blatt _ => true
    | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => d.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung name && k.beschriftung == text

/-- **Satz:** Jede Antwort hat ihren Pfeil, und es gibt keine weiteren: Von jeder Frage gehen genau zwei aus. -/
theorem ed_baum_antwort_hat_pfeil :
    antwortenHabenPfeil Pflichtblatt.kennung pflichtBaum pflichtDiagramm = true ∧ antwortenHabenPfeil Loeschblatt.kennung loeschBaum loeschDiagramm = true ∧
    pflichtDiagramm.kanten.length = 10 ∧ loeschDiagramm.kanten.length = 8 := by
  decide +kernel

/-- **Satz:** Die Prüfung schlägt an, wenn ein Pfeil fehlt oder falsch beschriftet ist oder zum falschen Kasten führt. -/
theorem ed_baum_pfeilpruefung_streng :
    (loeschDiagramm.kanten.all fun k =>
      !antwortenHabenPfeil Loeschblatt.kennung loeschBaum { loeschDiagramm with kanten := loeschDiagramm.kanten.filter fun l => !(l.von == k.von && l.beschriftung == k.beschriftung) } &&
      !antwortenHabenPfeil Loeschblatt.kennung loeschBaum { loeschDiagramm with kanten := loeschDiagramm.kanten.map fun l => if l.von == k.von && l.beschriftung == k.beschriftung then { l with beschriftung := "vielleicht" } else l } &&
      !antwortenHabenPfeil Loeschblatt.kennung loeschBaum { loeschDiagramm with kanten := loeschDiagramm.kanten.map fun l => if l.von == k.von && l.beschriftung == k.beschriftung then { l with nach := "falsch" } else l } &&
      !antwortenHabenPfeil Loeschblatt.kennung loeschBaum { loeschDiagramm with kanten := loeschDiagramm.kanten.map fun l => if l.von == k.von && l.beschriftung == k.beschriftung then { l with von := "falsch" } else l }) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung: §§ 65, 67, 73 und 77 SPG, § 45 DSG. -/
theorem ed_baum_fundstellen :
    pflichtDiagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("verdacht", "NOR40239009"), ("dna", "NOR40202139"), ("schwer", "NOR40202139"), ("begruendet", "NOR40239009"), ("bescheid", "NOR40185367"), ("b-ohneverdacht", "NOR40239009"), ("b-keinedna", "NOR40202139"),
        ("b-keinepflicht", "NOR40239009"), ("b-aufforderung", "NOR40185367"), ("b-pflicht", "NOR40185367")].map (fun p => (p.1, risOderLeer p.2)) ∧
    loeschDiagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("verdaechtiger", "NOR40202144"), ("frist", "NOR40202144"), ("besteht", "NOR40202144"), ("gefahr", "NOR40202144"), ("b-nachgebrauch", "NOR40202144"), ("b-loeschen", "NOR40202144"), ("b-selbst", "NOR40201411")].map (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Beide Bilder haben genau einen Anfang. -/
theorem ed_baum_anfang :
    (pflichtDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verdacht"] ∧ (loeschDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verdaechtiger"] := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem ed_baum_verlinkt : alleKnotenVerlinkt pflichtDiagramm = true ∧ alleKnotenVerlinkt loeschDiagramm = true := by decide +kernel

/-- **Satz:** Beide Bilder sind wohlgeformt. -/
theorem ed_baum_wohlgeformt : pflichtDiagramm.Wohlgeformt ∧ loeschDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.SPG.DiagrammFingerabdruecke
