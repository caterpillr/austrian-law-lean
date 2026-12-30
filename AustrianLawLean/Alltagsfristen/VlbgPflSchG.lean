import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VlbgPflSchG.Bewilligung

/-!
# Frist für die Verlängerung des Pflanzenschutzmittelausweises in Vorarlberg (§ 16 Abs 8 Vlbg. Pflanzenschutzgesetz)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vorarlberg, Fortbildung beim Antrag höchstens zwei Jahre alt (§ 16 Abs 8 Vlbg. Pflanzenschutzgesetz) | `vlbg_pflschg_fortbildungsfrist`

namespace AustrianLawLean.Alltagsfristen.VlbgPflSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Fortbildung beim Antrag auf Verlängerung des Ausweises (§ 16 Abs 8). -/
  | fortbildungAusweis
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fortbildungAusweis => .jahre 2

def beginn : Zeile → Beginn
  | .fortbildungAusweis => .rueckwaertsAntragKurs

def frei : Zeile → Frei
  | .fortbildungAusweis => .nichtErfasst

/-- Teilnahme am 10. März 2025: ein Antrag am 10. März 2027 ist rechtzeitig, am 11. März nicht. -/
theorem vlbg_pflschg_fortbildungsfrist :
    dauer .fortbildungAusweis = .jahre 2 ∧
    AustrianLawLean.VlbgPflSchG.Bewilligung.fortbildungAktuell ⟨2025, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧
    AustrianLawLean.VlbgPflSchG.Bewilligung.fortbildungAktuell ⟨2025, 3, 10⟩ ⟨2027, 3, 11⟩ = false := by decide

end AustrianLawLean.Alltagsfristen.VlbgPflSchG
