import AustrianLawLean.Draussen.Begriffe

/-!
# Vorarlberger Gesetz über Naturschutz und Landschaftsentwicklung: Bäume als örtliches Naturdenkmal

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000466`, Stand 25. Dezember 2026: § 29 (`LVB40042328`), § 28 (Naturdenkmale der Bezirkshauptmannschaft). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 29 Abs 2:** „können von der Gemeindevertretung nach Anhörung der Landesregierung durch Verordnung zu örtlichen Naturdenkmalen erklärt werden.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Einzelne Bäume schützt die Gemeindevertretung durch Verordnung (`baumSchuetzer`); ohne Erklärung besteht kein Schutz (`vbg_nicht_erklaert`).

## Nicht modelliert

* Voraussetzungen, Verfahren, Rechtsfolgen, Naturschutzgebiete und andere Bewilligungen des Naturschutzrechts (auch für Bäume außerhalb von Gärten); ein allgemeines Baumschutzgesetz hat das Land nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einzelne Bäume als örtliches Naturdenkmal (§ 29 Vbg. GNL) | `vbg_nicht_erklaert`, `vbg_erklaert`

set_option autoImplicit false

namespace AustrianLawLean.VbgNatSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Wer den Baum unter Schutz stellen kann. -/
def baumSchuetzer : List Schuetzer := [.behoerdeNaturdenkmal, .gemeindeVerordnung]

/-- Die Schutzbestimmung nennt Bewilligungen für Eingriffe, keinen Ersatz. -/
def ersatzRegel : Ersatzregel := .nichtGenannt

/-- Geschützt ist der Baum nur, wenn er dazu erklärt wurde (`erklaert`) und die Erklärung ihn erfasst. -/
def baumGeschuetzt (erklaert erfasst : Wertung) : Wertung := und erklaert erfasst

/-- **Satz:** Ohne Erklärung kein Schutz als Naturdenkmal. -/
theorem vbg_nicht_erklaert (w : Wertung) : baumGeschuetzt .nein w = .nein := by cases w <;> rfl

/-- **Satz:** Ist der Baum erklärt und erfasst, ist er geschützt. -/
theorem vbg_erklaert : baumGeschuetzt .ja .ja = .ja := rfl

end AustrianLawLean.VbgNatSchG.Baeume
