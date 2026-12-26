import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Oö. Kalkalpen: Regeln für Besucher

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `10000527` (Oö. Nationalparkgesetz), Stand 26. Dezember 2026: § 7
(`LOO40002300`), § 8 (`LOO40026999`), § 9 (`LOO40027000`). Managementplanverordnung Gesetzesnummer `20001384`: § 13
(`LOO40026700`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 13 Z 3 der Verordnung:** „Die Nächtigung und das Campieren außerhalb an dafür vorgesehenen und gekennzeichneten Plätzen sind verboten.“
* **§ 9 Abs 3 Z 8 des Gesetzes:** „das Sammeln von Pilzen und Beeren für den Eigenbedarf.“

## Rechtsprechung

Landesverwaltungsgericht Oberösterreich 28. 5. 2018, LVwG-500381/6/KLe (ECLI:AT:LVWGOB:2018:LVwG.500381.6.KLe): Mountainbiken
auf einer gesperrten Forststraße in einem Nationalpark wurde nach § 174 Abs 3 lit b Z 1 ForstG bestraft, obwohl das
Nationalparkgesetz Forststraßen nicht regelt: »Auch das Forstgesetz ist nicht im örtlichen Bereich des Nationalparks zur Gänze
unanwendbar.« Sonst nicht recherchiert.

## Befunde

* **Befund:** Pflanzen und Pilze zu entnehmen ist im ganzen Park verboten (§ 7 Abs 1 Z 1); Pilze und Beeren für den Eigenbedarf
  darf man in der Bewahrungszone sammeln (`pilze_nur_bewahrungszone`).
* **Befund:** Verboten ist auch die Nächtigung außerhalb der Plätze, also auch ein Biwak ohne Zelt (§ 13 Z 3 der Verordnung).

## Nicht modelliert

* Ausnahmen für Land- und Forstwirtschaft, Jagd, Anrainer und Bescheide.
* Klettern, Bootfahren, Fütterungsstellen (§ 13 Z 1, 2, 7 der Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Oö. Kalkalpen: Regeln für Besucher | `pilze_nur_bewahrungszone`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.Kalkalpen

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .wandernNachPlan
  | .hund => .leine
  | .zelten => .nurVorgesehen
  | .feuer => .feuerstellenEinvernehmen
  | .pflanzen => .verboten
  | .rad => .nichtAbseits

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .wandernNachPlan
  | .hund => .leine
  | .zelten => .nurVorgesehen
  | .feuer => .feuerstellenEinvernehmen
  | .pflanzen => .verbotenAusserEigenbedarf
  | .rad => .nichtAbseits

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- Die Eigenbedarfs-Ausnahme steht nur in der Bewahrungszone. -/
theorem pilze_nur_bewahrungszone :
    regel .kern .pflanzen = .verboten ∧ regel .aussen .pflanzen = .verbotenAusserEigenbedarf := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.Kalkalpen
