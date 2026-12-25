import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Aufbewahrung.Uebersicht

/-!
# Entscheidungsbaum ‚Darf das weg?‘

Der Baum oben auf der Seite ‚Wie lange müssen Sie Unterlagen aufheben?‘ ist ein Wert: Fragen in Alltagssprache mit ‚ja‘ und ‚nein‘ und Blätter mit
einer Dauer. Die Zahlen in den Blättern stammen aus `Uebersicht.jahre` und `Uebersicht.monateDazu` (`blatt_texte`). Aus diesem Wert entstehen die
Auswertung (`auswerten`) und die Zeichnung (`diagramm`). Die Reihenfolge ist eine Lebenshilfe: Streit und Urteil gehen allem vor. Was nicht
beantwortet werden kann, wird aufgehoben (`unbekannt_behalten`); diese Kante ist im Bild nur in der Überschrift genannt. Die Frage nach dem
Kauf ist mit ‚nicht für die Steuer‘ gestellt, damit die kürzere Gewährleistungsdauer keinen Steuerbeleg trifft.

## Befunde

* **Befund:** Läuft ein Streit, wird nichts weggeworfen, was immer sonst gilt (`streit_geht_vor`).
* **Befund:** Ist eine Antwort unbekannt, heißt das Ergebnis ‚aufheben‘ (`unbekannt_behalten`).

## Nicht modelliert

* Die Einzelheiten der Tabellen (z. B. Bewerbungen, Urlaub, Berufe); der Baum verweist dort auf die Tabelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Darf das weg?‘ als Diagramm | `streit_geht_vor`, `unbekannt_behalten`, `darfDasWeg_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.Aufbewahrung.DiagrammDarfDasWeg

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Aufbewahrung.Uebersicht (Zeile jahre monateDazu)

/-- Die Ergebnisse der Blätter. `behalten` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt
  | streit
  | urteil
  | grundstueck
  | betrieb
  | haus
  | pension
  | kauf
  | rest
  | behalten
  deriving DecidableEq, Repr

/-- Die Angaben zu einer Unterlage; alle dürfen unbekannt sein (`offen`). -/
structure Lage where
  streit : Wertung
  urteil : Wertung
  betrieb : Wertung
  grundstueck : Wertung
  haus : Wertung
  lohn : Wertung
  kaufOhneSteuer : Wertung

/-- Eine Frage des Baums. -/
structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

/-- Ein Ergebnis oder eine Frage mit je einem Teilbaum für ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Teilbaum zu einer Antwort; bei unbekannter Antwort `behalten`. -/
def Baum.kind (w : Wertung) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => match w with
    | .ja => j
    | .nein => n
    | .offen => .blatt .behalten

/-- Den Fragen folgen bis zum Ergebnis. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .behalten

/-- Läuft dazu ein Streit? -/
def fragStreit : Frage := ⟨"streit", "Läuft dazu ein Streit\noder ein Verfahren?", Lage.streit⟩

/-- Urteil oder Vergleich? -/
def fragUrteil : Frage := ⟨"urteil", "Ist es ein Urteil oder\nein Vergleich vor Gericht?", Lage.urteil⟩

/-- Betrieb, Vermietung oder Verein? -/
def fragBetrieb : Frage := ⟨"betrieb", "Gehört es zu einem Betrieb,\neiner Vermietung\noder einem Verein?", Lage.betrieb⟩

/-- Grundstück oder Gebäude? -/
def fragGrundstueck : Frage := ⟨"grund", "Geht es um ein\nGrundstück oder Gebäude?", Lage.grundstueck⟩

/-- Ihr Haus oder Ihre Wohnung? -/
def fragHaus : Frage := ⟨"haus", "Geht es um Ihr Haus\noder Ihre Wohnung?", Lage.haus⟩

/-- Lohnzettel oder Dienstzeugnis? -/
def fragLohn : Frage := ⟨"lohn", "Ist es ein Lohnzettel\noder Dienstzeugnis?", Lage.lohn⟩

/-- Gekauftes Ding ohne Steuerzweck? -/
def fragKauf : Frage := ⟨"kauf", "Rechnung für ein\ngekauftes Ding, die Sie\nnicht für die Steuer brauchen?", Lage.kaufOhneSteuer⟩

/-- Der Baum. -/
def baum : Baum :=
  .frage fragStreit (.blatt .streit)
    (.frage fragUrteil (.blatt .urteil)
      (.frage fragBetrieb
        (.frage fragGrundstueck (.blatt .grundstueck) (.blatt .betrieb))
        (.frage fragHaus (.blatt .haus)
          (.frage fragLohn (.blatt .pension)
            (.frage fragKauf (.blatt .kauf) (.blatt .rest))))))

/-- Der Satz in einem Blatt. Die Zahlen kommen aus der Übersicht. -/
def Blatt.text : Blatt → String
  | .streit => "Nichts wegwerfen,\nbis alles erledigt ist."
  | .urteil => toString (jahre .urteil) ++ " Jahre aufheben."
  | .grundstueck => toString (jahre .grundstueck) ++ " Jahre aufheben."
  | .betrieb => toString (jahre .buecher) ++ " Jahre ab Jahresende.\nBewerbungen: siehe Tabelle."
  | .haus => "Aufheben, solange es\nIhnen gehört, nach dem\nVerkauf noch " ++ toString (jahre .veranlagung) ++ " Jahre."
  | .pension => "Aufheben, bis Ihre\nPension zuerkannt ist."
  | .kauf => "Mindestens " ++ toString (jahre .ware) ++ " Jahre und\n" ++ toString (monateDazu .ware) ++ " Monate aufheben."
  | .rest => "Im Zweifel " ++ toString (jahre .veranlagung) ++ " Jahre\naufheben, bei Verträgen\nab deren Ende."
  | .behalten => "Aufheben, bis Sie\nes wissen."

/-- **Die Texte der Blätter** mit den Zahlen der Übersicht. -/
theorem blatt_texte :
    [Blatt.urteil, .grundstueck, .betrieb, .haus, .kauf, .rest].map Blatt.text =
      ["30 Jahre aufheben.", "22 Jahre aufheben.", "7 Jahre ab Jahresende.\nBewerbungen: siehe Tabelle.",
       "Aufheben, solange es\nIhnen gehört, nach dem\nVerkauf noch 7 Jahre.", "Mindestens 2 Jahre und\n3 Monate aufheben.",
       "Im Zweifel 7 Jahre\naufheben, bei Verträgen\nab deren Ende."] := by
  decide +kernel

/-- **Befund:** Läuft ein Streit, gilt: nichts wegwerfen. -/
theorem streit_geht_vor (v : Lage) (h : v.streit = .ja) : auswerten v baum = .streit := by
  simp [baum, auswerten, fragStreit, h]

/-- **Befund:** Ist die erste Antwort unbekannt, bleibt die Unterlage. -/
theorem unbekannt_behalten (v : Lage) (h : v.streit = .offen) : auswerten v baum = .behalten := by
  simp [baum, auswerten, fragStreit, h]

/-- Jede unbekannte Antwort auf einem Weg führt zu `behalten`, nie zu einem Blatt mit Frist. -/
theorem keine_frist_bei_unbekannt (v : Lage) (h : v.urteil = .offen ∨ v.betrieb = .offen) (hs : v.streit = .nein) (hu : v.urteil ≠ .ja) :
    auswerten v baum = .behalten := by
  rcases h with h | h
  · simp [baum, auswerten, fragStreit, fragUrteil, hs, h]
  · cases hv : v.urteil
    · exact absurd hv hu
    · simp [baum, auswerten, fragStreit, fragUrteil, fragBetrieb, hs, hv, h]
    · simp [baum, auswerten, fragStreit, fragUrteil, hs, hv]

/-- **Jedes Blatt ist erreichbar** (ohne Unbekanntes). -/
theorem jedes_blatt :
    [ (⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .ja, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ ].map (auswerten · baum) =
      [.streit, .urteil, .grundstueck, .betrieb, .haus, .pension, .kauf, .rest] := by
  decide

/-! ## Die Zeichnung -/

/-- Kennung eines Teilbaums. -/
def blattId : Blatt → String
  | .streit => "b-streit" | .urteil => "b-urteil" | .grundstueck => "b-grund" | .betrieb => "b-betrieb"
  | .haus => "b-haus" | .pension => "b-pension" | .kauf => "b-kauf" | .rest => "b-rest" | .behalten => "b-behalten"

/-- Kennung. -/
def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

/-- Ein Knoten mit Link auf die Zahlen in `Uebersicht` (und, wo es eine gibt, auf die Bestimmung im RIS). -/
def knoten (id beschriftung : String) (art : Knotenart) (nor : String := "") : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.Aufbewahrung.Uebersicht `AustrianLawLean.Aufbewahrung.Uebersicht.jahre, ris := risOderLeer nor }

/-- Die Bestimmung hinter einem Blatt (leer: keine einzelne). -/
def Blatt.nor : Blatt → String
  | .urteil => "NOR12019224"
  | .grundstueck => "NOR40263529"
  | .betrieb => "NOR12057374"
  | .haus => "NOR40279891"
  | .pension => "NOR40196110"
  | .kauf => "NOR40279639"
  | _ => ""

/-- Die Blätter im Bild (ohne `behalten`, das in der Überschrift steht). -/
def blaetter : List Blatt := [.streit, .urteil, .grundstueck, .betrieb, .haus, .pension, .kauf, .rest]

/-- Die Fragen von oben nach unten. -/
def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

/-- Alle Teilbäume. -/
def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Die Pfeile. -/
def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++
      j.kanten ++ n.kanten

/-- Das Diagramm. -/
def diagramm : Diagramm where
  titel := "Darf das weg?\nUnsicher bei einer Frage? Dann aufheben."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "streit" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz (jede Antwort hat ihren Pfeil):** Zu jeder Frage führt für ‚ja‘ und ‚nein‘ ein Pfeil zum Teilbaum, mit dem die Auswertung weiterrechnet. -/
theorem darfDasWeg_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [Wertung.ja, Wertung.nein].all fun w => hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

/-- Unbekanntes führt am Anfang zu `behalten`, und nur die erste Frage ist als Ausgang gezeichnet. -/
theorem unbekannt_und_anfang :
    (baum.kind .offen).kennung = "b-behalten" ∧
    (diagramm.knoten.filter (fun k => match k.art with | .anfang => true | _ => false)).map (·.id) = ["streit"] := by
  decide +kernel

/-- Jeder Knoten ist ein Link. -/
theorem darfDasWeg_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem darfDasWeg_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- **15 Knoten:** sieben Fragen und acht Enden. -/
theorem darfDasWeg_zaehlen : diagramm.knoten.length = 15 ∧ diagramm.endknoten.length = 8 := by decide +kernel

end AustrianLawLean.Aufbewahrung.DiagrammDarfDasWeg
