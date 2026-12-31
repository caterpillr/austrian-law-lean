import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung

/-!
# Freibetrag der burgenländischen Grundversorgung für die Übersicht (§ 2 Grundversorgungs-Verordnung)

Ab 2027 ist es der bisherige Betrag: Ob die Verordnung unter dem neuen Gesetz weitergilt, sagt dieses nicht ausdrücklich
(`BgldLBetrG.Grundversorgungsverordnung.weitergeltungGesichert`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Burgenland, Freibetrag in der Grundversorgung (§ 2 Grundversorgungs-Verordnung) | `zeileGrundversorgungFreibetrag`

namespace AustrianLawLean.Betraege.BgldLBetrG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung

/-- § 2 Abs 1: der Betrag der erwerbstätigen Person und der Zuschlag je weiterem Familienmitglied in Cent. -/
def grundversorgungFreibetrag : Jahr → List Nat
  | .j2026 => [freibetragCent ⟨2026, 1, 1⟩ 0, (freibetragCent ⟨2026, 1, 1⟩ 1).map (· - 11000)].filterMap id
  | .j2027 => [freibetragCent ⟨2027, 1, 1⟩ 0, (freibetragCent ⟨2027, 1, 1⟩ 1).map (· - 11000)].filterMap id

theorem zeileGrundversorgungFreibetrag : grundversorgungFreibetrag .j2026 = [11000, 8000] ∧ grundversorgungFreibetrag .j2027 = [11000, 8000] := by decide

end AustrianLawLean.Betraege.BgldLBetrG
