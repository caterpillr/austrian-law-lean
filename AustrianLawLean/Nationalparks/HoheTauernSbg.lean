import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Hohe Tauern, Salzburg: Regeln für Besucher

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000928` (Salzburger Nationalparkgesetz 2014), Stand 26. Dezember 2026: § 3
(`LSB40026404`), § 6 (`LSB40016698`), § 7 (`LSB40026405`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 Abs 2:** „Jedenfalls als Eingriffe gelten alle im § 7 Abs 4 angeführten Maßnahmen.“
* **§ 7 Abs 4 Z 15:** „das Mitführen von nicht angeleinten Hunden, ausgenommen von Jagd-, Hüte-, Such- und Lawinenhunden im Rahmen eines Einsatzes;“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Leinenpflicht und das Feuerverbot gelten in Kern- und Außenzone (`hund_ueberall_leine`).
* **Befund:** Herkömmliches Bergsteigen und Wandern fällt nach § 3 Abs 1 Z 1 nicht unter das Gesetz, außer soweit für
  Sonderschutzgebiete anderes bestimmt ist.

## Nicht modelliert

* Sonderschutzgebiete (§ 8) und ihre Verordnungen.
* Ausnahmen des § 7 Abs 4 (Arbeitshunde, alpines Biwakieren, Jugendzeltlager mit Bewilligung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Hohe Tauern, Salzburg: Regeln für Besucher | `hund_ueberall_leine`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.HoheTauernSbg

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .wandernNichtErfasst
  | .hund => .leine
  | .zelten => .ausserhalbPlaetze
  | .feuer => .nurFeuerstellen
  | .pflanzen => .jederEingriff
  | .rad => .nichtGenanntEingriff

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .wandernNichtErfasst
  | .hund => .leine
  | .zelten => .ausserhalbPlaetze
  | .feuer => .nurFeuerstellen
  | .pflanzen => .nichtGenannt
  | .rad => .nichtGenannt

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Beide Zonen:** Hunde an die Leine. -/
theorem hund_ueberall_leine (z : Zone) : regel z .hund = .leine := by
  cases z <;> rfl

/-- Nur in der Kernzone ist jeder Eingriff an Pflanzen verboten; die Außenzone nennt sie nicht. -/
theorem pflanzen_zonen : regel .kern .pflanzen = .jederEingriff ∧ regel .aussen .pflanzen = .nichtGenannt := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.HoheTauernSbg
