import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkPflSchErhG.Beitraege

/-!
# Zahlungsfrist der Gemeinde nach § 37 Abs 5 Steiermärkisches Pflichtschulerhaltungsgesetz 2004

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Zahlung vorgeschriebener Schulerhaltungsbeiträge durch die Gemeinde (§ 37 Abs 5) | `stmk_zahlung_ein_monat`

namespace AustrianLawLean.Alltagsfristen.StmkPflSchErhG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zahlung der vorgeschriebenen Beiträge für eine Pflichtschule in einem anderen Bundesland (§ 37 Abs 5 Satz 2). -/
  | beitragszahlung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beitragszahlung => .monate 1

def beginn : Zeile → Beginn
  | .beitragszahlung => .zustellung

def frei : Zeile → Frei
  | .beitragszahlung => .offen

/-- Vorschreibung am 31. Jänner 2027: Zahlung bis 28. Februar. -/
theorem stmk_zahlung_ein_monat :
    dauer .beitragszahlung = .monate 1 ∧
    AustrianLawLean.StmkPflSchErhG.Beitraege.ersatzZahlungsEnde true ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ := by decide

end AustrianLawLean.Alltagsfristen.StmkPflSchErhG
