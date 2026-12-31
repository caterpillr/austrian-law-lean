import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.WrSBBG.Berufsberechtigung

/-!
# Übersicht „Altersgrenzen“: Wiener Sozialbetreuungsberufe

Zeilen der Seite `site/beitraege/altersgrenzen/WrSBBG.md`, gebunden an `WrSBBG.Berufsberechtigung`.

## Geltungsbeginn

Die Zeile gilt in der Fassung ab dem 19. November 2025 (`WrSBBG.geltungsbeginn`); für frühere Tage gibt die Fachfunktion `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wiener Sozialbetreuungsberufe (§ 3 Abs 2) | `wr_sozialbetreuung_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.WrSBBG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

/-- Erster Tag der Fassung, für die die Zeile gilt. -/
def giltAb : AustrianLawLean.Grundlagen.Datum := AustrianLawLean.WrSBBG.geltungsbeginn

inductive Zeile where
  | sozialbetreuungWien
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .sozialbetreuungWien => 18

def beginn : Zeile → Beginn
  | .sozialbetreuungWien => .geburtstag

def thema : Zeile → Thema
  | .sozialbetreuungWien => .arbeit

/-- § 3 Abs 2: am 18. Geburtstag ist das Alter erreicht, am Tag davor nicht. -/
theorem wr_sozialbetreuung_alter_zeile :
    alter .sozialbetreuungWien = 18 ∧
    AustrianLawLean.WrSBBG.berechtigt .heimhelfer ⟨⟨2008, 12, 31⟩, ja, ja, ja⟩ ⟨2026, 12, 31⟩ = ja ∧
    AustrianLawLean.WrSBBG.berechtigt .heimhelfer ⟨⟨2008, 12, 31⟩, ja, ja, ja⟩ ⟨2026, 12, 30⟩ = nein := by decide

/-- Vor dem Geltungsbeginn sagt das Modell weder ja noch nein. -/
theorem wr_sozialbetreuung_vorher :
    AustrianLawLean.WrSBBG.geltungsbeginn = ⟨2025, 11, 19⟩ ∧
    AustrianLawLean.WrSBBG.berechtigt .heimhelfer ⟨⟨2000, 1, 1⟩, ja, ja, ja⟩ ⟨2025, 11, 18⟩ = offen := by decide

end AustrianLawLean.Altersgrenzen.WrSBBG
