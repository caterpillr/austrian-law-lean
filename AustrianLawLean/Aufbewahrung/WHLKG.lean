import AustrianLawLean.Aufbewahrung.Uebersicht

/-!
# Aufbewahrung der Unterlagen zur Heizung in Wien für die Übersicht (§ 20 Abs 2 und 3 WHLKG 2015)

Fassung: RIS, Landesrecht Wien, Gesetzesnummer `20000505`, § 20 (`LWI40012088`), Stand 30. Dezember 2026.

Die Bestimmung nennt keine Zahl von Jahren: Die Prüfberichte sind im Aufstellungsraum zu verwahren, die Belege über Brenn- und
Kraftstoffe „zumindest bis zur nächsten wiederkehrenden Überprüfung“. Die Zeile hält nur fest, dass keine Jahre dazukommen und dass es
eine Pflicht ist.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Unterlagen zur Heizung in Wien (§ 20 Abs 2 und 3 WHLKG) | `zahl_whlkg_unterlagen`

namespace AustrianLawLean.Aufbewahrung.WHLKG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | heizungsunterlagen
  deriving DecidableEq, Repr

/-- Eine Zahl von Jahren nennt das Gesetz nicht. -/
def jahre : Zeile → Nat
  | .heizungsunterlagen => 0

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .heizungsunterlagen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .heizungsunterlagen => .pflicht

theorem zahl_whlkg_unterlagen :
    jahre .heizungsunterlagen = 0 ∧ monateDazu .heizungsunterlagen = 0 ∧ art .heizungsunterlagen = .pflicht := by
  decide

end AustrianLawLean.Aufbewahrung.WHLKG
