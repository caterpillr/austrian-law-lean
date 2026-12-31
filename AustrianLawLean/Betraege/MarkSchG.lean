import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.MarkSchG.Schutzdauer

/-!
# Übersicht „Beträge“: Gebühren für Marken (§§ 22, 24 Patentamtsgebührengesetz)

Zeilen der Seite `site/beitraege/betraege/MarkSchG.md`, Stand 31. Dezember 2026. Anmelde- und Erneuerungsgebühren nach §§ 22, 24 PAG;
die Registergebühr nach § 28 PAG mit dem durch die Valorisierungsverordnung 2014 erhöhten Betrag; Schriftengebühren nach § 14 TP 10
Gebührengesetz 1957.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Markengebühren nach §§ 22, 24, 28 PAG | `zeileAnmeldung`, `zeileErneuerung`, `zeileUmschreibung`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.MarkSchG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.MarkSchG.Schutzdauer

/-- Anmeldung einer Einzelmarke mit drei Klassen, elektronisch und schriftlich, und der Zuschlag je weiterer Klasse, in Cent. -/
def anmeldung : Jahr → List Nat
  | _ => [anmeldegebuehrCent .einzelmarke true 3, anmeldegebuehrCent .einzelmarke false 3,
      anmeldegebuehrCent .einzelmarke true 4 - anmeldegebuehrCent .einzelmarke true 3]

/-- Umschreibung oder Lizenz im Register für eine Marke: Gebühr, Schriftengebühr und zusammen, in Cent. -/
def umschreibung : Jahr → List Nat
  | _ => [registerGebuehrCent .inhaberLizenzPfand 1, schriftengebuehrCent .inhaberLizenzPfand, registerGesamtCent .inhaberLizenzPfand 1]

/-- Erneuerung einer Einzelmarke, einer Verbandsmarke und einer Einzelmarke mit Zuschlag, in Cent. -/
def erneuerung : Jahr → List Nat
  | _ => [erneuerungsgebuehrCent .einzelmarke, erneuerungsgebuehrCent .verbandsOderGewaehrleistungsmarke,
      (faelligerBetragCent .einzelmarke 0 .mitZuschlag).getD 0]

theorem zeileAnmeldung : anmeldung .j2026 = [25000, 27000, 7500] ∧ anmeldung .j2027 = [25000, 27000, 7500] := by decide

theorem zeileErneuerung : erneuerung .j2026 = [70000, 130000, 84000] ∧ erneuerung .j2027 = [70000, 130000, 84000] := by decide

theorem zeileUmschreibung : umschreibung .j2026 = [8800, 5900, 14700] ∧ umschreibung .j2027 = [8800, 5900, 14700] := by decide

end AustrianLawLean.Betraege.MarkSchG
