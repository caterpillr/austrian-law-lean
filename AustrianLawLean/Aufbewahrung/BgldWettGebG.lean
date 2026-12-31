import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.BgldWettGebG.Voraussetzungen

/-!
# Aufbewahrung der Belege von Wettunternehmen im Burgenland für die Übersicht (§ 2h Abs 6 Wettgesetz 1919)

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000338, § 2h (`LBG40023158`), Stand 30. Dezember 2026. Die sinngemäß
geltenden Absätze des § 21 FM-GwG sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Belege von Wettunternehmen im Burgenland (§ 2h Abs 6) | `zahl_bgld_wettbelege`

namespace AustrianLawLean.Aufbewahrung.BgldWettGebG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | wettbelege
  deriving DecidableEq, Repr

/-- Dauer in Jahren. -/
def jahre : Zeile → Nat
  | .wettbelege => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .wettbelege => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .wettbelege => .pflicht

/-- Fünf Jahre ab dem Ende der Geschäftsbeziehung: am fünften Jahrestag noch, am Tag danach nicht mehr. -/
theorem zahl_bgld_wettbelege :
    jahre .wettbelege = 5 ∧ monateDazu .wettbelege = 0 ∧ art .wettbelege = .pflicht ∧
    AustrianLawLean.BgldWettGebG.Voraussetzungen.aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧
    AustrianLawLean.BgldWettGebG.Voraussetzungen.aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false := by
  decide

end AustrianLawLean.Aufbewahrung.BgldWettGebG
