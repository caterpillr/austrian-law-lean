import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Hohe Tauern, Tirol: Regeln für Besucher

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `10000127` (Tiroler Nationalparkgesetz Hohe Tauern), Stand 26. Dezember 2026: § 6
(`LTI40037364`), § 7 (`LTI12003416`), § 8 (`LTI12003417`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 lit d:** „die Verwendung von Fahrrädern ausgenommen auf den für diese Zwecke bestimmten Fahrwegen;“
* **§ 7 Abs 1 lit h:** „das Kampieren außerhalb von Campingplätzen.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Hunde und Wege nennt das Gesetz nicht (`hund_nicht_genannt`).

## Nicht modelliert

* Ausnahmen der Jagd, Fischerei und Almwirtschaft (§ 8 Abs 3), Sonderschutzgebiete (§ 9), das Tiroler Campinggesetz (siehe
  `TirCampG.Ausserhalb`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Hohe Tauern, Tirol: Regeln für Besucher | `hund_nicht_genannt`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.HoheTauernTir

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .nichtGenannt
  | .hund => .erheblich
  | .zelten => .erheblich
  | .feuer => .erheblich
  | .pflanzen => .erheblich
  | .rad => .nurFahrwege

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nichtGenannt
  | .hund => .nichtGenannt
  | .zelten => .nurMitBewilligung
  | .feuer => .nichtGenannt
  | .pflanzen => .nichtGenannt
  | .rad => .nurFahrwege

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- Die Außenzone nennt Hunde nicht. -/
theorem hund_nicht_genannt : regel .aussen .hund = .nichtGenannt := rfl

end AustrianLawLean.Nationalparks.HoheTauernTir
