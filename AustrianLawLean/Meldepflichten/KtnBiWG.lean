import AustrianLawLean.KtnBiWG.Wanderung

/-!
# Wanderbienenstand und jährliche Meldung in Kärnten (§§ 5 Abs 2, 8 Abs 1 Kärntner Bienenwirtschaftsgesetz)

Zwei Zeilen der Seite „Meldepflichten“: Wanderbienenstand längstens zwei Wochen vor der Aufstellung, außerhalb der Gemeinde des
Heimbienenstandes; Standort, Zahl und Rasse der Völker bis 15. April jeden Jahres.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wanderbienenstand in Kärnten anzeigen (§ 8 Abs 1 Kärntner Bienenwirtschaftsgesetz) | `ktn_biwg_wanderung_anzeigen`, `ktn_biwg_jahresmeldung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnBiWG

/-- § 8 Abs 1: zwei Wochen Vorlauf genügen, 13 Tage nicht. -/
theorem ktn_biwg_wanderung_anzeigen :
    AustrianLawLean.KtnBiWG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some .ja ∧
    AustrianLawLean.KtnBiWG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 4⟩ ⟨2027, 5, 17⟩ = some .nein := by decide +kernel

/-- § 5 Abs 2: bis 15. April. -/
theorem ktn_biwg_jahresmeldung :
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 15⟩ = some .ja ∧
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KtnBiWG
