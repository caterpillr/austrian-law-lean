import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Niederösterreich eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `NOeBO.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 14, 15, 17 NÖ BO 2014 (`LNO40085452`, `LNO40085453`, `LNO40085455`), §§ 23, 26; §§ 4, 5 Abs 3, 14 NÖ BO 2014 (`LNO40085445`, `LNO40085488`, `LNO40085452`); Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `NOeBO.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Niederösterreich (5 Vorhaben, mit Baubeginn) | `noe_wohlgeformt`, `noe_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammNiederoesterreich

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkNOeBO : String := docs `AustrianLawLean.NOeBO.Querschnitt `AustrianLawLean.NOeBO.verfahren

def gh_frei : Kasten := ⟨"gh-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LNO40085455", linkNOeBO⟩
def gh_vereinf : Kasten := ⟨"gh-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\nsie da ist.\nBaubeginn vorher\nmelden.", .ende, "LNO40085453", linkNOeBO⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie da ist, am besten\nrechtskräftig.\nBaubeginn vorher\nmelden.", .ende, "LNO40085452", linkNOeBO⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nDie Ausnahme gilt\nvielleicht nicht:\nerst das Bauamt\nfragen.", .ende, "LNO40085455", linkNOeBO⟩
/-- Gartenhaus in Niederösterreich. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Nur für Geräte, Holz oder zum\nSitzen (nicht zum Wohnen oder\nSchlafen, ohne Sauna und\nOfen)?" (fun a => a 0) "LNO40085455" linkNOeBO
    (nurJa "gh1" "Überbaute Fläche samt\nDachvorsprung höchstens 10 m²?" (fun a => a 1) "LNO40085455" linkNOeBO
      (nurJa "gh2" "Höhe höchstens 3 m?" (fun a => a 2) "LNO40085455" linkNOeBO
        (nurJa "gh3" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 3) "LNO40085455" linkNOeBO
          (nurJa "gh4" "Nicht im vorderen Bauwich\n(Streifen zwischen Straße und\nHaus)?" (fun a => a 4) "LNO40085455" linkNOeBO
            (nurJa "gh5" "Kein Bauland-Sondergebiet?" (fun a => a 5) "LNO40085455" linkNOeBO
              (nurJa "gh6" "Steht sie in der Gartenfläche,\ndie zu einer Wohnung gehört?" (fun a => a 6) "LNO40085455" linkNOeBO
                (nurJa "gh7" "Steht zu dieser Wohnung noch\nkeine Gartenhütte?" (fun a => a 7) "LNO40085455" linkNOeBO
                  (.blatt gh_frei)
                  (.blatt gh_vereinf))
                (.blatt gh_vereinf))
              (.blatt gh_vereinf))
            (.blatt gh_vereinf))
          (.blatt gh_vereinf))
        (.blatt gh_bew))
      (.blatt gh_bew))
    (.blatt gh_offen))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Niederösterreich" id ghBaum

def pool_frei : Kasten := ⟨"pool-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LNO40085455", linkNOeBO⟩
def pool_bew : Kasten := ⟨"pool-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie da ist, am besten\nrechtskräftig.\nBaubeginn vorher\nmelden.", .ende, "LNO40085452", linkNOeBO⟩
/-- Schwimmbecken in Niederösterreich. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Fassungsvermögen (Rauminhalt\nbis zum Rand) höchstens 50 m³?" (fun a => a 0) "LNO40085455" linkNOeBO
    (.blatt pool_frei)
    (.blatt pool_bew))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in Niederösterreich" id poolBaum

def pv_frei : Kasten := ⟨"pv-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LNO40085455", linkNOeBO⟩
def pv_vereinf : Kasten := ⟨"pv-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\nsie da ist.\nBaubeginn vorher\nmelden.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LNO40085453", linkNOeBO⟩
/-- Solaranlage (Photovoltaik) in Niederösterreich. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Sicher keine Schutzzone, kein\ngeschützter Altort und keine\nBausperre?" (fun a => a 0) "LNO40085455" linkNOeBO
    (nurJa "pv1" "Wird die Anlage auf einem\nGebäude oder Bauwerk montiert?" (fun a => a 1) "LNO40085455" linkNOeBO
      (.blatt pv_frei)
      (nurJa "pv2" "Höchstens 100 kW Leistung?" (fun a => a 2) "LNO40085455" linkNOeBO
        (.blatt pv_frei)
        (nurJa "pv3" "Liegt das Grundstück sicher\nnicht im Grünland?" (fun a => a 3) "LNO40085455" linkNOeBO
          (.blatt pv_frei)
          (.blatt pv_vereinf))))
    (nurJa "pv4" "Ist die Anlage von\nöffentlichen Orten sicher\nnicht zu sehen?" (fun a => a 4) "LNO40085455" linkNOeBO
      (nurJa "pv1" "Wird die Anlage auf einem\nGebäude oder Bauwerk montiert?" (fun a => a 1) "LNO40085455" linkNOeBO
        (.blatt pv_frei)
        (nurJa "pv2" "Höchstens 100 kW Leistung?" (fun a => a 2) "LNO40085455" linkNOeBO
          (.blatt pv_frei)
          (nurJa "pv3" "Liegt das Grundstück sicher\nnicht im Grünland?" (fun a => a 3) "LNO40085455" linkNOeBO
            (.blatt pv_frei)
            (.blatt pv_vereinf))))
      (.blatt pv_vereinf)))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Niederösterreich" id pvBaum

def cp_bew : Kasten := ⟨"cp-bew", "Baubewilligung nötig,\nvielleicht im\nvereinfachten\nVerfahren. Erst\nbeginnen, wenn sie\nda ist.\nBaubeginn vorher\nmelden.", .ende, "LNO40085453", linkNOeBO⟩
def cp_bew2 : Kasten := ⟨"cp-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie da ist, am besten\nrechtskräftig.\nBaubeginn vorher\nmelden.", .ende, "LNO40085452", linkNOeBO⟩
/-- Carport in Niederösterreich. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Überbaute Fläche höchstens\n50 m² und Höhe höchstens 3 m?" (fun a => a 0) "LNO40085455" linkNOeBO
    (.blatt cp_bew)
    (.blatt cp_bew2))
def cpDiagramm : Diagramm := zeichnen "Carport in Niederösterreich" id cpBaum

def zn_vereinf : Kasten := ⟨"zn-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\nsie da ist.\nBaubeginn vorher\nmelden.", .ende, "LNO40085453", linkNOeBO⟩
def zn_bew : Kasten := ⟨"zn-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie da ist, am besten\nrechtskräftig.\nBaubeginn vorher\nmelden.", .ende, "LNO40085452", linkNOeBO⟩
def zn_bew2 : Kasten := ⟨"zn-bew2", "Baubewilligung nötig,\nvielleicht im\nvereinfachten\nVerfahren. Erst\nbeginnen, wenn sie\nda ist.\nBaubeginn vorher\nmelden.", .ende, "LNO40085453", linkNOeBO⟩
/-- Zaun oder Mauer in Niederösterreich. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 0) "LNO40085455" linkNOeBO
    (nurJa "zn1" "Höhe höchstens 3 m?" (fun a => a 1) "LNO40085455" linkNOeBO
      (.blatt zn_vereinf)
      (.blatt zn_bew))
    (.blatt zn_bew2))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Niederösterreich" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, NOeBO.verfahren, NOeBO.gartenhuetteFrei, NOeBO.pvOrtsbild, NOeBO.pvGruenlandGross, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem noe_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = true) (H1 : f ≤ qm 10) (H2 : h ≤ meter 3) (H3 : l.schutzzone = false) (H4 : l.vordererBauwich = false) (H5 : (l.widmung != .baulandSondergebiet) = true) (H7 : l.erleichterungSchonGenutzt = false) :
    auswerten a ghBaum = gh_frei ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5, H7]

theorem noe_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = false) (H1 : f ≤ qm 10) (H2 : h ≤ meter 3) (H3 : l.schutzzone = false) (H4 : l.vordererBauwich = false) (H5 : (l.widmung != .baulandSondergebiet) = true) (H7 : l.erleichterungSchonGenutzt = true) :
    auswerten a ghBaum = gh_vereinf ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5, H7]

theorem noe_gh_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = false) :
    auswerten a ghBaum = gh_vereinf := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6]

theorem noe_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H1 : f ≤ qm 10) (H2 : h ≤ meter 3) (H3 : l.schutzzone = false) (H4 : l.vordererBauwich = false) (H5 : l.widmung = .baulandSondergebiet) :
    auswerten a ghBaum = gh_vereinf ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem noe_gh_weg5 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H1 : f ≤ qm 10) (H2 : h ≤ meter 3) (H3 : l.schutzzone = false) (H4 : l.vordererBauwich = true) :
    auswerten a ghBaum = gh_vereinf ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H1, H2, H3, H4]

theorem noe_gh_weg6 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H1 : f ≤ qm 10) (H2 : h ≤ meter 3) (H3 : l.schutzzone = true) :
    auswerten a ghBaum = gh_vereinf ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2, H3]

theorem noe_gh_weg7 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H1 : f ≤ qm 10) (H2 : ¬ h ≤ meter 3) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligung ∧ start .niederoesterreich .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem noe_gh_weg8 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : ¬ f ≤ qm 10) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .niederoesterreich (.gartenhaus f h s d) l = some .bewilligung ∧ start .niederoesterreich .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H1]

theorem noe_gh_weg9 (a : Antworten) (h0 : a 0 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0]

theorem noe_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (H0 : vol ≤ kubikmeter 50) :
    auswerten a poolBaum = pool_frei ∧
      verfahren .niederoesterreich (.schwimmbecken vol w t u) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0], ?_, by decide⟩
  modell [H0]

theorem noe_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = false) (H0 : ¬ vol ≤ kubikmeter 50) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .niederoesterreich (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .niederoesterreich .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0], ?_, by decide⟩
  modell [H0]

theorem noe_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (H0 : l.schutzzone = false ∧ l.bausperre = false) (H1 : p.aufBauwerk = true) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem noe_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 2 = true) (H0 : l.schutzzone = false ∧ l.bausperre = false) (H1 : p.aufBauwerk = false) (H2 : p.leistung ≤ kilowatt 100) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem noe_pv_weg3 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 2 = false) (h3 : a 3 = true) (H0 : l.schutzzone = false ∧ l.bausperre = false) (H1 : p.aufBauwerk = false) (H2 : kilowatt 100 < p.leistung) (H3 : (l.widmung == .gruenland) = false) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem noe_pv_weg4 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 2 = false) (h3 : a 3 = false) (H0 : l.schutzzone = false ∧ l.bausperre = false) (H1 : p.aufBauwerk = false) (H2 : kilowatt 100 < p.leistung) (H3 : l.widmung = .gruenland) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem noe_pv_weg5 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 4 = true) (h2 : a 1 = true) (H0 : (l.schutzzone || l.bausperre) = true) (H1 : l.einsehbar = false) (H2 : p.aufBauwerk = true) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem noe_pv_weg6 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 4 = true) (h2 : a 1 = false) (h3 : a 2 = true) (H0 : (l.schutzzone || l.bausperre) = true) (H1 : l.einsehbar = false) (H2 : p.aufBauwerk = false) (H3 : p.leistung ≤ kilowatt 100) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem noe_pv_weg7 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 4 = true) (h2 : a 1 = false) (h3 : a 2 = false) (h4 : a 3 = true) (H0 : (l.schutzzone || l.bausperre) = true) (H1 : l.einsehbar = false) (H2 : p.aufBauwerk = false) (H3 : kilowatt 100 < p.leistung) (H4 : (l.widmung == .gruenland) = false) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .frei ∧ start .niederoesterreich .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4]

theorem noe_pv_weg8 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 4 = true) (h2 : a 1 = false) (h3 : a 2 = false) (h4 : a 3 = false) (H0 : (l.schutzzone || l.bausperre) = true) (H1 : l.einsehbar = false) (H2 : p.aufBauwerk = false) (H3 : kilowatt 100 < p.leistung) (H4 : l.widmung = .gruenland) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4]

theorem noe_pv_weg9 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (h1 : a 4 = false) (H0 : (l.schutzzone || l.bausperre) = true) (H1 : l.einsehbar = true) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .niederoesterreich (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem noe_cp_weg1 (a : Antworten) (h0 : a 0 = true) :
    auswerten a cpBaum = cp_bew := by
  simp [cpBaum, nurJa, auswerten, h0]

theorem noe_cp_weg2 (a : Antworten) (h0 : a 0 = false) :
    auswerten a cpBaum = cp_bew2 := by
  simp [cpBaum, nurJa, auswerten, h0]

theorem noe_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (H1 : h ≤ meter 3) :
    auswerten a znBaum = zn_vereinf ∧
      verfahren .niederoesterreich (.einfriedung h sk m) l = some .bewilligungVereinfacht ∧ start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H1]

theorem noe_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : ¬ h ≤ meter 3) :
    auswerten a znBaum = zn_bew ∧
      verfahren .niederoesterreich (.einfriedung h sk m) l = some .bewilligung ∧ start .niederoesterreich .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H1]

theorem noe_zn_weg3 (a : Antworten) (h0 : a 0 = false) :
    auswerten a znBaum = zn_bew2 := by
  simp [znBaum, nurJa, auswerten, h0]

/-! ## Das Bild -/

theorem noe_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem noe_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem noe_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem noe_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem noe_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammNiederoesterreich
