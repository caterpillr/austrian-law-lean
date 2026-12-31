import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.EStG.Progressionsermaessigung
import AustrianLawLean.EStG.Aktivitaetsfreibetrag

/-!
# Übersicht „Altersgrenzen“: Einkommensteuer

Zeilen der Seite `site/beitraege/altersgrenzen/EStG.md`, gebunden an `EStG.Progressionsermaessigung` und `EStG.Aktivitaetsfreibetrag`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Einkommensteuer (§ 37 Abs 5 Z 3, § 105a) | `estg_betriebsaufgabe_alter_zeile`, `estg_aktivitaetsfreibetrag_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.EStG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | betriebsaufgabeErmaessigung
  | aktivitaetsfreibetrag
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .betriebsaufgabeErmaessigung => 60
  | .aktivitaetsfreibetrag => 65

def beginn : Zeile → Beginn
  | .betriebsaufgabeErmaessigung => .geburtstag
  | .aktivitaetsfreibetrag => .monatsbeginn

def thema : Zeile → Thema
  | .betriebsaufgabeErmaessigung => .geldPension
  | .aktivitaetsfreibetrag => .geldPension

/-- § 37 Abs 5 Z 3 (Veranlagung 2027): mit 60 Jahren ja, mit 59 nein. -/
theorem estg_betriebsaufgabe_alter_zeile :
    alter .betriebsaufgabeErmaessigung = 60 ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 false false = .ja ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2027 true false .nein 59 false 2027 0 0 0 false false = .nein ∧
    AustrianLawLean.EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2026 true false .nein 60 true 2027 0 0 5500000 false false = .ja := by
  decide

/-- § 105a: Mann, geboren 1962: ab Jänner 2027 (mit 65), nicht im Dezember 2026. -/
theorem estg_aktivitaetsfreibetrag_alter_zeile :
    alter .aktivitaetsfreibetrag = 65 ∧
    AustrianLawLean.APG.Pension.regelalter .maennlich ⟨1962, 1⟩ = 65 * 12 ∧
    AustrianLawLean.EStG.Aktivitaetsfreibetrag.voraussetzungen ⟨.maennlich, ⟨1962, 1⟩, true⟩ .aufschub
      (AustrianLawLean.APG.Pension.datum 2027 1) 0 = true ∧
    AustrianLawLean.EStG.Aktivitaetsfreibetrag.voraussetzungen ⟨.maennlich, ⟨1962, 2⟩, true⟩ .aufschub
      (AustrianLawLean.APG.Pension.datum 2027 1) 0 = false := by
  decide

end AustrianLawLean.Altersgrenzen.EStG
