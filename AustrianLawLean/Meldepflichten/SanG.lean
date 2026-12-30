import AustrianLawLean.SanG.Pflichten

/-!
# Übersicht „Meldepflichten“: Anzeigepflicht der Sanitäter

Zeilen der Seite `site/beitraege/meldepflichten/SanG.md`, gebunden an `SanG.Pflichten`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Sanitäter (§ 5a SanG) | `sang_anzeige_kind_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SanG

/-- § 5a Abs 1 Z 2: bei begründetem Verdacht an einem Kind ohne Ausnahme besteht die Pflicht; ohne Fall der Z 1 bis 3 nicht. -/
theorem sang_anzeige_kind_zeile :
    AustrianLawLean.SanG.Pflichten.anzeigepflicht ⟨2027, 1, 1⟩ AustrianLawLean.SanG.Pflichten.beispielKind = some .pflicht ∧
    AustrianLawLean.SanG.Pflichten.anzeigepflicht ⟨2027, 1, 1⟩
      { AustrianLawLean.SanG.Pflichten.beispielKind with kinderJugendliche := false } = some .keinePflicht := by decide

end AustrianLawLean.Meldepflichten.SanG
