import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HDG.Rechtsmittel

/-!
# Fristen des Heeresdisziplinargesetzes 2014 für die Übersicht (§§ 65, 66 HDG)

Die längeren Fristen für den Miliz- und Reservestand stehen im Anlass der Zeile und in den Beispielen.

## Geltungsbeginn

Die gebundenen Funktionen geben für Entscheidungen vor dem 22. Jänner 2014 `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch und Beschwerde im Disziplinarverfahren beim Bundesheer (HDG §§ 65, 66) | `hdg_einspruch_frist`, `hdg_beschwerde_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.HDG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einspruch gegen eine Disziplinarverfügung (§ 66 Abs 1 HDG). -/
  | einspruch
  /-- Beschwerde gegen ein Erkenntnis im Kommandantenverfahren (§ 65 Abs 1 HDG). -/
  | beschwerde
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einspruch => .wochen 1
  | .beschwerde => .wochen 2

def beginn : Zeile → Beginn
  | .einspruch => .zustellung
  | .beschwerde => .zustellung

def frei : Zeile → Frei
  | .einspruch => .auchHeiligabend
  | .beschwerde => .auchHeiligabend

/-- Verfügung und Zustellung am 4. Jänner 2027: am 11. Jänner ist der Einspruch rechtzeitig, am 12. nicht; im Miliz- oder
    Reservestand endet die Frist am 18. Jänner. -/
theorem hdg_einspruch_frist :
    dauer .einspruch = .wochen 1 ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ false none = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ false none = nein ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ true none = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ true none = nein := by
  decide +kernel

/-- Erkenntnis und Zustellung am 11. März 2027: am 25. März ist die Beschwerde rechtzeitig, am 26. nicht; im Miliz- oder
    Reservestand ist sie bei Zustellung am 26. Februar am 30. März noch rechtzeitig. -/
theorem hdg_beschwerde_frist :
    dauer .beschwerde = .wochen 2 ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 25⟩ false = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 26⟩ false = nein ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ true = ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.HDG
