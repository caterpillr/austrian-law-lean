import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.IGL.Strafen
import AustrianLawLean.IGL2027.Strafen

/-!
# Übersicht „Beträge“: Strafen nach dem Immissionsschutzgesetz – Luft

Zeile der Seite `site/beitraege/betraege/IGL2027.md`, Stand 30. Dezember 2026.

## Geltungsbeginn

Die Spalte 2026 rechnet das alte IG-L (§ 30), die Spalte 2027 das IG-L 2027 (§ 45, `NOR40283389`, seit 29. Dezember 2026).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Geldstrafe, Organmandat und vorläufige Sicherheit nach IG-L | `zeileIglStrafen`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.IGL2027

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Höchste Geldstrafe für ein Fahrverbot oder Tempolimit, Organmandat und vorläufige Sicherheit (Cent). -/
def iglStrafen : Jahr → List Nat
  | .j2026 =>
    [AustrianLawLean.IGL.Strafen.Ziffer.z4.hoechststrafe] ++
      (if AustrianLawLean.IGL.Strafen.organstrafverfuegung .zeitlichRaeumlich 9000 then [9000] else []) ++
      (if AustrianLawLean.IGL.Strafen.vorlaeufigeSicherheit 150000 then [150000] else [])
  | .j2027 =>
    [AustrianLawLean.IGL2027.Strafen.Tat.gegenVerkehrsanordnung.hoechststrafe] ++
      (if AustrianLawLean.IGL2027.Strafen.organstrafverfuegung .verordnung25 .zeitlichRaeumlich 9000 = .ja then [9000] else []) ++
      (if AustrianLawLean.IGL2027.Strafen.vorlaeufigeSicherheit .verordnung25 150000 = .ja then [150000] else [])

theorem zeileIglStrafen : iglStrafen .j2026 = [218000, 9000, 150000] ∧ iglStrafen .j2027 = [218000, 9000, 150000] := by decide

end AustrianLawLean.Betraege.IGL2027
