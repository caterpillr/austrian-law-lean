import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Hohe Tauern, Salzburg: Regeln für Besucher

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000928` (Salzburger Nationalparkgesetz 2014), gelesen am 26. Dezember
2026 in der Fassung **ab 1. Jänner 2027** (LGBl 135/2026): § 3 (`LSB40032133`), § 6 (`LSB40032135`), § 7 (`LSB40032136`).
Stichtag der Werte ist der 1. Jänner 2027. CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 3 Abs 1 Z 1:** „soweit in den Schutzbestimmungen für Sonderschutzgebiete nicht anderes bestimmt ist“
* **§ 6 Abs 2:** „Jedenfalls als Eingriffe gelten alle im § 7 Abs 4 angeführten Maßnahmen.“
* **§ 7 Abs 4 Z 15:** „das Mitführen von nicht angeleinten Hunden, ausgenommen von Jagd-, Hüte-, Such- und Lawinenhunden im Rahmen eines Einsatzes;“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Leinenpflicht und das Feuerverbot gelten in Kern- und Außenzone (`hund_ueberall_leine`).
* **Befund:** Herkömmliches Bergsteigen und Wandern fällt nach § 3 Abs 1 Z 1 nicht unter das Gesetz, außer soweit für
  Sonderschutzgebiete anderes bestimmt ist.
* **Befund:** Ab 2027 sind Drohnen zu sportlichen oder touristischen Zwecken unter 5000 m untersagt (§ 7 Abs 4 Z 11, in der
  Kernzone über § 6 Abs 2).

## Nicht modelliert

* Sonderschutzgebiete (§ 8) und ihre Verordnungen; Verordnungen nach § 9, die nach § 7 Abs 5 vorgehen.
* Drohnen, Außenlandungen, Lärm und die übrigen Verbote des § 7 Abs 4, die keines der sechs Themen sind.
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
  | .pflanzen => .imWaldSchonen
  | .rad => .imWaldZustimmung

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Beide Zonen:** Hunde an die Leine. -/
theorem hund_ueberall_leine (z : Zone) : regel z .hund = .leine := by
  cases z <;> rfl

/-- Nur in der Kernzone ist jeder Eingriff an Pflanzen verboten; in der Außenzone bleibt das Forstgesetz. -/
theorem pflanzen_zonen : regel .kern .pflanzen = .jederEingriff ∧ regel .aussen .pflanzen = .imWaldSchonen := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.HoheTauernSbg
