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

/-- **Frage:** Dürfen Sie in Vorarlberg im Garten ein Pflanzenschutzmittel verwenden, das nur für die berufliche Verwendung zugelassen ist?
    **Antwort:** Nein, nicht ohne Ausweis. Wer ein solches Mittel verwendet, gilt als beruflich verwendend (§ 2 Abs 2 lit b) und braucht einen
    Pflanzenschutzmittelausweis oder eine gleichgestellte Bescheinigung (§ 16 Abs 1), außer in der Ausbildung unter Anleitung und Aufsicht
    (lit a) oder bei der Einzelpflanzenbehandlung im Grünland mit handgehaltenen oder tragbaren Geräten unter Anleitung (lit b). Nehmen Sie
    ohne Ausweis ein für den Haus- und Kleingarten zugelassenes Mittel, das zusätzlich die Voraussetzungen des § 15 Abs 4 erfüllt. -/
theorem frage_garten_nur_landwirtschaft :
    Berufsverwender.abs1 ⟨true, false, false, false, false, false, false⟩ = .verboten := rfl

/-- **Frage:** Darf ein Lehrling in Vorarlberg ohne eigenen Pflanzenschutzmittelausweis beruflich spritzen, wenn eine Person mit Ausweis ihn
    anleitet und dabei beaufsichtigt?
    **Antwort:** Ja, was den Ausweis betrifft: Der Ausbildungsfall des § 16 Abs 1 lit a macht den eigenen Ausweis entbehrlich. Ohne
    Anleitung und Aufsicht fehlt diese Ausnahme, und die Verwendung ist verboten, sofern nicht die Ausnahme für die Einzelpflanzenbehandlung im
    Grünland greift (lit b). Das Mittel selbst muss außerdem verwendet werden dürfen (§ 15). -/
theorem frage_lehrling_ausweis :
    Berufsverwender.abs1 ⟨true, false, true, true, false, false, false⟩ = .stehtNichtEntgegen ∧
    Berufsverwender.abs1 ⟨true, false, true, false, false, false, false⟩ = .verboten := by
  decide

/-- **Frage:** Wie hoch kann die Strafe in Vorarlberg sein, wenn Sie ohne Pflanzenschutzmittelausweis beruflich spritzen?
    **Antwort:** Bis zu 30.000 Euro, im Wiederholungsfall bis zu 60.000 Euro (§ 32 Abs 1 lit g und Abs 2). Keine Übertretung ist es, wenn Sie
    eine gleichgestellte Bescheinigung haben oder eine Ausnahme des § 16 Abs 1 lit a oder b vorliegt. Was ein Wiederholungsfall ist, sagt das
    Gesetz nicht; das ist offen. Beantragen Sie den Ausweis, bevor Sie weiter beruflich spritzen. -/
theorem frage_strafe_ausweis :
    hoechstbetrag .g false = 3000000 ∧ hoechstbetrag .g true = 6000000 := by
  decide

/-- **Frage:** Sie wurden in Vorarlberg zweimal wegen Verstößen gegen das Pflanzenschutzrecht bestraft, einmal vor sechs und einmal vor zwei
    Jahren. Gelten Sie noch als verlässlich?
    **Antwort:** Das ist offen: § 16 Abs 4 lit b sagt nicht, ob die fünf Jahre ab der ersten oder ab der zweiten Bestrafung zählen. Ab der
    ersten sind sie vorbei, ab der zweiten nicht. Eine nicht getilgte Verurteilung nach lit a schließt unabhängig davon aus. Gelten Sie als
    nicht verlässlich, hat die Behörde den Ausweis mit Bescheid zu entziehen (§ 16 Abs 10); in dem Verfahren können Sie Ihren Standpunkt
    vorbringen. -/
theorem frage_zwei_bestrafungen :
    Strafregister.unzuverlaessig ⟨false, 2, ⟨2020, 12, 29⟩, ⟨2024, 12, 29⟩, ⟨2026, 12, 29⟩⟩ = some .offen := by
  decide

/-- **Frage:** Ihre Ausbildungsbescheinigung in Kärnten läuft ab. Sie haben drei Jahre vor dem Ablauf einen Fortbildungskurs mit sechs Stunden
    besucht. Verlängert sich die Bescheinigung?
    **Antwort:** Ja, um sechs Jahre, wenn Sie die Teilnahme nachweisen: Der Kurs muss mindestens fünf Stunden dauern und darf nicht mehr als
    vier Jahre vor dem Ablauf absolviert worden sein (§ 6 Abs 9). Entfallen die Voraussetzungen für die Ausstellung, etwa die Verlässlichkeit,
    ist die Bescheinigung zu entziehen (§ 6 Abs 10). Ist sie schon abgelaufen, gibt es die Neuausstellung auf Antrag, wenn der Kurs beim
    Antrag höchstens zwei Jahre zurückliegt (§ 6 Abs 9a). -/
theorem frage_kaernten_verlaengerung :
    verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2027, 6, 1⟩ 6 true = some .ja ∧
    verlaengerungAbs9 ⟨2030, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2030, 7, 1⟩ 6 true = some .offen := by
  decide

/-- **Frage:** Wie hoch kann die Strafe in Kärnten sein, wenn Sie eine Maßnahme nach § 12a nicht oder nicht fristgerecht umsetzen?
    **Antwort:** Bis zu 3.500 Euro, im Wiederholungsfall bis zu 7.000 Euro (§ 13 Abs 1 lit b und Abs 2). Ob ein Wiederholungsfall vorliegt,
    sagt das Gesetz nicht; das ist offen. Halten Sie die Frist der Anordnung ein. -/
theorem frage_kaernten_strafe :
    Tat1.ausgang ⟨.b, .ja, false⟩ = .hoechstens 350000 ∧ Tat1.ausgang ⟨.b, .ja, true⟩ = .hoechstens 700000 := by
  decide

end AustrianLawLean.Fragen.Pflanzenschutz
