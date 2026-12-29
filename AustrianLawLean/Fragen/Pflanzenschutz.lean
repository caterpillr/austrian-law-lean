import AustrianLawLean.VlbgPflSchG.Bewilligung
import AustrianLawLean.VlbgPflSchG.Strafen
import AustrianLawLean.KrntLPMG.Ausbildung
import AustrianLawLean.KrntLPMG.Strafen

/-!
# Fragen: Pflanzenschutz in Vorarlberg und Kärnten

Beispielfragen an die Module `VlbgPflSchG.Bewilligung` und `VlbgPflSchG.Strafen` (Vorarlberger Pflanzenschutzgesetz,
Gesetzesnummer 20001630, Fassung vom 1. April 2021 an) sowie `KrntLPMG.Ausbildung` und `KrntLPMG.Strafen` (Kärntner
Landes-Pflanzenschutzmittelgesetz, Gesetzesnummer 10000134, Fassung seit 18. Oktober 2019). Die Antworten gelten im Modell, mit den Annahmen der Module
(Zählweise der Jahresfristen, Wiederholungsfall als Eingabe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pflanzenschutz

open AustrianLawLean.VlbgPflSchG.Bewilligung AustrianLawLean.VlbgPflSchG.Strafen
open AustrianLawLean.KrntLPMG.Ausbildung AustrianLawLean.KrntLPMG.Strafen
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Darf ich in Vorarlberg im Garten ein Pflanzenschutzmittel verwenden, das nur für die berufliche Verwendung zugelassen ist?
    **Antwort:** Nein, nicht ohne Ausweis. Wer es verwendet, gilt als beruflich Verwendender (§ 2 Abs 2 lit b). Dann braucht er einen
    Pflanzenschutzmittelausweis (§ 16 Abs 1) oder eine gleichgestellte Bescheinigung, außer er handelt als Auszubildender unter Anleitung
    (§ 16 Abs 1 lit a und b); § 15 Abs 4 greift für ihn nicht. -/
theorem frage_garten_nur_landwirtschaft :
    Berufsverwender.abs1 ⟨true, false, false, false, false, false, false⟩ = .verboten := rfl

/-- **Frage:** Darf ein Lehrling in Vorarlberg ohne eigenen Pflanzenschutzmittelausweis beruflich spritzen, wenn ein ausgewiesener
    Ausbildner ihn anleitet und dabei beaufsichtigt?
    **Antwort:** Ja, was den Ausweis betrifft: Der Ausbildungsfall des § 16 Abs 1 lit a macht den eigenen Ausweis entbehrlich.
    Ohne diese Anleitung und Aufsicht fehlt die Ausnahme, und die Verwendung ist verboten. -/
theorem frage_lehrling_ausweis :
    Berufsverwender.abs1 ⟨true, false, true, true, false, false, false⟩ = .stehtNichtEntgegen ∧
    Berufsverwender.abs1 ⟨true, false, true, false, false, false, false⟩ = .verboten := by
  decide

/-- **Frage:** Wie hoch kann die Strafe in Vorarlberg sein, wenn jemand ohne Pflanzenschutzmittelausweis beruflich spritzt?
    **Antwort:** Ja, Sie können bestraft werden: bis zu 30.000 Euro (§ 32 Abs 1 lit g und Abs 2). Im Wiederholungsfall bis zu 60.000 Euro. Was ein Wiederholungsfall
    ist, sagt das Gesetz nicht; ob er vorliegt, ist offen. -/
theorem frage_strafe_ausweis :
    hoechstbetrag .g false = 3000000 ∧ hoechstbetrag .g true = 6000000 := by
  decide

/-- **Frage:** Ich wurde in Vorarlberg zweimal wegen Verstößen gegen das Pflanzenschutzrecht bestraft: die erste Strafe liegt
    sechs Jahre zurück, die zweite zwei Jahre. Verliere ich meinen Ausweis?
    **Antwort:** Offen. Ob die Frist von fünf Jahren ab der ersten oder ab der zweiten Bestrafung läuft, sagt § 16 Abs 4
    lit b nicht. Ab der ersten ist sie vorbei, ab der zweiten nicht. Eine Verurteilung durch ein Gericht wäre davon unabhängig. -/
theorem frage_zwei_bestrafungen :
    Strafregister.unzuverlaessig ⟨false, 2, ⟨2020, 12, 29⟩, ⟨2024, 12, 29⟩, ⟨2026, 12, 29⟩⟩ = some .offen := by
  decide

/-- **Frage:** Meine Ausbildungsbescheinigung in Kärnten läuft ab. Ich habe vor dem Ablauf einen Fortbildungskurs mit sechs Stunden besucht,
    der drei Jahre davor lag. Verlängert sich die Bescheinigung?
    **Antwort:** Ja, wenn Sie die Teilnahme nachweisen: Nach § 6 Abs 9 verlängert sie sich um sechs Jahre, wenn der Kurs mindestens fünf
    Stunden dauert und nicht mehr als vier Jahre vor dem Ablauf absolviert wurde. Entfallen die Voraussetzungen für die Ausstellung, etwa die
    Verlässlichkeit, ist die Bescheinigung nach § 6 Abs 10 zu entziehen. -/
theorem frage_kaernten_verlaengerung :
    verlaengerungAbs9 ⟨2030, 6, 1⟩ ⟨2027, 6, 1⟩ 6 = .ja ∧ verlaengerungAbs9 ⟨2030, 6, 1⟩ ⟨2030, 7, 1⟩ 6 = .offen := by
  decide

/-- **Frage:** Wie hoch kann die Strafe in Kärnten sein, wenn ich Pflanzenschutzmittel verwende und dabei eine Maßnahme nach § 12a nicht
    oder zu spät umsetze?
    **Antwort:** Ja, Sie können bestraft werden: bis zu 3.500 Euro, im Wiederholungsfall bis zu 7.000 Euro (§ 13 Abs 1 lit b und Abs 2). Ob ein Wiederholungsfall vorliegt,
    sagt das Gesetz nicht; das ist offen. -/
theorem frage_kaernten_strafe :
    Tat1.ausgang ⟨.b, .ja, false⟩ = .hoechstens 350000 ∧ Tat1.ausgang ⟨.b, .ja, true⟩ = .hoechstens 700000 := by
  decide

end AustrianLawLean.Fragen.Pflanzenschutz
