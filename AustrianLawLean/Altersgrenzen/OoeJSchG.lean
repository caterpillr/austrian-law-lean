import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.OoeSpielV.Aggression

/-!
# Übersicht ‚Altersgrenzen‘: Gewaltverherrlichende Spiele in Oberösterreich

Zeile der Seite `site/beitraege/altersgrenzen/OoeJSchG.md`, gebunden an `OoeSpielV.Aggression.jugendlichVerboten`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: gewaltverherrlichende Spielprogramme in Oberösterreich ab 18 (§ 9 Abs 3a Oö. JSchG 2001, § 1 VO) | `ooejschg_spiel_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.OoeJSchG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | gewaltspiele
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .gewaltspiele => 18

def beginn : Zeile → Beginn
  | .gewaltspiele => .geburtstag

def thema : Zeile → Thema
  | .gewaltspiele => .freizeit

/-- § 9 Abs 3a: unter 18 verboten, ab 18 nicht mehr. -/
theorem ooejschg_spiel_zeile :
    alter .gewaltspiele = 18 ∧
    AustrianLawLean.OoeSpielV.Aggression.jugendlichVerboten ⟨2026, 12, 31⟩ AustrianLawLean.OoeSpielV.Aggression.beispielKampf 17 = .ja ∧
    AustrianLawLean.OoeSpielV.Aggression.jugendlichVerboten ⟨2026, 12, 31⟩ AustrianLawLean.OoeSpielV.Aggression.beispielKampf 18 = .nein := by decide

end AustrianLawLean.Altersgrenzen.OoeJSchG
