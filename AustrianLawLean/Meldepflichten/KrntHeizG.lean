import AustrianLawLean.KrntHeizG.Ueberpruefung

/-!
# Erste umfassende Überprüfung einer Heizanlage in Kärnten für die Übersicht (§ 21 Abs 2 lit b Z 1 K-HeizG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: erste umfassende Überprüfung einer Heizanlage in Kärnten (§ 21 Abs 2 lit b Z 1 K-HeizG) | `krntheizg_erstpruefung_frist`

namespace AustrianLawLean.Meldepflichten.KrntHeizG

open AustrianLawLean.KrntHeizG.Ueberpruefung

/-- Inbetriebnahme Montag, 4. Jänner 2027: die vier Wochen enden am Montag, 1. Februar. -/
theorem krntheizg_erstpruefung_frist :
    fristErstpruefung ⟨2027, 1, 4⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2027 2 1) := by decide +kernel

end AustrianLawLean.Meldepflichten.KrntHeizG
