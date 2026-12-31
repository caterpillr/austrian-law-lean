import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.EABG.Verfahren

/-!
# Entscheidungsbäume ‚Brauche ich in Kärnten eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Schwimmbecken, Solaranlage (Photovoltaik), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `KBO.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 31. Dezember 2026. Das Bild Photovoltaik berücksichtigt seit 31. Dezember 2026 LGBl. Nr. 96/2026: ab 2027 entscheidet nach § 2 Abs 4 K-BO das EABG (`EABG.Verfahren.verfahren`); Fragen 2 bis 5 betreffen Anlagen auf Gebäuden, die Freifläche führt zum Prüfkasten. Fundstellen: §§ 6, 7 K-BO 1996 (`LKT40015646`, `LKT40020954`), § 31; § 20 K-BO 1996 (`LKT40015783`); Fassungen wie in den beiden Modulen.

## Aufbau der Bilder

Jede Frage hat die Antworten ‚ja‘ und ‚nein oder weiß nicht‘. ‚Weiß nicht‘ geht denselben Weg wie ‚nein‘. Manchmal folgt darauf noch eine Frage, deren ‚ja‘ allein genügt (etwa für ‚Frei‘). Zu jedem Weg gibt es
einen Satz (`_wegN`). Er setzt bei ‚nein oder weiß nicht‘ die Tatsache als nicht erfüllt voraus; wer ‚weiß nicht‘ sagt, obwohl sie erfüllt ist, ist damit nicht bewiesen (das Bild ist dann eher strenger).
Vorfragen, die das Modell nicht kennt (Nutzung, Wohnhaus, Becken in einem Gebäude, Stützmauer, Wände, Erhaltungsgebot, Summen), führen bei ‚nein oder weiß nicht‘ aus dem Modell hinaus. Die Sätze solcher Wege sagen nur, welcher
Kasten erreicht wird. Alle anderen sagen: Unter den Voraussetzungen der gegebenen Antworten rechnet das Modell das Verfahren im Kasten und den Beginn. Der Beginn ist der nach der Bauordnung;
andere Gesetze (Elektrizitätsrecht) stehen nur im Kasten.

## Befunde

* Wo ein Weg im Modell liegt, stimmt der Kasten mit dem Modell überein (die Sätze `_wegN`); wo das Modell `none` sagt, steht ‚Offen‘ im Kasten.

## Zweifel

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `KBO.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Kärnten (5 Vorhaben, mit Baubeginn) | `ktn_wohlgeformt`, `ktn_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammKaernten

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkKBO : String := docs `AustrianLawLean.KBO.Querschnitt `AustrianLawLean.KBO.verfahren
def linkKBOAm : String := docs `AustrianLawLean.KBO.Querschnitt `AustrianLawLean.KBO.verfahrenAm
def linkEABG : String := docs `AustrianLawLean.EABG.Verfahren `AustrianLawLean.EABG.Verfahren.verfahren

def gh_mit : Kasten := ⟨"gh-mit", "Zuerst schriftlich der\nBaubehörde mitteilen,\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LKT40020954", linkKBO⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBeginn binnen einer\nWoche melden.", .ende, "LKT40015646", linkKBO⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LKT40020954", linkKBO⟩
/-- Gartenhaus in Kärnten. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LKT40020954" linkKBO
    (nurJa "gh1" "Grundfläche höchstens 25 m²?" (fun a => a 1) "LKT40020954" linkKBO
      (nurJa "gh2" "Höhe höchstens 3,50 m?" (fun a => a 2) "LKT40020954" linkKBO
        (.blatt gh_mit)
        (.blatt gh_bew))
      (.blatt gh_bew))
    (.blatt gh_offen))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Kärnten" id ghBaum

def pool_mit : Kasten := ⟨"pool-mit", "Zuerst schriftlich der\nBaubehörde mitteilen,\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LKT40020954", linkKBO⟩
def pool_bew : Kasten := ⟨"pool-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBeginn binnen einer\nWoche melden.", .ende, "LKT40015646", linkKBO⟩
def pool_offen : Kasten := ⟨"pool-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LKT40020954", linkKBO⟩
def pool_offen2 : Kasten := ⟨"pool-offen2", "Offen: vielleicht\nkein Verfahren nötig.\nVorher das Bauamt\nfragen.", .ende, "LKT40020954", linkKBO⟩
/-- Schwimmbecken in Kärnten. -/
def poolBaum : Baum Antworten Kasten :=
  (nurJa "pool0" "Ist es ein fest eingebautes\nBecken (kein Planschbecken zum\nAbbauen)?" (fun a => a 0) "LKT40020954" linkKBO
    (nurJa "pool1" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 1) "LKT40020954" linkKBO
      (nurJa "pool3" "Steht das Becken im Freien\n(nicht in einem Gebäude)?" (fun a => a 3) "LKT40020954" linkKBO
        (nurJa "pool2" "Höchstens 80 m³ Rauminhalt?" (fun a => a 2) "LKT40020954" linkKBO
          (.blatt pool_mit)
          (.blatt pool_bew))
        (.blatt pool_offen))
      (.blatt pool_offen))
    (.blatt pool_offen2))
def poolDiagramm : Diagramm := zeichnen "Schwimmbecken in Kärnten" id poolBaum

def pv_mit : Kasten := ⟨"pv-mit", "Zuerst schriftlich der\nBaubehörde mitteilen,\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.\nElektrizitätsrecht und\nNetzbetreiber extra\nprüfen.\nAuf freier Fläche auch\ndie Raumordnung.", .ende, "LKT40020954", linkKBOAm⟩
def pv_offen : Kasten := ⟨"pv-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LKT40020954", linkKBOAm⟩
def pv27_frei : Kasten := ⟨"pv27-frei", "Ab 2027 frei: keine\nGenehmigung, Anzeige oder\nMitteilung (EABG), auch\nnicht wegen der Schutzzone.\nNetzbetreiber und\nZustimmung der Eigentümer\nbleiben.", .ende, "NOR40278871", linkEABG⟩
def pv27_pruefen : Kasten := ⟨"pv27-pruefen", "Ab 2027: nicht sicher frei.\nVorher klären, ob das EABG\neine Anzeige oder\nGenehmigung verlangt.", .ende, "NOR40278923", linkEABG⟩
/-- Solaranlage (Photovoltaik) in Kärnten. -/
def pvBaum : Baum Antworten Kasten :=
  (nurJa "pv1" "Mitteilung und Bau\nnoch bis 31. Dezember\n2026?" (fun a => a 1) "LKT40020954" linkKBOAm
    (nurJa "pv0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LKT40020954" linkKBOAm
      (.blatt pv_mit)
      (.blatt pv_offen))
    (nurJa "pv2" "Auf oder an einem Gebäude oder\nBauwerk, das nicht vor allem der\nStromerzeugung dient?" (fun a => a 2) "NOR40278923" linkEABG
      (nurJa "pv3" "Sicher kein Denkmalschutz?" (fun a => a 3) "NOR40278923" linkEABG
        (nurJa "pv4" "Höchstens 100 m² Projektfläche oder\nsicher keine Flugplatz-\nSicherheitszone?" (fun a => a 4) "NOR40278923" linkEABG
          (nurJa "pv5" "Sicher keine erheblichen Folgen für\nMensch oder Umwelt, Anlage sicher,\nStand der Technik, Fachbetrieb?" (fun a => a 5) "NOR40278872" linkEABG
            (.blatt pv27_frei)
            (.blatt pv27_pruefen))
          (.blatt pv27_pruefen))
        (.blatt pv27_pruefen))
      (.blatt pv27_pruefen)))
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Kärnten" id pvBaum

def cp_mit : Kasten := ⟨"cp-mit", "Zuerst schriftlich der\nBaubehörde mitteilen,\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LKT40020954", linkKBO⟩
def cp_bew : Kasten := ⟨"cp-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBeginn binnen einer\nWoche melden.", .ende, "LKT40015646", linkKBO⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LKT40020954", linkKBO⟩
/-- Carport in Kärnten. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LKT40020954" linkKBO
    (nurJa "cp1" "Grundfläche höchstens 40 m²?" (fun a => a 1) "LKT40020954" linkKBO
      (nurJa "cp2" "Höhe höchstens 3,50 m?" (fun a => a 2) "LKT40020954" linkKBO
        (nurJa "cp3" "Hat das Wohngebäude noch\nkeinen überdachten Stellplatz?" (fun a => a 3) "LKT40020954" linkKBO
          (.blatt cp_mit)
          (.blatt cp_bew))
        (.blatt cp_bew))
      (.blatt cp_bew))
    (.blatt cp_offen))
def cpDiagramm : Diagramm := zeichnen "Carport in Kärnten" id cpBaum

def zn_mit : Kasten := ⟨"zn-mit", "Zuerst schriftlich der\nBaubehörde mitteilen,\ndann beginnen. Niemand\nprüft vorab; Abstände\nund Widmung gelten.", .ende, "LKT40020954", linkKBO⟩
def zn_bew : Kasten := ⟨"zn-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie rechtskräftig ist.\nBeginn binnen einer\nWoche melden.", .ende, "LKT40015646", linkKBO⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LKT40020954", linkKBO⟩
/-- Zaun oder Mauer in Kärnten. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LKT40020954" linkKBO
    (nurJa "zn1" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 1) "LKT40020954" linkKBO
      (nurJa "zn2" "Sicher keine Mauer oder\ngeschlossene Wand (Zaun in\nLeichtbauweise)?" (fun a => a 2) "LKT40020954" linkKBO
        (nurJa "zn3" "Sockel höchstens 50 cm hoch?" (fun a => a 3) "LKT40020954" linkKBO
          (nurJa "zn4" "Höhe höchstens 2 m?" (fun a => a 4) "LKT40020954" linkKBO
            (.blatt zn_mit)
            (.blatt zn_bew))
          (.blatt zn_offen))
        (.blatt zn_offen))
      (nurJa "zn5" "Höchstens 1 m hoch, mit\nleichtem Zaun darauf höchstens\n2,50 m?" (fun a => a 5) "LKT40020954" linkKBO
        (.blatt zn_mit)
        (.blatt zn_bew)))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Kärnten" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, KBO.verfahren, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem ktn_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H1 : f ≤ qm 25) (H2 : h ≤ 350) :
    auswerten a ghBaum = gh_mit ∧
      verfahren .kaernten (.gartenhaus f h s d) l = some .mitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem ktn_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : f ≤ qm 25) (H2 : ¬ h ≤ 350) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .kaernten (.gartenhaus f h s d) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem ktn_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : ¬ f ≤ qm 25) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .kaernten (.gartenhaus f h s d) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem ktn_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen ∧
      verfahren .kaernten (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ktn_pool_weg1 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h3 : a 3 = true) (h2 : a 2 = true) (H1 : l.schutzzone = false) (H2 : vol ≤ kubikmeter 80) :
    auswerten a poolBaum = pool_mit ∧
      verfahren .kaernten (.schwimmbecken vol w t u) l = some .mitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2]

theorem ktn_pool_weg2 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h3 : a 3 = true) (h2 : a 2 = false) (H1 : l.schutzzone = false) (H2 : ¬ vol ≤ kubikmeter 80) :
    auswerten a poolBaum = pool_bew ∧
      verfahren .kaernten (.schwimmbecken vol w t u) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H1, H2]

theorem ktn_pool_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = true) (h3 : a 3 = false) :
    auswerten a poolBaum = pool_offen := by
  simp [poolBaum, nurJa, auswerten, h0, h1, h3]

theorem ktn_pool_weg3 (a : Antworten) (vol w t u : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H1 : l.schutzzone = true) :
    auswerten a poolBaum = pool_offen ∧
      verfahren .kaernten (.schwimmbecken vol w t u) l = none := by
  refine ⟨by simp [poolBaum, nurJa, auswerten, h0, h1], ?_⟩
  modell [H1]

theorem ktn_pool_weg4 (a : Antworten) (h0 : a 0 = false) :
    auswerten a poolBaum = pool_offen2 := by
  simp [poolBaum, nurJa, auswerten, h0]

theorem ktn_pv_weg1 (a : Antworten) (d : Datum) (p : Photovoltaik) (l : Lage) (h1 : a 1 = true) (h0 : a 0 = true) (H0 : l.schutzzone = false)
    (Ha : d.lt KBO.fassung2026 = false) (Hb : d.lt KBO.fassung2027 = true) :
    auswerten a pvBaum = pv_mit ∧
      KBO.verfahrenAm d (.photovoltaik p) l = some .mitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [pvBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  simp [KBO.verfahrenAm, Ha, Hb, KBO.verfahren, H0]

theorem ktn_pv_weg2 (a : Antworten) (d : Datum) (p : Photovoltaik) (l : Lage) (h1 : a 1 = true) (h0 : a 0 = false) (H0 : l.schutzzone = true)
    (Ha : d.lt KBO.fassung2026 = false) (Hb : d.lt KBO.fassung2027 = true) :
    auswerten a pvBaum = pv_offen ∧
      KBO.verfahrenAm d (.photovoltaik p) l = none := by
  refine ⟨by simp [pvBaum, nurJa, auswerten, h0, h1], ?_⟩
  simp [KBO.verfahrenAm, Ha, Hb, KBO.verfahren, H0]

theorem ktn_pv_weg3 (a : Antworten) (d : Datum) (p : Photovoltaik) (l : Lage) (x : EABG.Verfahren.Anlage)
    (h1 : a 1 = false) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (h5 : a 5 = true)
    (Hb : d.lt KBO.fassung2027 = false) (Hd : x.beginn.lt EABG.Verfahren.inkrafttreten = false) (He : x.bereitsErfasst = false)
    (Ha : x.art = .solarGebaeude) (H2 : x.hauptzweck = false) (H3 : x.denkmalschutz = false)
    (H4 : x.sicherheitszone = false ∨ x.flaecheQm ≤ 100) (Hw : x.wesentlich = .nein) (Hv : x.vorgaben14 = .ja) :
    auswerten a pvBaum = pv27_frei ∧
      KBO.verfahrenAm d (.photovoltaik p) l = none ∧ EABG.Verfahren.verfahren x = .frei := by
  exact ⟨by simp [pvBaum, nurJa, auswerten, h1, h2, h3, h4, h5], KBO.pv_ab_2027 d Hb p l,
    EABG.Verfahren.dachanlage_frei x Hd He Hw Hv Ha H2 H3 H4⟩

/-- Wird eine der Fragen 2 bis 5 nicht bejaht, führt das Bild ab 2027 zum Prüfkasten. -/
theorem ktn_pv_weg4 (a : Antworten) (h1 : a 1 = false) (h : (a 2 && a 3 && a 4 && a 5) = false) :
    auswerten a pvBaum = pv27_pruefen := by
  cases h2 : a 2 <;> cases h3 : a 3 <;> cases h4 : a 4 <;> cases h5 : a 5 <;>
    simp_all [pvBaum, nurJa, auswerten]

theorem ktn_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H1 : f ≤ qm 40) (H2 : h ≤ 350) (H3 : l.erleichterungSchonGenutzt = false) :
    auswerten a cpBaum = cp_mit ∧
      verfahren .kaernten (.carport f h) l = some .mitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem ktn_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H1 : f ≤ qm 40) (H2 : h ≤ 350) (H3 : l.erleichterungSchonGenutzt = true) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .kaernten (.carport f h) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H1, H2, H3]

theorem ktn_cp_weg3 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H1 : f ≤ qm 40) (H2 : ¬ h ≤ 350) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .kaernten (.carport f h) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H1, H2]

theorem ktn_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = false) (H0 : l.schutzzone = false) (H1 : ¬ f ≤ qm 40) :
    auswerten a cpBaum = cp_bew ∧
      verfahren .kaernten (.carport f h) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1], ?_, by decide⟩
  modell [H0, H1]

theorem ktn_cp_weg5 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .kaernten (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem ktn_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (H0 : l.schutzzone = false) (H2 : m = false) (H3 : sk ≤ 50) (H4 : h ≤ meter 2) :
    auswerten a znBaum = zn_mit ∧
      verfahren .kaernten (.einfriedung h sk m) l = some .mitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem ktn_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H2 : m = false) (H3 : sk ≤ 50) (H4 : ¬ h ≤ meter 2) :
    auswerten a znBaum = zn_bew ∧
      verfahren .kaernten (.einfriedung h sk m) l = some .bewilligung ∧ start .kaernten .bewilligung = some .nachRechtskraft := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem ktn_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : m = false) (H3 : 50 < sk) :
    auswerten a znBaum = zn_offen ∧
      verfahren .kaernten (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H2, H3]

theorem ktn_zn_weg4 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : m = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .kaernten (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H2]

theorem ktn_zn_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = true) :
    auswerten a znBaum = zn_mit := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2]

theorem ktn_zn_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = false) :
    auswerten a znBaum = zn_bew := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2]

theorem ktn_zn_weg7 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .kaernten (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem ktn_anfang : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1, 1] := by decide +kernel

theorem ktn_offen_sichtbar : offeneGezeichnet id [ghBaum, poolBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem ktn_verlinkt : [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem ktn_wohlgeformt : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem ktn_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, poolDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammKaernten
