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

/-- **Frage:** Sie haben eine Fiaker-Bewilligung in Oberösterreich und möchten in Salzburg an höchstens zwei Wochen im Kalenderjahr
Gäste mit Ihrem Fuhrwerk gegen Entgelt befördern. Brauchen Sie eine Salzburger Bewilligung, wenn Gegenseitigkeit besteht?
    **Antwort:** Nein. Nach § 3 Abs 2 des Salzburger Fiakergesetzes genügt Ihre auswärtige Bewilligung, wenn Gegenseitigkeit besteht
    und die Tätigkeit höchstens zwei Wochen dauert. Eine Anzeige spätestens eine Woche vorher ist dabei zu erstatten (§ 3 Abs 2 Satz 2);
    ihr Fehlen hat nach dem Gesetz keine Folge für die Ausnahme. Ist die Gegenseitigkeit ungeklärt, ist das offen. -/
theorem frage_fiaker_gastfahrt :
    gastregelGreift ⟨ja, ja, 14⟩ = ja ∧ gastregelGreift ⟨ja, offen, 14⟩ = offen ∧
    gastregelGreift ⟨ja, ja, 15⟩ = nein := by
  decide

/-- **Frage:** Sie haben in Salzburg eine Fiakerbewilligung, aber keine Gegenseitigkeit mit dem anderen Bundesland, und fahren
an zwei Wochen im Jahr dort Gäste. Ist das erlaubt?
    **Antwort:** Nein. Ohne Gegenseitigkeit greift die Ausnahme des § 3 Abs 2 nicht; dann braucht es eine Bewilligung nach § 4
    des Salzburger Fiakergesetzes. -/
theorem frage_fiaker_ohne_gegenseitigkeit :
    gastregelGreift ⟨ja, nein, 14⟩ = nein := by
  decide

/-- **Frage:** Ihnen wurden als Fiakerlenker in Salzburg zwei Verwaltungsstrafen wegen schwerer Verkehrsübertretungen rechtskräftig
auferlegt. Darf die Behörde Ihnen das Lenken untersagen?
    **Antwort:** Ja. Nach § 5 Abs 3 lit a des Salzburger Fiakergesetzes ist die Untersagung zu verhängen, wenn mindestens zwei solche
    Strafen vorliegen. Bei nur einer Strafe steht nach dem Gesetz nichts fest: das ist offen. -/
theorem frage_fiaker_lenker :
    untersagungVorgeschrieben ⟨2, false⟩ = ja ∧ untersagungVorgeschrieben ⟨1, false⟩ = offen := by
  decide

/-- **Frage:** Wie lange dauert eine erste Untersagung des Lenkens eines Fiakers in Salzburg?
    **Antwort:** Das ist offen: Die erste Untersagung ist befristet (§ 5 Abs 3 des Salzburger Fiakergesetzes), das Gesetz nennt aber
    keine Dauer. -/
theorem frage_fiaker_dauer :
    untersagungsDauer false nein = .befristet := by
  decide

/-- **Frage:** Wie hoch darf die Geldstrafe für eine Fiakerfahrt ohne Bewilligung in Salzburg höchstens sein?
    **Antwort:** Ja, die Obergrenze ist 3.700 Euro (§ 12 Abs 2 des Salzburger Fiakergesetzes). Mehr ist nicht vorgesehen. -/
theorem frage_fiaker_strafe :
    geldstrafeFiakerInRahmen 370000 = true ∧ geldstrafeFiakerInRahmen 370001 = false := by
  decide

/-- **Frage:** Darf ich in der Steiermark mit einem Motorschlitten auf dem Weg zu meinem Wohnhaus im freien Gelände fahren?
    **Antwort:** Nein. Die Ausnahme für Anrainer (§ 2 Abs 3 lit c des Steiermärkischen Geländefahrzeugegesetzes) gilt für
    Motorschlitten nicht. Eine Ausnahmebewilligung nach § 4 oder eine Regel nach § 10 (Veranstaltungen) ist hier nicht geprüft. -/
theorem frage_gelaende_motorschlitten :
    verbotGreiftNicht true false .motorschlitten (.abs3 (.anrainer true)) = nein := by
  decide

/-- **Frage:** Darf ich in der Steiermark mit einem Geländewagen auf dem Feldweg zu meinem Wohnhaus fahren?
    **Antwort:** Ja, wenn der Weg zu Wohn- und Wirtschaftsgebäuden führt und nicht öffentlich befahrbar ist: Anrainer dürfen dann
    fahren (§ 2 Abs 3 lit c des Steiermärkischen Geländefahrzeugegesetzes). Führt der Weg nicht dorthin, gilt das Verbot. Auf
    öffentlichen Straßen gilt das Gesetz nicht (§ 1 Abs 1). -/
theorem frage_gelaende_wagen :
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer true)) = ja ∧
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer false)) = nein ∧
    verbotGreiftNicht false false .sonstiges (.abs3 (.anrainer true)) = offen := by
  decide

end AustrianLawLean.Fragen.FiakerGelaende
