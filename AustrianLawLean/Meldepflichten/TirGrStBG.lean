import AustrianLawLean.TirGrStBG.Befreiung

/-!
# Anzeige des Wegfalls der Voraussetzungen in Tirol (§ 5 Abs 3 Grundsteuerbefreiungsgesetz 1987)

Zeile der Seite „Meldepflichten“. Die Grenze stammt aus `TirGrStBG.anzeigeRechtzeitig`. Abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wegfall der Voraussetzungen der Tiroler Grundsteuerbefreiung | `tirgrstbg_anzeige_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TirGrStBG

/-- Änderung am 1. März 2027: Anzeige am 1. September rechtzeitig, am 2. September nicht. -/
theorem tirgrstbg_anzeige_sechs_monate :
    AustrianLawLean.TirGrStBG.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    AustrianLawLean.TirGrStBG.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.TirGrStBG
