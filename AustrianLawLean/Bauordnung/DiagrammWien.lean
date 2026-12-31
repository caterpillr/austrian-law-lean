import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Wien eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `WrBO.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 60, 62, 62a BO für Wien (`LWI40016441`, `LWI40018195`, `LWI40018196`), § 72 BO; Wiener Elektrizitätswirtschaftsgesetz 2005 §§ 5, 6, 6a (`LWI40018281`, `LWI40017149`, `LWI40017150`); § 70a BO (`LWI40016447`); Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `WrBO.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Wien (5 Vorhaben, mit Baubeginn) | `wien_wohlgeformt`, `wien_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammWien

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkWrBO : String := docs `AustrianLawLean.WrBO.Querschnitt `AustrianLawLean.WrBO.verfahren

def gh_frei : Kasten := ⟨"gh-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LWI40018196", linkWrBO⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.", .ende, "LWI40016441", linkWrBO⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nDie Ausnahme gilt\nvielleicht nicht:\nerst die MA 37\nfragen.", .ende, "LWI40018196", linkWrBO⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen, erst\ndie MA 37 fragen.", .ende, "LWI40018196", linkWrBO⟩
/-- Gartenhaus in Wien. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 0) "LWI40018196" linkWrBO
    (nurJa "gh1" "Nur für Geräte, Holz oder zum\nSitzen (nicht zum Wohnen oder\nSchlafen, ohne Sauna und\nOfen)?" (fun a => a 1) "LWI40018196" linkWrBO
      (nurJa "gh2" "Steht es in der Höhe des\numgebenden Geländes (nicht\nangehoben oder versenkt)?" (fun a => a 2) "LWI40018196" linkWrBO
        (nurJa "gh3" "Grundfläche höchstens 12 m²?" (fun a => a 3) "LWI40018196" linkWrBO
          (nurJa "gh4" "Höhe höchstens 2,50 m?" (fun a => a 4) "LWI40018196" linkWrBO
            (.blatt gh_frei)
            (.blatt gh_bew))
          (.blatt gh_bew))
        (.blatt gh_bew))
      (.blatt gh_offen))
    (.blatt gh_offen2))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Wien" id ghBaum

def pool_frei : Kasten := ⟨"pool-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LWI40018196", linkWrBO⟩
def pool_bew : Kasten := ⟨"pool-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.", .ende, "LWI40016441", linkWrBO⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndie MA 37 fragen.", .ende, "LWI40018196", linkWrBO⟩
def pool_offen2 : Kasten := ⟨"pool-offen2", "Offen: vielleicht\nkein Verfahren nötig.\nVorher das Bauamt\nfragen.", .ende, "LWI40018196", linkWrBO⟩
/-- Schwimmbecken in Wien. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Ist es ein fest eingebautes\nBecken (kein Planschbecken zum\nAbbauen)?" (fun a => a 0) "LWI40018196" linkWrBO
    (nurJa "pool1" "Liegt Ihr Grundstück im\nBauland (Flächenwidmungsplan)?" (fun a => a 1) "LWI40018196" linkWrBO
      (nurJa "pool2" "Liegt das Becken in der Höhe\ndes umgebenden Geländes?" (fun a => a 2) "LWI40018196" linkWrBO
        (nurJa "pool3" "Mindestens 3 m Abstand zu\njeder Nachbargrenze?" (fun a => a 3) "LWI40018196" linkWrBO
          (nurJa "pool4" "Höchstens 60 m³ Rauminhalt?" (fun a => a 4) "LWI40018196" linkWrBO
            (nurJa "pool5" "Oberer Rand höchstens 1,50 m\nüber dem Gelände?" (fun a => a 5) "LWI40018196" linkWrBO
              (.blatt pool_frei)
              (.blatt pool_bew))
            (.blatt pool_bew))
          (.blatt pool_bew))
        (.blatt pool_bew))
      (.blatt pool_offen))
    (.blatt pool_offen2))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in Wien" id poolBaum

def pv_frei : Kasten := ⟨"pv-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LWI40018196", linkWrBO⟩
def pv_frei2 : Kasten := ⟨"pv-frei2", "Keine Baubewilligung.\nAber zuerst beim\nElektrizitätsrecht\nanzeigen (Unterlagen\neiner Fachkraft).\nBauen, sobald sie\nvollständig vorliegen;\n8 Wochen lang kann die\nBehörde untersagen.", .ende, "LWI40017150", linkWrBO⟩
def pv_frei3 : Kasten := ⟨"pv-frei3", "Keine Baubewilligung.\nAber zuerst die\nGenehmigung nach dem\nElektrizitätsrecht.\nErst bauen, wenn sie\nda ist, am besten\nrechtskräftig.", .ende, "LWI40018281", linkWrBO⟩
def pv_frei4 : Kasten := ⟨"pv-frei4", "Keine Baubewilligung.\nErst die Genehmigung\nnach diesem\nAnlagenrecht.", .ende, "LWI40017149", linkWrBO⟩
def pv_bew : Kasten := ⟨"pv-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LWI40016441", linkWrBO⟩
/-- Solaranlage (Photovoltaik) in Wien. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Sicher kein Grünland-\nSchutzgebiet und keine\nBausperre?" (fun a => a 0) "LWI40018196" linkWrBO
    (nurJa "pv1" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 1) "LWI40018196" linkWrBO
      (nurJa "pv2" "Höchstens 15 kW Leistung?" (fun a => a 2) "LWI40018196" linkWrBO
        (.blatt pv_frei)
        (nurJa "pv3" "Braucht die Anlage nach dem\nElektrizitätsrecht eine\nAnzeige oder Genehmigung\n(Installateur fragen)?" (fun a => a 3) "LWI40018196" linkWrBO
          (nurJa "pv4" "Höchstens 50 kW Leistung?" (fun a => a 4) "LWI40018196" linkWrBO
            (.blatt pv_frei2)
            (.blatt pv_frei3))
          (nurJa "pv5" "Gilt Gewerbe-, Eisenbahn-,\nAbfall- oder ein ähnliches\nAnlagenrecht?" (fun a => a 5) "LWI40018196" linkWrBO
            (.blatt pv_frei4)
            (.blatt pv_bew))))
      (nurJa "pv6" "Braucht die Anlage nach dem\nElektrizitätsrecht eine\nAnzeige oder Genehmigung\n(Installateur fragen)?" (fun a => a 6) "LWI40018196" linkWrBO
        (nurJa "pv7" "Höchstens 50 kW Leistung?" (fun a => a 7) "LWI40018196" linkWrBO
          (.blatt pv_frei2)
          (.blatt pv_frei3))
        (.blatt pv_bew)))
    (.blatt pv_bew))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Wien" id pvBaum

def cp_frei : Kasten := ⟨"cp-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LWI40018196", linkWrBO⟩
def cp_bew : Kasten := ⟨"cp-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.", .ende, "LWI40016441", linkWrBO⟩
def cp_bew2 : Kasten := ⟨"cp-bew2", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.\nMehr Wände: Das ist\nkein Flugdach.", .ende, "LWI40016441", linkWrBO⟩
/-- Carport in Wien. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Höchstens die Hälfte des\nUmfangs mit Wänden\ngeschlossen?" (fun a => a 0) "LWI40018196" linkWrBO
    (nurJa "cp1" "Bebaute Fläche höchstens\n25 m²?" (fun a => a 1) "LWI40018196" linkWrBO
      (nurJa "cp2" "Höhe höchstens 2,50 m?" (fun a => a 2) "LWI40018196" linkWrBO
        (nurJa "cp3" "Ist die Fläche unmittelbar\nbebaubar (Bauamt,\nBebauungsplan)?" (fun a => a 3) "LWI40018196" linkWrBO
          (nurJa "cp4" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 4) "LWI40018196" linkWrBO
            (nurJa "cp5" "Sicher keine Bausperre?" (fun a => a 5) "LWI40018196" linkWrBO
              (.blatt cp_frei)
              (.blatt cp_bew))
            (.blatt cp_bew))
          (.blatt cp_bew))
        (.blatt cp_bew))
      (.blatt cp_bew))
    (.blatt cp_bew2))
def cpDiagramm : Diagramm := zeichnen "Carport in Wien" id cpBaum

def zn_frei : Kasten := ⟨"zn-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LWI40018196", linkWrBO⟩
def zn_bew : Kasten := ⟨"zn-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nMit Bauführer; Beginn\nvorher melden.", .ende, "LWI40016441", linkWrBO⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: vielleicht\nkein Verfahren nötig.\nVorher das Bauamt\nfragen.", .ende, "LWI40018196", linkWrBO⟩
def zn_offen2 : Kasten := ⟨"zn-offen2", "Offen: Noch nicht\nbeginnen.\nErst die MA 37 fragen.", .ende, "LWI40018196", linkWrBO⟩
/-- Zaun oder Mauer in Wien. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 0) "LWI40018196" linkWrBO
    (nurJa "zn1" "Feste Konstruktion (nicht bloß\nMaschendraht an lose\ngesteckten Stehern oder eine\nHecke)?" (fun a => a 1) "LWI40018196" linkWrBO
      (nurJa "zn2" "Nicht zur Straße, zum Friedhof\noder zu einer öffentlichen\nFläche hin?" (fun a => a 2) "LWI40018196" linkWrBO
        (nurJa "zn3" "Höhe höchstens 2,50 m?" (fun a => a 3) "LWI40018196" linkWrBO
          (.blatt zn_frei)
          (.blatt zn_bew))
        (.blatt zn_bew))
      (.blatt zn_offen))
    (nurJa "zn4" "Trockensteinmauer ohne Zaun\ndarauf, wegen des Hangs nötig,\nmindestens 1,5 m von der\nGrenze, höchstens 1 m hoch, ohne\nEinfluss auf Bauwerke?" (fun a => a 4) "LWI40018196" linkWrBO
      (.blatt zn_frei)
      (.blatt zn_offen2)))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Wien" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, WrBO.verfahren, WrBO.gartenhausFrei, WrBO.beckenFrei, WrBO.flugdachFrei, WrBO.einfriedungFrei, WrBO.pvBewilligungspflichtig, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem wien_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (H0 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : f ≤ qm 12) (H4 : h ≤ 250) :
    auswerten a ghBaum = gh_frei ∧
      verfahren .wien (.gartenhaus f h s d) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem wien_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : f ≤ qm 12) (H4 : ¬ h ≤ 250) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .wien (.gartenhaus f h s d) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem wien_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : ¬ f ≤ qm 12) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .wien (.gartenhaus f h s d) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem wien_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.widmung = .bauland) (H2 : l.gelaendegleich = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .wien (.gartenhaus f h s d) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2]

theorem wien_gh_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0, h1]

theorem wien_gh_weg6 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.widmung ≠ .bauland) :
    auswerten a ghBaum = gh_offen2 ∧
      verfahren .wien (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem wien_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (H1 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : meter 3 ≤ l.nachbarabstand) (H4 : vol ≤ kubikmeter 60) (H5 : u ≤ 150) :
    auswerten a poolBaum = pool_frei ∧
      verfahren .wien (.schwimmbecken vol w t u) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem wien_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H1 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : meter 3 ≤ l.nachbarabstand) (H4 : vol ≤ kubikmeter 60) (H5 : ¬ u ≤ 150) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .wien (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem wien_pool_weg3 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H1 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : meter 3 ≤ l.nachbarabstand) (H4 : ¬ vol ≤ kubikmeter 60) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .wien (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H1, H2, H3, H4]

theorem wien_pool_weg4 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H1 : l.widmung = .bauland) (H2 : l.gelaendegleich = true) (H3 : ¬ meter 3 ≤ l.nachbarabstand) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .wien (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2, H3]

theorem wien_pool_weg5 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H1 : l.widmung = .bauland) (H2 : l.gelaendegleich = false) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .wien (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem wien_pool_weg6 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : l.widmung ≠ .bauland) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .wien (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H1]

theorem wien_pool_weg7 (a : Antworten) (h0 : a 0 = false) :
    auswerten a poolBaum = pool_offen2 := by
  simp [poolBaum, nurJa, auswerten, h0]

theorem wien_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = false) (H2 : p.leistung ≤ kilowatt 15) :
    auswerten a pvAlt = pv_frei ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem wien_pv_weg2 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = true) (h4 : a 4 = true) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = false) (H2 : kilowatt 15 < p.leistung) (H3 : l.elektrizitaetsrecht = true) (_H4 : p.leistung ≤ kilowatt 50) :
    auswerten a pvAlt = pv_frei2 ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem wien_pv_weg3 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = false) (H2 : kilowatt 15 < p.leistung) (H3 : l.elektrizitaetsrecht = true) (_H4 : kilowatt 50 < p.leistung) :
    auswerten a pvAlt = pv_frei3 ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem wien_pv_weg4 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = false) (h4 : a 5 = true) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = false) (H2 : kilowatt 15 < p.leistung) (H3 : l.elektrizitaetsrecht = false) (H4 : l.sonstigesFachrecht = true) :
    auswerten a pvAlt = pv_frei4 ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4]

theorem wien_pv_weg5 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = false) (h4 : a 5 = false) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = false) (H2 : kilowatt 15 < p.leistung) (H3 : l.elektrizitaetsrecht = false) (H4 : l.sonstigesFachrecht = false) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .wien (.photovoltaik p) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H1, H2, H3, H4]

theorem wien_pv_weg6 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 6 = true) (h3 : a 7 = true) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = true) (H2 : l.elektrizitaetsrecht = true) (_H3 : p.leistung ≤ kilowatt 50) :
    auswerten a pvAlt = pv_frei2 ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2]

theorem wien_pv_weg7 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 6 = true) (h3 : a 7 = false) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = true) (H2 : l.elektrizitaetsrecht = true) (_H3 : kilowatt 50 < p.leistung) :
    auswerten a pvAlt = pv_frei3 ∧
      verfahren .wien (.photovoltaik p) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2]

theorem wien_pv_weg8 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 6 = false) (H0 : l.gruenlandSchutzgebiet = false ∧ l.bausperre = false) (H1 : l.schutzzone = true) (H2 : l.elektrizitaetsrecht = false) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .wien (.photovoltaik p) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem wien_pv_weg9 (a : Antworten) (p : Photovoltaik) (l : Lage) (h0 : a 0 = false) (H0 : (l.gruenlandSchutzgebiet || l.bausperre) = true) :
    auswerten a pvAlt = pv_bew ∧
      verfahren .wien (.photovoltaik p) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [pvAlt, nurJa, auswerten, h0], ?_, by decide⟩
  modell [H0]

theorem wien_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true) (H1 : f ≤ qm 25) (H2 : h ≤ 250) (H3 : l.unmittelbarBebaubar = true) (H4 : l.schutzzone = false) (H5 : l.bausperre = false) :
    auswerten a cpBaum = cp_frei ∧
      verfahren .wien (.carport f h) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem wien_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = false) (H1 : f ≤ qm 25) (H2 : h ≤ 250) (H3 : l.unmittelbarBebaubar = true) (H4 : l.schutzzone = false) (H5 : l.bausperre = true) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .wien (.carport f h) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4, h5], ?_, by decide⟩
  modell [H1, H2, H3, H4, H5]

theorem wien_cp_weg3 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H1 : f ≤ qm 25) (H2 : h ≤ 250) (H3 : l.unmittelbarBebaubar = true) (H4 : l.schutzzone = true) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .wien (.carport f h) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H1, H2, H3, H4]

theorem wien_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H1 : f ≤ qm 25) (H2 : h ≤ 250) (H3 : l.unmittelbarBebaubar = false) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .wien (.carport f h) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2, H3]

theorem wien_cp_weg5 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H1 : f ≤ qm 25) (H2 : ¬ h ≤ 250) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .wien (.carport f h) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H1, H2]

theorem wien_cp_weg6 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : ¬ f ≤ qm 25) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .wien (.carport f h) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H1]

theorem wien_cp_weg7 (a : Antworten) (h0 : a 0 = false) :
    auswerten a cpBaum = cp_bew2 := by
  simp [cpBaum, nurJa, auswerten, h0]

theorem wien_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H2 : l.gegenOeffentlicheFlaeche = false) (H3 : h ≤ 250) :
    auswerten a znBaum = zn_frei ∧
      verfahren .wien (.einfriedung h sk m) l = some .frei ∧ start .wien .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H2, H3]

theorem wien_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H2 : l.gegenOeffentlicheFlaeche = false) (H3 : ¬ h ≤ 250) :
    auswerten a znBaum = zn_bew ∧
      verfahren .wien (.einfriedung h sk m) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H2, H3]

theorem wien_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H2 : l.gegenOeffentlicheFlaeche = true) :
    auswerten a znBaum = zn_bew ∧
      verfahren .wien (.einfriedung h sk m) l = some .bewilligung ∧ start .wien .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H2]

theorem wien_zn_weg4 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a znBaum = zn_offen := by
  simp [znBaum, nurJa, auswerten, h0, h1]

theorem wien_zn_weg5 (a : Antworten) (h0 : a 0 = false) (h1 : a 4 = true) :
    auswerten a znBaum = zn_frei := by
  simp [znBaum, nurJa, auswerten, h0, h1]

theorem wien_zn_weg6 (a : Antworten) (h0 : a 0 = false) (h1 : a 4 = false) :
    auswerten a znBaum = zn_offen2 := by
  simp [znBaum, nurJa, auswerten, h0, h1]

/-! ## Das Bild -/

theorem wien_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem wien_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem wien_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem wien_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem wien_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammWien
