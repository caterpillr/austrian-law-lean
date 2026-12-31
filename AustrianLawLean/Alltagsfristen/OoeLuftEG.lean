import AustrianLawLean.OoeLuftEG.Abnahme
import AustrianLawLean.OoeLuftEG.Register

/-!
# Überprüfung einer Heizung vor der Inbetriebnahme in Oberösterreich für die Übersicht (§ 22 Oö. LuftEG 2002)

Der Listenpunkt der Fristen-Seite aus `OoeLuftEG.Abnahme`: vor der ersten Inbetriebnahme, ohne Dauer in Tagen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfung einer Heizung vor der Inbetriebnahme (§ 22 Oö. LuftEG 2002) | `ooelufteg_vor_inbetriebnahme`, `ooelufteg_altanlage_frist`

namespace AustrianLawLean.Alltagsfristen.OoeLuftEG

open AustrianLawLean.OoeLuftEG.Abnahme

/-- Die erste Inbetriebnahme braucht die Überprüfung, eine elektrische Nebenheizung nicht; ohne Befund keine Inbetriebnahme. -/
theorem ooelufteg_vor_inbetriebnahme :
    ueberpruefungNoetig ⟨2026, 11, 2⟩ ⟨false, false⟩ .erstinbetriebnahme = some .ja ∧
    ueberpruefungNoetig ⟨2026, 11, 2⟩ ⟨false, true⟩ .erstinbetriebnahme = some .nein ∧
    betriebZulaessigNachNachweis ⟨2026, 11, 2⟩ false .keiner = some .nein := by decide

/-- § 52 Abs 12: bis 5 MW ist der 31. Dezember 2028 der letzte Tag, über 5 MW war es der 31. Dezember 2023. -/
theorem ooelufteg_altanlage_frist :
    AustrianLawLean.OoeLuftEG.Register.altanlageStichtag 5000 = some ⟨2028, 12, 31⟩ ∧
    AustrianLawLean.OoeLuftEG.Register.altanlageStichtag 5001 = some ⟨2023, 12, 31⟩ ∧
    AustrianLawLean.OoeLuftEG.Register.altanlageStichtag 999 = none ∧
    AustrianLawLean.OoeLuftEG.Register.altanlageRegistrierungRechtzeitig 2000 ⟨2027, 1, 4⟩ false = some .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeLuftEG
