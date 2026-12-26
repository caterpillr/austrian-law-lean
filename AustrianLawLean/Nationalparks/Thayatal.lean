import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Thayatal: Regeln für Besucher

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000675` (NÖ Nationalparkgesetz), Stand 26. Dezember 2026: § 5
(`LNO40027085`), § 6 (`LNO40027086`), § 7 (`LNO40006500`). Verordnung Gesetzesnummer `20000678`: § 2 (`LNO40023254`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 5 Abs 3 Z 2 des Gesetzes:** „Besucher zum Begehen der für sie bestimmten Wege, einschließlich von an der Leine geführten Hunden;“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Außenzone der Verordnung regelt für Besucher nichts, nur Bauwerke. Das Thayatal ist aber in Teilen auch
  Naturschutzgebiet, dessen Regeln weiter gelten, soweit sie strenger sind (§ 4 Abs 3 des Gesetzes, `aussen_nicht_frei`).

## Nicht modelliert

* Ausnahmen für Eigentümer und Bescheide nach § 5 Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Thayatal: Regeln für Besucher | `naturzone_hund_leine`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.Thayatal

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .nurBesucherwege
  | .hund => .leine
  | .zelten => .nichtGenanntEingriff
  | .feuer => .nichtGenanntEingriff
  | .pflanzen => .jederEingriff
  | .rad => .nichtGenanntEingriff

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nsgWege
  | .hund => .nichtGenannt
  | .zelten => .imWaldZustimmung
  | .feuer => .imWaldFeuerVerbot
  | .pflanzen => .artenschutzNsg
  | .rad => .imWaldZustimmung

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Naturzone:** Hunde nur angeleint auf den Besucherwegen. -/
theorem naturzone_hund_leine : regel .kern .hund = .leine := rfl

/-- **Satz:** In der Außenzone steht bei keinem Thema außer Hunden bloß ‚keine eigene Regel gefunden‘. -/
theorem aussen_nicht_frei (t : Thema) : regel .aussen t = .nichtGenannt ↔ t = .hund := by
  cases t <;> decide

end AustrianLawLean.Nationalparks.Thayatal
