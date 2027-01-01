import AustrianLawLean.TKZVO.Imker

/-!
# Meldungen der Imker (§ 4 Abs 3 bis 5 Tierkennzeichnungs- und Registrierungsverordnung 2009)

Zeilen der Seite „Meldepflichten“ zur Bienenhaltung: Aufnahme, Standorte im VIS, Zahl der Völker, Aufgabe und Wechsel der Bewirtschaftung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Meldungen der Imker (§ 4 Abs 3 bis 5 Tierkennzeichnungs- und Registrierungsverordnung 2009) | `tkzvo_aufnahme`, `tkzvo_standorte`, `tkzvo_voelkerzahl`, `tkzvo_aufgabe`, `tkzvo_bewirtschaftung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TKZVO

/-- § 4 Abs 3: sieben Tage ab Aufnahme. -/
theorem tkzvo_aufnahme :
    AustrianLawLean.TKZVO.Imker.aufnahmeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .ja ∧
    AustrianLawLean.TKZVO.Imker.aufnahmeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .nein := by decide +kernel

/-- § 4 Abs 3a Z 2: 30 Tage für die erste Eingabe, sieben Tage je Änderung. -/
theorem tkzvo_standorte :
    AustrianLawLean.TKZVO.Imker.ersteStandorteRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    AustrianLawLean.TKZVO.Imker.standortAenderungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .ja := by decide +kernel

/-- § 4 Abs 3a Z 3: bis 30. Juni bzw. 31. Dezember. -/
theorem tkzvo_voelkerzahl :
    AustrianLawLean.TKZVO.Imker.voelkerzahlFristende .april 2027 = ⟨2027, 6, 30⟩ ∧
    AustrianLawLean.TKZVO.Imker.voelkerzahlFristende .oktober 2027 = ⟨2027, 12, 31⟩ := by decide +kernel

/-- § 4 Abs 4: bis 1. April des Folgejahres. -/
theorem tkzvo_aufgabe :
    AustrianLawLean.TKZVO.Imker.aufgabeRechtzeitig ⟨2027, 5, 3⟩ ⟨2028, 4, 1⟩ = some .ja ∧
    AustrianLawLean.TKZVO.Imker.aufgabeRechtzeitig ⟨2027, 5, 3⟩ ⟨2028, 4, 4⟩ = some .nein := by decide +kernel

/-- § 4 Abs 5: 14 Tage für Änderungen der Bewirtschaftungsverhältnisse. -/
theorem tkzvo_bewirtschaftung :
    AustrianLawLean.TKZVO.Imker.bewirtschaftungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = some .ja ∧
    AustrianLawLean.TKZVO.Imker.bewirtschaftungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.TKZVO
