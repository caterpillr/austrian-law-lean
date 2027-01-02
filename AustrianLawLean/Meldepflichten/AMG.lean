import AustrianLawLean.AMG.Nebenwirkungsmeldung

/-!
# Meldepflichten aus dem Arzneimittelgesetz für die Übersicht (§§ 75g, 75h AMG)

Die Zeile der Seite „Meldepflichten“ zur Nebenwirkungsmeldung durch Gesundheitsberufe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ärzte, Apotheker, Hebammen und andere melden Nebenwirkungen unverzüglich (§ 75g AMG), Patienten dürfen (§ 75h) | `amg_meldung_nebenwirkung`

namespace AustrianLawLean.Meldepflichten.AMG

open AustrianLawLean.AMG.Nebenwirkungsmeldung (meldepflicht)

/-- §§ 75g, 75h: Gesundheitsberufe melden unverzüglich, Patienten dürfen melden. -/
theorem amg_meldung_nebenwirkung :
    meldepflicht .arzt .nebenwirkung true true = .unverzueglich ∧ meldepflicht .apotheker .ausbleibendeWirkung true true = .unverzueglich ∧
    meldepflicht .patientOderAndere .nebenwirkung true false = .freiwillig := by
  decide

end AustrianLawLean.Meldepflichten.AMG
