import AustrianLawLean.FSG.DigitalerFuehrerschein15a
import AustrianLawLean.FSG.Duplikat15

/-!
# Fragen: Führerschein verloren, am Handy, aus dem Ausland

Beispielfragen an `FSG/Duplikat15.lean`, `FSG/DigitalerFuehrerschein15a.lean` und `FSG/Meldungen.lean`. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinVerloren

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG

/-- **Frage:** Sie haben in Österreich Ihren Führerschein verloren und wohnen in Wien, sind aber gerade in Graz. Bekommen Sie den neuen auch dort, und dürfen Sie bis dahin fahren?
    **Antwort:** Ja, den neuen Führerschein darf jede Führerscheinbehörde in Österreich ausstellen. Zeigen Sie den Verlust unverzüglich an: Die Bestätigung erlaubt das Fahren in Österreich bis zum neuen Führerschein, höchstens acht Wochen ab dem Verlust. Ob sie im Ausland genügt, sagt das Gesetz nicht, verlassen Sie sich nicht darauf. Wohnen Sie außerhalb des EWR, stellt ihn nur die letzte Ausstellungsbehörde aus. -/
theorem frage_verloren_wo :
    Duplikat15.darfAusstellen .inland .beliebige ⟨2026, 12, 1⟩ = .ja ∧
    Duplikat15.neuAuszustellen true .ja .nein ⟨2026, 12, 1⟩ = .ja ∧
    Meldungen.bestaetigungGiltAm ⟨2026, 12, 1⟩ 56 false = .ja ∧ Meldungen.bestaetigungGiltAm ⟨2026, 12, 1⟩ 57 false = .nein ∧
    Duplikat15.darfAusstellen .wohnsitzNichtEwr .beliebige ⟨2026, 12, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Reicht bei einer Kontrolle in Österreich der digitale Führerschein am Handy, und gilt er auch in Italien?
    **Antwort:** Ja für Österreich, wenn Sie ID Austria (E-ID), einen Scheckkartenführerschein und die App haben und die Daten abgefragt werden können. Für Italien nein: Die Befreiung vom Mitführen gilt nur auf Fahrten im Bundesgebiet. Nehmen Sie dort den Führerschein mit. -/
theorem frage_handy_italien :
    DigitalerFuehrerschein15a.vomMitfuehrenBefreit ⟨true, true, true, true, .moeglich⟩ ⟨2026, 12, 1⟩ = .ja ∧
    DigitalerFuehrerschein15a.vomMitfuehrenBefreit ⟨true, true, true, false, .moeglich⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide

/-- **Frage:** Ihr Akku ist leer, die Polizei kontrolliert Sie in Österreich, und Sie haben den Führerschein nicht dabei. Was gilt?
    **Antwort:** Das zählt wie ein Nichtmitführen. Probleme Ihres Geräts gehen zu Ihren Lasten. Bei einer Störung des Netzes oder des Registers ist offen, was gilt. -/
theorem frage_akku_leer :
    DigitalerFuehrerschein15a.vomMitfuehrenBefreit ⟨true, true, true, true, .problemDesGeraets⟩ ⟨2026, 12, 1⟩ = .nein ∧
    DigitalerFuehrerschein15a.vomMitfuehrenBefreit ⟨true, true, true, true, .andereStoerung⟩ ⟨2026, 12, 1⟩ = .offen := by
  decide

/-- **Frage:** Sie sind mit Ihrem deutschen Führerschein nach Österreich gezogen. Können Sie ihn umtauschen, und behalten Sie Ihre Lkw- und Busklassen?
    **Antwort:** Nicht unbedingt: Sie können einen österreichischen Führerschein beantragen, die Behörde fragt im Ausstellungs- und im Herkunftsstaat an und verweigert ihn allenfalls. Ihre Berechtigung für Lkw und Bus kann in Österreich enden, nämlich zu dem im Ausstellungsstaat vorgesehenen Zeitpunkt. Ist kein Ende eingetragen oder eine lange Geltung mit noch mindestens fünf Jahren, endet sie spätestens fünf Jahre nach Ihrem Zuzug. War Ihr Führerschein aus einem Nicht-EWR-Führerschein entstanden, läuft es anders. -/
theorem frage_deutscher_fuehrerschein :
    Duplikat15.umtauschBeantragbar true .ja ⟨2026, 12, 1⟩ = .ja ∧ Duplikat15.verweigern .ja .ja = .ja ∧
    Duplikat15.verfahren true = .erteilungNachParagraf23 ∧ Duplikat15.verfahren false = .neuausstellungAbs3 := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinVerloren
