import AustrianLawLean.SlbgFiakerG.Unternehmen
import AustrianLawLean.StmkGelaendefahrzeugG.Verwendung

/-!
# Fragen: Fiaker in Salzburg und Geländefahrzeuge in der Steiermark

Beispielfragen an die Module `SlbgFiakerG.Unternehmen` und `StmkGelaendefahrzeugG.Verwendung`. Die Antworten gelten für die
Fassungen in Kraft am 30. Dezember 2026 (Salzburger Fiakergesetz, Steiermärkisches Geländefahrzeugegesetz; Einzelheiten im
Kopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FiakerGelaende

open AustrianLawLean.SlbgFiakerG.Unternehmen AustrianLawLean.StmkGelaendefahrzeugG.Verwendung
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie haben eine Fiaker-Bewilligung in Oberösterreich und möchten in Salzburg an höchstens zwei Wochen am Stück im
    Kalenderjahr Gäste gegen Entgelt befördern. Brauchen Sie eine Salzburger Bewilligung, wenn Gegenseitigkeit besteht?
    **Antwort:** Nein (§ 3 Abs 2 des Salzburger Fiakergesetzes). Sie müssen die Fahrten spätestens eine Woche vorher anzeigen und
    die Regeln über die Lenker einhalten (§ 5). Eine Folge für die Ausnahme, wenn die Anzeige fehlt, ordnet das Gesetz nicht
    ausdrücklich an. -/
theorem frage_fiaker_gastfahrt :
    gastregelGreift ⟨ja, ja, 14, true⟩ = ja ∧ gastregelGreift ⟨ja, offen, 14, true⟩ = offen ∧
    gastregelGreift ⟨ja, ja, 15, true⟩ = nein := by
  decide

/-- **Frage:** Sie haben die Fiaker-Bewilligung eines anderen Bundeslandes, mit dem keine Gegenseitigkeit besteht, und wollen zwei
    Wochen im Jahr in Salzburg Gäste gegen Entgelt befördern. Brauchen Sie eine Salzburger Bewilligung?
    **Antwort:** Ja. Ohne Gegenseitigkeit greift die Ausnahme nicht; dann braucht es eine Bewilligung nach § 4 des Salzburger
    Fiakergesetzes (§ 3 Abs 1 und 2). -/
theorem frage_fiaker_ohne_gegenseitigkeit :
    gastregelGreift ⟨ja, nein, 14, true⟩ = nein := by
  decide

/-- **Frage:** Gegen Sie als Fiakerlenker in Salzburg wurden zwei Verwaltungsstrafen wegen schwerwiegender Übertretungen der
    Verkehrs- oder Tierschutzregeln rechtskräftig verhängt, die Sie als Lenker eines Fuhrwerks begangen haben. Muss die Behörde
    Ihnen das Lenken untersagen?
    **Antwort:** Ja (§ 5 Abs 3 lit a des Salzburger Fiakergesetzes). Ob sie es auch nach nur einer Strafe darf, ist aus dieser
    Bestimmung offen. -/
theorem frage_fiaker_lenker :
    untersagungVorgeschrieben ⟨2, false⟩ = ja ∧ untersagungVorgeschrieben ⟨1, false⟩ = offen := by
  decide

/-- **Frage:** Wie lange dauert eine erste Untersagung des Lenkens eines Fiakers in Salzburg?
    **Antwort:** Das ist offen: Die erste Untersagung ist befristet (§ 5 Abs 3 des Salzburger Fiakergesetzes), das Gesetz nennt aber
    keine Dauer. -/
theorem frage_fiaker_dauer :
    untersagungsDauer false nein = .befristet := by
  decide

/-- **Frage:** Darf die Geldstrafe für eine Fiakerfahrt ohne Bewilligung in Salzburg mehr als 3.700 Euro betragen?
    **Antwort:** Nein, 3.700 Euro sind die Obergrenze (§ 12 Abs 2 des Salzburger Fiakergesetzes). -/
theorem frage_fiaker_strafe :
    geldstrafeFiakerInRahmen 370000 = true ∧ geldstrafeFiakerInRahmen 370001 = false := by
  decide

/-- **Frage:** Dürfen Sie in der Steiermark mit einem Motorschlitten auf dem Weg zu Ihrem Wohnhaus im freien Gelände fahren?
    **Antwort:** Nein. Die Ausnahme für Anrainer (§ 2 Abs 3 lit c des Steiermärkischen Geländefahrzeugegesetzes) gilt für
    Motorschlitten nicht. Anderes gilt nur mit einer Ausnahmebewilligung (§ 4) oder für Veranstaltungen (§ 10); fragen Sie dafür bei
    der Behörde nach. -/
theorem frage_gelaende_motorschlitten :
    verbotGreiftNicht true false .motorschlitten (.abs3 (.anrainer true)) = nein := by
  decide

/-- **Frage:** Dürfen Sie als Anrainer in der Steiermark mit einem Geländewagen auf einem unbefestigten Weg im freien Gelände zu
    Ihrem Wohnhaus fahren?
    **Antwort:** Ja, wenn der Weg zu Wohn- und Wirtschaftsgebäuden führt: Dann greift das Verbot nicht (§ 2 Abs 3 lit c des
    Steiermärkischen Geländefahrzeugegesetzes); andere Pflichten, etwa die Anzeige eines nicht zugelassenen Fahrzeugs, bleiben
    (§ 5). Führt er nicht dorthin, hilft diese Ausnahme nicht. Auf öffentlichen Straßen und befestigten Fahrwegen gilt das Gesetz
    nicht (§ 1 Abs 1). -/
theorem frage_gelaende_wagen :
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer true)) = ja ∧
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer false)) = nein ∧
    verbotGreiftNicht false false .sonstiges (.abs3 (.anrainer true)) = offen := by
  decide

end AustrianLawLean.Fragen.FiakerGelaende
