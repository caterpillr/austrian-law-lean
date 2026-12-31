import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VbgSpielG.Betrieb

/-!
# Fristen aus dem Vorarlberger Spielapparategesetz für die Übersicht (§ 7 Abs 2)

Die Zeile der Fristen-Seite zum entfernten Spielapparat. Die Frist ist die veröffentlichte, mindestens ein Monat; die Rechnung
kommt aus `VbgSpielG.Betrieb.eigentumAnsLand` und `veroeffentlichungLangGenug`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: entfernten Spielapparat melden (§ 7 Abs 2 Spielapparategesetz) | `vbg_spielg_entfernter_apparat_ein_monat`

namespace AustrianLawLean.Alltagsfristen.VbgSpielG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Entfernter Spielapparat: Meldung des Eigentümers (§ 7 Abs 2). -/
  | entfernterApparat
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entfernterApparat => .monate 1

def beginn : Zeile → Beginn
  | .entfernterApparat => .eintrittEreignis

def frei : Zeile → Frei
  | .entfernterApparat => .offen

/-- Mindestens ein Monat Veröffentlichung; nach deren Ablauf ohne Meldung gehören Apparat und Geld dem Land; fällt das Ende auf
einen Samstag, ist offen, ob es rückt. -/
theorem vbg_spielg_entfernter_apparat_ein_monat :
    dauer .entfernterApparat = .monate 1 ∧
    AustrianLawLean.VbgSpielG.Betrieb.veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧
    AustrianLawLean.VbgSpielG.Betrieb.eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .keine ⟨2026, 4, 3⟩ = .ja ∧
    AustrianLawLean.VbgSpielG.Betrieb.eigentumAnsLand ⟨2026, 4, 2⟩ ⟨2026, 5, 2⟩ .keine ⟨2026, 5, 4⟩ = .offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.VbgSpielG
