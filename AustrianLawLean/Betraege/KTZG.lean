import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.KTZG.Gemeinden

/-!
# Übersicht „Beträge“: Kärntner Tierzuchtgesetz 2020

Zeilen der Seite `site/beitraege/betraege/KTZG.md`, Stand 30. Dezember 2026. Jede Zeile ist der Aufruf einer Funktion eines Fachmoduls.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 14 K-TZG 2020 gilt seit 29. Juli 2020 (§ 21 Abs 1). Die Zeilen rufen `samenBeitrag` je Jahr mit dem 1. Jänner 2026 und 2027 auf; frühere
Tage beantwortet die Fachfunktion mit `offen`.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.KTZG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.KTZG.Gemeinden

/-- Der Betrag je Samenportion in Cent (§ 14 Abs 2 K-TZG 2020); leer, wo keine Zahl gilt. -/
def cent : Beitrag → List Nat
  | .cent c => [c]
  | _ => []

/-- Beitrag je Samenportion bei Rindern. -/
def samenRind : Jahr → List Nat
  | .j2026 => cent (samenBeitrag ⟨2026, 1, 1⟩ true false .rind)
  | .j2027 => cent (samenBeitrag ⟨2027, 1, 1⟩ true false .rind)

theorem zeileSamenRind : samenRind .j2026 = [500] ∧ samenRind .j2027 = [500] := by decide

/-- Beitrag je Samenportion bei Schweinen, Schafen und Ziegen. -/
def samenKlein : Jahr → List Nat
  | .j2026 => cent (samenBeitrag ⟨2026, 1, 1⟩ true false .schweinSchafZiege)
  | .j2027 => cent (samenBeitrag ⟨2027, 1, 1⟩ true false .schweinSchafZiege)

theorem zeileSamenKlein : samenKlein .j2026 = [450] ∧ samenKlein .j2027 = [450] := by decide

end AustrianLawLean.Betraege.KTZG
