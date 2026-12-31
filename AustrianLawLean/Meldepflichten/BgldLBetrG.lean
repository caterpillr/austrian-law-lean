import AustrianLawLean.BgldLBetrG.Grundversorgung2027

/-!
# Meldepflicht in der burgenländischen Grundversorgung für die Übersicht (§ 5 Abs 1 Z 2 Bgld. GvG)

Die Zeile der Seite „Meldepflichten“ zur Mitteilung von Änderungen ab 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen in der burgenländischen Grundversorgung (§ 5 Abs 1 Z 2 Bgld. GvG) | `bgld_grundversorgung_mitteilung`

namespace AustrianLawLean.Meldepflichten.BgldLBetrG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 5 Abs 1 Z 2: Kenntnis am 14. Jänner 2027; am 20. Jänner sind die drei Werktage überschritten. -/
theorem bgld_grundversorgung_mitteilung :
    AustrianLawLean.BgldLBetrG.Grundversorgung2027.mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 19⟩ = some offen ∧
    AustrianLawLean.BgldLBetrG.Grundversorgung2027.mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 20⟩ = some nein := by decide +kernel

end AustrianLawLean.Meldepflichten.BgldLBetrG
