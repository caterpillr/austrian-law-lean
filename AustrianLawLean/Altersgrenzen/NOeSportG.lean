import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.NOeSportG.Befugnisse

/-!
# Übersicht „Altersgrenzen“: NÖ Sportgesetz (Helm, Schilehrerausbildung, Schischule)

Zeilen der Seite `site/beitraege/altersgrenzen/NOeSportG.md`, gebunden an `NOeSportG.Befugnisse`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: NÖ Sportgesetz (§§ 15, 26, 26b, 26c) | `noe_sport_helm_alter`, `noe_sport_schilehrer_alter`, `noe_sport_schischule_alter`, `noe_sport_radhelm_alter`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.NOeSportG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | helmPisteNoe
  | helmRadNoe
  | schilehrerAusbildungNoe
  | schischuleNoe
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .helmPisteNoe => 15
  | .helmRadNoe => 15
  | .schilehrerAusbildungNoe => 17
  | .schischuleNoe => 24

def beginn : Zeile → Beginn
  | .helmPisteNoe => .umGeburtstag
  | .helmRadNoe => .umGeburtstag
  | .schilehrerAusbildungNoe => .geburtstag
  | .schischuleNoe => .geburtstag

def thema : Zeile → Thema
  | .helmPisteNoe => .freizeit
  | .helmRadNoe => .freizeit
  | .schilehrerAusbildungNoe => .schuleAusbildung
  | .schischuleNoe => .arbeit

/-- § 26b: am Tag vor dem 15. Geburtstag Helmpflicht, am Geburtstag nicht mehr (Lesart des Moduls). -/
theorem noe_sport_helm_alter :
    alter .helmPisteNoe = 15 ∧
    AustrianLawLean.NOeSportG.Befugnisse.helmWinter ⟨2011, 6, 15⟩ ⟨2026, 6, 14⟩ true = some true ∧
    AustrianLawLean.NOeSportG.Befugnisse.helmWinter ⟨2011, 6, 14⟩ ⟨2026, 6, 14⟩ true = some false := by decide

/-- § 26c: beim Radfahren abseits öffentlicher Straßen am Tag vor dem 15. Geburtstag Helmpflicht, am Geburtstag nicht mehr. -/
theorem noe_sport_radhelm_alter :
    alter .helmRadNoe = 15 ∧
    AustrianLawLean.NOeSportG.Befugnisse.helmRad ⟨2011, 6, 2⟩ ⟨2026, 6, 1⟩ true true false = some true ∧
    AustrianLawLean.NOeSportG.Befugnisse.helmRad ⟨2011, 6, 1⟩ ⟨2026, 6, 1⟩ true true false = some false := by decide

/-- § 26 Abs 1: ab dem 17. Geburtstag steht das Alter nicht entgegen, am Tag davor schon. -/
theorem noe_sport_schilehrer_alter :
    alter .schilehrerAusbildungNoe = 17 ∧
    AustrianLawLean.NOeSportG.Befugnisse.schilehrerNichtAusgeschlossen ⟨2009, 6, 1⟩ ⟨2026, 6, 1⟩ ja = ja ∧
    AustrianLawLean.NOeSportG.Befugnisse.schilehrerNichtAusgeschlossen ⟨2009, 6, 2⟩ ⟨2026, 6, 1⟩ ja = nein := by decide

/-- § 15 Abs 2 Z 3: Schischulbewilligung ab 24. -/
theorem noe_sport_schischule_alter :
    alter .schischuleNoe = 24 ∧
    AustrianLawLean.NOeSportG.Befugnisse.bewilligung
      (AustrianLawLean.NOeSportG.Befugnisse.musterBewerber ⟨2002, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja ∧
    AustrianLawLean.NOeSportG.Befugnisse.bewilligung
      (AustrianLawLean.NOeSportG.Befugnisse.musterBewerber ⟨2002, 6, 2⟩) ⟨2026, 6, 1⟩ = .nein := by decide

end AustrianLawLean.Altersgrenzen.NOeSportG
