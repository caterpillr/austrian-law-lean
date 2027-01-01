import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BSVG.UvTod

/-!
# Übersicht „Altersgrenzen“: BSVG, Paket 8

Zeile der Seite `site/beitraege/altersgrenzen/BSVG-8.md`: Waisenrente der Unfallversicherung nach 18 nur auf besonderen Antrag
(§ 149r Abs 1 BSVG), gebunden an `BSVG.UvTod.waisenrente`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Waisenrente der Unfallversicherung der Bauern nach 18 nur auf Antrag (§ 149r BSVG) | `bsvg8_waisenrente_antrag`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BSVG8

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.Grundlagen.Wertung.Wertung

inductive Zeile where
  | bsvgWaisenrenteAntrag
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bsvgWaisenrenteAntrag => 18

def beginn : Zeile → Beginn
  | .bsvgWaisenrenteAntrag => .geburtstag

def thema : Zeile → Thema
  | .bsvgWaisenrenteAntrag => .geldPension

/-- § 149r Abs 1: Ein lernendes Kind mit 20 bekommt die Waisenrente nur mit Antrag. -/
theorem bsvg8_waisenrente_antrag :
    alter .bsvgWaisenrenteAntrag = 18 ∧
    BSVG.UvTod.waisenrente ja .eigenesOderWahlkind ja ja ja (ASVG.Kindeseigenschaft.lernend 20) nein false = nein ∧
    BSVG.UvTod.waisenrente ja .eigenesOderWahlkind ja ja ja (ASVG.Kindeseigenschaft.lernend 20) nein true = ja := by decide

end AustrianLawLean.Altersgrenzen.BSVG8
