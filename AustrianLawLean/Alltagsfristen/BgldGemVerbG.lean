import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldGemVerbG.Organe

/-!
# Fristen aus dem Bgld. Gemeindeverbandsgesetz für die Übersicht (§ 22)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Beschwerde gegen Bescheid des Verbandsvorstands (§ 22 Bgld. Gemeindeverbandsgesetz) | `bgld_beschwerde_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.BgldGemVerbG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschwerde gegen einen Bescheid des Verbandsvorstands (§ 22). -/
  | verbandsbeschwerde
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .verbandsbeschwerde => .wochen 4

def beginn : Zeile → Beginn
  | .verbandsbeschwerde => .zustellung

def frei : Zeile → Frei
  | .verbandsbeschwerde => .offen

/-- Vier Wochen ab Zustellung am Donnerstag, 4. März 2027: am 1. April rechtzeitig, am 2. April nicht. -/
theorem bgld_beschwerde_vier_wochen :
    dauer .verbandsbeschwerde = .wochen 4 ∧
    AustrianLawLean.BgldGemVerbG.rechtzeitig (AustrianLawLean.BgldGemVerbG.beschwerdeFrist ⟨2027, 3, 4⟩) ⟨2027, 4, 1⟩ = some .ja ∧
    AustrianLawLean.BgldGemVerbG.rechtzeitig (AustrianLawLean.BgldGemVerbG.beschwerdeFrist ⟨2027, 3, 4⟩) ⟨2027, 4, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldGemVerbG
