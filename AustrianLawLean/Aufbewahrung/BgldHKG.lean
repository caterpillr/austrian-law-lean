import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.BgldHKG.Ueberpruefung

/-!
# Aufbewahrung des Prüfberichts zur Heizung im Burgenland für die Übersicht (§ 25 Abs 6 Bgld. HKG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Prüfbericht zur Heizung im Burgenland (§ 25 Abs 6 Bgld. HKG) | `zahl_bgldhkg_pruefbericht`

namespace AustrianLawLean.Aufbewahrung.BgldHKG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.BgldHKG.Ueberpruefung

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | pruefbericht
  deriving DecidableEq, Repr

/-- Eine Zahl von Jahren nennt das Gesetz nicht. -/
def jahre : Zeile → Nat
  | .pruefbericht => 0

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .pruefbericht => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .pruefbericht => .pflicht

/-- Solange die Anlage betrieben wird, ist der Bericht aufzubewahren. -/
theorem zahl_bgldhkg_pruefbericht :
    jahre .pruefbericht = 0 ∧ monateDazu .pruefbericht = 0 ∧ pruefberichtAufbewahren true = .ja := by
  decide

end AustrianLawLean.Aufbewahrung.BgldHKG
