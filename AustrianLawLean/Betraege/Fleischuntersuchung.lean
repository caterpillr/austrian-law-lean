import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.StmkFleischUGV.Gebuehren
import AustrianLawLean.KrntFleischUG.Tarif

/-!
# Übersicht „Beträge“: Fleischuntersuchungsgebühren (Steiermark, Kärnten)

Zeilen der Seite `site/beitraege/betraege/Fleischuntersuchung.md`, Stand 31. Dezember 2026. Für Kärnten wurde keine Verordnung mit
Beträgen ab 1. Jänner 2027 gefunden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Fleischuntersuchungsgebühren Steiermark und Kärnten | `zeileStmkPauschale`, `zeileKtnBasis`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.Fleischuntersuchung

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.StmkFleischUGV.Gebuehren (saetze2026 saetze2027)

/-- Steiermark: Pauschale für die erste Einheit und jede Folgeeinheit, in Cent. -/
def stmkPauschale : Jahr → List Nat
  | .j2026 => [saetze2026.erste, saetze2026.folge]
  | .j2027 => [saetze2027.erste, saetze2027.folge]

/-- Kärnten: Basisgebühr samt Ausgleichskassenzuschlag je Schlachtvorgang, in Cent; 2027 nicht kundgemacht gefunden. -/
def ktnBasis : Jahr → List Nat
  | .j2026 => [AustrianLawLean.KrntFleischUG.Tarif.gebuehr .basis]
  | .j2027 => []

theorem zeileStmkPauschale : stmkPauschale .j2026 = [3760, 1420] ∧ stmkPauschale .j2027 = [3880, 1470] := by decide

theorem zeileKtnBasis : ktnBasis .j2026 = [1397] ∧ ktnBasis .j2027 = [] := by decide

end AustrianLawLean.Betraege.Fleischuntersuchung
