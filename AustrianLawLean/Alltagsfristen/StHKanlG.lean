import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkHKanlG.Ueberpruefung

/-!
# Mängelfrist bei Heizungen in der Steiermark für die Übersicht (§ 23 Abs 1 StHKanlG 2021)

Die Zeile der Fristen-Seite nennt die Obergrenze der Frist, die im Prüfprotokoll gesetzt wird. Ihr Ende wird nicht gerechnet.

## Geltungsbeginn

§ 23 StHKanlG 2021 (`LST40023406`) gilt in dieser Fassung seit 21. März 2019; modelliert ist er ab 8. Oktober 2021. Für frühere
Tage sagt die Zeile nichts.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Mängelfrist bei Heizungen (§ 23 StHKanlG) | `stmk_maengelfrist_acht_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StHKanlG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Mängel beheben (§ 23 Abs 1). -/
  | heizungMaengel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .heizungMaengel => .wochen 8

def beginn : Zeile → Beginn
  | .heizungMaengel => .behebungsfristBeginn

def frei : Zeile → Frei
  | .heizungMaengel => .nichtErfasst

/-- Höchstens acht Wochen; bei Gefahr im Verzug oder überschrittenen Grenzwerten einer mittelgroßen Anlage nennt das Gesetz
keine Zahl. -/
theorem stmk_maengelfrist_acht_wochen :
    dauer .heizungMaengel = .wochen 8 ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen false false = some 8 ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen true false = none ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen false true = none := by
  decide

end AustrianLawLean.Alltagsfristen.StHKanlG
