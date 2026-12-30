import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgGSG.Bringungsrecht

/-!
# Rechnung einer Salzburger Bringungsgemeinschaft (§ 16 Abs 2 Güter- und Seilwegegesetz 1970)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Die zweiwöchige Frist wird ab 28. September 1971 gerechnet; davor ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rechnung einer Salzburger Bringungsgemeinschaft zahlen oder Einspruch erheben (§ 16 S.GSG) | `slbg_bringung_rechnung`

namespace AustrianLawLean.Alltagsfristen.SbgGSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zahlung oder Einspruch (§ 16 Abs 2). -/
  | rechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rechnung => .wochen 2

def beginn : Zeile → Beginn
  | .rechnung => .zustellung

def frei : Zeile → Frei
  | .rechnung => .offen

/-- Zugang am 1. Juni 2026: am 15. Juni rechtzeitig, am 16. Juni nicht mehr. -/
theorem slbg_bringung_rechnung :
    dauer .rechnung = .wochen 2 ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgGSG
