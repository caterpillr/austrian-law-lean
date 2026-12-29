import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgHebV.Pruefintervalle

/-!
# Überprüfung von Aufzügen in Salzburg (§ 5 Salzburger Hebeanlagenverordnung)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Die Salzburger Hebeanlagenverordnung ist in der seit 20. Oktober 2016 geltenden Fassung modelliert (§ 17 Abs 1). Für frühere Tage ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: jährliche Überprüfung eines Personenaufzugs in Salzburg (§ 5 Hebeanlagenverordnung) | `sbg_aufzug_jaehrlich`

namespace AustrianLawLean.Alltagsfristen.SbgHebV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Jährliche regelmäßige Überprüfung (§ 5 Abs 1 und 3). -/
  | aufzugJaehrlich
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aufzugJaehrlich => .jahre 1

def beginn : Zeile → Beginn
  | .aufzugJaehrlich => .stichtag

def frei : Zeile → Frei
  | .aufzugJaehrlich => .offen

/-- Stichtag 10. August 2026: mit den drei Monaten ist der 10. November noch rechtzeitig, der 11. November nicht mehr. -/
theorem sbg_aufzug_jaehrlich :
    dauer .aufzugJaehrlich = .jahre 1 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.intervallMonate .jaehrlich = some 12 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = ja ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = nein := by decide +kernel

/-- Vor dem 20. Oktober 2016: `offen`. -/
example : AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2016, 10, 19⟩ ⟨2016, 10, 19⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgHebV
