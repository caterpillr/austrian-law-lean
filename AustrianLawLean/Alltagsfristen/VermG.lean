import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VermG.Fristen

/-!
# Fristen nach dem Vermessungsgesetz für die Übersicht (§ 5 Abs 1 und 3, § 39 Abs 1 und 3 Z 2 VermG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schadloshaltung und Planbescheinigung nach dem Vermessungsgesetz | `vermg_schadloshaltung_ein_jahr`, `vermg_planbescheinigung_achtzehn_monate`, `vermg_naturstand_drei_monate`

namespace AustrianLawLean.Alltagsfristen.VermG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 5 Abs 1. -/
  | schadloshaltung
  /-- § 5 Abs 3. -/
  | festsetzungsantrag
  /-- § 39 Abs 1: höchstens 18 Monate alte Bescheinigung vor dem Verbücherungsantrag. -/
  | planbescheinigung
  /-- § 39 Abs 3 Z 2: höchstens drei Monate alte Naturstandserklärung beim Einlangen beim Vermessungsamt. -/
  | naturstandErklaerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schadloshaltung => .jahre 1
  | .festsetzungsantrag => .monate 3
  | .planbescheinigung => .monate 18
  | .naturstandErklaerung => .monate 3

def beginn : Zeile → Beginn
  | .schadloshaltung => .eintrittEreignis
  | .festsetzungsantrag => .zustellung
  -- die beiden rückwärts laufenden Fristen; den Wortlaut „ab wann“ legt der Beitrag fest
  | .planbescheinigung => .rueckwaertsAntragKurs
  | .naturstandErklaerung => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .schadloshaltung | .festsetzungsantrag | .planbescheinigung | .naturstandErklaerung => .offen

/-- Das rechnerische Ende ist im Modell ein Jahr nach dem Beginn. -/
theorem vermg_schadloshaltung_ein_jahr (b : Datum) :
    dauer .schadloshaltung = .jahre 1 ∧ AustrianLawLean.VermG.Fristen.fallfristRechnerisch b = b.plusJahre 1 := ⟨rfl, rfl⟩

/-- Ein Bescheid, zugestellt am 1. März 2027: Der Antrag am 1. Juni 2027 ist rechtzeitig, am 2. Juni nicht mehr. -/
theorem vermg_festsetzungsantrag_drei_monate :
    dauer .festsetzungsantrag = .monate 3 ∧
    AustrianLawLean.VermG.Fristen.festsetzungsantragRechtzeitig .keine ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.VermG.Fristen.festsetzungsantragRechtzeitig .keine ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-- Antrag beim Grundbuchsgericht am 31. August 2028: Eine am 1. März 2027 erteilte Bescheinigung ist noch höchstens 18 Monate alt,
    eine am 25. Februar 2027 erteilte nicht mehr. -/
theorem vermg_planbescheinigung_achtzehn_monate :
    dauer .planbescheinigung = .monate 18 ∧
    AustrianLawLean.VermG.Fristen.bescheinigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = .ja ∧
    AustrianLawLean.VermG.Fristen.bescheinigungRechtzeitig ⟨2027, 2, 25⟩ ⟨2028, 8, 31⟩ = .nein := by
  decide +kernel

/-- Einlangen beim Vermessungsamt am 30. Juni 2027: Eine Erklärung vom 30. März 2027 ist noch aktuell, eine vom 29. März nicht mehr. -/
theorem vermg_naturstand_drei_monate :
    dauer .naturstandErklaerung = .monate 3 ∧
    AustrianLawLean.VermG.Fristen.erklaerungAktuell ⟨2027, 3, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧
    AustrianLawLean.VermG.Fristen.erklaerungAktuell ⟨2027, 3, 29⟩ ⟨2027, 6, 30⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VermG
