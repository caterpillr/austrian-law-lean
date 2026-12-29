import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.BEinstG.Diskriminierung

/-!
# Entscheidungsbaum ‚Schlechter behandelt: Was verlangen, bis wann?‘

Zwei Bilder: (1) Gleichbehandlungsgesetz (§§ 12, 15 GlBG, `NOR40151376`, `NOR40151377`; §§ 26, 29, `NOR40151382`, `NOR40100145`); (2) Behinderung
(§§ 7f, 7k BEinstG, `NOR40151330`, `NOR40157306`). Stand 29. Dezember 2026. Die Fristen kommen aus `GlBG.Fristen` und `BEinstG.Diskriminierung`.

## Befunde

* **Befund:** Die Zahlen der Kästen sind die Fristen der Modelle (`gleich_wie_modell`, `behinderung_wie_modell`).

## Zweifel

* Wie die Frist bei Hemmung durch die Gleichbehandlungskommission genau weiterläuft, liest das Modell so (Rest, mindestens drei Monate oder die kürzere Frist); die Seite nennt nur, dass sie hemmt.

## Nicht modelliert

* Entschädigungshöhe (§ 12 Abs 14, § 7j BEinstG), Mehrfachdiskriminierung, Landesgesetze und öffentlicher Dienst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 29 GlBG, § 7k BEinstG (Entscheidungsbaum zur Diskriminierung) | `diskr_jedes_blatt`, `gleich_wie_modell`, `behinderung_wie_modell`, `diskr_vorsicht`

set_option autoImplicit false

namespace AustrianLawLean.GlBG.DiagrammDiskriminierung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.GlBG.Beendigung (Frist)

def linkFrist : String := docs `AustrianLawLean.GlBG.Fristen `AustrianLawLean.GlBG.Fristen.Fristart.frist
def linkBeh : String := docs `AustrianLawLean.BEinstG.Diskriminierung `AustrianLawLean.BEinstG.Diskriminierung.Anspruch.frist
def linkSchl : String := docs `AustrianLawLean.BEinstG.Diskriminierung `AustrianLawLean.BEinstG.Diskriminierung.klageStatus

def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Lage zu beiden Bildern. -/
structure Lage where
  /-- Öffentlicher Dienst? -/
  oeffentlich : Wertung := .offen
  /-- Geht es (auch) um eine Behinderung? -/
  behinderung : Wertung := .offen
  /-- Kündigung, Entlassung, Auflösung des Probeverhältnisses oder Ende durch Zeitablauf? -/
  beendet : Wertung := .offen
  /-- Nicht eingestellt oder nicht befördert? -/
  bewerbung : Wertung := .offen
  /-- Sexuelle Belästigung? -/
  sexuell : Wertung := .offen
  /-- Andere Belästigung? -/
  belaestigung : Wertung := .offen
  /-- Entgelt, Sozialleistungen oder Arbeitsbedingungen? -/
  entgelt : Wertung := .offen

inductive BlattG where
  | oeffentlich
  | behindert
  | beendet
  | bewerbung
  | sexuell
  | belaestigung
  | dreiJahre
  | unklar
  deriving DecidableEq, Repr

def gleichBaum : Baum Lage BlattG :=
  sicherJa "oeff" "Arbeiten Sie im\nöffentlichen Dienst?" Lage.oeffentlich "NOR40151377" linkFrist (.blatt .oeffentlich) <|
  sicherJa "behind" "Geht es (auch) um eine\nBehinderung?" Lage.behinderung "NOR40151377" linkBeh (.blatt .behindert)
    (sicherJa "beend" "Gekündigt, entlassen,\nin der Probezeit\naufgelöst oder\nBefristung nicht\nverlängert?" Lage.beendet "NOR40151376" linkFrist (.blatt .beendet)
      (sicherJa "bew" "Nicht eingestellt oder\nnicht befördert?" Lage.bewerbung "NOR40151376" linkFrist (.blatt .bewerbung)
        (sicherJa "sex" "Sexuell belästigt?" Lage.sexuell "NOR40151376" linkFrist (.blatt .sexuell)
          (sicherJa "belaest" "Belästigt wegen\nGeschlecht, Herkunft,\nReligion, Welt-\nanschauung, Alter\noder sexueller\nAusrichtung?" Lage.belaestigung "NOR40151376" linkFrist (.blatt .belaestigung)
            (sicherJa "entg" "Geht es sicher um Lohn,\nLeistungen oder\nArbeitsbedingungen?" Lage.entgelt "NOR40151376" linkFrist (.blatt .dreiJahre) (.blatt .unklar))))))

def BlattG.kasten : BlattG → Kasten
  | .oeffentlich => { id := "g-oeff", text := "Offen: Hier gelten\neigene Gesetze, Fristen\nkönnen kurz sein. Sofort\nzur Gleichbehandlungs-\nstelle oder Personal-\nvertretung.", nor := "NOR40151377", url := linkFrist }
  | .behindert => { id := "g-beh", text := "Zuerst zum Sozial-\nministeriumservice\n(oft binnen 14 Tagen):\nBild 2.", nor := "NOR40151377", url := linkBeh }
  | .beendet => { id := "g-beend", text := "Klage binnen 14 Tagen\nab Zugang (Befristung:\nab dem Ende). Nehmen Sie\ndas Ende hin:\nSchadenersatz binnen 6\nMonaten.", nor := "NOR40151377", url := linkFrist }
  | .bewerbung => { id := "g-bew", text := "Binnen 6 Monaten\nab der Ablehnung\neinklagen.", nor := "NOR40151377", url := linkFrist }
  | .sexuell => { id := "g-sex", text := "Binnen 3 Jahren ab\nder Belästigung\neinklagen. Sofort\nBeweise sichern.", nor := "NOR40151377", url := linkFrist }
  | .belaestigung => { id := "g-bel", text := "Binnen einem Jahr\nab der Belästigung\neinklagen. Sofort\nBeweise sichern.", nor := "NOR40151377", url := linkFrist }
  | .dreiJahre => { id := "g-drei", text := "Verjährung nach 3\nJahren. Alte Teile\ngehen schrittweise\nverloren.", nor := "NOR40151377", url := linkFrist }
  | .unklar => { id := "g-unkl", text := "Offen: Rechnen Sie mit\n14 Tagen und fragen\nSie sofort die Gleich-\nbehandlungsanwalt-\nschaft oder die AK.", nor := "NOR40151377", url := linkFrist }

inductive BlattB where
  | beendet
  | bewerbung
  | belaestigung
  | dreiJahre
  | unklar
  deriving DecidableEq, Repr

def behBaum : Baum Lage BlattB :=
  sicherJa "b-beend" "Gekündigt, entlassen, in der\nProbezeit aufgelöst oder\nBefristung nicht\nverlängert?" Lage.beendet "NOR40151330" linkSchl (.blatt .beendet)
    (sicherJa "b-bew" "Nicht eingestellt oder\nnicht befördert?" Lage.bewerbung "NOR40157306" linkBeh (.blatt .bewerbung)
      (sicherJa "b-bel" "Belästigt?" Lage.belaestigung "NOR40157306" linkBeh (.blatt .belaestigung)
        (sicherJa "b-entg" "Geht es sicher um Lohn,\nLeistungen oder\nArbeitsbedingungen?" Lage.entgelt "NOR40157306" linkBeh (.blatt .dreiJahre) (.blatt .unklar))))

def BlattB.kasten : BlattB → Kasten
  | .beendet => { id := "bb-beend", text := "Binnen 14 Tagen ab Zugang\n(Befristung: ab dem Ende)\nSchlichtung beim\nSozialministeriumservice\nbeantragen. Nach der\nBestätigung 14 Tage für\ndie Klage.", nor := "NOR40157306", url := linkSchl }
  | .bewerbung => { id := "bb-bew", text := "6 Monate ab der\nAblehnung. Zuerst\nSchlichtung; sie hält\ndie Frist an.", nor := "NOR40157306", url := linkBeh }
  | .belaestigung => { id := "bb-bel", text := "Ein Jahr ab der\nBelästigung. Zuerst\nSchlichtung; sie hält\ndie Frist an.", nor := "NOR40157306", url := linkBeh }
  | .dreiJahre => { id := "bb-drei", text := "3 Jahre Verjährung.\nZuerst Schlichtung.", nor := "NOR40157306", url := linkBeh }
  | .unklar => { id := "bb-unkl", text := "Offen: Rechnen Sie mit\n14 Tagen. Sofort\nSchlichtung beantragen\nund zur AK.", nor := "NOR40157306", url := linkSchl }

def gleichDiagramm : Diagramm := zeichnen "Benachteiligt im Job: bis wann?" BlattG.kasten gleichBaum
def behDiagramm : Diagramm := zeichnen "Benachteiligt wegen Behinderung: bis wann?" BlattB.kasten behBaum

/-! ## Vergleich mit dem Modell -/

open AustrianLawLean.GlBG.Fristen (Fristart) in
/-- **Satz:** Die Fristen der Kästen des ersten Bildes sind die des Modells zu §§ 15 und 29 GlBG: 14 Tage, 6 Monate (auch bei Hinnahme), 3 Jahre bei sexueller Belästigung, 1 Jahr bei anderer,
3 Jahre Verjährung. -/
theorem gleich_wie_modell :
    Fristart.frist (.beendigung .geschlecht .anfechtung) = some (.tage 14) ∧ Fristart.frist (.beendigung .andereGruende .anfechtung) = some (.tage 14) ∧
    Fristart.frist .schadenersatzBeendigung = some (.monate 6) ∧ Fristart.frist .bewerbungOderBefoerderung = some (.monate 6) ∧
    Fristart.frist (.belaestigung .sexuell) = some (.monate 36) ∧ Fristart.frist (.belaestigung .geschlechtsbezogen) = some (.monate 12) ∧
    Fristart.frist (.belaestigung .andererGrund) = some (.monate 12) ∧ Fristart.frist .verjaehrung = some (.monate 36) ∧
    auswerten { oeffentlich := .nein, behinderung := .nein, beendet := .ja } gleichBaum = .beendet ∧
    auswerten { oeffentlich := .nein, behinderung := .nein, beendet := .nein, bewerbung := .ja } gleichBaum = .bewerbung ∧
    auswerten { oeffentlich := .nein, behinderung := .nein, beendet := .nein, bewerbung := .nein, sexuell := .ja } gleichBaum = .sexuell ∧
    auswerten { oeffentlich := .nein, behinderung := .nein, beendet := .nein, bewerbung := .nein, sexuell := .nein, belaestigung := .ja } gleichBaum = .belaestigung := by
  exact ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, rfl, rfl, rfl, rfl⟩

open AustrianLawLean.BEinstG.Diskriminierung in
/-- **Satz:** Die Fristen des zweiten Bildes sind die des § 7k BEinstG. Die Schlichtung muss binnen 14 Tagen eingeleitet sein, und nach der Bestätigung bleiben 14 Tage. -/
theorem behinderung_wie_modell :
    Anspruch.frist .anfechtungOderFeststellung = .tage 14 ∧ Anspruch.frist .bewerbungOderAufstieg = .monate 6 ∧ Anspruch.frist .belaestigung = .monate 12 ∧
    Anspruch.frist .entgeltOderArbeitsbedingungen = .monate 36 ∧
    klageStatus { zugang := 0 } 14 = .schlichtungNoetig ∧ klageStatus { zugang := 0 } 15 = .verfristet ∧
    klageStatus { zugang := 0, einleitung := some 14, bestaetigung := some 90 } 104 = .zulaessig ∧
    klageStatus { zugang := 0, einleitung := some 14, bestaetigung := some 90 } 105 = .verfristet ∧
    klageStatus { zugang := 0, einleitung := some 15 } 20 = .verfristet ∧
    auswerten { beendet := .ja } behBaum = .beendet ∧ auswerten { beendet := .nein, bewerbung := .ja } behBaum = .bewerbung ∧
    auswerten { beendet := .nein, bewerbung := .nein, belaestigung := .ja } behBaum = .belaestigung := by
  exact ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, rfl, rfl, rfl⟩

/-- **Satz:** Ein ‚weiß nicht‘ führt in beiden Bildern nie zu einer langen Frist: Wer nichts sicher weiß, bekommt den Kasten mit 14 Tagen. -/
theorem diskr_vorsicht : auswerten {} gleichBaum = .unklar ∧ auswerten {} behBaum = .unklar := by
  exact ⟨rfl, rfl⟩

theorem diskr_jedes_blatt : (∀ b : BlattG, b ∈ gleichBaum.blaetter) ∧ (∀ b : BlattB, b ∈ behBaum.blaetter) := by
  refine ⟨?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem diskr_anfang :
    gleichDiagramm.knoten.head?.map (·.id) = some "oeff" ∧ behDiagramm.knoten.head?.map (·.id) = some "b-beend" := by
  decide +kernel

theorem diskr_verlinkt : alleKnotenVerlinkt gleichDiagramm = true ∧ alleKnotenVerlinkt behDiagramm = true := by
  decide +kernel

theorem diskr_wohlgeformt : gleichDiagramm.Wohlgeformt ∧ behDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.GlBG.DiagrammDiskriminierung
