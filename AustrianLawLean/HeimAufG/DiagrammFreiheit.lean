import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.HeimAufG.Freiheitsbeschraenkung
import AustrianLawLean.HeimAufG.Gericht
import AustrianLawLean.HeimAufG.Nachpruefung
import AustrianLawLean.UbG.Voraussetzungen
import AustrianLawLean.UbG.Ueberpruefung
import AustrianLawLean.UbG.Kontrolle

/-!
# Entscheidungsbaum ‚Im Heim oder Spital festgehalten‘

Drei Bilder: (1) welches Gesetz gilt und wer hilft (§ 2 HeimAufG, `NOR40192834`; § 2 UbG, `NOR40245841`); (2) Heim: liegt eine Freiheitsbeschränkung vor und was
tun (§§ 3, 11, 12, 19a HeimAufG, `NOR40192835`, `NOR40192839`, `NOR40254165`, `NOR40254168`); (3) Psychiatrie (§§ 4 bis 7, 19 bis 31, 38a UbG).
Stand 29. Dezember 2026. Die Texte der §§ 2 bis 17 und 19a HeimAufG sowie der §§ 2 bis 11, 14, 17 bis 20, 22 bis 38a UbG wurden am 29. Dezember 2026 im RIS
gelesen; die Fassung zum 1. Juli 2027 ist bei den verglichenen Paragraphen (HeimAufG §§ 3, 5, 11, 13, 19a; UbG §§ 3, 10, 20, 26, 38a) wortgleich.

## Rechtsprechung

Die Sätze zum Begriff der Freiheitsbeschränkung folgen `HeimAufG.Freiheitsbeschraenkung` (RS0121227: Medikamente nur, wenn sie unmittelbar den Bewegungsdrang
unterbinden sollen). Neue Rechtsprechung wurde für die Bäume nicht abgefragt.

## Befunde

* **Befund:** Bild 2 nennt genau dann keine Freiheitsbeschränkung, wenn `begriff` keine annimmt (`freiheit_begriff_wie_modell`).
* **Befund:** Bild 1 ordnet die Einrichtung wie `geltung` ein (`freiheit_geltung_wie_modell`).

## Zweifel

* Ob eine Gefahr vorliegt, ob es schonendere Wege gibt und ob die Person zustimmen konnte, stellt das Gericht fest; die Bilder entscheiden das nie.

## Nicht modelliert

* Haft, Unterbringung nach dem StGB, Minderjährige in Einrichtungen der Kinder- und Jugendhilfe im Einzelnen, Weisungen an Heimleitungen, Heimvertragsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 11 bis 16, 19a HeimAufG, §§ 2, 4, 7, 19, 20, 26, 28, 38a UbG (Entscheidungsbaum Freiheitsbeschränkung) | `freiheit_geltung_wie_modell`, `freiheit_begriff_wie_modell`, `freiheit_fristen_wie_modell`, `freiheit_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.HeimAufG.DiagrammFreiheit

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.HeimAufG.Freiheitsbeschraenkung (Einrichtung Geltung geltung Massnahme Begriff begriff Mittel)

def norHeim2 : String := "NOR40192834"
def norHeim3 : String := "NOR40192835"
def norHeim11 : String := "NOR40192839"
def norHeim19a : String := "NOR40254168"
def norUbg4 : String := "NOR40245843"
def norUbg19 : String := "NOR40254146"
def norUbg28 : String := "NOR40245864"
def norUbg38a : String := "NOR40245877"

def linkGeltung : String := docs `AustrianLawLean.HeimAufG.Freiheitsbeschraenkung `AustrianLawLean.HeimAufG.Freiheitsbeschraenkung.geltung
def linkBegriff : String := docs `AustrianLawLean.HeimAufG.Freiheitsbeschraenkung `AustrianLawLean.HeimAufG.Freiheitsbeschraenkung.begriff
def linkAntrag : String := docs `AustrianLawLean.HeimAufG.Gericht `AustrianLawLean.HeimAufG.Gericht.antrag
def linkNach19a : String := docs `AustrianLawLean.HeimAufG.Nachpruefung `AustrianLawLean.HeimAufG.Nachpruefung.nachtraeglich
def linkVerlangen : String := docs `AustrianLawLean.UbG.Voraussetzungen `AustrianLawLean.UbG.Voraussetzungen.aufVerlangen
def linkAnhoerung : String := docs `AustrianLawLean.UbG.Kontrolle `AustrianLawLean.UbG.Kontrolle.anhoerungSpaetestens
def linkNach38a : String := docs `AustrianLawLean.UbG.Ueberpruefung `AustrianLawLean.UbG.Ueberpruefung.nachpruefung

/-- Zwei sichtbare Antworten: Nur ein sicheres Ja führt zum ersten Ast, sonst zum zweiten. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-! ## Erstes Bild: Welches Gesetz gilt? -/

structure LageO where
  /-- Krankenanstalt oder Abteilung für Psychiatrie oder Kinder- und Jugendpsychiatrie (§ 2 Abs 1 UbG)? -/
  psychiatrie : Wertung := .offen
  /-- Alten-, Pflege- oder Behindertenheim, oder Einrichtung für mindestens drei Menschen (§ 2 Abs 1 HeimAufG)? -/
  heim : Wertung := .offen
  /-- Anderes Spital und die Person braucht wegen psychischer Krankheit oder geistiger Behinderung ständige Pflege (§ 2 Abs 1 Satz 2)? -/
  spitalPflege : Wertung := .offen

inductive BlattO where
  | ubg
  | heim
  | anders
  deriving DecidableEq, Repr

def ortBaum : Baum LageO BlattO :=
  sicherJa "psy" "Psychiatrie, auch für\nKinder und Jugendliche?" LageO.psychiatrie norHeim2 linkGeltung (.blatt .ubg)
    (sicherJa "heim" "Alten-, Pflege- oder\nBehindertenheim, oder\nEinrichtung mit 3 oder\nmehr solchen Plätzen?" LageO.heim norHeim2 linkGeltung (.blatt .heim)
      (sicherJa "spital" "Spital, und die Person\nbraucht wegen Demenz,\nBehinderung o. Ä.\nständig Pflege?" LageO.spitalPflege norHeim2 linkGeltung (.blatt .heim) (.blatt .anders)))

def BlattO.kasten : BlattO → Kasten
  | .ubg => { id := "o-ubg", text := "Unterbringungsgesetz.\nVerlangen Sie die\nPatientenanwaltschaft.\nWeiter mit Bild 3.", nor := norHeim2, url := linkGeltung }
  | .heim => { id := "o-heim", text := "Heimaufenthaltsgesetz.\nRufen Sie die Bewohner-\nvertretung an.\nWeiter mit Bild 2.", nor := norHeim2, url := linkGeltung }
  | .anders => { id := "o-anders", text := "Offen: Andere Regeln.\nFragen Sie im Spital,\nworauf es sich stützt,\nund holen Sie Rat.", nor := norHeim2, url := linkGeltung }

/-! ## Zweites Bild: Heim und Spital (HeimAufG) -/

structure LageH where
  /-- § 3 Abs 1: Wird ein Ortswechsel gegen oder ohne Willen mit körperlichen Mitteln verhindert oder angedroht? -/
  gehindert : Wertung := .offen
  /-- § 3 Abs 1a: alterstypisch bei einem Minderjährigen? -/
  alterstypisch : Wertung := .offen
  /-- § 3 Abs 2: Hat die entscheidungsfähige Person selbst zugestimmt? -/
  zugestimmt : Wertung := .offen
  /-- § 19a: Ist die Beschränkung schon beendet? -/
  beendet : Wertung := .offen

inductive BlattH where
  | keine
  | alterstypisch
  | zugestimmt
  | antrag
  | nachtraeglich
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Es ist sicher nicht der Fall, dass jemand gehindert wird. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

def heimBaum : Baum LageH BlattH :=
  sicherNein "geh" "Wird die Person am\nOrtswechsel gehindert?\n(Gurt, Gitter, Tür,\nSchlafmittel, Drohung)" LageH.gehindert norHeim3 linkBegriff (.blatt .keine)
    (sicherJa "alt" "Minderjährig, und das\nist in diesem Alter\nüblich?" LageH.alterstypisch norHeim3 linkBegriff (.blatt .alterstypisch)
      (sicherJa "zu" "Hat die Person selbst\nzugestimmt und konnte\nsie das verstehen?" LageH.zugestimmt norHeim3 linkBegriff (.blatt .zugestimmt)
        (sicherJa "end" "Ist die Beschränkung\nschon beendet?" LageH.beendet norHeim19a linkNach19a (.blatt .nachtraeglich) (.blatt .antrag))))

def BlattH.kasten : BlattH → Kasten
  | .keine => { id := "h-keine", text := "Offen: Keine Beschränkung\nnach dem Gesetz. Andere\nVorwürfe: Rat holen.", nor := norHeim3, url := linkBegriff }
  | .alterstypisch => { id := "h-alt", text := "Offen: Dann keine\nBeschränkung nach dem\nGesetz. Zweifel? Die\nBewohnervertretung\nfragen.", nor := norHeim3, url := linkBegriff }
  | .zugestimmt => { id := "h-zu", text := "Keine Beschränkung,\nsolange die Person\nzustimmt. Sie kann die\nZustimmung zurückziehen.", nor := norHeim3, url := linkBegriff }
  | .antrag => { id := "h-antrag", text := "Antrag beim Bezirks-\ngericht. Es kommt\nbinnen 7 Tagen ins\nHaus. Die Bewohner-\nvertretung hilft.", nor := norHeim11, url := linkAntrag }
  | .nachtraeglich => { id := "h-nach", text := "Nachträglich prüfen\nlassen: Antrag der Person\noder ihrer Vertretung.", nor := norHeim19a, url := linkNach19a }

/-! ## Drittes Bild: Psychiatrie (UbG) -/

structure LageP where
  /-- § 4: auf eigenes schriftliches Verlangen untergebracht? -/
  verlangen : Wertung := .offen
  /-- § 38a: noch untergebracht? -/
  untergebracht : Wertung := .offen
  /-- § 38a: seit dem Ende nicht mehr als drei Jahre vergangen? -/
  dreiJahre : Wertung := .offen
  /-- § 26: Hat das Gericht in der mündlichen Verhandlung schon zulässig erklärt? -/
  zulaessig : Wertung := .offen

inductive BlattP where
  | verlangen
  | nachtraeglich
  | zuSpaet
  | vorVerhandlung
  | rekurs
  deriving DecidableEq, Repr

def psychBaum : Baum LageP BlattP :=
  sicherJa "verl" "Ist die Person auf\neigenen schriftlichen\nWunsch dort?" LageP.verlangen norUbg4 linkVerlangen (.blatt .verlangen)
    (sicherNein "noch" "Ist sie schon wieder\nentlassen?" LageP.untergebracht norUbg38a linkNach38a
      (sicherJa "zul" "Hat das Gericht in der\nVerhandlung die Unter-\nbringung erlaubt?" LageP.zulaessig norUbg28 linkAnhoerung (.blatt .rekurs) (.blatt .vorVerhandlung))
      (sicherNein "drei" "Seit dem Ende mehr\nals 3 Jahre vorbei?" LageP.dreiJahre norUbg38a linkNach38a (.blatt .nachtraeglich) (.blatt .zuSpaet)))

def BlattP.kasten : BlattP → Kasten
  | .verlangen => { id := "p-verl", text := "Sie kann jederzeit\nwiderrufen, auch ohne\nWorte. Höchstens 6,\nmit neuem Wunsch 10\nWochen.", nor := norUbg4, url := linkVerlangen }
  | .nachtraeglich => { id := "p-nach", text := "Nachträglich prüfen\nlassen: Antrag beim\nBezirksgericht, bis 3\nJahre nach dem Ende.", nor := norUbg38a, url := linkNach38a }
  | .zuSpaet => { id := "p-spaet", text := "Offen: Frist wohl vorbei.\nSofort bei der Patienten-\nanwaltschaft fragen.", nor := norUbg38a, url := linkNach38a }
  | .vorVerhandlung => { id := "p-vor", text := "Das Gericht kommt\nbinnen 4 Tagen.\nPatientenanwaltschaft\nverlangen, zweite\nUntersuchung verlangen.", nor := norUbg19, url := linkAnhoerung }
  | .rekurs => { id := "p-rek", text := "Rekurs binnen 14 Tagen\nab Zustellung. Auch\nspäter: Antrag auf neue\nPrüfung.", nor := norUbg28, url := linkAnhoerung }

def ortDiagramm : Diagramm := zeichnen "Festgehalten: Welches Gesetz gilt?" BlattO.kasten ortBaum
def heimDiagramm : Diagramm := zeichnen "Im Heim: Was ist das, und wer prüft es?" BlattH.kasten heimBaum
def psychDiagramm : Diagramm := zeichnen "In der Psychiatrie: Wer prüft?" BlattP.kasten psychBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Einrichtung des Modells zu den Antworten in Bild 1. -/
def einrichtungAus (psy heim spital : Bool) : Einrichtung :=
  if psy then .psychiatrischeAbteilung else if heim then .altenPflegeheim else .krankenanstalt spital

/-- **Satz:** Bild 1 ordnet die Einrichtung wie `geltung` ein. -/
theorem freiheit_geltung_wie_modell (psy heim spital : Bool) :
    (auswerten { psychiatrie := .ofBool psy, heim := .ofBool heim, spitalPflege := .ofBool spital } ortBaum = .ubg ↔
      geltung (einrichtungAus psy heim spital) = .psychiatrischeAbteilungGiltUbG) ∧
    (auswerten { psychiatrie := .ofBool psy, heim := .ofBool heim, spitalPflege := .ofBool spital } ortBaum = .heim ↔
      geltung (einrichtungAus psy heim spital) = .gilt) := by
  cases psy <;> cases heim <;> cases spital <;> decide

/-- **Satz:** Bild 2 nennt ein Antragsrecht (Kasten ‚Antrag‘ oder ‚nachträglich‘) genau dann, wenn nach `begriff` eine Freiheitsbeschränkung vorliegt. -/
theorem freiheit_begriff_wie_modell (g a z e : Bool) :
    (auswerten { gehindert := .ofBool g, alterstypisch := .ofBool a, zugestimmt := .ofBool z, beendet := .ofBool e } heimBaum = .antrag ∨
     auswerten { gehindert := .ofBool g, alterstypisch := .ofBool a, zugestimmt := .ofBool z, beendet := .ofBool e } heimBaum = .nachtraeglich) ↔
      begriff ⟨if g then .mechanisch else .keinPhysischesMittel, g, a, z⟩ = .freiheitsbeschraenkung := by
  cases g <;> cases a <;> cases z <;> cases e <;> decide

/-- **Satz:** Die Fristen und Grenzen der Bilder stehen in den Modellen: Heim Anhörung binnen 7 Tagen, Psychiatrie binnen 4 Tagen (jeweils mit Verschiebung nur
nach hinten), höchstens 6 und 10 Wochen auf eigenes Verlangen (42 und 70 Tage nach Beginn), 6 Monate Höchstfrist im Heim. -/
theorem freiheit_fristen_wie_modell :
    (∀ t, t + 7 ≤ Gericht.anhoerungSpaetestens t) ∧ (∀ t, t + 4 ≤ UbG.Kontrolle.anhoerungSpaetestens t) ∧
    UbG.Voraussetzungen.letzterTag 100 false = 142 ∧ UbG.Voraussetzungen.letzterTag 100 true = 170 := by
  refine ⟨Gericht.anhoerung_nie_vor_ablauf, fun t => UbG.Fristen.fristende_nie_frueher t 4, ?_, ?_⟩ <;> decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem freiheit_jedes_blatt :
    (∀ b : BlattO, b ∈ ortBaum.blaetter) ∧ (∀ b : BlattH, b ∈ heimBaum.blaetter) ∧ (∀ b : BlattP, b ∈ psychBaum.blaetter) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem freiheit_anfang : ortDiagramm.knoten.head?.map (·.id) = some "psy" ∧ heimDiagramm.knoten.head?.map (·.id) = some "geh" ∧
    psychDiagramm.knoten.head?.map (·.id) = some "verl" := by
  decide +kernel

theorem freiheit_offen_sichtbar : offeneGezeichnet BlattO.kasten [ortBaum] = true ∧ offeneGezeichnet BlattH.kasten [heimBaum] = true ∧
    offeneGezeichnet BlattP.kasten [psychBaum] = true := by
  decide +kernel

theorem freiheit_verlinkt : alleKnotenVerlinkt ortDiagramm = true ∧ alleKnotenVerlinkt heimDiagramm = true ∧ alleKnotenVerlinkt psychDiagramm = true := by
  decide +kernel

theorem freiheit_wohlgeformt : ortDiagramm.Wohlgeformt ∧ heimDiagramm.Wohlgeformt ∧ psychDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.HeimAufG.DiagrammFreiheit
