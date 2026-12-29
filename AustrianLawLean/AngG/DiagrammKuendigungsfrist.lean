import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.AngG.Aufloesung19

/-!
# Entscheidungsbaum ‚Stimmen Kündigungsfrist und Termin?‘

Drei Bilder: (1) Der Arbeitgeber kündigt (§ 20 Abs 2, 3 und 5 AngG, `NOR40198599`; § 1159 Abs 2, 3, 5 und 6 ABGB, `NOR40273789`; § 19 AngG, `NOR12092388`);
(2) Sie kündigen selbst (§ 20 Abs 4 AngG, § 1159 Abs 4 und 6 ABGB); (3) zu kurz gekündigt: was Sie verlangen können (§§ 29, 34 AngG, § 1162b, § 1162d ABGB). Stand 29. Dezember 2026.
Die Fristen kommen aus `AngG.Arbeitsvertrag`, die Entschädigung und die sechs Monate aus `AngG.Aufloesung19`.

## Rechtsprechung

* **RS0028223:** »Die zeitwidrige Kündigung löst das Arbeitsverhältnis zum verfehlten Kündigungstermin auf. Es treten die Rechtsfolgen des § 29 AngG ein.«
* **RS0028428:** Auch bei befristetem Arbeitsverhältnis kann die Möglichkeit einer Kündigung vereinbart werden. **RS0028169:** Wird unter Berufung auf eine nicht vereinbarte Befristung oder
  Probezeit gelöst, endet das Verhältnis zum genannten Termin, mit den Ansprüchen analog § 29 AngG.
* **RS0134935** (nach `AngG.Arbeitsvertrag`): Für die Dienstjahre zählt der letztmögliche Kündigungstag zum angestrebten Termin (`Arbeitsvertrag.stichtag_entscheidend_nicht_erklaerungstag`).
* **RS0029680, RS0028739** (nach `AngG.Aufloesung19`, nicht neu gelesen): § 34 AngG gilt für die Kündigungsentschädigung; bei später fälligen Ansprüchen beginnt die Frist erst mit der Fälligkeit. Die Kästen rechnen sicher ab dem Ende.

## Befunde

* **Befund:** Das erste und zweite Bild geben die gesetzlichen Fristen des Modells wieder (`ag_wie_modell`, `an_wie_modell`).

## Zweifel

* Alte Kollektivverträge in Saisonbranchen (§ 1503 Abs 30 ABGB) stehen nicht im Modell; der Kasten sagt nur, dass es mindestens eine Woche sein muss.

## Nicht modelliert

* Günstigere Regeln im Kollektivvertrag oder Vertrag, Lehrlinge, Hausbesorger, Land- und Forstwirtschaft, öffentlicher Dienst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 AngG, § 1159 ABGB (Entscheidungsbaum zu Kündigungsfrist und Termin) | `frist_jedes_blatt`, `ag_wie_modell`, `an_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.AngG.DiagrammKuendigungsfrist

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.AngG.Arbeitsvertrag (DienstverhaeltnisArt FristDauer gesetzlicheAgFrist gesetzlicheAnFrist)

def linkAg : String := docs `AustrianLawLean.AngG.Arbeitsvertrag `AustrianLawLean.AngG.Arbeitsvertrag.gesetzlicheAgFrist
def linkAn : String := docs `AustrianLawLean.AngG.Arbeitsvertrag `AustrianLawLean.AngG.Arbeitsvertrag.gesetzlicheAnFrist
def linkEnt : String := docs `AustrianLawLean.AngG.Aufloesung19 `AustrianLawLean.AngG.Aufloesung19.kuendigungsentschaedigung
def linkVerfall : String := docs `AustrianLawLean.AngG.Aufloesung19 `AustrianLawLean.AngG.Aufloesung19.rechtzeitig34

def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Lage zum ersten und zweiten Bild. -/
structure LageF where
  /-- Lehrling oder öffentlicher Dienst? -/
  sonder : Wertung := .offen
  /-- Befristet ohne vereinbarte Kündigungsmöglichkeit? -/
  befristet : Wertung := .offen
  /-- Probezeit vereinbart und im ersten Monat? -/
  probe : Wertung := .offen
  /-- Freier Dienstnehmer? -/
  frei : Wertung := .offen
  /-- Nur für vorübergehenden Bedarf eingestellt, im ersten Monat? -/
  bedarf : Wertung := .offen
  /-- Arbeiterin oder Arbeiter mit altem Saison-Kollektivvertrag mit kürzeren Fristen? -/
  saison : Wertung := .offen
  /-- Volle Dienstjahre; `none` heißt: weiß nicht. -/
  jahre : Option Nat

inductive BlattF where
  | sonder
  | befristet
  | probe
  | frei
  | bedarf
  | saison
  | weiter
  | j0
  | j2
  | j5
  | j15
  | j25
  deriving DecidableEq, Repr

def ab (schwelle : Nat) (l : LageF) : Wertung :=
  match l.jahre with
  | none => .offen
  | some n => Wertung.ofBool (decide (schwelle ≤ n))

def jahreBaum : Baum LageF BlattF :=
  sicherJa "j25" "Am letzten Kündigungstag\nvor dem Termin: 25 volle\nJahre oder mehr dabei?" (ab 25) "NOR40198599" linkAg (.blatt .j25)
    (sicherJa "j15" "15 volle Jahre oder mehr?" (ab 15) "NOR40198599" linkAg (.blatt .j15)
      (sicherJa "j5" "5 volle Jahre oder mehr?" (ab 5) "NOR40198599" linkAg (.blatt .j5)
        (sicherJa "j2" "2 volle Jahre oder mehr?" (ab 2) "NOR40198599" linkAg (.blatt .j2) (.blatt .j0))))

/-- Die gemeinsamen Vorfragen; `rest` kommt, wenn keine davon sicher zutrifft. -/
def vorfragen (rest : Baum LageF BlattF) : Baum LageF BlattF :=
  sicherJa "sonder" "Sind Sie Lehrling oder\nim öffentlichen Dienst?" LageF.sonder "NOR40198599" linkAg (.blatt .sonder) <|
  sicherJa "befr" "Ist Ihr Vertrag\nbefristet und steht\nkeine Kündigung darin?" LageF.befristet "NOR12092388" linkAg (.blatt .befristet)
    (sicherJa "probe" "Probezeit vereinbart und\nnoch im ersten Monat?" LageF.probe "NOR12092388" linkAg (.blatt .probe)
      (sicherJa "frei" "Sind Sie freie\nDienstnehmerin oder\nfreier Dienstnehmer?" LageF.frei "NOR40273789" linkAg (.blatt .frei)
        (sicherJa "bedarf" "Nur für vorübergehenden\nBedarf eingestellt und\nnoch im ersten Monat?" LageF.bedarf "NOR40198599" linkAg (.blatt .bedarf)
          rest)))

/-- Die Vorfragen und die Saisonfrage; `mitJahren` kommt, wenn keine davon sicher zutrifft. -/
def obenBaum (mitJahren : Baum LageF BlattF) : Baum LageF BlattF :=
  vorfragen
    (sicherJa "saison" "Arbeiter in einer\nSaisonbranche mit altem\nKollektivvertrag mit\nkürzeren Fristen?" LageF.saison "NOR40273789" linkAg (.blatt .saison)
      mitJahren)

def agBaum : Baum LageF BlattF := obenBaum jahreBaum
/-- Das gezeichnete erste Bild: Die Dienstjahre kommen in Bild 2. -/
def agBildBaum : Baum LageF BlattF := obenBaum (.blatt .weiter)

def BlattF.kasten : BlattF → Kasten
  | .sonder => { id := "f-sonder", text := "Offen: Hier gelten\neigene Gesetze. Sofort\nzur AK oder\nPersonalvertretung,\nFristen können kurz\nsein.", nor := "NOR40198599", url := linkAg }
  | .weiter => { id := "f-weiter", text := "Sonst zählen die\nDienstjahre: Bild 2.", nor := "NOR40198599", url := linkAg }
  | .befristet => { id := "f-befr", text := "Er darf nicht kündigen.\nKündigt er doch, endet\nes trotzdem:\nEntschädigung bis zum\nEnde der Befristung,\nbinnen 6 Monaten klagen\n(Bild 4).", nor := "NOR12092388", url := linkEnt }
  | .probe => { id := "f-probe", text := "Jederzeit lösbar, ohne\nFrist und ohne Termin.\nVerbotene Gründe (z. B.\nDiskriminierung) bleiben\nverboten: Klage binnen\n14 Tagen.", nor := "NOR12092388", url := linkAg }
  | .frei => { id := "f-frei", text := "4 Wochen, nach 2 Jahren\n6 Wochen, zum 15. oder\nMonatsletzten. Ältere\nVereinbarungen (vor\n2026) können weiter\ngelten.", nor := "NOR40273789", url := linkAg }
  | .bedarf => { id := "f-bedarf", text := "Eine Woche Frist,\njederzeit (erster\nMonat).", nor := "NOR40198599", url := linkAg }
  | .saison => { id := "f-saison", text := "Offen: Der\nKollektivvertrag\nentscheidet, mindestens\neine Woche. Zur AK. War\nes zu kurz: 6 Monate für\ndas Geld.", nor := "NOR40273789", url := linkAg }
  | .j0 => { id := "f-j0", text := "Mindestens 6 Wochen zum\nQuartalsende (Vertrag\nkann 15. oder Letzten\nerlauben). Unsicher bei\nden Jahren? Dann kann es\nmehr sein.", nor := "NOR40198599", url := linkAg }
  | .j2 => { id := "f-j2", text := "Mindestens 2 Monate zum\nQuartalsende (Vertrag\nkann 15. oder\nMonatsletzten erlauben).\nSind es mehr Jahre? Dann\nlänger.", nor := "NOR40198599", url := linkAg }
  | .j5 => { id := "f-j5", text := "Mindestens 3 Monate zum\nQuartalsende (Vertrag\nkann 15. oder\nMonatsletzten erlauben).\nSind es mehr Jahre? Dann\nlänger.", nor := "NOR40198599", url := linkAg }
  | .j15 => { id := "f-j15", text := "Mindestens 4 Monate zum\nQuartalsende (Vertrag\nkann 15. oder\nMonatsletzten erlauben).\nSind es mehr Jahre? Dann\nlänger.", nor := "NOR40198599", url := linkAg }
  | .j25 => { id := "f-j25", text := "Mindestens 5 Monate zum\nQuartalsende (Vertrag\nkann 15. oder\nMonatsletzten erlauben).\nSind es mehr Jahre? Dann\nlänger.", nor := "NOR40198599", url := linkAg }

/-! ## Zweites Bild: Sie kündigen selbst -/

inductive BlattA where
  | sonder
  | befristet
  | probe
  | frei
  | bedarf
  | monat
  deriving DecidableEq, Repr

def anBaum : Baum LageF BlattA :=
  sicherJa "a-sonder" "Sind Sie Lehrling oder\nim öffentlichen Dienst?" LageF.sonder "NOR40198599" linkAn (.blatt .sonder) <|
  sicherJa "a-befr" "Ist Ihr Vertrag\nbefristet und steht\nkeine Kündigung darin?" LageF.befristet "NOR12092388" linkAn (.blatt .befristet)
    (sicherJa "a-probe" "Probezeit vereinbart und\nnoch im ersten Monat?" LageF.probe "NOR12092388" linkAn (.blatt .probe)
      (sicherJa "a-frei" "Sind Sie freie\nDienstnehmerin oder\nfreier Dienstnehmer?" LageF.frei "NOR40273789" linkAn (.blatt .frei)
        (sicherJa "a-bedarf" "Nur für vorübergehenden\nBedarf eingestellt und\nnoch im ersten Monat?" LageF.bedarf "NOR40198599" linkAn (.blatt .bedarf) (.blatt .monat))))

def BlattA.kasten : BlattA → Kasten
  | .sonder => { id := "a-sonder-k", text := "Offen: Hier gelten\neigene Gesetze. Vor dem\nKündigen zur AK oder\nPersonalvertretung.", nor := "NOR40198599", url := linkAn }
  | .befristet => { id := "a-befr-k", text := "Keine ordentliche\nKündigung. Vorzeitig nur\naus wichtigem Grund oder\neinvernehmlich. Sonst\ndroht Schadenersatz.", nor := "NOR12092388", url := linkAn }
  | .probe => { id := "a-probe-k", text := "Jederzeit, ohne Frist.", nor := "NOR12092388", url := linkAn }
  | .frei => { id := "a-frei-k", text := "4 Wochen, nach 2 Jahren\n6 Wochen, zum 15. oder\nMonatsletzten. Ältere\nVereinbarungen (vor\n2026) können weiter\ngelten.", nor := "NOR40273789", url := linkAn }
  | .bedarf => { id := "a-bedarf-k", text := "Eine Woche Frist,\njederzeit (erster\nMonat).", nor := "NOR40198599", url := linkAn }
  | .monat => { id := "a-monat", text := "Ein Monat zum\nMonatsletzten. Der\nVertrag darf länger\nvorsehen (höchstens ein\nhalbes Jahr, nie länger\nals für den\nArbeitgeber).", nor := "NOR40198599", url := linkAn }

/-! ## Drittes Bild: zu kurz gekündigt -/

structure LageZ where
  /-- War die Kündigung sicher mit richtiger Frist und zum richtigen Termin? -/
  richtig : Wertung := .offen
  /-- Besteht besonderer Kündigungsschutz? -/
  schutz : Wertung := .offen
  /-- Sind sechs Monate seit dem Ende des Verhältnisses sicher vorbei? -/
  spaet : Wertung := .offen

inductive BlattZ where
  | richtig
  | schutz
  | verfallen
  | ersatz
  deriving DecidableEq, Repr

def zuKurzBaum : Baum LageZ BlattZ :=
  sicherJa "richtig" "Waren Frist und Termin\nsicher richtig?" LageZ.richtig "NOR40198599" linkAg (.blatt .richtig)
    (sicherJa "schutz" "Stehen Sie unter\nbesonderem\nKündigungsschutz?" LageZ.schutz "NOR40198599" linkEnt (.blatt .schutz)
      (sicherJa "spaet" "Sind seit dem Ende schon\nmehr als sechs Monate\nvorbei?" LageZ.spaet "NOR12092403" linkVerfall (.blatt .verfallen) (.blatt .ersatz)))

def BlattZ.kasten : BlattZ → Kasten
  | .richtig => { id := "z-richtig", text := "Aus Frist und Termin\ngibt es nichts. Prüfen\nSie die Anfechtung:\nmeist nur zwei Wochen ab\nZugang.", nor := "NOR40198599", url := linkAg }
  | .schutz => { id := "z-schutz", text := "Dann ist die Kündigung\noft unwirksam: Baum\n‚Darf er kündigen?‘.\nSofort widersprechen, am\nbesten schriftlich.", nor := "NOR40198599", url := linkEnt }
  | .verfallen => { id := "z-verf", text := "Offen: Meist zu spät.\nMögliche Ausnahme:\nTeile, die erst später\nfällig wurden. Sofort zur\nAK.", nor := "NOR12092403", url := linkVerfall }
  | .ersatz => { id := "z-ersatz", text := "Das Ende steht, aber Sie\nbekommen Entgelt bis zum\nrichtigen Termin (erste\n3 Monate ohne Abzug).\nBinnen 6 Monaten ab Ende\nklagen.", nor := "NOR12092403", url := linkEnt }

def agDiagramm : Diagramm := zeichnen "Arbeitgeber kündigt: welche Frist, welcher Termin?" BlattF.kasten agBildBaum
def jahreDiagramm : Diagramm := zeichnen "Arbeitgeber kündigt: die Frist nach Dienstjahren" BlattF.kasten jahreBaum
def anDiagramm : Diagramm := zeichnen "Sie kündigen: welche Frist?" BlattA.kasten anBaum
def zuKurzDiagramm : Diagramm := zeichnen "Zu kurz gekündigt: was dann?" BlattZ.kasten zuKurzBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Frist, die ein Kasten des ersten Bildes nennt. -/
def BlattF.frist : BlattF → Option FristDauer
  | .j0 => some (.wochen 6)
  | .j2 => some (.monate 2)
  | .j5 => some (.monate 3)
  | .j15 => some (.monate 4)
  | .j25 => some (.monate 5)
  | _ => none

/-- **Satz:** Für jede Zahl an Dienstjahren nennt das erste Bild genau die gesetzliche Frist des Modells, bei Angestellten wie bei Arbeitern. -/
theorem ag_wie_modell (n : Nat) :
    (auswerten { sonder := .nein, befristet := .nein, probe := .nein, frei := .nein, bedarf := .nein, saison := .nein, jahre := some n } agBaum).frist =
      some (gesetzlicheAgFrist .angestellter n) ∧ gesetzlicheAgFrist .arbeiter n = gesetzlicheAgFrist .angestellter n := by
  refine ⟨?_, rfl⟩
  unfold gesetzlicheAgFrist AustrianLawLean.AngG.Arbeitsvertrag.agKuendigungsfristRegulaer
  by_cases h25 : 25 ≤ n <;> by_cases h15 : 15 ≤ n <;> by_cases h5 : 5 ≤ n <;> by_cases h2 : 2 ≤ n <;>
    first | omega | simp [agBaum, obenBaum, vorfragen, jahreBaum, sicherJa, auswerten, ab, Wertung.ofBool, h25, h15, h5, h2, BlattF.frist]

/-- **Satz:** Das zweite Bild nennt einen Monat, wie das Modell es für Angestellte und Arbeiter tut; für freie Dienstnehmer sind es vier oder sechs Wochen. -/
theorem an_wie_modell :
    auswerten { sonder := .nein, befristet := .nein, probe := .nein, frei := .nein, bedarf := .nein, jahre := none } anBaum = .monat ∧
    (∀ n, gesetzlicheAnFrist .angestellter n = .monate 1 ∧ gesetzlicheAnFrist .arbeiter n = .monate 1) ∧
    gesetzlicheAnFrist .freierDienstnehmer 1 = .wochen 4 ∧ gesetzlicheAnFrist .freierDienstnehmer 2 = .wochen 6 := by
  exact ⟨rfl, fun _ => ⟨rfl, rfl⟩, rfl, rfl⟩

/-- **Satz:** Die sechs Monate des dritten Bildes stehen im Modell (Fristende am freien Tag verschiebt sich). -/
theorem sechs_monate_wie_modell :
    AustrianLawLean.AngG.Aufloesung19.rechtzeitig34 ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = some .ja ∧
    AustrianLawLean.AngG.Aufloesung19.rechtzeitig34 ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .nein := by
  decide +kernel

/-- **Satz:** Ein ‚weiß nicht‘ führt nie zu ‚Frist passt‘ oder zu ‚zu spät‘. -/
theorem zu_kurz_vorsicht (l : LageZ) :
    (l.richtig = .offen → auswerten l zuKurzBaum ≠ .richtig) ∧ (l.spaet = .offen → auswerten l zuKurzBaum ≠ .verfallen) := by
  obtain ⟨r, s, v⟩ := l
  cases r <;> cases s <;> cases v <;> simp [zuKurzBaum, sicherJa, auswerten]

theorem frist_jedes_blatt :
    (∀ b : BlattF, b ∈ agBildBaum.blaetter ∨ b ∈ jahreBaum.blaetter) ∧ (∀ b : BlattA, b ∈ anBaum.blaetter) ∧ (∀ b : BlattZ, b ∈ zuKurzBaum.blaetter) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem frist_anfang :
    agDiagramm.knoten.head?.map (·.id) = some "sonder" ∧ jahreDiagramm.knoten.head?.map (·.id) = some "j25" ∧ anDiagramm.knoten.head?.map (·.id) = some "a-sonder" ∧
    zuKurzDiagramm.knoten.head?.map (·.id) = some "richtig" := by
  decide +kernel

theorem frist_verlinkt : alleKnotenVerlinkt agDiagramm = true ∧ alleKnotenVerlinkt jahreDiagramm = true ∧ alleKnotenVerlinkt anDiagramm = true ∧ alleKnotenVerlinkt zuKurzDiagramm = true := by
  decide +kernel

theorem frist_wohlgeformt : agDiagramm.Wohlgeformt ∧ jahreDiagramm.Wohlgeformt ∧ anDiagramm.Wohlgeformt ∧ zuKurzDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.AngG.DiagrammKuendigungsfrist
