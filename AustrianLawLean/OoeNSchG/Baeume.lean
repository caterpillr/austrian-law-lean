import AustrianLawLean.Draussen.Begriffe

/-!
# Oö. Natur- und Landschaftsschutzgesetz 2001: Bäume als Naturdenkmal

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `20000147`, Stand 25. Dezember 2026: § 16 (`LOO40026508`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 16 Abs 1:** „können durch Bescheid der Landesregierung von Amts wegen als Naturdenkmal festgestellt werden“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* Einzelne Bäume schützt die Landesregierung durch Bescheid (`baumSchuetzer`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als Naturdenkmal (§ 16 Oö. NSchG) | `baumGeschuetzt_nein`

set_option autoImplicit false

namespace AustrianLawLean.OoeNSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : Schuetzer := .behoerdeNaturdenkmal

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem baumGeschuetzt_nein (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

end AustrianLawLean.OoeNSchG.Baeume
