import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BDG.Laufbahn
import AustrianLawLean.BDG.Ruhestand

/-!
# Übersicht „Altersgrenzen“: BDG 1979

Zeilen der Seite `site/beitraege/altersgrenzen/BDG-1.md`, gebunden an `BDG.Laufbahn` und `BDG.Ruhestand`. Für
Beamtinnen und Beamte des Bundes.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wiederaufnahme vor 60 (§ 16 Abs 2 BDG), Schwerarbeitspension ab 60 (§ 15b Abs 1 BDG) | `bdg_wiederaufnahme_alter_zeile`, `bdg_schwerarbeit_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BDG1

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | wiederaufnahme
  | schwerarbeit
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .wiederaufnahme => 60
  | .schwerarbeit => 60

def beginn : Zeile → Beginn
  | .wiederaufnahme => .umGeburtstag
  | .schwerarbeit => .monatsende

def thema : Zeile → Thema
  | .wiederaufnahme => .arbeit
  | .schwerarbeit => .geldPension

/-- § 16 Abs 2: am Tag vor dem 60. Geburtstag zulässig, am Geburtstag nicht. -/
theorem bdg_wiederaufnahme_alter_zeile :
    alter .wiederaufnahme = 60 ∧
    AustrianLawLean.BDG.Laufbahn.wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ false false .ja .ja = .ja ∧
    AustrianLawLean.BDG.Laufbahn.wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 10⟩ false false .ja .ja = .nein := by decide

/-- § 15b Abs 1 Satz 2: frühestens mit Ablauf des Monats, in dem das 60. Lebensjahr vollendet wird (Geburt 10. Mai 1967:
    Mai 2027). -/
theorem bdg_schwerarbeit_alter_zeile :
    alter .schwerarbeit = 60 ∧
    AustrianLawLean.BDG.Ruhestand.fruehestensMonat ⟨1967, 5, 10⟩ (alter .schwerarbeit) =
      AustrianLawLean.BDG.Ruhestand.monatsindex ⟨2027, 5, 1⟩ := by decide

end AustrianLawLean.Altersgrenzen.BDG1
