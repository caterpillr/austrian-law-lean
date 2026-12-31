import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgLTWO.Waehlerverzeichnis

/-!
# Übersicht „Beträge“: Salzburger Landtagswahlordnung 1998, mutwillige Berichtigungsanträge (§ 28 Abs 4)

Zeile der Seite `site/beitraege/betraege/SbgLTWO.md`. Sie ist der Aufruf der Funktion des Fachmoduls.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Salzburg, Höchststrafe für mutwillige Berichtigungsanträge zum Wählerverzeichnis (§ 28 Abs 4 LTWO 1998) | `zeileMutwillenSbg`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.SbgLTWO

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 28 Abs 4: Höchststrafe für offensichtlich mutwillige Berichtigungsanträge in Cent. -/
def sbgMutwillen : Jahr → List Nat
  | _ => [AustrianLawLean.SbgLTWO.Verzeichnis.mutwillenStrafeMaxCent]

theorem zeileMutwillenSbg : sbgMutwillen .j2026 = [50000] ∧ sbgMutwillen .j2027 = [50000] := by decide

end AustrianLawLean.Betraege.SbgLTWO
