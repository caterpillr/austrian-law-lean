import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.ZeitenErwerb506a

/-!
# Fristen aus dem ASVG für die Übersicht (§ 506b Abs 7 ASVG)

Die Zeile der Fristen-Seite zur Beitragszahlung nach einem Dienstverhältnis zu einer internationalen Organisation. Dauer und Beginn kommen
aus `ASVG.ZeitenErwerb506a`. Ob das Ende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Beiträge nach einer internationalen Organisation binnen 18 Monaten (§ 506b Abs 7 ASVG) | `asvg_internationale_organisation_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ASVG20

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Zahlung der Beiträge nach § 506b Abs 7. -/
  | beitraegeInternationaleOrganisation
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beitraegeInternationaleOrganisation => .monate 18

def beginn : Zeile → Beginn
  | .beitraegeInternationaleOrganisation => .ausscheiden

def frei : Zeile → Frei
  | .beitraegeInternationaleOrganisation => .offen

/-- 18 Monate nach dem Ende des Dienstverhältnisses: am letzten Tag rechtzeitig, am nächsten nicht. -/
theorem asvg_internationale_organisation_uebersicht :
    dauer .beitraegeInternationaleOrganisation = .monate 18 ∧
    AustrianLawLean.ASVG.ZeitenErwerb506a.fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 30⟩ = ja ∧
    AustrianLawLean.ASVG.ZeitenErwerb506a.fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 31⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG20
