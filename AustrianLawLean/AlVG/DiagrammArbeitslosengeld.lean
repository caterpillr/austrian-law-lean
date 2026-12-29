import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.AlVG.Arbeitslosigkeit
import AustrianLawLean.AlVG.Ruhen

/-!
# Entscheidungsbaum ‚Arbeitslosengeld: Anspruch, Dauer, Zuverdienst?‘

Drei Bilder: (1) Anspruch (§ 7 AlVG, `NOR40223006`; § 14, `NOR40210695`; § 17, `NOR40262563`); (2) Bezugsdauer (§ 18, `NOR40262564`); (3) Zuverdienst (§ 12 Abs 2 und 6,
`NOR40273685`). Die Höhe steht auf der Seite (§ 21, `NOR40270644`). Stand 29. Dezember 2026.

## Befunde

* **Befund:** Das erste Bild führt genau dann zum Antrag, wenn die Anwartschaft des Modells erfüllt ist und sonst nichts fehlt (`anwartschaft_wie_modell`).
* **Befund:** Das zweite Bild nennt für jede Vorgeschichte genau die Bezugsdauer des Modells (`dauer_wie_modell`).

## Zweifel

* Die Fristerstreckungen des § 15 nennt der Kasten nur als Hinweis; ob sie die Anwartschaft retten, prüft der Baum nicht.

## Nicht modelliert

* Notstandshilfe, Altersteilzeit, Weiterbildungsgeld, Bezug aus dem Ausland, Krankheit während des Bezugs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 14, 18, 12 AlVG (Entscheidungsbaum zum Arbeitslosengeld) | `alg_jedes_blatt`, `anwartschaft_wie_modell`, `dauer_wie_modell`, `zuverdienst_wie_modell`, `neben_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.AlVG.DiagrammArbeitslosengeld

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.AlVG.Arbeitslosengeld (anwartschaft bezugsdauer Zeiten Vorzeiten)

def linkAnw : String := docs `AustrianLawLean.AlVG.Arbeitslosengeld `AustrianLawLean.AlVG.Arbeitslosengeld.anwartschaft
def linkDauer : String := docs `AustrianLawLean.AlVG.Arbeitslosengeld `AustrianLawLean.AlVG.Arbeitslosengeld.bezugsdauer
def linkArbl : String := docs `AustrianLawLean.AlVG.Arbeitslosigkeit `AustrianLawLean.AlVG.Arbeitslosigkeit.arbeitslos
def linkGer : String := docs `AustrianLawLean.AlVG.Arbeitslosigkeit `AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar
def linkRuh : String := docs `AustrianLawLean.AlVG.Ruhen `AustrianLawLean.AlVG.Ruhen.gebuehrtAb

def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Erstes Bild: Anspruch -/

structure LageA where
  /-- Ist das Arbeitsverhältnis beendet (oder nur mehr geringfügig)? -/
  beendet : Wertung := .offen
  /-- Sicher nirgends mehr beschäftigt, auch nicht geringfügig? -/
  keinJob : Wertung := .offen
  /-- Können und dürfen Sie arbeiten, sind Sie arbeitsfähig und arbeitswillig? -/
  verfuegbar : Wertung := .offen
  /-- Ist es der erste Antrag? -/
  erstmalig : Wertung := .offen
  /-- Sind die Wochen für den ersten Antrag erfüllt? -/
  genugErst : Wertung := .offen
  /-- Sind die Wochen für einen weiteren Antrag erfüllt? -/
  genugWieder : Wertung := .offen
  /-- Schon beantragt? -/
  beantragt : Wertung := .offen

inductive BlattA where
  | nichtArbeitslos
  | geringWeiter
  | nichtVerfuegbar
  | wochenFehlen
  | beantragen
  | pruefen
  deriving DecidableEq, Repr

def ruhenOderAntrag : Baum LageA BlattA :=
  sicherJa "antrag" "Haben Sie beim AMS schon\nbeantragt?" LageA.beantragt "NOR40262563" linkRuh (.blatt .pruefen) (.blatt .beantragen)

def anspruchBaum : Baum LageA BlattA :=
  sicherNein "beendet" "Ist Ihre Beschäftigung\n(über geringfügig) zu\nEnde?" LageA.beendet "NOR40273685" linkArbl (.blatt .nichtArbeitslos)
    (sicherJa "nirg" "Arbeiten Sie sicher\nnirgends mehr, auch nicht\ngeringfügig?" LageA.keinJob "NOR40273685" linkGer
    (sicherNein "verf" "Können Sie arbeiten,\nmindestens 20 Stunden pro\nWoche (16 mit Kind bis 10\noder behindert, ohne\nlängere Betreuung), und\nsind Sie bereit?" LageA.verfuegbar "NOR40223006" linkArbl (.blatt .nichtVerfuegbar)
      (sicherJa "erst" "Stellen Sie zum ersten\nMal den Antrag?" LageA.erstmalig "NOR40210695" linkAnw
        (sicherNein "w1" "52 Wochen versichert in\nden letzten 2 Jahren?\n(Unter 25: auch 26 im\nletzten Jahr.)" LageA.genugErst "NOR40210695" linkAnw (.blatt .wochenFehlen) ruhenOderAntrag)
        (sicherNein "w2" "28 Wochen versichert im\nletzten Jahr, oder 52 in\n2 Jahren?" LageA.genugWieder "NOR40210695" linkAnw (.blatt .wochenFehlen) ruhenOderAntrag)))
    (.blatt .geringWeiter))

def BlattA.kasten : BlattA → Kasten
  | .nichtArbeitslos => { id := "a-nicht", text := "Solange Sie mehr als\ngeringfügig beschäftigt\nsind, gibt es kein\nArbeitslosengeld (Zuverdienst:\nBild 3).", nor := "NOR40273685", url := linkArbl }
  | .geringWeiter => { id := "a-ger", text := "Offen: Ein geringfügiger\nJob, der weiterläuft, ist\nnur in Ausnahmen erlaubt\n(Bild 3). Trotzdem sofort\nbeantragen und den Job\ndem AMS melden.", nor := "NOR40273685", url := linkGer }
  | .nichtVerfuegbar => { id := "a-verf", text := "Dann kein\nArbeitslosengeld. Bei\nKrankheit: fragen Sie die\nKrankenkasse. Sonst das\nAMS. Gegen einen Bescheid:\nBeschwerde in 4 Wochen.", nor := "NOR40223006", url := linkArbl }
  | .wochenFehlen => { id := "a-wochen", text := "Offen: Manche Zeiten (z.\nB. Krankengeld, Karenz,\nPräsenzdienst) verlängern\nden Zeitraum. Trotzdem\nbeantragen und das AMS\nrechnen lassen. Bescheid:\n4 Wochen Beschwerdefrist.", nor := "NOR40210695", url := linkAnw }
  | .beantragen => { id := "a-jetzt", text := "Sofort beantragen, am\nersten Tag ohne Arbeit\n(Wochenende oder\nFeiertag: am nächsten\nWerktag). Vorher gibt es\nkein Geld.", nor := "NOR40262563", url := linkRuh }
  | .pruefen => { id := "a-ruht", text := "Das AMS entscheidet. Läuft\nnoch Kündigungsentschädigung\noder Urlaubsersatz, ruht das\nGeld; ist das strittig oder\nnicht bezahlt, gibt es einen\nVorschuss. Bescheid: 4\nWochen Beschwerdefrist.", nor := "NOR40262563", url := linkRuh }

/-! ## Zweites Bild: Bezugsdauer -/

structure LageD where
  reha : Wertung := .offen
  /-- 50 Jahre oder älter und 468 Wochen in 15 Jahren? -/
  fuenfzig : Wertung := .offen
  /-- 40 Jahre oder älter und 312 Wochen in zehn Jahren? -/
  vierzig : Wertung := .offen
  /-- 156 Wochen insgesamt? -/
  dreiJahre : Wertung := .offen

/-- Die Lage aus der Vorgeschichte. -/
def LageD.aus (v : Vorzeiten) : LageD :=
  { reha := Wertung.ofBool v.rehabilitation, fuenfzig := Wertung.ofBool (decide (468 ≤ v.wochen15Jahre ∧ 50 ≤ v.alter)),
    vierzig := Wertung.ofBool (decide (312 ≤ v.wochen10Jahre ∧ 40 ≤ v.alter)), dreiJahre := Wertung.ofBool (decide (156 ≤ v.wochenGesamt)) }

inductive BlattD where
  | w78 | w52 | w39 | w30 | w20
  deriving DecidableEq, Repr

def dauerBaum : Baum LageD BlattD :=
  sicherJa "reha" "Berufliche Rehabilitation\nabsolviert (seit 2011)?" LageD.reha "NOR40262564" linkDauer (.blatt .w78)
    (sicherJa "d50" "Mindestens 50 Jahre alt\nund 468 Wochen versichert\nin den letzten 15 Jahren?" LageD.fuenfzig "NOR40262564" linkDauer (.blatt .w52)
      (sicherJa "d40" "Mindestens 40 Jahre alt\nund 312 Wochen versichert\nin den letzten 10 Jahren?" LageD.vierzig "NOR40262564" linkDauer (.blatt .w39)
        (sicherJa "d3" "Insgesamt 156 Wochen (3\nJahre) versichert?" LageD.dreiJahre "NOR40262564" linkDauer (.blatt .w30) (.blatt .w20))))

def BlattD.wochen : BlattD → Nat
  | .w78 => 78 | .w52 => 52 | .w39 => 39 | .w30 => 30 | .w20 => 20

def BlattD.kasten : BlattD → Kasten
  | .w78 => { id := "d78", text := "78 Wochen", nor := "NOR40262564", url := linkDauer }
  | .w52 => { id := "d52", text := "52 Wochen", nor := "NOR40262564", url := linkDauer }
  | .w39 => { id := "d39", text := "39 Wochen", nor := "NOR40262564", url := linkDauer }
  | .w30 => { id := "d30", text := "30 Wochen", nor := "NOR40262564", url := linkDauer }
  | .w20 => { id := "d20", text := "Mindestens 20 Wochen. Sind\nSie unsicher, fragen Sie\nbeim AMS nach Ihren\nZeiten.", nor := "NOR40262564", url := linkDauer }

/-! ## Drittes Bild: Zuverdienst -/

structure LageZ where
  /-- Höchstens geringfügig (bis 551,10 € im Monat)? -/
  gering : Wertung := .offen
  /-- Z 1: seit 26 Wochen neben einer vollversicherten Beschäftigung und fortgeführt? -/
  nebenVoll : Wertung := .offen
  /-- Z 2: erst nach 365 Bezugstagen begonnen (höchstens 26 Wochen)? -/
  nachJahr : Wertung := .offen
  /-- Z 3: erst nach 365 Bezugstagen begonnen und 50, begünstigt behindert oder mit Behindertenpass? -/
  nachJahr50 : Wertung := .offen
  /-- Z 4: nach 52 Wochen Krankheit (höchstens 26 Wochen)? -/
  krank : Wertung := .offen
  /-- Z 5: während einer AMS-Schulung (mindestens vier Monate und 25 Stunden)? -/
  schulung : Wertung := .offen

inductive BlattZ where
  | zuViel | ok26 | okNeben | ok50 | okSchulung | nein
  deriving DecidableEq, Repr

def zuverdienstBaum : Baum LageZ BlattZ :=
  sicherNein "gering" "Verdienen Sie höchstens\n551,10 € im Monat?" LageZ.gering "NOR40273685" linkGer (.blatt .zuViel)
    (sicherJa "z1" "Hatten Sie den Nebenjob\nschon 26 Wochen neben\nIhrer Hauptstelle und\nführen ihn weiter?" LageZ.nebenVoll "NOR40273685" linkGer (.blatt .okNeben)
      (sicherJa "z3" "Job erst nach 365 Tagen\nArbeitslosengeld begonnen\nund 50 oder älter,\nbegünstigt behindert oder\nmit Behindertenpass?" LageZ.nachJahr50 "NOR40273685" linkGer (.blatt .ok50)
        (sicherJa "z2" "Job erst nach 365 Tagen\nArbeitslosengeld\nbegonnen?" LageZ.nachJahr "NOR40273685" linkGer (.blatt .ok26)
          (sicherJa "z4" "Job erst nach 52 Wochen\nKrankheit (Kranken- oder\nReha-Geld) begonnen?" LageZ.krank "NOR40273685" linkGer (.blatt .ok26)
            (sicherJa "z5" "AMS-Schulung von mind. 4\nMonaten und 25 Stunden pro\nWoche?" LageZ.schulung "NOR40273685" linkGer (.blatt .okSchulung) (.blatt .nein))))))

def BlattZ.kasten : BlattZ → Kasten
  | .zuViel => { id := "z-viel", text := "Dann sind Sie nicht\narbeitslos. Kein\nArbeitslosengeld. Sofort\ndem AMS melden.", nor := "NOR40273685", url := linkArbl }
  | .okNeben => { id := "z-neben", text := "Erlaubt. Dem AMS melden.", nor := "NOR40273685", url := linkGer }
  | .ok50 => { id := "z-50", text := "Erlaubt. Dem AMS melden.\n(Ohne zeitliche Grenze.)", nor := "NOR40273685", url := linkGer }
  | .ok26 => { id := "z-26", text := "Erlaubt für höchstens 26\nWochen. Dem AMS melden.\nDanach endet die Ausnahme.", nor := "NOR40273685", url := linkGer }
  | .okSchulung => { id := "z-sch", text := "Während der Schulung\nerlaubt. Dem AMS melden.", nor := "NOR40273685", url := linkGer }
  | .nein => { id := "z-nein", text := "Offen: Seit 2026 nur noch\nin diesen Fällen erlaubt.\nSonst Geld weg, auch\nRückforderung. Vorher das\nAMS fragen.", nor := "NOR40273685", url := linkGer }

def anspruchDiagramm : Diagramm := zeichnen "Arbeitslosengeld: habe ich Anspruch?" BlattA.kasten anspruchBaum
def dauerDiagramm : Diagramm := zeichnen "Arbeitslosengeld: wie lange?" BlattD.kasten dauerBaum
def zuverdienstDiagramm : Diagramm := zeichnen "Arbeitslos und dazuverdienen?" BlattZ.kasten zuverdienstBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Hat alles andere ein sicheres Ja, führt der Weg genau dann zum Antrag, wenn die Anwartschaft des Modells erfüllt ist, für jedes Alter und jede Beschäftigungszeit. -/
theorem anwartschaft_wie_modell (erstmalig : Bool) (alter : Nat) (z : Zeiten) :
    auswerten { beendet := .ja, keinJob := .ja, verfuegbar := .ja, erstmalig := Wertung.ofBool erstmalig, beantragt := .nein,
                genugErst := Wertung.ofBool (anwartschaft true alter z), genugWieder := Wertung.ofBool (anwartschaft false alter z) } anspruchBaum =
      (if anwartschaft erstmalig alter z then .beantragen else .wochenFehlen) := by
  cases erstmalig <;> cases h1 : anwartschaft true alter z <;> cases h2 : anwartschaft false alter z <;>
    simp [anspruchBaum, ruhenOderAntrag, sicherJa, sicherNein, auswerten, Wertung.ofBool]

/-- **Satz:** Das zweite Bild nennt für jede Vorgeschichte genau die Bezugsdauer des Modells. -/
theorem dauer_wie_modell (v : Vorzeiten) : (auswerten (LageD.aus v) dauerBaum).wochen = bezugsdauer v := by
  unfold LageD.aus bezugsdauer
  by_cases h1 : v.rehabilitation = true <;> by_cases h2 : 468 ≤ v.wochen15Jahre ∧ 50 ≤ v.alter <;>
    by_cases h3 : 312 ≤ v.wochen10Jahre ∧ 40 ≤ v.alter <;> by_cases h4 : 156 ≤ v.wochenGesamt <;>
    simp [h1, h2, h3, h4, dauerBaum, sicherJa, auswerten, Wertung.ofBool, BlattD.wochen]

/-- Die Lage des dritten Bildes für einen Job, der nach `bt` Bezugstagen begonnen hat. -/
def lageNachBezug (bt alter : Nat) (beguenstigtOderPass : Bool) : LageZ :=
  { gering := .ja, nebenVoll := .nein, nachJahr50 := Wertung.ofBool (decide (365 ≤ bt) && (decide (50 ≤ alter) || beguenstigtOderPass)),
    nachJahr := Wertung.ofBool (decide (365 ≤ bt)), krank := .nein, schulung := .nein }

/-- **Satz:** Bild 3 sagt ‚ohne Grenze‘ genau dann, wenn das Modell die Ausnahme der Z 3 kennt (erst nach 365 Bezugstagen begonnen, 50 oder begünstigt behindert oder mit Pass);
der Kasten ‚26 Wochen‘ gehört zur Z 2; ein früher begonnener Job führt zum Kasten ‚offen‘. -/
theorem zuverdienst_wie_modell (bt alter : Nat) (b : Bool) :
    (auswerten (lageNachBezug bt alter b) zuverdienstBaum = .ok50 ↔
      AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar (.nachBezugBesonders bt alter b) = true) ∧
    (auswerten (lageNachBezug bt alter b) zuverdienstBaum = .ok26 →
      AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar (.nachBezug bt 26) = true) ∧
    (bt < 365 → auswerten (lageNachBezug bt alter b) zuverdienstBaum = .nein) := by
  by_cases h1 : 365 ≤ bt <;> by_cases h2 : 50 ≤ alter <;> cases b <;>
    simp [lageNachBezug, zuverdienstBaum, sicherNein, sicherJa, auswerten, Wertung.ofBool, AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar, h1, h2] <;> omega

/-- **Satz:** ‚Erlaubt‘ wegen des Nebenjobs neben der Hauptstelle steht in Bild 3 genau dann, wenn das Modell die 26 Wochen erfüllt sieht; die Grenze ist 551,10 Euro,
und die Schwellen der Z 4 und 5 stehen im Modell. -/
theorem neben_wie_modell (w : Nat) :
    (auswerten { gering := .ja, nebenVoll := Wertung.ofBool (decide (26 ≤ w)) } zuverdienstBaum = .okNeben ↔
      AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar (.nebenVollversicherung w) = true) ∧
    AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 = 55110 ∧
    AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar (.nachErkrankung 52 26) = true ∧
    AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar (.waehrendSchulung 4 25) = true := by
  refine ⟨?_, by decide, by decide, by decide⟩
  by_cases h : 26 ≤ w <;>
    simp [zuverdienstBaum, sicherNein, sicherJa, auswerten, Wertung.ofBool, AustrianLawLean.AlVG.Arbeitslosigkeit.geringfuegigVereinbar, h]

/-- **Satz:** Die Höhe: mindestens ein Dreißigstel des Richtsatzes 2026 (1 308,39 €), das sind 43,61 € am Tag, soweit die Obergrenze es zulässt. -/
theorem mindesttag_2026 : AustrianLawLean.AlVG.Arbeitslosengeld.mindestTag 130839 = 4361 := by decide

theorem alg_jedes_blatt :
    (∀ b : BlattA, b ∈ anspruchBaum.blaetter) ∧ (∀ b : BlattD, b ∈ dauerBaum.blaetter) ∧ (∀ b : BlattZ, b ∈ zuverdienstBaum.blaetter) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem alg_anfang :
    anspruchDiagramm.knoten.head?.map (·.id) = some "beendet" ∧ dauerDiagramm.knoten.head?.map (·.id) = some "reha" ∧
    zuverdienstDiagramm.knoten.head?.map (·.id) = some "gering" := by
  decide +kernel

theorem alg_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true ∧ alleKnotenVerlinkt zuverdienstDiagramm = true := by
  decide +kernel

theorem alg_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt ∧ zuverdienstDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.AlVG.DiagrammArbeitslosengeld
