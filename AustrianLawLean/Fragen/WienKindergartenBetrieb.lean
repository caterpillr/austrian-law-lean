import AustrianLawLean.WrKGG.Bewilligung
import AustrianLawLean.WrKGG.Aufsicht

/-!
# Fragen: Wiener Kindergarten, Bewilligung und Aufsicht

Beispielfragen an die Module `WrKGG/Bewilligung.lean` und `WrKGG/Aufsicht.lean`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienKindergartenBetrieb

/-! ## Wiener Kindergarten: Bewilligung, Meldungen, Widerruf und Elternrechte -/

open WrKGG.Bewilligung in
/-- **Frage:** Ein Träger hat in Wien einen Kindergarten eröffnet, ohne eine Bewilligung zu haben. Darf er weiterbetreiben, bis er den Antrag nachgereicht hat?
    **Antwort:** Nein: Kindergärten dürfen nach § 5 Abs 1 WKGG nur mit Bewilligung betrieben werden, und ohne sie hat die Behörde nach Abs 4 die Schließung zu verfügen. Annahme: Es gibt auch keine Bewilligung aus der Zeit des früheren Kindertagesheimgesetzes (§ 16 Abs 2). -/
theorem frage_ohne_bewilligung :
    betriebslage false false = .schliessung ∧ betriebslage false true = .zulaessig := by
  decide

open WrKGG.Bewilligung in
open AustrianLawLean.Grundlagen in
/-- **Frage:** Unser Wiener Kindergarten bleibt wegen eines Umbaus von 1. März bis 1. Mai 2027 geschlossen. Muss der Träger das der Behörde anzeigen? Und bei Schließung bis 2. Mai?
    **Antwort:** Nein bis 1. Mai, Ja bis 2. Mai: Anzuzeigen ist nach § 8 Abs 1 WKGG eine Schließung, die die Dauer von zwei Monaten überschreitet oder dauernd ist. Annahme: Zwei Monate ab 1. März enden am 1. Mai (Zählung nach Monaten). -/
theorem frage_schliessung :
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩)) = false ∧
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 2⟩)) = true := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Unser Kindergarten steht leer. Ist die Bewilligung nach genau sechs Monaten ohne Betrieb weg?
    **Antwort:** Nein bei genau sechs Monaten: § 11 Abs 1 Z 5 WKGG verlangt, dass „länger als sechs Monate“ nicht betrieben wird; dann hat die Behörde zu widerrufen. Annahme: Stillstand ab 1. Februar 2027, sechs Monate enden am 1. August. -/
theorem frage_stillstand :
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩) = .keinGrund ∧
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 2⟩) = .widerruf := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Die Behörde widerruft die Bewilligung, weil Mängel das Leben der Kinder gefährden und nicht sofort behoben werden. Darf der Kindergarten offen bleiben, während die Beschwerde läuft?
    **Antwort:** Nein: Beschwerden gegen einen Widerruf wegen Gefahr (§ 11 Abs 1 Z 1) oder Insolvenz (Z 6) haben nach § 11 Abs 2 WKGG keine aufschiebende Wirkung. Bei einem Widerruf allein wegen eines Verstoßes gegen Auflagen gilt das nicht. Annahme: Das Gericht erkennt nichts anderes zu; das bildet das Modell nicht ab. -/
theorem frage_beschwerde :
    beschwerdeOhneWirkung [.gefahr false] = true ∧ beschwerdeOhneWirkung [.auflagenVerstoss] = false := by
  decide

open WrKGG.Aufsicht in
/-- **Frage:** Beim Elternabend unseres Wiener Kindergartens war im Kindergartenjahr 2027/28 noch nichts, nur am 31. August 2027 hat es einen Abend gegeben. Zählt der für 2027/28?
    **Antwort:** Nein: Das Kindergartenjahr läuft nach § 4 Abs 2 WKGG vom 1. September bis 31. August; der 31. August 2027 gehört noch zu 2026/27. -/
theorem frage_elternabend_jahr :
    elternabendImJahr 2027 [⟨2027, 8, 31⟩] = false ∧ elternabendImJahr 2026 [⟨2027, 8, 31⟩] = true := by
  decide

end AustrianLawLean.Fragen.WienKindergartenBetrieb
