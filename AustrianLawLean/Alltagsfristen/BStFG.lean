import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BStFG.Schwellen

/-!
# Rechnung einer Stiftung oder eines Fonds des Bundes für die Übersicht (§ 20 Abs 1 und 7 BStFG)

Die Zeile der Fristen-Seite: Übermittlung an die Behörde binnen neun Monaten nach dem Rechnungsjahr; erstellt sein muss die Rechnung
binnen fünf Monaten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rechnung einer Stiftung oder eines Fonds des Bundes (§ 20 BStFG) | `bstfg_rechnung_uebermitteln`

namespace AustrianLawLean.Alltagsfristen.BStFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rechnung samt Prüfbericht der Behörde übermitteln (§ 20 Abs 7). -/
  | rechnungUebermitteln
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rechnungUebermitteln => .monate 9

def beginn : Zeile → Beginn
  | .rechnungUebermitteln => .eintrittEreignis

def frei : Zeile → Frei
  | .rechnungUebermitteln => .offen

/-- Rechnungsjahr bis 31. Dezember 2025: Die Rechnung ist bis 31. Mai 2026 (Sonntag) zu erstellen und bis 30. September 2026
    der Behörde zu übermitteln. -/
theorem bstfg_rechnung_uebermitteln :
    dauer .rechnungUebermitteln = .monate 9 ∧
    AustrianLawLean.BStFG.rechnungFrist ⟨2025, 12, 31⟩ ⟨2026, 5, 31⟩ = ja ∧
    AustrianLawLean.BStFG.rechnungFrist ⟨2025, 12, 31⟩ ⟨2026, 6, 2⟩ = nein ∧
    AustrianLawLean.BStFG.uebermittlungFrist ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ = ja ∧
    AustrianLawLean.BStFG.uebermittlungFrist ⟨2025, 12, 31⟩ ⟨2026, 10, 1⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BStFG
