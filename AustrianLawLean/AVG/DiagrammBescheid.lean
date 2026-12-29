import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AVG.Berufung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Entscheidungsbaum ‚Bescheid bekommen: Berufung, Beschwerde oder Vorlageantrag?‘

Der Baum folgt Art 118 Abs 4 und 132 Abs 5 B-VG (`NOR40211953`, `NOR40197302`), §§ 63, 64, 64a AVG (`NOR40148227`, `NOR40148228`, `NOR12066818`) und §§ 7, 13, 15 VwGVG
(`NOR40235305`, `NOR40235307`, `NOR40235309`), Stand 29. Dezember 2026. Er hat zwei Bilder: eines für den Bescheid selbst, eines für die Antwort der Behörde darauf (Vorentscheidung).
Welches Rechtsmittel zuerst offensteht, rechnet `AVG.Berufung.erstesRechtsmittel`; Fristen und aufschiebende Wirkung kommen aus `AVG.Berufung`, `VwGVG.Beschwerde` und `VwGVG.Vorverfahren`.

## Befunde

* **Befund:** Die Antwort ‚unklar‘ endet bei der Rechtsmittelbelehrung des Bescheides, nie bei einer bestimmten Frist (`bescheid_unklar_ohne_frist`).

## Zweifel

* Ob eine Gemeinde eine Berufung vorsieht, zeigt dem Laien nur die Belehrung des Bescheides; diese kann falsch sein (§ 61 AVG). Die Seite sagt das.
* Außerhalb des eigenen Wirkungsbereiches der Gemeinde nimmt das Modell keine Berufung an (Lesart, siehe `AVG.Berufung.erstesRechtsmittel`).

## Nicht modelliert

* Abgaben (auch Gemeindeabgaben) nach der BAO: eigener Baum. Säumnis, Maßnahmenbeschwerde, Verfahrensanordnungen, Sondergesetze ohne aufschiebende Wirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bescheid: Berufung, Beschwerde, Vorlageantrag als Entscheidungsbaum | `bescheid_erstes_rechtsmittel_wie_modell`, `bescheid_fristen_wie_modell`, `bescheid_wirkung_wie_modell`, `bescheid_unklar_ohne_frist`

set_option autoImplicit false

namespace AustrianLawLean.AVG.DiagrammBescheid

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen
open Berufung
open VwGVG

/-- Was man über den Bescheid weiß; alles darf unbekannt sein. -/
structure Lage where
  /-- Hat eine Gemeinde in eigener Sache entschieden? -/
  gemeinde : Wertung
  /-- Nennt der Bescheid am Ende eine Berufung? -/
  berufungGenannt : Wertung
  /-- Ist die Frist (zwei oder vier Wochen) vorbei? -/
  fristVorbei : Wertung
  /-- Schließt der Bescheid die aufschiebende Wirkung aus? -/
  wirkungAusgeschlossen : Wertung
  /-- Für das zweite Bild: Ist es eine Berufungsvorentscheidung (sonst eine Beschwerdevorentscheidung)? -/
  berufungsvorentscheidung : Wertung

/-- Die Ergebnisse. -/
inductive Blatt where
  | berufung
  | berufungSofort
  | berufungSpaet
  | beschwerde
  | beschwerdeSofort
  | beschwerdeSpaet
  | vorlageBve
  | vorlageBvv
  | vorlageSpaet
  | belehrung
  deriving DecidableEq, Repr

def linkB (n : Lean.Name) : String := docs `AustrianLawLean.AVG.Berufung (`AustrianLawLean.AVG.Berufung ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.VwGVG.Vorverfahren (`AustrianLawLean.VwGVG.Vorverfahren ++ n)
def linkS (n : Lean.Name) : String := docs `AustrianLawLean.VwGVG.Beschwerde (`AustrianLawLean.VwGVG.Beschwerde ++ n)

/-- Ab der Beschwerde: Frist und aufschiebende Wirkung. -/
def beschwerdeAst (praefix : String) : Baum Lage Blatt :=
  .fragen2 (praefix ++ "-frist") "Sind seit der Zustellung schon\nvier Wochen vergangen?" Lage.fristVorbei "NOR40235305" (linkS `beschwerdefristEnde) .belehrung
    (.blatt .beschwerdeSpaet)
    (.fragen2 (praefix ++ "-wirkung") "Steht im Bescheid, dass eine\nBeschwerde ihn nicht aufschiebt?" Lage.wirkungAusgeschlossen "NOR40235307"
      (linkV `beschwerdeHatteWirkung) .belehrung (.blatt .beschwerdeSofort) (.blatt .beschwerde))

def bescheidBaum : Baum Lage Blatt :=
  .fragen2 "gemeinde" "Hat eine Gemeinde in ihrer eigenen\nSache entschieden, etwa Baurecht?\n(Bürgermeister, Gemeindevorstand)" Lage.gemeinde "NOR40211953" (linkB `erstesRechtsmittel) .belehrung
    (.fragen2 "genannt" "Steht am Ende des Bescheides,\ndass Sie Berufung erheben können?" Lage.berufungGenannt "NOR40211953" (linkB `erstesRechtsmittel) .belehrung
      (.fragen2 "bfrist" "Sind seit der Zustellung schon\nzwei Wochen vergangen?" Lage.fristVorbei "NOR40148227" (linkB `berufungRechtzeitig) .belehrung
        (.blatt .berufungSpaet)
        (.fragen2 "bwirkung" "Steht im Bescheid, dass eine\nBerufung ihn nicht aufschiebt?" Lage.wirkungAusgeschlossen "NOR40148228" (linkB `aufschiebendeWirkung) .belehrung
          (.blatt .berufungSofort) (.blatt .berufung)))
      (beschwerdeAst "g"))
    (beschwerdeAst "s")

def vorentscheidungBaum : Baum Lage Blatt :=
  .fragen2 "vfrist" "Sind seit der Zustellung schon\nzwei Wochen vergangen?" Lage.fristVorbei "NOR40235309" (linkV `vorlageantragRechtzeitig) .belehrung
    (.blatt .vorlageSpaet)
    (.fragen2 "vart" "Ist es eine Berufungsvorentscheidung\n(Gemeinde, nach Ihrer Berufung)?" Lage.berufungsvorentscheidung "NOR12066818" (linkB `vorlageantragRechtzeitig) .belehrung
      (.blatt .vorlageBvv) (.blatt .vorlageBve))

def Blatt.kasten : Blatt → Kasten
  | .berufung => ⟨"berufung", "Berufung binnen zwei Wochen bei der\nBehörde, die entschieden hat.\nMit Antrag und Begründung. Der\nBescheid wird vorerst nicht wirksam.", .ende, "NOR40148227", linkB `berufungRechtzeitig⟩
  | .berufungSofort => ⟨"berufung-s", "Berufung binnen zwei Wochen. Der\nBescheid gilt trotzdem sofort: Halten\nSie ihn vorerst ein.", .ende, "NOR40148228", linkB `aufschiebendeWirkung⟩
  | .berufungSpaet => ⟨"berufung-z", "Die Berufung kommt zu spät. War die\nBelehrung falsch oder die Zustellung\nmangelhaft, fragen Sie sofort nach.", .ende, "NOR40148227", linkB `berufungRechtzeitig⟩
  | .beschwerde => ⟨"beschwerde", "Beschwerde ans Verwaltungsgericht,\nbinnen vier Wochen, einzubringen\nbei der Behörde. Meist wirkt der\nBescheid bis zur Entscheidung nicht.", .ende, "NOR40235305", linkS `beschwerdefristEnde⟩
  | .beschwerdeSofort => ⟨"beschwerde-s", "Beschwerde binnen vier Wochen. Der\nBescheid gilt trotzdem sofort: Halten\nSie ihn vorerst ein. Das Gericht\nentscheidet darüber rasch.", .ende, "NOR40235307", linkV `beschwerdeHatteWirkung⟩
  | .beschwerdeSpaet => ⟨"beschwerde-z", "Die Beschwerde kommt zu spät. War\ndie Belehrung falsch oder die\nZustellung mangelhaft, fragen Sie\nsofort nach.", .ende, "NOR40235305", linkS `beschwerdefristEnde⟩
  | .vorlageBve => ⟨"vorlage-v", "Vorlageantrag binnen zwei Wochen\nbei der Behörde. Dann entscheidet\ndas Verwaltungsgericht.", .ende, "NOR40235309", linkV `vorlageantragRechtzeitig⟩
  | .vorlageBvv => ⟨"vorlage-b", "Vorlageantrag binnen zwei Wochen\nbei der Behörde. Dann entscheidet\ndie Berufungsbehörde der Gemeinde.", .ende, "NOR12066818", linkB `vorlageantragRechtzeitig⟩
  | .vorlageSpaet => ⟨"vorlage-z", "Der Vorlageantrag kommt zu spät.\nDie Vorentscheidung bleibt. War die\nZustellung mangelhaft, fragen Sie\nsofort nach.", .ende, "NOR40235309", linkV `vorlageantragRechtzeitig⟩
  | .belehrung => ⟨"belehrung", "Offen: Lesen Sie die Belehrung am\nEnde des Bescheides. Sie nennt\nRechtsmittel, Frist und Stelle. Im\nZweifel früh handeln und nachfragen.", .ende, "NOR40148227", linkB `erstesRechtsmittel⟩

def bescheidDiagramm : Diagramm :=
  zeichnen "Bescheid bekommen: Berufung oder Beschwerde?\nUnsicher bei einer Frage? Lesen Sie die Belehrung am Ende des Bescheides." Blatt.kasten bescheidBaum

def vorentscheidungDiagramm : Diagramm :=
  zeichnen "Die Behörde hat neu entschieden: Vorlageantrag?\nUnsicher bei einer Frage? Lesen Sie die Belehrung am Ende." Blatt.kasten vorentscheidungBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten im ersten Bild. -/
def lageB (gemeinde genannt fristVorbei ausgeschlossen : Wertung) : Lage := ⟨gemeinde, genannt, fristVorbei, ausgeschlossen, .nein⟩

/-- **Satz:** Bei laufender Frist führt das erste Bild zum Berufungsblatt genau dann, wenn das Modell Berufung sagt, und zum Beschwerdeblatt genau dann, wenn es Beschwerde sagt und die Gemeindefrage nicht
    unklar ist (dann endet das Bild schon bei der Belehrung). ‚Berufung genannt‘ steht für ‚nicht ausgeschlossen‘. -/
theorem bescheid_erstes_rechtsmittel_wie_modell (gemeinde genannt : Wertung) :
    (auswerten (lageB gemeinde genannt .nein .nein) bescheidBaum = .berufung ↔ erstesRechtsmittel gemeinde (Wertung.nicht genannt) = .berufung) ∧
    (auswerten (lageB gemeinde genannt .nein .nein) bescheidBaum = .beschwerde ↔ erstesRechtsmittel gemeinde (Wertung.nicht genannt) = .beschwerde ∧ gemeinde ≠ .offen) := by
  cases gemeinde <;> cases genannt <;> decide

/-- **Satz:** Die Fragen nach der Frist entsprechen dem Modell: Für jede Zustellung und Übergabe führt das Überschreiten der Frist zum Blatt ‚zu spät‘. -/
theorem bescheid_fristen_wie_modell (k : Kalender) (z u : Tag) :
    (berufungRechtzeitig k (some z) none .erstinstanz u = some (decide (u ≤ fristEndeWochen k z 2))) ∧
    AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid z = fristEndeWochen k z 4 ∧
    Vorverfahren.vorlageantragFristEnde k z = fristEndeWochen k z 2 ∧
    auswerten (lageB .nein .nein .ja .nein) bescheidBaum = .beschwerdeSpaet ∧
    auswerten (lageB .ja .ja .ja .nein) bescheidBaum = .berufungSpaet ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .nein⟩ vorentscheidungBaum = .vorlageSpaet := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  simp [berufungRechtzeitig, berufungsfristBeginn, rechtzeitigMitPostlauf]

/-- **Satz:** Die aufschiebende Wirkung im Bild entspricht dem Modell: Ohne Ausschluss hat das rechtzeitige Rechtsmittel sie, mit Ausschluss nicht. -/
theorem bescheid_wirkung_wie_modell (ausschluss : Bool) :
    auswerten (lageB .ja .ja .nein (.ofBool ausschluss)) bescheidBaum = (if aufschiebendeWirkung true true ausschluss then .berufung else .berufungSofort) ∧
    auswerten (lageB .nein .nein .nein (.ofBool ausschluss)) bescheidBaum =
      (if Vorverfahren.beschwerdeHatteWirkung true ausschluss false then .beschwerde else .beschwerdeSofort) := by
  cases ausschluss <;> decide

/-- **Befund:** Ist die Gemeindefrage unklar, endet der Baum bei der Belehrung. -/
theorem bescheid_unklar_ohne_frist (g f w v : Wertung) :
    auswerten ⟨.offen, g, f, w, v⟩ bescheidBaum = .belehrung := by
  rfl

/-- **Satz:** Im zweiten Bild unterscheiden sich Beschwerde- und Berufungsvorentscheidung nach ihrer Art. -/
theorem bescheid_vorentscheidung :
    auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ vorentscheidungBaum = .vorlageBve ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .ja⟩ vorentscheidungBaum = .vorlageBvv := by decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem bescheid_jedes_blatt :
    [lageB .ja .ja .nein .nein, lageB .ja .ja .nein .ja, lageB .ja .ja .ja .nein, lageB .nein .nein .nein .nein, lageB .nein .nein .nein .ja,
      lageB .nein .nein .ja .nein, lageB .offen .nein .nein .nein].map (auswerten · bescheidBaum) =
      [.berufung, .berufungSofort, .berufungSpaet, .beschwerde, .beschwerdeSofort, .beschwerdeSpaet, .belehrung] ∧
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩].map (auswerten · vorentscheidungBaum) =
      [.vorlageBve, .vorlageBvv, .vorlageSpaet] := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem bescheid_anfang :
    (bescheidDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gemeinde"] ∧
    (vorentscheidungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vfrist"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem bescheid_verlinkt : alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt vorentscheidungDiagramm = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem bescheid_wohlgeformt : bescheidDiagramm.Wohlgeformt ∧ vorentscheidungDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AVG.DiagrammBescheid
