import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.Widerspruch
import AustrianLawLean.MarkSchG.Herkunftsverfahren

/-!
# Übersicht „Beträge“: Gebühren für Marken (§§ 22 bis 24, 28 Patentamtsgebührengesetz)

Zeilen der Seite `site/beitraege/betraege/MarkSchG.md`, Stand 31. Dezember 2026. Anmelde- und Erneuerungsgebühren nach §§ 22, 24 PAG;
die Registergebühr nach § 28 PAG mit dem durch die Valorisierungsverordnung 2014 erhöhten Betrag; Schriftengebühren nach § 14 TP 10
Gebührengesetz 1957. Widerspruch (§ 23 PAG) und Antrag an die Nichtigkeitsabteilung (§ 28 Abs 1 Z 1 PAG) aus `MarkSchG.Widerspruch`; Antrag und Einspruch zu geografischen Angaben (§ 26 PAG) aus
`MarkSchG.Herkunftsverfahren`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Markengebühren nach §§ 22 bis 24, 28 PAG | `zeileAnmeldung`, `zeileErneuerung`, `zeileUmschreibung`, `zeileWiderspruch`, `zeileNichtigkeitsantrag`, `zeileHerkunft`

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

/-- Widerspruch (samt Schriftengebühr) und Zusatz für die mündliche Verhandlung, in Cent. -/
def widerspruch : Jahr → List Nat
  | _ => [AustrianLawLean.MarkSchG.Widerspruch.widerspruchsgebuehrCent, AustrianLawLean.MarkSchG.Widerspruch.muendlicheVerhandlungCent]

/-- Löschungsantrag an die Nichtigkeitsabteilung gegen eine Marke, samt Schriftengebühr, in Cent. -/
def nichtigkeitsantrag : Jahr → List Nat
  | _ => [AustrianLawLean.MarkSchG.Widerspruch.nichtigkeitsantragCent 1]

/-- Antrag auf Eintragung einer geografischen Angabe oder Ursprungsbezeichnung (einer und jeder weitere zusammengehörige) und
    Einspruch gegen den nationalen Antrag, in Cent. -/
def herkunft : Jahr → List Nat
  | _ => [AustrianLawLean.MarkSchG.Herkunftsverfahren.antragsgebuehrCent 1 false,
      AustrianLawLean.MarkSchG.Herkunftsverfahren.antragsgebuehrCent 2 true -
        AustrianLawLean.MarkSchG.Herkunftsverfahren.antragsgebuehrCent 1 true,
      AustrianLawLean.MarkSchG.Herkunftsverfahren.einspruchsgebuehrCent]

theorem zeileHerkunft : herkunft .j2026 = [60500, 20800, 15600] ∧ herkunft .j2027 = [60500, 20800, 15600] := by decide

theorem zeileWiderspruch : widerspruch .j2026 = [23000, 21900] ∧ widerspruch .j2027 = [23000, 21900] := by decide

theorem zeileNichtigkeitsantrag : nichtigkeitsantrag .j2026 = [66100] ∧ nichtigkeitsantrag .j2027 = [66100] := by decide

theorem zeileAnmeldung : anmeldung .j2026 = [25000, 27000, 7500] ∧ anmeldung .j2027 = [25000, 27000, 7500] := by decide

theorem zeileErneuerung : erneuerung .j2026 = [70000, 130000, 84000] ∧ erneuerung .j2027 = [70000, 130000, 84000] := by decide

theorem zeileUmschreibung : umschreibung .j2026 = [8800, 5900, 14700] ∧ umschreibung .j2027 = [8800, 5900, 14700] := by decide

end AustrianLawLean.Betraege.MarkSchG
