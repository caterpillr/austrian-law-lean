import AustrianLawLean.Gerichte.Uebersicht
import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Wohin wende ich mich? Ein Entscheidungsbaum

Der Baum stellt höchstens sieben Fragen hintereinander: Schreiben einer Behörde, gesetzliche Sozialversicherung, Arbeit, Schaden durch eine Behörde, Familie oder Verlassenschaft,
Miete oder Grenze oder Besitzstörung und zuletzt den Betrag. Er rechnet nichts neu: Jeder Weg endet bei den Gerichten, die die Funktionen in `Gerichte.Uebersicht` nennen (`gericht_weg_pruefung`). Er
zeigt nur die erste Stelle, nicht das Gericht am Ort, und deckt Strafsachen, Register und Insolvenz nicht ab.

**Befund** (`behoerde_zuerst`): Wer ein Schreiben einer Behörde bekommen hat (nicht der Sozialversicherung), geht zuerst zur Behörde, nicht zum Gericht.

**Befund** (`gericht_weg_pruefung`): Jeder Weg führt zu den Gerichten, die die Funktionen nennen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Wohin wende ich mich?‘ (erste Stelle) | `gericht_weg_pruefung`, `behoerde_zuerst`, `gericht_weg_folgt_kanten`, `endknoten_wert`, `gericht_endknoten_erreichbar`

namespace AustrianLawLean.Gerichte.Diagramm

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open AustrianLawLean.Gerichte.Uebersicht

private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

private def k (von nach beschriftung : String) : Kante := { von := von, nach := nach, beschriftung := beschriftung }

def gerichtDiagramm : Diagramm where
  titel := "Wohin wende ich mich zuerst?"
  richtung := .obenUnten
  knoten :=
    [ kn "start" "Ihr Anliegen" .anfang `AustrianLawLean.Gerichte.Uebersicht ``tabelle "",
      kn "qbehoerde" "Bescheid oder Strafe von\neiner Behörde (nicht\nSozialversicherung)?" .zwischen `AustrianLawLean.VwGVG.Vorverfahren ``VwGVG.Vorverfahren.einbringungBisVorlage "NOR40147925",
      kn "qsozial" "Gesetzliche Pension, Pflege-,\nKranken-, Unfallversicherung\noder Kinderbetreuungsgeld?" .zwischen `AustrianLawLean.ASGG.Zustaendigkeit ``ASGG.Zustaendigkeit.sozialZustaendig "NOR40119934",
      kn "qarbeit" "Streit aus der Arbeit\n(nicht als Beamtin\noder Beamter)?" .zwischen `AustrianLawLean.ASGG.Zustaendigkeit ``ASGG.Zustaendigkeit.ersteInstanz "NOR12014409",
      kn "qschaden" "Schaden durch eine\nBehörde?" .zwischen `AustrianLawLean.AHG.Haftung ``AHG.Haftung.zustaendig "NOR12014359",
      kn "qfamilie" "Ehe, Partnerschaft, Kinder,\nUnterhalt, Vertretung oder\nVerlassenschaftsverfahren?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "qmiete" "Miete, Grenze, Besitzstörung\noder Beschlüsse im\nWohnungseigentum?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "qbetrag" "Streitwert über\n15 000 Euro?" .zwischen `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "behoerde" "Zuerst zur Behörde:\nRechtsmittelbelehrung lesen" .erfuellt `AustrianLawLean.VwGVG.Vorverfahren ``VwGVG.Vorverfahren.einbringungBisVorlage "NOR40147925",
      kn "lgArbeit" "Landesgericht\n(in Wien: Arbeits- und\nSozialgericht)" .erfuellt `AustrianLawLean.ASGG.Zustaendigkeit ``ASGG.Zustaendigkeit.ersteInstanz "NOR12014409",
      kn "lgSchaden" "Landesgericht" .erfuellt `AustrianLawLean.AHG.Haftung ``AHG.Haftung.zustaendig "NOR12014359",
      kn "bgFamilie" "Bezirksgericht" .erfuellt `AustrianLawLean.JN.Verlassenschaftszustaendigkeit ``JN.Verlassenschaftszustaendigkeit.sachlichAusserStreit "",
      kn "bgMiete" "Bezirksgericht" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "lg" "Landesgericht\n(eingetragene Firma in Wien:\nHandelsgericht)" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287",
      kn "bg" "Bezirksgericht\n(eingetragene Firma in Wien:\nBG für Handelssachen)" .erfuellt `AustrianLawLean.JN.Zustaendigkeit ``JN.Zustaendigkeit.sachlichZustaendig "NOR40229287" ]
  kanten :=
    [ k "start" "qbehoerde" "",
      k "qbehoerde" "behoerde" "ja", k "qbehoerde" "qsozial" "nein",
      k "qsozial" "lgArbeit" "ja", k "qsozial" "qarbeit" "nein",
      k "qarbeit" "lgArbeit" "ja", k "qarbeit" "qschaden" "nein",
      k "qschaden" "lgSchaden" "ja", k "qschaden" "qfamilie" "nein",
      k "qfamilie" "bgFamilie" "ja", k "qfamilie" "qmiete" "nein",
      k "qmiete" "bgMiete" "ja", k "qmiete" "qbetrag" "nein",
      k "qbetrag" "lg" "ja", k "qbetrag" "bg" "nein" ]

/-- Die Antworten auf die Fragen des Baums. -/
structure Anliegen where
  behoerdenschreiben : Bool
  sozialversicherung : Bool
  arbeit : Bool
  schadenDurchBehoerde : Bool
  familieOderVerlassenschaft : Bool
  mieteGrenzeWohnung : Bool
  streitwert : Nat

/-- Der Weg durch den Baum; der Betrag ist in Cent. -/
def weg (a : Anliegen) : List String :=
  if a.behoerdenschreiben then ["start", "qbehoerde", "behoerde"]
  else if a.sozialversicherung then ["start", "qbehoerde", "qsozial", "lgArbeit"]
  else if a.arbeit then ["start", "qbehoerde", "qsozial", "qarbeit", "lgArbeit"]
  else if a.schadenDurchBehoerde then ["start", "qbehoerde", "qsozial", "qarbeit", "qschaden", "lgSchaden"]
  else if a.familieOderVerlassenschaft then ["start", "qbehoerde", "qsozial", "qarbeit", "qschaden", "qfamilie", "bgFamilie"]
  else if a.mieteGrenzeWohnung then ["start", "qbehoerde", "qsozial", "qarbeit", "qschaden", "qfamilie", "qmiete", "bgMiete"]
  else ["start", "qbehoerde", "qsozial", "qarbeit", "qschaden", "qfamilie", "qmiete", "qbetrag",
    if zivil none a.streitwert = .lg then "lg" else "bg"]

/-- Die Gerichte, die ein Endknoten nennt; `behoerde` nennt keines. -/
def knotenGerichte : String → List Stelle
  | "lgArbeit" => [.lg, .asg]
  | "lgSchaden" => [.lg]
  | "bgFamilie" => [.bg]
  | "bgMiete" => [.bg]
  | "lg" => [.lg]
  | "bg" => [.bg]
  | _ => []

/-- Die Gerichte, die die Fachfunktionen für das Anliegen nennen (dieselbe Rangfolge wie im Baum). -/
def erwartet (a : Anliegen) : List Stelle :=
  if a.behoerdenschreiben then []
  else if a.sozialversicherung || a.arbeit then [arbeit false, arbeit true]
  else if a.schadenDurchBehoerde then (amtshaftung 7).toList
  else if a.familieOderVerlassenschaft then [ausserStreit]
  else if a.mieteGrenzeWohnung then [zivil (some .bestand) a.streitwert]
  else [zivil none a.streitwert]

/-- **Jeder Weg gegen die Fachfunktion:** Der letzte Knoten nennt genau die Gerichte, die die Funktionen nennen. -/
theorem gericht_weg_pruefung (a : Anliegen) : knotenGerichte ((weg a).getLast?.getD "") = erwartet a := by
  obtain ⟨b, s, ar, sch, f, m, w⟩ := a
  by_cases h : w ≤ 1500000 <;> cases b <;> cases s <;> cases ar <;> cases sch <;> cases f <;> cases m <;>
    simp [weg, erwartet, knotenGerichte, zivil, ofArt, ausserStreit, arbeit, amtshaftung, AHG.Haftung.zustaendig,
      ASGG.Zustaendigkeit.ersteInstanz, JN.Verlassenschaftszustaendigkeit.sachlichAusserStreit,
      JN.Zustaendigkeit.sachlichZustaendig, JN.Zustaendigkeit.grenzeBezirksgericht, h]

/-- **Zuerst die Behörde:** Mit einem Schreiben einer Behörde endet der Weg bei ihr, was auch sonst gilt. -/
theorem behoerde_zuerst (a : Anliegen) (h : a.behoerdenschreiben = true) : (weg a).getLast? = some "behoerde" := by
  simp [weg, h]

/-- **Endpunkte:** Familie und Verlassenschaft (Ehe, Unterhalt, außer Streit), Miete, Grenze, Besitzstörung und Wohnungseigentum im
    Bezirksgericht, Arbeit und Sozialversicherung im Landesgericht (in Wien Arbeits- und Sozialgericht), Amtshaftung im Landesgericht. -/
theorem endknoten_wert :
    ausserStreit = .bg ∧ zivil (some .ehesache) 100000000 = .bg ∧ zivil (some .unterhalt) 100000000 = .bg ∧
    zivil (some .bestand) 100000000 = .bg ∧ zivil (some .grenzen) 100000000 = .bg ∧ zivil (some .besitzstoerung) 100000000 = .bg ∧
    wegGericht true = some .bg ∧ arbeit false = .lg ∧ arbeit true = .asg ∧ amtshaftung 7 = some .lg := by
  decide

/-- Alle sieben Endpunkte sind erreichbar. -/
theorem gericht_endknoten_erreichbar :
    ([ (⟨true, false, false, false, false, false, 0⟩ : Anliegen), ⟨false, true, false, false, false, false, 0⟩,
       ⟨false, false, false, true, false, false, 0⟩, ⟨false, false, false, false, true, false, 0⟩,
       ⟨false, false, false, false, false, true, 0⟩, ⟨false, false, false, false, false, false, 1500001⟩,
       ⟨false, false, false, false, false, false, 1500000⟩ ].map (fun a => (weg a).getLast?)) =
    [some "behoerde", some "lgArbeit", some "lgSchaden", some "bgFamilie", some "bgMiete", some "lg", some "bg"] := by
  decide +kernel

/-- **Jeder Weg beginnt am Start und folgt den Kanten.** -/
theorem gericht_weg_folgt_kanten (a : Anliegen) :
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
  split
  · decide +kernel
  split
  · decide +kernel
  split <;> decide +kernel

theorem gericht_verlinkt : alleKnotenVerlinkt gerichtDiagramm = true := by decide +kernel

theorem gerichtDiagramm_wohlgeformt : gerichtDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Gerichte.Diagramm
