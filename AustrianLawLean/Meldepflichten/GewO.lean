import AustrianLawLean.GewO.Genehmigungspflicht74
import AustrianLawLean.GewO.Erloeschen80
import AustrianLawLean.GewO.Gastgarten76a

/-!
# Übersicht „Meldepflichten“: Anzeigen zur Betriebsanlage

Zeilen der Seite `site/beitraege/meldepflichten/GewO.md`, gebunden an die Module zu §§ 76a, 81 und 83 GewO 1994.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Betriebsanlage (§§ 76a, 81, 83 GewO) | `gewo_aenderung_vorher`, `gewo_auflassung_vorher`, `gewo_gastgarten_vorher`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.GewO

/-- § 81 Abs 3: Die Anzeige vor der Änderung ist rechtzeitig, am Tag der Änderung offen. -/
theorem gewo_aenderung_vorher :
    AustrianLawLean.GewO.Genehmigungspflicht74.anzeigeZ7Rechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = some .ja ∧
    AustrianLawLean.GewO.Genehmigungspflicht74.anzeigeZ7Rechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = some .nein := by decide

/-- § 83 Abs 2: Die Auflassung wird vorher angezeigt. -/
theorem gewo_auflassung_vorher :
    AustrianLawLean.GewO.Erloeschen80.auflassungsanzeigeVorher ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = some .ja ∧
    AustrianLawLean.GewO.Erloeschen80.auflassungsanzeigeVorher ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = some .nein := by decide

/-- § 76a Abs 3: Der Gastgarten wird vor der Eröffnung angezeigt. -/
theorem gewo_gastgarten_vorher :
    AustrianLawLean.GewO.Gastgarten76a.anzeigeVorher ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = some .ja ∧
    AustrianLawLean.GewO.Gastgarten76a.anzeigeVorher ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = some .nein := by decide

end AustrianLawLean.Meldepflichten.GewO
