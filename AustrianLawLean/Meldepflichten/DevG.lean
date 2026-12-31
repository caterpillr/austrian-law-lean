import AustrianLawLean.DevG.Meldepflicht

/-!
# Meldungen an die Oesterreichische Nationalbank für die Übersicht (ZABIL 1/2022)

Zwei Zeilen der Seite „Meldepflichten“: Liegenschaften mit Auslandsbezug und Wertpapiere außerhalb inländischer Depots.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Liegenschaften und Wertpapiere im Ausland melden (ZABIL 1/2022) | `zabil_liegenschaft_melden`, `zabil_wertpapiere_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.DevG

/-- Liegenschaftsgeschäfte mit dem Ausland: Meldung ab 100 000 Euro bis zum 15. des Folgemonats. -/
theorem zabil_liegenschaft_melden :
    AustrianLawLean.DevG.Meldepflicht.liegenschaftMeldepflichtig true true 10000000 = true ∧
    AustrianLawLean.DevG.Meldepflicht.liegenschaftMeldepflichtig true true 9999999 = false ∧
    AustrianLawLean.DevG.Meldepflicht.meldetermin 2027 3 = some ⟨2027, 4, 15⟩ := by decide +kernel

/-- Wertpapiere außerhalb inländischer Depots: Meldung je Quartal ab 5 Millionen Euro, bis zum 15. des Folgemonats. -/
theorem zabil_wertpapiere_melden :
    AustrianLawLean.DevG.Meldepflicht.wertpapiereMeldepflichtig true 500000000 = true ∧
    AustrianLawLean.DevG.Meldepflicht.wertpapiereMeldepflichtig true 499999999 = false ∧
    AustrianLawLean.DevG.Meldepflicht.meldetermin 2027 6 = some ⟨2027, 7, 15⟩ := by decide +kernel

end AustrianLawLean.Meldepflichten.DevG
