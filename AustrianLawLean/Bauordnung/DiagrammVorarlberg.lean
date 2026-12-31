import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Vorarlberg eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `VbgBauG.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 18, 19, 20 Vbg. BauG (`LVB40038701`, `LVB40009319`, `LVB40045020`), §§ 28, 34; §§ 2 Abs 1 lit f, i, l, 50b BauG (`LVB40043727`, `LVB40045024`); Fassungen wie in den beiden Modulen.
Photovoltaik: Bis 31. Dezember 2026 gilt der Baum des Landes (`pvAlt`), ab 2027 der gemeinsame Zweig nach dem EABG (`DiagrammSolar2027`, `NOR40278871`, `NOR40278922`, `NOR40278923`).

## Aufbau der Bilder

Jede Frage hat die Antworten ‚ja‘ und ‚nein oder weiß nicht‘. ‚Weiß nicht‘ geht denselben Weg wie ‚nein‘. Manchmal folgt darauf noch eine Frage, deren ‚ja‘ allein genügt (etwa für ‚Frei‘). Zu jedem Weg gibt es
einen Satz (`_wegN`). Er setzt bei ‚nein oder weiß nicht‘ die Tatsache als nicht erfüllt voraus; wer ‚weiß nicht‘ sagt, obwohl sie erfüllt ist, ist damit nicht bewiesen (das Bild ist dann eher strenger).
Vorfragen, die das Modell nicht kennt (Nutzung, Wohnhaus, Stützmauer, Wände, Erhaltungsgebot, Summen), führen bei ‚nein oder weiß nicht‘ aus dem Modell hinaus. Die Sätze solcher Wege sagen nur, welcher
Kasten erreicht wird. Alle anderen sagen: Unter den Voraussetzungen der gegebenen Antworten rechnet das Modell das Verfahren im Kasten und den Beginn. Der Beginn ist der nach der Bauordnung;
andere Gesetze (Elektrizitätsrecht) stehen nur im Kasten.

## Befunde

* Wo ein Weg im Modell liegt, stimmt der Kasten mit dem Modell überein (die Sätze `_wegN`); wo das Modell `none` sagt, steht ‚Offen‘ im Kasten.

## Zweifel

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `VbgBauG.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.
* Solaranlage: Eine Verordnung der Gemeindevertretung kann die Freistellung aufheben (§ 20 Abs 2 letzter Satz). Die erste Frage nennt sie; das Modell kennt sie nicht, der Satz `vbg_pv_weg4` deckt nur die Schutzzone.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Vorarlberg (5 Vorhaben, mit Baubeginn) | `vbg_wohlgeformt`, `vbg_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammVorarlberg

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkVbgBauG : String := docs `AustrianLawLean.VbgBauG.Querschnitt `AustrianLawLean.VbgBauG.verfahren

def gh_anz : Kasten := ⟨"gh-anz", "Bauanzeige. Beginnen\nmit rechtskräftiger\nFreigabe, sonst 6\nWochen nach der\nvollständigen Anzeige\nohne Bescheid oder\nMitteilung.", .ende, "LVB40009319", linkVbgBauG⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LVB40038701", linkVbgBauG⟩
def gh_bew2 : Kasten := ⟨"gh-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nOhne Wohnhaus gibt es\ndie Anzeige nicht.", .ende, "LVB40038701", linkVbgBauG⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nErst die Gemeinde fragen.", .ende, "LVB40009319", linkVbgBauG⟩
def gh_bew3 : Kasten := ⟨"gh-bew3", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nZum Wohnen gilt die\nAusnahme nicht.", .ende, "LVB40038701", linkVbgBauG⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LVB40009319", linkVbgBauG⟩
/-- Gartenhaus in Vorarlberg. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LVB40009319" linkVbgBauG
    (nurJa "gh1" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 1) "LVB40009319" linkVbgBauG
      (nurJa "gh2" "Nicht zum Wohnen oder\nSchlafen?" (fun a => a 2) "LVB40009319" linkVbgBauG
        (nurJa "gh3" "Ohne Sauna und Ofen?" (fun a => a 3) "LVB40009319" linkVbgBauG
          (nurJa "gh4" "Steht auf demselben Grundstück\nschon ein Wohnhaus?" (fun a => a 4) "LVB40009319" linkVbgBauG
            (nurJa "gh5" "Liegt der Platz in einer\nBaufläche (Flächenwidmungsplan)?" (fun a => a 5) "LVB40009319" linkVbgBauG
              (nurJa "gh6" "Überbaute Fläche samt\nDachvorsprung höchstens 25 m²?" (fun a => a 6) "LVB40009319" linkVbgBauG
                (nurJa "gh7" "Höhe höchstens 3,50 m?" (fun a => a 7) "LVB40009319" linkVbgBauG
                  (.blatt gh_anz)
                  (.blatt gh_bew))
                (.blatt gh_bew))
              (.blatt gh_bew))
            (.blatt gh_bew2))
          (.blatt gh_offen))
        (.blatt gh_bew3))
      (.blatt gh_bew))
    (.blatt gh_offen2))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Vorarlberg" id ghBaum

def pool_anz : Kasten := ⟨"pool-anz", "Bauanzeige. Beginnen\nmit rechtskräftiger\nFreigabe, sonst 6\nWochen nach der\nvollständigen Anzeige\nohne Bescheid oder\nMitteilung.", .ende, "LVB40009319", linkVbgBauG⟩
def pool_bew : Kasten := ⟨"pool-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LVB40038701", linkVbgBauG⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LVB40009319", linkVbgBauG⟩
def pool_offen2 : Kasten := ⟨"pool-offen2", "Offen: vielleicht\nkein Verfahren nötig.\nVorher das Bauamt\nfragen.", .ende, "LVB40009319", linkVbgBauG⟩
/-- Schwimmbecken in Vorarlberg. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Ist es ein fest eingebautes\nBecken (kein Planschbecken zum\nAbbauen)?" (fun a => a 0) "LVB40009319" linkVbgBauG
    (nurJa "pool1" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 1) "LVB40009319" linkVbgBauG
      (nurJa "pool2" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 2) "LVB40009319" linkVbgBauG
        (.blatt pool_anz)
        (.blatt pool_bew))
      (.blatt pool_offen))
    (.blatt pool_offen2))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in Vorarlberg" id poolBaum

def pv_frei : Kasten := ⟨"pv-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LVB40045020", linkVbgBauG⟩
def pv_offen : Kasten := ⟨"pv-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LVB40045020", linkVbgBauG⟩
def pv_bew : Kasten := ⟨"pv-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LVB40038701", linkVbgBauG⟩
/-- Solaranlage (Photovoltaik) in Vorarlberg. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Sicher keine Schutzzone, kein\ngeschütztes Ortsbild und keine\neigene Regel der Gemeinde für\nSolaranlagen?" (fun a => a 0) "LVB40045020" linkVbgBauG
    (nurJa "pv1" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 1) "LVB40045020" linkVbgBauG
      (nurJa "pv2" "Auf Dach oder Wand, flach\neingefügt oder höchstens 30 cm\nparallel und nicht darüber\nhinaus?" (fun a => a 2) "LVB40045020" linkVbgBauG
        (.blatt pv_frei)
        (.blatt pv_offen))
      (.blatt pv_bew))
    (.blatt pv_offen))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Vorarlberg" id pvBaum

def cp_anz : Kasten := ⟨"cp-anz", "Bauanzeige. Beginnen\nmit rechtskräftiger\nFreigabe, sonst 6\nWochen nach der\nvollständigen Anzeige\nohne Bescheid oder\nMitteilung.", .ende, "LVB40009319", linkVbgBauG⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen.\nMit Wänden ist es ein\nGebäude: Bauamt fragen.", .ende, "LVB40009319", linkVbgBauG⟩
def cp_bew : Kasten := ⟨"cp-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LVB40038701", linkVbgBauG⟩
def cp_offen2 : Kasten := ⟨"cp-offen2", "Offen: Noch nicht\nbeginnen.\nErst die Gemeinde fragen.", .ende, "LVB40009319", linkVbgBauG⟩
/-- Carport in Vorarlberg. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LVB40009319" linkVbgBauG
    (nurJa "cp1" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 1) "LVB40009319" linkVbgBauG
      (nurJa "cp2" "Nur Dach und Stützen, an den\nSeiten offen?" (fun a => a 2) "LVB40009319" linkVbgBauG
        (.blatt cp_anz)
        (.blatt cp_offen))
      (.blatt cp_bew))
    (.blatt cp_offen2))
def cpDiagramm : Diagramm := zeichnen "Carport in Vorarlberg" id cpBaum

def zn_frei : Kasten := ⟨"zn-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LVB40045020", linkVbgBauG⟩
def zn_anz : Kasten := ⟨"zn-anz", "Bauanzeige. Beginnen\nmit rechtskräftiger\nFreigabe, sonst 6\nWochen nach der\nvollständigen Anzeige\nohne Bescheid oder\nMitteilung.", .ende, "LVB40009319", linkVbgBauG⟩
def zn_anz2 : Kasten := ⟨"zn-anz2", "Bauanzeige. Beginnen\nmit rechtskräftiger\nFreigabe, sonst 6\nWochen nach der\nvollständigen Anzeige\nohne Bescheid oder\nMitteilung.\nBei Gefahr für viele\nMenschen Bewilligung.", .ende, "LVB40009319", linkVbgBauG⟩
def zn_bew : Kasten := ⟨"zn-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LVB40038701", linkVbgBauG⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LVB40009319", linkVbgBauG⟩
/-- Zaun oder Mauer in Vorarlberg. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LVB40009319" linkVbgBauG
    (nurJa "zn1" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 1) "LVB40009319" linkVbgBauG
      (nurJa "zn2" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 2) "LVB40009319" linkVbgBauG
        (nurJa "zn3" "Nicht an einer öffentlichen\nVerkehrsfläche?" (fun a => a 3) "LVB40009319" linkVbgBauG
          (nurJa "zn4" "Höhe über dem Nachbargrund\nhöchstens 1,80 m?" (fun a => a 4) "LVB40009319" linkVbgBauG
            (.blatt zn_frei)
            (.blatt zn_anz))
          (.blatt zn_anz))
        (.blatt zn_anz2))
      (.blatt zn_bew))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Vorarlberg" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, VbgBauG.verfahren, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem vbg_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = true) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H5 : l.widmung.istBauland = true) (H6 : f ≤ qm 25) (H7 : h ≤ 350) :
    auswerten a ghBaum = gh_anz ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = some .anzeige ∧ start .vorarlberg .anzeige = some (.freigabeOderWochen 6) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H0, H1, H5, H6, H7]

theorem vbg_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H5 : l.widmung.istBauland = true) (H6 : f ≤ qm 25) (H7 : ¬ h ≤ 350) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H0, H1, H5, H6, H7]

theorem vbg_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H5 : l.widmung.istBauland = true) (H6 : ¬ f ≤ qm 25) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6], ?_, by decide⟩
  modell [H0, H1, H5, H6]

theorem vbg_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H5 : l.widmung.istBauland = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H0, H1, H5]

theorem vbg_gh_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) :
    auswerten a ghBaum = gh_bew2 := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4]

theorem vbg_gh_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem vbg_gh_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a ghBaum = gh_bew3 := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2]

theorem vbg_gh_weg8 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem vbg_gh_weg9 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen2 ∧
      verfahren .vorarlberg (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem vbg_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H1 : l.schutzzone = false) (H2 : l.abstandsflaechenEingehalten = true) :
    auswerten a poolBaum = pool_anz ∧
      verfahren .vorarlberg (.schwimmbecken vol w t u) l = some .anzeige ∧ start .vorarlberg .anzeige = some (.freigabeOderWochen 6) := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem vbg_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H1 : l.schutzzone = false) (H2 : l.abstandsflaechenEingehalten = false) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .vorarlberg (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem vbg_pool_weg3 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : l.schutzzone = true) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .vorarlberg (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H1]

theorem vbg_pool_weg4 (a : Antworten) (h0 : a 0 = false) :
    auswerten a poolBaum = pool_offen2 := by
  simp [poolBaum, nurJa, auswerten, h0]

theorem vbg_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H2 : p.aufBauwerk = true ∧ p.dachparallel = true) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .vorarlberg (.photovoltaik p) l = some .frei ∧ start .vorarlberg .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem vbg_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H2 : (p.aufBauwerk && p.dachparallel) = false) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .vorarlberg (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H1, H2]

theorem vbg_pv_weg3 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = false) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .vorarlberg (.photovoltaik p) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem vbg_pv_weg4 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .vorarlberg (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem vbg_cp_weg1 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) :
    auswerten a cpBaum = cp_anz := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2]

theorem vbg_cp_weg2 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a cpBaum = cp_offen := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2]

theorem vbg_cp_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a cpBaum = cp_bew := by
  simp [cpBaum, nurJa, auswerten, h0, h1]

theorem vbg_cp_weg4 (a : Antworten) (h0 : a 0 = false) :
    auswerten a cpBaum = cp_offen2 := by
  simp [cpBaum, nurJa, auswerten, h0]

theorem vbg_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H3 : l.gegenOeffentlicheFlaeche = false) (H4 : h ≤ 180) :
    auswerten a znBaum = zn_frei ∧
      verfahren .vorarlberg (.einfriedung h sk m) l = some .frei ∧ start .vorarlberg .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H3, H4]

theorem vbg_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H3 : l.gegenOeffentlicheFlaeche = false) (H4 : 180 < h) :
    auswerten a znBaum = zn_anz ∧
      verfahren .vorarlberg (.einfriedung h sk m) l = some .anzeige ∧ start .vorarlberg .anzeige = some (.freigabeOderWochen 6) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H3, H4]

theorem vbg_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = true) (H3 : l.gegenOeffentlicheFlaeche = true) :
    auswerten a znBaum = zn_anz ∧
      verfahren .vorarlberg (.einfriedung h sk m) l = some .anzeige ∧ start .vorarlberg .anzeige = some (.freigabeOderWochen 6) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H3]

theorem vbg_zn_weg4 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a znBaum = zn_anz2 := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2]

theorem vbg_zn_weg5 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : l.abstandsflaechenEingehalten = false) :
    auswerten a znBaum = zn_bew ∧
      verfahren .vorarlberg (.einfriedung h sk m) l = some .bewilligung ∧ start .vorarlberg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem vbg_zn_weg6 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .vorarlberg (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem vbg_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem vbg_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem vbg_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem vbg_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem vbg_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammVorarlberg
