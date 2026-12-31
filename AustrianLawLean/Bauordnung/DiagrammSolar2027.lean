import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.Bauordnung

/-!
# Entscheidungsbäume Solaranlage: gemeinsamer Zweig ab 1. Jänner 2027 (EABG) für alle neun Länder

Jedes Bild ‚Solaranlage‘ fragt zuerst, ob noch 2026 angesucht, angezeigt, gemeldet oder (ohne Verfahren) errichtet wird.
Dann gilt der Baum des Landes. Sonst gilt der Zweig dieses Moduls: Er rechnet nichts selbst, sondern spiegelt
`EABG.Verfahren.verfahren` (§§ 13 Abs 4, 14 Abs 1, 63 Abs 1, Anhang 1 Z 7 lit c EABG; `NOR40278871`, `NOR40278872`,
`NOR40278922`, `NOR40278923`). Die Länder führen keine zweite Fassung dieser Regel.

## Aufbau

Die Antworten auf die Fragen dieses Zweigs tragen die Nummern 20 bis 24, damit sie in keinem Landesbaum vorkommen. Der
Kasten ‚frei‘ wird nur erreicht, wenn alle vier Fragen zur Anlage bejaht sind; sonst sagt das Bild nur ‚nicht sicher frei‘.

## Nicht modelliert

Freiflächenanlagen, Änderungen und die Folgen einer Anzeige (Denkmalschutz, Sicherheitszone über 100 m²) stehen in
`EABG.Verfahren`; das Bild führt dafür nur zum Prüfkasten. Netzzugang und zivilrechtliche Zustimmungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume Solaranlage, Zweig ab 2027 (§§ 13, 14, 63, Anhang 1 EABG) | `frei_weg`, `pruefen_weg`, `frei_weg_modell`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung.DiagrammSolar2027

open Grundlagen Grundlagen.Bauen Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)

/-- Die Antworten auf die Fragen eines Bildes, nach der Nummer der Frage. -/
abbrev Antworten := Nat → Bool

def linkEABG : String := docs `AustrianLawLean.EABG.Verfahren `AustrianLawLean.EABG.Verfahren.verfahren

def pv27_frei : Kasten := ⟨"pv27-frei", "Ab 2027 frei: keine\nGenehmigung, Anzeige oder\nMitteilung (EABG), auch\nnicht wegen der Schutzzone.\nNetzbetreiber und\nZustimmung der Eigentümer\nbleiben.", .ende, "NOR40278871", linkEABG⟩
def pv27_pruefen : Kasten := ⟨"pv27-pruefen", "Ab 2027: nicht sicher frei.\nVorher klären, ob das EABG\neine Anzeige oder\nGenehmigung verlangt.", .ende, "NOR40278923", linkEABG⟩

/-- Die vier Fragen zur Anlage (Antworten 21 bis 24). -/
def zweig2027 : Baum Antworten Kasten :=
  (nurJa "eabg1" "Auf oder an einem Gebäude oder\nBauwerk, das nicht vor allem der\nStromerzeugung dient?" (fun a => a 21) "NOR40278923" linkEABG
    (nurJa "eabg2" "Sicher kein Denkmalschutz?" (fun a => a 22) "NOR40278923" linkEABG
      (nurJa "eabg3" "Höchstens 100 m² Projektfläche oder\nsicher keine Flugplatz-\nSicherheitszone?" (fun a => a 23) "NOR40278923" linkEABG
        (nurJa "eabg4" "Sicher keine erheblichen Folgen für\nMensch oder Umwelt, Anlage sicher,\nStand der Technik, Fachbetrieb?" (fun a => a 24) "NOR40278872" linkEABG
          (.blatt pv27_frei)
          (.blatt pv27_pruefen))
        (.blatt pv27_pruefen))
      (.blatt pv27_pruefen))
    (.blatt pv27_pruefen))

/-- Das Bild eines Landes: zuerst die Stichtagsfrage (Antwort 20), dann der Landesbaum (bis 2026) oder der Zweig ab 2027. -/
def mitStichtag (alt : Baum Antworten Kasten) : Baum Antworten Kasten :=
  nurJa "stichtag" "Noch bis 31. Dezember 2026:\nAnsuchen, Anzeige oder Meldung,\nsonst die Anlage errichtet?" (fun a => a 20) "NOR40278922" linkEABG
    alt zweig2027

/-- Bis Ende 2026 gilt der Baum des Landes. -/
theorem bis_2026_weg (a : Antworten) (alt : Baum Antworten Kasten) (h : a 20 = true) :
    auswerten a (mitStichtag alt) = auswerten a alt := by
  simp [mitStichtag, nurJa, auswerten, h]

/-- Ab 2027 mit vier Ja: der Kasten ‚frei‘. -/
theorem frei_weg (a : Antworten) (alt : Baum Antworten Kasten) (h0 : a 20 = false) (h1 : a 21 = true)
    (h2 : a 22 = true) (h3 : a 23 = true) (h4 : a 24 = true) :
    auswerten a (mitStichtag alt) = pv27_frei := by
  simp [mitStichtag, zweig2027, nurJa, auswerten, h0, h1, h2, h3, h4]

/-- Ab 2027, wenn eine der vier Fragen nicht bejaht ist: der Prüfkasten. -/
theorem pruefen_weg (a : Antworten) (alt : Baum Antworten Kasten) (h0 : a 20 = false)
    (h : (a 21 && a 22 && a 23 && a 24) = false) : auswerten a (mitStichtag alt) = pv27_pruefen := by
  cases h1 : a 21 <;> cases h2 : a 22 <;> cases h3 : a 23 <;> cases h4 : a 24 <;>
    simp_all [mitStichtag, zweig2027, nurJa, auswerten]

/-- Der Kasten ‚frei‘ stimmt mit dem Modell: Unter den bejahten Voraussetzungen rechnet das EABG `frei`, und kein Land
    gibt ab 2027 eine eigene Antwort. -/
theorem frei_weg_modell (a : Antworten) (alt : Baum Antworten Kasten) (land : Bundesland) (d : Datum) (p : Photovoltaik)
    (l : Lage) (x : EABG.Verfahren.Anlage) (h0 : a 20 = false) (h1 : a 21 = true) (h2 : a 22 = true)
    (h3 : a 23 = true) (h4 : a 24 = true) (Hb : d.lt EABG.Verfahren.inkrafttreten = false)
    (Hd : x.beginn.lt EABG.Verfahren.inkrafttreten = false) (He : x.bereitsErfasst = false)
    (Ha : x.art = .solarGebaeude) (H2 : x.hauptzweck = false) (H3 : x.denkmalschutz = false)
    (H4 : x.sicherheitszone = false ∨ x.flaecheQm ≤ 100) (Hw : x.wesentlich = .nein) (Hv : x.vorgaben14 = .ja) :
    auswerten a (mitStichtag alt) = pv27_frei ∧
      verfahrenAm d land (.photovoltaik p) l = none ∧ EABG.Verfahren.verfahren x = .frei := by
  exact ⟨frei_weg a alt h0 h1 h2 h3 h4, pv_ab_2027_keine_landesantwort d Hb land p l,
    EABG.Verfahren.dachanlage_frei x Hd He Hw Hv Ha H2 H3 H4⟩

end AustrianLawLean.Bauordnung.DiagrammSolar2027
