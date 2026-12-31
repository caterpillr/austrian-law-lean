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
    **Antwort:** Ja, auch ohne Versicherung, wenn Sie den Unfall nicht vorsätzlich herbeigeführt haben und keinen anderen Unfallversicherungs- oder Unfallfürsorgeanspruch haben (§ 176 Abs 1 Z 2 und Abs 3 ASVG). Nach der Rechtsprechung muss die Gefahr außerdem unmittelbar sein. Melden Sie den Unfall der Unfallversicherung (meist AUVA) und beantragen Sie dort die Leistungen. -/
theorem frage_retten_ohne_versicherung :
    Gleichgestellt176.leistungen (.hilfe ⟨.rettungAusLebensgefahr, false, false, true, ja⟩) false false = ja ∧
    Gleichgestellt176.leistungen (.hilfe ⟨.rettungAusLebensgefahr, false, true, true, ja⟩) false false = nein := by
  decide

/-- **Frage:** Sie sind auf dem Heimweg von der Arbeit in Österreich betrunken gestürzt. Sind Sie trotzdem versichert?
    **Antwort:** Nicht, wenn der Alkohol die wesentliche Ursache war, die auch rechtlich zählt; war er nur zufällig dabei, bleiben Sie auch bei starker Trunkenheit geschützt. Dazwischen kommt es auf den Einzelfall an. Sagen Sie Ihrem Arbeitgeber sofort Bescheid. Sind Sie länger als drei Tage arbeitsunfähig, muss er den Unfall binnen fünf Tagen der Unfallversicherung melden (§ 363 Abs 1 ASVG). -/
theorem frage_alkohol_heimweg :
    Arbeitsunfall.alkoholStehtNichtEntgegen true ja nein = nein ∧ Arbeitsunfall.alkoholStehtNichtEntgegen true nein ja = ja ∧
    Arbeitsunfall.alkoholStehtNichtEntgegen true offen offen = offen := by
  decide

/-- **Frage:** Nach der Arbeit in Österreich gehen Sie ins Gasthaus und fahren später heim. Auf der Heimfahrt passiert ein Unfall. Zählt er noch als Arbeitsunfall?
    **Antwort:** Das kann sein: Der restliche Heimweg ist grundsätzlich wieder geschützt, außer Dauer und Art der Pause haben den Zusammenhang mit der Arbeit endgültig gelöst. Während einer erheblichen privaten Unterbrechung selbst sind Sie nicht versichert. Melden Sie den Unfall Ihrem Arbeitgeber und lassen Sie den Einzelfall von der Unfallversicherung prüfen. Sind Sie länger als drei Tage arbeitsunfähig, muss der Arbeitgeber binnen fünf Tagen melden (§ 363 Abs 1 ASVG). -/
theorem frage_gasthaus_heimweg :
    Arbeitsunfall.unterbrechungStehtNichtEntgegen true ja offen = nein ∧
    Arbeitsunfall.unterbrechungStehtNichtEntgegen false ja nein = ja ∧
    Arbeitsunfall.unterbrechungStehtNichtEntgegen false ja ja = nein := by
  decide

/-- **Frage:** Sie bekommen in Österreich eine Versehrtenrente von 60 Prozent und haben zwei Kinder. Gibt es etwas zusätzlich für die Kinder?
    **Antwort:** Ja, für Kinder unter 18: je Kind 10 Prozent von Versehrtenrente und Zusatzrente, höchstens 76,31 Euro im Monat (§ 207 ASVG). Stiefkinder und Enkel zählen nur, wenn sie ständig bei Ihnen im Haushalt leben, Enkel außerdem nur mit Unterhaltsanspruch gegen Sie und Wohnsitz beider in Österreich. Ab 18 gibt es den Zuschuss nur, solange das Kind noch als Kind gilt, etwa in einer Ausbildung bis 27, und nur auf Antrag (§ 252 ASVG). Rente und Zuschüsse dürfen zusammen die Bemessungsgrundlage nicht übersteigen. Stellen Sie den Antrag bei Ihrem Unfallversicherungsträger. -/
theorem frage_kinder_versehrtenrente :
    Kinderzuschuss207.jeKind [60] 120000 24000 = 7631 ∧
    Kinderzuschuss207.gesamt 300000 [60] 120000 24000 2 = some 15262 ∧
    Kinderzuschuss207.anspruchFuerKind [60] 10 ja false = ja ∧ Kinderzuschuss207.anspruchFuerKind [60] 20 nein true = nein ∧
    Kinderzuschuss207.anspruchFuerKind [60] 20 ja false = nein ∧ Kinderzuschuss207.anspruchFuerKind [60] 20 ja true = ja := by
  decide

end AustrianLawLean.Fragen.AsvgUnfall
