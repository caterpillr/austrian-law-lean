import AustrianLawLean.OoeLuftEG.Abnahme

/-!
# Überprüfung einer Heizung vor der Inbetriebnahme in Oberösterreich für die Übersicht (§ 22 Oö. LuftEG 2002)

Der Listenpunkt der Fristen-Seite aus `OoeLuftEG.Abnahme`: vor der ersten Inbetriebnahme, ohne Dauer in Tagen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfung einer Heizung vor der Inbetriebnahme (§ 22 Oö. LuftEG 2002) | `ooelufteg_vor_inbetriebnahme`

namespace AustrianLawLean.Alltagsfristen.OoeLuftEG

open AustrianLawLean.OoeLuftEG.Abnahme

/-- Die erste Inbetriebnahme braucht die Überprüfung, eine elektrische Nebenheizung nicht; ohne Befund keine Inbetriebnahme. -/
theorem ooelufteg_vor_inbetriebnahme :
    ueberpruefungNoetig ⟨2026, 11, 2⟩ ⟨false, false⟩ .erstinbetriebnahme = some .ja ∧
    ueberpruefungNoetig ⟨2026, 11, 2⟩ ⟨false, true⟩ .erstinbetriebnahme = some .nein ∧
    betriebZulaessigNachNachweis ⟨2026, 11, 2⟩ false .keiner = some .nein := by decide

end AustrianLawLean.Alltagsfristen.OoeLuftEG
