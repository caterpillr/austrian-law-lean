import AustrianLawLean.BDG.LehrerDienst

/-!
# Meldepflichten der Bundeslehrpersonen für die Übersicht (§ 215 BDG)

Die Zeile der Seite „Meldepflichten“: Adresse für die Zeit der Schulferien.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Adresse in den Schulferien (§ 215 BDG) | `bdg_meldung_ferienadresse`

namespace AustrianLawLean.Meldepflichten.BDG6

/-- § 215: Adresse für die Hauptferien; Leitungen auch für Weihnachts-, Semester- und Osterferien. -/
theorem bdg_meldung_ferienadresse :
    AustrianLawLean.BDG.LehrerDienst.adresseMelden false .haupt = true ∧ AustrianLawLean.BDG.LehrerDienst.adresseMelden false .weihnacht = false ∧
    AustrianLawLean.BDG.LehrerDienst.adresseMelden true .weihnacht = true ∧ AustrianLawLean.BDG.LehrerDienst.adresseMelden true .semester = true ∧
    AustrianLawLean.BDG.LehrerDienst.adresseMelden true .ostern = true := by decide +kernel

end AustrianLawLean.Meldepflichten.BDG6
