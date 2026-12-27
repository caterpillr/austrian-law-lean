import AustrianLawLean.DSG.Grundrecht
import AustrianLawLean.SPG.Beschwerde
import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.SPG.Richtlinienbeschwerde

/-!
# Entscheidungsbaum ‚Ärger mit der Polizei: wohin und bis wann?‘

Der Baum zu §§ 88, 89 und 90 SPG (`NOR40154257`, `NOR40261134`, `NOR40202149`) führt mit sechs Fragen zur richtigen Stelle und nennt die Frist. Dazu kommen § 88 (`NOR40124599`) und § 106 StPO (`NOR40172789`), § 7 VwGVG (`NOR40235305`) und § 24 DSG (`NOR40262693`).
Stelle und Frist stimmen mit den Modellen überein (`beschwerde_baum_wie_modell`, `beschwerde_baum_fristen_wie_modell`). Was unbekannt ist, führt aus dem Baum hinaus zu `none`, im Bild steht dafür der Rat in der Überschrift.

## Befunde

* **Befund:** Wer nur zusieht, wie die Polizei mit anderen umgeht, landet nicht beim Landesverwaltungsgericht (`beschwerde_baum_nur_eigene_rechte`).
* **Befund:** Bei einem Haftbefehl führt der Baum zur kürzesten Frist, 14 Tage (`beschwerde_baum_fristen_wie_modell`).

## Nicht modelliert

* Überschreitet die Polizei die Anordnung der Staatsanwaltschaft offenkundig, ist die erste Frage mit ‚nein‘ zu beantworten.
* Mehrere Beschwerden nebeneinander: Der Baum nennt nur eine.
* Strafanzeige gegen Polizisten und Schadenersatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 88, 89, 90 SPG, §§ 88, 106 StPO, § 7 VwGVG, § 24 DSG als Entscheidungsbaum | `beschwerde_baum_wie_modell`, `beschwerde_baum_nur_eigene_rechte`, `beschwerde_baum_fristen_wie_modell`, `beschwerde_baum_jedes_blatt`, `beschwerde_baum_antwort_hat_pfeil`, `beschwerde_baum_fundstellen`

set_option autoImplicit false

namespace AustrianLawLean.SPG.DiagrammBeschwerde

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open DiagrammFingerabdruecke (Frage Baum auswerten ohneDoppelte knoten antwortenHabenPfeil)
open Beschwerde (Gegenstand Rechtsweg)

/-! ## Der Baum -/

/-- Was man über den Vorfall weiß. -/
structure Lage where
  /-- Die Polizei handelt auf Anordnung der Staatsanwaltschaft. -/
  anordnung : Wertung
  /-- Ein Gericht hat die Anordnung bewilligt. -/
  bewilligt : Wertung
  bescheid : Wertung
  /-- Es geht nur um das Verarbeiten von Daten, ohne Zwang. -/
  nurDaten : Wertung
  /-- Zwang, Befehl oder anderes Verhalten, das in eigene Rechte eingreift. -/
  eingriff : Wertung
  /-- Verstoß gegen eine Richtlinie für das Einschreiten, etwa Unhöflichkeit. -/
  richtlinie : Wertung

inductive Blatt where
  | gegenBewilligung
  | einspruch
  | gegenBescheid
  | datenschutz
  | gericht
  | aufsicht
  | keine
  deriving DecidableEq, Repr

def spg88 : String := "NOR40154257"
def spg89 : String := "NOR40261134"
def spg90 : String := "NOR40202149"
def stpo88 : String := "NOR40124599"
def stpo106 : String := "NOR40172789"
def vwgvg7 : String := "NOR40235305"
def dsg24 : String := "NOR40262693"

def fragAnordnung : Frage Lage := ⟨"anordnung", "Hat die Staatsanwaltschaft angeordnet,\nwas die Polizei getan hat?\n(Zum Beispiel bei einem Haftbefehl.)", Lage.anordnung, stpo106⟩
def fragBewilligt : Frage Lage := ⟨"bewilligt", "Hat ein Gericht das bewilligt?\n(Bei einem Haftbefehl: immer.)", Lage.bewilligt, stpo88⟩
def fragBescheid : Frage Lage := ⟨"bescheid", "Wehren Sie sich\ngegen einen Bescheid?", Lage.bescheid, vwgvg7⟩
def fragDaten : Frage Lage := ⟨"daten", "Geht es nur darum, dass die Polizei\nIhre Daten falsch speichert oder verwendet?\n(Nein, wenn sie sie mit Zwang geholt hat.)", Lage.nurDaten, spg90⟩
def fragEingriff : Frage Lage := ⟨"eingriff", "Hat die Polizei gegen Sie Zwang angewendet,\nIhnen unter Androhung von Zwang etwas befohlen,\nSie beschimpft oder sonst\nin Ihre Rechte eingegriffen?", Lage.eingriff, spg88⟩
def fragRichtlinie : Frage Lage := ⟨"richtlinie", "War die Polizei zu Ihnen nur unhöflich\noder hat sie sonst gegen ihre\nVerhaltensregeln verstoßen?", Lage.richtlinie, spg89⟩

def baum : Baum Lage Blatt :=
  .frage fragAnordnung
    (.frage fragBewilligt (.blatt .gegenBewilligung) (.blatt .einspruch))
    (.frage fragBescheid (.blatt .gegenBescheid)
      (.frage fragDaten (.blatt .datenschutz)
        (.frage fragEingriff (.blatt .gericht)
          (.frage fragRichtlinie (.blatt .aufsicht) (.blatt .keine)))))

/-! ## Vergleich mit dem Modell -/

/-- Der Rechtsweg des Modells zu einem Ergebnis. `none`: Dienstaufsicht oder keine Beschwerde. -/
def Blatt.rechtsweg : Blatt → Option Rechtsweg
  | .gegenBewilligung => some .beschwerdeGegenBewilligung
  | .einspruch => some .einspruch
  | .gegenBescheid => some .bescheidbeschwerde
  | .datenschutz => some .datenschutzbehoerde
  | .gericht => some .landesverwaltungsgericht
  | .aufsicht | .keine => none

/-- Was der Baum zu einem Gegenstand des Modells fragt. `eigenes`: Es trifft einen selbst. -/
def lageZu (eigenes richtlinie : Wertung) : Gegenstand → Lage
  | .zwang | .anderesVerhalten => ⟨nein, nein, nein, nein, eigenes, richtlinie⟩
  | .bescheid => ⟨nein, nein, ja, nein, nein, richtlinie⟩
  | .daten mitZwang => ⟨nein, nein, nein, ofBool (!mitZwang), und eigenes (ofBool mitZwang), richtlinie⟩
  | .anordnungStaatsanwaltschaft bewilligt => ⟨ja, ofBool bewilligt, nein, nein, eigenes, richtlinie⟩

/-- **Satz:** Trifft der Vorfall einen selbst, nennt der Baum bei jedem Gegenstand denselben Rechtsweg wie das Modell. -/
theorem beschwerde_baum_wie_modell (g : Gegenstand) (r : Wertung) :
    (auswerten (lageZu ja r g) baum).bind Blatt.rechtsweg = some g.rechtsweg := by
  cases g with
  | daten z => cases z <;> cases r <;> decide
  | anordnungStaatsanwaltschaft b => cases b <;> cases r <;> decide
  | _ => cases r <;> decide

/-- **Befund:** Trifft der Zwang nur andere, auch beim Ermitteln von Daten, führt der Baum nicht zum Gericht. Ist offen, ob er einen selbst trifft, gibt er keine Antwort. -/
theorem beschwerde_baum_nur_eigene_rechte :
    auswerten (lageZu nein nein .zwang) baum = some .keine ∧ auswerten (lageZu nein ja .anderesVerhalten) baum = some .aufsicht ∧ auswerten (lageZu offen nein .zwang) baum = none ∧
    auswerten (lageZu nein nein (.daten true)) baum = some .keine := by
  decide

inductive Frist where
  | tage14
  | wochen4
  | wochen6
  | jahr
  deriving DecidableEq, Repr

def Frist.text : Frist → String
  | .tage14 => "14 Tagen"
  | .wochen4 => "vier Wochen"
  | .wochen6 => "sechs Wochen"
  | .jahr => "einem Jahr"

/-- Letzter Tag, wenn er auf einen Werktag fällt. -/
def Frist.ab (d : Datum) : Frist → Datum
  | .tage14 => Datum.plusTage d 14
  | .wochen4 => Datum.plusTage d 28
  | .wochen6 => Datum.plusTage d 42
  | .jahr => Datum.plusJahre d 1

/-- Die Frist, die im Kasten steht. -/
def Blatt.frist : Blatt → Option Frist
  | .gegenBewilligung => some .tage14
  | .gegenBescheid => some .wochen4
  | .einspruch | .gericht | .aufsicht => some .wochen6
  | .datenschutz => some .jahr
  | .keine => none

/-- **Satz:** Die Fristen in den Kästen sind die der Modelle, hier ab Montag, 11. Jänner 2027 gerechnet. Bei der Datenschutzbehörde und der Dienstaufsicht ist der letzte Tag rechtzeitig, der nächste nicht mehr. -/
theorem beschwerde_baum_fristen_wie_modell :
    let d : Datum := ⟨2027, 1, 11⟩
    ([Blatt.gegenBewilligung, .einspruch, .gegenBescheid, .gericht].all fun b =>
      b.frist.isSome && b.frist.map (fun f => (f.ab d).toTag) == b.rechtsweg.bind (Rechtsweg.letzterTag AVG.Fristen.kalender2026 Grundlagen.Fristende.argKalender d.toTag)) = true ∧
    Blatt.datenschutz.frist.map (fun f => DSG.Grundrecht.beschwerdeRechtzeitig d d (f.ab d)) = some (some ja) ∧
    Blatt.datenschutz.frist.map (fun f => DSG.Grundrecht.beschwerdeRechtzeitig d d (Datum.plusTage (f.ab d) 1)) = some (some nein) ∧
    Blatt.aufsicht.frist.map (fun f => (⟨d, d, f.ab d, ja, true⟩ : Richtlinienbeschwerde.Aufsichtsbeschwerde).rechtzeitig) = some ja ∧
    Blatt.aufsicht.frist.map (fun f => (⟨d, d, Datum.plusTage (f.ab d) 1, ja, true⟩ : Richtlinienbeschwerde.Aufsichtsbeschwerde).rechtzeitig) = some nein ∧
    Blatt.keine.frist = none := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. Eine unbekannte Antwort ergibt keines. -/
theorem beschwerde_baum_jedes_blatt :
    [(⟨ja, ja, nein, nein, nein, nein⟩ : Lage), ⟨ja, nein, nein, nein, nein, nein⟩, ⟨nein, nein, ja, nein, nein, nein⟩, ⟨nein, nein, nein, ja, nein, nein⟩, ⟨nein, nein, nein, nein, ja, nein⟩,
      ⟨nein, nein, nein, nein, nein, ja⟩, ⟨nein, nein, nein, nein, nein, nein⟩, ⟨offen, ja, ja, ja, ja, ja⟩].map (auswerten · baum) =
      [some .gegenBewilligung, some .einspruch, some .gegenBescheid, some .datenschutz, some .gericht, some .aufsicht, some .keine, none] := by
  decide

/-! ## Die Zeichnung -/

def Blatt.fristText (b : Blatt) : String := (b.frist.map Frist.text).getD ""

def Blatt.text (b : Blatt) : String := match b with
  | .gegenBewilligung => "Beschwerde gegen den Gerichtsbeschluss,\nbinnen " ++ b.fristText ++ " ab der Bekanntgabe.\nAbgeben bei der Staatsanwaltschaft."
  | .einspruch => "Einspruch, binnen " ++ b.fristText ++ ",\nseit Sie davon wissen.\nAbgeben bei der Staatsanwaltschaft."
  | .gegenBescheid => "Beschwerde, meist binnen " ++ b.fristText ++ "\nab der Zustellung. Wo Sie sie abgeben,\nsteht im Bescheid."
  | .datenschutz => "Beschwerde bei der Datenschutzbehörde,\nbinnen " ++ b.fristText ++ ", seit Sie davon wissen,\nhöchstens drei Jahre nach dem Vorfall."
  | .gericht => "Beschwerde beim Landesverwaltungsgericht,\nbinnen " ++ b.fristText ++ ", seit Sie davon wissen.\nWaren Sie in Haft: ab der Freilassung."
  | .aufsicht => "Beschwerde bei der Dienstaufsicht der Polizei,\nbinnen " ++ b.fristText ++ " nach dem Vorfall.\nOb danach ein Gericht entscheidet, ist offen."
  | .keine => "Hier hilft keine dieser Beschwerden.\nHat es andere getroffen,\nmüssen diese sich selbst beschweren."

def Blatt.kennung : Blatt → String
  | .gegenBewilligung => "b-bewilligung" | .einspruch => "b-einspruch" | .gegenBescheid => "b-bescheid" | .datenschutz => "b-datenschutz" | .gericht => "b-gericht" | .aufsicht => "b-aufsicht" | .keine => "b-keine"

def Blatt.nor : Blatt → String
  | .gegenBewilligung => stpo88
  | .einspruch => stpo106
  | .gegenBescheid => vwgvg7
  | .datenschutz => dsg24
  | .gericht | .keine => spg88
  | .aufsicht => spg89

def diagramm : Diagramm where
  titel := "Ärger mit der Polizei: Wohin und bis wann?\nUnsicher bei einer Frage? Rechnen Sie mit der kürzesten Frist, 14 Tage, und holen Sie sich Rat."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.SPG.Beschwerde `AustrianLawLean.SPG.Beschwerde.Gegenstand.rechtsweg
    let linkAufsicht := docs `AustrianLawLean.SPG.Richtlinienbeschwerde `AustrianLawLean.SPG.Richtlinienbeschwerde.Aufsichtsbeschwerde.rechtzeitig
    baum.fragen.map (fun f => knoten f.id f.text (if f.id == "anordnung" then .anfang else .zwischen) (if f.id == "richtlinie" then linkAufsicht else link) f.nor) ++
    [Blatt.gegenBewilligung, .einspruch, .gegenBescheid, .datenschutz, .gericht, .aufsicht, .keine].map (fun b => knoten b.kennung b.text .ende (if b = .aufsicht then linkAufsicht else link) b.nor)
  kanten := baum.kanten Blatt.kennung

/-- **Satz:** Jede Antwort hat ihren Pfeil, und es gibt keine weiteren: Von jeder Frage gehen genau zwei aus. -/
theorem beschwerde_baum_antwort_hat_pfeil : antwortenHabenPfeil Blatt.kennung baum diagramm = true ∧ diagramm.kanten.length = 12 := by decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung: §§ 88, 89 und 90 SPG, §§ 88 und 106 StPO, § 7 VwGVG, § 24 DSG. -/
theorem beschwerde_baum_fundstellen :
    diagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("anordnung", "NOR40172789"), ("bewilligt", "NOR40124599"), ("bescheid", "NOR40235305"), ("daten", "NOR40202149"), ("eingriff", "NOR40154257"), ("richtlinie", "NOR40261134"),
        ("b-bewilligung", "NOR40124599"), ("b-einspruch", "NOR40172789"), ("b-bescheid", "NOR40235305"), ("b-datenschutz", "NOR40262693"), ("b-gericht", "NOR40154257"), ("b-aufsicht", "NOR40261134"),
        ("b-keine", "NOR40154257")].map (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Das Bild hat genau einen Anfang, und nur die sieben Ergebnisse sind Endkästen. -/
theorem beschwerde_baum_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["anordnung"] ∧ (diagramm.knoten.filter (fun k => decide (k.art = .ende))).length = 7 := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link; nur die beiden zur Dienstaufsicht führen zu deren Modell. -/
theorem beschwerde_baum_verlinkt :
    alleKnotenVerlinkt diagramm = true ∧
    (diagramm.knoten.filter (·.url == docs `AustrianLawLean.SPG.Richtlinienbeschwerde `AustrianLawLean.SPG.Richtlinienbeschwerde.Aufsichtsbeschwerde.rechtzeitig)).map (·.id) = ["richtlinie", "b-aufsicht"] := by
  decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem beschwerde_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.SPG.DiagrammBeschwerde
