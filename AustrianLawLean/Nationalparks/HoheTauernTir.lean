import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Hohe Tauern, Tirol: Regeln für Besucher

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `10000127` (Tiroler Nationalparkgesetz Hohe Tauern), Stand 26. Dezember 2026: § 6
(`LTI40037364`), § 7 (`LTI12003416`), § 8 (`LTI12003417`), § 3 (`LTI12003412`), § 9 (`LTI12003418`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 lit d:** „die Verwendung von Fahrrädern ausgenommen auf den für diese Zwecke bestimmten Fahrwegen;“
* **§ 7 Abs 1 lit h:** „das Kampieren außerhalb von Campingplätzen.“
* **§ 3 Abs 3:** „gilt für das Gebiet des Nationalparks auch das Tiroler Naturschutzgesetz 1991“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Hunde und Wege nennt das Gesetz nicht (`hund_nicht_genannt`); das Naturschutzgesetz gilt daneben (§ 3 Abs 3).
* **Befund:** Auch in der Kernzone gilt für das Zelten neben dem Nationalparkgesetz das Tiroler Campinggesetz (`zelten_kern_campg`).

## Nicht modelliert

* Ausnahmen der Jagd, Fischerei und Almwirtschaft (§ 8 Abs 3), Sonderschutzgebiete (§ 9), die Einzelheiten des Tiroler Campinggesetzes
  (siehe `TirCampG.Ausserhalb`).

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
  | .zelten => .erheblichUndCampingG
  | .feuer => .erheblich
  | .pflanzen => .erheblich
  | .rad => .nurFahrwege

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nichtGenannt
  | .hund => .nichtGenannt
  | .zelten => .nurMitBewilligung
  | .feuer => .imWaldFeuerVerbot
  | .pflanzen => .artenschutz
  | .rad => .nurFahrwege

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- Die Außenzone nennt Hunde nicht. -/
theorem hund_nicht_genannt : regel .aussen .hund = .nichtGenannt := rfl

/-- **Satz:** Die Kernzone nennt beim Zelten auch das Campinggesetz, die Außenzone die Bewilligung. -/
theorem zelten_kern_campg :
    regel .kern .zelten = .erheblichUndCampingG ∧ regel .aussen .zelten = .nurMitBewilligung := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.HoheTauernTir
