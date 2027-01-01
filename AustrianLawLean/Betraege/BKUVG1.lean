import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.BKUVG.FreiwilligeVersicherung

/-!
# Übersicht „Beträge“: B-KUVG, Paket 1

Zeilen der Seite `site/beitraege/betraege/BKUVG-1.md`: Selbstversicherungsbeitrag (§ 20 Abs 3 B-KUVG) und Mindestbeitragsgrundlage der
herabgesetzten Weiterversicherung (§ 22c Abs 2 B-KUVG).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BKUVG1

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Monatlicher Selbstversicherungsbeitrag in Cent (§ 20 Abs 3). -/
def selbstversicherungBeitragBkuvg : Jahr → List Nat
  | .j2026 => [2365]
  | .j2027 => [2474]

/-- Mindestbeitragsgrundlage der herabgesetzten Weiterversicherung je Monat in Cent (30 mal der tägliche Mindestbetrag). -/
def weiterMindestgrundlageBkuvg : Jahr → List Nat
  | .j2026 => [108420]
  | .j2027 => [113400]

theorem zeileSelbstversicherungBeitragBkuvg : selbstversicherungBeitragBkuvg .j2026 = [2365] ∧ selbstversicherungBeitragBkuvg .j2027 = [2474] := by decide

theorem zeileWeiterMindestgrundlageBkuvg : weiterMindestgrundlageBkuvg .j2026 = [108420] ∧ weiterMindestgrundlageBkuvg .j2027 = [113400] := by decide

/-- Die Zeilenwerte sind die der Funktionen. -/
theorem zeilen_wie_modell :
    selbstversicherungBeitragBkuvg .j2026 = [BKUVG.Beitraege.selbstversicherung2026] ∧
    selbstversicherungBeitragBkuvg .j2027 = [BKUVG.Beitraege.selbstversicherung2027] ∧
    BKUVG.FreiwilligeVersicherung.weiterGrundlage 2026 (some 0) .ja = some 108420 ∧
    BKUVG.FreiwilligeVersicherung.weiterGrundlage 2027 (some 0) .ja = some 113400 := by decide

end AustrianLawLean.Betraege.BKUVG1
