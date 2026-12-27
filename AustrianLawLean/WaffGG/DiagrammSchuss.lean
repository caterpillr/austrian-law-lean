import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.WaffGG.Lebensgefahr

/-!
# Entscheidungsbaum ‚Wann darf die Polizei auf einen Menschen schießen?‘

Der Baum zu §§ 7 und 8 WaffGG (`NOR12059395`, `NOR12059396`), den allgemeinen Regeln (§ 4, `NOR12059392`) und Art 2 EMRK (`NOR12016933`) führt mit höchstens sieben Fragen zum Ergebnis.
Er stimmt mit dem Modell überein (`schuss_baum_wie_modell`). Was unbekannt ist, führt aus dem Baum hinaus zu `none`, im Bild steht dafür der Rat in der Überschrift.

## Befunde

* **Befund:** Jeder Weg zu ‚erlaubt‘ geht durch die Frage, ob der Schuss unbedingt erforderlich ist (`schuss_baum_letzte_frage`).
* **Befund:** Der fliehende Einbrecher ohne Gewalt landet bei ‚verboten‘, auch nach einer Warnung (`schuss_baum_beispiele`).

## Nicht modelliert

* Weisungen in geschlossenen Einheiten (`WaffGG.HundUndEinheit`).
* Strafe für den Polizisten, Schadenersatz und die Beschwerde (`SPG.DiagrammBeschwerde`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7, 8 WaffGG, Art 2 EMRK als Entscheidungsbaum | `schuss_baum_wie_modell`, `schuss_baum_letzte_frage`, `schuss_baum_beispiele`, `schuss_baum_jedes_blatt`, `schuss_baum_antwort_hat_pfeil`, `schuss_baum_fundstellen`

set_option autoImplicit false

namespace AustrianLawLean.WaffGG.DiagrammSchuss

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open SPG.DiagrammFingerabdruecke (Frage Baum auswerten ohneDoppelte knoten antwortenHabenPfeil)
open Lebensgefahr (Schuss Fall)

/-! ## Der Baum -/

/-- Was man über den Schuss weiß. -/
structure Lage where
  /-- Notwehr für einen Menschen, dessen Leben oder Freiheit bedroht ist. -/
  notwehr : Wertung
  /-- Gewaltsamer Aufstand oder Aufruhr gegen eine rechtmäßige Amtshandlung. -/
  aufruhr : Wertung
  /-- Rechtmäßige Festnahme oder Flucht wegen einer schweren Vorsatztat oder eines Geisteskranken. -/
  festnahme : Wertung
  /-- Allgemein gefährlich, und es besteht Gefahr für Leib oder Leben oder der Verdacht einer Gewalttat. -/
  gefaehrlich : Wertung
  gewarnt : Wertung
  unbeteiligte : Wertung
  /-- Alle allgemeinen Regeln sind eingehalten, und der Schuss ist unbedingt erforderlich. -/
  erforderlich : Wertung
  deriving DecidableEq, Repr

inductive Blatt where
  | keinFall
  | nichtGefaehrlich
  | ohneWarnung
  | unbeteiligteGefaehrdet
  | nichtErforderlich
  | erlaubt
  deriving DecidableEq, Repr

def waffgg4 : String := "NOR12059392"
def waffgg7 : String := "NOR12059395"
def waffgg8 : String := "NOR12059396"
def emrk2 : String := "NOR12016933"

def fragNotwehr : Frage Lage := ⟨"notwehr", "Wehrt die Polizei gerade einen Angriff ab,\nder das Leben oder die Freiheit\neines Menschen bedroht?", Lage.notwehr, waffgg7⟩
def fragAufruhr : Frage Lage := ⟨"aufruhr", "Geht sie gegen einen Aufstand\noder Aufruhr mit aktiver Gewalt vor?\n(Nein bei passivem Widerstand,\netwa einer Sitzblockade.)", Lage.aufruhr, waffgg7⟩
def fragFestnahme : Frage Lage := ⟨"festnahme", "Will sie jemanden rechtmäßig festnehmen\noder am Entkommen hindern, der\n• einer Vorsatztat mit mehr als einem Jahr\nHöchststrafe dringend verdächtig ist oder\n• geisteskrank ist (so das Gesetz)?", Lage.festnahme, waffgg7⟩
def fragGefaehrlich : Frage Lage := ⟨"gefaehrlich", "Ist er allgemein gefährlich,\nund trifft eines davon zu?\n• Er bedroht andere an Leib oder Leben.\n• Er ist einer Gewalttat verdächtig.\n(Nein, wenn nur Geld oder\nSachen in Gefahr sind.)", Lage.gefaehrlich, emrk2⟩
def fragGewarnt : Frage Lage := ⟨"gewarnt", "Hat sie unmittelbar vorher ausdrücklich\nund deutlich gewarnt, eine Menge mehrmals?\n(Ein Warnschuss genügt, Zielen nicht.)", Lage.gewarnt, waffgg8⟩
def fragUnbeteiligte : Frage Lage := ⟨"unbeteiligte", "Bleiben Unbeteiligte\nvoraussichtlich außer Gefahr?\n(Eine enge Ausnahme\nsteht unter dem Bild.)", Lage.unbeteiligte, waffgg8⟩
def fragErforderlich : Frage Lage := ⟨"erforderlich", "Ist der Schuss unbedingt erforderlich,\nweil kein milderes Mittel und\nkeine schwächere Waffe reicht?", Lage.erforderlich, emrk2⟩

def baum : Baum Lage Blatt :=
  let letzte : Baum Lage Blatt := .frage fragErforderlich (.blatt .erlaubt) (.blatt .nichtErforderlich)
  let warnen : Baum Lage Blatt := .frage fragGewarnt (.frage fragUnbeteiligte letzte (.blatt .unbeteiligteGefaehrdet)) (.blatt .ohneWarnung)
  .frage fragNotwehr letzte
    (.frage fragAufruhr warnen
      (.frage fragFestnahme (.frage fragGefaehrlich warnen (.blatt .nichtGefaehrlich)) (.blatt .keinFall)))

/-! ## Vergleich mit dem Modell -/

/-- Die allgemeinen Regeln der §§ 4 bis 6 ohne den Grund. -/
def allgemeineRegeln (s : Schuss) : Wertung :=
  und s.vorgehen.mildere.reichenNicht (und s.vorgehen.schwaechsteGeeigneteWaffe (und (und s.vorgehen.nurUnfaehigMachen (nicht s.vorgehen.sachwirkungReicht)) (und s.einsatz.verhaeltnisGewahrt s.vorgehen.schonend)))

/-- Was der Baum zu einem Schuss des Modells fragt. -/
def lageZu (s : Schuss) : Lage :=
  let warnung := s.warnung.genuegt s.mitSchusswaffe s.gegenMenge
  let unbeteiligte := Lebensgefahr.unbeteiligteHindernNicht s.unbeteiligteGefaehrdet s.gegenMengeUnvermeidbar
  let erforderlich := und (allgemeineRegeln s) s.unbedingtErforderlich
  match s.fall with
  | .notwehr gerecht mensch => ⟨und gerecht mensch, nein, nein, nein, warnung, unbeteiligte, erforderlich⟩
  | .aufruhr w aktiv soll recht => ⟨nein, und (und w aktiv) (und soll recht), nein, nein, warnung, unbeteiligte, erforderlich⟩
  | .verdaechtiger r tat gefaehrlich g => ⟨nein, nein, und r tat.schwerGenug, und gefaehrlich g.besteht, warnung, unbeteiligte, erforderlich⟩
  | .geisteskrank r krank gefaehrlich g => ⟨nein, nein, und r krank, und gefaehrlich g.besteht, warnung, unbeteiligte, erforderlich⟩
  | .keiner => ⟨nein, nein, nein, nein, warnung, unbeteiligte, erforderlich⟩

private theorem und_assoc (a b c : Wertung) : und (und a b) c = und a (und b c) := by cases a <;> cases b <;> cases c <;> rfl
private theorem und_comm (a b : Wertung) : und a b = und b a := by cases a <;> cases b <;> rfl
private theorem und_left_comm (a b c : Wertung) : und a (und b c) = und b (und a c) := by cases a <;> cases b <;> cases c <;> rfl
private theorem und_idem_left (a b : Wertung) : und a (und a b) = und a b := by cases a <;> cases b <;> rfl
private theorem ja_und (a : Wertung) : und ja a = a := by cases a <;> rfl
private theorem nein_und (a : Wertung) : und nein a = nein := by cases a <;> rfl
private theorem und_nein (a : Wertung) : und a nein = nein := by cases a <;> rfl

/-- Fasst die Antworten des Baums zum Ergebnis zusammen; in einer Lage trifft höchstens eine der drei Gruppen zu. -/
def ergebnis (l : Lage) : Fall → Wertung
  | .notwehr _ _ => und l.notwehr l.erforderlich
  | .aufruhr _ _ _ _ => und l.aufruhr (und l.gewarnt (und l.unbeteiligte l.erforderlich))
  | .verdaechtiger _ _ _ _ | .geisteskrank _ _ _ _ => und l.festnahme (und l.gefaehrlich (und l.gewarnt (und l.unbeteiligte l.erforderlich)))
  | .keiner => nein

/-- Das Ergebnis des Modells ist aus den sieben Antworten zu berechnen. -/
theorem erlaubt_aus_lage (s : Schuss) : s.erlaubt = ergebnis (lageZu s) s.fall := by
  obtain ⟨fall, v, w, m, g, u, gu, e⟩ := s
  cases fall <;>
    simp [Schuss.erlaubt, Schuss.einsatz, Waffengebrauch.Vorgehen.alsEinsatz, Waffengebrauch.Einsatz.erlaubt, Waffengebrauch.Anlass.traegt, Waffengebrauch.Ziel.zweckErlaubt, Fall.anlass, Fall.liegtVor,
      Fall.lebensschutzGewahrt, Fall.istNotwehr, ergebnis, lageZu, allgemeineRegeln, und_assoc, und_comm, und_left_comm, und_idem_left, ja_und, nein_und, und_nein]

/-- **Satz:** Der Baum endet genau dann bei ‚erlaubt‘, wenn der Schuss im Modell erlaubt ist. Endet er bei einem der fünf anderen Kästen, ist er verboten. -/
theorem schuss_baum_wie_modell (s : Schuss) :
    (auswerten (lageZu s) baum = some .erlaubt ↔ s.erlaubt = ja) ∧ (∀ b, auswerten (lageZu s) baum = some b → b ≠ .erlaubt → s.erlaubt = nein) := by
  rw [erlaubt_aus_lage]
  obtain ⟨fall, v, w, m, g, u, gu, e⟩ := s
  cases fall <;> simp only [lageZu, ergebnis]
  all_goals
    generalize und (allgemeineRegeln _) e = z
    generalize Lebensgefahr.Warnung.genuegt w m g = x
    generalize Lebensgefahr.unbeteiligteHindernNicht u gu = y
  · rename_i a b; generalize und a b = p; cases p <;> cases z <;> cases x <;> cases y <;> decide
  · rename_i a b c d; generalize und (und a b) (und c d) = p; cases p <;> cases z <;> cases x <;> cases y <;> decide
  · rename_i a t c d; generalize und a t.schwerGenug = p; generalize und c d.besteht = q; cases p <;> cases q <;> cases z <;> cases x <;> cases y <;> decide
  · rename_i a b c d; generalize und a b = p; generalize und c d.besteht = q; cases p <;> cases q <;> cases z <;> cases x <;> cases y <;> decide
  · cases z <;> cases x <;> cases y <;> decide

/-- **Befund:** Wer bei ‚erlaubt‘ landet, hat die letzte Frage immer mit ‚ja‘ beantwortet. -/
theorem schuss_baum_letzte_frage (l : Lage) (h : auswerten l baum = some .erlaubt) : l.erforderlich = ja := by
  obtain ⟨a, b, c, d, e, f, g⟩ := l
  cases g
  · rfl
  all_goals (revert h; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide)

/-- **Befund:** Notwehr und Mordverdacht führen zu ‚erlaubt‘, der Einbrecher ohne Gewalt, das bloße Davonlaufen und der Zuruf ohne Drohung nicht. -/
theorem schuss_baum_beispiele :
    let f := Lebensgefahr.beispielFlucht
    [Lebensgefahr.beispielNotwehr, f, { f with fall := Lebensgefahr.einbrecherOhneGewalt }, { f with fall := .keiner }, { f with warnung := ⟨.zuruf nein, ja, ja, false⟩ }, { f with unbeteiligteGefaehrdet := ja },
      { f with unbedingtErforderlich := nein }, { f with vorgehen.mildere := ⟨nein, nein⟩ }, { f with fall := .aufruhr ja nein ja ja }, { f with fall := .aufruhr ja ja ja ja }, { f with fall := .notwehr nein ja }].map (fun s => auswerten (lageZu s) baum) =
      [some .erlaubt, some .erlaubt, some .nichtGefaehrlich, some .keinFall, some .ohneWarnung, some .unbeteiligteGefaehrdet, some .nichtErforderlich, some .nichtErforderlich, some .keinFall, some .erlaubt, some .keinFall] := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. Eine unbekannte Antwort ergibt keines. -/
theorem schuss_baum_jedes_blatt :
    [(⟨nein, nein, nein, ja, ja, ja, ja⟩ : Lage), ⟨nein, nein, ja, nein, ja, ja, ja⟩, ⟨nein, ja, nein, nein, nein, ja, ja⟩, ⟨nein, ja, nein, nein, ja, nein, ja⟩, ⟨ja, nein, nein, nein, nein, nein, nein⟩, ⟨ja, nein, nein, nein, nein, nein, ja⟩,
      ⟨offen, ja, ja, ja, ja, ja, ja⟩].map (auswerten · baum) =
      [some .keinFall, some .nichtGefaehrlich, some .ohneWarnung, some .unbeteiligteGefaehrdet, some .nichtErforderlich, some .erlaubt, none] := by
  decide

/-! ## Die Zeichnung -/

def Blatt.text : Blatt → String
  | .keinFall => "Verboten.\nDavonlaufen allein\ngenügt nie."
  | .nichtGefaehrlich => "Verboten,\nauch wenn er sonst entkommt."
  | .ohneWarnung => "Verboten\nohne richtige Warnung."
  | .unbeteiligteGefaehrdet => "Verboten, weil andere\nin Gefahr kommen."
  | .nichtErforderlich => "Verboten. Der Schuss ist\nimmer das letzte Mittel."
  | .erlaubt => "Nach dem Gesetz erlaubt,\naber nur so schonend wie möglich.\nOb es so war, prüft\nauf Beschwerde ein Gericht."

def Blatt.kennung : Blatt → String
  | .keinFall => "b-keinfall" | .nichtGefaehrlich => "b-nichtgefaehrlich" | .ohneWarnung => "b-ohnewarnung" | .unbeteiligteGefaehrdet => "b-unbeteiligte" | .nichtErforderlich => "b-nichterforderlich" | .erlaubt => "b-erlaubt"

def Blatt.nor : Blatt → String
  | .keinFall | .erlaubt => waffgg7
  | .nichtGefaehrlich => emrk2
  | .ohneWarnung | .unbeteiligteGefaehrdet => waffgg8
  | .nichtErforderlich => waffgg4

def diagramm : Diagramm where
  titel := "Wann darf die Polizei auf einen Menschen schießen?\nDer gesetzliche Rahmen. Jeder Schuss muss außerdem unbedingt erforderlich sein.\nUnsicher bei einer Frage? Dann gibt der Baum keine Antwort."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.WaffGG.Lebensgefahr `AustrianLawLean.WaffGG.Lebensgefahr.Schuss.erlaubt
    (ohneDoppelte Frage.id baum.fragen).map (fun f => knoten f.id f.text (if f.id == "notwehr" then .anfang else .zwischen) link f.nor) ++
    [Blatt.keinFall, .nichtGefaehrlich, .ohneWarnung, .unbeteiligteGefaehrdet, .nichtErforderlich, .erlaubt].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (baum.kanten Blatt.kennung)

/-- **Satz:** Jede Antwort hat ihren Pfeil, und es gibt keine weiteren: Von jeder der sieben Fragen gehen genau zwei aus. -/
theorem schuss_baum_antwort_hat_pfeil : antwortenHabenPfeil Blatt.kennung baum diagramm = true ∧ diagramm.kanten.length = 14 := by decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung: §§ 4, 7 und 8 WaffGG, Art 2 EMRK. -/
theorem schuss_baum_fundstellen :
    diagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("notwehr", "NOR12059395"), ("erforderlich", "NOR12016933"), ("aufruhr", "NOR12059395"), ("gewarnt", "NOR12059396"), ("unbeteiligte", "NOR12059396"), ("festnahme", "NOR12059395"), ("gefaehrlich", "NOR12016933"),
        ("b-keinfall", "NOR12059395"), ("b-nichtgefaehrlich", "NOR12016933"), ("b-ohnewarnung", "NOR12059396"), ("b-unbeteiligte", "NOR12059396"), ("b-nichterforderlich", "NOR12059392"), ("b-erlaubt", "NOR12059395")].map
        (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Das Bild hat genau einen Anfang, und nur die sechs Ergebnisse sind Endkästen. -/
theorem schuss_baum_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["notwehr"] ∧ (diagramm.knoten.filter (fun k => decide (k.art = .ende))).length = 6 := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem schuss_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem schuss_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.WaffGG.DiagrammSchuss
