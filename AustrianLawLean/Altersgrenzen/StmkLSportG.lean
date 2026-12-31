import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.StmkLSportG.Helmpflicht

/-!
# Übersicht „Altersgrenzen“: Helmpflicht (StmkLSportG)

## Geltungsbeginn

Die Zeile gibt nur die heute geltende Regel wieder; Geltungsbeginn und frühere Fassungen siehe
`StmkLSportG.Helmpflicht`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Helmpflicht (StmkLSportG) | `stmk_helm_kind_wirkt_bis`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.StmkLSportG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | stmkHelmKind
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .stmkHelmKind => 15

def beginn : Zeile → Beginn
  | .stmkHelmKind => .umGeburtstag

def thema : Zeile → Thema
  | .stmkHelmKind => .freizeit

/-- Geboren am 10. März 2012: am 9. März 2027 besteht die Pflicht, am 11. März nicht mehr. -/
theorem stmk_helm_kind_wirkt_bis :
    AustrianLawLean.StmkLSportG.Helmpflicht.helmPflichtKind ⟨2012, 3, 10⟩ ⟨2027, 3, 9⟩ ja ja = ja ∧
    AustrianLawLean.StmkLSportG.Helmpflicht.helmPflichtKind ⟨2012, 3, 10⟩ ⟨2027, 3, 11⟩ ja ja = nein := by decide

end AustrianLawLean.Altersgrenzen.StmkLSportG
