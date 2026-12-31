import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.DienstgeberRegress334

/-!
# Frist aus dem ASVG für die Übersicht (§ 337 Abs 1 ASVG)

Die Zeile der Fristen-Seite zum Regress der Sozialversicherung gegen den Dienstgeber. Dauer und Stichtage kommen aus
`ASVG.DienstgeberRegress334`. Ob das Ende auf einen Werktag rückt, sagt die Bestimmung nicht; die Zeile lässt es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Regress der Sozialversicherung gegen den Dienstgeber verjährt in drei Jahren (§ 337 Abs 1 ASVG) | `asvg_regress_dienstgeber_uebersicht`

namespace AustrianLawLean.Alltagsfristen.ASVG13

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Anspruch gegen den Dienstgeber nach § 334 (§ 337 Abs 1). -/
  | regressDienstgeber
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .regressDienstgeber => .jahre 3

def beginn : Zeile → Beginn
  | .regressDienstgeber => .eintrittEreignis

def frei : Zeile → Frei
  | .regressDienstgeber => .offen

/-- Drei Jahre nach der Rechtskraft: am dritten Jahrestag rechtzeitig, am Tag danach nicht; ohne Feststellung läuft nichts. -/
theorem asvg_regress_dienstgeber_uebersicht :
    dauer .regressDienstgeber = .jahre 3 ∧
    AustrianLawLean.ASVG.DienstgeberRegress334.rechtzeitig337 (some ⟨2026, 3, 2⟩) ⟨2029, 3, 2⟩ = some ja ∧
    AustrianLawLean.ASVG.DienstgeberRegress334.rechtzeitig337 (some ⟨2026, 3, 2⟩) ⟨2029, 3, 3⟩ = some nein ∧
    AustrianLawLean.ASVG.DienstgeberRegress334.rechtzeitig337 none ⟨2029, 3, 3⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG13
