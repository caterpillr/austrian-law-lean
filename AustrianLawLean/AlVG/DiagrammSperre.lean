import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AlVG.Sanktionen
import AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Entscheidungsbaum ‚Sperre vom AMS: Wann und wie lange?‘

Drei Bilder: (1) Ende des Arbeitsverhältnisses (§ 11 AlVG, `NOR40095433`); (2) abgelehnte Stelle oder Schulung (§ 10 AlVG, `NOR40144543`); (3) Bescheid und
Beschwerde (§ 47 AlVG, `NOR40251684`; § 7 Abs 4 VwGVG; Vorlageantrag § 15 Abs 1 VwGVG, `NOR40235309`, AlVG § 56 Abs 2, `NOR40168302`). Stand 29. Dezember 2026. Die Dauer kommt aus `AlVG.Sanktionen`, die Beschwerdefrist aus `VwGVG.Beschwerde`.

## Rechtsprechung

* **VwGH 2012/10/0218** (22. 4. 2015): Eine freiwillige Lösung liegt an sich vor, wenn der Arbeitnehmer selbst gekündigt, den vorzeitigen Austritt erklärt oder eine
  einvernehmliche Auflösung initiiert hat; Nachsichtsgründe sind zunächst die Austrittsgründe des Arbeitsvertragsrechts. Nur als Rechtssatz gelesen.

## Befunde

* **Befund:** Die Sperre nach § 11 endet am 28. Tag, der Verlust nach § 10 dauert sechs oder acht Wochen (`sperrdauer_wie_modell`).

## Zweifel

* Ob eine vom Arbeitgeber angeregte einvernehmliche Auflösung zur Sperre führt, ist hier offen gelassen.

## Nicht modelliert

* Zumutbarkeit im Einzelnen (§ 9, `AlVG.Zumutbarkeit`), Nachschulung des § 10 Abs 4, Streik (§ 13), Kontrollmeldungen (§ 49).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 47 AlVG (Entscheidungsbaum zur Sperre) | `sperre_jedes_blatt`, `sperrdauer_wie_modell`, `sperre_vorsicht`, `vorlage_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.AlVG.DiagrammSperre

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkEnde : String := docs `AustrianLawLean.AlVG.Sanktionen `AustrianLawLean.AlVG.Sanktionen.sperrfristEnde
def linkNachsicht : String := docs `AustrianLawLean.AlVG.Sanktionen `AustrianLawLean.AlVG.Sanktionen.sperrfristNachsicht
def linkDauer : String := docs `AustrianLawLean.AlVG.Sanktionen `AustrianLawLean.AlVG.Sanktionen.mindestdauerWochen
def linkBeschw : String := docs `AustrianLawLean.VwGVG.Beschwerde `AustrianLawLean.VwGVG.Beschwerde.beschwerdefristWochen
def linkVorlage : String := docs `AustrianLawLean.VwGVG.Vorverfahren `AustrianLawLean.VwGVG.Vorverfahren.vorlageantragFristEnde
def linkVerf : String := docs `AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren `AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren.antragGestelltAm

def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Erstes Bild: Ende des Arbeitsverhältnisses -/

structure LageE where
  /-- Selbst gekündigt, ausgetreten oder einvernehmliche Auflösung angeregt? -/
  selbst : Wertung := .offen
  /-- Entlassung wegen eigenen Verschuldens? -/
  verschuldet : Wertung := .offen
  /-- Einvernehmlich auf Wunsch des Arbeitgebers? -/
  einvernehmlich : Wertung := .offen
  /-- Hat der Arbeitgeber gekündigt oder lief die Befristung ab? -/
  arbeitgeber : Wertung := .offen
  /-- Wichtiger Grund für eine Nachsicht? -/
  wichtig : Wertung := .offen

inductive BlattE where
  | keine
  | sperre
  | nachsicht
  | offenEinv
  | offen
  deriving DecidableEq, Repr

def nachsichtFrage : Baum LageE BlattE :=
  sicherJa "wichtig" "Wichtiger Grund? (Neue\nStelle, Gesundheit,\nAustrittsgrund, drohende\nÜberschuldung, Saisonende)" LageE.wichtig "NOR40095433" linkNachsicht
    (.blatt .nachsicht) (.blatt .sperre)

def endeBaum : Baum LageE BlattE :=
  sicherJa "selbst" "Selbst gekündigt,\nausgetreten oder die\neinvernehmliche Auflösung\nangeregt?" LageE.selbst "NOR40095433" linkEnde nachsichtFrage
    (sicherJa "schuld" "Wegen eigenem Verschulden\nfristlos entlassen?" LageE.verschuldet "NOR40095433" linkEnde nachsichtFrage
      (sicherJa "einv" "Einvernehmlich, weil der\nArbeitgeber es wollte?" LageE.einvernehmlich "NOR40095433" linkEnde (.blatt .offenEinv)
        (sicherJa "ag" "Hat der Arbeitgeber\ngekündigt oder lief die\nBefristung ab?" LageE.arbeitgeber "NOR40095433" linkEnde (.blatt .keine) (.blatt .offen))))

def BlattE.kasten : BlattE → Kasten
  | .keine => { id := "e-keine", text := "Keine Sperre wegen des\nEndes. Sofort beim AMS\nbeantragen. Doch ein\nSperrbescheid: 4 Wochen\nBeschwerde. Kündigung\nanfechten: meist 2 Wochen\nab Zugang.", nor := "NOR40095433", url := linkEnde }
  | .sperre => { id := "e-sperre", text := "Vier Wochen kein Geld, ab\ndem Tag des Endes. Antrag\ntrotzdem sofort stellen.\nVielleicht doch ein guter\nGrund? Dem AMS nennen.\nGegen den Bescheid:\nBeschwerde in 4 Wochen\n(Bild 3).", nor := "NOR40095433", url := linkEnde }
  | .nachsicht => { id := "e-nach", text := "Nachsicht verlangen und\nBelege mitbringen. Dann\nentfällt die Sperre ganz\noder zum Teil. Gegen den\nBescheid: 4 Wochen.", nor := "NOR40095433", url := linkNachsicht }
  | .offenEinv => { id := "e-einv", text := "Offen: Entscheidend ist,\nwer die Auflösung wollte.\nFesthalten, am besten\nschriftlich. Antrag beim\nAMS trotzdem sofort.\nBescheid: 4 Wochen\nBeschwerde.", nor := "NOR40095433", url := linkEnde }
  | .offen => { id := "e-offen", text := "Offen: Schildern Sie dem\nAMS genau, wie es geendet\nhat. Antrag trotzdem\nsofort. Bescheid: 4 Wochen\nBeschwerde. Zur AK.", nor := "NOR40095433", url := linkEnde }

/-! ## Zweites Bild: Stelle, Schulung, Maßnahme, Bewerbungen -/

structure LageS where
  /-- Abgelehnt, vereitelt oder Bemühungen nicht nachgewiesen? -/
  verletzt : Wertung := .offen
  /-- Gibt es sicher einen wichtigen Grund (etwa: Stelle unzumutbar)? -/
  grund : Wertung := .offen
  /-- Erste Pflichtverletzung seit der letzten Anwartschaft? -/
  erstes : Wertung := .offen

inductive BlattS where
  | keine
  | unzumutbar
  | sechs
  | acht
  | sechsOderAcht
  deriving DecidableEq, Repr

def weigerungBaum : Baum LageS BlattS :=
  sicherNein "verletzt" "Stelle, Schulung oder\nMaßnahme vom AMS abgelehnt\noder vereitelt, oder keine\nBewerbungen nachgewiesen?" LageS.verletzt "NOR40144543" linkDauer
    (.blatt .keine)
    (sicherJa "zumut" "Hatten Sie sicher einen\nwichtigen Grund (z. B.\nStelle unzumutbar)?" LageS.grund "NOR40144543" linkDauer (.blatt .unzumutbar)
      (.fragen3 "erste" "Ist es das erste Mal seit\nIhrer letzten\nAnwartschaft?" LageS.erstes "NOR40144543" linkDauer
        (.blatt .sechs) (.blatt .acht) (.blatt .sechsOderAcht)))

def BlattS.wochen : BlattS → Option Nat
  | .sechs => some 6
  | .acht => some 8
  | _ => none

def BlattS.kasten : BlattS → Kasten
  | .keine => { id := "s-keine", text := "Keine Sperre aus diesem\nGrund. Kommt doch ein\nBescheid: Beschwerde in 4\nWochen.", nor := "NOR40144543", url := linkDauer }
  | .unzumutbar => { id := "s-unz", text := "Dann keine Sperre. Gründe\nsofort nennen, am besten\nschriftlich mit Belegen.\nBescheid: 4 Wochen.", nor := "NOR40144543", url := linkDauer }
  | .sechs => { id := "s-6", text := "Kein Geld solange Sie sich\nweigern, mindestens 6\nWochen. Nachsicht möglich,\nz. B. bei neuer Arbeit.\nBescheid: Beschwerde in 4\nWochen.", nor := "NOR40144543", url := linkDauer }
  | .acht => { id := "s-8", text := "Kein Geld solange Sie sich\nweigern, mindestens 8\nWochen. Nachsicht möglich,\nz. B. bei neuer Arbeit.\nBescheid: Beschwerde in 4\nWochen.", nor := "NOR40144543", url := linkDauer }
  | .sechsOderAcht => { id := "s-68", text := "Offen: mindestens 6 Wochen\n(erstes Mal) oder 8\nWochen. Beschwerde: 4\nWochen ab Zustellung des\nBescheids.", nor := "NOR40144543", url := linkDauer }

/-! ## Drittes Bild: Bescheid und Beschwerde -/

structure LageB where
  /-- Ist es die Antwort auf die eigene Beschwerde (Beschwerdevorentscheidung)? -/
  bve : Wertung := .offen
  /-- Bescheid bekommen? -/
  bescheid : Wertung := .offen
  /-- Seit Zustellung sicher mehr als vier Wochen vergangen? -/
  spaet : Wertung := .offen
  /-- Nur eine Mitteilung bekommen? -/
  mitteilung : Wertung := .offen

inductive BlattB where
  | vorlage
  | beschwerde
  | verspaetet
  | verlangen
  | unklar
  deriving DecidableEq, Repr

def bescheidBaum : Baum LageB BlattB :=
  sicherNein "bve" "Ist es schon die Antwort\nauf Ihre Beschwerde\n(Beschwerdevorentscheidung)?" LageB.bve "NOR40235309" linkVorlage
    (sicherJa "bescheid" "Haben Sie einen Bescheid\ndes AMS bekommen?" LageB.bescheid "NOR40251684" linkVerf
    (sicherJa "spaet" "Sind seit der Zustellung\nschon mehr als vier Wochen\nvorbei?" LageB.spaet "NOR40251684" linkBeschw (.blatt .verspaetet) (.blatt .beschwerde))
    (sicherJa "mitt" "Haben Sie nur eine\nMitteilung bekommen?" LageB.mitteilung "NOR40251684" linkVerf (.blatt .verlangen) (.blatt .unklar)))
    (.blatt .vorlage)

def BlattB.kasten : BlattB → Kasten
  | .vorlage => { id := "b-vorl", text := "Ist es die Antwort auf\nIhre Beschwerde:\nVorlageantrag beim AMS\nbinnen 2 Wochen ab\nZustellung. Im Zweifel\nbinnen 2 Wochen handeln.\nAK hilft.", nor := "NOR40235309", url := linkVorlage }
  | .beschwerde => { id := "b-beschw", text := "Beschwerde binnen 4 Wochen\nab Zustellung, schriftlich\nbeim AMS. Sagen Sie, was\nfalsch ist. AK hilft.", nor := "NOR40251684", url := linkBeschw }
  | .verspaetet => { id := "b-spaet", text := "Offen: Meist zu spät. Gab\nes ein Hindernis? Dann\nbinnen 2 Wochen nach dessen\nWegfall Wiedereinsetzung\nbeantragen. Sofort zur AK.", nor := "NOR40251684", url := linkBeschw }
  | .verlangen => { id := "b-verl", text := "Bescheid binnen 3 Monaten\nab Zustellung der\nMitteilung verlangen.\nSonst ist die Sache\nerledigt.", nor := "NOR40251684", url := linkVerf }
  | .unklar => { id := "b-unkl", text := "Verlangen Sie einen\nBescheid, am besten\nschriftlich. Ohne ihn\nkeine Beschwerde. Antrag\nbeim AMS trotzdem stellen.", nor := "NOR40251684", url := linkVerf }

def endeDiagramm : Diagramm := zeichnen "Sperre nach dem Ende der Arbeit?" BlattE.kasten endeBaum
def weigerungDiagramm : Diagramm := zeichnen "Sperre wegen abgelehnter Stelle oder Schulung" BlattS.kasten weigerungBaum
def bescheidDiagramm : Diagramm := zeichnen "Sperre: was tun gegen den Bescheid?" BlattB.kasten bescheidBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Bild 2 nennt beim ersten Mal und danach genau die Mindestdauer des Modells; die 28 Tage nach § 11 und die vier Wochen Beschwerdefrist stehen im Modell. -/
theorem sperrdauer_wie_modell (n : Nat) (h : 1 ≤ n) :
    (auswerten { verletzt := .ja, grund := .nein, erstes := Wertung.ofBool (decide (n = 1)) } weigerungBaum).wochen =
      AustrianLawLean.AlVG.Sanktionen.mindestdauerWochen n false ∧
    AustrianLawLean.AlVG.Sanktionen.sperrfristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 28⟩ ∧
    AustrianLawLean.VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 := by
  refine ⟨?_, by decide +kernel, by decide⟩
  by_cases hn : n = 1
  · subst hn; rfl
  · have h0 : n ≠ 0 := by omega
    have hd : Wertung.ofBool (decide (n = 1)) = .nein := by simp [hn, Wertung.ofBool]
    have hm : AustrianLawLean.AlVG.Sanktionen.mindestdauerWochen n false = some 8 := by simp [AustrianLawLean.AlVG.Sanktionen.mindestdauerWochen, h0, hn]
    rw [hd, hm]; rfl

/-- **Satz:** Ist es die Antwort auf die Beschwerde, führt Bild 3 zum Vorlageantrag, und das Modell rechnet dafür zwei Wochen ab Zustellung. -/
theorem vorlage_wie_modell (k : AustrianLawLean.AVG.Fristen.Kalender) (zugestellt : AustrianLawLean.AVG.Fristen.Tag) :
    auswerten { bve := .ja } bescheidBaum = .vorlage ∧
    AustrianLawLean.VwGVG.Vorverfahren.vorlageantragFristEnde k zugestellt = AustrianLawLean.AVG.Fristen.fristEndeWochen k zugestellt 2 := by
  exact ⟨rfl, rfl⟩

/-- **Satz:** ‚Keine Sperre‘ und ‚zu spät‘ kommen nie aus einem ‚weiß nicht‘. -/
theorem sperre_vorsicht (l : LageE) (b : LageB) :
    (l.arbeitgeber = .offen → auswerten l endeBaum ≠ .keine) ∧ (b.spaet = .offen → auswerten b bescheidBaum ≠ .verspaetet) := by
  obtain ⟨s, v, e, a, w⟩ := l
  obtain ⟨p, d, sp, m⟩ := b
  constructor
  · intro h; subst h
    cases s <;> cases v <;> cases e <;> cases w <;> simp [endeBaum, nachsichtFrage, sicherJa, auswerten]
  · intro h; subst h
    cases p <;> cases d <;> cases m <;> simp [bescheidBaum, sicherJa, sicherNein, auswerten]

theorem sperre_jedes_blatt :
    (∀ b : BlattE, b ∈ endeBaum.blaetter) ∧ (∀ b : BlattS, b ∈ weigerungBaum.blaetter) ∧ (∀ b : BlattB, b ∈ bescheidBaum.blaetter) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem sperre_anfang :
    endeDiagramm.knoten.head?.map (·.id) = some "selbst" ∧ weigerungDiagramm.knoten.head?.map (·.id) = some "verletzt" ∧
    bescheidDiagramm.knoten.head?.map (·.id) = some "bve" := by
  decide +kernel

theorem sperre_offen_sichtbar : offeneGezeichnet BlattS.kasten [weigerungBaum] = true := by decide +kernel

theorem sperre_verlinkt : alleKnotenVerlinkt endeDiagramm = true ∧ alleKnotenVerlinkt weigerungDiagramm = true ∧ alleKnotenVerlinkt bescheidDiagramm = true := by
  decide +kernel

theorem sperre_wohlgeformt : endeDiagramm.Wohlgeformt ∧ weigerungDiagramm.Wohlgeformt ∧ bescheidDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.AlVG.DiagrammSperre
