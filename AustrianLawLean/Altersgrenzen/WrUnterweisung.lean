import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.WrUnterweisung.Helmpflicht
import AustrianLawLean.WrUnterweisung.Lehrberechtigung

/-!
# Übersicht „Altersgrenzen“: Helmpflicht und Ausbildung (WrUnterweisung)

## Geltungsbeginn

Die Zeilen geben nur die heute geltende Regel wieder; Geltungsbeginn und frühere Fassungen siehe
`WrUnterweisung.Helmpflicht` und `WrUnterweisung.Lehrberechtigung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Helmpflicht und Ausbildung (WrUnterweisung) | `wien_helm_kind_wirkt_bis`, `wien_ausbildung_alter_zeilen`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.WrUnterweisung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | wienHelmKind
  | wienAusbildung16
  | wienDiplom20
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .wienHelmKind => 15
  | .wienAusbildung16 => 16
  | .wienDiplom20 => 20

def beginn : Zeile → Beginn
  | .wienHelmKind => .umGeburtstag
  | .wienAusbildung16 => .geburtstag
  | .wienDiplom20 => .geburtstag

def thema : Zeile → Thema
  | .wienHelmKind => .freizeit
  | .wienAusbildung16 => .schuleAusbildung
  | .wienDiplom20 => .schuleAusbildung

/-- Geboren am 10. März 2012: am 9. März 2027 besteht die Pflicht, am 11. März nicht mehr. -/
theorem wien_helm_kind_wirkt_bis :
    AustrianLawLean.WrUnterweisung.Helmpflicht.helmPflichtErziehungsberechtigte ⟨2012, 3, 10⟩ ⟨2027, 3, 9⟩ ja = ja ∧
    AustrianLawLean.WrUnterweisung.Helmpflicht.helmPflichtErziehungsberechtigte ⟨2012, 3, 10⟩ ⟨2027, 3, 11⟩ ja = nein := by decide

/-- §§ 11, 12 und 15 bis 18: Zulassung ab 16 bzw. 20, Prüfung der Landesausbildungen erst ab 18. -/
theorem wien_ausbildung_alter_zeilen :
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.mindestalterZulassung .landesschilehrer = some (alter .wienAusbildung16) ∧
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.mindestalterPruefung .landesschilehrer = some 18 ∧
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.mindestalterZulassung .diplomSchilehrer = some (alter .wienDiplom20) ∧
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.mindestalterZulassung .diplomSnowboardlehrer = some (alter .wienDiplom20) := by decide

end AustrianLawLean.Altersgrenzen.WrUnterweisung
