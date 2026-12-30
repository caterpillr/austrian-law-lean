import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.SbgHeizV.Errichtung

/-!
# Aufbewahrung der Unterlagen zur Heizung in Salzburg für die Übersicht (§ 12 Abs 4, § 23 Abs 2 und 3 HeizV 2010)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Unterlagen zur Heizung in Salzburg (§§ 12, 23 HeizV 2010) | `zahl_heizvsbg_unterlagen`

namespace AustrianLawLean.Aufbewahrung.HeizVSbg

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.SbgHeizV.Errichtung

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | heizungsunterlagen
  deriving DecidableEq, Repr

/-- Eine Zahl von Jahren nennt das Gesetz nicht. -/
def jahre : Zeile → Nat
  | .heizungsunterlagen => 0

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .heizungsunterlagen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .heizungsunterlagen => .pflicht

/-- Die drei Unterlagen am Modell: Belege bis zur nächsten Überprüfung, Datenblatt bis zum Ende des Bestandes, Prüfberichte ohne Dauer. -/
theorem zahl_heizvsbg_unterlagen :
    jahre .heizungsunterlagen = 0 ∧ monateDazu .heizungsunterlagen = 0 ∧
    pruefberichtZuVerwahren .wiederkehrend = .ja ∧
    belegeNochAufzubewahren ⟨2027, 5, 10⟩ ⟨2027, 5, 11⟩ = false ∧
    datenblattNochAufzubewahren none ⟨2060, 1, 1⟩ = true := by
  decide

end AustrianLawLean.Aufbewahrung.HeizVSbg
