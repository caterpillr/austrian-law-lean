import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.KKAO.Aufenthaltskostenbeitrag

/-!
# Spitalsbeitrag in Kärnten für die Übersicht der Beträge (§ 57 K-KAO)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Aufenthaltskostenbeitrag im Spital in Kärnten (§ 57 K-KAO) | `zeileSpitalKaernten`

namespace AustrianLawLean.Betraege.KKAO

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.KKAO.Aufenthaltskostenbeitrag

/-- § 57 Abs 1: der kundgemachte Betrag je Verpflegstag in Cent. -/
def spitalKaernten : Jahr → List Nat
  | .j2026 => (satzKundgemacht 2026).toList
  | .j2027 => (satzKundgemacht 2027).toList

theorem zeileSpitalKaernten : spitalKaernten .j2026 = [1110] ∧ spitalKaernten .j2027 = [1150] := by decide

end AustrianLawLean.Betraege.KKAO
