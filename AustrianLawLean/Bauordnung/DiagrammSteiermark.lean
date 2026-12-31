import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in der Steiermark eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `StmkBauG.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 19, 20, 21 Stmk. BauG (`LST40035774`, `LST40035775`, `LST40035841`), §§ 29, 33; § 4 Z 47 BauG (`LST40035829`); Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `StmkBauG.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Steiermark (5 Vorhaben, mit Baubeginn) | `stmk_wohlgeformt`, `stmk_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammSteiermark

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkStmkBauG : String := docs `AustrianLawLean.StmkBauG.Querschnitt `AustrianLawLean.StmkBauG.verfahren

def gh_mit : Kasten := ⟨"gh-mit", "Zuerst schriftlich der\nGemeinde mitteilen\n(Lage, Beschreibung),\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LST40035841", linkStmkBauG⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def gh_vereinf : Kasten := ⟨"gh-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\ndie Bewilligung\nrechtskräftig ist.", .ende, "LST40035775", linkStmkBauG⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LST40035774", linkStmkBauG⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def gh_bew2 : Kasten := ⟨"gh-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nZum Wohnen gilt die\nAusnahme nicht.", .ende, "LST40035774", linkStmkBauG⟩
/-- Gartenhaus in der Steiermark. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LST40035841" linkStmkBauG
    (nurJa "gh1" "Nicht zum Wohnen oder\nSchlafen?" (fun a => a 1) "LST40035841" linkStmkBauG
      (nurJa "gh2" "Ohne Sauna und Ofen?" (fun a => a 2) "LST40035841" linkStmkBauG
        (nurJa "gh3" "Bebaute Fläche höchstens\n40 m²?" (fun a => a 3) "LST40035841" linkStmkBauG
          (nurJa "gh9" "Nur ein Geschoß zu ebener\nErde, Raum höchstens 3 m hoch?" (fun a => a 9) "LST40035841" linkStmkBauG
            (nurJa "gh4" "Höhe (First) höchstens 5 m?" (fun a => a 4) "LST40035841" linkStmkBauG
              (nurJa "gh5" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 5) "LST40035841" linkStmkBauG
                (nurJa "gh6" "Alle Nebengebäude zusammen\nhöchstens 40 m²?" (fun a => a 6) "LST40035841" linkStmkBauG
                  (nurJa "gh7" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 7) "LST40035841" linkStmkBauG
                    (.blatt gh_mit)
                    (.blatt gh_offen))
                  (.blatt gh_vereinf))
                (.blatt gh_vereinf))
              (nurJa "gh8" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 8) "LST40035841" linkStmkBauG
                (.blatt gh_offen)
                (.blatt gh_bew)))
            (nurJa "gh10" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 10) "LST40035841" linkStmkBauG
              (.blatt gh_offen)
              (.blatt gh_bew)))
          (.blatt gh_bew))
        (.blatt gh_offen2))
      (.blatt gh_bew2))
    (.blatt gh_offen))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in der Steiermark" id ghBaum

def pool_mit : Kasten := ⟨"pool-mit", "Zuerst schriftlich der\nGemeinde mitteilen\n(Lage, Beschreibung),\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LST40035841", linkStmkBauG⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def pool_bew : Kasten := ⟨"pool-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LST40035774", linkStmkBauG⟩
/-- Schwimmbecken in der Steiermark. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LST40035841" linkStmkBauG
    (nurJa "pool1" "Rauminhalt höchstens 100 m³?" (fun a => a 1) "LST40035841" linkStmkBauG
      (nurJa "pool2" "Alle Becken zusammen höchstens\n100 m³ Rauminhalt?" (fun a => a 2) "LST40035841" linkStmkBauG
        (nurJa "pool3" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 3) "LST40035841" linkStmkBauG
          (.blatt pool_mit)
          (.blatt pool_offen))
        (.blatt pool_bew))
      (.blatt pool_bew))
    (.blatt pool_offen))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in der Steiermark" id poolBaum

def pv_mit : Kasten := ⟨"pv-mit", "Zuerst schriftlich der\nGemeinde mitteilen\n(Lage, Beschreibung),\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LST40035841", linkStmkBauG⟩
def pv_offen : Kasten := ⟨"pv-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def pv_vereinf : Kasten := ⟨"pv-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\ndie Bewilligung\nrechtskräftig ist.", .ende, "LST40035775", linkStmkBauG⟩
def pv_bew : Kasten := ⟨"pv-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.", .ende, "LST40035774", linkStmkBauG⟩
/-- Solaranlage (Photovoltaik) in der Steiermark. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LST40035841" linkStmkBauG
    (nurJa "pv1" "Wird die Anlage auf Dach oder\nFassade montiert?" (fun a => a 1) "LST40035841" linkStmkBauG
      (nurJa "pv2" "Höhe der Anlage höchstens\n3,50 m?" (fun a => a 2) "LST40035841" linkStmkBauG
        (nurJa "pv3" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 3) "LST40035841" linkStmkBauG
          (.blatt pv_mit)
          (.blatt pv_offen))
        (.blatt pv_vereinf))
      (nurJa "pv4" "Höchstens 500 kW Leistung?" (fun a => a 4) "LST40035841" linkStmkBauG
        (nurJa "pv5" "Höchstens 100 kW Leistung?" (fun a => a 5) "LST40035841" linkStmkBauG
          (nurJa "pv6" "Höhe der Anlage höchstens\n3,50 m?" (fun a => a 6) "LST40035841" linkStmkBauG
            (nurJa "pv3" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 3) "LST40035841" linkStmkBauG
              (.blatt pv_mit)
              (.blatt pv_offen))
            (.blatt pv_vereinf))
          (.blatt pv_vereinf))
        (.blatt pv_bew)))
    (.blatt pv_offen))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in der Steiermark" id pvBaum

def cp_mit : Kasten := ⟨"cp-mit", "Zuerst schriftlich der\nGemeinde mitteilen\n(Lage, Beschreibung),\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LST40035841", linkStmkBauG⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def cp_vereinf : Kasten := ⟨"cp-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\ndie Bewilligung\nrechtskräftig ist.\nBis 250 m² Stellplätze;\ndarüber Bauamt fragen.", .ende, "LST40035775", linkStmkBauG⟩
def cp_mit2 : Kasten := ⟨"cp-mit2", "Mitteilung an die\nGemeinde, mit Plänen\nund Bestätigung eines\nPlanverfassers. Dann\nbeginnen; niemand\nprüft vorab.", .ende, "LST40035841", linkStmkBauG⟩
def cp_offen2 : Kasten := ⟨"cp-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def cp_vereinf2 : Kasten := ⟨"cp-vereinf2", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\ndie Bewilligung\nrechtskräftig ist.\nBis 250 m²; darüber\nBauamt fragen.", .ende, "LST40035775", linkStmkBauG⟩
/-- Carport in der Steiermark. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LST40035841" linkStmkBauG
    (nurJa "cp1" "Keine Wände, die daraus ein\nGebäude machen?" (fun a => a 1) "LST40035841" linkStmkBauG
      (nurJa "cp2" "Überdachte Fläche höchstens\n40 m²?" (fun a => a 2) "LST40035841" linkStmkBauG
        (nurJa "cp3" "Alle Flugdächer zusammen\nhöchstens 40 m²?" (fun a => a 3) "LST40035841" linkStmkBauG
          (nurJa "cp7" "Alle Stellplätze zusammen\nhöchstens 40 m²?" (fun a => a 7) "LST40035841" linkStmkBauG
            (nurJa "cp4" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 4) "LST40035841" linkStmkBauG
              (.blatt cp_mit)
              (.blatt cp_offen))
            (.blatt cp_vereinf))
          (.blatt cp_vereinf))
        (.blatt cp_vereinf))
      (nurJa "cp5" "Garage: alle Garagen zusammen\nhöchstens 40 m² bebaute\nFläche?" (fun a => a 5) "LST40035841" linkStmkBauG
        (nurJa "cp6" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 6) "LST40035841" linkStmkBauG
          (.blatt cp_mit2)
          (.blatt cp_offen2))
        (.blatt cp_vereinf2)))
    (.blatt cp_offen))
def cpDiagramm : Diagramm := zeichnen "Carport in der Steiermark" id cpBaum

def zn_mit : Kasten := ⟨"zn-mit", "Zuerst schriftlich der\nGemeinde mitteilen\n(Lage, Beschreibung),\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LST40035841", linkStmkBauG⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
def zn_vereinf : Kasten := ⟨"zn-vereinf", "Bewilligung im\nvereinfachten\nVerfahren.\nErst beginnen, wenn\ndie Bewilligung\nrechtskräftig ist.", .ende, "LST40035775", linkStmkBauG⟩
def zn_offen2 : Kasten := ⟨"zn-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LST40035841", linkStmkBauG⟩
/-- Zaun oder Mauer in der Steiermark. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LST40035841" linkStmkBauG
    (nurJa "zn1" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 1) "LST40035841" linkStmkBauG
      (nurJa "zn2" "Höhe höchstens 1,50 m?" (fun a => a 2) "LST40035841" linkStmkBauG
        (nurJa "zn3" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 3) "LST40035841" linkStmkBauG
          (.blatt zn_mit)
          (.blatt zn_offen))
        (.blatt zn_vereinf))
      (nurJa "zn4" "Sichtbar höchstens 50 cm über\ndem Gelände, ein Zaun darauf\nhöchstens 1,50 m?" (fun a => a 4) "LST40035841" linkStmkBauG
        (nurJa "zn5" "Halten Sie sicher alle\nAbstände zu Grenzen und\nGebäuden ein?" (fun a => a 5) "LST40035841" linkStmkBauG
          (.blatt zn_mit)
          (.blatt zn_offen2))
        (.blatt zn_vereinf)))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in der Steiermark" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, StmkBauG.verfahren, StmkBauG.meldung, StmkBauG.hoeheUngeklaert, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem stmk_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = true) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (_H4 : h ≤ 500) (H8 : StmkBauG.nebengebaeudeMasse h l = true) (H5 : l.widmung.istBauland = true) (H7 : l.abstandsflaechenEingehalten = true) :
    auswerten a ghBaum = gh_mit ∧
      verfahren .steiermark (.gartenhaus f h s d) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7, h9], ?_, by decide⟩
  modell [H0, H3, H5, H7, H8]

theorem stmk_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = true) (h7 : a 7 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (_H4 : h ≤ 500) (H8 : StmkBauG.nebengebaeudeMasse h l = true) (H5 : l.widmung.istBauland = true) (H7 : l.abstandsflaechenEingehalten = false) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .steiermark (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h7, h9], ?_⟩
  modell [H0, H3, H5, H7, H8]

theorem stmk_gh_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = true) (h5 : a 5 = true) (h6 : a 6 = false) :
    auswerten a ghBaum = gh_vereinf := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h6, h9]

theorem stmk_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (_H4 : h ≤ 500) (H8 : StmkBauG.nebengebaeudeMasse h l = true) (H5 : l.widmung.istBauland = false) :
    auswerten a ghBaum = gh_vereinf ∧
      verfahren .steiermark (.gartenhaus f h s d) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h9], ?_, by decide⟩
  modell [H0, H3, H5, H8]

theorem stmk_gh_weg5 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = false) (h5 : a 8 = true) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (_H4 : 500 < h) (H8 : StmkBauG.nebengebaeudeMasse h l = false) (H5 : l.widmung.istBauland = true) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .steiermark (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h9], ?_⟩
  modell [H0, H3, H5, H8]

theorem stmk_gh_weg6 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = true) (h4 : a 4 = false) (h5 : a 8 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (_H4 : 500 < h) (H8 : StmkBauG.nebengebaeudeMasse h l = false) (H5 : l.widmung.istBauland = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .steiermark (.gartenhaus f h s d) l = some .bewilligung ∧ start .steiermark .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5, h9], ?_, by decide⟩
  modell [H0, H3, H5, H8]

theorem stmk_gh_weg7 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H3 : ¬ f ≤ qm 40) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .steiermark (.gartenhaus f h s d) l = some .bewilligung ∧ start .steiermark .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H3]

theorem stmk_gh_weg8 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a ghBaum = gh_offen2 := by
  simp [ghBaum, nurJa, auswerten, h0, h1, h2]

theorem stmk_gh_weg9 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a ghBaum = gh_bew2 := by
  simp [ghBaum, nurJa, auswerten, h0, h1]

theorem stmk_gh_weg10 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .steiermark (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem stmk_gh_weg11 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = false) (h10 : a 10 = true) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (H5 : l.widmung.istBauland = true) (H8 : StmkBauG.nebengebaeudeMasse h l = false) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .steiermark (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h9, h10], ?_⟩
  modell [H0, H3, H5, H8]

theorem stmk_gh_weg12 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h9 : a 9 = false) (h10 : a 10 = false) (H0 : l.schutzzone = false) (H3 : f ≤ qm 40) (H5 : l.widmung.istBauland = false) (H8 : StmkBauG.nebengebaeudeMasse h l = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .steiermark (.gartenhaus f h s d) l = some .bewilligung ∧ start .steiermark .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h9, h10], ?_, by decide⟩
  modell [H0, H3, H5, H8]

theorem stmk_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H1 : vol ≤ kubikmeter 100) (H3 : l.abstandsflaechenEingehalten = true) :
    auswerten a poolBaum = pool_mit ∧
      verfahren .steiermark (.schwimmbecken vol w t u) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H3]

theorem stmk_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : vol ≤ kubikmeter 100) (H3 : l.abstandsflaechenEingehalten = false) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .steiermark (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H1, H3]

theorem stmk_pool_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) :
    auswerten a poolBaum = pool_bew := by
  simp [poolBaum, nurJa, auswerten, h0, h1, h2]

theorem stmk_pool_weg4 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : ¬ vol ≤ kubikmeter 100) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .steiermark (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .steiermark .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem stmk_pool_weg5 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .steiermark (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem stmk_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = true) (H2 : p.hoehe ≤ 350) (H3 : l.abstandsflaechenEingehalten = true) :
    auswerten a pvAlt = pv_mit ∧
      verfahren .steiermark (.photovoltaik p) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem stmk_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = true) (H2 : p.hoehe ≤ 350) (H3 : l.abstandsflaechenEingehalten = false) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .steiermark (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H1, H2, H3]

theorem stmk_pv_weg3 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = true) (H2 : 350 < p.hoehe) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .steiermark (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem stmk_pv_weg4 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = true) (h4 : a 6 = true) (h5 : a 3 = true) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = false) (H2 : p.leistung ≤ kilowatt 500) (H3 : p.leistung ≤ kilowatt 100) (H4 : p.hoehe ≤ 350) (H5 : l.abstandsflaechenEingehalten = true) :
    auswerten a pvAlt = pv_mit ∧
      verfahren .steiermark (.photovoltaik p) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4, H5]

theorem stmk_pv_weg5 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = true) (h4 : a 6 = true) (h5 : a 3 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = false) (H2 : p.leistung ≤ kilowatt 500) (H3 : p.leistung ≤ kilowatt 100) (H4 : p.hoehe ≤ 350) (H5 : l.abstandsflaechenEingehalten = false) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .steiermark (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_⟩
  modell [H0, H1, H2, H3, H4, H5]

theorem stmk_pv_weg6 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = true) (h4 : a 6 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = false) (H2 : p.leistung ≤ kilowatt 500) (_H3 : p.leistung ≤ kilowatt 100) (H4 : 350 < p.hoehe) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .steiermark (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H4]

theorem stmk_pv_weg7 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = false) (H2 : p.leistung ≤ kilowatt 500) (H3 : kilowatt 100 < p.leistung) :
    auswerten a pvAlt = pv_vereinf ∧
      verfahren .steiermark (.photovoltaik p) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem stmk_pv_weg8 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = false) (H0 : l.schutzzone = false) (H1 : p.aufBauwerk = false) (H2 : kilowatt 500 < p.leistung) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .steiermark (.photovoltaik p) l = some .bewilligung ∧ start .steiermark .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem stmk_pv_weg9 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a pvAlt = pv_offen ∧
      verfahren .steiermark (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem stmk_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h7 : a 7 = true) (h4 : a 4 = true) (H0 : l.schutzzone = false) (H2 : f ≤ qm 40) (H3 : l.abstellflaechenGesamt ≤ qm 40) (H4 : l.abstandsflaechenEingehalten = true) :
    auswerten a cpBaum = cp_mit ∧
      verfahren .steiermark (.carport f h) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h7], ?_, by decide⟩
  modell [H0, H2, H4, H3]

theorem stmk_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h7 : a 7 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 40) (H3 : l.abstellflaechenGesamt ≤ qm 40) (H4 : l.abstandsflaechenEingehalten = false) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .steiermark (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h7], ?_⟩
  modell [H0, H2, H4, H3]

theorem stmk_cp_weg9 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h7 : a 7 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 40) (H3 : qm 40 < l.abstellflaechenGesamt) (H4 : l.abstellflaechenGesamt ≤ qm 250) :
    auswerten a cpBaum = cp_vereinf ∧
      verfahren .steiermark (.carport f h) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h7], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem stmk_cp_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) :
    auswerten a cpBaum = cp_vereinf := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem stmk_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : ¬ f ≤ qm 40) (H3 : l.abstellflaechenGesamt ≤ qm 250) :
    auswerten a cpBaum = cp_vereinf ∧
      verfahren .steiermark (.carport f h) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2, H3]

theorem stmk_cp_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = true) (h3 : a 6 = true) :
    auswerten a cpBaum = cp_mit2 := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem stmk_cp_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = true) (h3 : a 6 = false) :
    auswerten a cpBaum = cp_offen2 := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem stmk_cp_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = false) :
    auswerten a cpBaum = cp_vereinf2 := by
  simp [cpBaum, nurJa, auswerten, h0, h1, h2]

theorem stmk_cp_weg8 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .steiermark (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem stmk_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H2 : h ≤ 150) (H3 : l.abstandsflaechenEingehalten = true) :
    auswerten a znBaum = zn_mit ∧
      verfahren .steiermark (.einfriedung h sk m) l = some .mitteilung ∧ start .steiermark .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem stmk_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : h ≤ 150) (H3 : l.abstandsflaechenEingehalten = false) :
    auswerten a znBaum = zn_offen ∧
      verfahren .steiermark (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H2, H3]

theorem stmk_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : ¬ h ≤ 150) :
    auswerten a znBaum = zn_vereinf ∧
      verfahren .steiermark (.einfriedung h sk m) l = some .bewilligungVereinfacht ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2]

theorem stmk_zn_weg4 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = true) :
    auswerten a znBaum = zn_mit := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem stmk_zn_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) (h3 : a 5 = false) :
    auswerten a znBaum = zn_offen2 := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem stmk_zn_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = false) :
    auswerten a znBaum = zn_vereinf := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2]

theorem stmk_zn_weg7 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .steiermark (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem stmk_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem stmk_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem stmk_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem stmk_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem stmk_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammSteiermark
