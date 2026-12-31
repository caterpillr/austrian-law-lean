import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.ASVG.Pensionsbonus299a

/-!
# Beträge zum Ausgleichszulagen- und Pensionsbonus für die Übersicht (§ 299a ASVG)

Die Zeilen der Beträge-Seite, aus `ASVG.Pensionsbonus299a.betraege`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Bonusgrenzen und Höchstbeträge 2026 und 2027 (§ 299a ASVG) | `zeileBonusGrenze`, `zeileBonusHoechstens`

namespace AustrianLawLean.Betraege.ASVG11

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG

/-- Die Beträge des Jahres. -/
def jahreszahl : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Die Einkommensgrenzen (30 Jahre, 40 Jahre, Paare), in Cent. -/
def bonusGrenze (j : Jahr) : List Nat :=
  (Pensionsbonus299a.betraege (jahreszahl j)).elim [] (fun b => [b.grenze30, b.grenze40, b.grenzePaar])

/-- Die Höchstbeträge (30 Jahre, 40 Jahre, Paare), in Cent. -/
def bonusHoechstens (j : Jahr) : List Nat :=
  (Pensionsbonus299a.betraege (jahreszahl j)).elim [] (fun b => [b.hoechst30, b.hoechst40, b.hoechstPaar])

theorem zeileBonusGrenze : bonusGrenze .j2026 = [142363, 170076, 229569] ∧ bonusGrenze .j2027 = [146563, 175093, 236341] := by decide

theorem zeileBonusHoechstens : bonusHoechstens .j2026 = [19369, 49399, 49346] ∧ bonusHoechstens .j2027 = [19940, 50856, 50802] := by decide

end AustrianLawLean.Betraege.ASVG11
