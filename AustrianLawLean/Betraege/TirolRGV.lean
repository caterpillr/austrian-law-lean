import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TirolRGV.Reisegebuehr

/-!
# Tages- und Nächtigungsgebühr der Tiroler Landesbediensteten für die Übersicht (§ 2 Reisegebührenverordnung)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Tirol, Tages- und Nächtigungsgebühr (§ 2 Reisegebührenverordnung) | `zeileTirolReisegebuehren`

namespace AustrianLawLean.Betraege.TirolRGV

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.TirolRGV.Reisegebuehr

/-- § 2: Tagesgebühr, Nächtigungsgebühr in Tirol und in andere Länder in Cent. -/
def tirolReisegebuehren : Jahr → List Nat
  | .j2026 => [tagesgebuehrCent ⟨2026, 1, 1⟩, naechtigungsgebuehrCent ⟨2026, 1, 1⟩ true,
      naechtigungsgebuehrCent ⟨2026, 1, 1⟩ false].filterMap id
  | .j2027 => [tagesgebuehrCent ⟨2027, 1, 1⟩, naechtigungsgebuehrCent ⟨2027, 1, 1⟩ true,
      naechtigungsgebuehrCent ⟨2027, 1, 1⟩ false].filterMap id

theorem zeileTirolReisegebuehren : tirolReisegebuehren .j2026 = [3650, 3770, 5030] ∧ tirolReisegebuehren .j2027 = [3650, 3770, 5030] := by decide

end AustrianLawLean.Betraege.TirolRGV
