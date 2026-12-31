import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeBeamteG.Teilzeit

/-!
# Frist aus dem Oö. Landesbeamtengesetz 1993 für die Übersicht: Karenz statt Teilzeit (§ 67 Abs 6)

Die Zeile der Fristen-Seite. Die Woche läuft ab der Bekanntgabe der Entscheidung der Dienstbehörde (Annahme, siehe
`OoeBeamteG.Teilzeit`).

## Geltungsbeginn

Die Zeile beschreibt die Fassung des § 67 seit 1. August 2022; frühere Fassungen sind dafür nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Karenz statt nicht voll bewilligter Teilzeit binnen einer Woche (§ 67 Abs 6 Oö. LBG) | `oolbg_karenz_statt_woche`

namespace AustrianLawLean.Alltagsfristen.OoeBeamteG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | karenzStattTeilzeit
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .karenzStattTeilzeit => .wochen 1

def beginn : Zeile → Beginn
  | .karenzStattTeilzeit => .bekanntgabe

def frei : Zeile → Frei
  | .karenzStattTeilzeit => .offen

/-- § 67 Abs 6: Entscheidung am 1. April 2027 bekanntgegeben, der 8. April ist rechtzeitig, der 9. nicht. -/
theorem oolbg_karenz_statt_woche :
    dauer .karenzStattTeilzeit = .wochen 1 ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.karenzStattRechtzeitig .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026 false
      ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = .ja ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.karenzStattRechtzeitig .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026 false
      ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeBeamteG
