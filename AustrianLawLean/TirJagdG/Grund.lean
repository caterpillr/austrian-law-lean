import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Tiroler Jagdgesetz 2004: Ruhen der Jagd auf eingefriedeten Grundstücken (§ 10)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 25. Dezember 2026. Tiroler Jagdgesetz 2004, Gesetzesnummer 10000088.
Dokumentnummer: § 10 (`LTI40037535`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 10 Abs 1 (lit d und e):** „Höfe und Hausgärten, die an die vorgenannten Gebäude und Bauwerke anstoßen und durch eine Umfriedung abgeschlossen sind,“ und
  „Grundflächen, in die das Eindringen des Wildes durch natürliche oder künstliche Umfriedung verhindert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „JagdG Tir 2004 §10“): 0 Treffer.

## Befunde

* **Kein Antrag (`wilddicht_ruht_von_selbst`):** Es kommt nur darauf an, dass Wild nicht hineinkommt; ein durchlässiger Zaun bringt
  nichts (`durchlaessig_ruht_nicht`).

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Tiroler Jagdgesetz 2004: Ruhen der Jagd auf Gebäuden, Hausgärten und wilddicht eingefriedeten Flächen kraft Gesetzes | `wilddicht_ruht_von_selbst`

namespace AustrianLawLean.TirJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 10 Abs 1 lit c bis e. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten || g.wildKannNichtHinein then .vonSelbst else .keines

theorem wilddicht_ruht_von_selbst : ruhen { leer with wildKannNichtHinein := true } = .vonSelbst := by decide

/-- Ein Zaun, durch den Wild kommt, bewirkt ohne Haus und Garten nichts. -/
theorem durchlaessig_ruht_nicht (g : Grundstueck) (hh : g.hausgarten = false) (hw : g.wildKannNichtHinein = false) :
    ruhen g = .keines := by simp [ruhen, hh, hw]

theorem tir_hausgarten_ruht : ruhen nurHausgarten = .vonSelbst := by decide

end AustrianLawLean.TirJagdG.Grund
