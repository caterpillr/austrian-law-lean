import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Gesäuse: Regeln für Besucher

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000129` (Nationalparkgesetz Gesäuse), Stand 26. Dezember 2026: § 8
(`LST40015332`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 8 Abs 2 Z 4:** „das Sammeln von Pilzen und Beeren.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Ausnahmen für die Naturzone (Wandern, Radfahren abseits der Straßen und mehr) sieht § 8 Abs 3 im
  Nationalparkplan vor; die Nationalparkplan-Verordnung (Gesetzesnummer 20001910, gültig seit 1. Jänner 2026) enthält nach dem
  Lesen keine Besucherregeln.
* **Befund:** Für die Bewahrungszone gestattet § 8 Abs 4 Z 1 die in Abs 3 genannten Tätigkeiten, auch das Befahren abseits
  von Straßen und Radwegen (`bewahrung_rad`). Im Wald braucht es trotzdem die Zustimmung (§ 33 Abs 3 ForstG).

## Nicht modelliert

* Ausnahmen für Land- und Forstwirtschaft, Jagd und Anrainer; das Forstgesetz (Radfahren im Wald).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Gesäuse: Regeln für Besucher | `bewahrung_rad`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.Gesaeuse

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .zielwidrig
  | .hund => .zielwidrig
  | .zelten => .zielwidrig
  | .feuer => .zielwidrig
  | .pflanzen => .pilzeBeeren
  | .rad => .zielwidrig

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .wandernGestattet
  | .hund => .zielwidrig
  | .zelten => .zielwidrig
  | .feuer => .zielwidrig
  | .pflanzen => .pilzeBeeren
  | .rad => .abseitsGestattet

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Bewahrungszone:** Das Gesetz gestattet das Befahren abseits von Straßen und Radwegen. -/
theorem bewahrung_rad : regel .aussen .rad = .abseitsGestattet := rfl

/-- Wandern ist nur für die Bewahrungszone ausdrücklich gestattet. -/
theorem wege_zonen : regel .kern .wege = .zielwidrig ∧ regel .aussen .wege = .wandernGestattet := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.Gesaeuse
