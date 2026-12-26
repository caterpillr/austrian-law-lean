import AustrianLawLean.Draussen.Begriffe

/-!
# Oö. Natur- und Landschaftsschutzgesetz 2001: Bäume als Naturdenkmal

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `20000147`, Stand 25. Dezember 2026: § 16 (`LOO40026508`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 16 Abs 1:** „können durch Bescheid der Landesregierung von Amts wegen als Naturdenkmal festgestellt werden“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Einzelne Bäume schützt die Landesregierung durch Bescheid (`baumSchuetzer`); ohne Erklärung besteht kein Schutz (`ooe_nicht_erklaert`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als Naturdenkmal (§ 16 Oö. NSchG) | `ooe_nicht_erklaert`, `ooe_erklaert`

set_option autoImplicit false

namespace AustrianLawLean.OoeNSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : List Schuetzer := [.behoerdeNaturdenkmal]

/-- Die Schutzbestimmung nennt Bewilligungen für Eingriffe, keinen Ersatz. -/
def ersatzRegel : Ersatzregel := .nichtGenannt

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- **Satz:** Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem ooe_nicht_erklaert (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

/-- **Satz:** Ist der Baum erklärt und erfasst, ist er geschützt. -/
theorem ooe_erklaert : baumGeschuetzt .ja .ja = .ja := rfl

end AustrianLawLean.OoeNSchG.Baeume
