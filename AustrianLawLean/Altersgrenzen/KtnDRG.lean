import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.KtnDRG.Freistellungen

/-!
# Übersicht „Altersgrenzen“: Pflegefreistellung der Kärntner Landesbeamten (§ 80 K-DRG 1994)

Zeile der Seite `site/beitraege/altersgrenzen/KtnDRG.md`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Altersgrenzen: Kärnten, Pflegefreistellung bis zum 12. Geburtstag (§ 80 K-DRG) | `ktn_drg_pflege_bis_12`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.KtnDRG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | pflegefreistellungKind
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .pflegefreistellungKind => 12

def beginn : Zeile → Beginn
  | .pflegefreistellungKind => .geburtstag

def thema : Zeile → Thema
  | .pflegefreistellungKind => .arbeit

/-- § 80 Abs 1 lit c und Abs 2a: vor dem 12. Geburtstag ja; am 12. Geburtstag die Spitalsbegleitung offen, die zweite Woche
    bis zum 13. offen und danach nein. -/
theorem ktn_drg_pflege_bis_12 :
    AustrianLawLean.KtnDRG.Freistellungen.begleitungAlter ⟨2016, 5, 10⟩ ⟨2016 + alter .pflegefreistellungKind, 5, 9⟩ = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.begleitungAlter ⟨2016, 5, 10⟩ ⟨2016 + alter .pflegefreistellungKind, 5, 11⟩ = .nein ∧
    AustrianLawLean.KtnDRG.Freistellungen.alterZweiteWoche ⟨2016, 5, 10⟩ ⟨2028, 5, 9⟩ = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.alterZweiteWoche ⟨2016, 5, 10⟩ ⟨2029, 5, 10⟩ = .nein := by decide +kernel

end AustrianLawLean.Altersgrenzen.KtnDRG
