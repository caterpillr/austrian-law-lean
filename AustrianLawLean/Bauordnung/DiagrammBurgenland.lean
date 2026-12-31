import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich im Burgenland eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `BgldBauG.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: §§ 16, 17 Bgld. BauG (`LBG40020734`, `LBG40029791`), § 18; § 1 Abs 2 Z 7, 8 Bgld. BauG (`LBG40027879`); Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `BgldBauG.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Burgenland (5 Vorhaben, mit Baubeginn) | `bgld_wohlgeformt`, `bgld_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammBurgenland

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkBgldBauG : String := docs `AustrianLawLean.BgldBauG.Querschnitt `AustrianLawLean.BgldBauG.verfahren

def gh_mit : Kasten := ⟨"gh-mit", "Schriftliche\nMitteilung samt\nUnterlagen an die\nBaubehörde, mindestens\n14 Tage vor Baubeginn.\nNur wenn baupolizeiliche\nInteressen nicht\nwesentlich betroffen\nsind.", .ende, "LBG40020734", linkBgldBauG⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LBG40020734", linkBgldBauG⟩
/-- Gartenhaus im Burgenland. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LBG40020734" linkBgldBauG
    (nurJa "gh1" "Bauland oder Grünfläche-\nHausgärten?" (fun a => a 1) "LBG40020734" linkBgldBauG
      (nurJa "gh2" "Grundfläche aller Geschoße\nzusammen höchstens 20 m²?" (fun a => a 2) "LBG40020734" linkBgldBauG
        (nurJa "gh3" "Steht es frei (nicht an ein\nGebäude angebaut)?" (fun a => a 3) "LBG40020734" linkBgldBauG
          (.blatt gh_mit)
          (.blatt gh_offen))
        (.blatt gh_offen))
      (.blatt gh_offen))
    (.blatt gh_offen))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus im Burgenland" id ghBaum

def pool_mit : Kasten := ⟨"pool-mit", "Schriftliche\nMitteilung samt\nUnterlagen an die\nBaubehörde, mindestens\n14 Tage vor Baubeginn.\nNur wenn baupolizeiliche\nInteressen nicht\nwesentlich betroffen\nsind.", .ende, "LBG40020734", linkBgldBauG⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LBG40020734", linkBgldBauG⟩
/-- Schwimmbecken im Burgenland. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LBG40020734" linkBgldBauG
    (nurJa "pool1" "Im Durchschnitt höchstens\n1,80 m tief?" (fun a => a 1) "LBG40020734" linkBgldBauG
      (nurJa "pool2" "Höchstens 50 m² Wasserfläche?" (fun a => a 2) "LBG40020734" linkBgldBauG
        (.blatt pool_mit)
        (.blatt pool_offen))
      (.blatt pool_offen))
    (.blatt pool_offen))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken im Burgenland" id poolBaum

def pv_frei : Kasten := ⟨"pv-frei", "Kein Bauverfahren.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.", .ende, "LBG40027879", linkBgldBauG⟩
def pv_offen : Kasten := ⟨"pv-offen", "Kein Bauverfahren.\nAber die Genehmigung\nnach dem Elektrizitäts-\nwesengesetz, erst\ngenehmigen lassen,\ndann bauen.", .ende, "LBG40027879", linkBgldBauG⟩
def pv_offen2 : Kasten := ⟨"pv-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LBG40027879", linkBgldBauG⟩
/-- Solaranlage (Photovoltaik) im Burgenland. -/
def pvAlt : Baum Antworten Kasten :=
  (nurJa "pv0" "Höchstens 20 kW\nSpitzenleistung?" (fun a => a 0) "LBG40027879" linkBgldBauG
    (nurJa "pv1" "Auf einem Gebäude der\nGebäudeklasse 1, 2 oder 3\n(Planer fragen)?" (fun a => a 1) "LBG40027879" linkBgldBauG
      (nurJa "pv2" "Flach aufliegend oder\neingefügt oder höchstens 15\nGrad schräg gestellt,\nhöchstens 30 cm über der\nDachdeckung?" (fun a => a 2) "LBG40027879" linkBgldBauG
        (.blatt pv_frei)
        (nurJa "pv3" "Braucht die Anlage eine\nGenehmigung nach dem\nElektrizitätsgesetz\n(Installateur fragen)?" (fun a => a 3) "LBG40027879" linkBgldBauG
          (.blatt pv_offen)
          (.blatt pv_offen2)))
      (nurJa "pv4" "Braucht die Anlage eine\nGenehmigung nach dem\nElektrizitätsgesetz\n(Installateur fragen)?" (fun a => a 4) "LBG40027879" linkBgldBauG
        (.blatt pv_offen)
        (.blatt pv_offen2)))
    (nurJa "pv5" "Braucht die Anlage eine\nGenehmigung nach dem\nElektrizitätsgesetz\n(Installateur fragen)?" (fun a => a 5) "LBG40027879" linkBgldBauG
      (.blatt pv_offen)
      (.blatt pv_offen2)))
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) im Burgenland" id pvBaum

def cp_mit : Kasten := ⟨"cp-mit", "Schriftliche\nMitteilung samt\nUnterlagen an die\nBaubehörde, mindestens\n14 Tage vor Baubeginn.\nNur wenn baupolizeiliche\nInteressen nicht\nwesentlich betroffen\nsind.", .ende, "LBG40020734", linkBgldBauG⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LBG40020734", linkBgldBauG⟩
/-- Carport im Burgenland. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LBG40020734" linkBgldBauG
    (nurJa "cp1" "Bauland oder Grünfläche-\nHausgärten?" (fun a => a 1) "LBG40020734" linkBgldBauG
      (nurJa "cp2" "Grundfläche aller Geschoße\nzusammen höchstens 20 m²?" (fun a => a 2) "LBG40020734" linkBgldBauG
        (nurJa "cp3" "Steht es frei (nicht an ein\nGebäude angebaut)?" (fun a => a 3) "LBG40020734" linkBgldBauG
          (.blatt cp_mit)
          (.blatt cp_offen))
        (.blatt cp_offen))
      (.blatt cp_offen))
    (.blatt cp_offen))
def cpDiagramm : Diagramm := zeichnen "Carport im Burgenland" id cpBaum

def zn_mit : Kasten := ⟨"zn-mit", "Schriftliche\nMitteilung samt\nUnterlagen an die\nBaubehörde, mindestens\n14 Tage vor Baubeginn.\nNur wenn baupolizeiliche\nInteressen nicht\nwesentlich betroffen\nsind.", .ende, "LBG40020734", linkBgldBauG⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LBG40020734", linkBgldBauG⟩
def zn_offen2 : Kasten := ⟨"zn-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LBG40020734", linkBgldBauG⟩
/-- Zaun oder Mauer im Burgenland. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LBG40020734" linkBgldBauG
    (nurJa "zn1" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 1) "LBG40020734" linkBgldBauG
      (nurJa "zn2" "Höhe höchstens 2 m?" (fun a => a 2) "LBG40020734" linkBgldBauG
        (nurJa "zn3" "Gemauerter Sockel höchstens\n1 m hoch (auch: kein Sockel)?" (fun a => a 3) "LBG40020734" linkBgldBauG
          (.blatt zn_mit)
          (.blatt zn_offen))
        (.blatt zn_offen))
      (.blatt zn_offen2))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer im Burgenland" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, BgldBauG.verfahren, BgldBauG.mitteilungsfristTage, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem bgld_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : f ≤ qm 20) (H3 : l.angebaut = false) :
    auswerten a ghBaum = gh_mit ∧
      verfahren .burgenland (.gartenhaus f h s d) l = some .mitteilung ∧ start .burgenland .mitteilung = some (.tageNachMitteilung 14) := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem bgld_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : f ≤ qm 20) (H3 : l.angebaut = true) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .burgenland (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H1, H2, H3]

theorem bgld_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : ¬ f ≤ qm 20) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .burgenland (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H1, H2]

theorem bgld_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = false) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .burgenland (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H0, H1]

theorem bgld_gh_weg5 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .burgenland (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem bgld_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H1 : t ≤ 180) (H2 : w ≤ qm 50) :
    auswerten a poolBaum = pool_mit ∧
      verfahren .burgenland (.schwimmbecken vol w t u) l = some .mitteilung ∧ start .burgenland .mitteilung = some (.tageNachMitteilung 14) := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem bgld_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : t ≤ 180) (H2 : ¬ w ≤ qm 50) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .burgenland (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H1, H2]

theorem bgld_pool_weg3 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : ¬ t ≤ 180) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .burgenland (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H0, H1]

theorem bgld_pool_weg4 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .burgenland (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem bgld_pv_weg1 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) :
    auswerten a pvAlt = pv_frei := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2]

theorem bgld_pv_weg2 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = true) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3]

theorem bgld_pv_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 3 = false) :
    auswerten a pvAlt = pv_offen2 := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2, h3]

theorem bgld_pv_weg4 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = true) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2]

theorem bgld_pv_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 4 = false) :
    auswerten a pvAlt = pv_offen2 := by
  simp [pvAlt, nurJa, auswerten, h0, h1, h2]

theorem bgld_pv_weg6 (a : Antworten) (h0 : a 0 = false) (h1 : a 5 = true) :
    auswerten a pvAlt = pv_offen := by
  simp [pvAlt, nurJa, auswerten, h0, h1]

theorem bgld_pv_weg7 (a : Antworten) (h0 : a 0 = false) (h1 : a 5 = false) :
    auswerten a pvAlt = pv_offen2 := by
  simp [pvAlt, nurJa, auswerten, h0, h1]

theorem bgld_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : f ≤ qm 20) (H3 : l.angebaut = false) :
    auswerten a cpBaum = cp_mit ∧
      verfahren .burgenland (.carport f h) l = some .mitteilung ∧ start .burgenland .mitteilung = some (.tageNachMitteilung 14) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem bgld_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : f ≤ qm 20) (H3 : l.angebaut = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .burgenland (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H1, H2, H3]

theorem bgld_cp_weg3 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = true) (H2 : ¬ f ≤ qm 20) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .burgenland (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H1, H2]

theorem bgld_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : BgldBauG.widmungOk l.widmung = false) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .burgenland (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H0, H1]

theorem bgld_cp_weg5 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .burgenland (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem bgld_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H2 : h ≤ meter 2) (H3 : sk ≤ meter 1) :
    auswerten a znBaum = zn_mit ∧
      verfahren .burgenland (.einfriedung h sk m) l = some .mitteilung ∧ start .burgenland .mitteilung = some (.tageNachMitteilung 14) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem bgld_zn_weg5 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H3 : ¬ sk ≤ meter 1) :
    auswerten a znBaum = zn_offen ∧
      verfahren .burgenland (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H3]

theorem bgld_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : ¬ h ≤ meter 2) :
    auswerten a znBaum = zn_offen ∧
      verfahren .burgenland (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H2]

theorem bgld_zn_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a znBaum = zn_offen2 := by
  simp [znBaum, nurJa, auswerten, h0, h1]

theorem bgld_zn_weg4 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .burgenland (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem bgld_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem bgld_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem bgld_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem bgld_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem bgld_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammBurgenland
