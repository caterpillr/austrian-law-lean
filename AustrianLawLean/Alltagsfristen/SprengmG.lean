import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SprengmG.Fristen

/-!
# Fristen des Sprengmittelgesetzes 2010 für die Übersicht (§§ 6 und 42)

## Geltungsbeginn

Das SprengmG 2010 gilt seit 1. Jänner 2010; die gebundenen Funktionen geben davor `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: geerbte Sprengmittel, Entziehung der Bewilligung (§ 6 Abs 3, § 42 Abs 2 SprengmG) | `sprengm_erben_frist`, `sprengm_entziehung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.SprengmG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.SprengmG.Fristen (Folge nachTod nachRechtskraft erbfall Erbfall)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf einen Schein oder Überlassung nach dem Eigentumserwerb von Todes wegen (§ 6 Abs 3). -/
  | erben
  /-- Überlassung nach rechtskräftiger Entziehung (§ 42 Abs 2). -/
  | entziehung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .erben => .wochen 4
  | .entziehung => .wochen 4

def beginn : Zeile → Beginn
  | .erben => .eigentumserwerb
  | .entziehung => .rechtskraft

def frei : Zeile → Frei
  | .erben => .offen
  | .entziehung => .offen

/-- Eigentumserwerb am 2. März 2026: der Antrag am 30. März wahrt die Frist, am 31. März ist sicherzustellen. -/
theorem sprengm_erben_frist :
    dauer .erben = .wochen 4 ∧
    nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein = some Folge.gewahrt ∧
    nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) none ⟨2026, 5, 1⟩ .nein = some Folge.sicherstellen ∧
    (erbfall .ja .ja .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
      some .nein := by
  decide +kernel

/-- Rechtskraft am 2. März 2026: die Überlassung am 30. März wahrt die Frist, am 31. März ist sicherzustellen. -/
theorem sprengm_entziehung_frist :
    dauer .entziehung = .wochen 4 ∧
    nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 30⟩, .ja)) ⟨2026, 5, 1⟩ = some Folge.gewahrt ∧
    nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 31⟩, .ja)) ⟨2026, 5, 1⟩ = some Folge.sicherstellen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SprengmG
