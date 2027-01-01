import AustrianLawLean.BDG.Meldungen
import AustrianLawLean.BDG.Dienstpflichten

/-!
# Meldepflichten der Bundesbeamten für die Übersicht (§§ 51, 53, 56 BDG)

Die Zeilen der Seite „Meldepflichten“: Krankheit und Bescheinigung, persönliche Änderungen und erwerbsmäßige Nebenbeschäftigung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Krankheit (§ 51 BDG), persönliche Änderungen (§ 53 Abs 2 BDG), Nebenbeschäftigung (§ 56 Abs 3 BDG) | `bdg_uebersicht_krankheit`, `bdg_uebersicht_aenderungen`, `bdg_uebersicht_nebenbeschaeftigung`

namespace AustrianLawLean.Meldepflichten.BDG2

/-- § 51: Abwesenheit melden, Bescheinigung ab mehr als drei Arbeitstagen oder auf Verlangen. -/
theorem bdg_uebersicht_krankheit :
    AustrianLawLean.BDG.Meldungen.abwesenheitZuMelden true false false = true ∧
    AustrianLawLean.BDG.Meldungen.bescheinigungVorzulegen true 3 false = false ∧
    AustrianLawLean.BDG.Meldungen.bescheinigungVorzulegen true 4 false = true ∧
    AustrianLawLean.BDG.Meldungen.bescheinigungVorzulegen true 1 true = true := by decide

/-- § 53 Abs 2: Name, Wohnsitz und Verlust einer Berechtigung sind zu melden. -/
theorem bdg_uebersicht_aenderungen :
    AustrianLawLean.BDG.Meldungen.zuMelden .name = true ∧
    AustrianLawLean.BDG.Meldungen.zuMelden .wohnsitz = true ∧
    AustrianLawLean.BDG.Meldungen.zuMelden .berechtigungVerlust = true := by decide

/-- § 56 Abs 3: Eine erwerbsmäßige Nebenbeschäftigung ist zu melden. -/
theorem bdg_uebersicht_nebenbeschaeftigung :
    AustrianLawLean.BDG.Dienstpflichten.pruefeNebenbeschaeftigung
      { blossesInnehaben := false, behindertDienst := false, vermutungBefangenheit := false, gefaehrdetInteressen := false,
        erwerbsmaessig := true, organEinerGewinngerichtetenPerson := false, herabgesetztOderKarenz := false,
        widerstreitetGrundDerMassnahme := false, nebentaetigkeit := false } = .meldepflichtig ∧
    AustrianLawLean.BDG.Dienstpflichten.pruefeNebenbeschaeftigung
      { blossesInnehaben := false, behindertDienst := false, vermutungBefangenheit := false, gefaehrdetInteressen := false,
        erwerbsmaessig := true, organEinerGewinngerichtetenPerson := false, herabgesetztOderKarenz := true,
        widerstreitetGrundDerMassnahme := false, nebentaetigkeit := false } = .genehmigungErforderlich := by decide

end AustrianLawLean.Meldepflichten.BDG2
