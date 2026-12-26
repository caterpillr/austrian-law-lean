import AustrianLawLean.Gerichte.Uebersicht
import AustrianLawLean.Grundlagen.DiagrammLinks

/-!
# Zu welchem Gericht muss ich? Ein Entscheidungsbaum

Der Baum stellt die häufigen Fragen hintereinander: Arbeit oder Sozialversicherungsleistung, Streit mit einer Behörde, Familie oder Nachlass, Miete oder Wohnungseigentum,
und zuletzt der Betrag. Die Arbeit und Sozialversicherung stehen zuerst, weil auch gegen den Bescheid einer Pensionsversicherung das Arbeits- und Sozialgericht zuständig ist und nicht das Verwaltungsgericht.
Beamtinnen und Beamte streiten mit ihrem Dienstgeber vor der Behörde und dem Verwaltungsgericht. Er rechnet nichts neu: Die Endpunkte stimmen mit den Werten der Funktionen in `Gerichte.Uebersicht` überein (`endknoten_wert`). Er
zeigt nur die erste Instanz, nicht das Gericht am Ort, und deckt Strafsachen nicht ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Zu welchem Gericht muss ich?‘ (erste Instanz) | `weg_ende`, `weg_folgt_kanten`, `endknoten_wert`, `endknoten_erreichbar`, `sozial_vor_behoerde`

namespace AustrianLawLean.Gerichte.Diagramm

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open AustrianLawLean.Gerichte.Uebersicht

private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

private def k (von nach beschriftung : String) : Kante := { von := von, nach := nach, beschriftung := beschriftung }

def gerichtDiagramm : Diagramm where
  titel := "Zu welchem Gericht muss ich? (erste Instanz)"
  richtung := .obenUnten
  knoten :=
    [ kn "start" "Ihr Anliegen" .anfang `AustrianLawLean.Gerichte.Uebersicht ``tabelle "",
      kn "qarbeit" "Streit mit dem Arbeitgeber\n(nicht als Beamtin oder Beamter),\noder Pension, Pflegegeld,\nKranken- oder Unfallleistung?" .zwischen `AustrianLawLean.ASGG.Zustaendigkeit ``ASGG.Zustaendigkeit.ersteInstanz "NOR12014409",
      kn "qbehoerde" "Beschwerde gegen den\nBescheid einer Behörde?" .zwischen `AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit ``BVG.Verwaltungsgerichtszustaendigkeit.verwaltungsgericht "NOR40260257",
      kn "qfamilie" "Ehe, Kinder, Unterhalt,\nErwachsenenvertretung\noder Nachlass?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "qmiete" "Miete oder\nWohnungseigentum?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "qbetrag" "Streitwert über\n15 000 Euro?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "verwaltung" "Verwaltungsgericht\n(Land oder Bund)" .erfuellt `AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit ``BVG.Verwaltungsgerichtszustaendigkeit.verwaltungsgericht "NOR40260257",
      kn "bgFamilie" "Bezirksgericht" .erfuellt `AustrianLawLean.JN.Verlassenschaftszustaendigkeit ``JN.Verlassenschaftszustaendigkeit.sachlichAusserStreit "",
      kn "lgArbeit" "Landesgericht\n(in Wien: Arbeits- und\nSozialgericht)" .erfuellt `AustrianLawLean.ASGG.Zustaendigkeit ``ASGG.Zustaendigkeit.ersteInstanz "NOR12014409",
      kn "bgMiete" "Bezirksgericht" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "lg" "Landesgericht\n(Klage gegen Firma in Wien:\nHandelsgericht)" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "bg" "Bezirksgericht\n(Klage gegen Firma in Wien:\nBezirksgericht für Handelssachen)" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287" ]
  kanten :=
    [ k "start" "qarbeit" "",
      k "qarbeit" "lgArbeit" "ja", k "qarbeit" "qbehoerde" "nein",
      k "qbehoerde" "verwaltung" "ja", k "qbehoerde" "qfamilie" "nein",
      k "qfamilie" "bgFamilie" "ja", k "qfamilie" "qmiete" "nein",
      k "qmiete" "bgMiete" "ja", k "qmiete" "qbetrag" "nein",
      k "qbetrag" "lg" "ja", k "qbetrag" "bg" "nein" ]

/-- Die Antworten auf die Fragen des Baums. -/
structure Anliegen where
  bescheid : Bool
  familieOderNachlass : Bool
  arbeitOderSozial : Bool
  mieteOderWohnungseigentum : Bool
  streitwert : Nat

/-- Der Weg durch den Baum; der Betrag ist in Cent. -/
def weg (a : Anliegen) : List String :=
  if a.arbeitOderSozial then ["start", "qarbeit", "lgArbeit"]
  else if a.bescheid then ["start", "qarbeit", "qbehoerde", "verwaltung"]
  else if a.familieOderNachlass then ["start", "qarbeit", "qbehoerde", "qfamilie", "bgFamilie"]
  else if a.mieteOderWohnungseigentum then ["start", "qarbeit", "qbehoerde", "qfamilie", "qmiete", "bgMiete"]
  else ["start", "qarbeit", "qbehoerde", "qfamilie", "qmiete", "qbetrag",
    if zivil none a.streitwert = .lg then "lg" else "bg"]

/-- **Der Betrag entscheidet nur zuletzt:** ohne die anderen Antworten führt ein Betrag bis 15 000 Euro zum Bezirksgericht, darüber zum Landesgericht. -/
theorem weg_ende (w : Nat) :
    (weg ⟨false, false, false, false, w⟩).getLast? = some (if w ≤ 1500000 then "bg" else "lg") := by
  by_cases h : w ≤ 1500000 <;>
    simp [weg, zivil, ofArt, JN.Zustaendigkeit.sachlichZustaendig, JN.Zustaendigkeit.grenzeBezirksgericht, h]

/-- **Die Endpunkte sind die Werte der Funktionen:** Familie und Nachlass im Bezirksgericht (Ehe, Unterhalt mit und ohne Betrag, Außerstreit), Miete und
    Wohnungseigentum im Bezirksgericht, Arbeit und Sozialversicherung im Landesgericht, in Wien im Arbeits- und Sozialgericht. -/
theorem endknoten_wert :
    ausserStreit = .bg ∧ zivil (some .ehesache) 100000000 = .bg ∧ zivil (some .unterhalt) 100000000 = .bg ∧
    zivil (some .bestand) 100000000 = .bg ∧ wegGericht = .bg ∧ arbeit false = .lg ∧ arbeit true = .asg := by
  decide

/-- Alle sechs Endpunkte sind erreichbar. -/
theorem endknoten_erreichbar :
    ([ (⟨true, false, false, false, 0⟩ : Anliegen), ⟨false, true, false, false, 0⟩, ⟨false, false, true, false, 0⟩,
       ⟨false, false, false, true, 0⟩, ⟨false, false, false, false, 1500001⟩, ⟨false, false, false, false, 1500000⟩ ].map
      (fun a => (weg a).getLast?)) =
    [some "verwaltung", some "bgFamilie", some "lgArbeit", some "bgMiete", some "lg", some "bg"] := by
  decide +kernel

/-- **Jeder Weg beginnt am Start und folgt den Kanten.** -/
theorem weg_folgt_kanten (a : Anliegen) :
    (weg a).head? = some "start" ∧ folgtKanten gerichtDiagramm (weg a) = true := by
  unfold weg
  split
  · decide +kernel
  split
  · decide +kernel
  split
  · decide +kernel
  split
  · decide +kernel
  split <;> decide +kernel

/-- **Sozialversicherung geht der Behörde vor:** Auch wer gegen den Bescheid einer Pensionsversicherung vorgeht, kommt zum Arbeits- und Sozialgericht. -/
theorem sozial_vor_behoerde (a : Anliegen) (h : a.arbeitOderSozial = true) : (weg a).getLast? = some "lgArbeit" := by
  simp [weg, h]

theorem gericht_verlinkt : alleKnotenVerlinkt gerichtDiagramm = true := by decide +kernel

theorem gerichtDiagramm_wohlgeformt : gerichtDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Gerichte.Diagramm
