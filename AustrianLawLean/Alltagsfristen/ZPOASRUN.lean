import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ZPO.AntiSlappUrteil

/-!
# Fristen aus der Anti-SLAPP-Novelle für die Übersicht (§ 422 ZPO)

Die Zeile der Fristen-Seite zum Antrag auf Urteilsveröffentlichung. Dauer und Ende kommen aus `ZPO.AntiSlappUrteil.veroeffentlichungsantragEnde`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Urteilsveröffentlichung vier Wochen nach Rechtskraft (§ 422 ZPO) | `zpo_veroeffentlichung_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.ZPOASRUN

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Veröffentlichung des Urteils (§ 422 Abs 2). -/
  | urteilsveroeffentlichung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urteilsveroeffentlichung => .wochen 4

def beginn : Zeile → Beginn
  | .urteilsveroeffentlichung => .rechtskraft

def frei : Zeile → Frei
  | .urteilsveroeffentlichung => .ohneHeiligabend

/-- Vier Wochen nach der Rechtskraft; fällt das Ende auf einen Samstag, ist der nächste Werktag der letzte, der 24. Dezember zählt. -/
theorem zpo_veroeffentlichung_vier_wochen :
    dauer .urteilsveroeffentlichung = .wochen 4 ∧
    AustrianLawLean.ZPO.AntiSlappUrteil.veroeffentlichungsantragEnde kalender2026 (tagNr 2027 1 4) = tagNr 2027 2 1 ∧
    AustrianLawLean.ZPO.AntiSlappUrteil.veroeffentlichungsantragEnde kalender2026 (tagNr 2026 12 5) = tagNr 2027 1 4 ∧
    AustrianLawLean.ZPO.AntiSlappUrteil.veroeffentlichungsantragEnde kalender2026 (tagNr 2027 11 26) = tagNr 2027 12 24 := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ZPOASRUN
