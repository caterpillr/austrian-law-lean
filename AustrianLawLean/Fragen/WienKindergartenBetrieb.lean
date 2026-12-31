import AustrianLawLean.WrKGG.Bewilligung
import AustrianLawLean.WrKGG.Aufsicht
import AustrianLawLean.WrKGG.Raeume
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Fragen: Wiener Kindergarten, Bewilligung, Aufsicht, Gruppen und Räume

Beispielfragen an die Module `WrKGG/Bewilligung.lean`, `WrKGG/Aufsicht.lean`, `WrKGG/Verordnung.lean`
und `WrKGG/Raeume.lean`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienKindergartenBetrieb

/-! ## Wiener Kindergarten: Bewilligung, Meldungen, Widerruf und Elternrechte -/

open WrKGG.Bewilligung in
/-- **Frage:** Sie haben in Wien einen Kindergarten ohne Bewilligung eröffnet. Dürfen Sie weiterbetreiben, bis Sie den Antrag nachgereicht haben?
    **Antwort:** Nein. Ein Kindergarten darf nur mit Bewilligung betrieben werden (§ 5 Abs 1 WKGG). Fehlt sie, muss die Behörde die Schließung verfügen (§ 5 Abs 4). Das setzt voraus, dass es auch keine Bewilligung nach dem früheren Kindertagesheimgesetz gibt (§ 16 Abs 2). -/
theorem frage_ohne_bewilligung :
    betriebslage false false = .schliessung ∧ betriebslage false true = .keineSchliessungNachAbs4 := by
  decide

open WrKGG.Bewilligung in
open AustrianLawLean.Grundlagen in
/-- **Frage:** Ihr Wiener Kindergarten ist wegen eines Umbaus ab 1. März 2027 geschlossen und öffnet am 1. Mai wieder. Müssen Sie als Träger das anzeigen?
    **Antwort:** Nein, beim 1. Mai nicht. Öffnen Sie erst am 2. Mai, müssen Sie die Schließung der Behörde unverzüglich anzeigen. Anzuzeigen ist eine Schließung, die länger als zwei Monate oder dauernd ist (§ 8 Abs 1 WKGG). Vom 1. März bis zum 1. Mai sind es genau zwei Monate. -/
theorem frage_schliessung :
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩)) = false ∧
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 2⟩)) = true := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Ihr Wiener Kindergarten steht leer. Muss die Behörde die Bewilligung nach genau sechs Monaten ohne Betrieb widerrufen?
    **Antwort:** Nein, bei genau sechs Monaten noch nicht. Widerrufen muss sie, wenn „länger als sechs Monate“ nicht betrieben wird (§ 11 Abs 1 Z 5 WKGG). Stehen Sie ab 1. Februar 2027 still und öffnen am 1. August, sind es genau sechs Monate. Bei Öffnung am 2. August sind es mehr. -/
theorem frage_stillstand :
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩) = .keinGrund ∧
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 2⟩) = .widerruf := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Die Behörde widerruft die Bewilligung Ihres Wiener Kindergartens, weil Mängel das Leben der Kinder gefährden. Dürfen Sie offen bleiben, während Ihre Beschwerde läuft?
    **Antwort:** Nein. Stützt sich der Widerruf auf Gefahr oder Insolvenz, hat die Beschwerde keine aufschiebende Wirkung, auch wenn Sie den Grund bestreiten (§ 11 Abs 2 WKGG). Bei den anderen Gründen folgt das nicht aus diesem Gesetz. Die Behörde kann die aufschiebende Wirkung dort aber im Bescheid ausschließen, wenn das wegen Gefahr im Verzug dringend geboten ist (§ 13 Abs 2 VwGVG). Auch gegen diesen Ausschluss können Sie Beschwerde erheben, die aber selbst nicht aufschiebt (§ 13 Abs 4 VwGVG). -/
theorem frage_kindergarten_beschwerde :
    beschwerdeOhneWirkung [.gefahr true] = true ∧ beschwerdeOhneWirkung [.auflagenVerstoss] = false ∧
    VwGVG.Beschwerde.ausschlussMoeglich true .ja = .ja := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Ihr Wiener Kindergarten hatte am 31. August 2027 einen Elternabend. Zählt er für das Kindergartenjahr 2027/28?
    **Antwort:** Nein. Das Kindergartenjahr läuft vom 1. September bis 31. August (§ 4 Abs 2 WKGG). Der 31. August 2027 gehört noch zu 2026/27. -/
theorem frage_elternabend_jahr :
    elternabendImJahr 2027 [⟨2027, 8, 31⟩] = false ∧ elternabendImJahr 2026 [⟨2027, 8, 31⟩] = true := by
  decide

open WrKGG.Verordnung in
/-- **Frage:** In Ihrer Wiener Familiengruppe für Kinder bis zum Schuleintritt sind drei Kinder unter drei Jahren. Dürfen Sie 22 Kinder gleichzeitig betreuen?
    **Antwort:** Nein. Bei mehr als zwei Kindern unter drei Jahren sind es höchstens 20 (§ 2 Abs 2 Z 4 WKGVO). 22 sind nur möglich, wenn höchstens zwei Kinder unter drei sind. Vorausgesetzt ist, dass keine Ausnahme nach einem Widerruf (§ 11 Abs 3 WKGG) und kein Projekt nach § 3 Abs 1b WKGG vorliegt. -/
theorem frage_familiengruppe :
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 22 3 = some false ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 22 2 = some true := by
  decide

open WrKGG.Verordnung in
/-- **Frage:** Ihre Wiener Hortgruppe ist nur sechs Stunden am Tag offen. Muss die Hortpädagogin trotzdem voll beschäftigt sein, wenn eine Vollbeschäftigung 40 Wochenstunden hat?
    **Antwort:** Nein. Bei weniger als acht Stunden Betreuungszeit verkürzt sich das Ausmaß „im entsprechenden Ausmaß“ (§ 3 Abs 2 WKGVO). Bei sechs Stunden sind das 30 von 40 Stunden, wenn man im selben Verhältnis kürzt. Die 40 Stunden nennt die Verordnung selbst nicht. -/
theorem frage_kurze_betreuung :
    ausmassReicht 360 40 30 = true ∧ ausmassReicht 360 40 29 = false := by
  decide

open WrKGG.Raeume in
/-- **Frage:** Ihr Gruppenraum in Wien hat 60 m² bespielbare Fläche. Dürfen Sie dort 25 Kindergartenkinder betreuen?
    **Antwort:** Nein. Jedes Kind braucht mindestens 3 m² (§ 5 WKGVO), also reichen 60 m² für 20 Kinder, obwohl die Gruppe bis zu 25 haben darf. Gerechnet ist ohne Anteil an einem Bewegungsraum und ohne sonstige Spielfläche. Eine bis Ende 2012 mögliche Nachsicht von der Bodenfläche hat Ihr Kindergarten dabei nicht (§ 16 Abs 3a WKGG). -/
theorem frage_flaeche :
    hoechstens (.regel .kindergarten) 0 6000 = 20 ∧ flaecheReicht ⟨2027, 1, 1⟩ 6000 25 = some false := by
  decide

open WrKGG.Raeume in
/-- **Frage:** Ihr Wiener Kindergarten hat eine Küchenzelle mit einer fest montierten, geschlossenen, 2 m hohen Abtrennung. Dürfen Sie darin das Mittagessen kochen?
    **Antwort:** Nein. Die Küchenzelle genügt zwar als Küche (§ 4 Abs 6 Z 1 WKGVO). Das Kochen von Speisen ist darin aber nicht gestattet (§ 8 Abs 5). -/
theorem frage_kuechenzelle :
    kuecheReicht (.zelle 200) = true ∧ kochenGestattet (.zelle 200) = false := by
  decide

end AustrianLawLean.Fragen.WienKindergartenBetrieb
