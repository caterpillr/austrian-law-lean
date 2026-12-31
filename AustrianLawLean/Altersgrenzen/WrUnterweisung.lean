import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.WrUnterweisung.Helmpflicht

/-!
# Übersicht „Altersgrenzen“: Helmpflicht (WrUnterweisung)

## Geltungsbeginn

Die Zeile gibt nur die heute geltende Regel wieder; Geltungsbeginn und frühere Fassungen siehe
`WrUnterweisung.Helmpflicht`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Helmpflicht (WrUnterweisung) | `wien_helm_kind_wirkt_bis`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.WrUnterweisung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | wienHelmKind
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .wienHelmKind => 15

def beginn : Zeile → Beginn
  | .wienHelmKind => .umGeburtstag

def thema : Zeile → Thema
  | .wienHelmKind => .freizeit

/-- Geboren am 10. März 2012: am 9. März 2027 besteht die Pflicht, am 11. März nicht mehr. -/
theorem wien_helm_kind_wirkt_bis :
    AustrianLawLean.WrUnterweisung.Helmpflicht.helmPflichtErziehungsberechtigte ⟨2012, 3, 10⟩ ⟨2027, 3, 9⟩ ja = ja ∧
    AustrianLawLean.WrUnterweisung.Helmpflicht.helmPflichtErziehungsberechtigte ⟨2012, 3, 10⟩ ⟨2027, 3, 11⟩ ja = nein := by decide

end AustrianLawLean.Altersgrenzen.WrUnterweisung
