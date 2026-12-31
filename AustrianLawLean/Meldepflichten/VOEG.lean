import AustrianLawLean.VOEG.Anspruch

/-!
# Übersicht „Meldepflichten“: Personenschaden beim Fachverband

Zeile der Seite `site/beitraege/meldepflichten/VOEG.md` (§ 10 VOEG), gebunden an `VOEG.Anspruch.anspruchNachVerletzung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Personenschaden sofort der Polizei melden (§ 10 VOEG) | `voeg_polizei_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.VOEG

/-- § 10 Abs 2: Wer die Pflicht vorsätzlich verletzt, verliert den Anspruch; ohne Verschulden bleibt er. -/
theorem voeg_polizei_zeile :
    AustrianLawLean.VOEG.Anspruch.anspruchNachVerletzung true false .ja = .nein ∧
    AustrianLawLean.VOEG.Anspruch.anspruchNachVerletzung false false .offen = .ja := by decide

end AustrianLawLean.Meldepflichten.VOEG
