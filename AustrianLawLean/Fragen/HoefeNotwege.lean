import AustrianLawLean.NWG.Notweg

/-!
# Fragen: Notweg und Frist für die Entschädigung

Beispielfragen an das Modul `NWG.Notweg` (Notwegegesetz, Gesetzesnummer 10001701), Fassung am 28. Dezember 2026. Die Antworten gelten im Modell; sie sind keine Auskunft über
einen konkreten Fall. Die Wertungen (überwiegender Vorteil, besondere Härte, Sorglosigkeit) sind im Beispiel gesetzt und im Antwortsatz genannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HoefeNotwege

open AustrianLawLean.NWG.Notweg
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Grundstück in Österreich hat keine Zufahrt zur Straße. Können Sie über das Grundstück Ihres Nachbarn einen Notweg
verlangen?
**Antwort:** Ja, das ist möglich, wenn der Vorteil des Weges die Nachteile überwiegt, keine Enteignung oder kostenlose Erlaubnis vorgeht und Sie sich nicht selbst helfen können.
Die Nutzung Ihres Grundstücks muss der Widmung entsprechen, und Sie dürfen die Lage nicht grob fahrlässig selbst verursacht haben.
Gebäude, geschlossene Höfe und eingezäunte Hausgärten des Nachbarn sind tabu (§§ 1, 2 und 4 Notwegegesetz).
Ob und wie das Gericht den Weg einräumt, hängt vom Einzelfall ab. -/
theorem frage_zufahrt :
    begehrbarW ⟨true, .offen, .nein, .nein, .ja⟩ ⟨false, .ja, false, .nein⟩ ⟨false, false, false, .nein, .nein⟩ = .ja := by
  decide

/-- **Frage:** Die Entschädigung für Ihren Notweg in Österreich ist festgesetzt und seit Samstag, dem 28. Februar 2026, rechtskräftig. Haben
Sie bis Montag, den 30. März 2026, Zeit zu zahlen?
**Antwort:** Ja. Sie haben vier Wochen ab Rechtskraft (§ 14 Notwegegesetz). Weil der letzte Tag ein Samstag ist, reicht der folgende
Montag. -/
theorem frage_leistungsfrist :
    leistungsfristEndeFuer (tagDatum 2025 3 1) (tagDatum 2026 2 28) = some (.am (tagDatum 2026 3 30).toTag) := by
  decide

/-- **Frage:** Die vier Wochen für die Notweg-Entschädigung enden in Österreich am Karfreitag 2026 (3. April). Bis wann müssen Sie zahlen?
**Antwort:** Zahlen Sie spätestens am 3. April. Ob der Karfreitag als Feiertag zählt, ist nicht sicher; dann wäre erst der 7. April der
letzte Tag (§ 14 Notwegegesetz). -/
theorem frage_notweg_karfreitag :
    leistungsfristEndeFuer (tagDatum 2026 3 1) (tagDatum 2026 3 6) =
      some (.offen (tagDatum 2026 4 3).toTag (tagDatum 2026 4 7).toTag) := by
  decide

/-- **Frage:** Sie können die Entschädigung für einen Notweg nicht sofort zahlen und haben besondere Härten. Kann das Gericht in Österreich
die Frist verlängern?
**Antwort:** Ja, möglich, aber nur, wenn Sie es beantragen und die Härte tatsächlich besonders ist. Länger als drei Jahre ab Rechtskraft
geht es nicht (§ 14 Notwegegesetz). -/
theorem frage_notweg_verlaengerung :
    verlaengerungFuer (tagDatum 2026 3 1) true .offen (tagDatum 2026 3 1) (tagDatum 2029 3 1) = .offen ∧
      verlaengerungFuer (tagDatum 2026 3 1) true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 2) = .nein := by
  decide

end AustrianLawLean.Fragen.HoefeNotwege
