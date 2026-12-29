import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AVRAG.Kuendigungsschutz15

/-!
# Fristen aus dem AVRAG für die Übersicht (§ 15 Abs 1 AVRAG)

Die Zeile der Fristen-Seite: die schriftliche Begründung der Kündigung schriftlich verlangen (§ 15 Abs 1 AVRAG verlangt ein schriftliches Verlangen). Die Dauer kommt aus `AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Begründung der Kündigung verlangen (§ 15 AVRAG) | `avrag_begruendung_uebersicht`

namespace AustrianLawLean.Alltagsfristen.AVRAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftliche Begründung der Kündigung schriftlich verlangen (§ 15 Abs 1). -/
  | begruendungVerlangen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .begruendungVerlangen => .tage 5

def beginn : Zeile → Beginn
  | .begruendungVerlangen => .zugangKuendigung

def frei : Zeile → Frei
  | .begruendungVerlangen => .nichtErfasst

theorem avrag_begruendung_uebersicht :
    (dauer .begruendungVerlangen).zahl = 5 ∧
    AustrianLawLean.AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 5⟩ = Wertung.ja ∧
    AustrianLawLean.AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩ = Wertung.nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.AVRAG
