import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StWG.Enteignung

/-!
# Fristen aus dem Starkstromwegegesetz für die Übersicht (§ 20 lit h StWG 1968)

Die Zeile der Fristen-Seite zum Antrag auf Rückübereignung. Die Länder kennen die Frist ebenfalls (Wien § 11 Abs 1 lit f, Oö § 19 lit g, Stmk § 19 lit h,
Bgld § 20 lit h, Vbg § 19 lit h). Ob das Ende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rückübereignung nach Abtragung einer Starkstromleitung (§ 20 lit h StWG 1968) | `stwg_rueckuebereignung_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.StWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rückübereignung nach Abtragung der Leitung (§ 20 lit h). -/
  | rueckuebereignung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rueckuebereignung => .jahre 1

def beginn : Zeile → Beginn
  | .rueckuebereignung => .eintrittEreignis

def frei : Zeile → Frei
  | .rueckuebereignung => .offen

/-- Ein Jahr ab der Abtragung: am letzten Tag rechtzeitig, zwei Tage danach nicht. -/
theorem stwg_rueckuebereignung_ein_jahr :
    AustrianLawLean.StWG.rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ((dauer .rueckuebereignung).ab ⟨2026, 3, 2⟩) = some .ja ∧
    AustrianLawLean.StWG.rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 4⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StWG
