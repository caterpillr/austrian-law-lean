import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ForstG.Faellung
import AustrianLawLean.ForstG.Rodungsanmeldung

/-!
# Fällungsbewilligung und angemeldete Rodung (§§ 17a, 92 ForstG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Geltung der Fällungsbewilligung und der angemeldeten Rodung (§§ 17a, 92 ForstG) | `forstg_uebersichtsfristen`

namespace AustrianLawLean.Alltagsfristen.ForstG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 92 Abs 1. -/
  | faellungsbewilligung
  /-- § 17a Abs 3. -/
  | angemeldeteRodung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .faellungsbewilligung => .jahre 5
  | .angemeldeteRodung => .jahre 1

def beginn : Zeile → Beginn
  | .faellungsbewilligung => .rechtskraft
  | .angemeldeteRodung => .einlangenAnsuchen

def frei : Zeile → Frei
  | .faellungsbewilligung => .keine
  | .angemeldeteRodung => .offen

/-- Letzter Tag gültig, Tag danach nicht mehr. -/
theorem forstg_uebersichtsfristen :
    dauer .faellungsbewilligung = .jahre 5 ∧ dauer .angemeldeteRodung = .jahre 1 ∧
    AustrianLawLean.ForstG.Faellung.bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ .keiner = some true ∧
    AustrianLawLean.ForstG.Faellung.bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ .keiner = some false ∧
    AustrianLawLean.ForstG.Rodungsanmeldung.anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2027, 3, 2⟩ =
      some .ohneBewilligung ∧
    AustrianLawLean.ForstG.Rodungsanmeldung.anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2027, 3, 3⟩ =
      some .erloschen := by decide +kernel

end AustrianLawLean.Alltagsfristen.ForstG
