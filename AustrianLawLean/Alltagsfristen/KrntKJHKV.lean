import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntKJHKV.Kraefte

/-!
# Ausbildungsfristen der Kärntner Kinder- und Jugendhilfe für die Übersicht (§§ 4, 16 und 17 K-KJHKV)

Die festen Termine für vor dem 1. Juli 2027 Eingesetzte (LGBl. Nr. 70/2026) stehen im Anlass der Zeile und in den Beispielen.

## Geltungsbeginn

Gerechnet ab 1. Juli 2024 (§ 18 Abs 2), davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einführungslehrgang und Einführung in der Kärntner Kinder- und Jugendhilfe (K-KJHKV §§ 4, 16, 17) | `kjh_lehrgang_frist`, `kjh_einfuehrung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KrntKJHKV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.KrntKJHKV

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einführungslehrgang für Fachkräfte ohne Berufserfahrung (§ 4 Abs 1). -/
  | lehrgang
  /-- Einführung sonstiger Kräfte mit regelmäßigem Kontakt mit Minderjährigen (§ 16 Abs 6). -/
  | einfuehrung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .lehrgang => .jahre 3
  | .einfuehrung => .jahre 2

def beginn : Zeile → Beginn
  | .lehrgang => .dienstantritt
  | .einfuehrung => .dienstantritt

def frei : Zeile → Frei
  | .lehrgang => .offen
  | .einfuehrung => .offen

/-- Aufnahme am 30. August 2027: bis 30. August 2030 läuft die Frist, danach ist sie versäumt. Vor dem 1. Juli 2027
    Eingesetzte haben seit LGBl. Nr. 70/2026 bis 1. Juli 2030. -/
theorem kjh_lehrgang_frist :
    dauer .lehrgang = .jahre 3 ∧
    einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 30⟩ 95 = .fristLaeuft ∧
    einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 95 = .versaeumt ∧
    einfuehrungslehrgang true false ⟨2025, 3, 1⟩ ⟨2030, 7, 1⟩ 0 = .fristLaeuft := by
  decide +kernel

/-- Beginn am 5. Juli 2027: bis 5. Juli 2029. Vor dem 1. Juli 2027 Eingesetzte haben bis 1. Juli 2029. -/
theorem kjh_einfuehrung_frist :
    dauer .einfuehrung = .jahre 2 ∧
    einfuehrungSonstige true true false ⟨2027, 7, 5⟩ ⟨2029, 7, 5⟩ 0 = .fristLaeuft ∧
    einfuehrungSonstige true true false ⟨2027, 7, 5⟩ ⟨2029, 7, 6⟩ 0 = .versaeumt ∧
    einfuehrungSonstige true true false ⟨2025, 3, 1⟩ ⟨2029, 7, 1⟩ 0 = .fristLaeuft := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KrntKJHKV
