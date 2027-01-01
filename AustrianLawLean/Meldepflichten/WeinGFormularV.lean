import AustrianLawLean.WeinGFormularV.Formblaetter

/-!
# Übersicht „Meldepflichten“: Stammdatenerhebungsblatt der Weinbaubetriebe

Zeilen der Seite `site/beitraege/meldepflichten/WeinGFormularV.md`, gebunden an das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Stammdatenerhebungsblatt bis 15. Dezember (§ 9 Weingesetz-Formularverordnung) | `wein_stammdaten_15_dezember`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.WeinGFormularV

/-- § 9: bis zum 15. Dezember. -/
theorem wein_stammdaten_15_dezember :
    AustrianLawLean.WeinGFormularV.Formblaetter.stammdatenAusgang 2027 ⟨2027, 12, 15⟩ = .rechtzeitig ∧
    AustrianLawLean.WeinGFormularV.Formblaetter.stammdatenAusgang 2027 ⟨2027, 12, 16⟩ = .verspaetet := by decide +kernel

end AustrianLawLean.Meldepflichten.WeinGFormularV
