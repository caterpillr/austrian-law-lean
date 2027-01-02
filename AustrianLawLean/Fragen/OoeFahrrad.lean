import AustrianLawLean.OoeFahrradV.Zurverfuegung

/-!
# Fragen: Fahrrad vom Land für Bedienstete in Oberösterreich (Fassung ab 19. März 2026)

Beispielfragen an `OoeFahrradV.Zurverfuegung` (`zulassung`). Die Antworten gelten für die Fassung ab 19. März 2026; die Betragsgrenzen
gelten bis 31. Dezember 2026, und die Antworten stehen unter den genannten Annahmen (Wertungen, Tatsachen, Monate als volle Monate).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeFahrrad

open AustrianLawLean.OoeFahrradV

/-- **Frage:** Sie arbeiten seit drei Jahren ununterbrochen beim Land Oberösterreich. Am 1. September 2026 möchten Sie ein Fahrrad über
den Dienstgeber beziehen: Bruttokaufpreis 2.400 Euro, Laufzeit zwölf Monate, Bruttomonatsbezug 2.000 Euro. Haben Sie darauf einen Anspruch?
    **Antwort:** Nein, einen Anspruch haben Sie nicht. Die Voraussetzungen des § 3 Abs 1 können erfüllt sein, wenn keine der Tatsachen
    dagegen spricht und Ihr Dienstgeber die Wertungen zu Existenzminimum, Budget und dienstlichen Interessen bejaht. Ob er das Fahrrad
    gewährt, bleibt seine Entscheidung („kann“, § 3 Abs 1 Oö. Fahrrad-Verordnung). -/
theorem frage_ooe_fahrrad_genannt :
    zulassung beispielAntrag = .genannteVoraussetzungenErfuellt := by
  decide

/-- **Frage:** Sie arbeiten beim Land Oberösterreich. Am 1. September 2026 soll Ihr Fahrrad einen Bruttokaufpreis von 8.000,01 Euro haben.
Ist das möglich?
    **Antwort:** Nein. Der Bruttokaufpreis darf 8.000 Euro nicht übersteigen (§ 3 Abs 4 Oö. Fahrrad-Verordnung, Fassung ab 19. März 2026).
    -/
theorem frage_ooe_fahrrad_teuer :
    zulassung { beispielAntrag with kaufpreisCent := 800001 } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie stehen in einem Vertragsdienstverhältnis beim Land Oberösterreich. Das Ende der Laufzeit läge 48 Monate vor dem
gesetzlichen Pensionsantrittsalter. Können Sie ein Fahrrad bekommen?
    **Antwort:** Nein. Die Zurverfügungstellung ist nur bis zu einem Zeitpunkt möglich, der mehr als vier Jahre vor dem gesetzlichen
    Pensionsantrittsalter liegt (§ 3 Abs 1 Z 7 Oö. Fahrrad-Verordnung). Bei 49 Monaten wäre diese Bedingung erfüllt. -/
theorem frage_ooe_fahrrad_pension :
    zulassung { beispielAntrag with dienstart := .vertragsbedienstet, monateEndeBisPensionsalter := some 48 } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie arbeiten beim Land Oberösterreich. Ab 1. Jänner 2027 soll ein Fahrrad bis 8.500 Euro möglich sein. Gilt das schon?
    **Antwort:** Offen. Die Betragsgrenzen erhöhen sich ab 1. Jänner 2027 im selben Ausmaß wie ein Wert des Oö. Gehaltsgesetzes 2001,
    und dieser Satz steht nicht im Text (§ 3 Abs 4 Satz 2). Bis dahin gilt die Grenze von 8.000 Euro. -/
theorem frage_ooe_fahrrad_2027 :
    zulassung { beispielAntrag with stichtag := ⟨2027, 1, 2⟩, kaufpreisCent := 850000 } = .offen := by
  decide

end AustrianLawLean.Fragen.OoeFahrrad
