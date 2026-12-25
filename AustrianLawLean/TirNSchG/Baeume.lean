import AustrianLawLean.Draussen.Begriffe

/-!
# Tiroler Naturschutzgesetz 2005: Bäume als Naturdenkmal

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000252`, Stand 25. Dezember 2026: § 27 (`LTI40021043`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 27 Abs 3:** „Jede Veränderung, Entfernung oder Zerstörung eines Naturdenkmals bedarf einer naturschutzrechtlichen Bewilligung.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* Einzelne Bäume schützt die Bezirksverwaltungsbehörde durch Bescheid (`baumSchuetzer`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als Naturdenkmal (§ 27 TNSchG) | `baumGeschuetzt_nein`

set_option autoImplicit false

namespace AustrianLawLean.TirNSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : Schuetzer := .behoerdeNaturdenkmal

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem baumGeschuetzt_nein (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

end AustrianLawLean.TirNSchG.Baeume
