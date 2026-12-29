import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AVG.Berufung
import AustrianLawLean.AVG.Entscheidungsfrist
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Entscheidungspflicht
import AustrianLawLean.VwGVG.Vorverfahren
import AustrianLawLean.BAO.Saeumnisbeschwerde283
import AustrianLawLean.VwGG.Fristsetzungsantrag
import AustrianLawLean.VwGG.AllgemeineBestimmungen
import AustrianLawLean.VwGG.Eingabengebuehr

/-!
# Entscheidungsbaum ‚Die Behörde tut nichts: Säumnisbeschwerde, Devolutionsantrag, Fristsetzungsantrag?‘

Der Baum folgt § 73 AVG (`NOR40205611`), § 8 VwGVG (`NOR40147921`), § 16 VwGVG (`NOR40235310`), § 43 VwGVG (`NOR40147956`), § 284 BAO (`NOR40166805`), § 38 VwGG (`NOR40231907`) und, als Hinweis für Zivil- und Strafgerichte, § 91 GOG (`NOR12012887`, nicht modelliert),
Stand 29. Dezember 2026. Die Fristen und Ausgänge kommen aus den Modellen; die Vergleichssätze stehen unten. Unbekanntes führt zu einem Rat, nie zu einem Ja oder Nein.

## Befunde

* **Befund:** Ob die Behörde überwiegend schuld ist, entscheidet über Erfolg oder Abweisung der Säumnisbeschwerde und des Devolutionsantrags; beim Fristsetzungsantrag fragt das Gesetz nicht danach
  (`saeumnis_behoerde_wie_modell`, `fristsetzung_wie_modell`).
* **Befund:** Gegen ein Straferkenntnis braucht die beschuldigte Person keinen Antrag: nach fünfzehn Monaten tritt es von selbst außer Kraft (`saeumnis_zahlen`).

## Zweifel

* Die Frage, ob noch eine Berufung möglich ist, folgt `AVG.Berufung.erstesRechtsmittel`: nur die Gemeinde im eigenen Wirkungsbereich; besondere Instanzenzüge anderer Stellen sind nicht bedacht.
* Die Regelfrist von sechs Monaten gilt nur, wenn kein Gesetz eine andere nennt; danach fragt das Bild nicht, die Seite sagt es.

## Nicht modelliert

* Zivil- und Strafgerichte (§ 91 GOG): der Baum verweist nur darauf.
* Gemeindeabgaben im zweistufigen Instanzenzug (§ 288 BAO).
* Die Berechnung des Fristablaufs mit Tagen ohne Einrechnung (Vorfrage, Höchstgericht, Strafverfahren) steht in den Modellen; das Bild fragt nur, ob die Frist vorbei ist.
* Strafverfahren vor der Behörde, Fristen für die Entscheidung über den Antrag selbst, Gebühren der Säumnisbeschwerde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Die Behörde oder das Gericht tut nichts, als Entscheidungsbaum | `saeumnis_behoerde_wie_modell`, `saeumnis_abgaben_wie_modell`, `fristsetzung_wie_modell`, `straferkenntnis_wie_modell`, `saeumnis_zahlen`, `saeumnis_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.VwGVG.DiagrammSaeumnis

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen

/-- Wer soll entscheiden? -/
inductive Wer where
  | behoerde
  | abgaben
  | verwaltungsgericht
  | ordentlichesGericht
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein. -/
structure Lage where
  wer : Wer
  /-- Haben Sie selbst einen Antrag gestellt oder ein Rechtsmittel erhoben? -/
  antrag : Wertung
  /-- Ist die Entscheidungsfrist (meist sechs Monate) seit dem Einlangen vorbei? -/
  fristVorbei : Wertung
  /-- Ist vor allem die Behörde an der Verzögerung schuld? -/
  schuld : Wertung
  /-- Kann gegen den fehlenden Bescheid Berufung erhoben werden? -/
  berufung : Wertung
  /-- Haben Sie als beschuldigte Person gegen ein Straferkenntnis Beschwerde erhoben? -/
  beschuldigt : Wertung
  /-- Sind seit dem Einlangen dieser Beschwerde fünfzehn Monate vergangen? -/
  fuenfzehnVorbei : Wertung

/-- Die Ergebnisse. -/
inductive Blatt where
  | abgabenBild
  | gerichtBild
  | ordentlich
  | ohneAntrag
  | warten
  | abzuweisen
  | schuldOffen
  | devolution
  | saeumnis
  | berufungUnklar
  | abgabenWarten
  | abgabenBeschwerde
  | abgabenAbweisen
  | abgabenSchuldOffen
  | ausserKraft
  | straferkenntnisWarten
  | gerichtWarten
  | fristsetzung
  | nachfragen
  deriving DecidableEq, Repr

def link (m n : Lean.Name) : String := docs m (m ++ n)

def urlSaeumnis : String := link `AustrianLawLean.VwGVG.Beschwerde `saeumnisAusgang
def urlFristVwG : String := link `AustrianLawLean.VwGVG.Beschwerde `saeumnisErhebbar
def urlDevolution : String := link `AustrianLawLean.AVG.Entscheidungsfrist `devolutionAusgang
def urlBerufung : String := link `AustrianLawLean.AVG.Berufung `erstesRechtsmittel
def urlAbgaben : String := link `AustrianLawLean.BAO.Saeumnisbeschwerde283 `saeumnisZulaessig
def urlAbgabenSchuld : String := link `AustrianLawLean.BAO.Saeumnisbeschwerde283 `saeumnisAbweisen
def url43 : String := link `AustrianLawLean.VwGVG.Entscheidungspflicht `monate
def urlFristsetzung : String := link `AustrianLawLean.VwGG.Fristsetzungsantrag `fristsetzungsantragStellbar

def artFrage : Frage Lage :=
  { id := "wer", text := "Wer soll entscheiden und tut nichts?", zahl := 5
    antwort := fun i => if i = 0 then "eine\nBehörde" else if i = 1 then "Finanzamt,\nZollamt" else if i = 2 then "ein Verwaltungs-\ngericht" else if i = 3 then "ein Zivil- oder\nStrafgericht" else "weiß nicht"
    wert := fun l => match l.wer with | .behoerde => 0 | .abgaben => 1 | .verwaltungsgericht => 2 | .ordentlichesGericht => 3 | .unklar => 4
    nor := "NOR40147921", url := urlFristVwG }

def behoerdeAst : Baum Lage Blatt :=
  .fragen2 "b-antrag" "Haben Sie selbst etwas beantragt\noder ein Rechtsmittel erhoben?" Lage.antrag "NOR40147921" urlFristVwG .nachfragen
    (.fragen2 "b-frist" "Ist seit dem Einlangen die Frist\nvorbei (meist sechs Monate)?" Lage.fristVorbei "NOR40147921" urlFristVwG .nachfragen
      (.fragen3 "b-schuld" "Ist vor allem die Behörde\nan der Verzögerung schuld?" Lage.schuld "NOR40147921" urlSaeumnis
        (.fragen3 "b-berufung" "Wäre gegen den Bescheid\nnoch Berufung möglich\n(etwa in der Gemeinde)?" Lage.berufung "NOR40205611" urlBerufung
          (.blatt .devolution) (.blatt .saeumnis) (.blatt .berufungUnklar))
        (.blatt .abzuweisen) (.blatt .schuldOffen))
      (.blatt .warten))
    (.blatt .ohneAntrag)

def abgabenBaum : Baum Lage Blatt :=
  .fragen2 "a-frist" "Seit Ihrem Antrag (oder seit das Amt\nvon sich aus handeln musste): sechs\nMonate ohne Bescheid?" Lage.fristVorbei "NOR40166805" urlAbgaben .nachfragen
    (.fragen3 "a-schuld" "Ist vor allem die Behörde\nan der Verzögerung schuld?" Lage.schuld "NOR40166805" urlAbgabenSchuld
      (.blatt .abgabenBeschwerde) (.blatt .abgabenAbweisen) (.blatt .abgabenSchuldOffen))
    (.blatt .abgabenWarten)

def behoerdeBaum : Baum Lage Blatt :=
  .frage artFrage fun i =>
    match i with
    | ⟨0, _⟩ => behoerdeAst
    | ⟨1, _⟩ => .blatt .abgabenBild
    | ⟨2, _⟩ => .blatt .gerichtBild
    | ⟨3, _⟩ => .blatt .ordentlich
    | ⟨_, _⟩ => .blatt .nachfragen

def gerichtBaum : Baum Lage Blatt :=
  .fragen2 "g-art" "Geht es um Ihre Beschwerde als\nbeschuldigte Person gegen ein\nStraferkenntnis?" Lage.beschuldigt "NOR40147956" url43 .nachfragen
    (.fragen2 "g-fuenfzehn" "Sind seit dem Einlangen der\nBeschwerde bei der Behörde\n15 Monate vergangen?" Lage.fuenfzehnVorbei "NOR40147956" url43 .nachfragen
      (.blatt .ausserKraft) (.blatt .straferkenntnisWarten))
    (.fragen2 "g-frist" "Ist die Entscheidungsfrist des\nGerichts vorbei (meist sechs\nMonate)?" Lage.fristVorbei "NOR40231907" urlFristsetzung .nachfragen
      (.blatt .fristsetzung) (.blatt .gerichtWarten))

def Blatt.kasten : Blatt → Kasten
  | .abgabenBild => ⟨"abgabenbild", "Siehe das zweite Bild:\nWenn das Finanzamt nichts tut.", .ende, "NOR40166805", urlAbgaben⟩
  | .gerichtBild => ⟨"gerichtbild", "Siehe das dritte Bild: Wenn ein\nVerwaltungsgericht nichts tut.", .ende, "NOR40231907", urlFristsetzung⟩
  | .ordentlich => ⟨"ordentlich", "Anderer Weg: Fristsetzungsantrag nach\n§ 91 GOG beim säumigen Gericht.\nDie sechs Monate gelten dort nicht.\nFragen Sie einen Anwalt.", .ende, "NOR12012887", docs `AustrianLawLean.VwGVG.DiagrammSaeumnis `AustrianLawLean.VwGVG.DiagrammSaeumnis.behoerdeBaum⟩
  | .ohneAntrag => ⟨"ohne", "Ohne eigenen Antrag läuft für Sie\nkeine Frist. Fragen Sie bei der\nBehörde schriftlich nach.", .ende, "NOR40147921", urlFristVwG⟩
  | .warten => ⟨"warten", "Noch warten. Das Ende der Frist\nnotieren. Ein Gesetz kann eine\nkürzere oder längere Frist nennen.", .ende, "NOR40147921", urlFristVwG⟩
  | .abzuweisen => ⟨"abweis", "Der Antrag wird abgewiesen.\nFragen Sie bei der Behörde nach,\nworan es hängt.", .ende, "NOR40147921", urlSaeumnis⟩
  | .schuldOffen => ⟨"schuld", "Offen: das wird im Verfahren\ngeprüft. Sie können trotzdem den\nAntrag stellen. Sagen Sie dazu,\nwas Sie selbst getan haben.", .ende, "NOR40147921", urlSaeumnis⟩
  | .devolution => ⟨"devo", "Devolutionsantrag: schriftlich bei\nder Berufungsbehörde. Sie entscheidet\ndann anstelle der ersten Stelle.", .ende, "NOR40205611", urlDevolution⟩
  | .saeumnis => ⟨"saeum", "Säumnisbeschwerde, bei der\nsäumigen Behörde einbringen.\nDie Behörde hat dann noch bis zu\ndrei Monate für den Bescheid.", .ende, "NOR40235310", link `AustrianLawLean.VwGVG.Vorverfahren `nachholfristEnde⟩
  | .berufungUnklar => ⟨"beruf", "Offen. Fragen Sie die Gemeinde,\nob es eine Berufung gibt. Wenn ja:\nDevolutionsantrag. Sonst:\nSäumnisbeschwerde.", .ende, "NOR40205611", urlBerufung⟩
  | .abgabenWarten => ⟨"a-wart", "Noch warten und das Datum des\nEinlangens notieren.", .ende, "NOR40166805", urlAbgaben⟩
  | .abgabenBeschwerde => ⟨"a-beschw", "Säumnisbeschwerde beim\nVerwaltungsgericht (bei Bundes-\nabgaben: Bundesfinanzgericht). Die\nBehörde bekommt noch bis zu drei\nMonate, einmal verlängerbar.", .ende, "NOR40166805", urlAbgaben⟩
  | .abgabenAbweisen => ⟨"a-abw", "Die Säumnisbeschwerde wird\nabgewiesen. Fragen Sie beim Amt\nnach, woran es hängt.", .ende, "NOR40166805", urlAbgabenSchuld⟩
  | .abgabenSchuldOffen => ⟨"a-offen", "Offen: das Gericht prüft es. Sie\nkönnen die Säumnisbeschwerde\ntrotzdem erheben.", .ende, "NOR40166805", urlAbgabenSchuld⟩
  | .ausserKraft => ⟨"ausser", "Wahrscheinlich außer Kraft, wenn die\nBeschwerde rechtzeitig war und keine\nZeiten abzuziehen sind:\nnachrechnen lassen.", .ende, "NOR40147956", url43⟩
  | .straferkenntnisWarten => ⟨"se-wart", "Noch warten und den Tag\nvormerken. Nach 15 Monaten fällt\ndas Straferkenntnis von selbst weg.", .ende, "NOR40147956", url43⟩
  | .gerichtWarten => ⟨"g-wart", "Noch warten und das Fristende\nnotieren. Ein Gesetz kann eine\nandere Frist nennen.", .ende, "NOR40231907", urlFristsetzung⟩
  | .fristsetzung => ⟨"fsa", "Fristsetzungsantrag beim säumigen\nGericht, durch Anwalt oder\nSteuerberater, Gebühr 340 €.\nDann entscheidet der VwGH über eine\nFrist für das Gericht.", .ende, "NOR40231907", link `AustrianLawLean.VwGG.AllgemeineBestimmungen `anwaltspflicht⟩
  | .nachfragen => ⟨"nach", "Noch offen. Sammeln Sie das\nSchreiben mit dem Eingangsdatum\nund lassen Sie sich beraten.", .ende, "NOR40147921", urlFristVwG⟩

def behoerdeDiagramm : Diagramm := zeichnen "Die Behörde tut nichts. Unklar? Dann nachfragen." Blatt.kasten behoerdeBaum
def abgabenDiagramm : Diagramm := zeichnen "Das Finanzamt tut nichts. Unklar? Dann nachfragen." Blatt.kasten abgabenBaum
def gerichtDiagramm : Diagramm := zeichnen "Das Verwaltungsgericht tut nichts. Unklar? Dann nachfragen." Blatt.kasten gerichtBaum

/-! ## Vergleich mit den Modellen -/

/-- Die Lage für eine Behörde mit bekannten Antworten. -/
def lageB (frist : Bool) (schuld : Wertung) (berufung : Bool) : Lage := ⟨.behoerde, .ja, .ofBool frist, schuld, .ofBool berufung, .nein, .nein⟩

/-- **Satz:** Bei einer Behörde folgt das Ergebnis `AVG.Entscheidungsfrist.devolutionAusgang` (mit Berufung) und `VwGVG.Beschwerde.saeumnisAusgang` (ohne Berufung, bei geklärtem Verschulden). -/
theorem saeumnis_behoerde_wie_modell (frist berufung : Bool) (schuld : Wertung) :
    auswerten (lageB frist schuld berufung) behoerdeBaum =
      (if !frist then .warten else
        if berufung then
          (match AVG.Entscheidungsfrist.devolutionAusgang berufung frist schuld with
            | .uebergang => Blatt.devolution | .abzuweisen => .abzuweisen | .nichtMoeglich => .warten
            | .offen => .schuldOffen)
        else (match schuld with
          | .offen => Blatt.schuldOffen
          | s => (match VwGVG.Beschwerde.saeumnisAusgang frist (s = .ja) with | .nichtErhebbar => Blatt.warten | .abzuweisen => .abzuweisen | .nichtAbzuweisen => .saeumnis))) := by
  cases frist <;> cases schuld <;> cases berufung <;> decide +kernel

/-- **Satz:** Die Frage nach der Berufung folgt `AVG.Berufung.erstesRechtsmittel`: Devolutionsantrag genau dann, wenn dort eine Berufung steht (Frist vorbei, Behörde schuld). -/
theorem saeumnis_berufung_wie_modell (eigen ausgeschlossen : Wertung) :
    auswerten ({ lageB true .ja true with berufung := Wertung.und eigen (Wertung.nicht ausgeschlossen) }) behoerdeBaum =
      (match AVG.Berufung.erstesRechtsmittel eigen ausgeschlossen with | .berufung => Blatt.devolution | .beschwerde => .saeumnis | .offen => .berufungUnklar) := by
  cases eigen <;> cases ausgeschlossen <;> decide +kernel

/-- **Satz:** Ob die Frist der Behörde vorbei ist, rechnet `VwGVG.Beschwerde.saeumnisErhebbar`; dann führt der Baum zur Säumnisbeschwerde. -/
theorem saeumnis_frist_wie_modell (k : Kalender) (e : Datum) (n : Nat) (heute : Tag) :
    auswerten ({ lageB true .ja false with fristVorbei := .ofBool (VwGVG.Beschwerde.saeumnisErhebbar k e (VwGVG.Beschwerde.entscheidungsfristMonate none) n false heute) }) behoerdeBaum =
      (if VwGVG.Beschwerde.saeumnisErhebbar k e 6 n false heute then Blatt.saeumnis else .warten) := by
  have hm : VwGVG.Beschwerde.entscheidungsfristMonate none = 6 := rfl
  rw [hm]
  cases VwGVG.Beschwerde.saeumnisErhebbar k e 6 n false heute <;> decide +kernel

/-- **Satz:** Beim Finanzamt folgt der Baum `BAO.Saeumnisbeschwerde283.saeumnisZulaessig` und `saeumnisAbweisen`. -/
theorem saeumnis_abgaben_wie_modell (k : Kalender) (e : Datum) (am : Tag) (schuld : Wertung) :
    auswerten ⟨.abgaben, .ja, .ofBool (BAO.Saeumnisbeschwerde283.saeumnisZulaessig k true e am false), schuld, .nein, .nein, .nein⟩ abgabenBaum =
      (if BAO.Saeumnisbeschwerde283.saeumnisZulaessig k true e am false then
        (match BAO.Saeumnisbeschwerde283.saeumnisAbweisen schuld with | .ja => Blatt.abgabenAbweisen | .nein => .abgabenBeschwerde | .offen => .abgabenSchuldOffen)
      else .abgabenWarten) := by
  cases BAO.Saeumnisbeschwerde283.saeumnisZulaessig k true e am false <;> cases schuld <;> decide +kernel

/-- **Satz:** Beim Gericht (ohne Straferkenntnis) folgt der Fristsetzungsantrag `VwGG.Fristsetzungsantrag.fristsetzungsantragStellbar`. -/
theorem fristsetzung_wie_modell (k : Kalender) (beginn : Datum) (art : VwGG.Fristsetzungsantrag.Sachenart) (n : VwGG.Fristsetzungsantrag.Nichteinrechnung) (heute : Tag) :
    auswerten ⟨.verwaltungsgericht, .ja, .ofBool (VwGG.Fristsetzungsantrag.fristsetzungsantragStellbar k beginn 6 art n false heute), .nein, .nein, .nein, .nein⟩ gerichtBaum =
      (if VwGG.Fristsetzungsantrag.fristsetzungsantragStellbar k beginn 6 art n false heute then Blatt.fristsetzung else .gerichtWarten) := by
  cases VwGG.Fristsetzungsantrag.fristsetzungsantragStellbar k beginn 6 art n false heute <;> decide +kernel

/-- **Satz:** Das Straferkenntnis-Blatt folgt `VwGVG.Entscheidungspflicht.straferkenntnis43`: Bei rechtzeitiger und zulässiger Beschwerde und ohne Erledigung steht ‚wahrscheinlich außer Kraft‘ genau dann, wenn
    das Modell das Außerkrafttreten sagt. Die Antwort ‚15 Monate vergangen‘ wird aus `abgelaufen43` gebildet; die nicht eingerechneten Zeiten (`h`) zählen mit. -/
theorem straferkenntnis_wie_modell (k : Kalender) (e : Datum) (h : VwGVG.Entscheidungspflicht.Hemmzeiten) (heute : Tag) :
    auswerten ⟨.verwaltungsgericht, .ja, .nein, .nein, .nein, .ja, .ofBool (VwGVG.Entscheidungspflicht.abgelaufen43 k true .zulaessig e h none heute)⟩ gerichtBaum = .ausserKraft ↔
      VwGVG.Entscheidungspflicht.straferkenntnis43 k true .zulaessig .ja e h none heute = .ausserKraft := by
  unfold VwGVG.Entscheidungspflicht.straferkenntnis43
  cases VwGVG.Entscheidungspflicht.abgelaufen43 k true .zulaessig e h none heute <;> decide +kernel

/-- **Satz:** Die Zahlen in den Kästen: sechs Monate, 15 Monate gegen ein Straferkenntnis, drei Monate Nachholfrist, 340 € Gebühr, Anwaltspflicht. -/
theorem saeumnis_zahlen :
    VwGVG.Beschwerde.entscheidungsfristMonate none = 6 ∧ VwGVG.Entscheidungspflicht.monate true none = 15 ∧
    (VwGVG.Vorverfahren.nachholfristEnde kalender2026 ⟨2026, 3, 2⟩ 3).isSome = true ∧ VwGVG.Vorverfahren.nachholfristEnde kalender2026 ⟨2026, 3, 2⟩ 4 = none ∧
    VwGG.Eingabengebuehr.satz ⟨2026, 12, 29⟩ = 340 ∧
    VwGG.AllgemeineBestimmungen.anwaltspflicht .fristsetzungsantrag .sonstiger = some true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem saeumnis_jedes_blatt :
    [(⟨.verwaltungsgericht, .ja, .ja, .ja, .ja, .nein, .nein⟩ : Lage), ⟨.ordentlichesGericht, .ja, .ja, .ja, .ja, .nein, .nein⟩, ⟨.behoerde, .nein, .ja, .ja, .ja, .nein, .nein⟩,
      lageB false .ja true, lageB true .nein true, lageB true .offen true, lageB true .ja true, lageB true .ja false, ⟨.behoerde, .ja, .ja, .ja, .offen, .nein, .nein⟩,
      ⟨.abgaben, .ja, .nein, .ja, .ja, .nein, .nein⟩, ⟨.unklar, .ja, .ja, .ja, .ja, .nein, .nein⟩].map (auswerten · behoerdeBaum) =
      [.gerichtBild, .ordentlich, .ohneAntrag, .warten, .abzuweisen, .schuldOffen, .devolution, .saeumnis, .berufungUnklar, .abgabenBild, .nachfragen] ∧
    [(⟨.abgaben, .ja, .nein, .ja, .ja, .nein, .nein⟩ : Lage), ⟨.abgaben, .ja, .ja, .ja, .ja, .nein, .nein⟩, ⟨.abgaben, .ja, .ja, .nein, .ja, .nein, .nein⟩,
      ⟨.abgaben, .ja, .ja, .offen, .ja, .nein, .nein⟩, ⟨.abgaben, .ja, .offen, .ja, .ja, .nein, .nein⟩].map (auswerten · abgabenBaum) =
      [.abgabenWarten, .abgabenBeschwerde, .abgabenAbweisen, .abgabenSchuldOffen, .nachfragen] ∧
    [(⟨.verwaltungsgericht, .ja, .ja, .ja, .ja, .ja, .ja⟩ : Lage), ⟨.verwaltungsgericht, .ja, .ja, .ja, .ja, .ja, .nein⟩, ⟨.verwaltungsgericht, .ja, .nein, .ja, .ja, .nein, .nein⟩,
      ⟨.verwaltungsgericht, .ja, .ja, .ja, .ja, .nein, .nein⟩, ⟨.verwaltungsgericht, .ja, .ja, .ja, .ja, .offen, .nein⟩].map (auswerten · gerichtBaum) =
      [.ausserKraft, .straferkenntnisWarten, .gerichtWarten, .fristsetzung, .nachfragen] := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem saeumnis_anfang :
    (behoerdeDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["wer"] ∧
    (abgabenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["a-frist"] ∧
    (gerichtDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["g-art"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem saeumnis_offen_sichtbar : offeneGezeichnet Blatt.kasten [behoerdeBaum, abgabenBaum, gerichtBaum] = true := by decide +kernel

/-- **Satz:** Jeder Kasten führt zum Recht. -/
theorem saeumnis_verlinkt : alleKnotenVerlinkt behoerdeDiagramm = true ∧ alleKnotenVerlinkt abgabenDiagramm = true ∧ alleKnotenVerlinkt gerichtDiagramm = true := by decide +kernel

theorem saeumnis_wohlgeformt : behoerdeDiagramm.Wohlgeformt ∧ abgabenDiagramm.Wohlgeformt ∧ gerichtDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.VwGVG.DiagrammSaeumnis
