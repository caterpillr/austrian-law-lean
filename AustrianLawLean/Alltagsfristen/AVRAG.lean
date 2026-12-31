import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AVRAG.Kuendigungsschutz15
import AustrianLawLean.AVRAG.Familienhospiz14a

/-!
# Fristen aus dem AVRAG für die Übersicht (§§ 14e Abs 3, 15 Abs 1 AVRAG)

Die Zeilen der Fristen-Seite: die Bewilligung einer Kinderrehabilitation dem Arbeitgeber vorlegen (§ 14e Abs 3) und die schriftliche Begründung der Kündigung schriftlich verlangen (§ 15 Abs 1 AVRAG verlangt ein schriftliches Verlangen). Die Dauern kommen aus `AVRAG.Familienhospiz14a.rehaVorlageTage` und `AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Begründung der Kündigung verlangen (§ 15 AVRAG), Bewilligung der Kinderrehabilitation vorlegen (§ 14e AVRAG) | `avrag_begruendung_uebersicht`, `avrag_reha_uebersicht`

namespace AustrianLawLean.Alltagsfristen.AVRAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftliche Begründung der Kündigung schriftlich verlangen (§ 15 Abs 1). -/
  | begruendungVerlangen
  /-- Bewilligung des Rehabilitationsaufenthalts eines Kindes dem Arbeitgeber vorlegen (§ 14e Abs 3). -/
  | rehaVorlegen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .begruendungVerlangen => .tage 5
  | .rehaVorlegen => .wochen 1

def beginn : Zeile → Beginn
  | .begruendungVerlangen => .zugangKuendigung
  | .rehaVorlegen => .zustellung

def frei : Zeile → Frei
  | .begruendungVerlangen => .nichtErfasst
  | .rehaVorlegen => .nichtErfasst

theorem avrag_begruendung_uebersicht :
    (dauer .begruendungVerlangen).zahl = 5 ∧
    AustrianLawLean.AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 5⟩ = Wertung.ja ∧
    AustrianLawLean.AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩ = Wertung.nein := by
  decide +kernel

theorem avrag_reha_uebersicht :
    (dauer .rehaVorlegen).zahl = 1 ∧ AustrianLawLean.AVRAG.Familienhospiz14a.rehaVorlageTage = 7 := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.AVRAG
