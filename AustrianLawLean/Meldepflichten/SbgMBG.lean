import AustrianLawLean.SbgMBG.Zuwendungen

/-!
# Meldepflichten der Bediensteten der Stadt Salzburg für die Übersicht (§ 177a Abs 8 und § 191 Abs 3 MBG)

Die Zeilen der Seite „Meldepflichten“ zu Kinderzulage und Fahrtkostenzuschuss. Die Rechnung kommt aus `SbgMBG.Zuwendungen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Stadt Salzburg, Änderungen für Kinderzulage und Fahrtkostenzuschuss melden (§§ 177a, 191 MBG) | `sbg_mbg_meldung_kinderzulage`, `sbg_mbg_meldung_fahrtkosten`

namespace AustrianLawLean.Meldepflichten.SbgMBG

/-- § 177a Abs 8: binnen einem Monat; Eintritt am 10. Februar 2027: der 10. März gilt, der 11. nicht. -/
theorem sbg_mbg_meldung_kinderzulage :
    AustrianLawLean.SbgMBG.Zuwendungen.meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    AustrianLawLean.SbgMBG.Zuwendungen.meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = .nein := by decide +kernel

/-- § 191 Abs 3: binnen einer Woche; bei später Meldung wirkt eine günstige Änderung erst ab dem folgenden Monatsersten. -/
theorem sbg_mbg_meldung_fahrtkosten :
    AustrianLawLean.SbgMBG.Zuwendungen.wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 2, 16⟩ = some ⟨2027, 3, 1⟩ ∧
    AustrianLawLean.SbgMBG.Zuwendungen.wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 3, 2⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel

end AustrianLawLean.Meldepflichten.SbgMBG
