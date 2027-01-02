import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AMG.Zulassung
import AustrianLawLean.AMG.Bestand
import AustrianLawLean.AMG.Qualitaetsmaengel
import AustrianLawLean.AVG.Fristen

/-!
# Fristen aus dem Arzneimittelgesetz für die Übersicht (§§ 20, 21, 75q AMG)

Die Zeile der Fristen-Seite zum Antrag auf Verlängerung einer Zulassung oder Registrierung: spätestens neun Monate vor Ablauf der fünf Jahre (`AMG.Zulassung.verlaengerungsantragRechtzeitig`), und zur Meldung der Einstellung des Inverkehrbringens: spätestens vier Monate vorher (`AMG.Bestand.einstellungMeldungRechtzeitig`), und zur Meldung eines Qualitätsmangels: spätestens 15 Tage nach Bekanntwerden
(`AMG.Qualitaetsmaengel.meldungRechtzeitig`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verlängerungsantrag für Zulassung oder Registrierung eines Arzneimittels, neun Monate vor Ablauf der fünf Jahre (§ 20 AMG), und Meldung der Einstellung des Inverkehrbringens vier Monate vorher (§ 21 Abs 2), Meldung eines Qualitätsmangels binnen 15 Tagen (§ 75q Abs 3) | `amg_verlaengerung_neun_monate`, `amg_einstellung_vier_monate`, `amg_qualitaetsmangel_fuenfzehn_tage`

namespace AustrianLawLean.Alltagsfristen.AMG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verlängerungsantrag (§ 20 Abs 2). -/
  | arzneimittelVerlaengerung
  /-- Meldung der Einstellung (§ 21 Abs 2). -/
  | arzneimittelEinstellung
  /-- Meldung eines Qualitätsmangels (§ 75q Abs 3 und 5). -/
  | arzneimittelQualitaetsmangel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .arzneimittelVerlaengerung => .monate 9
  | .arzneimittelEinstellung => .monate 4
  | .arzneimittelQualitaetsmangel => .tage 15

def beginn : Zeile → Beginn
  | .arzneimittelVerlaengerung => .ablaufBefristung
  | .arzneimittelEinstellung => .rueckwaertsGewollterBeginn
  | .arzneimittelQualitaetsmangel => .bekanntwerden

def frei : Zeile → Frei
  | .arzneimittelVerlaengerung | .arzneimittelEinstellung | .arzneimittelQualitaetsmangel => .offen

/-- Rechtskraft 10. März 2027, die fünf Jahre enden am 10. März 2032: am 10. Juni 2031 rechtzeitig, danach nicht mehr (der 10. Juni 2031 ist ein Dienstag). -/
theorem amg_verlaengerung_neun_monate :
    dauer .arzneimittelVerlaengerung = .monate 9 ∧
    AustrianLawLean.AMG.Zulassung.verlaengerungsantragRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 3, 10⟩ ⟨2031, 6, 10⟩ false = .ja ∧
    AustrianLawLean.AMG.Zulassung.verlaengerungsantragRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 3, 10⟩ ⟨2031, 6, 11⟩ false = .nein := by decide +kernel

/-- Einstellung am 30. Juni 2027: eine Meldung am 26. Februar 2027 ist rechtzeitig, eine am 5. März 2027 ohne besondere Umstände nicht mehr. -/
theorem amg_einstellung_vier_monate :
    dauer .arzneimittelEinstellung = .monate 4 ∧
    AustrianLawLean.AMG.Bestand.einstellungMeldungRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 2, 26⟩ ⟨2027, 6, 30⟩ .nein false = .ja ∧
    AustrianLawLean.AMG.Bestand.einstellungMeldungRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 ⟨2027, 3, 5⟩ ⟨2027, 6, 30⟩ .nein false = .nein := by decide +kernel

/-- Bekanntwerden am 1. März 2027: Der 16. März ist der letzte Tag, aber nur rechtzeitig, wenn die Meldung noch unverzüglich war (`offen`); am 17. März ist sie verspätet. -/
theorem amg_qualitaetsmangel_fuenfzehn_tage :
    dauer .arzneimittelQualitaetsmangel = .tage 15 ∧
    AustrianLawLean.AMG.Qualitaetsmaengel.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ false = .offen ∧
    AustrianLawLean.AMG.Qualitaetsmaengel.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ false = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.AMG
