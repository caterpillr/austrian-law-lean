import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.Bauordnung.Baubeginn
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung.DiagrammSolar2027

/-!
# Entscheidungsbäume ‚Brauche ich in Tirol eine Baubewilligung?‘

Je Vorhaben ein Bild: Gartenhaus, Solaranlage (ab 2027 nach dem EABG), Carport, Zaun oder Mauer. Jede Frage rechnet das Modell `TBO.Querschnitt` (`Bauordnung.verfahren`); wann man beginnen darf, sagt `Bauordnung.Baubeginn`.
Stand 30. Dezember 2026. Fundstellen: § 28 TBO 2022 (`LTI40055071`), §§ 30, 34; §§ 1, 37, 65 TBO 2022 (`LTI40053243`, `LTI40047514`, `LTI40047543`); Fassungen wie in den beiden Modulen.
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

* Die Grenzen des Querschnitts gelten auch für das Bild (siehe den Kopf von `TBO.Querschnitt`): unbestimmte Begriffe (Ortsbild, Schutzzone, Abstände) sind Antworten der fragenden Person.
* Stützmauer mit Zaun darauf: § 28 Abs 2 lit b und Abs 3 lit c TBO 2022 sprechen von ‚insgesamt‘. Ob damit Mauer und Zaun zusammen gemeint sind, lässt der Text offen. Das Bild nimmt die strengere
  Lesart: ohne Antrag und ohne Anzeige nur, wenn auch beide zusammen höchstens 1,50 m erreichen.

## Nicht modelliert

Bebauungspläne und Verordnungen der Gemeinden, Naturschutz, Denkmalschutz, Wasserrecht, Zustimmung von Miteigentümern oder Vermietern, Kleingartenrecht, nachträgliche Bewilligung bei schon errichteten
Bauten, andere Vorhaben als die genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Baubewilligung Tirol (4 Vorhaben, mit Baubeginn) | `tirol_wohlgeformt`, `tirol_offen_sichtbar`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammTirol

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.Bauordnung.DiagrammSolar2027 (mitStichtag)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkTBO : String := docs `AustrianLawLean.TBO.Querschnitt `AustrianLawLean.TBO.verfahren

def gh_frei : Kasten := ⟨"gh-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LTI40055071", linkTBO⟩
def gh_bew : Kasten := ⟨"gh-bew", "Baubewilligung nötig.\nErst beginnen, wenn\nsie da ist. Hat eine\nBeschwerde\naufschiebende Wirkung,\nerst ab Rechtskraft.", .ende, "LTI40055071", linkTBO⟩
def gh_offen : Kasten := ⟨"gh-offen", "Offen: Noch nicht\nbeginnen.\nDie Ausnahme gilt\nvielleicht nicht:\nerst das Bauamt\nfragen.", .ende, "LTI40055071", linkTBO⟩
def gh_offen2 : Kasten := ⟨"gh-offen2", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LTI40055071", linkTBO⟩
/-- Gartenhaus in Tirol. -/
def ghBaum : Baum Antworten Kasten :=
  (nurJa "gh0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LTI40055071" linkTBO
    (nurJa "gh1" "Nur für Geräte, Holz oder zum\nSitzen (nicht zum Wohnen oder\nSchlafen, ohne Sauna und\nOfen)?" (fun a => a 1) "LTI40055071" linkTBO
      (nurJa "gh2" "Überdachte Fläche samt\nDachvorsprung höchstens 15 m²?" (fun a => a 2) "LTI40055071" linkTBO
        (nurJa "gh3" "Höhe höchstens 2,80 m?" (fun a => a 3) "LTI40055071" linkTBO
          (nurJa "gh4" "Von Ihrem Grund oder der\nStraße aus an drei Seiten\nzugänglich?" (fun a => a 4) "LTI40055071" linkTBO
            (.blatt gh_frei)
            (.blatt gh_bew))
          (.blatt gh_bew))
        (.blatt gh_bew))
      (.blatt gh_offen))
    (.blatt gh_offen2))
def ghDiagramm : Diagramm := zeichnen "Gartenhaus in Tirol" id ghBaum

def pv_offen : Kasten := ⟨"pv-offen", "Offen für 2026: Anzeige\noder Bewilligung ist unklar.\nNicht ohne Meldung beim\nBauamt beginnen.", .ende, "LTI40055071", linkTBO⟩
/-- Solaranlage (Photovoltaik) in Tirol bis 31. Dezember 2026: Das Modell kennt das Verfahren nicht. -/
def pvAlt : Baum Antworten Kasten := .blatt pv_offen
/-- Mit der Stichtagsfrage; ab 2027 der gemeinsame Zweig nach dem EABG. -/
def pvBaum : Baum Antworten Kasten := mitStichtag pvAlt
def pvDiagramm : Diagramm := zeichnen "Solaranlage (Photovoltaik) in Tirol" id pvBaum

def cp_anz : Kasten := ⟨"cp-anz", "Bauanzeige. 2 Monate\nab vollständiger\nAnzeige warten. Früher\nnur mit ausdrücklicher\nZustimmung.", .ende, "LTI40055071", linkTBO⟩
def cp_offen : Kasten := ⟨"cp-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LTI40055071", linkTBO⟩
def cp_offen2 : Kasten := ⟨"cp-offen2", "Offen: Noch nicht\nbeginnen.\nMit Wänden ist es\nvielleicht ein Gebäude:\nBauamt fragen.", .ende, "LTI40055071", linkTBO⟩
/-- Carport in Tirol. -/
def cpBaum : Baum Antworten Kasten :=
  (nurJa "cp0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LTI40055071" linkTBO
    (nurJa "cp1" "Nur Dach und Stützen, an den\nSeiten offen?" (fun a => a 1) "LTI40055071" linkTBO
      (nurJa "cp2" "Überdachte Fläche höchstens\n15 m²?" (fun a => a 2) "LTI40055071" linkTBO
        (.blatt cp_anz)
        (.blatt cp_offen))
      (.blatt cp_offen2))
    (.blatt cp_offen))
def cpDiagramm : Diagramm := zeichnen "Carport in Tirol" id cpBaum

def zn_frei : Kasten := ⟨"zn-frei", "Frei: ohne Antrag\nsofort beginnen.\nWidmung, Abstände,\nBebauungsplan und\nandere Gesetze gelten\ntrotzdem.", .ende, "LTI40055071", linkTBO⟩
def zn_anz : Kasten := ⟨"zn-anz", "Bauanzeige. 2 Monate\nab vollständiger\nAnzeige warten. Früher\nnur mit ausdrücklicher\nZustimmung.", .ende, "LTI40055071", linkTBO⟩
def zn_offen : Kasten := ⟨"zn-offen", "Offen: Noch nicht\nbeginnen, erst\ndas Bauamt fragen.", .ende, "LTI40055071", linkTBO⟩
def zn_offen2 : Kasten := ⟨"zn-offen2", "Offen: Noch nicht\nbeginnen.\nErst das Bauamt fragen.", .ende, "LTI40055071", linkTBO⟩
/-- Zaun oder Mauer in Tirol. -/
def znBaum : Baum Antworten Kasten :=
  (nurJa "zn0" "Sicher keine Schutzzone und\nkein geschütztes Ortsbild?" (fun a => a 0) "LTI40055071" linkTBO
    (nurJa "zn1" "Hält es sicher keine Erde\nzurück (keine Stützmauer)?" (fun a => a 1) "LTI40055071" linkTBO
      (nurJa "zn2" "Höhe höchstens 1,50 m?" (fun a => a 2) "LTI40055071" linkTBO
        (nurJa "zn3" "Nicht zur Straße oder\nVerkehrsfläche hin?" (fun a => a 3) "LTI40055071" linkTBO
          (.blatt zn_frei)
          (.blatt zn_anz))
        (nurJa "zn4" "Höhe höchstens 2 m?" (fun a => a 4) "LTI40055071" linkTBO
          (.blatt zn_anz)
          (.blatt zn_offen)))
      (nurJa "zn5" "Mauer höchstens 1 m, mit Zaun\ndarauf zusammen höchstens\n1,50 m?" (fun a => a 5) "LTI40055071" linkTBO
        (nurJa "zn6" "Nicht gegenüber einer\nVerkehrsfläche?" (fun a => a 6) "LTI40055071" linkTBO
          (.blatt zn_frei)
          (.blatt zn_anz))
        (nurJa "zn7" "Samt Zaun darauf höchstens\n2 m?" (fun a => a 7) "LTI40055071" linkTBO
          (.blatt zn_anz)
          (.blatt zn_offen2))))
    (.blatt zn_offen))
def znDiagramm : Diagramm := zeichnen "Zaun oder Mauer in Tirol" id znBaum

-- Rechnet die Weiche im Modell des Landes mit den Antworten des Weges.
local macro "modell" "[" hs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (simp [Bauordnung.verfahren, TBO.verfahren, TBO.schuppenFrei, $hs,*] <;> (try (repeat' split)) <;> (try simp_all [meter, qm, kubikmeter, kilowatt]) <;> (try omega)))

theorem tirol_gh_weg1 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = true) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : h ≤ 280) (H4 : d = true) :
    auswerten a ghBaum = gh_frei ∧
      verfahren .tirol (.gartenhaus f h s d) l = some .frei ∧ start .tirol .frei = some .sofort := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem tirol_gh_weg2 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (h4 : a 4 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : h ≤ 280) (H4 : d = false) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .tirol (.gartenhaus f h s d) l = some .bewilligung ∧ start .tirol .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3, h4], ?_, by decide⟩
  modell [H0, H2, H3, H4]

theorem tirol_gh_weg3 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) (H3 : ¬ h ≤ 280) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .tirol (.gartenhaus f h s d) l = some .bewilligung ∧ start .tirol .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem tirol_gh_weg4 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : ¬ f ≤ qm 15) :
    auswerten a ghBaum = gh_bew ∧
      verfahren .tirol (.gartenhaus f h s d) l = some .bewilligung ∧ start .tirol .bewilligung = some .mitBewilligung := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2]

theorem tirol_gh_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a ghBaum = gh_offen := by
  simp [ghBaum, nurJa, auswerten, h0, h1]

theorem tirol_gh_weg6 (a : Antworten) (f h s : Nat) (d : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a ghBaum = gh_offen2 ∧
      verfahren .tirol (.gartenhaus f h s d) l = none := by
  refine ⟨by simp [ghBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem tirol_cp_weg1 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (H0 : l.schutzzone = false) (H2 : f ≤ qm 15) :
    auswerten a cpBaum = cp_anz ∧
      verfahren .tirol (.carport f h) l = some .anzeige ∧ start .tirol .anzeige = some (.monateNachAnzeige 2) := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_, by decide⟩
  modell [H0, H2]

theorem tirol_cp_weg2 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (H0 : l.schutzzone = false) (H2 : ¬ f ≤ qm 15) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .tirol (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0, h1, h2], ?_⟩
  modell [H0, H2]

theorem tirol_cp_weg3 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) :
    auswerten a cpBaum = cp_offen2 := by
  simp [cpBaum, nurJa, auswerten, h0, h1]

theorem tirol_cp_weg4 (a : Antworten) (f h : Nat) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a cpBaum = cp_offen ∧
      verfahren .tirol (.carport f h) l = none := by
  refine ⟨by simp [cpBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

theorem tirol_zn_weg1 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = true) (H0 : l.schutzzone = false) (H2 : h ≤ 150) (H3 : l.gegenOeffentlicheFlaeche = false) :
    auswerten a znBaum = zn_frei ∧
      verfahren .tirol (.einfriedung h sk m) l = some .frei ∧ start .tirol .frei = some .sofort := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem tirol_zn_weg2 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = true) (h3 : a 3 = false) (H0 : l.schutzzone = false) (H2 : h ≤ 150) (H3 : l.gegenOeffentlicheFlaeche = true) :
    auswerten a znBaum = zn_anz ∧
      verfahren .tirol (.einfriedung h sk m) l = some .anzeige ∧ start .tirol .anzeige = some (.monateNachAnzeige 2) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem tirol_zn_weg3 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 4 = true) (H0 : l.schutzzone = false) (H2 : 150 < h) (H3 : h ≤ 200) :
    auswerten a znBaum = zn_anz ∧
      verfahren .tirol (.einfriedung h sk m) l = some .anzeige ∧ start .tirol .anzeige = some (.monateNachAnzeige 2) := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_, by decide⟩
  modell [H0, H2, H3]

theorem tirol_zn_weg4 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = true) (h1 : a 1 = true) (h2 : a 2 = false) (h3 : a 4 = false) (H0 : l.schutzzone = false) (_H2 : 150 < h) (H3 : 200 < h) :
    auswerten a znBaum = zn_offen ∧
      verfahren .tirol (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0, h1, h2, h3], ?_⟩
  modell [H0, H3]

theorem tirol_zn_weg5 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = true) (h3 : a 6 = true) :
    auswerten a znBaum = zn_frei := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem tirol_zn_weg6 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = true) (h3 : a 6 = false) :
    auswerten a znBaum = zn_anz := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem tirol_zn_weg7 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = false) (h3 : a 7 = true) :
    auswerten a znBaum = zn_anz := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem tirol_zn_weg8 (a : Antworten) (h0 : a 0 = true) (h1 : a 1 = false) (h2 : a 5 = false) (h3 : a 7 = false) :
    auswerten a znBaum = zn_offen2 := by
  simp [znBaum, nurJa, auswerten, h0, h1, h2, h3]

theorem tirol_zn_weg9 (a : Antworten) (h sk : Nat) (m : Bool) (l : Lage) (h0 : a 0 = false) (H0 : l.schutzzone = true) :
    auswerten a znBaum = zn_offen ∧
      verfahren .tirol (.einfriedung h sk m) l = none := by
  refine ⟨by simp [znBaum, nurJa, auswerten, h0], ?_⟩
  modell [H0]

/-! ## Das Bild -/

theorem tirol_pv_weg1 (a : Antworten) (p : Photovoltaik) (l : Lage) :
    auswerten a pvAlt = pv_offen ∧ verfahren .tirol (.photovoltaik p) l = none := by
  refine ⟨by simp [pvAlt, auswerten], ?_⟩
  simp [Bauordnung.verfahren, TBO.verfahren]

theorem tirol_anfang : [ghDiagramm, pvDiagramm, cpDiagramm, znDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).length) = [1, 1, 1, 1] := by decide +kernel

theorem tirol_offen_sichtbar : offeneGezeichnet id [ghBaum, pvBaum, cpBaum, znBaum] = true := by decide +kernel

theorem tirol_verlinkt : [ghDiagramm, pvDiagramm, cpDiagramm, znDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem tirol_wohlgeformt : ∀ d ∈ [ghDiagramm, pvDiagramm, cpDiagramm, znDiagramm], d.Wohlgeformt := by decide +kernel

theorem tirol_pfeile_eindeutig : ∀ d ∈ [ghDiagramm, pvDiagramm, cpDiagramm, znDiagramm], (d.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.Bauordnung.DiagrammTirol
