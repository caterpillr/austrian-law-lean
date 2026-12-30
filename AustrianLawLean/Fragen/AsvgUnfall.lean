import AustrianLawLean.ASVG.Gleichgestellt176
import AustrianLawLean.ASVG.Kinderzuschuss207

/-!
# Fragen: Unfälle ohne Job-Auftrag, Alkohol, Umwege und Kinderzuschuss

Beispielfragen an die Module `ASVG/Gleichgestellt176.lean`, `ASVG/Arbeitsunfall.lean` und `ASVG/Kinderzuschuss207.lean`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AsvgUnfall

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-- **Frage:** Sie sind in Österreich nicht unfallversichert und verletzen sich, während Sie jemanden aus Lebensgefahr retten. Zahlt die Unfallversicherung trotzdem?
    **Antwort:** Ja, die Leistungen der Unfallversicherung gibt es dann auch ohne Versicherung (§ 176 Abs 3 ASVG). Voraussetzung: Die Gefahr ist unmittelbar, Sie haben den Unfall nicht vorsätzlich herbeigeführt, und Sie haben keinen anderen Unfallversicherungs- oder Unfallfürsorgeanspruch. -/
theorem frage_retten_ohne_versicherung :
    Gleichgestellt176.leistungen (.hilfe ⟨.rettungAusLebensgefahr, false, false, true, ja⟩) false false = ja ∧
    Gleichgestellt176.leistungen (.hilfe ⟨.rettungAusLebensgefahr, false, true, true, ja⟩) false false = nein := by
  decide

/-- **Frage:** Sie sind auf dem Heimweg von der Arbeit in Österreich betrunken gestürzt. Sind Sie trotzdem versichert?
    **Antwort:** Das ist offen und hängt von den Umständen ab. Nach den österreichischen Gerichten verlieren Sie den Schutz, wenn die Alkoholisierung die rechtlich erhebliche Ursache des Unfalls war. Hatte der Alkohol mit dem Sturz nur zufällig zu tun, bleibt der Schutz, auch bei starker Trunkenheit. -/
theorem frage_alkohol_heimweg :
    Arbeitsunfall.alkoholStehtNichtEntgegen true ja nein = nein ∧ Arbeitsunfall.alkoholStehtNichtEntgegen true nein ja = ja ∧
    Arbeitsunfall.alkoholStehtNichtEntgegen true offen offen = offen := by
  decide

/-- **Frage:** Nach der Arbeit in Österreich gehen Sie ins Gasthaus und fahren später heim. Auf der Heimfahrt passiert ein Unfall. Zählt er noch als Arbeitsunfall?
    **Antwort:** Das ist offen und hängt vom Einzelfall ab. Während einer erheblichen privaten Unterbrechung sind Sie nicht versichert. Danach ist der restliche Heimweg grundsätzlich wieder geschützt, außer Dauer und Art der Pause haben den Zusammenhang mit der Arbeit endgültig gelöst. -/
theorem frage_gasthaus_heimweg :
    Arbeitsunfall.unterbrechungStehtNichtEntgegen true ja offen = nein ∧
    Arbeitsunfall.unterbrechungStehtNichtEntgegen false ja nein = ja ∧
    Arbeitsunfall.unterbrechungStehtNichtEntgegen false ja ja = nein := by
  decide

/-- **Frage:** Sie bekommen in Österreich eine Versehrtenrente von 60 Prozent und haben zwei Kinder. Gibt es etwas zusätzlich für die Kinder?
    **Antwort:** Ja, Sie gelten ab 50 Prozent als schwerversehrt und bekommen je Kind 10 Prozent von Versehrtenrente und Zusatzrente, je Kind höchstens 76,31 Euro im Monat (§ 207 ASVG). Ab dem 18. Geburtstag eines Kindes müssen Sie den Zuschuss beantragen. Rente und Zuschüsse dürfen zusammen die Bemessungsgrundlage nicht übersteigen. -/
theorem frage_kinder_versehrtenrente :
    Kinderzuschuss207.jeKind [60] 120000 24000 = 7631 ∧
    Kinderzuschuss207.gesamt 300000 [60] 120000 24000 2 = some 15262 := by
  decide

end AustrianLawLean.Fragen.AsvgUnfall
