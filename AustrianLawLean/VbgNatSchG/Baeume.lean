import AustrianLawLean.Draussen.Begriffe

/-!
# Vorarlberger Gesetz über Naturschutz und Landschaftsentwicklung: Bäume als örtliches Naturdenkmal

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000466`, Stand 25. Dezember 2026: § 29 (`LVB40042328`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 29 Abs 2:** „können von der Gemeindevertretung nach Anhörung der Landesregierung durch Verordnung zu örtlichen Naturdenkmalen erklärt werden.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* Einzelne Bäume schützt die Gemeindevertretung durch Verordnung (`baumSchuetzer`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als örtliches Naturdenkmal (§ 29 Vbg. GNL) | `baumGeschuetzt_nein`

set_option autoImplicit false

namespace AustrianLawLean.VbgNatSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : Schuetzer := .gemeindeVerordnung

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem baumGeschuetzt_nein (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

end AustrianLawLean.VbgNatSchG.Baeume
