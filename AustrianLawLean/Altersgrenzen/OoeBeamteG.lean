import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.OoeBeamteG.Teilzeit

/-!
# Altersgrenze für die Übersicht: Teilzeit fürs Kind bis zum 8. Geburtstag (§ 67 Abs 2 Oö. LBG)

## Geltungsbeginn

Die Zeile beschreibt die geltende Fassung; siehe `AustrianLawLean.OoeBeamteG.Teilzeit`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Teilzeit fürs Kind bis zum 8. Geburtstag (§ 67 Abs 2 Oö. LBG) | `oolbg_teilzeit_bis_8`

namespace AustrianLawLean.Altersgrenzen.OoeBeamteG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | teilzeitKind
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .teilzeitKind => 8

def beginn : Zeile → Beginn
  | .teilzeitKind => .umGeburtstag

def thema : Zeile → Thema
  | .teilzeitKind => .arbeit

/-- § 67 Abs 2: Geburt am 1. März 2027, der letzte Tag vor dem 8. Geburtstag zählt, der Geburtstag bleibt ohne bekannten Schuleintritt offen. -/
theorem oolbg_teilzeit_bis_8 :
    alter .teilzeitKind = 8 ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.zeitlich ⟨2027, 3, 1⟩ ⟨2035, 2, 28⟩ none = .ja ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.zeitlich ⟨2027, 3, 1⟩ ⟨2035, 3, 1⟩ none = .offen := by
  decide +kernel

/-- Erster Tag der Fassung, die die Zeile beschreibt. -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2022, 8, 1⟩

/-- Vorher lag die Grenze beim siebenten Lebensjahr. -/
theorem oolbg_teilzeit_vorher :
    giltAb = ⟨2022, 8, 1⟩ ∧ AustrianLawLean.OoeBeamteG.Teilzeit.altersgrenzeJahre ⟨2022, 7, 31⟩ = some 7 := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.OoeBeamteG
