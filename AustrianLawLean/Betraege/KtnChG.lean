import AustrianLawLean.KtnChancG.Einkommen

/-!
# Übersicht „Beträge“: Ersparnis-Freibetrag im Kärntner Chancengleichheitsgesetz

Listenpunkt der Seite `site/beitraege/betraege/KtnChG.md`, Stand 31. Dezember 2026. Der Richtsatz ist eine Eingabe; die Seite nennt
keinen Eurobetrag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Ersparnis-Freibetrag nach § 6 Abs 8 lit b K-ChG | `ktn_chg_ersparnis_freibetrag`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.KtnChG

/-- § 6 Abs 8 lit b K-ChG: frei bleiben Ersparnisse bis zum Zwanzigfachen des Richtsatzes. -/
theorem ktn_chg_ersparnis_freibetrag (richtsatz : Nat) :
    AustrianLawLean.KtnChancG.Einkommen.freibetragErsparnisse richtsatz = 20 * richtsatz := rfl

end AustrianLawLean.Betraege.KtnChG
