import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Kostenerstattung
import AustrianLawLean.ASVG.Auszahlung104

/-!
# Entscheidungsbaum ‚Wahlarzt: Was bekomme ich zurück?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 102 (`NOR12093566`), § 131 (`NOR40211065`), § 131a (`NOR40196134`), § 131b (`NOR40061150`), § 32b (`NOR40259065`, ab 1. Jänner 2027 `NOR40279576`).

Zwei Bilder: (1) wie viel die Kasse ersetzt (§§ 131, 131a, 131b ASVG), (2) bis wann der Antrag gestellt sein muss (§ 102 Abs 2). Die Weichen kommen aus `ASVG.Kostenerstattung` und
`ASVG.Auszahlung104`. Die Höhe nach § 131a und § 131b steht nicht im Modell: diese Blätter heißen ‚Offen‘.

## Befunde

* **Befund:** Beim Wahlarzt ohne Besonderheiten sind es nach dem Regelsatz der gelesenen Satzungen 80 % des Kassentarifs, höchstens das bezahlte Honorar (`wahl_hoehe_wie_modell`).
* **Befund:** Die Frist sind 42 Monate ab der Behandlung; nach nachträglich festgestellter Versicherung nie vor zwei Jahren ab Rechtskraft (`wahl_frist_wie_modell`).

## Spannungen

Keine eigenen; der Deckel mit dem Honorar stammt aus den Satzungen, nicht aus dem Gesetz (siehe `ASVG.Kostenerstattung`).

## Annahmen

* Gefragt ist eine Behandlung auf eigene Rechnung bei einer Versicherung nach dem ASVG.

## Nicht modelliert

Die Satzungen und Honorarordnungen, die Höhe nach §§ 131a, 131b, Barleistungen nach § 132, Zahnbehandlung, Psychotherapie und die gleichgestellten Leistungen (§ 135 Abs 1 Z 1 bis 4, ärztliche Verschreibung),
Ausland, Angehörige mit eigenem Anspruch (§ 133 Abs 4).

Mutation (30. Dezember 2026, `-j 1`, vor der Nacharbeit nach dem Review): 54 gültige Mutanten, 36 getötet, 18 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), die Cent-Darstellung und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wahlarzt und Kostenerstattung als Entscheidungsbaum (§§ 131, 131a, 131b, 102 ASVG) | `wahl_hoehe_wie_modell`, `wahl_frist_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammWahlarzt

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Kostenerstattung (erstattung Ergebnis ausgeschlossenDurchKrankenordnung)
open ASVG.Auszahlung104 (erstattungRechtzeitig)

def lK (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Kostenerstattung (`AustrianLawLean.ASVG.Kostenerstattung ++ n)
def lV (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Auszahlung104 (`AustrianLawLean.ASVG.Auszahlung104 ++ n)

/-! ## Erstes Bild: Wie viel? -/

structure LageH where
  /-- Vertragspartner oder Einrichtung der Kasse? -/
  vertragspartner : Wertung
  /-- Notfall im Inland, kein Vertragspartner rechtzeitig erreichbar? -/
  notfall : Wertung
  /-- Gibt es gerade keine Verträge (vertragsloser Zustand oder Beruf ohne Verträge)? -/
  vertragslos : Wertung
  /-- Approbierter Arzt ohne das Recht nach EU-Recht? -/
  unberechtigt : Wertung
  /-- In derselben Krankheit auch bei einem Vertragspartner gewesen? -/
  auchVertrag : Wertung

inductive BlattH where
  | sachleistung
  | notfall
  | vertragslos
  | unberechtigt
  | ausschluss
  | tarif
  | offen
  deriving DecidableEq, Repr

def hoeheBaum : Baum LageH BlattH :=
  .fragen3 "vp" "War es eine Vertragsärztin, ein\nVertragsarzt oder eine Einrichtung Ihrer\nKasse (sie verrechnet direkt mit ihr)?" LageH.vertragspartner "NOR40211065" (lK `Inanspruchnahme)
    (.blatt .sachleistung)
    (.fragen3 "notfall" "Unfall oder plötzliche Erkrankung in\nÖsterreich, und niemand mit Vertrag\nkonnte rechtzeitig helfen?" LageH.notfall "NOR40211065" (lK `erstattung)
      (.blatt .notfall)
      (.fragen2 "los" "Fehlt für diese Berufsgruppe derzeit\nein Vertrag (vertragsloser Zustand oder\nnoch nie einer)?" LageH.vertragslos "NOR40196134" (lK `erstattung) .offen
        (.blatt .vertragslos)
        (.fragen3 "appr" "War es ein ‚approbierter Arzt‘ ohne\nBerechtigung nach EU-Recht für die\nAllgemeinmedizin der Kassen?" LageH.unberechtigt "NOR40211065" (lK `erstattung)
          (.blatt .unberechtigt)
          (.fragen3 "auch" "Waren Sie in derselben Krankheit auch\nbei einem Vertragspartner oder einer\nEinrichtung der Kasse?" LageH.auchVertrag "NOR40211065" (lK `ausgeschlossenDurchKrankenordnung)
            (.blatt .ausschluss) (.blatt .tarif) (.blatt .offen))
          (.blatt .offen)))
      (.blatt .offen))
    (.blatt .offen)

def BlattH.kasten : BlattH → Kasten
  | .sachleistung => ⟨"h-sach", "Keine Erstattung: Die Kasse hat die\nLeistung schon bezahlt. Haben Sie\ndort trotzdem privat bezahlt, fragen\nSie die Kasse, warum.", .ende, "NOR40211065", lK `erstattung⟩
  | .notfall => ⟨"h-notfall", "Ersatz nach der Satzung, auch für\nSpital und Transport (keine Bergung\nbei Sport und Touristik). Weiter so\nbald wie möglich zur Vertragsstelle, wenn\ngefahrlos und Sie nicht privat bleiben.\nRechnung einreichen (Bild 2).", .ende, "NOR40211065", lK `erstattung⟩
  | .vertragslos => ⟨"h-los", "Offen: Im vertragslosen Zustand der\nfrühere Wahlarzt-Betrag (Satzung kann\nerhöhen); gab es nie Verträge: Zuschuss\nnach Satzung. Kasse fragen (Bild 2).", .ende, "NOR40196134", lK `erstattung⟩
  | .unberechtigt => ⟨"h-appr", "Keine Erstattung nach § 131:\nfür diesen Arzt gibt es keinen\nAnspruch. Fragen Sie vor dem\nTermin nach der Berechtigung.", .ende, "NOR40211065", lK `erstattung⟩
  | .ausschluss => ⟨"h-aus", "Offen: Die Krankenordnung Ihrer\nKasse kann die Erstattung ausschließen.\nDort nachsehen oder fragen, dann\neinreichen (Bild 2).", .ende, "NOR40211065", lK `ausgeschlossenDurchKrankenordnung⟩
  | .tarif => ⟨"h-tarif", "Meist 80 % von dem, was die Kasse\neinem Vertragspartner zahlt, höchstens\nIhre Zahlung (Satzung). Mehrhonorar\ntragen Sie selbst. Bei Versorgungslücke\nkann die Satzung mehr vorsehen.\nRechnung einreichen (Bild 2).", .ende, "NOR40211065", lK `erstattung⟩
  | .offen => ⟨"h-offen", "Offen: Fragen Sie die Kasse, was\nsie ersetzt, und reichen Sie die\nRechnung trotzdem ein (Bild 2).", .ende, "NOR40211065", lK `erstattung⟩

/-! ## Zweites Bild: Frist -/

structure LageF where
  /-- Liegt die Behandlung schon mehr als 42 Monate zurück? -/
  ueber42 : Wertung
  /-- Versicherung erst nachträglich festgestellt, und die Feststellung ist vor weniger als zwei Jahren rechtskräftig geworden? -/
  nachtraeglich : Wertung

inductive BlattF where
  | jetzt
  | nochmoeglich
  | verfallen
  | offen
  deriving DecidableEq, Repr

def fristBaum : Baum LageF BlattF :=
  .fragen3 "alt" "Ist der letzte Tag der 42 Monate\nnach der Behandlung schon vorbei?" LageF.ueber42 "NOR12093566" (lV `erstattungRechtzeitig)
    (.fragen2 "nachtr" "Wurde Ihre Versicherung erst später\nfestgestellt, und ist das seit weniger\nals 2 Jahren rechtskräftig?" LageF.nachtraeglich "NOR12093566" (lV `erstattungRechtzeitig) .offen
      (.blatt .nochmoeglich) (.blatt .verfallen))
    (.blatt .jetzt)
    (.blatt .offen)

def BlattF.kasten : BlattF → Kasten
  | .jetzt => ⟨"f-jetzt", "Ärztinnen und Ärzte müssen die bezahlte\nRechnung mit Ihrer Zustimmung an die\nKasse schicken: nachprüfen. Sonst selbst\neinreichen (online oder per Post).", .ende, "NOR12093566", lV `erstattungRechtzeitig⟩
  | .nochmoeglich => ⟨"f-noch", "Noch möglich: sofort einreichen,\nmit dem Bescheid oder Urteil über\ndie Versicherung.", .ende, "NOR12093566", lV `erstattungRechtzeitig⟩
  | .verfallen => ⟨"f-vorbei", "Der Anspruch ist verfallen.", .ende, "NOR12093566", lV `erstattungRechtzeitig⟩
  | .offen => ⟨"f-offen", "Offen: Reichen Sie sofort ein und\nfragen Sie die Kasse.", .ende, "NOR12093566", lV `erstattungRechtzeitig⟩

def hoeheDiagramm : Diagramm :=
  zeichnen "Wahlarzt: was bekomme ich zurück?\nFür Versicherte nach dem ASVG." BlattH.kasten hoeheBaum

def fristDiagramm : Diagramm :=
  zeichnen "Wahlarzt: bis wann einreichen?\nFrist: 42 Monate nach der Behandlung." BlattF.kasten fristBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Weichen des ersten Bildes passen zu `erstattung`: Vertragspartner ist Sachleistung, Notfall nach Satzung, unberechtigter Arzt ohne Erstattung, sonst 80 % des Tarifs bis zum Honorar;
    die Krankenordnung schließt nur aus, wenn auch ein Vertragspartner behandelt hat und sie das vorsieht. -/
theorem wahl_hoehe_wie_modell :
    erstattung .vertragspartner true false 80 6000 12000 = .sachleistung ∧
    erstattung .notfallNaechsterreichbarer true false 80 6000 12000 = .erstattungNachSatzung ∧
    erstattung .wahlarzt false false 80 6000 12000 = .keineErstattung ∧
    erstattung .wahlarzt true false 80 6000 12000 = .erstattung 4800 ∧
    erstattung .wahlarzt true false 80 6000 3000 = .erstattung 3000 ∧
    ausgeschlossenDurchKrankenordnung true true = true ∧ ausgeschlossenDurchKrankenordnung false true = false ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ hoeheBaum = .sachleistung ∧
    auswerten ⟨.nein, .ja, .nein, .nein, .nein⟩ hoeheBaum = .notfall ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .nein⟩ hoeheBaum = .vertragslos ∧
    auswerten ⟨.nein, .nein, .nein, .ja, .nein⟩ hoeheBaum = .unberechtigt ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .ja⟩ hoeheBaum = .ausschluss ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ hoeheBaum = .tarif := by
  decide +kernel

/-- **Satz:** 42 Monate ab der Behandlung; am letzten Tag rechtzeitig, danach nicht, außer die Versicherung wurde nachträglich festgestellt und die zwei Jahre ab Rechtskraft laufen noch. -/
theorem wahl_frist_wie_modell :
    let b : Datum := ⟨2024, 3, 4⟩
    erstattungRechtzeitig b none ⟨2027, 9, 3⟩ = .ja ∧ erstattungRechtzeitig b none ⟨2027, 9, 30⟩ = .nein ∧
    erstattungRechtzeitig b (some ⟨2027, 1, 11⟩) ⟨2028, 1, 10⟩ = .ja ∧ erstattungRechtzeitig b (some ⟨2027, 1, 11⟩) ⟨2029, 2, 1⟩ = .nein ∧
    auswerten ⟨.nein, .nein⟩ fristBaum = .jetzt ∧ auswerten ⟨.ja, .ja⟩ fristBaum = .nochmoeglich ∧ auswerten ⟨.ja, .nein⟩ fristBaum = .verfallen ∧ auswerten ⟨.offen, .nein⟩ fristBaum = .offen := by
  decide +kernel

theorem wahl_offen_sichtbar : offeneGezeichnet BlattH.kasten [hoeheBaum] = true ∧ offeneGezeichnet BlattF.kasten [fristBaum] = true := by decide +kernel

theorem wahl_verlinkt : alleKnotenVerlinkt hoeheDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true := by decide +kernel

theorem wahl_wohlgeformt : hoeheDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem wahl_pfeile_eindeutig :
    (hoeheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
/-- Je Feld eine Probe mit jedem Wert, sonst ‚nein‘. -/
def probenH : List LageH := werte.flatMap fun w => [⟨w, .nein, .nein, .nein, .nein⟩, ⟨.nein, w, .nein, .nein, .nein⟩, ⟨.nein, .nein, w, .nein, .nein⟩, ⟨.nein, .nein, .nein, w, .nein⟩, ⟨.nein, .nein, .nein, .nein, w⟩]
def probenF : List LageF := werte.flatMap fun a => werte.map fun b => ⟨a, b⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem wahl_proben :
    (probenH.map fun l => auswerten l hoeheBaum) = [.sachleistung, .notfall, .vertragslos, .unberechtigt, .ausschluss, .tarif, .tarif, .tarif, .tarif, .tarif, .offen, .offen, .offen, .offen, .offen] ∧
    (probenF.map fun l => auswerten l fristBaum) = [.nochmoeglich, .verfallen, .offen, .jetzt, .jetzt, .jetzt, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem wahl_kanten :
    (hoeheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["vp|ja|h-sach", "vp|nein|notfall", "notfall|ja|h-notfall", "notfall|nein|los", "los|ja|h-los", "los|nein|appr", "appr|ja|h-appr", "appr|nein|auch", "auch|ja|h-aus", "auch|nein|h-tarif", "auch|unklar|h-offen", "appr|unklar|h-offen", "notfall|unklar|h-offen", "vp|unklar|h-offen"] ∧
    (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["alt|ja|nachtr", "nachtr|ja|f-noch", "nachtr|nein|f-vorbei", "alt|nein|f-jetzt", "alt|unklar|f-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammWahlarzt
