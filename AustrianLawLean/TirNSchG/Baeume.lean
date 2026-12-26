import AustrianLawLean.Draussen.Begriffe

/-!
# Tiroler Naturschutzgesetz 2005: Bäume als Naturdenkmal

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000252`, Stand 25. Dezember 2026: § 27 (`LTI40021043`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 27 Abs 3:** „Jede Veränderung, Entfernung oder Zerstörung eines Naturdenkmals bedarf einer naturschutzrechtlichen Bewilligung.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Einzelne Bäume schützt die Bezirksverwaltungsbehörde durch Bescheid (`baumSchuetzer`); ohne Erklärung besteht kein Schutz (`tir_nicht_erklaert`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als Naturdenkmal (§ 27 TNSchG) | `tir_nicht_erklaert`, `tir_erklaert`

set_option autoImplicit false

namespace AustrianLawLean.TirNSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : List Schuetzer := [.behoerdeNaturdenkmal]

/-- Die Schutzbestimmung nennt Bewilligungen für Eingriffe, keinen Ersatz. -/
def ersatzRegel : Ersatzregel := .nichtGenannt

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- **Satz:** Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem tir_nicht_erklaert (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

/-- **Satz:** Ist der Baum erklärt und erfasst, ist er geschützt. -/
theorem tir_erklaert : baumGeschuetzt .ja .ja = .ja := rfl

end AustrianLawLean.TirNSchG.Baeume
