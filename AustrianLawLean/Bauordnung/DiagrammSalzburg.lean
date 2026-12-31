import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Salzburg eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Solaranlage (Photovoltaik), Zaun oder Mauer. Jede Frage rechnet das Modell `SbgBauPolG.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: § 2 BauPolG 1997 (`LSB40029650`), § 12; § 2 Abs 1 Z 7a, Abs 4 BauPolG (`LSB40029650`); Fassungen wie in den beiden Modulen.
Photovoltaik: Bis 31. Dezember 2026 gilt der Baum des Landes (`pvAlt`), ab 2027 der gemeinsame Zweig nach dem EABG (`DiagrammSolar2027`, `NOR40278871`, `NOR40278922`, `NOR40278923`).

## Aufbau der Bilder

Jede Frage hat die Antworten ‚ja‘ und ‚nein oder weiß nicht‘. ‚Weiß nicht‘ geht denselben Weg wie ‚nein‘. Manchmal folgt darauf noch eine Frage, deren ‚ja‘ allein genügt (etwa für ‚Frei‘). Zu jedem Weg gibt es
einen Satz (`_wegN`). Er setzt bei ‚nein oder weiß nicht‘ die Tatsache als nicht erfüllt voraus; wer ‚weiß nicht‘ sagt, obwohl sie erfüllt ist, ist damit nicht bewiesen (das Bild ist dann eher strenger).
Vorfragen, die das Modell nicht kennt (Nutzung, Wohnhaus, Lage innerhalb des Bauplatzes, Stützmauer, Wände, Erhaltungsgebot, Summen), führen bei ‚nein oder weiß nicht‘ aus dem Modell hinaus. Die Sätze solcher Wege sagen nur, welcher
Kasten erreicht wird. Alle anderen sagen: Unter den Voraussetzungen der gegebenen Antworten rechnet das Modell das Verfahren im Kasten und den Beginn. Der Beginn ist der nach der Bauordnung;
andere Gesetze (Elektrizitätsrecht) stehen nur im Kasten.

## Befunde

* Wo ein Weg im Modell liegt, stimmt der Kasten mit dem Modell überein (die Sätze `_wegN`); wo das Modell `none` sagt, steht ‚Offen‘ im Kasten.

## Zweifel

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `SbgBauPolG.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Salzburg (3 Vorhaben, mit Baubeginn) | `sbg_wohlgeformt`, `sbg_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammSalzburg

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkSbgBauPolG : String := docs `AustrianLawLean.SbgBauPolG.Querschnitt `AustrianLawLean.SbgBauPolG.verfahren

def gh_frei : Kasten := ⟨"gh-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LSB40029650", linkSbgBauPolG⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBaubeginn vorher\nschriftlich anzeigen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def gh_bew2 : Kasten := ⟨"gh-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBaubeginn vorher\nschriftlich anzeigen.\nOhne Wohnhaus gibt es\ndie Ausnahme nicht.", .ende, "LSB40029650", linkSbgBauPolG⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nDie Ausnahme gilt\nvielleicht nicht:\nerst das Bauamt\nfragen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LSB40029650", linkSbgBauPolG⟩
/-- Gartenhaus in Salzburg. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 0) "LSB40029650" linkSbgBauPolG
    (nurJa "gh1" "Nur für Geräte, Holz oder zum\nSitzen (nicht zum Wohnen oder\nSchlafen, ohne Sauna und\nOfen)?" (fun a => a 1) "LSB40029650" linkSbgBauPolG
      (nurJa "gh2" "Steht auf dem Grundstück schon\nein Wohnhaus?" (fun a => a 2) "LSB40029650" linkSbgBauPolG
        (nurJa "gh3" "Überdachte Fläche samt\nDachvorsprung höchstens 12 m²?" (fun a => a 3) "LSB40029650" linkSbgBauPolG
          (nurJa "gh4" "Keine Seite länger als 4 m?" (fun a => a 4) "LSB40029650" linkSbgBauPolG
            (nurJa "gh5" "Höhe höchstens 2,50 m?" (fun a => a 5) "LSB40029650" linkSbgBauPolG
              (nurJa "gh7" "Nur ein Geschoß, also kein\nKeller und kein Obergeschoß?" (fun a => a 7) "LSB40029650" linkSbgBauPolG
                (nurJa "gh6" "Wurde diese Ausnahme für das\nWohnhaus (Wohnungseigentum mit\nHausgarten: für Ihre Wohnung)\nnoch nie genutzt?" (fun a => a 6) "LSB40029650" linkSbgBauPolG
                  (.blatt gh_frei)
                  (.blatt gh_bew))
                (.blatt gh_bew))
              (.blatt gh_bew))
            (.blatt gh_bew))
          (.blatt gh_bew))
        (.blatt gh_bew2))
      (.blatt gh_offen))
    (.blatt gh_offen2))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Salzburg" id ghBaum

def pv_frei : Kasten := ⟨"pv-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def pv_offen : Kasten := ⟨"pv-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def pv_bew : Kasten := ⟨"pv-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBaubeginn vorher\nschriftlich anzeigen.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LSB40029650", linkSbgBauPolG⟩
/-- Solaranlage (Photovoltaik) in Salzburg. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Wird die Anlage auf Dach oder\nWand montiert?" (fun a => a 0) "LSB40029650" linkSbgBauPolG
    (nurJa "pv1" "Sicher keine Schutzzone, kein\ngeschütztes Ortsbild und kein\nErhaltungsgebot für das Haus?" (fun a => a 1) "LSB40029650" linkSbgBauPolG
      (nurJa "pv2" "Flach in die Dach- oder\nWandfläche eingefügt?" (fun a => a 2) "LSB40029650" linkSbgBauPolG
        (.blatt pv_frei)
        (nurJa "pv6" "Liegt die Anlage auf einem\nFlachdach?" (fun a => a 6) "LSB40029650" linkSbgBauPolG
          (nurJa "pv7" "Mindestens 1 m vom aufgehenden\nMauerwerk zurück und höchstens\n1 m hoch?" (fun a => a 7) "LSB40029650" linkSbgBauPolG
            (.blatt pv_frei)
            (.blatt pv_offen))
          (nurJa "pv8" "Schrägdach, Wand oder Geländer:\nhöchstens 30 cm parallel dazu\n(Dach: nicht über den First)?" (fun a => a 8) "LSB40029650" linkSbgBauPolG
            (.blatt pv_frei)
            (.blatt pv_offen))))
      (.blatt pv_offen))
    (nurJa "pv3" "Liegt das Grundstück sicher in\neiner Schutzzone oder im\ngeschützten Ortsbild?" (fun a => a 3) "LSB40029650" linkSbgBauPolG
      (.blatt pv_bew)
      (nurJa "pv4" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 4) "LSB40029650" linkSbgBauPolG
        (nurJa "pv5" "Unter der 45-Grad-Linie ab 1 m\ninnerhalb der Grundgrenze und\nhöchstens 200 m²\nKollektorfläche?" (fun a => a 5) "LSB40029650" linkSbgBauPolG
          (.blatt pv_frei)
          (.blatt pv_offen))
        (.blatt pv_offen))))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Salzburg" id pvBaum

def zn_frei : Kasten := ⟨"zn-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LSB40029650", linkSbgBauPolG⟩
def zn_bew : Kasten := ⟨"zn-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBaubeginn vorher\nschriftlich anzeigen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LSB40029650", linkSbgBauPolG⟩
def zn_offen2 : Kasten := ⟨"zn-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LSB40029650", linkSbgBauPolG⟩
/-- Zaun oder Mauer in Salzburg. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 0) "LSB40029650" linkSbgBauPolG
    (nurJa "zn1" "Sicher nicht zur Straße oder\nzu einer öffentlichen Fläche\nhin?" (fun a => a 1) "LSB40029650" linkSbgBauPolG
      (nurJa "zn2" "Höhe höchstens 1,50 m?" (fun a => a 2) "LSB40029650" linkSbgBauPolG
        (.blatt zn_frei)
        (nurJa "zn3" "Ist es sicher keine Mauer oder\ngeschlossene Wand?" (fun a => a 3) "LSB40029650" linkSbgBauPolG
          (.blatt zn_frei)
          (.blatt zn_bew)))
      (nurJa "zn4" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 4) "LSB40029650" linkSbgBauPolG
        (nurJa "zn10" "Liegt der Zaun innerhalb\nIhres Bauplatzes?" (fun a => a 10) "LSB40029650" linkSbgBauPolG
          (nurJa "zn5" "Sockel höchstens 80 cm hoch?" (fun a => a 5) "LSB40029650" linkSbgBauPolG
            (nurJa "zn6" "Höhe höchstens 1,50 m?" (fun a => a 6) "LSB40029650" linkSbgBauPolG
              (nurJa "zn7" "Ist es sicher keine Mauer oder\ngeschlossene Wand (Zaun,\nHecke)?" (fun a => a 7) "LSB40029650" linkSbgBauPolG
                (.blatt zn_frei)
                (nurJa "zn8" "Höhe höchstens 80 cm?" (fun a => a 8) "LSB40029650" linkSbgBauPolG
                  (.blatt zn_frei)
                  (.blatt zn_bew)))
              (.blatt zn_bew))
            (.blatt zn_bew))
          (.blatt zn_offen))
        (.blatt zn_offen)))
    (nurJa "zn9" "Höchstens 1,50 m hoch?" (fun a => a 9) "LSB40029650" linkSbgBauPolG
      (.blatt zn_offen2)
      (.blatt zn_bew)))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Salzburg" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, SbgBauPolG.verfahren, SbgBauPolG.nebenanlageFrei, SbgBauPolG.einfriedungOeffentlichFrei, SbgBauPolG.solarFrei, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem sbg_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h7 : a 7 = true) (h6 : a 6 = true) (H0 : l.widmung.istBauland = true) (H3 : f ≤ qm 12) (H4 : s ≤ meter 4) (H5 : h ≤ 250) (H6 : l.erleichterungSchonGenutzt = false) (H7 : l.eingeschossig = true) :
    auswerten a ghBaum = gh_frei ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H0, H3, H4, H5, H6, H7]

theorem sbg_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h7 : a 7 = true) (h6 : a 6 = false) (H0 : l.widmung.istBauland = true) (H3 : f ≤ qm 12) (H4 : s ≤ meter 4) (H5 : h ≤ 250) (H6 : l.erleichterungSchonGenutzt = true) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H0, H3, H4, H5, H6]

theorem sbg_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H0 : l.widmung.istBauland = true) (H3 : f ≤ qm 12) (H4 : s ≤ meter 4) (H5 : ¬ h ≤ 250) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H0, H3, H4, H5]

theorem sbg_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.widmung.istBauland = true) (H3 : f ≤ qm 12) (H4 : ¬ s ≤ meter 4) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H3, H4]

theorem sbg_gh_weg5 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.widmung.istBauland = true) (H3 : ¬ f ≤ qm 12) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H3]

theorem sbg_gh_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a ghBaum = gh_bew2 := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2]

theorem sbg_gh_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0, h1]

theorem sbg_gh_weg8 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.widmung.istBauland = false) :
    auswerten a ghBaum = gh_offen2 ∧
      verfahren .salzburg (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem sbg_gh_weg9 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h7 : a 7 = false) (H0 : l.widmung.istBauland = true) (H7 : l.eingeschossig = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .salzburg (.gartenhaus f h s d) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h7], ?_, by decide⟩
  modell [H0, H7]

theorem sbg_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : p.aufBauwerk = true) (H1 : l.schutzzone = false) (H2 : l.eingefuegt = true) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .salzburg (.photovoltaik p) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem sbg_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = false) (h4 : a 8 = false) (H0 : p.aufBauwerk = true) (H1 : l.schutzzone = false) (H2 : l.eingefuegt = false) (H3 : l.aufFlachdach = false) (H4 : p.dachparallel = false) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .salzburg (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_⟩
  modell [H0, H1, H2, H3, H4]

theorem sbg_pv_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1]

theorem sbg_pv_weg4 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 3 = true) (H0 : p.aufBauwerk = false) (H1 : l.schutzzone = true) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .salzburg (.photovoltaik p) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem sbg_pv_weg5 (a : Antworten) (h0 : a 0 = false) (h1 : a 3 = false) (h2 : a 4 = true) (h3 : a 5 = true) :
    auswerten a pvAlt = pv_frei := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3]

theorem sbg_pv_weg6 (a : Antworten) (h0 : a 0 = false) (h1 : a 3 = false) (h2 : a 4 = true) (h3 : a 5 = false) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3]

theorem sbg_pv_weg7 (a : Antworten) (h0 : a 0 = false) (h1 : a 3 = false) (h2 : a 4 = false) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2]

theorem sbg_pv_weg8 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = false) (h4 : a 8 = true) (H0 : p.aufBauwerk = true) (H1 : l.schutzzone = false) (H2 : l.eingefuegt = false) (H3 : l.aufFlachdach = false) (H4 : p.dachparallel = true) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .salzburg (.photovoltaik p) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4]

theorem sbg_pv_weg9 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = true) (h4 : a 7 = true) (H0 : p.aufBauwerk = true) (H1 : l.schutzzone = false) (H3 : l.aufFlachdach = true) (H4 : 100 ≤ l.mauerabstand) (H5 : p.hoehe ≤ 100) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .salzburg (.photovoltaik p) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H3, H4, H5]

theorem sbg_pv_weg10 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 6 = true) (h4 : a 7 = false) (H0 : p.aufBauwerk = true) (H1 : l.schutzzone = false) (H2 : l.eingefuegt = false) (H3 : l.aufFlachdach = true) (H4 : ¬ (100 ≤ l.mauerabstand ∧ p.hoehe ≤ 100)) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .salzburg (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_⟩
  modell [H0, H1, H2, H3, H4]

theorem sbg_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H1 : l.gegenOeffentlicheFlaeche = false) (H2 : h ≤ 150) :
    auswerten a znBaum = zn_frei ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem sbg_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = true) (H1 : l.gegenOeffentlicheFlaeche = false) (_H2 : 150 < h) (H3 : m = false) :
    auswerten a znBaum = zn_frei ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H3]

theorem sbg_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = false) (H1 : l.gegenOeffentlicheFlaeche = false) (H2 : 150 < h) (H3 : m = true) :
    auswerten a znBaum = zn_bew ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2, H3]

theorem sbg_zn_weg4 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = true) (h3 : a 5 = true) (h4 : a 6 = true) (h5 : a 7 = true) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = true) (H3 : sk ≤ 80) (H4 : h ≤ 150) (H5 : m = false) :
    auswerten a znBaum = zn_frei ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h10], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem sbg_zn_weg5 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = true) (h3 : a 5 = true) (h4 : a 6 = true) (h5 : a 7 = false) (h6 : a 8 = true) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = true) (H3 : sk ≤ 80) (H4 : h ≤ 150) (H5 : m = true) (H6 : h ≤ 80) :
    auswerten a znBaum = zn_frei ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .frei ∧ start .salzburg .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h10], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5, H6]

theorem sbg_zn_weg6 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = true) (h3 : a 5 = true) (h4 : a 6 = true) (h5 : a 7 = false) (h6 : a 8 = false) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = true) (H3 : sk ≤ 80) (H4 : h ≤ 150) (H5 : m = true) (H6 : 80 < h) :
    auswerten a znBaum = zn_bew ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h10], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5, H6]

theorem sbg_zn_weg7 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = true) (h3 : a 5 = true) (h4 : a 6 = false) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = true) (H3 : sk ≤ 80) (H4 : ¬ h ≤ 150) :
    auswerten a znBaum = zn_bew ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h10], ?_, by decide⟩
  modell [H1, H2, H3, H4]

theorem sbg_zn_weg8 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = true) (h3 : a 5 = false) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = true) (H3 : ¬ sk ≤ 80) :
    auswerten a znBaum = zn_bew ∧
      verfahren .salzburg (.einfriedung h sk m) l = some .bewilligung ∧ start .salzburg .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h10], ?_, by decide⟩
  modell [H1, H2, H3]

theorem sbg_zn_weg9 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = false) (H1 : l.gegenOeffentlicheFlaeche = true) (H2 : l.widmung.istBauland = false) :
    auswerten a znBaum = zn_offen ∧
      verfahren .salzburg (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H1, H2]

theorem sbg_zn_weg12 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h10 : a 10 = false) :
    auswerten a znBaum = zn_offen := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h10]

theorem sbg_zn_weg10 (a : Antworten) (h0 : a 0 = false) (h1 : a 9 = true) :
    auswerten a znBaum = zn_offen2 := by
  simp [znBaum, nurJa, auswerten, h0, h1]

theorem sbg_zn_weg11 (a : Antworten) (h0 : a 0 = false) (h1 : a 9 = false) :
    auswerten a znBaum = zn_bew := by
  simp [znBaum, nurJa, auswerten, h0, h1]

/-! ## Das Bild -/

theorem sbg_anfang : [ghDiagramm, pvDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1] := by decide +kernel

theorem sbg_offen_sichtbar : offeneGezeichnet id [ghBaum, pvBaum, znBaum] = true := by decide +kernel

theorem sbg_verlinkt : [ghDiagramm, pvDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem sbg_wohlgeformt : ∀ d ∈ [ghDiagramm, pvDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem sbg_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, pvDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammSalzburg
