import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.MehrfachGeringfuegig471g
import AustrianLawLean.ASVG.FreiwilligeVersicherung16
import AustrianLawLean.ASVG.Beitragssaetze51
import AustrianLawLean.ASVG.Faelligkeit58

/-!
# Entscheidungsbaum ‚Geringfügig oder mehrere Jobs: Bin ich versichert, und wer zahlt was?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 5 (`NOR40264322`), § 7 (`NOR40276428`), § 19a (`NOR40088140`),
§ 53a (`NOR40245133`), § 58 (`NOR40211781`), § 123 (`NOR40275019`), § 471f (`NOR40172563`), § 471h (`NOR40064798`).

Drei Bilder: (1) Bin ich versichert (§§ 5 Abs 1 Z 2, Abs 2 und 3, 7 Z 3 lit a, 471f ASVG), (2) Selbstversicherung bei geringfügiger Beschäftigung (§ 19a), (3) wer welchen Beitrag zahlt
(§§ 53a, 58). Die Weichen kommen aus `ASVG.Pflichtversicherung`, `ASVG.MehrfachGeringfuegig471g`, `ASVG.FreiwilligeVersicherung16`, `ASVG.Beitragssaetze51` und `ASVG.Faelligkeit58`.

## Befunde

* **Befund:** Die Grenze gilt ‚mehr als‘: Genau 551,10 Euro sind geringfügig, ein Cent darüber versichert voll (`gfb_grenze_wie_modell`).
* **Befund:** Zwei geringfügige Jobs, die zusammen über die Grenze kommen, machen voll versichert (`gfb_zusammen_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Gefragt ist nur das Entgelt aus Beschäftigungen nach dem ASVG (Dienstvertrag oder freier Dienstvertrag).
* Das Entgelt ist das im Kalendermonat gebührende. Wer nur wegen Beginn, Ende, Unterbrechung oder Kurzarbeit darunter bleibt, ist nicht geringfügig (§ 5 Abs 3 Z 1); die erste Frage nennt das.

## Nicht modelliert

Öffentlich Bedienstete und die übrigen Ausnahmen des § 5 Abs 1 Z 1 und 3 bis 19, Hausbesorger (nie geringfügig, § 5 Abs 3 Z 2), Dienstleistungsschecks, Selbständige, Abgaben des Dienstgebers
außer dem Unfallbeitrag, Arbeiterkammerumlage, die Deckelung nach § 53a Abs 4.

Mutation (30. Dezember 2026, `-j 1`, vor der Nacharbeit nach dem Review): 71 gültige Mutanten, 43 getötet, 28 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), die Cent-Darstellung und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Geringfügig oder mehrere Jobs als Entscheidungsbaum (§§ 5, 7, 19a, 53a, 471f ASVG) | `gfb_grenze_wie_modell`, `gfb_zusammen_wie_modell`, `gfb_selbst_wie_modell`, `gfb_beitrag_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammGeringfuegig

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Pflichtversicherung (grenze2026 grenze2027 versicherung selbstversicherungBeitrag2026 selbstversicherungBeitrag2027)
open ASVG.MehrfachGeringfuegig471g (job mehrfachVoraussetzungen)

def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Pflichtversicherung (`AustrianLawLean.ASVG.Pflichtversicherung ++ n)
def lM (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.MehrfachGeringfuegig471g (`AustrianLawLean.ASVG.MehrfachGeringfuegig471g ++ n)
def lF (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.FreiwilligeVersicherung16 (`AustrianLawLean.ASVG.FreiwilligeVersicherung16 ++ n)
def lB (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Beitragssaetze51 (`AustrianLawLean.ASVG.Beitragssaetze51 ++ n)
def lZ (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Faelligkeit58 (`AustrianLawLean.ASVG.Faelligkeit58 ++ n)

/-- Ein Cent-Betrag mit zwei Nachkommastellen. -/
def euroCent (c : Nat) : String := Grundlagen.DiagrammLinks.tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

/-! ## Erstes Bild: Bin ich versichert? -/

structure LageV where
  /-- Lehrling? -/
  lehre : Wertung
  /-- Bringt ein Job allein in einem vollen Monat mehr als die Grenze? -/
  einJobUeber : Wertung
  /-- Bringen mehrere Jobs zusammen mehr als die Grenze? -/
  zusammenUeber : Wertung

inductive BlattV where
  | lehre
  | voll
  | zusammen
  | nurUnfall
  | offen
  deriving DecidableEq, Repr

/-- Die Frage nach der Grenze, mit dem Betrag aus dem Modell (er gilt 2026 und 2027). -/
def frageEin : String := "Bringt ein Job allein in diesem\nMonat mehr als " ++ euroCent grenze2027 ++ "\n(2026 und 2027)? Für 1 Monat oder\nlänger vereinbart: im vollen Monat."

def versichertBaum : Baum LageV BlattV :=
  .fragen2 "lehre" "Machen Sie eine Lehre?" LageV.lehre "NOR40264322" (lP `geringfuegig) .offen
    (.blatt .lehre)
    (.fragen3 "ein" frageEin LageV.einJobUeber "NOR40264322" (lP `grenze2027)
      (.blatt .voll)
      (.fragen3 "zusammen" "Bringen alle Ihre Jobs zusammen\nim Monat mehr als diesen\nBetrag?" LageV.zusammenUeber "NOR40172563" (lM `mehrfachVoraussetzungen)
        (.blatt .zusammen) (.blatt .nurUnfall) (.blatt .offen))
      (.blatt .offen))

def BlattV.kasten : BlattV → Kasten
  | .lehre => ⟨"v-lehre", "Im Lehrverhältnis voll versichert\n(nie geringfügig). Ein Nebenjob kann\ngeringfügig sein: drittes Bild.", .ende, "NOR40264322", lP `geringfuegig⟩
  | .voll => ⟨"v-voll", "In diesem Job voll versichert\n(Kranken, Unfall, Pension). Der\nDienstgeber meldet Sie an. Weitere\nkleine Jobs: drittes Bild.", .ende, "NOR40264322", lP `versicherung⟩
  | .zusammen => ⟨"v-zusammen", "Voll versichert, rückwirkend ab dem\nersten Jobbeginn im Monat. Mit einer\nMitteilung an die Kasse sind Sie schon ab\nden ersten eigenen Beiträgen geschützt.\nBeitrag: drittes Bild.", .ende, "NOR40172563", lM `beginn⟩
  | .nurUnfall => ⟨"v-unfall", "Nur unfallversichert: keine\nKranken- und Pensionsversicherung\naus diesen Jobs. Sie können sich\nselbst versichern: zweites Bild.", .ende, "NOR40276428", lP `versicherung⟩
  | .offen => ⟨"v-offen", "Offen: Fragen Sie die Kasse,\nwie Sie versichert sind.", .ende, "NOR40264322", lP `versicherung⟩

/-! ## Zweites Bild: Selbstversicherung -/

structure LageS where
  /-- Sonst schon pflichtversichert in Kranken- oder Pensionsversicherung? -/
  sonstPflicht : Wertung
  /-- Wohnsitz in Österreich? -/
  inland : Wertung
  /-- Eigene Pension mit Bescheid oder Person des § 123 Abs 9 oder 10? -/
  ausgeschlossen : Wertung
  /-- Erstmals, und der Antrag binnen sechs Wochen nach Jobbeginn? -/
  rechtzeitig : Wertung

inductive BlattS where
  | sonst
  | ausland
  | ausschluss
  | abBeginn
  | abAntrag
  | offen
  deriving DecidableEq, Repr

/-- Die Kosten mit den Beträgen aus dem Modell. -/
def kosten : String := "Kosten: " ++ euroCent selbstversicherungBeitrag2026 ++ " (2026),\n" ++ euroCent selbstversicherungBeitrag2027 ++ " (2027) im Monat."

def selbstBaum : Baum LageS BlattS :=
  .fragen2 "sonst" "Haben Sie schon eine eigene Kranken- oder\nPensionsversicherung (Hauptjob, AMS-Geld,\nKinderbetreuungsgeld, Pension, selbständig)?\nMitversichert sein zählt nicht." LageS.sonstPflicht "NOR40088140" (lP `selbstversicherungGeringfuegig) .offen
    (.blatt .sonst)
    (.fragen2 "inland" "Wohnen Sie in Österreich?" LageS.inland "NOR40088140" (lP `selbstversicherungGeringfuegig) .offen
      (.fragen3 "aus" "Eigene Pension mit Bescheid, Arbeit\nim Ausland oder bei einer\ninternationalen Organisation, oder\neigene Versorgung eines freien Berufs?" LageS.ausgeschlossen "NOR40088140" (lF `ausgeschlossen19a)
        (.blatt .ausschluss)
        (.fragen3 "frist" "Zum ersten Mal, und Antrag\nspätestens 6 Wochen nach\nBeginn des Jobs?" LageS.rechtzeitig "NOR40088140" (lF `beginnGeringfuegig)
          (.blatt .abBeginn) (.blatt .abAntrag) (.blatt .offen))
        (.blatt .offen))
      (.blatt .ausland))

def BlattS.kasten : BlattS → Kasten
  | .sonst => ⟨"s-sonst", "Nicht möglich: Sie sind schon\nversichert. Nur die Pensionszeit für\nKindererziehung allein zählt nicht.", .ende, "NOR40088140", lF `zaehltAlsPflicht19a⟩
  | .ausland => ⟨"s-ausland", "Nicht möglich: nur mit Wohnsitz\nin Österreich.", .ende, "NOR40088140", lP `selbstversicherungGeringfuegig⟩
  | .ausschluss => ⟨"s-aus", "Meist ausgeschlossen. Fragen Sie\ndie Kasse, welche Gruppe gemeint ist.", .ende, "NOR40088140", lF `ausgeschlossen19a⟩
  | .abBeginn => ⟨"s-beginn", "Antrag bei der Kasse: gilt ab dem\nersten Tag des Jobs.\n" ++ kosten, .ende, "NOR40088140", lF `beginnGeringfuegig⟩
  | .abAntrag => ⟨"s-antrag", "Antrag bei der Kasse: gilt erst ab dem\nTag danach (nach Austritt oder\nnicht bezahltem Beitrag frühestens\nnach 3 Monaten). Jetzt stellen.\n" ++ kosten, .ende, "NOR40088140", lF `beginnGeringfuegig⟩
  | .offen => ⟨"s-offen", "Offen: Fragen Sie die Kasse, ob und\nab wann Sie sich versichern können.", .ende, "NOR40088140", lF `beginnGeringfuegig⟩

/-! ## Drittes Bild: Wer zahlt was? -/

structure LageB where
  /-- Voll versichert (durch Hauptjob oder mehrere Jobs zusammen)? -/
  vollversichert : Wertung

inductive BlattB where
  | pauschal
  | nurDg
  | offen
  deriving DecidableEq, Repr

/-- Der Pauschalbeitrag in Basispunkten aus dem Modell (1412 sind 14,12 %). -/
def satz : Nat := (ASVG.Beitragssaetze51.pauschalSatz true false).getD 0

def satzText : String := toString (satz / 100) ++ "," ++ toString (satz % 100) ++ " %"

def beitragBaum : Baum LageB BlattB :=
  .fragen3 "voll" "Haben Sie neben dem kleinen Job\neinen Job, der Sie voll versichert,\noder kommen mehrere kleine\nzusammen über die Grenze?" LageB.vollversichert "NOR40245133" (lB `pauschalSatz)
    (.blatt .pauschal) (.blatt .nurDg) (.blatt .offen)

def BlattB.kasten : BlattB → Kasten
  | .pauschal => ⟨"b-pauschal", "Für die kleinen Jobs zahlen Sie selbst\n" ++ satzText ++ " (Kranken 3,87, Pension 9,25\nund 1,00). Die Kasse schreibt den Beitrag\nvor, oft erst viel später: Geld zurücklegen.\nMit Vereinbarung bis 15. Jänner\ndes Folgejahres.", .ende, "NOR40245133", lB `pauschalAnteile⟩
  | .nurDg => ⟨"b-dg", "Sie zahlen keinen Beitrag. Der\nDienstgeber zahlt 1,1 % für die\nUnfallversicherung.", .ende, "NOR40245133", lB `geringfuegigUv⟩
  | .offen => ⟨"b-offen", "Offen: Fragen Sie die Kasse, was\nSie nachzahlen müssen.", .ende, "NOR40245133", lB `pauschalSatz⟩

def versichertDiagramm : Diagramm :=
  zeichnen "Geringfügig oder mehrere Jobs: bin ich versichert?\nUnfallversichert sind Sie in jedem Job." BlattV.kasten versichertBaum

def selbstDiagramm : Diagramm :=
  zeichnen "Nur geringfügig: kann ich mich selbst versichern?\nKranken- und Pensionsversicherung zusammen." BlattS.kasten selbstBaum

def beitragDiagramm : Diagramm :=
  zeichnen "Wer zahlt was beim kleinen Job?\nBeiträge für Dienstnehmer; Sätze 2026 und 2027." BlattB.kasten beitragBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Grenze ist in 2026 und 2027 551,10 Euro: Genau an ihr ist ein Job nur unfallversichert, einen Cent darüber voll; die Frage nennt diesen Betrag. -/
theorem gfb_grenze_wie_modell :
    grenze2026 = 55110 ∧ grenze2027 = 55110 ∧
    versicherung grenze2027 { art := .dienstnehmer, entgelt := grenze2027 } 0 = .nurUnfallversichert ∧
    versicherung grenze2027 { art := .dienstnehmer, entgelt := grenze2027 + 1 } 0 = .vollversichert ∧
    versicherung grenze2027 { art := .lehrling, entgelt := 1 } 0 = .vollversichert ∧
    frageEin = "Bringt ein Job allein in diesem\nMonat mehr als 551,10 €\n(2026 und 2027)? Für 1 Monat oder\nlänger vereinbart: im vollen Monat." ∧
    auswerten ⟨.ja, .nein, .nein⟩ versichertBaum = .lehre ∧ auswerten ⟨.nein, .ja, .nein⟩ versichertBaum = .voll := by
  decide +kernel

/-- **Satz:** Zwei geringfügige Jobs zusammen über der Grenze: Das Modell verlangt je Job geringfügig und die Summe darüber, der Baum endet bei ‚voll versichert‘; ohne die Summe nur beim Unfallschutz. -/
theorem gfb_zusammen_wie_modell :
    mehrfachVoraussetzungen grenze2027 [job 30000, job 30000] = true ∧
    mehrfachVoraussetzungen grenze2027 [job 30000, job 25110] = false ∧
    auswerten ⟨.nein, .nein, .ofBool (mehrfachVoraussetzungen grenze2027 [job 30000, job 30000])⟩ versichertBaum = .zusammen ∧
    auswerten ⟨.nein, .nein, .ofBool (mehrfachVoraussetzungen grenze2027 [job 30000, job 25110])⟩ versichertBaum = .nurUnfall := by
  decide +kernel

/-- **Satz:** Das zweite Bild folgt `selbstversicherungGeringfuegig` und dem Ausschluss des § 19a Abs 1 Satz 3; binnen sechs Wochen beginnt die Versicherung am Jobbeginn, danach am Tag nach dem Antrag. -/
theorem gfb_selbst_wie_modell :
    ASVG.Pflichtversicherung.selbstversicherungGeringfuegig true true false false = true ∧
    ASVG.Pflichtversicherung.selbstversicherungGeringfuegig true true true false = false ∧
    ASVG.Pflichtversicherung.selbstversicherungGeringfuegig true false false false = false ∧
    ASVG.FreiwilligeVersicherung16.ausgeschlossen19a true false = true ∧ ASVG.FreiwilligeVersicherung16.ausgeschlossen19a false true = true ∧
    auswerten ⟨.ja, .ja, .nein, .ja⟩ selbstBaum = .sonst ∧ auswerten ⟨.nein, .nein, .nein, .ja⟩ selbstBaum = .ausland ∧
    auswerten ⟨.nein, .ja, .ja, .ja⟩ selbstBaum = .ausschluss ∧ auswerten ⟨.nein, .ja, .nein, .ja⟩ selbstBaum = .abBeginn ∧
    auswerten ⟨.nein, .ja, .nein, .nein⟩ selbstBaum = .abAntrag ∧
    ASVG.FreiwilligeVersicherung16.beginnGeringfuegig (.erstmalig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩) = some ⟨2027, 3, 1⟩ ∧
    ASVG.FreiwilligeVersicherung16.beginnGeringfuegig (.erstmalig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩) = some ⟨2027, 4, 14⟩ ∧
    kosten = "Kosten: 83,49 € (2026),\n87,33 € (2027) im Monat." := by
  decide +kernel

/-- **Satz:** Der Pauschalbeitrag sind 14,12 %; er trifft die Vollversicherten, der Unfallbeitrag von 1,1 % den Dienstgeber; vereinbart ist der 15. Jänner des Folgejahres. -/
theorem gfb_beitrag_wie_modell :
    satz = 1412 ∧ satzText = "14,12 %" ∧ ASVG.Beitragssaetze51.geringfuegigUv = 110 ∧
    ASVG.Faelligkeit58.geringfuegigZahlungsziel 2027 true = some ⟨2028, 1, 15⟩ ∧
    ASVG.Faelligkeit58.schuldner false true true = .dienstnehmer ∧
    auswerten ⟨.ja⟩ beitragBaum = .pauschal ∧ auswerten ⟨.nein⟩ beitragBaum = .nurDg ∧ auswerten ⟨.offen⟩ beitragBaum = .offen := by
  decide +kernel

theorem gfb_offen_sichtbar : offeneGezeichnet BlattV.kasten [versichertBaum] = true ∧ offeneGezeichnet BlattS.kasten [selbstBaum] = true ∧ offeneGezeichnet BlattB.kasten [beitragBaum] = true := by decide +kernel

theorem gfb_verlinkt : alleKnotenVerlinkt versichertDiagramm = true ∧ alleKnotenVerlinkt selbstDiagramm = true ∧ alleKnotenVerlinkt beitragDiagramm = true := by decide +kernel

theorem gfb_wohlgeformt : versichertDiagramm.Wohlgeformt ∧ selbstDiagramm.Wohlgeformt ∧ beitragDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem gfb_pfeile_eindeutig :
    (versichertDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (selbstDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (beitragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
def probenV : List LageV := werte.flatMap fun a => werte.flatMap fun b => werte.map fun c => ⟨a, b, c⟩
/-- Je Feld eine Probe mit jedem Wert, sonst die Antworten, die bis zur letzten Frage führen. -/
def probenS : List LageS := werte.flatMap fun w => [⟨w, .ja, .nein, .ja⟩, ⟨.nein, w, .nein, .ja⟩, ⟨.nein, .ja, w, .ja⟩, ⟨.nein, .ja, .nein, w⟩]
def probenB : List LageB := werte.map fun a => ⟨a⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem gfb_proben :
    (probenV.map fun l => auswerten l versichertBaum) = [.lehre, .lehre, .lehre, .lehre, .lehre, .lehre, .lehre, .lehre, .lehre, .voll, .voll, .voll, .zusammen, .nurUnfall, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenS.map fun l => auswerten l selbstBaum) = [.sonst, .abBeginn, .ausschluss, .abBeginn, .abBeginn, .ausland, .abBeginn, .abAntrag, .offen, .offen, .offen, .offen] ∧
    (probenB.map fun l => auswerten l beitragBaum) = [.pauschal, .nurDg, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem gfb_kanten :
    (versichertDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["lehre|ja|v-lehre", "lehre|nein|ein", "ein|ja|v-voll", "ein|nein|zusammen", "zusammen|ja|v-zusammen", "zusammen|nein|v-unfall", "zusammen|unklar|v-offen", "ein|unklar|v-offen"] ∧
    (selbstDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["sonst|ja|s-sonst", "sonst|nein|inland", "inland|ja|aus", "aus|ja|s-aus", "aus|nein|frist", "frist|ja|s-beginn", "frist|nein|s-antrag", "frist|unklar|s-offen", "aus|unklar|s-offen", "inland|nein|s-ausland"] ∧
    (beitragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["voll|ja|b-pauschal", "voll|nein|b-dg", "voll|unklar|b-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammGeringfuegig
