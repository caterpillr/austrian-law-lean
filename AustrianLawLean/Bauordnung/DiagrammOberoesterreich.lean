import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Oberösterreich eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `OoeBauO.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 24, 25, 26 Oö. BauO 1994 (`LOO40027091`, `LOO40025038`, `LOO40025040`), §§ 25a, 39; Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `OoeBauO.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Oberösterreich (5 Vorhaben, mit Baubeginn) | `ooe_wohlgeformt`, `ooe_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammOberoesterreich

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkOoeBauO : String := docs `AustrianLawLean.OoeBauO.Querschnitt `AustrianLawLean.OoeBauO.verfahren

def gh_frei : Kasten := ⟨"gh-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LOO40025040", linkOoeBauO⟩
def gh_anz : Kasten := ⟨"gh-anz", "Bauanzeige. 8 Wochen\nab vollständiger\nAnzeige warten. Früher\nnur mit schriftlicher\nMitteilung; bei\nAuflagen erst ab\nRechtskraft.", .ende, "LOO40025038", linkOoeBauO⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LOO40027091", linkOoeBauO⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
def gh_bew2 : Kasten := ⟨"gh-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nZum Wohnen gilt die\nAusnahme nicht.", .ende, "LOO40027091", linkOoeBauO⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
/-- Gartenhaus in Oberösterreich. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LOO40025040" linkOoeBauO
    (nurJa "gh1" "Nicht zum Wohnen oder\nSchlafen?" (fun a => a 1) "LOO40025040" linkOoeBauO
      (nurJa "gh2" "Ohne Sauna und Ofen?" (fun a => a 2) "LOO40025040" linkOoeBauO
        (nurJa "gh8" "Nur ein Geschoß, also kein\nKeller und kein Obergeschoß?" (fun a => a 8) "LOO40025040" linkOoeBauO
          (nurJa "gh3" "Bebaute Fläche (Außenmaße)\nhöchstens 15 m²?" (fun a => a 3) "LOO40025040" linkOoeBauO
            (nurJa "gh4" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 4) "LOO40025040" linkOoeBauO
              (nurJa "gh5" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 5) "LOO40025040" linkOoeBauO
                (nurJa "gh6" "Steht es frei und zu ebener\nErde (nicht angebaut, nicht\nangehoben)?" (fun a => a 6) "LOO40025040" linkOoeBauO
                  (.blatt gh_frei)
                  (.blatt gh_anz))
                (.blatt gh_anz))
              (.blatt gh_anz))
            (nurJa "gh7" "Bebaute Fläche höchstens\n35 m²?" (fun a => a 7) "LOO40025040" linkOoeBauO
              (.blatt gh_anz)
              (.blatt gh_bew)))
          (.blatt gh_bew))
        (.blatt gh_offen))
      (.blatt gh_bew2))
    (.blatt gh_offen2))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Oberösterreich" id ghBaum

def pool_frei : Kasten := ⟨"pool-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LOO40025040", linkOoeBauO⟩
def pool_anz : Kasten := ⟨"pool-anz", "Bauanzeige. 8 Wochen\nab vollständiger\nAnzeige warten. Früher\nnur mit schriftlicher\nMitteilung; bei\nAuflagen erst ab\nRechtskraft.", .ende, "LOO40025038", linkOoeBauO⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
/-- Schwimmbecken in Oberösterreich. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LOO40025040" linkOoeBauO
    (nurJa "pool1" "Höchstens 1,50 m tief?" (fun a => a 1) "LOO40025040" linkOoeBauO
      (nurJa "pool2" "Höchstens 50 m² Wasserfläche?" (fun a => a 2) "LOO40025040" linkOoeBauO
        (.blatt pool_frei)
        (.blatt pool_anz))
      (.blatt pool_anz))
    (.blatt pool_offen))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in Oberösterreich" id poolBaum

def pv_frei : Kasten := ⟨"pv-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LOO40025040", linkOoeBauO⟩
def pv_offen : Kasten := ⟨"pv-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
/-- Solaranlage (Photovoltaik) in Oberösterreich. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LOO40025040" linkOoeBauO
    (nurJa "pv1" "Sicher keine Anzeige oder\nBewilligung nach dem\nElektrizitätsrecht nötig\n(Installateur fragen)?" (fun a => a 1) "LOO40025040" linkOoeBauO
      (.blatt pv_frei)
      (.blatt pv_offen))
    (.blatt pv_offen))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Oberösterreich" id pvBaum

def cp_frei : Kasten := ⟨"cp-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LOO40025040", linkOoeBauO⟩
def cp_anz : Kasten := ⟨"cp-anz", "Bauanzeige. 8 Wochen\nab vollständiger\nAnzeige warten. Früher\nnur mit schriftlicher\nMitteilung; bei\nAuflagen erst ab\nRechtskraft.", .ende, "LOO40025038", linkOoeBauO⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
def cp_offen2 : Kasten := ⟨"cp-offen2", "Offen: Noch nicht\nbeginnen.\nMit Wänden ist es eine\nGarage: andere Grenzen,\nmit einem Geschoß bis\n35 m² Anzeige, sonst\nBewilligung.", .ende, "LOO40025040", linkOoeBauO⟩
/-- Carport in Oberösterreich. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LOO40025040" linkOoeBauO
    (nurJa "cp1" "Nur Dach und Stützen, an den\nSeiten offen?" (fun a => a 1) "LOO40025040" linkOoeBauO
      (nurJa "cp2" "Bebaute Fläche (Außenmaße)\nhöchstens 15 m²?" (fun a => a 2) "LOO40025040" linkOoeBauO
        (nurJa "cp3" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 3) "LOO40025040" linkOoeBauO
          (nurJa "cp4" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 4) "LOO40025040" linkOoeBauO
            (nurJa "cp5" "Frei stehend, ein Geschoß, zu\nebener Erde (nicht angebaut,\nnicht angehoben)?" (fun a => a 5) "LOO40025040" linkOoeBauO
              (.blatt cp_frei)
              (.blatt cp_anz))
            (.blatt cp_anz))
          (.blatt cp_anz))
        (nurJa "cp6" "Bebaute Fläche höchstens\n50 m²?" (fun a => a 6) "LOO40025040" linkOoeBauO
          (.blatt cp_anz)
          (.blatt cp_offen)))
      (.blatt cp_offen2))
    (.blatt cp_offen))
def cpDiagramm : Diagramm := zeichnen "Carport in Oberösterreich" id cpBaum

def zn_frei : Kasten := ⟨"zn-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LOO40025040", linkOoeBauO⟩
def zn_anz : Kasten := ⟨"zn-anz", "Bauanzeige. 8 Wochen\nab vollständiger\nAnzeige warten. Früher\nnur mit schriftlicher\nMitteilung; bei\nAuflagen erst ab\nRechtskraft.", .ende, "LOO40025038", linkOoeBauO⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LOO40025040", linkOoeBauO⟩
/-- Zaun oder Mauer in Oberösterreich. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LOO40025040" linkOoeBauO
    (nurJa "zn1" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 1) "LOO40025040" linkOoeBauO
      (nurJa "zn2" "Höhe höchstens 1,50 m?" (fun a => a 2) "LOO40025040" linkOoeBauO
        (.blatt zn_frei)
        (nurJa "zn3" "Ist es sicher keine Mauer oder\ngeschlossene Wand (Zaun,\nHecke)?" (fun a => a 3) "LOO40025040" linkOoeBauO
          (.blatt zn_frei)
          (.blatt zn_anz)))
      (nurJa "zn4" "Höchstens 1,50 m über dem\ntiefer gelegenen Gelände?" (fun a => a 4) "LOO40025040" linkOoeBauO
        (nurJa "zn5" "Mit Zaun oder Geländer darauf\nhöchstens 2,50 m?" (fun a => a 5) "LOO40025040" linkOoeBauO
          (.blatt zn_frei)
          (.blatt zn_anz))
        (.blatt zn_anz)))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Oberösterreich" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, OoeBauO.verfahren, OoeBauO.kleinbauFrei, OoeBauO.beckenFrei, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem ooe_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (H0 : l.schutzzone = false) (H3 : f ≤ qm 15) (H4 : l.widmung.istBauland = true) (H5 : l.abstandsflaechenEingehalten = true) (H6 : l.angebaut = false) (H7 : l.eingeschossig = true) (H8 : l.ebenerdig = true) :
    auswerten a ghBaum = gh_frei ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h8], ?_, by decide⟩
  modell [H0, H3, H4, H5, H6, H7, H8]

theorem ooe_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 15) (H4 : l.widmung.istBauland = true) (H5 : l.abstandsflaechenEingehalten = true) (H6 : l.angebaut = true ∨ l.ebenerdig = false) (H7 : l.eingeschossig = true) :
    auswerten a ghBaum = gh_anz ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h8], ?_, by decide⟩
  rcases H6 with H6 | H6 <;> modell [H0, H3, H4, H5, H6, H7]

theorem ooe_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 15) (H4 : l.widmung.istBauland = true) (H5 : l.abstandsflaechenEingehalten = false) (H7 : l.eingeschossig = true) :
    auswerten a ghBaum = gh_anz ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h8], ?_, by decide⟩
  modell [H0, H3, H4, H5, H7]

theorem ooe_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 15) (H4 : l.widmung.istBauland = false) (H7 : l.eingeschossig = true) :
    auswerten a ghBaum = gh_anz ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h8], ?_, by decide⟩
  modell [H0, H3, H4, H7]

theorem ooe_gh_weg5 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = false) (h4 : a 7 = true) (H0 : l.schutzzone = false) (H3 : ¬ f ≤ qm 15) (H4 : f ≤ qm 35) (H7 : l.eingeschossig = true) :
    auswerten a ghBaum = gh_anz ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h8], ?_, by decide⟩
  modell [H0, H3, H4, H7]

theorem ooe_gh_weg6 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = true) (h3 : a 3 = false) (h4 : a 7 = false) (H0 : l.schutzzone = false) (H3 : ¬ f ≤ qm 15) (H4 : ¬ f ≤ qm 35) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .bewilligung ∧ start .oberoesterreich .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h8], ?_, by decide⟩
  modell [H0, H3, H4]

theorem ooe_gh_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2]

theorem ooe_gh_weg8 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a ghBaum = gh_bew2 := by
  simp [ghBaum, nurJa, auswerten, h0, h1]

theorem ooe_gh_weg9 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen2 ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ooe_gh_weg10 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h8 : a 8 = false) (H0 : l.schutzzone = false) (H7 : l.eingeschossig = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .oberoesterreich (.gartenhaus f h s d) l = some .bewilligung ∧ start .oberoesterreich .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h8], ?_, by decide⟩
  modell [H0, H7]

theorem ooe_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H1 : t ≤ 150) (H2 : w ≤ qm 50) :
    auswerten a poolBaum = pool_frei ∧
      verfahren .oberoesterreich (.schwimmbecken vol w t u) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem ooe_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : t ≤ 150) (H2 : ¬ w ≤ qm 50) :
    auswerten a poolBaum = pool_anz ∧
      verfahren .oberoesterreich (.schwimmbecken vol w t u) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem ooe_pool_weg3 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : ¬ t ≤ 150) :
    auswerten a poolBaum = pool_anz ∧
      verfahren .oberoesterreich (.schwimmbecken vol w t u) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem ooe_pool_weg4 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .oberoesterreich (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ooe_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (H0 : l.schutzzone = false) (H1 : l.elektrizitaetsrecht = false) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .oberoesterreich (.photovoltaik p) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem ooe_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : l.elektrizitaetsrecht = true) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .oberoesterreich (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_⟩
  modell [H0, H1]

theorem ooe_pv_weg3 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .oberoesterreich (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ooe_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : l.widmung.istBauland = true) (H4 : l.abstandsflaechenEingehalten = true) (H5 : l.angebaut = false) (H6 : l.eingeschossig = true) (H7 : l.ebenerdig = true) :
    auswerten a cpBaum = cp_frei ∧
      verfahren .oberoesterreich (.carport f h) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H0, H2, H3, H4, H5, H6, H7]

theorem ooe_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : l.widmung.istBauland = true) (H4 : l.abstandsflaechenEingehalten = true) (H5 : l.angebaut = true ∨ l.ebenerdig = false ∨ l.eingeschossig = false) :
    auswerten a cpBaum = cp_anz ∧
      verfahren .oberoesterreich (.carport f h) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  rcases H5 with H5 | H5 | H5 <;> modell [H0, H2, H3, H4, H5]

theorem ooe_cp_weg3 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : l.widmung.istBauland = true) (H4 : l.abstandsflaechenEingehalten = false) :
    auswerten a cpBaum = cp_anz ∧
      verfahren .oberoesterreich (.carport f h) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem ooe_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : l.widmung.istBauland = false) :
    auswerten a cpBaum = cp_anz ∧
      verfahren .oberoesterreich (.carport f h) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem ooe_cp_weg5 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = true) (H0 : l.schutzzone = false) (H2 : ¬ f ≤ qm 15) (H3 : f ≤ qm 50) :
    auswerten a cpBaum = cp_anz ∧
      verfahren .oberoesterreich (.carport f h) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem ooe_cp_weg6 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = false) (H0 : l.schutzzone = false) (H2 : ¬ f ≤ qm 15) (H3 : ¬ f ≤ qm 50) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .oberoesterreich (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H2, H3]

theorem ooe_cp_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a cpBaum = cp_offen2 := by
  simp [cpBaum, nurJa, auswerten, h0, h1]

theorem ooe_cp_weg8 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .oberoesterreich (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ooe_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H2 : h ≤ 150) :
    auswerten a znBaum = zn_frei ∧
      verfahren .oberoesterreich (.einfriedung h sk m) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2]

theorem ooe_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = true) (H0 : l.schutzzone = false) (_H2 : 150 < h) (H3 : m = false) :
    auswerten a znBaum = zn_frei ∧
      verfahren .oberoesterreich (.einfriedung h sk m) l = some .frei ∧ start .oberoesterreich .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H3]

theorem ooe_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : 150 < h) (H3 : m = true) :
    auswerten a znBaum = zn_anz ∧
      verfahren .oberoesterreich (.einfriedung h sk m) l = some .anzeige ∧ start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem ooe_zn_weg4 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = true) :
    auswerten a znBaum = zn_frei := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem ooe_zn_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = false) :
    auswerten a znBaum = zn_anz := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem ooe_zn_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = false) :
    auswerten a znBaum = zn_anz := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2]

theorem ooe_zn_weg7 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .oberoesterreich (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem ooe_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem ooe_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem ooe_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem ooe_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem ooe_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammOberoesterreich
