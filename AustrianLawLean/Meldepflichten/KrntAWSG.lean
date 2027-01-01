import AustrianLawLean.KrntAWSG.Wolf

/-!
# Übersicht „Meldepflichten“: Schadensereignis, Vergrämung und Abschuss eines Wolfs in Kärnten

Zeilen der Seite `site/beitraege/meldepflichten/KrntAWSG.md`. Die Meldungen nennen keine Frist in Tagen; gerechnet ist nur die
Bereithaltung des Wolfs (§ 8 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wolf in Kärnten, Meldungen (§§ 4, 5, 8 K-AWSG) | `krnt_wolf_bereithalten_24_stunden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KrntAWSG

/-- § 8 Abs 4: den Wolf 24 Stunden ab der Meldung bereithalten. -/
theorem krnt_wolf_bereithalten_24_stunden :
    AustrianLawLean.KrntAWSG.vorhaltungRechtzeitig 24 = true ∧
    AustrianLawLean.KrntAWSG.vorhaltungRechtzeitig 25 = false := by decide +kernel

end AustrianLawLean.Meldepflichten.KrntAWSG
