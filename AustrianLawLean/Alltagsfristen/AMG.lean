import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AMG.Zulassung
import AustrianLawLean.AVG.Fristen

/-!
# Fristen aus dem Arzneimittelgesetz für die Übersicht (§ 20 AMG)

Die Zeile der Fristen-Seite zum Antrag auf Verlängerung einer Zulassung oder Registrierung: spätestens neun Monate vor Ablauf der fünf Jahre (`AMG.Zulassung.verlaengerungsantragRechtzeitig`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verlängerungsantrag für Zulassung oder Registrierung eines Arzneimittels, neun Monate vor Ablauf der fünf Jahre (§ 20 AMG) | `amg_verlaengerung_neun_monate`

namespace AustrianLawLean.Alltagsfristen.AMG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeile dieses Gesetzes. -/
inductive Zeile where
  /-- Verlängerungsantrag (§ 20 Abs 2). -/
  | arzneimittelVerlaengerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .arzneimittelVerlaengerung => .monate 9

def beginn : Zeile → Beginn
  | .arzneimittelVerlaengerung => .ablaufBefristung

def frei : Zeile → Frei
  | .arzneimittelVerlaengerung => .offen

/-- Rechtskraft 10. März 2027, die fünf Jahre enden am 10. März 2032: am 10. Juni 2031 rechtzeitig, danach nicht mehr (der 10. Juni 2031 ist ein Dienstag). -/
theorem amg_verlaengerung_neun_monate :
    dauer .arzneimittelVerlaengerung = .monate 9 ∧
    AustrianLawLean.AMG.Zulassung.verlaengerungsantragRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 3, 10⟩ ⟨2031, 6, 10⟩ false = .ja ∧
    AustrianLawLean.AMG.Zulassung.verlaengerungsantragRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 3, 10⟩ ⟨2031, 6, 11⟩ false = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.AMG
