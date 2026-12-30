import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgHebV.Pruefintervalle

/-!
# Überprüfung von Aufzügen in Salzburg (§ 5 Salzburger Hebeanlagenverordnung)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Die Salzburger Hebeanlagenverordnung ist in der seit 20. Oktober 2016 geltenden Fassung modelliert (§ 17 Abs 1). Für frühere Tage ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: jährliche Überprüfung eines Personenaufzugs in Salzburg (§ 5 Hebeanlagenverordnung) | `sbg_aufzug_jaehrlich`, `sbg_aufzug_abhilfe`, `sbg_aufzug_behoerde`

namespace AustrianLawLean.Alltagsfristen.SbgHebV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Jährliche regelmäßige Überprüfung (§ 5 Abs 1 und 3). -/
  | aufzugJaehrlich
  /-- Planung der Abhilfe nach einem Prüfbericht (§ 10 Abs 1 Z 3). -/
  | abhilfePlanung
  /-- Die Behörde befassen, nachdem die Prüfstelle die Ergänzung verweigert hat (§ 10 Abs 1 Z 4). -/
  | behoerdeBefassen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aufzugJaehrlich => .jahre 1
  | .abhilfePlanung => .monate 6
  | .behoerdeBefassen => .monate 2

def beginn : Zeile → Beginn
  | .aufzugJaehrlich => .stichtag
  | .abhilfePlanung => .aushaendigung
  | .behoerdeBefassen => .ablehnung

def frei : Zeile → Frei
  | .aufzugJaehrlich | .abhilfePlanung | .behoerdeBefassen => .offen

/-- Stichtag 10. August 2026: mit den drei Monaten ist der 10. November noch rechtzeitig, der 11. November nicht mehr. -/
theorem sbg_aufzug_jaehrlich :
    dauer .aufzugJaehrlich = .jahre 1 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.intervallMonate .jaehrlich = some 12 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = ja ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = nein := by decide +kernel

/-- Prüfbericht am 2. März 2026 ausgehändigt: die Planung ist bis 2. September rechtzeitig, am 3. September nicht mehr. -/
theorem sbg_aufzug_abhilfe :
    dauer .abhilfePlanung = .monate 6 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 2⟩ = ja ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 3⟩ = nein := by decide +kernel

/-- Ergänzung am 2. April 2026 verweigert: am 2. Juni rechtzeitig, am 3. Juni nicht mehr. -/
theorem sbg_aufzug_behoerde :
    dauer .behoerdeBefassen = .monate 2 ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.behoerdeBefassenRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 6, 2⟩ = ja ∧
    AustrianLawLean.SbgHebV.Pruefintervalle.behoerdeBefassenRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ = nein := by decide +kernel

/-- Vor dem 20. Oktober 2016: `offen`. -/
example : AustrianLawLean.SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2016, 10, 19⟩ ⟨2016, 10, 19⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgHebV
