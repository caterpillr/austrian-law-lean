import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BKUVG.UvRenten
import AustrianLawLean.BKUVG.UvHinterbliebene

/-!
# Fristen aus der Beamten-Unfallversicherung für die Übersicht (§§ 107 und 113 B-KUVG)

Die Zeilen der Fristen-Seite: Antrag auf Versehrtenrente nach der Gesamtvergütung und Antrag der früheren Ehegatten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Beamten-Unfallversicherung (§§ 107, 113 B-KUVG) | `bkuvg_uv_fristen`

namespace AustrianLawLean.Alltagsfristen.BKUVG4

open AustrianLawLean.Grundlagen
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag nach der Gesamtvergütung (§ 107 Abs 2 Satz 2). -/
  | gesamtverguetung
  /-- Antrag der früheren Ehegatten (§ 113 Abs 2). -/
  | frueherEhegatte
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gesamtverguetung => .jahre 2
  | .frueherEhegatte => .monate 3

def beginn : Zeile → Beginn
  | .gesamtverguetung => .ablaufGesamtverguetung
  | .frueherEhegatte => .todVersicherten

def frei : Zeile → Frei
  | .gesamtverguetung | .frueherEhegatte => .offen

/-- Zwei Jahre nach dem abgefundenen Zeitraum, drei Monate nach dem Tod; danach wirkt der Antrag erst ab dem Antragstag bzw. dem folgenden Monatsersten. -/
theorem bkuvg_uv_fristen :
    dauer .gesamtverguetung = .jahre 2 ∧ dauer .frueherEhegatte = .monate 3 ∧
    AustrianLawLean.BKUVG.UvRenten.renteNachVerguetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2024, 6, 3⟩ ⟨2026, 6, 4⟩ Wertung.Wertung.ja = some ⟨2026, 6, 4⟩ ∧
    AustrianLawLean.BKUVG.UvHinterbliebene.anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ (some ⟨2027, 6, 15⟩) =
      some ⟨2027, 7, 1⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BKUVG4
