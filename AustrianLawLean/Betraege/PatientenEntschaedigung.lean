import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.NOePPAG.Entschaedigung
import AustrianLawLean.VlbgPKSG.Entschaedigung
import AustrianLawLean.BgldPatAnwG.Entschaedigung

/-!
# Höchstbeträge der Patientenentschädigung für die Übersicht (Niederösterreich, Vorarlberg, Burgenland)

Die Zeilen der Beträge-Seite, gebunden an die Funktionen der drei Module.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Grenzen der Patientenentschädigung in Niederösterreich, Vorarlberg und im Burgenland | `zeileEntschaedigungNoe`, `betraege_entschaedigung_grenzen`

namespace AustrianLawLean.Betraege.PatientenEntschaedigung

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 11 Abs 3 NÖ PPAG, Höchstbetrag in Cent. -/
def noeGrenze : Jahr → List Nat
  | .j2026 => [NOePPAG.Entschaedigung.hoechstbetragCent]
  | .j2027 => [NOePPAG.Entschaedigung.hoechstbetragCent]

/-- § 5a Abs 2 Vlbg PKSG, die beiden Grenzen in Cent. -/
def vlbgGrenzen : Jahr → List Nat
  | .j2026 => [500000, 4500000]
  | .j2027 => [500000, 4500000]

/-- § 6g Abs 2 Bgld PatAnwG, Höchstbetrag in Cent. -/
def bgldGrenze : Jahr → List Nat
  | .j2026 => [BgldPatAnwG.Entschaedigung.hoechstbetragCent]
  | .j2027 => [BgldPatAnwG.Entschaedigung.hoechstbetragCent]

theorem zeileEntschaedigungNoe : noeGrenze .j2026 = [3000000] ∧ noeGrenze .j2027 = [3000000] := by decide
theorem zeileEntschaedigungVlbg : vlbgGrenzen .j2026 = [500000, 4500000] ∧ vlbgGrenzen .j2027 = [500000, 4500000] := by decide
theorem zeileEntschaedigungBgld : bgldGrenze .j2026 = [2500000] ∧ bgldGrenze .j2027 = [2500000] := by decide

/-- Die Grenzen an den Funktionen: bis zum Betrag der Zeile ja, einen Cent darüber nicht mehr ohne Weiteres. -/
theorem betraege_entschaedigung_grenzen :
    NOePPAG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ 3000000 .nein = .ja ∧
    NOePPAG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ 3000001 .nein = .nein ∧
    VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 500000 .nein = .ja ∧
    VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 500001 .nein = .nein ∧
    VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 4500000 .ja = .offen ∧
    VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 4500001 .ja = .nein ∧
    BgldPatAnwG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 2500000 .nein = .ja ∧
    BgldPatAnwG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 2500001 .nein = .nein := by
  decide +kernel

end AustrianLawLean.Betraege.PatientenEntschaedigung
