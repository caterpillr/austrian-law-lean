import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ArbVG.Kuendigungsschutz105
import AustrianLawLean.AVRAG.Kuendigungsschutz15
import AustrianLawLean.GlBG.Beendigung
import AustrianLawLean.BEinstG.Diskriminierung

/-!
# Entscheidungsbaum ‚Gekündigt: Kann ich anfechten, und bis wann?‘

Drei Bilder: (1) welcher Weg offen ist und wie lange (§§ 33, 36, 105, 107 ArbVG, `NOR40047754`, `NOR12097004`, `NOR40245727`, `NOR40123098`);
(2) was das Gericht prüft (§§ 105 Abs 3, 6, 106 ArbVG, `NOR40245727`, `NOR12097081`); (3) andere Gesetze, auch ohne Betriebsrat (§§ 12, 26 GlBG, `NOR40151376`,
`NOR40151382`; §§ 7f, 7k BEinstG, `NOR40151330`, `NOR40157306`; § 15 AVRAG, `NOR40260836`). Stand 29. Dezember 2026.
Die Weichen kommen aus `ArbVG.Kuendigungsverfahren`, `ArbVG.Kuendigungsanfechtung`, `ArbVG.Kuendigungsschutz105`, `GlBG.Beendigung`,
`BEinstG.Diskriminierung` und `AVRAG.Kuendigungsschutz15`; die Vergleichssätze stehen unten.

## Rechtsprechung

* **OGH 8 ObA 48/19w** (24. Jänner 2020, im Volltext gelesen; RS0133000): Widerspricht der Betriebsrat und verlangt der Arbeitnehmer die Anfechtung nicht, darf weder der
  Betriebsrat noch der Arbeitnehmer klagen. An das Verlangen stellt die Entscheidung keine Formvorschriften; auch Gespräche vor der Kündigung können genügen.
* **RS0115701:** Eine Klage des Arbeitnehmers, die vor Ablauf der Frist des Betriebsrats eingebracht wird, ist nicht verfrüht, wenn der Betriebsrat nicht klagt.
* **RS0106300:** Anfechtungsgründe dürfen nach Fristablauf nicht nachgeschoben werden.
* **RS0052033:** Gegen die Versäumung der Frist ist Wiedereinsetzung zulässig.

## Befunde

* **Befund:** Außer nach einem Widerspruch des Betriebsrats läuft die Frist zwei Wochen ab Zugang (`zwei_wochen_wie_modell`).
* **Befund:** Nach einem Widerspruch hat der Arbeitnehmer ohne Verlangen an den Betriebsrat kein eigenes Anfechtungsrecht (`widerspruch_ohne_verlangen_wie_modell`).
* **Befund:** Nach einem Widerspruch endet die Frist des Arbeitnehmers frühestens drei Wochen nach dem Zugang (`widerspruch_sicherer_tag`).

## Zweifel

* Bild 1 rät bei unbekannter Stellung des Betriebsrats zu zwei Wochen ab Zugang. Nach einem Widerspruch wäre diese Klage früh; RS0115701 sagt, dass sie das nicht schadet.
* § 15 AVRAG nennt keine Frist für die Anfechtung. Der Baum sagt deshalb ‚sofort‘.

## Nicht modelliert

* Die Abwägungen (wesentliche Interessen, Rechtfertigung, Sozialvergleich) bleiben offen.
* Kleinbetriebe (unter fünf Arbeitnehmern): ob eine Kündigung aus anstößigem Grund nach § 879 ABGB nichtig ist, sagt dieser Baum nicht.
* Öffentlicher Dienst, Land- und Forstwirtschaft, private Haushalte: eigene Regeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 107 ArbVG (Entscheidungsbaum zur Kündigungsanfechtung) | `anfechtung_jedes_blatt`, `zwei_wochen_wie_modell`, `widerspruch_sicherer_tag`, `sozialwidrig_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ArbVG.DiagrammAnfechtung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ArbVG.Kuendigungsanfechtung (BrStellung Anfechtender Kuendigung)
open ArbVG.Kuendigungsverfahren (BrLage brLage anfechtungsfrist anfechtungsfristAb AnfechtungsFrist)

def linkVerf (n : Lean.Name) : String := docs `AustrianLawLean.ArbVG.Kuendigungsverfahren (`AustrianLawLean.ArbVG.Kuendigungsverfahren ++ n)
def linkAnf (n : Lean.Name) : String := docs `AustrianLawLean.ArbVG.Kuendigungsanfechtung (`AustrianLawLean.ArbVG.Kuendigungsanfechtung ++ n)
def linkEntl : String := docs `AustrianLawLean.ArbVG.Kuendigungsschutz105 `AustrianLawLean.ArbVG.Kuendigungsschutz105.entlassungAnfechtbar
def linkGlbg : String := docs `AustrianLawLean.GlBG.Beendigung `AustrianLawLean.GlBG.Beendigung.rechtsbehelf
def linkBeinst : String := docs `AustrianLawLean.BEinstG.Diskriminierung `AustrianLawLean.BEinstG.Diskriminierung.klageStatus
def linkAvrag : String := docs `AustrianLawLean.AVRAG.Kuendigungsschutz15 `AustrianLawLean.AVRAG.Kuendigungsschutz15.anfechtung15

/-- Eine Frage, bei der nur ein sicheres Ja den rechten Weg nimmt; ‚nein‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Eine Frage, bei der nur ein sicheres Nein den linken Weg nimmt; ‚ja‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Erstes Bild: Welcher Weg und wie lange? -/

/-- Die Haltung des Betriebsrats zur geplanten Kündigung. -/
inductive Stellung where
  | widerspruch
  | zustimmung
  | keine
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Stellung im Modell; unbekannt ist `none`. -/
def Stellung.imModell : Stellung → Option BrStellung
  | .widerspruch => some .widerspruch
  | .zustimmung => some .zustimmung
  | .keine => some .keineStellungnahme
  | .unbekannt => none

/-- Lage zum ersten Bild; alles darf unbekannt sein. -/
structure LageW where
  /-- Behörde, Land- und Forstwirtschaft oder privater Haushalt (§ 33 Abs 2 ArbVG)? -/
  ausgenommen : Wertung := .offen
  /-- Schwangerschaft, Karenz, Dienst beim Heer oder Zivildienst, Behinderung mit Bescheid, Betriebsrat, Sterbebegleitung? -/
  besonderer : Wertung := .offen
  /-- Leitende Angestellte mit maßgebendem Einfluss oder Organ der Gesellschaft (§ 36 Abs 2 ArbVG)? -/
  leitend : Wertung := .offen
  /-- Gibt es einen Betriebsrat? -/
  betriebsrat : Wertung := .offen
  /-- Mindestens fünf stimmberechtigte Arbeitnehmer? -/
  fuenf : Wertung := .offen
  stellung : Stellung := .unbekannt
  /-- Haben Sie vom Betriebsrat verlangt, dass er anficht? -/
  verlangt : Wertung := .offen

inductive BlattW where
  | weiterBr
  | ausnahmeBetrieb
  | sonderschutz
  | leitend
  | klein
  | ohneBr
  | brUnklar
  | brZustimmung
  | brKeine
  | brStellungUnklar
  | brVerlangt
  | brVerlangen
  deriving DecidableEq, Repr

def stelleStellung : Stellung → Fin 4
  | .widerspruch => 0
  | .zustimmung => 1
  | .keine => 2
  | .unbekannt => 3

def stellungFrage (ja nein zu unbekannt : Baum LageW BlattW) : Baum LageW BlattW :=
  .frage { id := "stellung", text := "Was hat der Betriebsrat\nzur geplanten Kündigung\ngesagt?", zahl := 4,
           antwort := fun i => if i = 0 then "widersprochen" else if i = 1 then "zugestimmt" else if i = 2 then "nichts oder\nunklar" else "weiß ich\nnicht",
           wert := fun l => stelleStellung l.stellung, nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
    fun i => if i = 0 then ja else if i = 1 then nein else if i = 2 then zu else unbekannt

/-- Der Teil mit Betriebsrat (eigenes Bild). -/
def brBaum : Baum LageW BlattW :=
  stellungFrage
    (sicherJa "verl" "Haben Sie dem Betriebsrat\ngesagt, dass er die\nKündigung anfechten soll?" LageW.verlangt "NOR40245727" (linkVerf `anfechtungsfrist)
      (.blatt .brVerlangt) (.blatt .brVerlangen))
    (.blatt .brZustimmung) (.blatt .brKeine) (.blatt .brStellungUnklar)

/-- Der Weg bis zum Betriebsrat; `mitBr` kommt, wenn es einen gibt. -/
def obenBaum (mitBr : Baum LageW BlattW) : Baum LageW BlattW :=
  sicherJa "amt" "Arbeiten Sie für eine\nBehörde, in Land- oder\nForstwirtschaft oder in\neinem Haushalt?" LageW.ausgenommen "NOR40047754" (linkVerf `brLage)
    (.blatt .ausnahmeBetrieb)
    (sicherJa "sonder" "Schwanger, in Karenz, beim\nHeer, behindert mit Bescheid,\nBetriebsrat oder\nSterbebegleitung?" LageW.besonderer "NOR40245727" (linkAnf `ausgang)
      (.blatt .sonderschutz)
      (sicherJa "leit" "Führen Sie die Firma\nmaßgeblich mit (Vorstand,\nGeschäftsführung, Leitung)?" LageW.leitend "NOR12097004" (linkVerf `brLage)
        (.blatt .leitend)
        (.fragen3 "br" "Gibt es in Ihrem Betrieb\neinen Betriebsrat?" LageW.betriebsrat "NOR40091855" (linkVerf `brLage)
          mitBr
          (sicherNein "fuenf" "Arbeiten dort dauernd\nmindestens fünf Leute\nab 18 Jahren?" LageW.fuenf "NOR40091855" (linkVerf `brLage) (.blatt .klein) (.blatt .ohneBr))
          (.blatt .brUnklar))))

def wegBaum : Baum LageW BlattW := obenBaum brBaum
/-- Das gezeichnete erste Bild: Mit Betriebsrat geht es in Bild 2 weiter. -/
def wegBildBaum : Baum LageW BlattW := obenBaum (.blatt .weiterBr)

def BlattW.kasten : BlattW → Kasten
  | .weiterBr => { id := "w-br", text := "Ja: weiter in Bild 2\n(dort, was der Betriebsrat\ngesagt hat).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .ausnahmeBetrieb => { id := "w-amt", text := "Offen: Hier gelten andere\nRegeln. Fragen Sie sofort\nAK oder Gewerkschaft, die\nFrist kann kurz sein.", nor := "NOR40047754", url := linkVerf `brLage }
  | .sonderschutz => { id := "w-sonder", text := "Zuerst prüfen: Darf er\nüberhaupt kündigen? (Bild\nzum Kündigungsschutz).\nTrotzdem die zwei Wochen\nbeachten.", nor := "NOR40245727", url := linkAnf `ausgang }
  | .leitend => { id := "w-leit", text := "Kein Schutz nach diesem\nGesetz für die Leitung.\nPrüfen Sie Bild 4 (andere\nGesetze).", nor := "NOR12097004", url := linkVerf `brLage }
  | .klein => { id := "w-klein", text := "Unter fünf Leuten gilt\ndiese Anfechtung nicht.\nPrüfen Sie Bild 4; fragen\nSie AK oder Gewerkschaft.", nor := "NOR40091855", url := linkVerf `brLage }
  | .ohneBr => { id := "w-ohne", text := "Klage beim Arbeitsgericht\nbinnen 2 Wochen ab Zugang\nder Kündigung. Weiter:\nBild 3.", nor := "NOR40123098", url := linkVerf `anfechtungsfrist }
  | .brUnklar => { id := "w-bru", text := "Sofort nachfragen. Klagen\nSie vorsorglich binnen\n2 Wochen ab Zugang und\nverlangen Sie vom Betriebsrat\ndie Anfechtung.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brZustimmung => { id := "w-zu", text := "Klage binnen 2 Wochen ab\nZugang. Sozialwidrigkeit\nfällt weg; verbotenes Motiv\nbleibt (Bild 3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brKeine => { id := "w-keine", text := "Klage binnen 2 Wochen ab\nZugang, ohne den Vergleich\nmit anderen Beschäftigten\n(Bild 3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brStellungUnklar => { id := "w-su", text := "Binnen 2 Wochen ab Zugang\nklagen und zugleich vom\nBetriebsrat die Anfechtung\nverlangen.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brVerlangt => { id := "w-ja", text := "Der Betriebsrat hat 1 Woche.\nTut er nichts, klagen Sie\nselbst: spätestens 3 Wochen\nab Zugang (Bild 3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brVerlangen => { id := "w-nein", text := "Heute noch verlangen, auch\nper E-Mail. Ohne Verlangen\ndarf niemand klagen. Auch\nfrühere Gespräche können\nzählen: fragen Sie die AK.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }

/-! ## Zweites Bild: Was prüft das Gericht? -/

/-- Lage zum zweiten Bild. -/
structure LageG where
  /-- Fristlos entlassen und wirklich einen Entlassungsgrund gesetzt? -/
  entlassungsgrund : Wertung := .offen
  /-- Gekündigt wegen eines verpönten Grundes (§ 105 Abs 3 Z 1)? -/
  motiv : Wertung := .offen
  /-- Seit mindestens sechs Monaten im Betrieb oder Unternehmen? -/
  sechsMonate : Wertung := .offen
  /-- Hat der Betriebsrat ausdrücklich zugestimmt? -/
  zugestimmt : Wertung := .offen
  /-- Sind wesentliche Interessen beeinträchtigt? -/
  interessen : Wertung := .offen

inductive BlattG where
  | grund
  | motiv
  | kurz
  | zustimmung
  | leicht
  | abwaegen
  deriving DecidableEq, Repr

def grundBaum : Baum LageG BlattG :=
  sicherJa "entl" "Fristlos entlassen, und Sie\nhaben dafür sicher einen\nschweren Grund gegeben?" LageG.entlassungsgrund "NOR12097081" linkEntl
    (.blatt .grund)
    (sicherJa "motiv" "Kam die Kündigung wegen\nGewerkschaft, Betriebsrat,\nAnsprüchen, die Sie geltend\nmachen, oder Einberufung?" LageG.motiv "NOR40245727" (linkAnf `motivErfolgreich)
      (.blatt .motiv)
      (sicherNein "monate" "Seit mindestens 6 Monaten\nin diesem Betrieb oder\nUnternehmen?" LageG.sechsMonate "NOR40245727" (linkAnf `sozial)
        (.blatt .kurz)
        (sicherJa "zust" "Hat der Betriebsrat der\nKündigung ausdrücklich\nzugestimmt?" LageG.zugestimmt "NOR40245727" (linkAnf `sozial)
          (.blatt .zustimmung)
          (sicherNein "inter" "Trifft Sie die Kündigung\nschwer (Einkommen, Alter,\nneue Stelle)?" LageG.interessen "NOR40245727" (linkAnf `sozial)
            (.blatt .leicht) (.blatt .abwaegen)))))

def BlattG.kasten : BlattG → Kasten
  | .grund => { id := "g-grund", text := "Dann ist die Entlassung\nnicht anfechtbar. Bestreiten\nSie den Grund, klagen Sie\ntrotzdem in der Frist.", nor := "NOR12097081", url := linkEntl }
  | .motiv => { id := "g-motiv", text := "Offen: Machen Sie den Grund\nglaubhaft. Zeigt der\nArbeitgeber ein anderes,\nwahrscheinlicheres Motiv,\nverlieren Sie diesen Weg.\nNennen Sie auch die\nSozialwidrigkeit.", nor := "NOR40245727", url := linkAnf `motivErfolgreich }
  | .kurz => { id := "g-kurz", text := "Sozialwidrigkeit zählt noch\nnicht. Es bleiben ein\nverbotenes Motiv und die\nanderen Gesetze (Bild 4).", nor := "NOR40245727", url := linkAnf `sozial }
  | .zustimmung => { id := "g-zust", text := "Sozialwidrigkeit kann das\nGericht nicht prüfen. Ein\nverbotenes Motiv und Bild 4\nbleiben möglich.", nor := "NOR40245727", url := linkAnf `sozial }
  | .leicht => { id := "g-leicht", text := "Ohne schwere Folgen ist sie\nnicht sozialwidrig. Ob die\nFolgen schwer sind, urteilt\ndas Gericht: lieber klagen.", nor := "NOR40245727", url := linkAnf `sozial }
  | .abwaegen => { id := "g-ab", text := "Offen: Das Gericht wägt ab.\nDer Arbeitgeber muss Gründe\nin Ihrer Person oder im\nBetrieb beweisen.\nKlagen Sie in der Frist.", nor := "NOR40245727", url := linkAnf `sozial }

/-! ## Drittes Bild: Andere Gesetze -/

/-- Lage zum dritten Bild. -/
structure LageA where
  behinderung : Wertung := .offen
  gleichbehandlung : Wertung := .offen
  avrag : Wertung := .offen

inductive BlattA where
  | behinderung
  | gleichbehandlung
  | avrag
  | keines
  deriving DecidableEq, Repr

def andereBaum : Baum LageA BlattA :=
  sicherNein "beh" "Hat die Kündigung mit einer\nBehinderung zu tun (oder mit\nIhrer Beschwerde darüber)?" LageA.behinderung "NOR40151330" linkBeinst
    (sicherNein "glb" "Mit Geschlecht, Alter,\nHerkunft, Religion, Weltan-\nschauung, Sexualität oder\nIhrer Beschwerde darüber?" LageA.gleichbehandlung "NOR40151376" linkGlbg
      (sicherNein "avr" "Mit Dienstzettel, Nebenjob,\nBildungs- oder Pflegekarenz\noder Teilzeit?" LageA.avrag "NOR40260836" linkAvrag
        (.blatt .keines) (.blatt .avrag))
      (.blatt .gleichbehandlung))
    (.blatt .behinderung)

def BlattA.kasten : BlattA → Kasten
  | .behinderung => { id := "a-beh", text := "Binnen 14 Tagen ab Zugang:\nSchlichtung beim Sozial-\nministeriumservice starten.\nKlage erst danach (auch\nbei mehreren Gründen).", nor := "NOR40157306", url := linkBeinst }
  | .gleichbehandlung => { id := "a-glb", text := "Klage binnen 14 Tagen ab\nZugang (Anfechtung). Auch\nohne Betriebsrat und im\nkleinen Betrieb.", nor := "NOR40151376", url := linkGlbg }
  | .avrag => { id := "a-avr", text := "Anfechtbar. Das Gesetz nennt\nkeine Frist: sofort klagen,\nsicher binnen 2 Wochen.\nBegründung schriftlich binnen\n5 Tagen verlangen (bei\nDienstzettel, Nebenjob,\nPflege, Angehörigen).", nor := "NOR40260836", url := linkAvrag }
  | .keines => { id := "a-kein", text := "Diese Gesetze helfen hier\nnicht. Bild 1 bis 3 gelten;\nfragen Sie AK oder\nGewerkschaft.", nor := "NOR40245727", url := linkAnf `ausgang }

/-! ## Die Bilder -/

def wegDiagramm : Diagramm := zeichnen "Gekündigt: welcher Weg und wie lange?" BlattW.kasten wegBildBaum
def brDiagramm : Diagramm := zeichnen "Gekündigt: Es gibt einen Betriebsrat" BlattW.kasten brBaum
def grundDiagramm : Diagramm := zeichnen "Gekündigt: was prüft das Gericht?" BlattG.kasten grundBaum
def andereDiagramm : Diagramm := zeichnen "Gekündigt: andere Gesetze" BlattA.kasten andereBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Lage mit Betriebsrat. -/
def mitBr (s : Stellung) (v : Wertung) : LageW :=
  { ausgenommen := .nein, besonderer := .nein, leitend := .nein, betriebsrat := .ja, stellung := s, verlangt := v }

/-- **Satz:** In den Kästen mit zwei Wochen ab Zugang rechnet auch das Modell zwei Wochen ab Zugang, wenn der Betriebsrat nicht widersprochen hat oder keiner besteht, aber
einer zu bilden wäre. -/
theorem zwei_wochen_wie_modell (k : AVG.Fristen.Kalender) (br : BrStellung) (verlangt : Bool) (v z : Datum) (h : br ≠ .widerspruch) :
    anfechtungsfrist k .betriebsratBesteht .arbeitnehmer br verlangt v z = anfechtungsfristAb k z 2 ∧
    anfechtungsfrist k .keinBetriebsratAberZuErrichten .arbeitnehmer br verlangt v z = anfechtungsfristAb k z 2 := by
  cases br <;> first | exact absurd rfl h | exact ⟨rfl, rfl⟩

/-- **Satz:** Nach Widerspruch ohne Verlangen haben weder Arbeitnehmer noch Betriebsrat ein Anfechtungsrecht; der Kasten sagt ‚verlangen‘. -/
theorem widerspruch_ohne_verlangen_wie_modell (k : AVG.Fristen.Kalender) (v z : Datum) :
    anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .widerspruch false v z = .keinAnfechtungsrecht ∧
    anfechtungsfrist k .betriebsratBesteht .betriebsrat .widerspruch false v z = .keinAnfechtungsrecht ∧
    auswerten (mitBr .widerspruch .nein) wegBaum = .brVerlangen ∧ auswerten (mitBr .widerspruch .offen) wegBaum = .brVerlangen := by
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> rfl

/-- **Beispiele:** Zugang am Dienstag, 1. 12. 2026, Verständigung am selben Tag: Der Betriebsrat hat bis 9. 12. (der 8. ist ein Feiertag), der Arbeitnehmer bis 23. 12.,
also nicht früher als drei Wochen ab Zugang (22. 12.). Wird später verständigt, endet die Frist später. -/
theorem widerspruch_sicherer_tag :
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = .bis ⟨2026, 12, 23⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 23⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 5⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 26⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ := by
  decide +kernel

/-- **Satz:** Ohne Betriebsrat und unter der Errichtungsschwelle kennt das Modell keine Anfechtung. -/
theorem klein_kein_recht (k : AVG.Fristen.Kalender) (br : BrStellung) (wer : Anfechtender) (verlangt : Bool) (v z : Datum) :
    brLage false .nein = .keineErrichtungspflicht ∧ anfechtungsfrist k .keineErrichtungspflicht wer br verlangt v z = .keinAnfechtungsrecht ∧
    brLage false .ja = .keinBetriebsratAberZuErrichten := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Satz:** Der Kasten ‚zu kurz‘ stimmt: unter sechs Monaten ohne Motiv hat die Anfechtung nach dem Modell keinen Erfolg. -/
theorem kurz_wie_modell (k : Kuendigung) (h : k.monateImBetrieb < 6) (hm : k.motiv = none) :
    ArbVG.Kuendigungsanfechtung.ausgang k = .ohneErfolgImModell .wartezeitNichtErfuellt := by
  have hs := ArbVG.Kuendigungsanfechtung.sozial_wartezeit k h
  have hw : ArbVG.Kuendigungsanfechtung.sozialwidrigW k = .nein := by
    have : ¬ 6 ≤ k.monateImBetrieb := by omega
    simp [ArbVG.Kuendigungsanfechtung.sozialwidrigW, this, Wertung.und, Wertung.ofBool]
  simp [ArbVG.Kuendigungsanfechtung.ausgang, hm, ArbVG.Kuendigungsanfechtung.sozialAusgang, hw, hs]

/-- **Satz:** Die Kästen ‚Zustimmung‘ und ‚nicht schwer‘ stimmen: In beiden Fällen ist die Kündigung nicht wegen Sozialwidrigkeit unwirksam. Und ein verbotenes
Motiv, neben dem kein anderes wahrscheinlicher ist, hilft trotzdem. -/
theorem sozialwidrig_wie_modell (k : Kuendigung) :
    (k.brStellung = .zustimmung ∨ k.wesentlicheInteressenBeeintraechtigt = .nein → ArbVG.Kuendigungsanfechtung.sozialwidrigW k = .nein) ∧
    (∀ m, k.motiv = some m → k.anderesMotivWahrscheinlicher = .nein → ArbVG.Kuendigungsanfechtung.ausgang k = .unwirksamWegenMotiv m) ∧
    (∀ m, k.motiv = some m → k.anderesMotivWahrscheinlicher = .offen → ArbVG.Kuendigungsanfechtung.ausgang k = .motivOffen m) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro (h | h)
    · simp [ArbVG.Kuendigungsanfechtung.sozialwidrigW, h, Wertung.und, Wertung.ofBool]
    · simp only [ArbVG.Kuendigungsanfechtung.sozialwidrigW, h]
      cases ArbVG.Kuendigungsanfechtung.rechtfertigungW k <;> cases decide (6 ≤ k.monateImBetrieb) <;> cases decide (k.brStellung = .zustimmung) <;> rfl
  · intro m hm ha
    simp [ArbVG.Kuendigungsanfechtung.ausgang, hm, ArbVG.Kuendigungsanfechtung.motivErfolgreich, ha, Wertung.nicht]
  · intro m hm ha
    simp [ArbVG.Kuendigungsanfechtung.ausgang, hm, ArbVG.Kuendigungsanfechtung.motivErfolgreich, ha, Wertung.nicht]

/-- **Satz:** Die Antworten des zweiten Bildes führen zum passenden Kasten; ein gesetzter Entlassungsgrund schließt die Anfechtung aus. -/
theorem grund_antworten (m s : Wertung) (z : Bool) :
    ArbVG.Kuendigungsschutz105.entlassungAnfechtbar m s z .ja = .nein ∧
    auswerten { entlassungsgrund := .ja } grundBaum = .grund ∧ auswerten { motiv := .ja } grundBaum = .motiv ∧
    auswerten { sechsMonate := .nein } grundBaum = .kurz ∧ auswerten { zugestimmt := .ja } grundBaum = .zustimmung ∧
    auswerten { interessen := .nein } grundBaum = .leicht ∧ auswerten {} grundBaum = .abwaegen := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  cases m <;> cases s <;> cases z <;> rfl

/-- **Satz:** Die 14 Tage des dritten Bildes stehen im Modell, für GlBG in beiden Hauptstücken und für Behinderung; bei Behinderung braucht es zuerst die Schlichtung, und
ohne sie ist die Klage am 15. Tag verfristet. § 15 AVRAG hat im Modell keine Frist, aber die Anfechtung. -/
theorem andere_wie_modell :
    GlBG.Beendigung.fristNachHauptstueck .geschlecht .anfechtung = some (.tage 14) ∧
    GlBG.Beendigung.fristNachHauptstueck .andereGruende .anfechtung = some (.tage 14) ∧
    BEinstG.Diskriminierung.Anspruch.anfechtungOderFeststellung.frist = .tage 14 ∧
    BEinstG.Diskriminierung.klageStatus {} 14 = .schlichtungNoetig ∧ BEinstG.Diskriminierung.klageStatus {} 15 = .verfristet ∧
    AVRAG.Kuendigungsschutz15.anfechtung15 .pflegekarenz14c .ja .nein = .ja ∧
    AVRAG.Kuendigungsschutz15.begruendungVerlangbar .dienstzettel = true := by
  decide

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem anfechtung_jedes_blatt :
    (∀ b : BlattW, b ∈ wegBildBaum.blaetter ∨ b ∈ brBaum.blaetter) ∧ (∀ b : BlattG, b ∈ grundBaum.blaetter) ∧ (∀ b : BlattA, b ∈ andereBaum.blaetter) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem anfechtung_anfang :
    wegDiagramm.knoten.head?.map (·.id) = some "amt" ∧ brDiagramm.knoten.head?.map (·.id) = some "stellung" ∧ grundDiagramm.knoten.head?.map (·.id) = some "entl" ∧ andereDiagramm.knoten.head?.map (·.id) = some "beh" := by
  decide +kernel

theorem anfechtung_offen_sichtbar :
    offeneGezeichnet BlattW.kasten [wegBildBaum] = true ∧ offeneGezeichnet BlattW.kasten [brBaum] = true ∧ offeneGezeichnet BlattG.kasten [grundBaum] = true ∧ offeneGezeichnet BlattA.kasten [andereBaum] = true := by
  decide +kernel

theorem anfechtung_verlinkt :
    alleKnotenVerlinkt wegDiagramm = true ∧ alleKnotenVerlinkt brDiagramm = true ∧ alleKnotenVerlinkt grundDiagramm = true ∧ alleKnotenVerlinkt andereDiagramm = true := by
  decide +kernel

theorem anfechtung_wohlgeformt : wegDiagramm.Wohlgeformt ∧ brDiagramm.Wohlgeformt ∧ grundDiagramm.Wohlgeformt ∧ andereDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.ArbVG.DiagrammAnfechtung
