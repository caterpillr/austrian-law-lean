import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.LWAG.Zuwendungen

/-!
# Altersgrenzen der Übersicht aus dem LWA-G

§ 3c: Zuwendung für Kinder ab 6 bis vor dem 18. Geburtstag; mit Maßnahme am Übergang in den Beruf unter 24. Die Prüfung steht in
`LWAG.Zuwendungen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Zuwendung je Kind ab 6 bis vor 18 (§ 3c LWA-G) | `lwag_alter_zuwendung`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.LWAG

open AustrianLawLean.LWAG.Zuwendungen
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

/-- Die Zeilen des Beitrags. -/
inductive Zeile where
  | lwagZuwendungAbSechs
  | lwagZuwendungEnde
  deriving DecidableEq

/-- Das Alter, mit dem sich etwas ändert. -/
def alter : Zeile → Nat
  | .lwagZuwendungAbSechs => 6
  | .lwagZuwendungEnde => 18

/-- Wann die Änderung eintritt. -/
def beginn : Zeile → Beginn
  | .lwagZuwendungAbSechs | .lwagZuwendungEnde => .geburtstag

/-- Das Lebensthema. -/
def thema : Zeile → Thema
  | .lwagZuwendungAbSechs | .lwagZuwendungEnde => .geldPension

theorem lwag_alter_zuwendung :
    pruefen3c { muster with alter := alter .lwagZuwendungAbSechs - 1 } = .keineZuwendung ∧
    pruefen3c { muster with alter := alter .lwagZuwendungAbSechs } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := alter .lwagZuwendungEnde - 1 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := alter .lwagZuwendungEnde } = .keineZuwendung := by
  decide

end AustrianLawLean.Altersgrenzen.LWAG
