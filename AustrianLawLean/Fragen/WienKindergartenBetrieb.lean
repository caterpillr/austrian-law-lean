import AustrianLawLean.WrKGG.Bewilligung
import AustrianLawLean.WrKGG.Aufsicht
import AustrianLawLean.WrKGG.Raeume

/-!
# Fragen: Wiener Kindergarten, Bewilligung, Aufsicht, Gruppen und Räume

Beispielfragen an die Module `WrKGG/Bewilligung.lean`, `WrKGG/Aufsicht.lean`, `WrKGG/Verordnung.lean`
und `WrKGG/Raeume.lean`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienKindergartenBetrieb

/-! ## Wiener Kindergarten: Bewilligung, Meldungen, Widerruf und Elternrechte -/

open WrKGG.Bewilligung in
/-- **Frage:** Ein Träger hat in Wien einen Kindergarten eröffnet, ohne eine Bewilligung zu haben. Darf er weiterbetreiben, bis er den Antrag nachgereicht hat?
    **Antwort:** Nein: Kindergärten dürfen nach § 5 Abs 1 WKGG nur mit Bewilligung betrieben werden, und ohne sie hat die Behörde nach Abs 4 die Schließung zu verfügen. Annahme: Es gibt auch keine Bewilligung aus der Zeit des früheren Kindertagesheimgesetzes (§ 16 Abs 2). -/
theorem frage_ohne_bewilligung :
    betriebslage false false = .schliessung ∧ betriebslage false true = .keineSchliessungNachAbs4 := by
  decide

open WrKGG.Bewilligung in
open AustrianLawLean.Grundlagen in
/-- **Frage:** Unser Wiener Kindergarten ist wegen eines Umbaus ab 1. März 2027 geschlossen und öffnet am 1. Mai wieder. Muss der Träger das der Behörde anzeigen? Und wenn er erst am 2. Mai öffnet?
    **Antwort:** Nein beim 1. Mai, Ja beim 2. Mai: Anzuzeigen ist nach § 8 Abs 1 WKGG eine Schließung, die die Dauer von zwei Monaten überschreitet oder dauernd ist. Annahme: Ab 1. März geschlossen und am 1. Mai wieder offen sind genau zwei Monate (Zählung nach Monaten). -/
theorem frage_schliessung :
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩)) = false ∧
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 2⟩)) = true := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Unser Kindergarten steht leer. Ist die Bewilligung nach genau sechs Monaten ohne Betrieb weg?
    **Antwort:** Nein bei genau sechs Monaten: § 11 Abs 1 Z 5 WKGG verlangt, dass „länger als sechs Monate“ nicht betrieben wird; dann hat die Behörde zu widerrufen. Annahme: Stillstand ab 1. Februar 2027; wird am 1. August wieder betrieben, waren es genau sechs Monate, erst am 2. August mehr. -/
theorem frage_stillstand :
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩) = .keinGrund ∧
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 2⟩) = .widerruf := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Die Behörde widerruft die Bewilligung, weil Mängel das Leben der Kinder gefährden und nicht sofort behoben werden. Darf der Kindergarten offen bleiben, während die Beschwerde läuft?
    **Antwort:** Nein: Beschwerden gegen einen Widerruf wegen Gefahr (§ 11 Abs 1 Z 1) oder Insolvenz (Z 6) haben nach § 11 Abs 2 WKGG keine aufschiebende Wirkung. Bei einem Widerruf allein wegen eines Verstoßes gegen Auflagen gilt das nicht. Ob im Einzelfall etwas anderes angeordnet werden kann, bildet das Modell nicht ab. -/
theorem frage_beschwerde :
    beschwerdeOhneWirkung [.gefahr false] = true ∧ beschwerdeOhneWirkung [.auflagenVerstoss] = false := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Unser Wiener Kindergarten hatte am 31. August 2027 einen Elternabend. Zählt er für das Kindergartenjahr 2027/28?
    **Antwort:** Nein: Das Kindergartenjahr läuft nach § 4 Abs 2 WKGG vom 1. September bis 31. August; der 31. August 2027 gehört noch zu 2026/27. -/
theorem frage_elternabend_jahr :
    elternabendImJahr 2027 [⟨2027, 8, 31⟩] = false ∧ elternabendImJahr 2026 [⟨2027, 8, 31⟩] = true := by
  decide

open WrKGG.Verordnung in
/-- **Frage:** In einer Wiener Familiengruppe für Kinder bis zum Schuleintritt sind drei Kinder unter drei Jahren. Dürfen 22 Kinder gleichzeitig betreut werden?
    **Antwort:** Nein: Bei mehr als zwei Kindern unter drei Jahren sind es nach § 2 Abs 2 Z 4 WKGVO höchstens 20; 22 nur, wenn nicht mehr als zwei unter drei sind. Annahme: keine vorübergehende Ausnahme nach § 11 Abs 3 WKGG und kein Projekt nach § 3 Abs 1b. -/
theorem frage_familiengruppe :
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 22 3 = some false ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 22 2 = some true := by
  decide

open WrKGG.Verordnung in
/-- **Frage:** Unsere Hortgruppe ist nur sechs Stunden am Tag offen. Muss die Hortpädagogin trotzdem in vollem Ausmaß beschäftigt sein, wenn eine Vollbeschäftigung 40 Wochenstunden hat?
    **Antwort:** Nein: Bei weniger als acht Stunden Betreuungszeit verkürzt sich das Ausmaß nach § 3 Abs 2 WKGVO „im entsprechenden Ausmaß“, bei sechs Stunden auf 30 von 40 Stunden. Annahmen: verhältnisgleiche Kürzung; die 40 Stunden nennt die Verordnung nicht, sie sind hier vorausgesetzt. -/
theorem frage_kurze_betreuung :
    ausmassReicht 360 40 30 = true ∧ ausmassReicht 360 40 29 = false := by
  decide

open WrKGG.Raeume in
/-- **Frage:** Unser Gruppenraum hat 60 m² bespielbare Fläche. Dürfen dort 25 Kindergartenkinder betreut werden?
    **Antwort:** Nein: Jedes Kind braucht nach § 5 WKGVO mindestens 3 m², also reichen 60 m² für 20 Kinder, obwohl die Höchstzahl der Kindergartengruppe 25 ist. Annahme: Die 60 m² sind die gesamte bespielbare Fläche; es kommt weder ein Anteil an einem Bewegungsraum noch sonstige Spielfläche dazu, und der Kindergarten hat keine alte Nachsicht von der Bodenfläche (§ 16 Abs 3a WKGG, bis Ende 2012 möglich). -/
theorem frage_flaeche :
    hoechstens (.regel .kindergarten) 0 6000 = 20 ∧ flaecheReicht ⟨2027, 1, 1⟩ 6000 25 = some false := by
  decide

open WrKGG.Raeume in
/-- **Frage:** Wir haben eine Küchenzelle mit einer fest montierten, geschlossenen, 2 m hohen Abtrennung. Dürfen wir darin das Mittagessen kochen?
    **Antwort:** Nein: Die Küchenzelle genügt als Küche (§ 4 Abs 6 Z 1 WKGVO), das Kochen von Speisen ist darin aber nach § 8 Abs 5 nicht gestattet. -/
theorem frage_kuechenzelle :
    kuecheReicht (.zelle 200) = true ∧ kochenGestattet (.zelle 200) = false := by
  decide

end AustrianLawLean.Fragen.WienKindergartenBetrieb
