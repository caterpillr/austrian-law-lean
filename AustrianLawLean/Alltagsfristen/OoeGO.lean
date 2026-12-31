import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeGO.Novelle2027

/-!
# Fristen für die Übersichtsseiten: Oö. Gemeindeordnung ab 2027 (§§ 76 Abs 3, 92 Abs 9)

Die Zeile der Seite site/fristen.md steht in site/beitraege/fristen/OoeGO.md. Die Dauer ist das Mindestmaß der Einsichtsfrist;
maßgeblich ist die kundgemachte Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Fristen: Einwendungen gegen den Gemeindevoranschlag und den Rechnungsabschluss in Oberösterreich | `ooego_einwendungen_einsicht`

namespace AustrianLawLean.Alltagsfristen.OoeGO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.OoeGO.Novelle2027 (einwendungGegenEntwurf)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Einwendungen gegen den Entwurf (§§ 76 Abs 3, 92 Abs 9). -/
  | einwendungen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einwendungen => .wochen 1

def beginn : Zeile → Beginn
  | .einwendungen => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .einwendungen => .offen

/-- Einsicht ab 8. Februar 2027 für eine Woche: am 15. rechtzeitig, am 16. nicht. -/
theorem ooego_einwendungen_einsicht :
    dauer .einwendungen = .wochen 1 ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ none .ja true = some .ja ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 16⟩ none .ja true = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.OoeGO
