import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.NoeGemeindeAbgabentarif.Berechnung

/-!
# Übersicht „Beträge“: NÖ Gemeinde-Verwaltungsabgabentarif

Zeile der Seite `site/beitraege/betraege/NoeGemeindeAbgabentarif.md`. Sie ist der Aufruf einer Funktion des Fachmoduls
(Tarifpost 1, 2026 und 2027).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.NoeGemeindeAbgabentarif

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.NoeGemeindeAbgabentarif (Gebuehr gebuehr)

/-- Der Betrag in Cent; leer, wo keine Zahl gilt. -/
def cent : Gebuehr → List Nat
  | .cent c => [c]
  | _ => []

/-- Gemeindeabgabe für eine auf Antrag erteilte Bewilligung (Tarifpost 1). -/
def bewilligung : Jahr → List Nat
  | .j2026 => cent (gebuehr .j2026 .tp1)
  | .j2027 => cent (gebuehr .j2027 .tp1)

theorem zeileBewilligung : bewilligung .j2026 = [1120] ∧ bewilligung .j2027 = [1160] := by decide

end AustrianLawLean.Betraege.NoeGemeindeAbgabentarif
