import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Hohe Tauern, Kärnten: Regeln für Besucher

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000339` (Kärntner Nationalpark- und Biosphärenparkgesetz), Stand 26.
Dezember 2026: § 6 (`LKT40012863`), § 8 (`LKT40012865`), § 42 (`LKT40019763`). Verordnung Gesetzesnummer `10000115`: § 6
(`LKT40006624`), § 9 (`LKT40006627`), § 11 (`LKT12001391`). Kärntner Naturschutzgesetz 2002, Gesetzesnummer `20000118`: § 14
(`LKT40011636`), § 15 (`LKT40015748`), § 17 (`LKT40011638`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 Abs 3 lit a und e des Gesetzes:** „die Verwendung von Fahrzeugen;“ und „das freie Laufenlassen von Hunden.“
* **§ 42 Abs 2:** gelten die Abschnitte II und IV des Naturschutzgesetzes nur, soweit das Nationalparkrecht nicht Strengeres bestimmt.
* **§ 14 Abs 1 K-NSG:** „In der Alpinregion (§ 6) umfasst das Verbot des Befahrens auch nicht motorbetriebene Fahrzeuge außerhalb der für diesen Verkehr bestimmten Straßen und Wege.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Auslegung: Die Zelt-, Fahr- und Pflanzenschutzregeln des Kärntner Naturschutzgesetzes gelten auch in der Außenzone,
  weil § 42 sie nicht ausschließt (nur §§ 23 bis 26 sind ausgenommen; Abschnitt III wird nicht eingeschränkt).
* **Befund:** Im Sonderschutzgebiet Gamsgrube darf man nur auf den genannten Wegen gehen (Verordnung § 9 Abs 2).

## Nicht modelliert

* Ausnahmen für Land- und Forstwirtschaft, Jagd, Fischerei und herkömmliches Bergsteigen (§ 6 Abs 4).
* Winterruhezonen (Verordnung § 6 Abs 3) und Sonderschutzgebiete (§§ 8, 9 der Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Hohe Tauern, Kärnten: Regeln für Besucher | `hund_kern_nicht_frei`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.HoheTauernKtn

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .nichtGenannt
  | .hund => .nichtFreilaufend
  | .zelten => .ausserhalbPlaetze
  | .feuer => .nichtGenanntEingriff
  | .pflanzen => .jederEingriff
  | .rad => .fahrzeugeVerboten

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nichtGenannt
  | .hund => .nichtGenannt
  | .zelten => .ausserhalbPlaetze
  | .feuer => .nichtGenannt
  | .pflanzen => .mutwillig
  | .rad => .alpinNurStrassen

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Kernzone:** Hunde dürfen nicht frei laufen. -/
theorem hund_kern_nicht_frei : regel .kern .hund = .nichtFreilaufend := rfl

end AustrianLawLean.Nationalparks.HoheTauernKtn
