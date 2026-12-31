import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.BgldJagdG.Wildschaden
import AustrianLawLean.KtnJG.Wildschaden
import AustrianLawLean.NOeJagdG.Grund
import AustrianLawLean.OoeJagdG.Grund
import AustrianLawLean.SbgJagdG.Wildschaden
import AustrianLawLean.StmkJagdG.Wildschaden
import AustrianLawLean.VbgJagdG.Wildschaden

/-!
# Entscheidungsbaum ‚Wildschaden auf meinem Grund: Wer zahlt, bis wann melden?‘

Fassung: RIS, Stand 30. Dezember 2026 (CC BY 4.0), für alle neun Länder: Burgenland § 105 (`LBG40018993`), § 112 (`LBG40019000`);
Salzburg § 91 (`LSB40030156`), § 94 (`LSB12008419`); Tirol § 54 (`LTI40047319`), § 55 (`LTI40037589`); dazu § 1320 ABGB
(`NOR40216683`). Die übrigen Länder über die Module `…JagdG.Wildschaden` und die Seite ‚Jagen‘. Am 1. Jänner 2027 ändert sich
an den Paragraphen zum Wildschaden nichts.

Ein gemeinsames Bild: Die Fragen sind in allen Ländern dieselben. Wo die Länder sich unterscheiden (Fristen, ausgenommene
Tiere), sagt der Kasten nie ‚kein Ersatz‘, sondern verweist auf die Tabellen der Seite.

## Befunde

* **Befund:** Die Frist zum Melden reicht von einer Woche (Salzburg, Feld) bis drei Monate (Vorarlberg). Tirol und Wien nennen
  keine Frist in Tagen.
* **Befund:** Niederösterreich nimmt geschützte Tiere nicht vom Ersatz aus (§ 101 NÖ JagdG), die meisten anderen Länder schon.

## Nicht modelliert

* Die Höhe des Schadens, der Anteil im Burgenland, das Verfahren im Einzelnen, Schäden an Haus- und Nutztieren.
* Die Ausnahmen je Land im Einzelnen (hier: Fragen nach der Tierart, ruhender Jagd und Schutz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wildschaden als Entscheidungsbaum | `wild_fristen`, `wild_nie_verneint`

set_option autoImplicit false

namespace AustrianLawLean.Fragen.DiagrammWildschaden

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Wer den Schaden angerichtet hat. -/
inductive Ursache where
  /-- Wild (jagdbare Tiere). -/
  | wild
  /-- Jäger, Treiber, Jagdgäste oder Jagdhunde bei der Jagd. -/
  | jagd
  /-- Vieh oder Haustier eines anderen. -/
  | tier
  | unklar
  deriving DecidableEq, Repr

structure Lage where
  ursache : Ursache := .wild
  /-- Eigene Vereinbarung mit der Jagd über Schäden. -/
  vertrag : Wertung := .offen
  /-- Das Tier steht laut Tabelle der Seite in diesem Land als ausgenommen oder ist dort kein Wild. -/
  artAus : Wertung := .offen
  /-- Grund, auf dem die Jagd ruht, in einem Land, das dort den Ersatz ausschließt oder auf das ABGB verweist. -/
  ruht : Wertung := .offen
  /-- Besonders geschützte Kultur ohne übliche Schutzvorkehrung. -/
  ohneSchutz : Wertung := .offen

/-- Jede Frage mit ‚nein‘ beantwortet. -/
def leer : Lage := { vertrag := .nein, artAus := .nein, ruht := .nein, ohneSchutz := .nein }

inductive Blatt where
  | weiter
  | vertrag
  | tier
  | meistNicht
  | zahlt
  | jagdschaden
  | melden
  deriving DecidableEq, Repr

def m (n : Lean.Name) : String := docs `AustrianLawLean.Fragen.DiagrammWildschaden (`AustrianLawLean.Fragen.DiagrammWildschaden ++ n)

/-- Bild 1: Wer war es? ‚Weiß nicht‘ geht den Weg des Wildschadens: Dort wird nichts verneint. -/
def werBaum : Baum Lage Blatt :=
  .frage { id := "ursache", text := "Was hat den Schaden angerichtet?", zahl := 4
           antwort := fun i => if i = 0 then "Wild\n(Reh, Hirsch,\nWildschwein, Hase …)" else if i = 1 then "Jäger oder\nJagdhunde bei\nder Jagd" else if i = 2 then "Vieh oder\nHaustier" else "weiß nicht"
           wert := fun l => match l.ursache with | .wild => 0 | .jagd => 1 | .tier => 2 | .unklar => 3
           nor := "LSB40030156", url := m `Ursache } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .weiter
    | ⟨1, _⟩ => .blatt .jagdschaden
    | ⟨2, _⟩ => .blatt .tier
    | ⟨_, _⟩ => .blatt .weiter

/-- Eine Frage mit drei Antworten; ‚weiß nicht‘ wird gezeichnet. -/
def frage3 (id text : String) (wert : Lage → Wertung) (nor url : String) (weissNicht ja nein : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 3
           antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "weiß nicht"
           wert := fun l => match wert l with | .ja => 0 | .nein => 1 | .offen => 2 } fun i =>
    match i with
    | ⟨0, _⟩ => ja
    | ⟨1, _⟩ => nein
    | ⟨_, _⟩ => weissNicht

/-- Bild 2: Gilt eine Ausnahme? -/
def wildBaum : Baum Lage Blatt :=
  frage3 "q-vertrag" "Haben Sie mit der Jagd eine eigene\nVereinbarung über Wildschäden?" Lage.vertrag "LBG40018993" (m `Lage.vertrag) (.blatt .melden)
    (.blatt .vertrag)
    (frage3 "q-art" "Steht das Tier für Ihr Land in der Tabelle\nals ausgenommen, oder ist es dort kein Wild?" Lage.artAus "LSB40030156" (m `Lage.artAus) (.blatt .melden)
      (.blatt .meistNicht)
      (frage3 "q-ruht" "Ruht dort die Jagd (Hausgarten, Friedhof,\ndicht eingezäunt), in Burgenland, Kärnten,\nNÖ, Salzburg, Steiermark oder Wien?" Lage.ruht "LBG40018993" (m `Lage.ruht) (.blatt .melden)
        (.blatt .meistNicht)
        (frage3 "schutz" "Garten, Baumschule, Weingarten, Allee,\njunger Einzelbaum oder Sonderkultur, und\nohne die übliche Schutzvorkehrung?" Lage.ohneSchutz "LTI40037589" (m `Lage.ohneSchutz) (.blatt .melden)
          (.blatt .meistNicht)
          (.blatt .zahlt))))

/-- Beide Bilder hintereinander. -/
def gesamt (l : Lage) : Blatt :=
  match auswerten l werBaum with
  | .weiter => auswerten l wildBaum
  | b => b

def Blatt.kasten : Blatt → Kasten
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Ausnahmen‘", .ende, "LSB40030156", m `Blatt⟩
  | .vertrag => ⟨"vertrag", "Dann gilt Ihre Vereinbarung, meist\nentscheidet das Gericht. Trotzdem sofort\nmelden.", .ende, "LBG40018993", m `Blatt⟩
  | .tier => ⟨"tier", "Nicht nach dem Jagdgesetz. Meist haftet,\nwer das Tier hält (§ 1320 ABGB).", .ende, "NOR40216683", m `Blatt⟩
  | .meistNicht => ⟨"meist-nicht", "Meist kein oder nur ein Teil Ersatz.\nSofort melden. In Salzburg kann bei\ngeschonten Tieren das Land zahlen.", .ende, "LBG40018993", m `Blatt⟩
  | .zahlt => ⟨"zahlt", "Meist zahlt die Jagd. Sofort schriftlich\nmelden. Kürzeste Frist: 1 Woche\n(Salzburg, Feld). Sonst: Tabelle.", .ende, "LSB12008419", m `Blatt⟩
  | .jagdschaden => ⟨"jagdschaden", "Die Jagd haftet, außer Ihre eigene\nVereinbarung gilt. Sofort schriftlich\nmelden. Frist je Land: Tabelle.", .ende, "LBG40019000", m `Blatt⟩
  | .melden => ⟨"melden", "Offen: Sofort schriftlich bei der Jagd\nmelden. Frist je Land: Tabelle.", .ende, "LSB12008419", m `Blatt⟩

def werDiagramm : Diagramm :=
  zeichnen "Wildschaden: Wer war es?\nUnsicher? Sofort schriftlich bei der Jagd melden." Blatt.kasten werBaum

def wildDiagramm : Diagramm :=
  zeichnen "Wildschaden: Gilt eine Ausnahme?\nUnsicher? Sofort schriftlich bei der Jagd melden." Blatt.kasten wildBaum

/-! ## Vergleich mit den Modellen -/

/-- **Satz:** Der Baum sagt ‚Meist zahlt die Jagd‘ nur, wenn keine der Ausnahmen bejaht ist. -/
theorem wild_zahlt_ohne_ausnahme (l : Lage) (h : gesamt l = .zahlt) :
    l.artAus = .nein ∧ l.ruht = .nein ∧ l.ohneSchutz = .nein := by
  obtain ⟨u, v, g, r, s⟩ := l
  revert h
  cases u <;> cases v <;> cases g <;> cases r <;> cases s <;> decide

/-- **Satz:** Nur ‚Vieh oder Haustier‘ führt aus dem Jagdrecht hinaus. -/
theorem wild_nie_verneint (l : Lage) : gesamt l = .tier ↔ l.ursache = .tier := by
  obtain ⟨u, v, g, r, s⟩ := l
  cases u <;> cases v <;> cases g <;> cases r <;> cases s <;> decide

/-- **Satz:** Die Fristen der Tabellen folgen den Modellen: Burgenland und Niederösterreich 14 Tage (Wald 28), Oberösterreich 21 Tage,
    Kärnten 14 Tage, Salzburg 7 Tage am Feld, Steiermark 14 Tage, Vorarlberg drei Monate. -/
theorem wild_fristen :
    (BgldJagdG.Wildschaden.meldefristTage false = 14 ∧ BgldJagdG.Wildschaden.meldefristTage true = 28) ∧
    (NOeJagdG.Grund.meldefristTage false = 14 ∧ NOeJagdG.Grund.meldefristTage true = 28) ∧
    OoeJagdG.Grund.meldefristTage = 21 ∧
    (KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧
      KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein) ∧
    (SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true = some .ja ∧
      SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .nein) ∧
    (StmkJagdG.Wildschaden.gewahrt StmkJagdG.Wildschaden.musterMeldung = some .ja ∧
      StmkJagdG.Wildschaden.gewahrt { StmkJagdG.Wildschaden.musterMeldung with gemeldet := ⟨2026, 6, 16⟩ } = some .nein) ∧
    (VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = some .ja ∧
      VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true = some .nein) := by
  decide +kernel

theorem wild_jedes_blatt :
    [({ leer with vertrag := .ja } : Lage), { leer with ursache := .tier }, { leer with artAus := .ja }, { leer with ruht := .ja }, { leer with ohneSchutz := .ja }, leer,
      { leer with ursache := .jagd }, { leer with artAus := .offen }].map gesamt =
    [.vertrag, .tier, .meistNicht, .meistNicht, .meistNicht, .zahlt, .jagdschaden, .melden] := by
  decide +kernel

theorem wild_bilder :
    (werDiagramm.Wohlgeformt ∧ wildDiagramm.Wohlgeformt) ∧ (alleKnotenVerlinkt werDiagramm && alleKnotenVerlinkt wildDiagramm) = true ∧
    [werDiagramm, wildDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["ursache"], ["q-vertrag"]] := by
  decide +kernel

end AustrianLawLean.Fragen.DiagrammWildschaden
