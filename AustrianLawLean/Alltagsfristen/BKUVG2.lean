import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BKUVG.Leistungen

/-!
# Fristen aus dem Beamten-Kranken- und Unfallversicherungsgesetz für die Übersicht (§ 43 B-KUVG)

Die Zeilen der Fristen-Seite: Leistungen der Krankenversicherung, Kostenerstattung und Rentenraten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verfall nach dem B-KUVG (§ 43 B-KUVG) | `bkuvg_verfall_fristen`

namespace AustrianLawLean.Alltagsfristen.BKUVG2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Leistung der Krankenversicherung (§ 43 Abs 1). -/
  | leistungKranken
  /-- Kostenerstattung oder Kostenzuschuss (§ 43 Abs 2). -/
  | kostenerstattung
  /-- Fällige Rentenrate (§ 43 Abs 3). -/
  | rentenrate
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .leistungKranken => .jahre 2
  | .kostenerstattung => .monate 42
  | .rentenrate => .jahre 1

def beginn : Zeile → Beginn
  | .leistungKranken => .voraussetzungErfuellt
  | .kostenerstattung => .leistungOderAufwand
  | .rentenrate => .faelligkeit

def frei : Zeile → Frei
  | .leistungKranken => .offen
  | .kostenerstattung => .offen
  | .rentenrate => .offen

/-- Die drei Verfallsfristen des § 43, je rechtzeitig am letzten Werktag und verfallen danach. -/
theorem bkuvg_verfall_fristen :
    dauer .leistungKranken = .jahre 2 ∧ dauer .kostenerstattung = .monate 42 ∧ dauer .rentenrate = .jahre 1 ∧
    AustrianLawLean.BKUVG.Leistungen.rechtzeitig .leistung ⟨2025, 3, 15⟩ none ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.BKUVG.Leistungen.rechtzeitig .leistung ⟨2025, 3, 15⟩ none ⟨2027, 3, 16⟩ = .nein ∧
    AustrianLawLean.BKUVG.Leistungen.rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 13⟩ = .nein ∧
    AustrianLawLean.BKUVG.Leistungen.rentenrateRechtzeitig ⟨2026, 2, 1⟩ 0 ⟨2027, 2, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BKUVG2
