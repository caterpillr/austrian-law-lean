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
* **Befund:** Nach einem Widerspruch endet die Frist des Arbeitnehmers frühestens drei Wochen nach dem Zugang (`widerspruch_sicherer_tag`), wenn der Betriebsrat nicht vor dem Zugang verständigt wurde; sonst früher.

## Zweifel

* Bild 1 rät bei unbekannter Stellung des Betriebsrats zu zwei Wochen ab Zugang. Nach einem Widerspruch wäre diese Klage früh; RS0115701 sagt, dass sie das nicht schadet.
* § 15 AVRAG nennt keine Frist für die Anfechtung. Der Baum sagt deshalb ‚sofort‘.

## Nicht modelliert

* Die Abwägungen (wesentliche Interessen, Rechtfertigung, Sozialvergleich) bleiben offen.
* Kleinbetriebe (unter fünf Arbeitnehmern): ob eine Kündigung aus anstößigem Grund nach § 879 ABGB nichtig ist, sagt dieser Baum nicht.
* Öffentlicher Dienst, Land- und Forstwirtschaft, private Haushalte: eigene Regeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 107 ArbVG (Entscheidungsbaum zur Kündigungsanfechtung) | `anfechtung_jedes_blatt`, `zwei_wochen_wie_modell`, `ohne_br_wie_modell`, `widerspruch_sicherer_tag`, `nicht_sozialwidrig_wie_modell`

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
  .frage { id := "stellung", text := "Was hat der\nBetriebsrat zur\ngeplanten Kündigung\ngesagt?", zahl := 4,
           antwort := fun i => if i = 0 then "widersprochen" else if i = 1 then "zugestimmt" else if i = 2 then "nichts oder\nunklar" else "weiß ich\nnicht",
           wert := fun l => stelleStellung l.stellung, nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
    fun i => if i = 0 then ja else if i = 1 then nein else if i = 2 then zu else unbekannt

/-- Der Teil mit Betriebsrat (eigenes Bild). -/
def brBaum : Baum LageW BlattW :=
  stellungFrage
    (sicherJa "verl" "Haben Sie dem\nBetriebsrat gesagt,\ndass er die Kündigung\nanfechten soll?" LageW.verlangt "NOR40245727" (linkVerf `anfechtungsfrist)
      (.blatt .brVerlangt) (.blatt .brVerlangen))
    (.blatt .brZustimmung) (.blatt .brKeine) (.blatt .brStellungUnklar)

/-- Der Weg bis zum Betriebsrat; `mitBr` kommt, wenn es einen gibt. -/
def obenBaum (mitBr : Baum LageW BlattW) : Baum LageW BlattW :=
  sicherJa "amt" "Arbeiten Sie für eine\nBehörde, in Land- oder\nForstwirtschaft oder\nin einem Haushalt?" LageW.ausgenommen "NOR40047754" (linkVerf `brLage)
    (.blatt .ausnahmeBetrieb)
    (sicherJa "sonder" "Schwanger, in Karenz,\nbeim Heer, behindert\nmit Bescheid,\nBetriebsrat oder\nSterbebegleitung?" LageW.besonderer "NOR40245727" (linkAnf `ausgang)
      (.blatt .sonderschutz)
      (sicherJa "leit" "Stellen Sie selbst Leute\nein und entscheiden über\nden ganzen Betrieb\n(nicht nur eine\nAbteilung)?" LageW.leitend "NOR12097004" (linkVerf `brLage)
        (.blatt .leitend)
        (.fragen3 "br" "Gibt es in Ihrem\nBetrieb einen\nBetriebsrat?" LageW.betriebsrat "NOR40091855" (linkVerf `brLage)
          mitBr
          (sicherNein "fuenf" "Arbeiten dort dauernd\nmindestens fünf Leute\nab 16 Jahren?" LageW.fuenf "NOR40091855" (linkVerf `brLage) (.blatt .klein) (.blatt .ohneBr))
          (.blatt .brUnklar))))

def wegBaum : Baum LageW BlattW := obenBaum brBaum
/-- Das gezeichnete erste Bild: Mit Betriebsrat geht es in Bild 2 weiter. -/
def wegBildBaum : Baum LageW BlattW := obenBaum (.blatt .weiterBr)

def BlattW.kasten : BlattW → Kasten
  | .weiterBr => { id := "w-br", text := "Ja: weiter in Bild 2\n(dort, was der\nBetriebsrat gesagt\nhat).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .ausnahmeBetrieb => { id := "w-amt", text := "Offen: Hier gelten\nandere Regeln. Fragen\nSie sofort AK oder\nGewerkschaft, die\nFrist kann kurz sein.", nor := "NOR40047754", url := linkVerf `brLage }
  | .sonderschutz => { id := "w-sonder", text := "Zuerst prüfen: Darf er\nüberhaupt kündigen?\n(Bild zum\nKündigungsschutz).\nTrotzdem die zwei\nWochen beachten.", nor := "NOR40245727", url := linkAnf `ausgang }
  | .leitend => { id := "w-leit", text := "Kein Schutz nach\ndiesem Gesetz für die\nLeitung. Im Zweifel\ntrotzdem binnen 2\nWochen klagen. Bild 4\nprüfen (dort oft 14\nTage).", nor := "NOR12097004", url := linkVerf `brLage }
  | .klein => { id := "w-klein", text := "Unter fünf Leuten gilt\ndiese Anfechtung\nnicht. Bild 4 prüfen\n(oft 14 Tage); sofort\nzur AK.", nor := "NOR40091855", url := linkVerf `brLage }
  | .ohneBr => { id := "w-ohne", text := "Klage beim\nArbeitsgericht binnen\n2 Wochen ab Zugang der\nKündigung. Weiter:\nBild 3.", nor := "NOR40123098", url := linkVerf `anfechtungsfrist }
  | .brUnklar => { id := "w-bru", text := "Sofort nachfragen.\nKlagen Sie vorsorglich\nbinnen 2 Wochen ab\nZugang und verlangen\nSie vom Betriebsrat\ndie Anfechtung.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brZustimmung => { id := "w-zu", text := "Klage binnen 2 Wochen\nab Zugang.\nSozialwidrigkeit fällt\nweg; verbotenes Motiv\nbleibt (Bild 3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brKeine => { id := "w-keine", text := "Klage binnen 2 Wochen\nab Zugang, ohne den\nVergleich mit anderen\nBeschäftigten (Bild\n3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brStellungUnklar => { id := "w-su", text := "Binnen 2 Wochen ab\nZugang klagen und\nzugleich vom\nBetriebsrat die\nAnfechtung verlangen.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brVerlangt => { id := "w-ja", text := "Der Betriebsrat hat 1\nWoche ab seiner\nVerständigung. Tut er\nnichts: sofort selbst\nklagen, sicher binnen 2\nWochen ab Zugang (Bild\n3).", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }
  | .brVerlangen => { id := "w-nein", text := "Heute noch verlangen,\nauch per E-Mail. Er hat\n1 Woche ab seiner\nVerständigung, danach\nSie 2 Wochen. Ohne\nVerlangen darf niemand\nklagen. Frühere\nGespräche können\nzählen. Länger her?\nSofort zur AK.", nor := "NOR40245727", url := linkVerf `anfechtungsfrist }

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
  sicherJa "entl" "Fristlos entlassen,\nund Sie haben dafür\nsicher einen schweren\nGrund gegeben?" LageG.entlassungsgrund "NOR12097081" linkEntl
    (.blatt .grund)
    (sicherJa "motiv" "Kam die Kündigung\nwegen zum Beispiel\nGewerkschaft,\nBetriebsrat,\nAnsprüchen, die Sie\ngeltend machen, oder\nEinberufung?" LageG.motiv "NOR40245727" (linkAnf `motivErfolgreich)
      (.blatt .motiv)
      (sicherNein "monate" "Seit mindestens 6\nMonaten in diesem\nBetrieb oder\nUnternehmen?" LageG.sechsMonate "NOR40245727" (linkAnf `sozial)
        (.blatt .kurz)
        (sicherJa "zust" "Hat der Betriebsrat\nder Kündigung\nausdrücklich\nzugestimmt?" LageG.zugestimmt "NOR40245727" (linkAnf `sozial)
          (.blatt .zustimmung)
          (sicherNein "inter" "Trifft Sie die\nKündigung schwer\n(Einkommen, Alter,\nneue Stelle)?" LageG.interessen "NOR40245727" (linkAnf `sozial)
            (.blatt .leicht) (.blatt .abwaegen)))))

def BlattG.kasten : BlattG → Kasten
  | .grund => { id := "g-grund", text := "Dann ist die\nEntlassung nicht\nanfechtbar. Bestreiten\nSie den Grund, klagen\nSie trotzdem binnen 2\nWochen.", nor := "NOR12097081", url := linkEntl }
  | .motiv => { id := "g-motiv", text := "Offen: Machen Sie den\nGrund glaubhaft. Zeigt\nder Arbeitgeber ein\nanderes,\nwahrscheinlicheres\nMotiv, verlieren Sie\ndiesen Weg. Nennen Sie\nauch die\nSozialwidrigkeit.", nor := "NOR40245727", url := linkAnf `motivErfolgreich }
  | .kurz => { id := "g-kurz", text := "Sozialwidrigkeit zählt\nnoch nicht. Es bleiben\nein verbotenes Motiv\n(Klage binnen 2 Wochen)\nund die anderen\nGesetze (Bild 4).", nor := "NOR40245727", url := linkAnf `sozial }
  | .zustimmung => { id := "g-zust", text := "Sozialwidrigkeit kann\ndas Gericht nicht\nprüfen. Ein verbotenes\nMotiv (Klage binnen 2\nWochen) und Bild 4\nbleiben möglich.", nor := "NOR40245727", url := linkAnf `sozial }
  | .leicht => { id := "g-leicht", text := "Ohne schwere Folgen\nist sie nicht\nsozialwidrig. Ob die\nFolgen schwer sind,\nurteilt das Gericht:\nlieber binnen 2 Wochen\nklagen.", nor := "NOR40245727", url := linkAnf `sozial }
  | .abwaegen => { id := "g-ab", text := "Offen: Das Gericht\nwägt ab. Der\nArbeitgeber muss\nGründe in Ihrer Person\noder im Betrieb\nbeweisen. Klagen Sie\nbinnen 2 Wochen ab\nZugang.", nor := "NOR40245727", url := linkAnf `sozial }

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
  sicherNein "beh" "Hat die Kündigung mit\neiner Behinderung zu\ntun (oder mit Ihrer\nBeschwerde darüber)?" LageA.behinderung "NOR40151330" linkBeinst
    (sicherNein "glb" "Mit Geschlecht, Alter,\nHerkunft, Religion,\nWeltanschauung,\nSexualität oder Ihrer\nBeschwerde darüber?" LageA.gleichbehandlung "NOR40151376" linkGlbg
      (sicherNein "avr" "Mit Dienstzettel,\nNebenjob, Weiterbildung,\nBildungs- oder\nPflegekarenz oder\nsolcher Teilzeit?" LageA.avrag "NOR40260836" linkAvrag
        (.blatt .keines) (.blatt .avrag))
      (.blatt .gleichbehandlung))
    (.blatt .behinderung)

def BlattA.kasten : BlattA → Kasten
  | .behinderung => { id := "a-beh", text := "Binnen 14 Tagen ab\nZugang: Schlichtung\nbeim\nSozialministeriumservice\nstarten. Klage erst\ndanach (auch bei\nmehreren Gründen).", nor := "NOR40157306", url := linkBeinst }
  | .gleichbehandlung => { id := "a-glb", text := "Klage binnen 14 Tagen\nab Zugang\n(Anfechtung). Auch\nohne Betriebsrat und\nim kleinen Betrieb.", nor := "NOR40151376", url := linkGlbg }
  | .avrag => { id := "a-avr", text := "Anfechtbar. Das Gesetz\nnennt keine Frist:\nsofort klagen, sicher\nbinnen 2 Wochen.\nBegründung binnen 5\nTagen schriftlich\nverlangen (bei\nDienstzettel, Nebenjob,\nWeiterbildung, Pflege,\nAngehörigen).", nor := "NOR40260836", url := linkAvrag }
  | .keines => { id := "a-kein", text := "Diese Gesetze helfen\nhier nicht. Bild 1 bis\n3 gelten (2 Wochen);\nfragen Sie AK oder\nGewerkschaft.", nor := "NOR40245727", url := linkAnf `ausgang }

/-! ## Die Bilder -/

def wegDiagramm : Diagramm := zeichnen "Gekündigt: welcher Weg und wie lange?" BlattW.kasten wegBildBaum
def brDiagramm : Diagramm := zeichnen "Gekündigt: Es gibt einen Betriebsrat" BlattW.kasten brBaum
def grundDiagramm : Diagramm := zeichnen "Gekündigt: was prüft das Gericht?" BlattG.kasten grundBaum
def andereDiagramm : Diagramm := zeichnen "Gekündigt: andere Gesetze" BlattA.kasten andereBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Lage mit Betriebsrat. -/
def mitBr (s : Stellung) (v : Wertung) : LageW :=
  { ausgenommen := .nein, besonderer := .nein, leitend := .nein, betriebsrat := .ja, stellung := s, verlangt := v }

/-- **Satz:** Hat der Betriebsrat zugestimmt oder nichts Klares gesagt, führt Bild 2 zu den Kästen mit zwei Wochen ab Zugang, und auch das Modell rechnet so. -/
theorem zwei_wochen_wie_modell (k : AVG.Fristen.Kalender) (s : Stellung) (br : BrStellung) (v : Wertung) (verlangt : Bool) (va z : Datum)
    (hs : s.imModell = some br) (h : br ≠ .widerspruch) :
    (auswerten (mitBr s v) wegBaum = .brZustimmung ∨ auswerten (mitBr s v) wegBaum = .brKeine) ∧
    anfechtungsfrist k .betriebsratBesteht .arbeitnehmer br verlangt va z = anfechtungsfristAb k z 2 := by
  cases s <;> simp only [Stellung.imModell, Option.some.injEq, reduceCtorEq] at hs <;> subst hs
  · exact absurd rfl h
  · exact ⟨Or.inl rfl, rfl⟩
  · exact ⟨Or.inr rfl, rfl⟩

/-- **Satz:** Ohne Betriebsrat: Mit fünf Stimmberechtigten führt Bild 1 zum Kasten mit zwei Wochen, darunter zum Kasten ‚unter fünf‘, und das Modell rechnet ebenso. -/
theorem ohne_br_wie_modell (k : AVG.Fristen.Kalender) (fuenf verlangt : Bool) (va z : Datum) :
    auswerten { ausgenommen := .nein, besonderer := .nein, leitend := .nein, betriebsrat := .nein, fuenf := Wertung.ofBool fuenf } wegBaum =
      (if fuenf then .ohneBr else .klein) ∧
    anfechtungsfrist k (brLage false (Wertung.ofBool fuenf)) .arbeitnehmer .keineStellungnahme verlangt va z =
      (if fuenf then anfechtungsfristAb k z 2 else .keinAnfechtungsrecht) := by
  cases fuenf <;> exact ⟨rfl, rfl⟩

/-- **Satz:** Nach Widerspruch ohne Verlangen haben weder Arbeitnehmer noch Betriebsrat ein Anfechtungsrecht; der Kasten sagt ‚verlangen‘. -/
theorem widerspruch_ohne_verlangen_wie_modell (k : AVG.Fristen.Kalender) (v z : Datum) :
    anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .widerspruch false v z = .keinAnfechtungsrecht ∧
    anfechtungsfrist k .betriebsratBesteht .betriebsrat .widerspruch false v z = .keinAnfechtungsrecht ∧
    auswerten (mitBr .widerspruch .nein) wegBaum = .brVerlangen ∧ auswerten (mitBr .widerspruch .offen) wegBaum = .brVerlangen := by
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> rfl

/-- **Beispiele:** Zugang am Dienstag, 1. 12. 2026, Verständigung am selben Tag: Der Betriebsrat hat bis 9. 12. (der 8. ist ein Feiertag), der Arbeitnehmer bis 23. 12.,
drei Wochen ab Zugang wären der 22. 12. Wird später verständigt, endet die Frist später. Wurde der Betriebsrat schon am 2. 3. verständigt und kam das Schreiben erst am 4. 3.,
endet sie am 23. 3., also 19 Tage nach dem Zugang; deshalb rät der Kasten zu zwei Wochen ab Zugang. -/
theorem widerspruch_sicherer_tag :
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = .bis ⟨2026, 12, 23⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 23⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 5⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 26⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ = .bis ⟨2026, 3, 23⟩ ∧
    anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ := by
  decide +kernel

/-- **Satz:** Ohne Betriebsrat und unter der Errichtungsschwelle kennt das Modell keine Anfechtung. -/
theorem klein_kein_recht (k : AVG.Fristen.Kalender) (br : BrStellung) (wer : Anfechtender) (verlangt : Bool) (v z : Datum) :
    brLage false .nein = .keineErrichtungspflicht ∧ anfechtungsfrist k .keineErrichtungspflicht wer br verlangt v z = .keinAnfechtungsrecht ∧
    brLage false .ja = .keinBetriebsratAberZuErrichten := by
  exact ⟨rfl, rfl, rfl⟩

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

/-- **Satz:** Führt Bild 3 ohne Motiv und Entlassungsgrund zu ‚zu kurz‘, ‚Zustimmung‘ oder ‚nicht schwer‘, ist die Kündigung auch nach dem Modell nicht sozialwidrig. -/
theorem nicht_sozialwidrig_wie_modell (k : Kuendigung)
    (h : auswerten { entlassungsgrund := .nein, motiv := .nein, sechsMonate := Wertung.ofBool (decide (6 ≤ k.monateImBetrieb)),
                     zugestimmt := Wertung.ofBool (decide (k.brStellung = .zustimmung)), interessen := k.wesentlicheInteressenBeeintraechtigt } grundBaum
        ∈ [BlattG.kurz, .zustimmung, .leicht]) : ArbVG.Kuendigungsanfechtung.sozialwidrigW k = .nein := by
  by_cases h6 : 6 ≤ k.monateImBetrieb
  · by_cases hz : k.brStellung = .zustimmung
    · exact (sozialwidrig_wie_modell k).1 (Or.inl hz)
    · cases hi : k.wesentlicheInteressenBeeintraechtigt
      case nein => exact (sozialwidrig_wie_modell k).1 (Or.inr hi)
      all_goals simp [grundBaum, sicherJa, sicherNein, auswerten, Wertung.ofBool, h6, hz, hi] at h
  · simp [ArbVG.Kuendigungsanfechtung.sozialwidrigW, h6, Wertung.und, Wertung.ofBool]

/-- **Satz:** Die Antworten des zweiten Bildes führen zum passenden Kasten; ein gesetzter Entlassungsgrund schließt die Anfechtung aus. -/
theorem grund_antworten (m s : Wertung) (z : Bool) :
    ArbVG.Kuendigungsschutz105.entlassungAnfechtbar m s z .ja = .nein ∧
    auswerten { entlassungsgrund := .ja } grundBaum = .grund ∧ auswerten { motiv := .ja } grundBaum = .motiv ∧
    auswerten { sechsMonate := .nein } grundBaum = .kurz ∧ auswerten { zugestimmt := .ja } grundBaum = .zustimmung ∧
    auswerten { interessen := .nein } grundBaum = .leicht ∧ auswerten {} grundBaum = .abwaegen := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  cases m <;> cases s <;> cases z <;> rfl

/-- **Satz:** Die Antworten des vierten Bildes führen zu den Kästen, und die 14 Tage darin stehen im Modell, für GlBG in beiden Hauptstücken und für Behinderung; bei
Behinderung braucht es zuerst die Schlichtung, und ohne sie ist die Klage am 15. Tag verfristet. § 15 AVRAG hat im Modell keine Frist, aber die Anfechtung für jeden Anlass,
der darunter fällt. -/
theorem andere_wie_modell :
    auswerten { behinderung := .ja } andereBaum = .behinderung ∧ auswerten { behinderung := .nein, gleichbehandlung := .ja } andereBaum = .gleichbehandlung ∧
    auswerten { behinderung := .nein, gleichbehandlung := .nein, avrag := .ja } andereBaum = .avrag ∧
    GlBG.Beendigung.fristNachHauptstueck .geschlecht .anfechtung = some (.tage 14) ∧
    GlBG.Beendigung.fristNachHauptstueck .andereGruende .anfechtung = some (.tage 14) ∧
    BEinstG.Diskriminierung.Anspruch.anfechtungOderFeststellung.frist = .tage 14 ∧
    BEinstG.Diskriminierung.klageStatus {} 14 = .schlichtungNoetig ∧ BEinstG.Diskriminierung.klageStatus {} 15 = .verfristet ∧
    (∀ a, AVRAG.Kuendigungsschutz15.faelltUnter15 a = true → AVRAG.Kuendigungsschutz15.anfechtung15 a .ja .nein = .ja) ∧
    AVRAG.Kuendigungsschutz15.begruendungVerlangbar .dienstzettel = true := by
  refine ⟨rfl, rfl, rfl, by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  intro a ha
  cases a <;> first | rfl | exact absurd ha (by decide)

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
