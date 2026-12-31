import AustrianLawLean.BgldIPPC.Aenderung
import AustrianLawLean.KrntIPPC.Aenderung

/-!
# Übersicht „Meldepflichten“: Änderung einer Industrieanlage (Burgenland und Kärnten)

Zeilen der Seite `site/beitraege/meldepflichten/IPPC.md`, gebunden an die Fachmodule (§ 4 Abs 3 Bgld. IAG, § 3 Abs 4 K-IPPC-AnlG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungsanzeige für Industrieanlagen (Burgenland, Kärnten) | `ippc_bgld_aenderung`, `ippc_ktn_aenderung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.IPPC

/-- § 4 Abs 3 Bgld. IAG: die Änderung ist spätestens vier Wochen vor der Ausführung anzuzeigen. -/
theorem ippc_bgld_aenderung :
    AustrianLawLean.BgldIPPC.Aenderung.anzeigeRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 3⟩ = some .ja ∧
    AustrianLawLean.BgldIPPC.Aenderung.anzeigeRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 4⟩ = some .nein := by decide +kernel

/-- § 3 Abs 4 K-IPPC-AnlG: die Änderung ist spätestens vier Wochen vor der Ausführung anzuzeigen. -/
theorem ippc_ktn_aenderung :
    AustrianLawLean.KrntIPPC.Aenderung.anzeigeRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 3⟩ = some .ja ∧
    AustrianLawLean.KrntIPPC.Aenderung.anzeigeRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 4⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.IPPC
